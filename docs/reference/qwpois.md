# Funcao de Quantis da W-Poisson

Calcula o quantil q tal que P(W \<= q) = p para a variavel aleatoria W =
(X1 + X2)/2, onde X1 ~ Poisson(lambda1) e X2 ~ Poisson(lambda2) sao
independentes.

## Usage

``` r
qwpois(p, lambda1, lambda2, lower.tail = TRUE, log.p = FALSE)
```

## Arguments

- p:

  vetor de probabilidades (0 \<= p \<= 1)

- lambda1:

  parametro da primeira Poisson (lambda1 \> 0)

- lambda2:

  parametro da segunda Poisson (lambda2 \> 0)

- lower.tail:

  se TRUE, calcula o quantil de P(W \<= q); se FALSE, de P(W \> q)

- log.p:

  se TRUE, p e interpretado como logaritmo da probabilidade

## Value

vetor de quantis

## Examples

``` r
qwpois(c(0.1, 0.25, 0.5, 0.75, 0.9), lambda1 = 2, lambda2 = 3)
#> [1] 1.0 1.5 2.5 3.0 4.0
```
