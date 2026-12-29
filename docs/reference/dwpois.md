# Funcao de Probabilidade da Distribuicao W-Poisson

Calcula a probabilidade P(W = x) para a variavel aleatoria W = (X1 +
X2)/2, onde X1 ~ Poisson(lambda1) e X2 ~ Poisson(lambda2) sao
independentes.

## Usage

``` r
dwpois(x, lambda1, lambda2, log = FALSE)
```

## Arguments

- x:

  vetor de valores (multiplos de 0.5: 0, 0.5, 1, 1.5, ...)

- lambda1:

  parametro da primeira Poisson (lambda1 \> 0)

- lambda2:

  parametro da segunda Poisson (lambda2 \> 0)

- log:

  se TRUE, retorna o logaritmo da probabilidade

## Value

vetor de probabilidades P(W = x)

## Examples

``` r
dwpois(c(0, 0.5, 1, 1.5, 2), lambda1 = 2, lambda2 = 3)
#> [1] 0.006737947 0.033689735 0.084224337 0.140373896 0.175467370
```
