#' Previsao de resultados do Campeonato Brasileiro (CBA)
#'
#' Gera previsoes de partidas do Campeonato Brasileiro a partir de medias
#' de gols (feitos/sofridos como mandante e visitante) e de
#' competicoes paralelas (Copa do Brasil, Libertadores, Sul-Americana).
#'
#' @param data Data frame com os jogos/rodadas do campeonato. Deve conter
#'   as colunas de mandante, visitante e a rodada correspondente.
#' @param rodada Inteiro indicando o numero da rodada a ser prevista.
#' @param meanCBPfm Vetor numerico (ou escalar) com a media de gols
#'   feitos como mandante (CBP = Campeonato Brasileiro, f = feitos,
#'   m = mandante). Se NULL, utiliza o valor proveniente de lmedias.
#' @param meanCBPsm Vetor numerico (ou escalar) com a media de gols
#'   sofridos como mandante. Se NULL, utiliza lmedias.
#' @param meanCBPfv Vetor numerico (ou escalar) com a media de gols
#'   feitos como visitante. Se NULL, utiliza lmedias.
#' @param meanCBPsv Vetor numerico (ou escalar) com a media de gols
#'   sofridos como visitante. Se NULL, utiliza lmedias.
#' @param lmedias Lista com as medias pre-calculadas (por padrao
#'   medias(cbfsa2026)), contendo os elementos meanCBPfm,
#'   meanCBPsm, meanCBPfv e meanCBPsv. Usada como fonte padrao
#'   quando os argumentos meanCBP* sao NULL.
#' @param nsim Inteiro com o numero de simulacoes (Monte Carlo) a serem
#'   realizadas para a rodada.
#' @param CopaBR Vetor/objeto opcional com informacoes de quais clubes ja estao
#' classificados para a copa do Brasil (usar as siglas  dos clubes contidas no objeto
#' `cbfsa*`). Se NULL, ignora-se esse ajuste.
#' @param Lib com informacoes de quais clubes ja estao
#' classificados para a Libertadores (usar as siglas dos clubes contidas no objeto
#' `cbfsa*`). Se NULL, ignora-se esse ajuste.
#' @param Sul com informacoes de quais clubes ja estao
#' classificados para a copa Sulamericana (usar as siglas dos clubes contidas no objeto
#' `cbfsa*`). Se NULL, ignora-se esse ajuste.
#' @param progresso Logico. Se TRUE (padrao), exibe barra/indicador de
#'   progresso durante as simulacoes. Se FALSE, suprime a saida.
#'
#' @return Lista (ou data frame, conforme implementacao) com as previsoes
#'   da rodada especificada, incluindo probabilidades/estimativas de
#'   placares para cada partida.
#'
#' @details
#' A funcao utiliza as medias de gols como parametros de entrada para
#' modelar a distribuicao de gols de cada equipe (tipicamente via
#' distribuicao similar a Poisson). As medias podem ser fornecidas
#' individualmente ou obtidas de `lmedias`. Competicoes paralelas
#' (CopaBR, Lib, Sul) podem ser usadas para ajustar o desempenho
#' esperado das equipes envolvidas.
#'
#' @examples
#' \dontrun{
#' # Previsao da rodada 10 usando as medias padrao do campeonato de
#' # 2025. A ideia eh fazer a previsao para 2026.
#' prev <- prevCBA(data = cbfsa2026$resultados, rodada = 10, nsim = 1000)
#'
#' # Previsao com medias customizadas
#' prev <- prevCBA(
#'   data = cbfsa2026$resultados,
#'   rodada = 10,
#'   meanCBPfm = 1.6,
#'   meanCBPsm = 0.9,
#'   meanCBPfv = 1.1,
#'   meanCBPsv = 1.4,
#'   nsim = 1000,
#'   progresso = FALSE
#' )
#' }
#'
#' @seealso `medias()` para o calculo das medias utilizadas como padrao.
#'
#' @importFrom tibble as_tibble
#'
#' @export
prevCBA <- function(data, rodada, meanCBPfm = NULL, meanCBPsm = NULL,
                    meanCBPfv = NULL, meanCBPsv = NULL, lmedias = medias(cbfsa2026), nsim,
                    CopaBR = NULL, Lib = NULL, Sul = NULL,
                    progresso = TRUE) {

  # Lista de medias geral de gols
  if(!is.null(lmedias)) {
    meanCBPfm <- lmedias$meanCBPfm
    meanCBPsm <- lmedias$meanCBPsm
    meanCBPfv <- lmedias$meanCBPfv
    meanCBPsv <- lmedias$meanCBPsv
  }

  class <- classific(data, rodada = rodada)
  times <- class$Time

  n_partidas <- length(data$Rodada[data$Rodada == 1])
  n_rodadas  <- max(data$Rodada)

  copa_arg <- if (is.null(CopaBR)) "NULL" else CopaBR
  lib_arg  <- if (is.null(Lib)) "NULL" else Lib
  sul_arg  <- if (is.null(Sul)) character(0) else as.character(Sul)

  # Marca o tempo de inicio
  tempo_inicio <- Sys.time()

  # Cria a barra de progresso no R
  if (progresso) {
    cat("\nSimulando os dados...\n")
    cat(paste0("Total de simulacoes: ", nsim, "\n\n"))
    pb <- utils::txtProgressBar(min = 0, max = nsim, style = 3)
    on.exit(close(pb), add = TRUE) # Garante que fecha ao final
  } else {
    pb <- NULL
  }

  resultado_cpp <- sim_cpp(
    times = times,
    Rodada = as.integer(data$Rodada),
    Time1 = as.character(data$Time1),
    Time2 = as.character(data$Time2),
    GFM = as.integer(data$GFM),
    GSM = as.integer(data$GSM),
    GFV = as.integer(data$GFV),
    GSV = as.integer(data$GSV),
    rodada_inicio = rodada,
    n_partidas = n_partidas,
    n_rodadas = n_rodadas,
    meanCBPfm = meanCBPfm, meanCBPsm = meanCBPsm,
    meanCBPfv = meanCBPfv, meanCBPsv = meanCBPsv,
    nsim = nsim,
    CopaBR = copa_arg,
    Lib = lib_arg,
    Sul = sul_arg,
    progresso = progresso,
    pb = pb # Passa o objeto pb criado no R
  )

  # Calcula o tempo decorrido
  tempo_fim <- Sys.time()
  tempo_decorrido <- difftime(tempo_fim, tempo_inicio, units = "secs")

  if (progresso) {
    cat("\n\nSimulacao concluida!\n")
    cat(paste0("Tempo de simulacao: ", round(tempo_decorrido, 2), " segundos\n\n"))
  }

  # Tabela 1
  res <- data.frame(
    Time = resultado_cpp$Time,
    Camp = resultado_cpp$Camp,
    Liber = resultado_cpp$Liber,
    Sul = resultado_cpp$Sul,
    Reb = resultado_cpp$Reb
  )

  # CORRECAO TABELA 2: Preencher com TODAS as rodadas futuras
  jogos_futuros <- data[data$Rodada >= rodada, c("Rodada", "Time1", "Time2")]

  prevprob <- data.frame(
    Rodada = jogos_futuros$Rodada,
    Time1 = jogos_futuros$Time1,
    Time2 = jogos_futuros$Time2,
    PVM = round(resultado_cpp$PVM, 4),
    EMP = round(resultado_cpp$EMP, 4),
    PVV = round(resultado_cpp$PVV, 4)
  )

  # CORRECAO TABELA 3: Preencher com TODAS as rodadas futuras
  prevjogos <- data.frame(
    Rodada = data$Rodada,
    Time1 = data$Time1,
    res1 = data$GFM,
    x = "x",
    res2 = data$GFV,
    Time2 = data$Time2
  )

  idx_futuro <- which(prevjogos$Rodada >= rodada)

  # As medias de gols do C++ ja vem na mesma ordem dos jogos futuros
  prevjogos$res1[idx_futuro] <- round(resultado_cpp$Res1, 2)
  prevjogos$res2[idx_futuro] <- round(resultado_cpp$Res2, 2)

  rownames(res) <- 1:20

  # Retorna a Tabela 3 filtrada a partir da rodada
  prevjogos_filtrado <- prevjogos[-c(1:(rodada * 10 - 10)), ]

  tabelas <- list(
    "Classificacao do campeonato brasileiro" = classificacao(data, rodada),
    "Tabela de probabilidades para Campeao/Libertadores/Sulamericana/Rebaixamento" = res,
    "Tabela de probabilidades da rodada" = as_tibble(prevprob),
    "Tabela de media de gols nas partidas" = as_tibble(prevjogos_filtrado)
  )

  return(tabelas)
}
