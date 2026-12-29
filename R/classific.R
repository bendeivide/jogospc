#' Classificacao
#'
#' Funcao que gera a classificacao para uma referida rodada.
#'
#' @param bd df na base de dados do pacote (cbfsa2026, por exemplo).
#' @param rodada rodada para gerar a classificacao.
#'
#' @details
#' A base de dados do argumento `bd` esta nas bases de dados do pacote.
#' Por exemplo, para usar a base de dados do campeonato brasileiro serie A
#' de 2025 (`cbfsa2025`), e verificar a classificacao dos clubes na 21 rodada, basta usar
#' `classificacao(bd = cbfsa2025$resultados, rodada = 21)`.
#'
#'@examples
#' # Rodada 10 do campeonato brasileiro de 2026
#' classificacao(bd = cbfsa2026$resultados, rodada = 10)
#'
#'
#' @return a classificacao no inicio da rodada.
#'
#' @export
classificacao <- function(bd, rodada) {

  # lidar com a rodada 1.
  if (rodada == 1) {
    return(
      bd %>%
        dplyr::select(Time = Time1) %>%
        dplyr::slice(1:20) %>%
        dplyr::mutate(
          Class = 1:20,
          P = 0,
          J = 0,
          V = 0,
          E = 0,
          D = 0,
          GP = 0,
          GC = 0,
          SG = 0
        ) %>%
        dplyr::select(Class, Time, P, J, V, E, D, GP, GC, SG)
    )
  }

  # para as demais rodadas.
  aux <- bd %>%
    dplyr::filter(
      Rodada <= rodada,
      !is.na(GFM),
      !is.na(GSM),
      !is.na(GFV),
      !is.na(GSV)
    )

  aux2 <- dplyr::bind_rows(
    aux %>% dplyr::select(Time = Time1, GF = GFM, GS = GSM),
    aux %>% dplyr::select(Time = Time2, GF = GFV, GS = GSV)
  ) %>%
    dplyr::mutate(
      J = 1,
      V = GF > GS,
      E = GF == GS,
      D = GF < GS,
      P = 3*V + 1*E,
      GP = GF,
      GC = GS,
      SG = GF - GS
    ) %>%
    dplyr::group_by(Time) %>%
    dplyr::summarise_all(sum) %>%
    dplyr::arrange(dplyr::desc(P), dplyr::desc(V), dplyr::desc(SG), dplyr::desc(GP), GC) %>%
    dplyr::mutate(Class = 1:20) %>%
    dplyr::select(Class, Time, P, J, V, E, D, GP, GC, SG) %>%
    as.data.frame()

  # Atribuindo o obj aux2 atributos
  class(aux2) <- "jogospc"
  attr(aux2, "output") <- "tabcbfsa"

  # Retorno do objeto aux2
  return(aux2)
}


classific <- function(bd, rodada) {

  # lidar com a rodada 1.
  if (rodada == 1) {
    return(
      bd %>%
        dplyr::select(Time = Time1) %>%
        dplyr::slice(1:20) %>%
        dplyr::mutate(
          Class = 1:20,
          P = 0,
          J = 0,
          V = 0,
          E = 0,
          D = 0,
          GP = 0,
          GC = 0,
          SG = 0
        ) %>%
        dplyr::select(Class, Time, P, J, V, E, D, GP, GC, SG)
    )
  }

  # para as demais rodadas.
  aux <- bd %>%
    dplyr::filter(
      Rodada < rodada,
      !is.na(GFM),
      !is.na(GSM),
      !is.na(GFV),
      !is.na(GSV)
    )

  dplyr::bind_rows(
    aux %>% dplyr::select(Time = Time1, GF = GFM, GS = GSM),
    aux %>% dplyr::select(Time = Time2, GF = GFV, GS = GSV)
  ) %>%
    dplyr::mutate(
      J = 1,
      V = GF > GS,
      E = GF == GS,
      D = GF < GS,
      P = 3*V + 1*E,
      GP = GF,
      GC = GS,
      SG = GF - GS
    ) %>%
    dplyr::group_by(Time) %>%
    dplyr::summarise_all(sum) %>%
    dplyr::arrange(dplyr::desc(P), dplyr::desc(V), dplyr::desc(SG), dplyr::desc(GP), GC) %>%
    dplyr::mutate(Class = 1:20) %>%
    dplyr::select(Class, Time, P, J, V, E, D, GP, GC, SG) %>%
    as.data.frame()
}
