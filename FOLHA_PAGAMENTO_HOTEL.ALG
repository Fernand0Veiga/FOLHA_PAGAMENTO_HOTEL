Algoritmo "Folha_Pagamento_Hotel"

Var
   codigo, horas: inteiro
   turno, categoria: caractere
   salario_minimo, valor_hora, perc_hora: real
   salario_inicial, auxilio_alimento, salario_final: real

Inicio
   // 1. Entrada de Dados Iniciais
   Escreva("Digite o valor do Salário Mínimo Estadual: R$ ")
   Leia(salario_minimo)
   Escreval("-------------------------------------------")
   Escreva("Código do funcionário: ")
   Leia(codigo)
   Escreva("Número de horas trabalhadas: ")
   Leia(horas)
   Escreva("Turno (M-Matutino, V-Vespertino, N-Noturno): ")
   Leia(turno)
   Escreva("Categoria (G-Gerente, F-Funcionário): ")
   Leia(categoria)

   // 2. Cálculo do Valor da Hora (Seleção Múltipla + Encadeado)
   // Transformamos em maiúsculo para evitar erros de digitação
   turno <- maiusc(turno)
   categoria <- maiusc(categoria)

   Escolha (categoria)
   caso "G"
      se (turno = "N") entao
         perc_hora <- 0.06 // 6%
      senao
         perc_hora <- 0.04 // 4% (M ou V)
      fimse
   caso "F"
      se (turno = "N") entao
         perc_hora <- 0.02 // 2%
      senao
         perc_hora <- 0.01 // 1% (M ou V)
      fimse
   fimescolha

   valor_hora <- salario_minimo * perc_hora
   salario_inicial <- valor_hora * horas

   // 3. Cálculo do Auxílio-Alimentação (Seleção Composta Encadeada)
   se (salario_inicial <= 800.00) entao
      auxilio_alimento <- salario_inicial * 0.25
   senao
      se (salario_inicial <= 1200.00) entao
         auxilio_alimento <- salario_inicial * 0.20
      senao
         auxilio_alimento <- salario_inicial * 0.15
      fimse
   fimse

   salario_final <- salario_inicial + auxilio_alimento

   // 4. Saída de Resultados
   Escreval("===========================================")
   Escreval("Código do Funcionário: ", codigo)
   Escreval("Horas Trabalhadas: ", horas)
   Escreval("Valor da Hora: R$ ", valor_hora:2:2)
   Escreval("Salário Inicial: R$ ", salario_inicial:2:2)
   Escreval("Auxílio Alimentação: R$ ", auxilio_alimento:2:2)
   Escreval("SALÁRIO FINAL: R$ ", salario_final:2:2)
   Escreval("===========================================")

Fimalgoritmo
