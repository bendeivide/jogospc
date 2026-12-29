# Imprimir objeto jogospc

Metodo de impressao (S3) para objetos da classe jogospc. Exibe o
conteudo do objeto de acordo com o atributo output, que indica o tipo de
saida a ser renderizada (por exemplo, tabelas do Campeonato Brasileiro).

## Usage

``` r
# S3 method for class 'jogospc'
print(x, ...)
```

## Arguments

- x:

  Objeto da classe jogospc a ser impresso.

- ...:

  Argumentos adicionais (nao utilizados atualmente).

## Value

Invisivelmente, o proprio objeto x. A funcao e chamada principalmente
pelo efeito colateral de imprimir o conteudo no console.

## Details

O atributo output do objeto x determina qual funcao de saida sera
utilizada. Atualmente, esta funcao esta implentada em
[`classificacao()`](classificacao.md), em que um dos elementos e o
resultado da classificacao no campeonato. Outros valores de output podem
ser adicionados ao switch conforme novas saidas forem implementadas.

## Examples

``` r
# Carregando o pacote
library(jogospc)
# Gerando a tabela da classificacao do CBA
## com linhas coloridas e legenda
classificacao(cbfsa2026$resultados, 10)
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
