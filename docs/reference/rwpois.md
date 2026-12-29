# Geracao de Numeros Aleatorios da W-Poisson

Gera n numeros aleatorios da distribuicao de W = (X1 + X2)/2, onde X1 ~
Poisson(lambda1) e X2 ~ Poisson(lambda2) sao independentes.

## Usage

``` r
rwpois(n, lambda1, lambda2)
```

## Arguments

- n:

  numero de observacoes a serem geradas

- lambda1:

  parametro da primeira Poisson (lambda1 \> 0)

- lambda2:

  parametro da segunda Poisson (lambda2 \> 0)

## Value

vetor de n numeros aleatorios

## Examples

``` r
set.seed(123)
amostra <- rwpois(1000, lambda1 = 2, lambda2 = 3)
mean(amostra)
#> [1] 2.493
var(amostra)
#> [1] 1.220171
```
