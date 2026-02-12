
# Sales Order Approval & Integration

Extensão em AL para Microsoft Dynamics 365 Business Central que controla
aprovação de pedidos e integração com API externa.

## Objetivo
Bloquear pedidos acima de um limite, exigir aprovação e, após aprovado,
enviar o documento para um sistema externo, registrando auditoria.

## Arquitetura
Eventos -> Aprovação -> Integração REST -> Log

## Cenário de Uso
1. Pedido criado.
2. Se valor alto, bloqueia.
3. Supervisor aprova.
4. Envia para API.
5. Grava resultado.

## Como publicar
Abra no VS Code e pressione Ctrl+F5 em um sandbox.

## Estrutura
Veja a pasta src para organização por responsabilidade.
