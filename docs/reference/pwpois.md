# Funcao de Distribuicao Acumulada da W-Poisson

Calcula a probabilidade P(W \<= q) para a variavel aleatoria W = (X1 +
X2)/2, onde X1 ~ Poisson(lambda1) e X2 ~ Poisson(lambda2) sao
independentes.

## Usage

``` r
pwpois(q, lambda1, lambda2, lower.tail = TRUE, log.p = FALSE)
```

## Arguments

- q:

  vetor de quantis (valores reais)

- lambda1:

  parametro da primeira Poisson (lambda1 \> 0)

- lambda2:

  parametro da segunda Poisson (lambda2 \> 0)

- lower.tail:

  se TRUE, calcula P(W \<= q); se FALSE, P(W \> q)

- log.p:

  se TRUE, retorna o logaritmo da probabilidade

## Value

vetor de probabilidades acumuladas

## Examples

``` r
pwpois(c(0, 0.5, 1, 1.5, 2), lambda1 = 2, lambda2 = 3)
#> [1] 0.006737947 0.040427682 0.124652019 0.265025915 0.440493285
```
