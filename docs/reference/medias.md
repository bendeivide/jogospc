# Media geral de gols do campeonato brasileiro

Funcao que retorna a media geral de gols feitos como mandantes e
visitante, bem como gols sofridos como mandante e visitante

## Usage

``` r
medias(bd)
```

## Arguments

- bd:

  df na base de dados do pacote (`cbfsa2026`, por exemplo).

## Details

A funcao retorna uma lista com as quatro media gerais da nossa base de
simulacao para o campeonato brasileiro, media de gols feitos como
mandante e vistante, e media de gols sofridos como mandante e visitante

## Examples

``` r
# Media geral para o campeonato brasileiro, serie A, de 2025
medias(cbfsa2025)
#> $meanCBPfm
#> [1] 1.526316
#> 
#> $meanCBPsm
#> [1] 0.9973684
#> 
#> $meanCBPsv
#> [1] 1.526316
#> 
#> $meanCBPfv
#> [1] 0.9973684
#> 

```
