#include <Rcpp.h>
#include <cmath>
#include <algorithm>
#include <map>
#include <string>
#include <vector>

using namespace Rcpp;

// Funcao auxiliar para sortear o gol
int simular_gols_time(double u, NumericVector escala) {
  for (int k = 0; k < escala.size(); ++k) {
    if (u <= escala[k]) return k;
  }
  return escala.size();
}

// [[Rcpp::export]]
List sim_cpp(
    CharacterVector times,
    IntegerVector Rodada,
    CharacterVector Time1,
    CharacterVector Time2,
    IntegerVector GFM,
    IntegerVector GSM,
    IntegerVector GFV,
    IntegerVector GSV,
    int rodada_inicio,
    int n_partidas,
    int n_rodadas,
    double meanCBPfm, double meanCBPsm,
    double meanCBPfv, double meanCBPsv,
    int nsim,
    String CopaBR,
    String Lib,
    CharacterVector Sul,
    bool progresso,
    SEXP pb  // <--- AGORA RECEBE O OBJETO pb DO R
) {

  // Converte strings
  std::string copa_str = std::string(CopaBR);
  std::string lib_str  = std::string(Lib);
  std::vector<std::string> sul_list;
  for (int i = 0; i < Sul.size(); ++i) {
    std::string s = as<std::string>(Sul[i]);
    if (s != "NULL" && s != "") sul_list.push_back(s);
  }

  int n_times = times.size();

  std::map<std::string, int> idx;
  for (int i = 0; i < n_times; ++i) {
    idx[as<std::string>(times[i])] = i;
  }

  // Configura a funcao setTxtProgressBar (mas NAO cria a barra)
  Environment utils = Environment::namespace_env("utils");
  Function setTxtProgressBar = utils["setTxtProgressBar"];

  // Acumuladores
  std::vector<std::vector<int>> gols_acum(n_times, std::vector<int>(4, 0));
  std::vector<std::vector<int>> part_acum(n_times, std::vector<int>(4, 0));

  int jogos_anteriores = (rodada_inicio - 1) * n_partidas;
  for (int r = 0; r < jogos_anteriores; ++r) {
    if (GFM[r] == NA_INTEGER) continue;
    std::string t1 = as<std::string>(Time1[r]);
    std::string t2 = as<std::string>(Time2[r]);
    int g1 = GFM[r]; int g2 = GFV[r];
    int i1 = idx[t1]; int i2 = idx[t2];

    gols_acum[i1][0] += g1; gols_acum[i1][1] += g2;
    part_acum[i1][0] += 1; part_acum[i1][1] += 1;
    gols_acum[i2][2] += g2; gols_acum[i2][3] += g1;
    part_acum[i2][2] += 1; part_acum[i2][3] += 1;
  }

  NumericVector camp(n_times, 0.0), liber(n_times, 0.0), sul(n_times, 0.0), reb(n_times, 0.0);
  int n_jogos_futuros = (n_rodadas - rodada_inicio + 1) * n_partidas;
  NumericVector pvm_rodada(n_jogos_futuros, 0.0), emp_rodada(n_jogos_futuros, 0.0), pvv_rodada(n_jogos_futuros, 0.0);
  NumericVector res1_media(n_jogos_futuros, 0.0), res2_media(n_jogos_futuros, 0.0);

  for (int s = 0; s < nsim; ++s) {

    IntegerVector gfm_sim = clone(GFM);
    IntegerVector gsm_sim = clone(GSM);
    IntegerVector gfv_sim = clone(GFV);
    IntegerVector gsv_sim = clone(GSV);

    std::vector<std::vector<int>> g_acum = gols_acum;
    std::vector<std::vector<int>> p_acum = part_acum;

    int idx_rodada = 0;

    for (int i = rodada_inicio; i <= n_rodadas; ++i) {
      int j = n_partidas * (i - 1) + 1;
      std::vector<double> lfm(n_times), lsm(n_times), lfv(n_times), lsv(n_times);

      for (int t = 0; t < n_times; ++t) {
        lfm[t] = (g_acum[t][0] + meanCBPfm) / (p_acum[t][0] + 1.0);
        lsm[t] = (g_acum[t][1] + meanCBPsm) / (p_acum[t][1] + 1.0);
        lfv[t] = (g_acum[t][2] + meanCBPfv) / (p_acum[t][2] + 1.0);
        lsv[t] = (g_acum[t][3] + meanCBPsv) / (p_acum[t][3] + 1.0);
      }

      for (int r = j; r <= (j + n_partidas - 1); ++r) {
        int r_idx = r - 1;
        std::string t1 = as<std::string>(Time1[r_idx]);
        std::string t2 = as<std::string>(Time2[r_idx]);
        int i1 = idx[t1]; int i2 = idx[t2];

        double lambda_m = lfm[i1] + lsv[i2];
        double lambda_v = lsm[i1] + lfv[i2];

        NumericVector q = NumericVector::create(0, 1, 2, 3, 4, 5);
        NumericVector escm(6), escv(6);
        for (int k = 0; k < 6; ++k) {
          double kk = std::floor(2.0 * q[k]);
          escm[k] = R::ppois(kk, lambda_m, true, false);
          escv[k] = R::ppois(kk, lambda_v, true, false);
        }

        int resm = simular_gols_time(R::runif(0, 1), escm);
        int resv = simular_gols_time(R::runif(0, 1), escv);

        gfm_sim[r_idx] = resm; gsm_sim[r_idx] = resv;
        gfv_sim[r_idx] = resv; gsv_sim[r_idx] = resm;

        g_acum[i1][0] += resm; g_acum[i1][1] += resv;
        p_acum[i1][0] += 1; p_acum[i1][1] += 1;
        g_acum[i2][2] += resv; g_acum[i2][3] += resm;
        p_acum[i2][2] += 1; p_acum[i2][3] += 1;

        pvm_rodada[idx_rodada] += (resm > resv) ? 1.0 / nsim : 0.0;
        emp_rodada[idx_rodada] += (resm == resv) ? 1.0 / nsim : 0.0;
        pvv_rodada[idx_rodada] += (resm < resv) ? 1.0 / nsim : 0.0;
        res1_media[idx_rodada] += resm / (double)nsim;
        res2_media[idx_rodada] += resv / (double)nsim;

        idx_rodada++;
      }
    }

    // Classificacao
    std::map<std::string, int> pontos, vitorias, gols_pro, gols_contra;
    for (int i = 0; i < n_times; ++i) {
      std::string t = as<std::string>(times[i]);
      pontos[t] = 0; vitorias[t] = 0; gols_pro[t] = 0; gols_contra[t] = 0;
    }

    int total_jogos = n_rodadas * n_partidas;
    for (int r = 0; r < total_jogos; ++r) {
      if (gfm_sim[r] == NA_INTEGER) continue;
      std::string t1 = as<std::string>(Time1[r]);
      std::string t2 = as<std::string>(Time2[r]);
      int g1 = gfm_sim[r]; int g2 = gfv_sim[r];

      gols_pro[t1] += g1; gols_contra[t1] += g2;
      gols_pro[t2] += g2; gols_contra[t2] += g1;

      if (g1 > g2) { pontos[t1] += 3; vitorias[t1] += 1; }
      else if (g1 < g2) { pontos[t2] += 3; vitorias[t2] += 1; }
      else { pontos[t1] += 1; pontos[t2] += 1; }
    }

    std::vector<std::string> times_ordenados(n_times);
    for (int i = 0; i < n_times; ++i) times_ordenados[i] = as<std::string>(times[i]);

    std::sort(times_ordenados.begin(), times_ordenados.end(),
              [&](const std::string& a, const std::string& b) {
                if (pontos[a] != pontos[b]) return pontos[a] > pontos[b];
                if (vitorias[a] != vitorias[b]) return vitorias[a] > vitorias[b];
                int sg_a = gols_pro[a] - gols_contra[a];
                int sg_b = gols_pro[b] - gols_contra[b];
                if (sg_a != sg_b) return sg_a > sg_b;
                if (gols_pro[a] != gols_pro[b]) return gols_pro[a] > gols_pro[b];
                return gols_contra[a] < gols_contra[b];
              });

    camp[idx[times_ordenados[0]]] += 1.0 / nsim;

    int n_vagas_libertadores = 5;
    bool tem_copa = (copa_str != "NULL" && copa_str != "");
    bool tem_lib  = (lib_str != "NULL" && lib_str != "");

    if (tem_copa) {
      bool copa_no_g5 = false;
      for (int k = 0; k < 5; ++k) if (times_ordenados[k] == copa_str) { copa_no_g5 = true; break; }
      if (!copa_no_g5) n_vagas_libertadores++;
    }

    if (tem_lib) {
      bool lib_no_g5 = false;
      for (int k = 0; k < 5; ++k) if (times_ordenados[k] == lib_str) { lib_no_g5 = true; break; }
      if (!lib_no_g5 && lib_str != copa_str) n_vagas_libertadores++;
    }

    for (const auto& sul_time : sul_list) {
      bool sul_no_g5 = false;
      for (int k = 0; k < 5; ++k) if (times_ordenados[k] == sul_time) { sul_no_g5 = true; break; }
      if (!sul_no_g5 && sul_time != copa_str && sul_time != lib_str) n_vagas_libertadores++;
    }

    for (int k = 0; k < n_vagas_libertadores; ++k) {
      liber[idx[times_ordenados[k]]] += 1.0 / nsim;
    }

    if (tem_copa) liber[idx[copa_str]] = 1.0;
    if (tem_lib)  liber[idx[lib_str]] = 1.0;
    for (const auto& sul_time : sul_list) liber[idx[sul_time]] = 1.0;

    int count_sul = 0;
    for (int k = 0; k < 20; ++k) {
      std::string time_atual = times_ordenados[k];
      if (k >= 16) break;

      bool na_libertadores = (k < n_vagas_libertadores) || (time_atual == copa_str) || (time_atual == lib_str);
      if (!na_libertadores) {
        for (const auto& sul_time : sul_list) {
          if (time_atual == sul_time) { na_libertadores = true; break; }
        }
      }

      if (na_libertadores) continue;

      if (count_sul < 6) {
        sul[idx[time_atual]] += 1.0 / nsim;
        count_sul++;
      }
    }

    for (int k = 16; k < 20; ++k) reb[idx[times_ordenados[k]]] += 1.0 / nsim;

    // ATUALIZA A BARRA DE PROGRESSO (a cada 100 simulacoes)
    if (progresso && (s % 100 == 0)) {
      setTxtProgressBar(pb, s + 1);
    }

    // Permite interromper a execucao (evita travar o RStudio)
    if ((s + 1) % 1000 == 0) {
      Rcpp::checkUserInterrupt();
    }
  }

  if (progresso) {
    setTxtProgressBar(pb, nsim);
  }

  return List::create(
    _["Time"] = times, _["Camp"] = camp, _["Liber"] = liber,
      _["Sul"] = sul, _["Reb"] = reb, _["PVM"] = pvm_rodada,
        _["EMP"] = emp_rodada, _["PVV"] = pvv_rodada,
        _["Res1"] = res1_media, _["Res2"] = res2_media
  );
}
