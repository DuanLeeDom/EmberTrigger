# DMC1 - LIVE DEBUG MENU / ROOM SELECT TRACK

> Atualizado automaticamente pelo agente enquanto você joga com o REA <-> Cheat Engine Bridge.
> Objetivo: achar flag/combo para ativar Debug Menu / Room Select cruzando CE (dinâmico) + REA/Ghidra (estático).

## Status
- [x] Bridge criado em `REA_CE_Bridge/`
- [x] Tabelas conhecidas: `0x14059acf8` e `0x14059ac60` (apontam `select.t32.prd` / `Title.tm2.prd`)
- [x] Função conhecida: `FUN_1404f0af0` @ `0x1404f0af0` (referenciada por dados em `0x144e5b6c4`)
- [ ] Procurando leitor das tabelas por RIP-relative
- [ ] Procurando flag/condição para Debug Menu/Room Select

## Como iniciar
1. Abrir `dmc1.exe`
2. Abrir Cheat Engine e anexar em `dmc1.exe`
3. Rodar `REA_CE_Bridge\start_bridge.bat` (manter aberto)
4. Rodar `REA_CE_Bridge\ce_dmc1_live.lua` no Cheat Engine
5. Jogar/navegar pelos menus e marcar endereços suspeitos

## Ponteiro rápido REA
```js
// Consultar bridge
await tools.webfetch({ url: "http://127.0.0.1:31337/recent", format: "text" })
await tools.webfetch({ url: "http://127.0.0.1:31337/marked", format: "text" })
await tools.webfetch({ url: "http://127.0.0.1:31337/accesses", format: "text" })
```

## Log ao vivo
| Timestamp | Fonte | Endereço CE | Valor | CodeAddress (access/write) | Instrução | Função REA | Status | Hipótese |
|---|---|---|---|---|---|---|---|---|
| - | - | - | - | - | - | - | AGUARDANDO | Aguardando primeiro dado do bridge |
| 2026-11-04T01:47:05 | CE Marked | 00102674 / 001378CC / 001378D4 / 001378E8 / 001378FC | - | - | - | Red Orbs | TRACKING | Prováveis contadores/estrutura de Red Orbs (focar em "Find out what writes" em 00102674) |

## Candidatos
| Endereço | Tipo | Descoberto via | Função provável | Testado | Resultado |
|---|---|---|---|---|---|
| - | - | - | - | - | - |

## Notas
- Priorizar endereços que mudam ao entrar/sair do menu "select"/Title
- Priorizar `Find out what accesses/writes this address` enquanto navega pelo menu
- Cruzar SEMPRE `codeAddress` com REA (`xrefs`, `procedure_references`, `analyze_function`)
- Manter este arquivo atualizado a cada novo cruzamento relevante
