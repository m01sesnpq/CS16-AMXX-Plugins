# AntiDivulgacaoIP v1.0

Plugin para Counter-Strike 1.6 desenvolvido por ExodroN utilizando AMX Mod X.

## Descrição
Impede a divulgação de endereços IP de outros servidores no chat, aplicando banimento automático de 15 minutos ao jogador infrator.

## Funcionalidades
- Monitora o chat público e da equipe (`say` e `say_team`).
- Detecta padrões de endereços IPv4.
- Aplica banimento temporário de 15 minutos.
- Permite alterar o tempo de banimento no código-fonte.

## Informações
- Autor: ExodroN
- Versão: 1.0
- Plataforma: Counter-Strike 1.6
- Mod: AMX Mod X

## Instalação
1. Compile o arquivo `.sma` para `.amxx`.
2. Coloque o `.amxx` em `addons/amxmodx/plugins/`.
3. Adicione o nome do plugin em `addons/amxmodx/configs/plugins.ini`.
4. Reinicie o servidor ou carregue o plugin.
