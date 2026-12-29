# sim <- function(data, rodada, n_partidas, n_rodadas, res,
#                 meanCBPfm = 1.38, meanCBPsm = 1.04,
#                 meanCBPfv = 1.04, meanCBPsv = 1.38, nsim = 1,
#                 CopaBR = NULL, Lib = NULL) {
#
#   # 1. Prepara os dados (sua funcao original em R)
#   prevdados <- criar_prevdados(data, rodada, n_partidas)
#
#   # Extrai os vetores para mandar para o C++ de forma otimizada
#   v_rodada <- as.integer(prevdados$Rodada)
#   v_time1  <- as.character(prevdados$Time1)
#   v_time2  <- as.character(prevdados$Time2)
#   v_gfm    <- as.integer(prevdados$GFM)
#   v_gsm    <- as.integer(prevdados$GSM)
#   v_gfv    <- as.integer(prevdados$GFV)
#   v_gsv    <- as.integer(prevdados$GSV)
#
#   # 2. Chama o C++ para simular as partidas
#   sim_res <- sim_cpp(
#     Rodada = v_rodada,
#     Time1 = v_time1,
#     Time2 = v_time2,
#     GFM = v_gfm,
#     GSM = v_gsm,
#     GFV = v_gfv,
#     GSV = v_gsv,
#     rodada_inicio = rodada,
#     n_partidas = n_partidas,
#     n_rodadas = n_rodadas,
#     meanCBPfm = meanCBPfm,
#     meanCBPsm = meanCBPsm,
#     meanCBPfv = meanCBPfv,
#     meanCBPsv = meanCBPsv
#   )
#
#   # 3. Atualiza o prevdados com os resultados simulados do C++
#   prevdados$GFM <- sim_res$GFM
#   prevdados$GSM <- sim_res$GSM
#   prevdados$GFV <- sim_res$GFV
#   prevdados$GSV <- sim_res$GSV
#
#   # 4. Calcula a classificacao final (rodada = 39) UMA VEZ
#   prevclass <- classific(prevdados, rodada = 39)
#
#   # 5. Atualiza o objeto 'res' de forma VETORIZADA (sem grep)
#   # O objeto 'res' tem as colunas: Time, Camp, Liber, Sul, Reb
#
#   # Campeao (posicao 1)
#   time_camp <- prevclass$Time[1]
#   res$Camp[res$Time == time_camp] <- res$Camp[res$Time == time_camp] + (1 / nsim)
#
#   # Posicoes para Libertadores (1 a 6, mas pode variar se CopaBR estiver no G6)
#   # Criamos um vetor logico para marcar quem entra na Libertadores
#   times_libertadores <- prevclass$Time[1:6]
#
#   # Se CopaBR for um time do G6, ele puxa a vaga do 7o colocado
#   if (!is.null(CopaBR) && CopaBR != "NULL") {
#     if (CopaBR %in% times_libertadores) {
#       times_libertadores <- prevclass$Time[1:7]
#     } else {
#       # Se CopaBR nao estiver no G6, ele mesmo entra na Libertadores (via copa)
#       times_libertadores <- c(times_libertadores, CopaBR)
#     }
#   }
#
#   # Se Lib for um time do G6, ele tambem entra
#   if (!is.null(Lib) && Lib != "NULL") {
#     if (!(Lib %in% times_libertadores)) {
#       times_libertadores <- c(times_libertadores, Lib)
#     }
#   }
#
#   # Atualiza Libertadores
#   for (t in times_libertadores) {
#     res$Liber[res$Time == t] <- res$Liber[res$Time == t] + (1 / nsim)
#   }
#
#   # Posicoes para Sulamericana (7 a 12, mas pode variar)
#   # A regra geral: times de 7 a 12 entram na Sulamericana
#   times_sul <- prevclass$Time[7:12]
#
#   # Remove times que ja estao na Libertadores (CopaBR ou Lib)
#   times_sul <- setdiff(times_sul, times_libertadores)
#
#   # Atualiza Sulamericana
#   for (t in times_sul) {
#     res$Sul[res$Time == t] <- res$Sul[res$Time == t] + (1 / nsim)
#   }
#
#   # Rebaixamento (17 a 20)
#   times_reb <- prevclass$Time[17:20]
#   for (t in times_reb) {
#     res$Reb[res$Time == t] <- res$Reb[res$Time == t] + (1 / nsim)
#   }
#
#   # 6. Calcula prevprob de forma vetorizada
#   x <- prevdados[prevdados$Rodada == rodada, ]
#   prevprob <- data.frame(
#     Rodada = x$Rodada,
#     Time1 = x$Time1,
#     Time2 = x$Time2,
#     PVM = as.integer(x$GFM > x$GSM) / nsim,
#     EMP = as.integer(x$GFM == x$GSM) / nsim,
#     PVV = as.integer(x$GFM < x$GSM) / nsim
#   )
#
#   # 7. Cria prevjogos
#   prevjogos <- data.frame(
#     Rodada = prevdados$Rodada,
#     Time1 = prevdados$Time1,
#     res1 = prevdados$GFM,
#     x = "x",
#     res2 = prevdados$GFV,
#     Time2 = prevdados$Time2
#   )
#
#   list(
#     prevprob = prevprob,
#     res = res,
#     jogos = prevjogos[-c(1:(rodada * 10 - 10)), ]
#   )
# }


############################
# Esta versao eh muito lenta
############################

# sim <- function(data, rodada, n_partidas, n_rodadas, res,
#                 meanCBPfm = 1.38, meanCBPsm = 1.04,
#                 meanCBPfv = 1.04, meanCBPsv = 1.38, nsim = 1,
#                 CopaBR = NULL, Lib = NULL) {
#
#   # 1. Prepara os dados (sua funcao original em R)
#   prevdados <- criar_prevdados(data, rodada, n_partidas)
#
#   # Extrai os vetores para mandar para o C++ de forma otimizada
#   v_rodada <- as.integer(prevdados$Rodada)
#   v_time1  <- as.character(prevdados$Time1)
#   v_time2  <- as.character(prevdados$Time2)
#   v_gfm    <- as.integer(prevdados$GFM)
#   v_gsm    <- as.integer(prevdados$GSM)
#   v_gfv    <- as.integer(prevdados$GFV)
#   v_gsv    <- as.integer(prevdados$GSV)
#
#   # 2. Chama o C++ para simular as partidas
#   sim_res <- sim_cpp(
#     Rodada = v_rodada,
#     Time1 = v_time1,
#     Time2 = v_time2,
#     GFM = v_gfm,
#     GSM = v_gsm,
#     GFV = v_gfv,
#     GSV = v_gsv,
#     rodada_inicio = rodada,
#     n_partidas = n_partidas,
#     n_rodadas = n_rodadas,
#     meanCBPfm = meanCBPfm,
#     meanCBPsm = meanCBPsm,
#     meanCBPfv = meanCBPfv,
#     meanCBPsv = meanCBPsv
#   )
#
#   # 3. Atualiza o prevdados com os resultados simulados do C++
#   prevdados$GFM <- sim_res$GFM
#   prevdados$GSM <- sim_res$GSM
#   prevdados$GFV <- sim_res$GFV
#   prevdados$GSV <- sim_res$GSV
#
#   # 4. Recria o objeto prevjogos (que no seu codigo R original
#   # era preenchido dentro do loop for)
#   prevjogos <- data.frame(
#     Rodada = prevdados$Rodada,
#     Time1 = prevdados$Time1,
#     res1 = prevdados$GFM,
#     x = "x",
#     res2 = prevdados$GFV,
#     Time2 = prevdados$Time2
#   )
#
#   # 5. Retorna os resultados usando as suas funcoes originais
#   list(
#     prevprob = atualizar_prevprob(prevdados, rodada, nsim),
#     res = atualizar_res(prevdados, res, nsim, CopaBR, Lib),
#     jogos = prevjogos[-c(1:(rodada * 10 - 10)),]
#   )
# }
