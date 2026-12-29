# Classificacao

Funcao que gera a classificacao para uma referida rodada.

## Usage

``` r
classificacao(bd, rodada)
```

## Arguments

- bd:

  df na base de dados do pacote (cbfsa2026, por exemplo).

- rodada:

  rodada para gerar a classificacao.

## Value

a classificacao no inicio da rodada.

## Details

A base de dados do argumento `bd` esta nas bases de dados do pacote. Por
exemplo, para usar a base de dados do campeonato brasileiro serie A de
2025 (`cbfsa2025`), e verificar a classificacao dos clubes na 21 rodada,
basta usar `classificacao(bd = cbfsa2025$resultados, rodada = 21)`.

## Examples

``` r
# Rodada 10 do campeonato brasileiro de 2026
classificacao(bd = cbfsa2026$resultados, rodada = 10)
#>    Class Time  P  J V E D GP GC SG 
#> 1      1  PAL 25 10 8 1 1 21 10 11 
#> 2      2  FLA 20 10 6 2 2 18  9  9 
#> 3      3  SAO 20 10 6 2 2 15  7  8 
#> 4      4  FLU 20 10 6 2 2 17 11  6 
#> 5      5  BAH 20 10 6 2 2 15  9  6 
#> 6      6  CAP 16 10 5 1 4 15 13  2 
#> 7      7  CFC 15 10 4 3 3 11 10  1 
#> 8      8  CAM 14 10 4 2 4 14 12  2 
#> 9      9  RBB 14 10 4 2 4 10 10  0 
#> 10    10  BOT 13 10 4 1 5 16 19 -3 
#> 11    11  GRE 12 10 3 3 4 14 14  0 
#> 12    12  VAS 12 10 3 3 4 15 16 -1 
#> 13    13  INT 12 10 3 3 4  9 10 -1 
#> 14    14  VIT 12 10 3 3 4  9 14 -5 
#> 15    15  SAN 10 10 2 4 4 13 16 -3 
#> 16    16  COR 10 10 2 4 4  8 11 -3 
#> 17    17  CHA  8 10 1 5 4 10 18 -8 
#> 18    18  REM  7 10 1 4 5 10 17 -7 
#> 19    19  CRU  7 10 1 4 5 12 20 -8 
#> 20    20  MIR  6 10 1 3 6 10 16 -6 
#> 
#> Qualificacao/Rebaixamento: 
#>   ■ cyan - Fase de grupos da CONMEBOL Libertadores
#>   ■ yellow - Qualificatorias da CONMEBOL Libertadores
#>   ■ green - Fase de grupos da CONMEBOL Sudamericana
#>   ■ red - Rebaixamento

```
