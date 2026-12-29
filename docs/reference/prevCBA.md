# Previsao de resultados do Campeonato Brasileiro (CBA)

Gera previsoes de partidas do Campeonato Brasileiro a partir de medias
de gols (feitos/sofridos como mandante e visitante) e de competicoes
paralelas (Copa do Brasil, Libertadores, Sul-Americana).

## Usage

``` r
prevCBA(
  data,
  rodada,
  meanCBPfm = NULL,
  meanCBPsm = NULL,
  meanCBPfv = NULL,
  meanCBPsv = NULL,
  lmedias = medias(cbfsa2026),
  nsim,
  CopaBR = NULL,
  Lib = NULL,
  Sul = NULL,
  progresso = TRUE
)
```

## Arguments

- data:

  Data frame com os jogos/rodadas do campeonato. Deve conter as colunas
  de mandante, visitante e a rodada correspondente.

- rodada:

  Inteiro indicando o numero da rodada a ser prevista.

- meanCBPfm:

  Vetor numerico (ou escalar) com a media de gols feitos como mandante
  (CBP = Campeonato Brasileiro, f = feitos, m = mandante). Se NULL,
  utiliza o valor proveniente de lmedias.

- meanCBPsm:

  Vetor numerico (ou escalar) com a media de gols sofridos como
  mandante. Se NULL, utiliza lmedias.

- meanCBPfv:

  Vetor numerico (ou escalar) com a media de gols feitos como visitante.
  Se NULL, utiliza lmedias.

- meanCBPsv:

  Vetor numerico (ou escalar) com a media de gols sofridos como
  visitante. Se NULL, utiliza lmedias.

- lmedias:

  Lista com as medias pre-calculadas (por padrao medias(cbfsa2026)),
  contendo os elementos meanCBPfm, meanCBPsm, meanCBPfv e meanCBPsv.
  Usada como fonte padrao quando os argumentos meanCBP\* sao NULL.

- nsim:

  Inteiro com o numero de simulacoes (Monte Carlo) a serem realizadas
  para a rodada.

- CopaBR:

  Vetor/objeto opcional com informacoes de quais clubes ja estao
  classificados para a copa do Brasil (usar as siglas dos clubes
  contidas no objeto `cbfsa*`). Se NULL, ignora-se esse ajuste.

- Lib:

  com informacoes de quais clubes ja estao classificados para a
  Libertadores (usar as siglas dos clubes contidas no objeto `cbfsa*`).
  Se NULL, ignora-se esse ajuste.

- Sul:

  com informacoes de quais clubes ja estao classificados para a copa
  Sulamericana (usar as siglas dos clubes contidas no objeto `cbfsa*`).
  Se NULL, ignora-se esse ajuste.

- progresso:

  Logico. Se TRUE (padrao), exibe barra/indicador de progresso durante
  as simulacoes. Se FALSE, suprime a saida.

## Value

Lista (ou data frame, conforme implementacao) com as previsoes da rodada
especificada, incluindo probabilidades/estimativas de placares para cada
partida.

## Details

A funcao utiliza as medias de gols como parametros de entrada para
modelar a distribuicao de gols de cada equipe (tipicamente via
distribuicao similar a Poisson). As medias podem ser fornecidas
individualmente ou obtidas de `lmedias`. Competicoes paralelas (CopaBR,
Lib, Sul) podem ser usadas para ajustar o desempenho esperado das
equipes envolvidas.

## See also

[`medias()`](medias.md) para o calculo das medias utilizadas como
padrao.

## Examples

``` r
if (FALSE) { # \dontrun{
# Previsao da rodada 10 usando as medias padrao do campeonato de
# 2025. A ideia eh fazer a previsao para 2026.
prev <- prevCBA(data = cbfsa2026$resultados, rodada = 10, nsim = 1000)

# Previsao com medias customizadas
prev <- prevCBA(
  data = cbfsa2026$resultados,
  rodada = 10,
  meanCBPfm = 1.6,
  meanCBPsm = 0.9,
  meanCBPfv = 1.1,
  meanCBPsv = 1.4,
  nsim = 1000,
  progresso = FALSE
)
} # }
```
