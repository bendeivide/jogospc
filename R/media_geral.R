#' Media geral de gols do campeonato brasileiro
#'
#' Funcao que retorna a media geral de gols feitos como mandantes e visitante,
#' bem como gols sofridos como mandante e visitante
#'
#'
#' @param bd df na base de dados do pacote (`cbfsa2026`, por exemplo).
#'
#' @details
#' A funcao retorna uma lista com as quatro media gerais da nossa base de simulacao
#' para o campeonato brasileiro, media de gols feitos como mandante e vistante,
#' e media de gols sofridos como mandante e visitante
#'
#' @examples
#' # Media geral para o campeonato brasileiro, serie A, de 2025
#' medias(cbfsa2025)
#'
#'
#' @export
medias <- function(bd) {
  # Computo das medias dos gols
  mgols <- apply(bd$resultados[,4:7], 2, mean)
  names(mgols) <- NULL

  # Lista das medias
  return(
    medias <- list(
      meanCBPfm = mgols[1],
      meanCBPsm = mgols[2],
      meanCBPsv = mgols[3],
      meanCBPfv = mgols[4]
    )
  )
}
