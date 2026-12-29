# DMC1 - Debug Menu / Room Select - Reverse Engineering Guide

> Arquivo gerado para guiar a análise com REA + Ghidra (12.1.4). Feito para continuar do ponto exato em qualquer sessão nova (inclusive com outra IA).
> 
> **Alvo:** `D:\SteamLibrary\steamapps\common\Devil May Cry HD Collection\dmc1.exe`  
> **SHA256:** `ff3c2e32166d181c8627f977731816dd1d60a14a16bb5f704251b81a649eed0b`  
> **Formato:** PE x64  
> **Image Base:** `0x140000000`  
> **PDB:** `dmc1.pdb` (GUID `da9f4eee-4442-406a-9bad-2ec3baba529f`) - Load state: unknown  
> **Funções (Ghidra):** ~4845 | **Strings (Ghidra):** ~4593

---

## 1) Objetivo

- Encontrar como ativar o **Debug Menu / Room Select** do DMC1 (HD Collection)
- Documentar endereço(s) de flag/condição, método de ativação (combo/botões) e como ligar via Cheat Engine/atalho
- Melhorar e manter o **Freecam** com esquema pedido: `WASD` = câmera/olhar (analógico direito), `Setas` = andar/strafe (analógico esquerdo), `Q/E` subir/descer, `F1` toggle

---

## 2) Arquivos relevantes nesta pasta

| Arquivo | Status | Notas |
| --- | --- | --- |
| `dmc1.exe` | Alvo | Binário sendo analisado pelo REA + Ghidra |
| `DMC1_Freecam_WASD_Camera_Arrows_Move_Fixed.ct` | **ATUAL - USAR ESTE** | Corrigido (protegido `decelFactor/vel/accel` nil). Controles: WASD câmera, Setas movimento, Q/E subir/descer, F1 toggle, Shift/Ctrl/Scroll |
| `DMC1_Freecam_Mouse_GVBN_v2.ct` | Alternativo | Mouse look + G/V/B/N |
| `DMC1 Swim Free Camera Final.ct` | Antigo | Referência |
| `DMC1_DebugMenu_RoomSelect_ReverseEngineering_Guide.md` | **ESTE GUIA** | Documentação viva da análise |

---

## 3) Strings de menu encontradas

| Endereço | String | Observação |
| --- | --- | --- |
| `0x1405fae00` | `\data\dmc1\Etc\select.t32.prd` | Tela/arquivo relacionado ao "select" |
| `0x1405faba0` | `\data\dmc1\Etc\Title.tm2.prd` | Tela/arquivo relacionado ao Title/Menu |

`trace_feature` confirmou:
- `0x1405fae00` referenciado por `0x14059acf8` (área de dados)
- `0x1405faba0` referenciado por `0x14059ac60` (área de dados)

---

## 4) Tabelas de ponteiros (decodificadas)

As strings não são referenciadas diretamente por código, mas por **tabelas**. Li os bytes em little-endian.

### Tabela A - `0x14059acf8`

Lido: `00 ae 5f 40 01 00 00 00 20 ae 5f 40 01 00 00 00 ...`

| Offset | Valor LE (QWORD) | Aponta para | Notas |
| --- | --- | --- | --- |
| +0x00 | `0x000000014005FAE00` | `0x14005FAE00` | Provavelmente entry relacionado ao `select.t32.prd` |
| +0x08 | `0x000000014005FAE20` | `0x14005FAE20` | Entry seguinte |
| +0x10 | `0x000000014005FAE40` | `0x14005FAE40` | Entry seguinte |
| +0x18 | `0x000000014005FAE60` | `0x14005FAE60` | Entry seguinte |
| +0x20 | `0x000000014005FAE80` | `0x14005FAE80` | Entry seguinte |
| +0x28 | `0x000000014005FAEA0` | `0x14005FAEA0` | Entry seguinte |
| +0x30 | `0x000000014005FAEC0` | `0x14005FAEC0` | Entry seguinte |
| +0x38 | `0x000000014005FAEE0` | `0x14005FAEE0` | Entry seguinte |

### Tabela B - `0x14059ac60`

Lido: `a0 ab 5f 40 01 00 00 00 c0 ab 5f 40 01 00 00 00 ...`

| Offset | Valor LE (QWORD) | Aponta para | Notas |
| --- | --- | --- | --- |
| +0x00 | `0x000000014005FABA0` | `0x14005FABA0` | Relacionado ao `Title.tm2.prd` |
| +0x08 | `0x000000014005FABC0` | `0x14005FABC0` | Entry seguinte |
| +0x10 | `0x000000014005FABE0` | `0x14005FABE0` | Entry seguinte |
| +0x18 | `0x000000014005FAC00` | `0x14005FAC00` | Entry seguinte |
| +0x20 | `0x000000014005FAC20` | `0x14005FAC20` | Entry seguinte |
| +0x28 | `0x000000014005FAC40` | `0x14005FAC40` | Entry seguinte |
| +0x30 | `0x000000014005FAC60` | `0x14005FAC60` | Entry seguinte |
| +0x38 | `0x000000014005FAC80` | `0x14005FAC80` | Entry seguinte |

**Hipótese:** Provavelmente um array de ponteiros pra structs/caminhos de menu. Alguma função faz loop por essas entradas pra carregar telas ou decidir fluxo.

---

## 5) Estado atual da busca pelo Debug Menu

### Feito
- [x] Abrir `dmc1.exe` com REA + Ghidra 12.1.4
- [x] `binary_overview` OK
- [x] Buscas por strings óbvias (`DEBUG`, `FREECAM`, `DEV`) - sem achados diretos
- [x] Encontrar strings de menu (`select.t32.prd`, `Title.tm2.prd`)
- [x] Seguir referências -> descobrir tabelas `0x14059acf8` e `0x14059ac60`
- [x] Decodificar tabelas em ponteiros LE
- [x] Criar este guia na pasta do jogo

### Em andamento
- [ ] Achar **quem lê** `0x14059acf8` e `0x14059ac60` via `LEA/MOV RIP-relative` (xrefs direto retornou vazio)
- [ ] Subir pelos callers até chegar em funções de input/menu
- [ ] Procurar flags/ifs/combinações escondidas
- [ ] Identificar flag exata + método de ativação
- [ ] Criar `.CT` com toggle + hotkey prático

### Bloqueios
- `xrefs({address: 0x14059acf8})` e `xrefs({address: 0x14059ac60})` retornam vazio pelo provider atual. Precisa caçar referências por instrução (RIP-relative)

---

## 6) Metodologia (seguir à risca)

1. **Descobrir leitores das tabelas** - Procurar `lea`/`mov` com RIP-relative apontando pra `0x14059ac*`. Se REA não mostrar xrefs, vasculhar funções próximas ou buscar por padrões
2. **Decompilar primeiro leitor** - Assim que achar, usar `analyze_function` (complete/summary) e ler pseudocódigo
3. **Analisar fluxo** - Procurar `if`, comparações, acesso a globais/structs, leitura de input (XInput/DirectInput), checagem de botões
4. **Subir na call tree** - Seguir callers até chegar em função de alto nível de menu/input
5. **Caçar flags** - Focar em bytes globais acessados, combos, valores `0/1`, estados
6. **Testar em tempo real** - Assim que achar endereço promissor, testar no Cheat Engine
7. **Documentar tudo** - Atualizar este guia com endereço, função, como ativar, observações

---

## 7) Freecam - Status atual

| Arquivo | Uso |
| --- | --- |
| `DMC1_Freecam_WASD_Camera_Arrows_Move_Fixed.ct` | **Recomendado** - Controles corretos + correção de erros Lua (`decelFactor/vel/accel`) |
| `DMC1_Freecam_Mouse_GVBN_v2.ct` | Também funcional, esquema diferente |

**Controles (versão Fixed):**
| Tecla/Botão | Função |
| --- | --- |
| `WASD` | Olhar/Câmera (igual analógico direito) |
| `Setas` | Andar/Strafe (igual analógico esquerdo) |
| `Q` / `E` | Subir / Descer |
| `F1` | Liga/Desliga |
| `Shift` (segurar) | Mais devagar |
| `Ctrl` (segurar) | Mais rápido |
| `Roda do mouse` | Ajustar velocidade |

---

## 8) Cheat Engine - Caça a flags (rápido)

Caso não ache pela RE análise logo, esse método funciona muito bem pra DMC1:

1. Abrir jogo sem cheats
2. Cheat Engine anexado ao `dmc1.exe`
3. **Scan 1:** Unknown initial value
4. Ir pro menu/tela principal -> Next scan / Changed values
5. Navegar entre telas (Title -> Menu -> voltar) -> filtrar Changed/Unchanged conforme comportamento
6. Procurar byte que alterna `0<->1` ao acessar telas
7. Quando achar algo promissor, congela/testa mudando valor
8. Se abrir coisa estranha (ou habilitar algo) me passa o endereço + valor

Focar em scans **Byte/1 Byte**, pois flags costumam ser assim.

---

## 9) Log de progresso

| Data/Hora | Ação | Resultado/Notas |
| --- | --- | --- |
| (Anterior) | Setup REA + Ghidra 12.1.4 | Funcionando após troca de versão + Java/PATH |
| (Anterior) | Abertura do `dmc1.exe` | Analisado pelo Ghidra |
| (Anterior) | Busca por strings DEBUG/FREECAM/etc | Sem achados diretos |
| (Anterior) | Encontrar `select.t32.prd` / `Title.tm2.prd` | Encontrados em `.rdata` |
| (Anterior) | `trace_feature` + `xrefs` | Descobertas tabelas `0x14059acf8` e `0x14059ac60` |
| (Atual) | Leitura das tabelas (bytes) | Decodificadas para arrays de ponteiros LE |
| (Atual) | Criação deste guia | Na pasta do jogo, pronto pra handoff |

---

## 10) Handoff para IA (copiar e colar em nova sessão)

Cole isso inteiro numa nova sessão do OpenCode/Claude/GPT pra continuar sem re-explicar tudo:

```text
Continue a análise reversa do DMC1 (Devil May Cry HD Collection) para encontrar o Debug Menu / Room Select.

Alvo: D:\SteamLibrary\steamapps\common\Devil May Cry HD Collection\dmc1.exe (SHA256: ff3c2e32166d181c8627f977731816dd1d60a14a16bb5f704251b81a649eed0b)
Ferramentas: REA + Ghidra 12.1.4 já configurados e funcionando.

Leia o guia completo:
D:\SteamLibrary\steamapps\common\Devil May Cry HD Collection\DMC1_DebugMenu_RoomSelect_ReverseEngineering_Guide.md

Ponto exato: Encontramos tabelas de ponteiros em 0x14059acf8 e 0x14059ac60 que apontam para caminhos de menu (select.t32.prd, Title.tm2.prd). xrefs() direto retornou vazio. Precisamos achar QUEM LÊ essas tabelas por LEA/MOV RIP-relative, decompilar, subir pelos callers até achar flag/condição ou combo de botões para ativar Debug Menu/Room Select. Documente TUDO neste mesmo .md conforme avançar (endereços hex, funções, pseudocódigo relevante, testes).
```

---

## 11) Comandos REA úteis pra continuar

```js
// Ver quem referencia as tabelas (tentar novamente com foco em instruções)
await tools.rea.xrefs({ address: "0x14059acf8" })
await tools.rea.xrefs({ address: "0x14059ac60" })

// Ler ao redor caso precise
await tools.rea.read_bytes({ address: "0x14059ac60", length: 128 })
await tools.rea.read_bytes({ address: "0x14059acf8", length: 128 })

// Traçar feature das strings
await tools.rea.trace_feature({ query: "\\data\\dmc1\\Etc\\select.t32.prd" })
await tools.rea.trace_feature({ query: "\\data\\dmc1\\Etc\\Title.tm2.prd" })

// Procurar input/pad
await tools.rea.search_procedures({ pattern: "Input|Pad|GetInput|XInput|DirectInput", mode: "regex", case_sensitive: false })
```

---

## 12) Contadores / Economia (descobertos via Cheat Engine)

> Descobertos ao vivo pelo bridge REA<->Cheat Engine. Úteis pra encontrar a função que gerencia estados globais do jogo (geralmente perto de menu/input).

| Endereço | Tipo | Descrição | Notas |
| --- | --- | --- | --- |
| `00102674` | 4-byte / contador | **Red Orbs** (master) | Provável contador principal. A ser rastreado com "Find out what writes to this address". |
| `001378CC` | relacionado | Red Orbs (relacionado) | Faz parte da mesma estrutura de orbs. |
| `001378D4` | relacionado | Red Orbs (relacionado) | Faz parte da mesma estrutura de orbs. |
| `001378E8` | relacionado | Red Orbs (relacionado) | Faz parte da mesma estrutura de orbs. |
| `001378FC` | relacionado | Red Orbs (relacionado) | Faz parte da mesma estrutura de orbs. |
| `00102660` | 4-byte / contador | **Yellow Orbs** | Fica bem próximo dos Red Orbs. Provável estar na mesma estrutura/global. |
| `00102678` | 4-byte / contador | **Blue Orbs** | Fica bem próximo dos Red Orbs/Yellow Orbs. Provável estar na mesma estrutura global de contadores. |

## 13) Flags de debug / estado (descobertos via Cheat Engine)

| Endereço | Tipo | Descrição | Valores | Notas |
| --- | --- | --- | --- | --- |
| `001002C0` | 4-byte / flag | **Dante Invisibility / Render Flag** | `0` = Visível / Normal \| `1` = Invisível / Oculto | Ao setar pra `1` deixa Dante invisível. Parece afetar também inimigos em alguns testes. Ótimo pra achar função de render/state/global. |

## 14) Itens & Estoque (descobertos via Cheat Engine)

> Estrutura de slots de itens. Provavelmente ligados ao inventário do jogo.

| Endereço | Tipo | Descrição | Notas |
| --- | --- | --- | --- |
| `001022A1` | Byte | **Mudar Item - Slot 01** | Padrão geralmente `0x0A` (10). Mudar esse valor troca qual item está no slot. |
| `001022A2` | Byte | **Vital Star / Quantidade Item 01** | Também aparece como `Vital Star`. Controla quantidade do item no slot 01. |
| `001022A5` | Byte | **Mudar Item - Slot 02** | Padrão geralmente `0x0B` (11). Troca o item do slot 02. |
| `001022A6` | Byte | **Devil Star / Quantidade Item 02** | Também aparece como `Devil Star`. Controla quantidade do item no slot 02. |
| `001022A9` | Byte | **Mudar Item - Slot 03** | Troca o item do slot 03. |
| `001022AA` | Byte | **Quantidade Item 03** | Quantidade do item no slot 03. |
| `001022AD` | Byte | **Mudar Item - Slot 04** | Troca o item do slot 04. |
| `001022AE` | Byte | **Quantidade Item 04** | Quantidade do item no slot 04. |
| `001022B1` | Byte | **Mudar Item - Slot 05** | Troca o item do slot 05. |
| `001022B2` | Byte | **Quantidade Item 05** | Quantidade do item no slot 05. |
| `001022B5` | Byte | **Mudar Item - Slot 06** | Troca o item do slot 06. |
| `001022B6` | Byte | **Quantidade Item 06** | Quantidade do item no slot 06. |

### 14.1) IDs de itens (valores conhecidos)

> Lista mapeada a partir dos testes no Cheat Engine. Usar nos slots acima (campo "Mudar Item - Slot XX").  
> **Formato:** Decimal (principal) + Hexadecimal.

| ID (Dec) | ID (Hex) | Item | Observações |
|---:|---:|---|---|
| `001` | `0x01` | Green Orb | |
| `002` | `0x02` | Yellow Orb | |
| `003` | `0x03` | Blue Orb Fragment | |
| `004` | `0x04` | Blue Orb Fragment | |
| `005` | `0x05` | Guiding Light | Confirmado em teste (pode existir variante em `0x17`) |
| `006` | `0x06` | Blue Orb | |
| `007` | `0x07` | Blue Orb | |
| `008` | `0x08` | Blue Orb (Silver) | |
| `009` | `0x09` | Grenade | |
| `010` | `0x0A` | Vital Star | |
| `011` | `0x0B` | Devil Star | |
| `012` | `0x0C` | Untouchable | |
| `013` | `0x0D` | Holy Water | |
| `014` | `0x0E` | Rusty Key | Key item |
| `015` | `0x0F` | Staff of Hermes | Key item |
| `016` | `0x10` | Amulet | Key item |
| `017` | `0x11` | Emblem Shield | Key item |
| `018` | `0x12` | Staff of Judgement | Key item |
| `019` | `0x13` | Death Sentence | Key item |
| `020` | `0x14` | Death Sentence (2) | Key item |
| `021` | `0x15` | Melancholy Soul | Key item |
| `022` | `0x16` | Trident | Key item |
| `023` | `0x17` | Guiding Light | Key item |
| `024` | `0x18` | Pride of Lion | Key item |
| `025` | `0x19` | Emblem Shield (?) | Variante / não confirmado |
| `026` | `0x1A` | Silver Mask | |
| `027` | `0x1B` | Sign of Chastity / Perseverance (Blue) | Variante de sinal |
| `028` | `0x1C` | Sign of Humbleness (Green) | Variante de sinal |
| `029` | `0x1D` | Sign of Chastity (Red) | Variante de sinal |
| `030` | `0x1E` | Chalice | Key item |
| `031` | `0x1F` | Pair of Lances | Key item |
| `032` | `0x20` | Wheel of Destiny | Key item |
| `033` | `0x21` | Crystal Skull | Key item |
| `034` | `0x22` | Key Item (?) | Não confirmado |
| `035` | `0x23` | Philosopher's Egg | Key item |
| `036` | `0x24` | Elixir | |
| `037` | `0x25` | Quicksilver | |
| `038` | `0x26` | Philosopher's Stone | Key item |
| `039` | `0x27` | Amulet (?) | Variante / não confirmado |
| `040` | `0x28` | Perfect Amulet | Key item |
| `041` | `0x29` | Equip Flag (?) | Flag de equipamento |
| `042` | `0x2A` | Yellow Orb (Equip Flag) | Flag de equipamento |
| `043` | `0x2B` | Equip Flag (?) | Flag de equipamento |
| `044` | `0x2C` | Blue Orb (Equip Flag) | **⚠ Pode causar crash no jogo. Usar com cuidado.** |
| `045` | `0x2D` | Blue Orb (Equip? Yes/No) | Flag de equipamento |
| `046` | `0x2E` | Blue Orb (Equip? Yes/No) All Images | Flag de equipamento |
| `047` | `0x2F` | Blue Orb (Equip? Yes/No) | Flag de equipamento |
| `048` | `0x30` | (Equip? Yes/No) | Flag de equipamento |
| `049` | `0x31` | (Equip? Yes/No) | Flag de equipamento |
| `050` | `0x32` | (Equip? Yes/No) | Flag de equipamento |
| `051` | `0x33` | (Equip? Yes/No) | Flag de equipamento |
| `052` | `0x34` | Untouchable (Equip? Yes/No) | **⚠ Pode causar crash no jogo. Usar com cuidado.** |
| `053` | `0x35` | Holy Water (Equip? Yes/No) | Flag de equipamento |
| `054` | `0x36` | Rusty Key (Equip? Yes/No) | Flag de equipamento |
| `055` | `0x37` | Staff of Judgement (Equip? Yes/No) | Flag de equipamento |
| `056` | `0x38` | Amulet (Equip? Yes/No) | Flag de equipamento |
| `057` | `0x39` | Emblem Shield (Equip? Yes/No) | **⚠ Pode causar crash no jogo. Usar com cuidado.** |
| `058` | `0x3A` | Bangle of Time (Equip? Yes/No) | **⚠ Pode causar crash no jogo. Usar com cuidado.** |
| `059` | `0x3B` | Luminita (Equip? Yes/No) | **⚠ Pode causar crash no jogo. Usar com cuidado.** |
| `060` | `0x3C` | (Equip? Yes/No) | Flag de equipamento |
| `061` | `0x3D` | (Equip? Yes/No) | Flag de equipamento |
| `062` | `0x3E` | Yellow Orb (Equip? Yes/No) | Flag de equipamento |
| `063` | `0x3F` | (Equip? Yes/No) | Flag de equipamento |
| `064` | `0x40` | Blue Orb (Equip? Yes/No) | Flag de equipamento |
| `065` | `0x41` | Blue Orb (Equip? Yes/No) | Flag de equipamento |
| `066` | `0x42` | Blue Orb (Equip? Yes/No) | Flag de equipamento |
| `067` | `0x43` | Blue Orb (Equip? Yes/No) | Flag de equipamento |
| `068` | `0x44` | (Equip? Yes/No) | Flag de equipamento |
| `069` | `0x45` | (Equip? Yes/No) Different HUD | Flag de equipamento - altera HUD |
| `070` | `0x46` | Vital Star (Equip? Yes/No) | **⚠ Pode causar crash no jogo. Usar com cuidado.** |

**Dica:** Ao achar o `code address` que escreve em `00102674` ou `00102660`, cruzar com REA imediatamente (xrefs/callers). Geralmente funções que lidam com pickups também lidam com fluxo/menu em DMC1. Para `001002C0`, fazer `Find out what writes to this address` enquanto troca o valor (ou ao entrar/atacar) pra achar quem controla esse flag.

**Regra:** Seguir referências, não strings "DEBUG". É quase certeza que é flag-based.
