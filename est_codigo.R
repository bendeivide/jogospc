# Pacote
library(jogospc)

# CBF - Serie A 2026
# Argumentos da funcao
meanCBPfm = 1.38
meanCBPsm = 1.04
meanCBPfv = 1.04
meanCBPsv = 1.38
nsim = 20000
CopaBR = "COR"
Lib = "GRE"
Sul = "REM"
rodada = 35
data = cbfsa2026$resultados

res <- prevCBA(data, rodada = 5, nsim = nsim)

# Marca o tempo de inicio
tempo_inicio <- Sys.time()
res <- prevCBA(data, rodada, meanCBPfm, meanCBPsm,
               meanCBPfv, meanCBPsv, nsim, CopaBR = "COR",
               Lib = "GRE", Sul = c("REM", "CHA"), progresso = FALSE)
tempo_fim <- Sys.time()
difftime(tempo_fim, tempo_inicio, units = "secs")













