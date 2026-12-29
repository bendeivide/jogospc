# R/globals.R
# Declaracao de variaveis globais usadas em NSE (dplyr, data.table, etc.)
# para evitar NOTEs do R CMD check.

utils::globalVariables(
  c(
    # Colunas usadas em classific / classificacao
    "Time1", "Time2", "Time", "Class",
    "P", "J", "V", "E", "D",
    "GP", "GC", "SG", "Rodada",
    "GFM", "GSM", "GFV", "GSV",
    "GF", "GS",
    # Objeto do pacote referenciado dentro de funcao
    "cbfsa2026"
  )
)
