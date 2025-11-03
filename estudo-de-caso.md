# Estudo de Caso — Reservas em Hotel 

## Contexto 
O Hotel Serra Azul deseja monitorar as reservas realizadas para entender a 
ocupação ao longo do tempo. 

## Público-Alvo 
Gerente de recepção e equipe administrativa. 

## Objetivo da Análise 
Exibir uma listagem simples com as reservas efetuadas, destacando o cliente, o tipo 
de quarto e o valor total da reserva. 

## Requisitos para o Relatório 
* Listar todas as reservas registradas; 
* Exibir colunas: Data da Reserva, Cliente, Tipo de Quarto, Valor da Reserva; 
* Ordenar por data da reserva. 

## Modelo Dimensional 
* **Fato**: f_reservas 
* **Dimensões**: 
    * d_cliente (nome, cidade) 
    * d_data (data, mês, ano)