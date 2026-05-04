# GrK Cheques - Sistema de Assinatura Interativa

Um sistema utilitário de interface (NUI) que adiciona imersão aos pagamentos do servidor. Em vez de simplesmente receber dinheiro na conta de forma invisível, o jogador recebe um cheque físico na tela, gerando uma assinatura animada baseada no nome do seu personagem.

## 📌 Características
- **Interface UI/UX Realista:** Design limpo simulando um cheque bancário (Banco BOX).
- **Assinatura Dinâmica:** O sistema lê o nome e sobrenome do personagem e gera uma animação de assinatura em tempo real (SVG stroke-dash).
- **Sistema Anti-Tranca (Timeout):** O jogador tem 45 segundos para clicar e assinar. Caso ele não faça nada (ou o jogo trave), o cheque é auto-assinado e a interface se fecha, evitando que ele fique preso na tela.
- **Exportações Práticas:** Criado para ser um script "Library/Utilitário". Você pode chamar essa tela através de qualquer outro script (client ou server) com apenas 1 linha de código.
- **Efeitos Sonoros:** Som de caneta escrevendo no papel durante a animação da assinatura.

## 📦 Dependências
- `vrp` (Framework base)

## 🛠️ Instalação

1. Coloque a pasta do script na sua base (resources). *O nome da pasta não interfere no funcionamento.*
2. Certifique-se de que o arquivo de fonte `caixa.ttf` está presente dentro da pasta `html/` (caso contrário, a fonte dos números não carregará corretamente).
3. Adicione o script no seu `server.cfg`:
   ```text
   ensure nome_da_pasta
💻 Como Utilizar (Exports)
Este script não faz nada sozinho, ele foi feito para ser chamado por outros scripts (ex: quando o jogador finaliza uma rota de lixeiro e vai receber o pagamento). Você pode chamá-lo tanto pelo Client-Side quanto pelo Server-Side.

Substitua nome_da_pasta pelo nome real da pasta onde você colocou o script.

Exemplo via Client-Side (Recomendado)
O client-side utiliza promises, ou seja, o código vai pausar (yield) até o jogador terminar de assinar o cheque na tela.

Lua
-- Em qualquer script Client-Side:
local assinou = exports["nome_da_pasta"]:RequestSign({
    amount = "5.000,00",          -- Valor em números
    words  = "Cinco mil reais"    -- Valor por extenso
})

if assinou then
    -- Aqui você aciona um evento para o servidor dar o dinheiro para o jogador
    TriggerServerEvent("meu_script:pagarTrabalho")
end
Exemplo via Server-Side
O server-side utiliza um callback. O código dentro da função só será executado quando o jogador assinar o cheque lá no client.

Lua
-- Em qualquer script Server-Side:
exports["nome_da_pasta"]:OpenCheck(source, {
    amount = "15.500,00",
    words  = "Quinze mil e quinhentos reais"
}, function(assinou)
    if assinou then
        -- Se assinou, dá o dinheiro para ele
        local Passport = vRP.Passport(source)
        vRP.GiveBank(Passport, 15500)
        TriggerClientEvent("Notify", source, "sucesso", "Cheque compensado com sucesso!")
    end
end)
⚙️ Adaptação de Funções do vRP
Se você utiliza uma base vRPex mais antiga, precisará adaptar a função que busca o nome do personagem dentro de server-side/check_server.lua (linha 16).

Como está no script (Bases Network/Creative recentes):

Lua
local Identity = vRP.Identity(Passport)
local Name     = tostring(Identity.Name     or "")
local Lastname = tostring(Identity.Lastname or "")
Como adaptar para vRPex antigo:

Lua
local Identity = vRP.getUserIdentity(Passport)
local Name     = tostring(Identity.name     or "")
local Lastname = tostring(Identity.firstname or "")
Suporte
Para problemas técnicos, dúvidas de integração ou erros na NUI, abra um ticket no Discord da GrK Development.
