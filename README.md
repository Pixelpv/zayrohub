# Zayro Hub — Blox Fruits

Hub modular para **Blox Fruits** com interface feita na **Wand UI (Redz Library V5 Remake)**.
Inclui **Auto Farm Level** (com **Auto Quest**, **Bring Mob**, **Tween** seguro contra água, **Auto Equip** e **Auto Haki**), **Farm Chest** na tab **Main** (coleta automática de baús com **Tween** seguro, parada por itens especiais e server hop com slider), **Auto Farm Boss** (boss individual ou rotação por Sea), **Bone Farm** na tab **Main** (com **Auto Quest** de bones e **auto Spin bone**), a tab **Discord** com o convite do servidor oficial, a tab **Quest** com **Auto Second Sea**, **Auto Saber**, **Auto Saber V2** e **Auto Quest Bartilo**, a tab **Race** com **Auto Race V2** e **Auto Race V3** (com gerenciador central V2 → V3 e missões específicas de Human, Rabbit, Shark, Angel, Ghoul e Cyborg), a tab **Teleport** (viagem entre Seas, teleporte para ilhas, entrada automática na **Submerged Island** da Sea 3 via `RF/SubmarineWorkerSpeak` e entrada/saída automática do **Cursed Ship** na Sea 2), a tab **Fruit / Stats** (Fruit Sniper, Auto Collect Fruits, Auto Buy Fruits, Auto Fruits Hop, Auto Random Fruit, Auto Store Fruit e upgrades automáticos de stats), a tab **Raid** (Select Raid dinâmico, Auto Raid, Auto Awaken, Auto Buy Chip, Allow Fruit Trade, Buy Raid Chip, Refresh Raid List, Low Health Retreat, Retreat Health %, Retreat Height e status dedicado), a tab **Sea Events** (seções **Sea Events** e **Sea Config** com Auto Sea Beast, Auto Terrorshark, Auto Ship Raid, Auto Haunted Ship Raid, Auto Shark, Auto Piranha, Auto Rumbling Water, Select Boat, Select Sea Zone, Select Weapons multi-seleção, Attack Mode, Skill Z/X/C/V, Auto Buy Boat, Boat Protection, Dodge Sea Beast e labels de status por evento) e **Noclip**. O **Auto Progression** coordena **Auto Farm Level** e **Auto Second Sea** com toggles independentes, o **Auto Race Manager** coordena o **Auto Race V2** e o **Auto Race V3** (pré-requisito obrigatório, handoff automático e sem execução simultânea), e um gerenciador central de prioridade pausa o **Auto Farm Level** sem desligar toggles enquanto ações de **Fruit / Stats** executam, além de bloquear essas ações quando uma automação exclusiva (incluindo o **Auto Raid**) está ativa. A prioridade dinâmica entre automações é **Auto Raid > Farm Chest + Server Hop > Auto Quest Bartilo > Auto Farm Level / Auto Farm Boss / Auto Farm Bone / coleta de frutas**; quando o **Auto Quest Bartilo** está ligado durante uma **Raid** ou com **Farm Chest + Server Hop** ativos, ele fica pendente com o toggle e o worker preservados e retoma automaticamente quando o bloqueador termina. O **Auto Sea Events** é um controlador de combate exclusivo com toggle mestre: desligar o mestre pausa os subsistemas sem apagar os toggles de evento nem a **Sea Config**, e o worker cede automaticamente a **Auto Raid**, **Auto Farm Chest** e **Auto Quest Bartilo** (prioridade maior) sem bloquear esses módulos. O **Auto Buy Chip** é um auxiliar passivo da tab **Raid** e não inicia raids; quando **Allow Fruit Trade** está ligado, ele tenta primeiro a fruta armazenada mais barata elegível via `LoadFruit` e usa Beli/Fragments como fallback, enquanto uma fruta física já em mãos tem prioridade. O **Auto Raid** acompanha cada ilha pelo nome exato e coordenadas, foge para cima e para longe quando a vida fica baixa (**Low Health Retreat**) e luta com ataque single-target (`Core.Combat.Attack`), sem alterar outros toggles. O **Auto Farm Level** atualiza a lista de NPCs continuamente e coleta todos os NPCs vivos agrupados dentro de `AttackDistance` (`Internal.AutoFarmMaxTargets = 0` = sem corte na coleta), sem ficar preso a um único alvo nem esperar o respawn de um NPC enquanto outros da onda ainda estão vivos. O envio M1 segue o sistema do **Bacon Hub (OPEM)**: no máximo **10 alvos por pacote** (`Internal.FastAttackMaxTargets = 10`, primário + até 9 extras), com rotação por menos atacado recentemente para cobrir todos os alvos coletados; `RegisterAttack` usa `0.43` + combo do moveset, hits via `Global.SendHitsToServer` quando disponível, partes `Head` e Bring Mob com checagem de ownership e espaçamento de 2,5 studs. `Internal.AttackTargetsPerCycle` com valor positivo sobrescreve o limite por pacote. A estrutura foi pensada para receber novos módulos e novos jogos.

Repositório público (distribuição): `https://github.com/Pixelpv/zayrohub` (branch `main`)
Repositório privado (desenvolvimento): `https://github.com/Pixelpv/zayro` (branch `main`)

Distribuição pública: o repositório `zayrohub` contém apenas `loader.lua`, o bundle ofuscado `dist/zayro.lua` e este `README.md`. O código modular e as ferramentas de build ficam no repositório privado `zayro`; o bundle é gerado lá e publicado aqui depois.

---

## Instalação

Cole no executor (Delta e compatíveis):

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/Pixelpv/zayrohub/refs/heads/main/loader.lua?t=" .. os.time()))()
```

O `?t=os.time()` evita cache: o loader público baixa a versão mais recente do bundle (`dist/zayro.lua`) do GitHub e executa com `loadstring`.

Place IDs reconhecidos:

| Sea | Place IDs |
| --- | --- |
| Sea 1 | `2753915549`, `85211729168715` |
| Sea 2 | `4442272183`, `79091703265657` |
| Sea 3 | `7449423635`, `100117331123089` |

Se o jogo não for reconhecido, o loader apenas avisa no console e não carrega nada.

---

## Estrutura

O repositório público (branch `main`) contém somente:

```
zayrohub/                           # público
├── loader.lua                      # loader público: baixa dist/zayro.lua e executa com loadstring
├── dist/
│   └── zayro.lua                   # bundle único ofuscado (gerado pelo build; não editar à mão)
└── README.md
```

O código modular e as ferramentas de build ficam no repositório privado `Pixelpv/zayro` (branch `main`), fora do repositório público:

```
zayro/                              # privado (desenvolvimento)
├── .gitignore
├── README.md
├── src/
│   ├── loader.lua                  # loader raiz do código-fonte (também aceita factories embutidas)
│   └── games/
│       └── blox-fruits/
│           ├── loader.lua          # monta config, core, módulos e UI; expõe getgenv().ZayroHub
│           ├── config.lua          # janela, defaults, limites, flags e constantes internas
│           ├── core.lua            # serviços compartilhados (quests, boss, underwater, noclip, tween, bring, equip, combate)
│           ├── ui.lua              # interface Wand UI
│           └── modules/
│               ├── functions/
│               │   ├── autofarm_level.lua      # Auto Farm Level + Auto Quest
│               │   ├── autofarm_chest.lua      # Main: Farm Chest + Stop by special items + server hop
│               │   ├── autofarm_boss.lua       # Auto Farm Boss + Auto Quest Boss
│               │   ├── autofarm_bone.lua       # Main: Bone Farm + Auto Quest de bones + auto Spin bone
│               │   ├── teleport.lua            # Teleport: botões de Sea, ilhas, portal e requestEntrance
│               │   ├── auto_second_sea.lua     # Quest: Auto Second Sea (Sea 1 -> Sea 2)
│               │   ├── auto_bartilo.lua        # Quest: Auto Quest Bartilo (Swan Pirates, Jeremy e Coliseu)
│               │   ├── auto_race_v2.lua        # Race: Auto Race V2 (Alchemist e as 3 flores)
│               │   ├── auto_race_v3.lua        # Race: Auto Race V3/Arowe (Human, Rabbit, Shark, Angel, Ghoul, Cyborg)
│               │   ├── auto_race_manager.lua   # coordenador central Auto Race V2 -> Auto Race V3
│               │   ├── auto_sea_events.lua     # Sea Events: eventos marítimos, barcos, zonas, armas/skills e esquiva
│               │   ├── auto_saber.lua          # Quest: Auto Saber (puzzle completo da Saber)
│               │   ├── auto_saber_v2.lua       # Quest: Auto Saber V2 (upgrade PvP da Saber)
│               │   ├── priority.lua            # prioridade central: lease Fruit/Stats + Raid > Chest+Hop > Bartilo > demais
│               │   ├── auto_progression.lua    # coordena Auto Farm Level <-> Auto Second Sea no level 700 e pausa para Bartilo
│               │   ├── fruit_stats.lua         # tab Fruit / Stats: frutas, gacha, storage, hop e AddPoint
│               │   └── auto_raid.lua           # tab Raid: Select Raid, Auto Raid, chips, ilhas, Auto Awaken e retorno
│               └── data/
│                   ├── quests.lua           # quests estáticas (fallback), kills, blacklist, times
│                   ├── spawns.lua           # spawns estáticos (fallback) dos mobs
│                   ├── bosses.lua           # bosses por Sea, aliases, spawns e quests (fallback)
│                   └── islands.lua          # ilhas por Sea, coordenadas, aliases e entradas especiais
└── tools/
    ├── build.js                    # gera o bundle único e ofusca com lua-obfuscator
    ├── package.json
    └── package-lock.json
```

O `dist/zayro.lua` gerado pelo build é ignorado no repositório privado; a versão publicada fica somente em `zayrohub/dist/zayro.lua`.

Fluxo de carregamento:

1. `loader.lua` (público) baixa `dist/zayro.lua?t=os.time()`, compila com `loadstring` e executa.
2. No bundle, os arquivos de `games/blox-fruits/` já estão embutidos como factories e ofuscados no mesmo chunk. O loader raiz limpa uma instância anterior (`getgenv().ZayroHub:Unload()`), identifica o jogo/sea pelo `PlaceId` e cria o `ctx` raiz com `load(relPath)` e `loadModule(relPath)` (com cache por execução).
3. `games/blox-fruits/loader.lua` carrega `config.lua`, os dados estáticos, o `core.lua`, os módulos de função e por último a UI.
4. A instância final fica em `getgenv().ZayroHub`.

Build local (no repositório privado `zayro`):

```bash
cd tools
npm install
node build.js
```

Isso gera `dist/zayro.lua` na raiz do clone privado. Para gerar também uma versão legível do bundle apenas para depuração local, use `node build.js --raw=/caminho/zayro.raw.lua` (o arquivo bruto é temporário e nunca deve ser publicado).

---

## Interface (Wand UI)

Janela **Zayro Hub** / subtítulo **Blox Fruits** / pasta de flags `ZayroHub`.
A ordem das tabs é **Main → Discord → Quest → Race → Teleport → Fruit / Stats → Raid → Sea Events → Settings**.

### Tab Main

**Seção Main Farm**

| Controle | Flag | Padrão | O que faz |
| --- | --- | --- | --- |
| Select weapon (dropdown) | `WeaponType` | `Melee` | Tipo de arma usada pelo Auto Equip e pelo combate: `Melee`, `Sword`, `Gun`, `Blox Fruit`. |
| Auto Farm Level (toggle) | `AutoFarmLevel` | `false` | Inicia/para o worker do farm de level. |
| Auto Quest (toggle) | `AutoQuest` | `true` | Aceita, entrega e troca de quest automaticamente. |

**Seção Farm Chest**

| Controle | Flag | Padrão | O que faz |
| --- | --- | --- | --- |
| Chests before server hop (slider) | `ChestsBeforeHop` | `10` | 1 – 100 (1). Quantidade de baús coletados antes de pular de servidor. Só tem efeito quando **server hop** está ligado. |
| auto Farm chest (toggle) | `AutoFarmChest` | `false` | Coleta automaticamente todos os baús próximos disponíveis (qualquer tipo encontrado nas fontes conhecidas do mapa). |
| Stop by special items (toggle) | `StopBySpecialItems` | `false` | Para o **auto Farm chest**, desliga e sincroniza o toggle/flag e avisa ao encontrar `God's Chalice` ou `Fist of Darkness` no Backpack ou Character. Nesse caso não faz hop. |
| server hop (toggle) | `ServerHop` | `false` | Ao atingir o limite do slider (ou ficar ~1,5s sem baús disponíveis), busca servidores públicos do mesmo PlaceId (ordem `Asc`, até 5 páginas) e chama `ReplicatedStorage.__ServerBrowser:InvokeServer("teleport", jobId)`, tentando até 8 servidores. |

**Seção Boss Farm**

| Controle | Flag | Padrão | O que faz |
| --- | --- | --- | --- |
| Select Boss (dropdown) | `SelectedBoss` | primeiro boss da Sea | Escolhe o boss pelo label `Nome (Lv N)` entre os bosses da Sea atual. |
| Auto Farm Boss (toggle) | `AutoFarmBoss` | `false` | Farm o boss selecionado em modo individual (espera o respawn indefinidamente). |
| Auto Quest Boss (toggle) | `AutoQuestBoss` | `true` | Aceita/entrega a quest do boss no NPC quando ela existe e está desbloqueada pelo level. |
| Farm all Boss (toggle) | `FarmAllBoss` | `false` | Alterna entre todos os bosses da Sea que não são `summonOnly`. |

**Seção Bone Farm**

| Controle | Flag | Padrão | O que faz |
| --- | --- | --- | --- |
| Bone count (paragraph) | — | `Bones: 0` | Mostra a contagem ao vivo de Bones via `CommF_:InvokeServer("Bones", "Check")`, atualizada a cada ~0,75s. |
| Auto Farm Bone (toggle) | `AutoFarmBone` | `false` | Farma os undead do Haunted Castle e coleta Bones (somente Sea 3). |
| auto Spin bone (toggle) | `AutoSpinBone` | `false` | Gira Random Surprise automaticamente enquanto houver pelo menos 50 Bones. Funciona de forma independente das automações. |
| Auto Quest (toggle) | `AutoQuestBone` | `true` | Aceita, entrega e troca as quests de bone (`HauntedQuest1`/`HauntedQuest2`) automaticamente. Usa uma flag separada do **Auto Quest** da Main Farm. |

**Seção Status** — parágrafo com o estado ao vivo, por exemplo:

- `Farming Bandit | Quest: Bandit | Bring: 3/8`
- `Traveling to quest NPC (BanditQuest1)...`
- `Searching for Bandit | Quest: None (Auto Quest off)`
- `Farming Boss: Chef (Lv 55) | Quest: Chef`
- `Waiting for Boss Fishman Lord (Lv 425) to respawn... | Quest: Auto Quest Boss off`
- `Traveling through Underwater City portal | Quest: Fishman Warrior`
- `Boss defeated - waiting for quest update... | Boss: Chef (Lv 55)`
- `Farming Living Zombie | Quest: Living Zombie | Bring: 4/8`
- `Farm Chest: collecting SilverChest (0/10)...`
- `Farm Chest: collected SilverChest (1/10).`
- `Farm Chest: waiting for chests... (total 3)`
- `Farm Chest: searching for chests (2/10)...`
- `Farm Chest: searching servers (page 1)...`
- `Farm Chest: hopping servers (attempt 1/8, 11 players)...`
- `Farm Chest: server hop request failed.`
- `Farm Chest: server hop requested, waiting...`
- `Farm Chest: server hop not confirmed.`
- `Farm Chest: server hop attempt timeout.`
- `Farm Chest: hopped to a new server.`
- `Farm Chest: could not open SilverChest; skipping...`
- `Farm Chest: could not reach SilverChest; skipping...`
- `Farm Chest: server hop failed (no_servers); retrying...`
- `Farm Chest stopped: special item found (God's Chalice).`
- `Auto Spin Bone: waiting for 50 Bones (have 30)`
- `Auto Second Sea: defeating Ice Admiral...`
- `Auto Saber: filling Cup...`
- `Auto Saber V2: defeating Rival (Lv 300)...`
- `Auto Saber V2: waiting for a player with similar level (Lv 300)...`
- `Auto Quest Bartilo: Swan Pirates 12/50`
- `Auto Quest Bartilo: Colosseum puzzle 3/8`
- `Auto Quest Bartilo: pending - waiting for Raid (AutoRaid) to finish...`
- `Auto Quest Bartilo: pending - waiting for Farm Chest + Server Hop (AutoFarmChest) to finish...`
- `Teleported to Jungle (Sea 1).`
- `Traveling to Desert (Sea 1)...`

### Tab Discord

Fica logo ao lado da tab **Main** e não possui flags de automação.

- **Seção Community:** mostra o cartão de convite do servidor oficial do Zayro Hub usando `AddDiscordInvite` da Wand UI, com o link `https://discord.gg/aRNrnpneCa`. O botão nativo do cartão copia o convite para a área de transferência.
- O link também aparece no parágrafo **Server Invite** e no botão **Copy Discord link**, que copia o convite e confirma com uma notificação; se o executor não permitir copiar, a notificação mostra o link completo.
- O convite pode ser alterado em `Window.DiscordInvite` no `config.lua`.

### Tab Quest

**Seção Seas**

| Controle | Flag | Padrão | O que faz |
| --- | --- | --- | --- |
| Auto Second Sea (toggle) | `AutoSecondSea` | `false` | Completa a cadeia Detective → Key → Ice Admiral → `TravelDressrosa` na Sea 1 (requer Level 700+). |

**Seção Swords**

| Controle | Flag | Padrão | O que faz |
| --- | --- | --- | --- |
| Auto Saber (toggle) | `AutoSaber` | `false` | Completa o puzzle da Saber na Sea 1: placas → Tocha → Deserto → Cup → Mob Leader → Relic → Saber Expert (requer Level 200+). |
| Auto Saber V2 (toggle) | `AutoSaberV2` | `false` | Atualiza a Saber para **Saber V2**: requer Saber V1 no inventário, 1.000.000 de Bounty/Honor e uma kill PvP válida em jogador de nível similar. Funciona em qualquer Sea e usa o Tween seguro contra água compartilhado, com margem extra de altitude. |

**Seção Bartilo**

| Controle | Flag | Padrão | O que faz |
| --- | --- | --- | --- |
| Auto Quest Bartilo (toggle) | `AutoQuestBartilo` | `false` | Completa a quest do Bartilo na **Sea 2** com **Level 850+**: 50 Swan Pirates → Jeremy → puzzle das 8 placas do Coliseu → confirmação de recompensa (`Warrior Helmet`). Fica pendente, sem desligar o toggle, durante **Auto Raid** ou **Farm Chest + Server Hop** e retoma automaticamente depois. |

Os modos de automação — **Auto Farm Level**, **Auto Farm Chest**, **Auto Farm Boss** (individual ou **Farm all Boss**), **Auto Farm Bone**, **Teleport** (toggle de ilha), **Auto Second Sea**, **Auto Quest Bartilo**, **Auto Race V2**, **Auto Race V3**, **Auto Saber**, **Auto Saber V2** e **Auto Raid** — são mutuamente exclusivos: ligar um desliga e sincroniza os outros, com exceções coordenadas pela prioridade central. **Auto Farm Level** e **Auto Second Sea** mantêm toggles independentes e são arbitrados pelo **Auto Progression** (veja abaixo). **Auto Race V2** e **Auto Race V3** preservam os dois toggles da tab **Race** quando um deles inicia, porque o **Auto Race Manager** arbitra a ordem V2 → V3 e garante que nunca rodem ao mesmo tempo; iniciar qualquer automação fora do par Race desliga e sincroniza os dois. **Auto Quest Bartilo** preserva os toggles/workers de **Auto Raid**, **Auto Farm Chest**, **Auto Farm Boss**, **Auto Farm Bone** e **Auto Farm Level** (e iniciar esses módulos preserva o Bartilo), porque a prioridade **Auto Raid > Farm Chest + Server Hop > Auto Quest Bartilo > demais** pausa e retoma os workers inferiores sem apagar toggles; iniciar **Auto Quest Bartilo** interrompe **Auto Second Sea**, **Teleport**, **Auto Saber** e **Auto Saber V2**, e iniciar qualquer um destes (ou outro modo não preservado) desliga o Bartilo. Com **Auto Farm Chest + Server Hop** ligados, o chest continua na frente do Bartilo; sem o hop, o Bartilo tem prioridade e o worker do chest pausa preservando o toggle. `AutoQuest`, `AutoQuestBoss` e `AutoQuestBone` são opções auxiliares e não param módulos quando alteradas. O **auto Spin bone** roda de forma independente: não interrompe nem é interrompido pelas automações exclusivas, e o status dele não sobrescreve o status de uma automação principal (inclusive **Farm Chest**). O **Auto Buy Chip** da tab **Raid** também é um auxiliar passivo: não inicia raid, não desliga nem bloqueia automações e apenas aguarda quando há ação de **Fruit / Stats** ou automação exclusiva rodando. O **Auto Equip** e o **Auto Haki** continuam funcionando com qualquer um dos módulos rodando, inclusive **Farm Chest**, Bone Farm, Teleport e **Auto Raid**.

Ao concluir, **Auto Second Sea** (quando iniciado sozinho), **Auto Quest Bartilo**, **Auto Saber** e **Auto Saber V2** desligam o próprio toggle e salvam a flag como desligada; o **Auto Quest Bartilo** também desliga o próprio toggle ao detectar requisito inválido (fora da Sea 2 ou Level abaixo de 850) ou quando a recompensa já está concluída. Durante uma **Raid** ou com **Farm Chest + Server Hop** ativos, o Bartilo **não** desliga o toggle: fica pendente e retoma sozinho. Quando **Auto Farm Level** e **Auto Second Sea** estão ambos ligados, a transição do level 700 preserva os dois toggles ligados (veja **Auto Progression**). O **Farm Chest** também desliga e sincroniza o próprio toggle/flag quando para por item especial (`God's Chalice` ou `Fist of Darkness`) com **Stop by special items** ligado, sem fazer hop nesse caso. Se o **Auto Saber** for iniciado fora da Sea 1 (ou com a Saber já possuída), ele encerra imediatamente e desliga o toggle. Se o **Auto Saber V2** for iniciado sem a Saber V1 ou com menos de 1.000.000 de Bounty/Honor, ele encerra imediatamente, informa o requisito e desliga o toggle. Se o **Auto Second Sea** for ligado já na Sea 2 (ou em outra Sea que não a Sea 1), nada acontece: nenhum status, notificação ou remote é disparado e o toggle apenas volta para desligado. Se a quest da Sea 2 já estiver concluída (`KilledIceBoss`), o **Auto Second Sea** pula Detective/porta/boss e só chama `TravelDressrosa`. O **Auto Raid** repete automaticamente após cada conclusão/retorno e por isso não desliga o próprio toggle; ele só para ao ser desligado manualmente ou no `Unload`.

### Tab Race

A tab **Race** fica entre **Quest** e **Teleport**. No topo mostra dois parágrafos somente leitura:

| Controle | O que mostra |
| --- | --- |
| Sua raça | Nome da raça atual normalizado (`Human`, `Rabbit`, `Shark`, `Angel`, `Ghoul`, `Cyborg` ou `Draco`), lido via `GetRaceInfo` do módulo V2/V3. |
| Versão | Versão atual da raça (`V1`, `V2`, `V3` ou `V4`), incluindo a confirmação de V2/V3 pelos dados/remotes do jogo. |

**Seção Raça V2 / V3**

| Controle | Flag | Padrão | O que faz |
| --- | --- | --- | --- |
| Auto Race V2 (toggle) | `AutoRaceV2` | `false` | Executa a missão da raça no **Alchemist** (Sea 2, nível 850+, Bartilo concluído, `$500.000`) e coleta as três flores correspondentes. Mantém a lógica de missão existente e expõe estado de conclusão/erro ao gerenciador central. |
| Auto Race V3 (toggle) | `AutoRaceV3` | `false` | Completa a evolução V3 da raça atual com o **Arowe** na Sea 2 (nível 1000+, raça já V2, Don Swan derrotado e `$2.000.000`). Fica logo abaixo do Auto Race V2 e só aparece/roda na tab Race. |

O **Auto Race V3** identifica a raça atual, confirma que ela já está no V2, verifica os requisitos (Sea 2, nível 1000+, Don Swan e Beli), localiza o **Arowe**, seleciona somente a missão da raça atual, volta ao Arowe para comprar/desbloquear o V3 e confirma a evolução pelo estado do servidor. Ele nunca inicia a missão de outra raça, nunca chama a compra final sem os requisitos completos e nunca interfere no **Auto Race V2** nem em outros farms. Os requisitos e missões implementados são:

- **Human:** derrotar **Diamond**, **Jeremy** e **Orbitus** (alias **Fajita**), em qualquer ordem.
- **Rabbit:** coletar **30 baús**.
- **Shark:** derrotar um **Sea Beast natural**; Sea Beasts invocados (incluindo invocações do **Tide Keeper**) não contam.
- **Angel:** derrotar outro jogador de raça **Angel** com PvP ativado.
- **Ghoul:** derrotar **5 jogadores sem morrer**; se o personagem morrer durante a missão, a contagem local é reiniciada.
- **Cyborg:** mostrar uma **fruta física** ao Arowe; a fruta é apenas exibida/equipada e não é consumida.
- **Draco:** não é evoluída pelo Arowe; o módulo encerra com erro claro.

O contrato de remote usado para a quest do Arowe é a chave legada `Wenlocktoad` do `CommF_` (a mesma usada nos módulos e referências existentes): `"1"` consulta o estado (`0` = sem missão, `1` = missão ativa, `2` = completa/pronta para entregar, `-2` = já está no V3), `"2"` inicia a missão e `"3"` entrega/compra. O **Cyborg** segue o fluxo legado de mostrar a fruta física com a missão ativa. O módulo usa o estado do servidor para confirmar início, entrega e evolução; contadores locais apenas orientam o trabalho e evitam repetir etapas. Erros, requisitos pendentes e rejeições conhecidas do Arowe aparecem no status em português; ao concluir ou falhar, o módulo desliga o próprio toggle.

**Coordenação central (Auto Race Manager):**

- **V2 é pré-requisito obrigatório do V3.** Com **Auto Race V3** ligado e **Auto Race V2** desligado, mas raça ainda V1, o manager informa que o Auto Race V2 precisa ser ligado e não inicia o V3.
- Com **Auto Race V3** e **Auto Race V2** ligados e raça V1, o manager roda o **Auto Race V2** primeiro preservando os toggles; após reconfirmar a conclusão do V2, inicia o **Auto Race V3** automaticamente.
- Se a raça já está no V2, o **Auto Race V3** começa direto, sem rodar o V2; o toggle do V2 permanece como estava.
- Desligar o **Auto Race V3** antes de concluir, mantendo o **Auto Race V2** ligado, devolve o V2 ao modo standalone para continuar/retomar; se o V3 falhar antes de concluir, o V2 preservado também pode retomar.
- **Nunca executa V2 e V3 ao mesmo tempo.** O manager usa a prioridade central e respeita bloqueadores (Raid, Chest + Hop, Bartilo, Fruit / Stats e outras automações exclusivas) antes de iniciar cada etapa; o **Auto Elite Hunter** é ignorado como bloqueador dos alvos Race para evitar deadlock.
- O V3 é tratado como pedido de evolução completa: ao confirmar o desbloqueio, o processo termina, atualiza o status e não reinicia em loop.


### Tab Teleport

**Seção Sea**

| Controle | O que faz |
| --- | --- |
| Sea 1 (botão) | Chama `CommF_:InvokeServer("TravelMain")`. |
| Sea 2 (botão) | Chama `CommF_:InvokeServer("TravelDressrosa")`. |
| Sea 3 (botão) | Chama `CommF_:InvokeServer("TravelZou")`. |

**Seção Island**

| Controle | Flag | Padrão | O que faz |
| --- | --- | --- | --- |
| Select Island (dropdown) | `SelectedIsland` | primeira ilha da Sea atual (normalmente `WindMill`) | Escolhe a ilha de destino entre as opções da Sea atual no momento em que a UI é criada. Aliases são aceitos na restauração da flag; valor salvo inválido cai na primeira ilha da Sea. |
| Teleport (toggle) | `Teleport` | `false` | Viaja até a ilha selecionada e mantém a posição exata com o Tween ativo enquanto estiver ligado. |

- Os botões de Sea só interrompem as automações concorrentes quando a Sea de destino é diferente da atual. Clicar na Sea em que o jogador já está apenas mostra `Already in Sea X.`, sem chamar remote nem alterar módulos ativos. Trocar de Sea também para o **Teleport**, desliga as automações concorrentes (inclusive **Auto Farm Chest**) e restaura o personagem.
- Ilhas normais usam `Core.TravelTo` (Tween seguro contra água) e, ao chegar, o Tween continua segurando o destino exato. Alterar o dropdown com o **Teleport** ligado cancela a viagem/destino anterior e redireciona para a nova ilha.
- `Sky Island 2`, `Sky Island 3` e `Mansion` usam `CommF_:InvokeServer("requestEntrance", posição)` com verificação de proximidade e novas tentativas. `Under Water Island` continua usando o portal Entrance/Exit do Underwater City via `Core.TravelTo`.
- **Submerged Island (Sea 3):** a ilha aparece no fim do dropdown da Sea 3 e não usa `Core.TravelTo`/Tween para atravessar. O módulo resolve `ReplicatedStorage.Modules.Net` e o `RemoteFunction` `RF/SubmarineWorkerSpeak` (tenta `Net:RemoteFunction("SubmarineWorkerSpeak")` e depois o filho `RF/SubmarineWorkerSpeak`), chama somente `InvokeServer("AskKilledTikiBoss")` e, se o retorno não for `false`, `InvokeServer("TravelToSubmergedIsland")` — sem outros remotes nem argumentos. Se `AskKilledTikiBoss` retornar `false`, mostra `Teleport: Submerged Island locked - defeat Tyrant of the Skies first.` e desliga o **Teleport**. Falha/recusa no pedido de viagem (`false` ou `-1`), remote ausente ou falta de confirmação em ~8s (`TeleportSubmergedWait`) fazem o módulo repetir após ~5s (`TeleportSubmergedRetry`). A chegada é confirmada quando o personagem está abaixo de `Y = -500` (`TeleportSubmergedMaxY`) e dentro de 5.000 studs (`TeleportSubmergedRadius`) do centro `Vector3.new(11256, -2138, 9888)`; depois disso o Tween segura o centro com `minY = false`, pois o personagem já está submerso.
- **Cursed Ship (Sea 2):** o destino interno `(923.4, 125.1, 32885.9)` é alcançado pelo ponto externo `Vector3.new(-6504.41, 83.26, -122.10)`, perto do Graveyard. Para entrar, o módulo viaja até esse ponto, dispara toque seguro em `Map.GhostShip.Teleport` (ou `TeleportSpawn`) e chama `CommF_:InvokeServer("requestEntrance", Vector3.new(923.2100219726562, 126.97000122070312, 32852.828125))`; a chegada ao interior é confirmada pela bounding box de `Map.GhostShipInterior` (padding de 60 studs) ou por um raio de 1000 studs ao redor de `Vector3.new(920.48, 154.9, 32838.96)`. Ao escolher outra ilha da Sea 2 estando dentro, o módulo viaja até `Vector3.new(920.48, 154.9, 32838.96)`, toca `Map.GhostShipInterior.Teleport` e chama `requestEntrance` para o spawn externo `Vector3.new(-6508.5498046875, 89.02999877929688, -132.83999633789062)`, ao lado do ponto externo informado; só então segue para o novo destino. Se já estiver no interior do Cursed Ship, o portal de entrada não é chamado.
- Desligar o **Teleport** ou descarregar o script (`Unload`) encerra o worker, para o Tween, solta o Bring e restaura rotação/velocidade do personagem.
- A lista do dropdown é montada para a Sea atual no instante da criação da UI (estilo PiHub). Se você trocar de Sea pelos botões, recarregue o script para atualizar as opções da nova Sea.

### Tab Fruit / Stats

Fica entre **Teleport** e **Raid** e não usa flags auxiliares além dos próprios toggles e do dropdown.

**Seção Fruit**

| Controle | Flag | Padrão | O que faz |
| --- | --- | --- | --- |
| Select Fruit Sniper (dropdown) | `SelectedFruitSniper` | `Dragon-Dragon` | Fruta usada pelo **Fruit Sniper**, **Auto Buy Fruits** e pela coleta da fruta selecionada; a lista inclui nomes atuais e renomeados (`Dough`/`Mochi`, `Lightning`/`Rumble`, `Creation`/`Barrier`, `T-Rex-T-Rex`, etc.). |
| Fruit Sniper (toggle) | `FruitSniper` | `false` | Consulta `CommF_:InvokeServer("GetFruits", false)` e compra somente a fruta selecionada quando ela aparece em promoção (`PurchaseRawFruit(nomeCanônico, false)`), respeitando saldo de Beli, cooldown e backoff. Não tenta comprar se a fruta selecionada já estiver consumida/equipada. Também coleta a fruta selecionada se ela estiver solta no mundo. |
| Auto Collect Fruits (toggle) | `AutoCollectFruits` | `false` | Encontra frutas soltas no `Workspace` (Tools com `EatRemote` fora de modelos com Humanoid), viaja até a mais próxima com `Core.TravelTo`, dispara toque seguro e confirma a posse pela entrada no Backpack/personagem ou pelo surgimento de uma fruta física correspondente. Pausa enquanto há um roll de gacha pendente para não confundir a recompensa. |
| Auto Buy Fruits (toggle) | `AutoBuyFruits` | `false` | Compra somente a fruta selecionada em **Select Fruit Sniper** quando ela está em promoção e dentro do saldo de Beli, com cooldown/backoff e proteção contra compra duplicada junto ao **Fruit Sniper**. Não compra se a fruta selecionada já estiver consumida/equipada. |
| Auto Fruits Hop (toggle) | `AutoFruitsHop` | `false` | Funciona somente junto com **Auto Collect Fruits**: depois de escanear/coletar as frutas soltas do servidor atual, troca de servidor quando não há fruta física no inventário nem fruta solta coletável pendente (incluindo tentativas em cooldown; duplicatas comprovadamente cheias são ignoradas). Reutiliza `AutoFarmChest:HopServer` e não depende da loja nem da fruta selecionada. |
| Auto Random Fruit (toggle) | `AutoRandomFruit` | `false` | Faz a verificação passiva de requisitos e só adquire prioridade ao comprar. Usa `Controllers.GachaClient` (`CheckGachaAsync`/`PurchaseGachaAsync`), depois `Modules.Net["RF/GachaNetworkRF"]` (`Check`/`Purchase`, `BoxName = "ZiolesGacha"`) e, por fim, o fallback legado `CommF_:InvokeServer("Cousin", "Buy")`, sem exigir `Cousin Check`. Acompanha a chegada da fruta física, pausa novas rolagens enquanto houver fruta física para guardar com **Auto Store Fruit**, pausa coleta/hop durante o roll pendente e fecha apenas janelas normais de gacha/spinner depois da recompensa confirmada (nunca janelas de evento). |
| Auto Store Fruit (toggle) | `AutoStoreFruit` | `false` | Detecta frutas físicas no personagem/Backpack (Tool com `OriginalName`/`EatRemote`), consulta `getInventoryFruits` (com fallback `getInventory`) para contar frutas guardadas e capacidade conhecida, evita duplicatas comprovadamente cheias e tenta chaves canônicas/especiais de `StoreFruit` (por exemplo `Name-Name`, `T-Rex-T-Rex`, `Bird-Bird: Falcon`) com fallbacks, restaurando a ferramenta equipada. Aceita `true` ou a remoção da Tool como sucesso; só marca a fruta como cheia após todas as chaves falharem e limpa a marca quando a contagem armazenada muda. |

**Seção Stats**

| Controle | Flag | Padrão | O que faz |
| --- | --- | --- | --- |
| Auto Upgrade Blox Fruit (toggle) | `AutoUpgradeBloxFruit` | `false` | Distribui `Data.Points` com `AddPoint` no stat `Demon Fruit`, em lotes de até 50 e respeitando o `LevelCap`. |
| Auto Upgrade Sword (toggle) | `AutoUpgradeSword` | `false` | Distribui pontos no stat `Sword` com `AddPoint`. |
| Auto Upgrade Defense (toggle) | `AutoUpgradeDefense` | `false` | Distribui pontos no stat `Defense` com `AddPoint`. |
| Auto Upgrade Energy (toggle) | `AutoUpgradeEnergy` | `false` | Distribui pontos no stat `Melee` (a stat de Energy no jogo) com `AddPoint`. |

Os toggles de **Fruit / Stats** têm prioridade sobre o **Auto Farm Level**: quando uma ação incompatível vai executar (viagem/coleta, compra, gacha, armazenamento, hop ou `AddPoint`), o gerenciador central adquire um lease de alta prioridade, pausa o **Auto Farm Level** sem desligar o toggle e libera o farm automaticamente ao terminar. Enquanto uma automação exclusiva (Boss/All Boss, Farm Chest, Bone Farm, Teleport, Auto Second Sea, Auto Race V2/V3, Saber, Saber V2 ou Auto Raid) estiver rodando, as ações de **Fruit / Stats** aguardam; iniciar uma automação exclusiva cancela uma ação de **Fruit / Stats** em andamento sem apagar os toggles. Os toggles de **Fruit / Stats** nunca são desligados automaticamente pelo controle de prioridade.

### Tab Raid

Fica entre **Fruit / Stats** e **Sea Events**, usa o ícone `Swords` e é dividida nas seções **Raid**, **Chip**, **Combat** e **Status** (**Combat** fica entre **Chip** e **Status**).

**Seção Raid**

| Controle | Flag | Padrão | O que faz |
| --- | --- | --- | --- |
| Select Raid (dropdown) | `SelectedRaid` | `Flame` | Raid usada pelo **Auto Raid**, **Auto Buy Chip** e **Buy Raid Chip**. As opções vêm de `require(ReplicatedStorage.Raids)`, mesclando `raids` e `advancedRaids` (nomes aparados, deduplicados sem diferenciar maiúsculas/minúsculas e com `Order`/`Order Raid` excluídos). Se o módulo não estiver disponível, usa o fallback `Flame`, `Ice`, `Sand`, `Dark`, `Light`, `Magma`, `Quake`, `Buddha`, `Spider`, `Phoenix`, `Dough`; `Phoenix` e `Dough` são classificadas como avançadas. A seleção é canonicalizada contra as opções aceitas; valor inválido bloqueia a ação e aparece no status em vez de inventar aliases. |
| Auto Raid (toggle) | `AutoRaid` | `false` | Automação exclusiva completa: compra o chip quando falta, viaja até a zona da raid, aciona `Select Raid`, limpa as cinco ilhas, opcionalmente desperta e repete até o toggle ser desligado. |
| Auto Awaken (toggle) | `AutoAwaken` | `false` | Opcional e opt-in: só age depois de concluir uma raid e somente se o jogador estiver na sala de awakening. Consulta `Awakener Check`, gasta Fragments via `Awakener Awaken` enquanto houver saldo e para quando o toggle é desligado ou os Fragments acabam. |

**Seção Chip**

| Controle | Flag | Padrão | O que faz |
| --- | --- | --- | --- |
| Auto Buy Chip (toggle) | `AutoBuyChip` | `false` | Auxiliar passivo: compra um `Special Microchip` para a raid selecionada quando não há chip no inventário, sem iniciar a raid nem alterar outros toggles. Adia a compra enquanto houver lease/ação de **Fruit / Stats** ou outra automação exclusiva rodando; não bloqueia prioridade nem é bloqueado por ela como automação exclusiva. |
| Allow Fruit Trade (toggle) | `AllowFruitTrade` | `false` | Opt-in explícito para permitir que `RaidsNpc:Select` consuma uma fruta física (Tool com `EatRemote` no Character/Backpack) como pagamento e habilitar a leitura do inventário armazenado/`LoadFruit` antes da moeda. Desligado por padrão para proteger frutas; com ele desligado, o inventário armazenado nunca é lido e qualquer fruta física no Character/Backpack faz a compra ser recusada. |
| Buy Raid Chip (botão) | — | — | Compra manual de um `Special Microchip` para a raid selecionada usando os mesmos requisitos, custos, cooldowns, cache, trava de compra e proteção de frutas do **Auto Raid**, com leitura fresca do inventário armazenado. Não inicia a raid. |
| Refresh Raid List (botão) | — | — | Recarrega `raids`/`advancedRaids` do módulo `Raids`, atualiza as opções do dropdown **Select Raid**, mantém a seleção se ainda existir ou cai na primeira opção válida, invalida o cache de inventário/espera de recursos se a seleção mudar e tenta sincronizar o valor exibido via `SetValue` quando a Wand UI expõe esse método. |

**Seção Combat**

| Controle | Flag | Padrão | O que faz |
| --- | --- | --- | --- |
| Low Health Retreat (toggle) | `LowHealthRetreat` | `true` | Durante o **Auto Raid**, quando existe inimigo e a vida fica no limite ou abaixo de **Retreat Health %**, solta Bring e sobe uma vez `Retreat Height` studs e ~220 studs na horizontal para longe do inimigo mais próximo. Suprime os ataques enquanto recua, mantém o ponto de fuga e só volta a lutar quando a vida recupera `20%` acima do gatilho (limitado a `95%`) ou quando não há mais inimigos. Também reseta ao desligar o toggle, morrer, sumir o personagem, concluir/parar ou descarregar. |
| Retreat Health % (slider) | `RetreatHealthPercent` | `35` | Percentual de vida que dispara o recuo (10 a 80, passo 5). A recuperação acontece `20%` acima desse valor, com teto em `95%`. |
| Retreat Height (slider) | `RetreatHeight` | `250` | Distância vertical em studs do salto de recuo (80 a 600, passo 20). |

**Seção Status** — parágrafo **Raid Status** (`ctx.State.RaidStatus` / `UI.SetRaidStatus`), com o estado dedicado do módulo. Quando o **Auto Raid** exclusivo está ativo, as mensagens também são espelhadas no status principal; ao devolver a exclusividade, o status principal volta para `Idle - toggle Auto Farm Level to start.` mesmo que o **Auto Buy Chip** passivo continue ligado. O **Auto Buy Chip** sozinho atualiza apenas o **Raid Status**, sem sobrescrever o status de outra automação.

- **Requisitos e chip:** a compra e o início exigem Sea 2 ou Sea 3, level 1100+ para hospedar, personagem válido, raid selecionada, ausência de raid ativa e um `Special Microchip` confirmado como **Tool** no Character/Backpack (objetos com o mesmo nome que não sejam Tool não contam); se o chip já existir, a compra é encerrada sem remote. O custo básico é `100.000` Beli ou troca por fruta; raids avançadas (`Phoenix`/`Dough`) custam `1.000` Fragments ou troca por fruta. Com uma fruta física em mãos e **Allow Fruit Trade** ligado, a compra usa essa fruta; sem fruta física e com **Allow Fruit Trade** ligado, a rotina tenta primeiro a fruta armazenada mais barata elegível e só cai para a moeda (`CommF_:InvokeServer("RaidsNpc", "Select", raidSelecionada)`) quando não há fruta elegível ou o inventário falha. Para escolher a fruta armazenada, lê `getInventory` (entradas com `Type` de fruta, `Count > 0`, `Name` e `Value`) com fallback para `getInventoryFruits` (cache de `RaidStoredInventoryCacheTime = 10s`; o botão manual força leitura fresca; o cache é invalidado após `LoadFruit`/`Select`, troca de seleção/toggle ou reset), escolhe a fruta elegível mais barata (empate prefere a fruta correspondente à raid), chama `LoadFruit`, aguarda a Tool física aparecer até `RaidFruitLoadTimeout = 1,5s` (poll de `RaidChipPollInterval = 0,15s`), reconfirma a Tool e só então chama `Select` uma vez; falha ou timeout de `LoadFruit` nunca chama `Select`. Raids básicas aceitam qualquer fruta armazenada; avançadas exigem `Value >= 1.000.000` ou, quando o valor não existe, fruta conhecida de alto nível/correspondente. Com **Allow Fruit Trade** desligado, o inventário armazenado nunca é lido nem `LoadFruit` é chamado, e frutas físicas bloqueiam a compra. Se não houver moeda nem fruta elegível, `Select` não é chamado e o worker aguarda `RaidChipResourceRetry = 10s` (tentativas manuais não são limitadas por esse timer). O sucesso só é aceito depois que o chip aparece como Tool (timeout `RaidChipCreateTimeout = 2,5s`, poll `RaidChipPollInterval = 0,15s`); há trava compartilhada de compra, `Select` no máximo uma vez por tentativa travada, backoff exponencial em falhas de moeda/inventário/`LoadFruit`/`Select` (a partir de ~12s, dobrando até ~120s), respeito ao cooldown e nenhum spam de `Select` quando ele falha ou quando a compra é cancelada. Uma compra básica em Beli que invoca `Select` sem produzir o chip arma o cooldown local `RaidBasicBeliCooldown = 7200s` (2h) apenas para moeda; trocas por fruta continuam permitidas e compras bem-sucedidas não armam cooldown.
- **Zonas e início:** na Sea 2 a zona é `workspace.Map.CircleIsland.RaidSummon2.Button.Main.ClickDetector` (fallback `(-6438.74, 250.65, -4501.51)`); na Sea 3 é `workspace.Map["Boat Castle"].RaidSummon2.Button.Main.ClickDetector` (fallback `(-5034.16, 314.97, -2948.15)`). Apenas o `RaidSummon2` clássico é aceito; `RaidSummon`/Order não são usados. O módulo viaja até o botão, **desequipa todas as Tools** (`Core.Equip.UnequipTools`) deixando o `Special Microchip` no inventário — o botão clássico não responde com o chip equipado na mão —, aguarda a replicação (`RaidChipEquipDelay`), procura a zona novamente, confirma que o chip continua no inventário e tenta `fireclickdetector` (fallback para `fireproximityprompt`/`Core.FireTouch`). Se a viagem interna falhar, nenhum clique remoto é disparado; os cliques de início têm intervalo (~2s) e limite (`RaidStartMaxClicks = 5`). Se o chip for consumido, o worker aguarda até ~3s pelo teleporte da raid em vez de clicar novamente; falha de início mostra `Raid: failed to start <raid> raid - retrying later.` e aplica backoff.
- **Progressão da raid:** o estado é detectado pelo `PlayerGui.Main.TopHUDList.RaidTimer` visível, marcadores próximos `Island 1`…`Island 5` / `RaidIsland1`…`RaidIsland5` em `_WorldOrigin.Locations` (distância > 7000 do centro), coordenadas distantes (> 40000) e, como fallback opcional, `Map.RaidMap.RaidIsland1`…`RaidIsland5`. O parser aceita somente nomes exatos `Island N`/`RaidIslandN` (com espaços aparados) para `N = 1..5` e rejeita sufixos como `Island 2Pass`/`RaidIsland2Pass`. Cada raid mantém `state.islandPassed` por nome + coordenadas (`%.1f`), não por identidade de instância: o worker escolhe o marcador ainda não passado mais próximo (índice maior no empate), marca-o como passado ao selecioná-lo e guarda o waypoint em `state.hoverIsland`. Se um marcador não passado aparecer a até `RaidIslandNearRadius = 400` studs do jogador teleportado, a troca é imediata; caso contrário, escolhe outro após a limpeza dos inimigos e `RaidIslandRetargetDelay = 3s`. O Tween de hover continua ativo (`minY = false`) para segurar a posição e não é parado enquanto há waypoint ativo; a chegada soma `300` em X na Ilha 2 de Phoenix. Marcadores antigos já passados e sufixos `Pass` não fazem o worker voltar de ilha, e quando o servidor conclui a raid e devolve o jogador à sea normal o worker para o Tween em vez de perseguir o último hover obsoleto. O combate usa `Core.Combat.Attack`, `Core.Equip.Equip`, `Core.Combat.EnsureHaki` e `Core.Tween.MoveTo`, respeitando **Auto Equip**, **Auto Haki** e os sliders de combate.
- **Low Health Retreat:** durante o **Auto Raid**, se a vida estiver em ou abaixo de `RetreatHealthPercent` e houver inimigo próximo, o worker calcula uma direção horizontal para longe do inimigo mais próximo (fallback `+X` se estiverem no mesmo X/Z), solta Bring (`Core.Bring.ReleaseAll(true)`) e chama `Core.Tween.MoveTo` uma vez para `posição + horizontal(220) + (0, RetreatHeight, 0)` com `minY = false`. Enquanto recua, os ataques ficam suprimidos, o alvo é reaplicado se o jogador cair abaixo dele ou se afastar, e o status mostra `Raid: <raid> | Island N | LOW HEALTH (X%) - retreating high away from attacks...`. O recuo termina quando a vida atinge `RetreatHealthPercent + 20%` (teto `95%`), quando não há mais inimigo, ao desligar o toggle, ao morrer/sumir o personagem, ao concluir/parar ou no unload; o recuo nunca altera outros toggles.
- **Conclusão, Auto Awaken e retorno:** a conclusão exige períodos de graça e, quando o timer foi visto, ausência de ilha ativa; depois o worker aguarda a estabilização e verifica o retorno à sea normal. Se **Auto Awaken** estiver ligado e o jogador estiver na sala de awakening, ele consulta `Awakener Check` (`Key`/`Cost`), chama `Awakener Awaken` esperando resultado `1` enquanto houver Fragments e limita o laço a `RaidAwakenMaxMoves` (12) movimentos; Fragments insuficientes param antes de `Awakener Awaken` e mostram `Raid: <raid> completed (N). Auto Awaken: not enough fragments (need X, have Y).`. Se ficar preso longe da sea normal após a conclusão, tenta `Awakener Teleport` para sair; só repete o ciclo depois de confirmar o retorno. Conclusões mostram `Raid: <raid> completed (N).` ou `Raid: <raid> completed (N) - K awakening move(s) unlocked.`.
- **Prioridade, pausa e limpeza:** o **Auto Raid** está em `EXCLUSIVE_MODULES` no gerenciador central e tem prioridade máxima. Ligá-lo pela UI interrompe e sincroniza as outras automações exclusivas, **exceto o Auto Quest Bartilo**, que fica pendente com toggle/worker preservados e retoma quando a raid termina. Iniciar outra automação listada (Farm Level, Chest, Boss, Bone) preserva o Bartilo; iniciar uma não preservada (Second Sea, Teleport, Saber, Saber V2) desliga o Bartilo. Enquanto está ativo, o Raid bloqueia o lease de **Fruit / Stats** e impede o Bartilo e os workers inferiores de executar. Desligar o toggle, parar o módulo ou descarregar o script encerra o worker, solta Bring/Tween e restaura o personagem sem alterar toggles alheios. O **Auto Buy Chip**, quando sozinho, é passivo e não interfere na prioridade.

### Tab Sea Events

Fica entre **Raid** e **Settings**, usa o ícone `Waves` e é dividida em **Sea Events** e **Sea Config**. Cada evento possui apenas um toggle; os parágrafos/labels de status foram removidos da seção **Sea Events**, que mantém somente os oito toggles existentes.

**Seção Sea Events**

| Controle | Flag | Padrão | O que faz |
| --- | --- | --- | --- |
| Auto Sea Events (toggle) | `AutoSeaEvents` | `false` | Toggle mestre do sistema marítimo. Ligado, inicia o worker e interrompe automações concorrentes; desligado, para o worker e limpa apenas o mestre, preservando os toggles dos eventos e a **Sea Config**. Com o mestre desligado, os subsistemas ficam em `Aguardando Auto Sea Events`. |
| Auto Sea Beast (toggle) | `AutoSeaBeast` | `false` | Procura, navega até e combate Sea Beasts naturais na zona selecionada (Sea Beasts invocados são ignorados). |
| Auto Terrorshark (toggle) | `AutoTerrorshark` | `false` | Procura, navega até e combate Terrorsharks. |
| Auto Ship Raid (toggle) | `AutoShipRaid` | `false` | Ataca navios/tripulação do Ship Raid (`Pirate Brigade`, `Pirate Grand Brigade`, `Fish Crew Member`). |
| Auto Haunted Ship Raid (toggle) | `AutoHauntedShipRaid` | `false` | Ataca navios e tripulantes do Haunted Ship Raid (`FishBoat`, `Haunted Crew Member`, `Ghost Ship`). |
| Auto Shark (toggle) | `AutoShark` | `false` | Procura, navega até e combate tubarões. |
| Auto Piranha (toggle) | `AutoPiranha` | `false` | Procura, navega até e combate piranhas. |
| Auto Rumbling Water (toggle) | `AutoRumblingWater` | `false` | Ataca o grupo de três Sea Beasts do evento Rumbling Waters; aguarda até existirem três Sea Beasts naturais na zona. |

Os estados continuam disponíveis internamente pelo contrato do módulo (`GetEventStatuses`/`ctx.State.SeaStatuses`), sem labels visíveis na seção **Sea Events**, por exemplo `Inativo`, `Desligado`, `Aguardando Auto Sea Events`, `Procurando...`, `Indo até Tiki Outpost`, `Embarcando no barco <barco>`, `Navegando na <zona>`, `Navegando até ...`, `Atacando ...`, `Esquivando ...`, `Sem arma disponível`, `Sem barco selecionado: <barco>`, `Aguardando 3 Sea Beasts` e `Aguardando prioridade: <módulo>`.

**Seção Sea Config**

| Controle | Flag | Padrão | O que faz |
| --- | --- | --- | --- |
| Select Boat (dropdown) | `SelectedBoat` | `Guardian` | Barco usado para encontrar, comprar, embarcar e navegar. Opções: `Dinghy`, `Sloop`, `Brigade`, `Grand Brigade`, `PirateSloop`, `MarineSloop`, `PirateBrigade`, `MarineBrigade`, `PirateGrandBrigade`, `MarineGrandBrigade`, `Miracle`, `The Sentinel`, `Guardian`, `Lantern`, `Sleigh`, `Beast Hunter`. Aliases genéricos (`Sloop`, `Brigade`, `Grand Brigade`) resolvem para a variante Pirate/Marine conforme o time; barcos de outros jogadores ou de outro tipo nunca são usados. |
| Select Sea Zone (dropdown) | `SelectedSeaZone` | `Zone 5` | Restringe a busca de eventos e a navegação à zona escolhida (`Zone 1`…`Zone 6` ou `Infinite`) na Sea atual. As coordenadas da Sea 3 seguem as danger zones conhecidas; Sea 2 usa waypoints oceânicos próprios e Sea 1/desconhecida usa um fallback neutro. |
| Select Weapons (dropdown multi-seleção) | `SelectedWeapons` | `Melee, Blox Fruit, Sword, Gun` | Categorias de arma permitidas em simultâneo, na ordem canônica **Melee, Blox Fruit, Sword, Gun**. O worker só equipa e ataca com categorias marcadas e verifica a disponibilidade da arma antes de cada ataque. |
| Attack Mode (dropdown) | `AttackMode` | `M1 + Skills` | `M1 Only` usa somente ataque básico; `Skills Only` usa somente skills habilitadas; `M1 + Skills` permite ambos. O modo é reconferido antes de cada ação de ataque. |
| Boat Height (slider) | `BoatHeight` | `12` | Altura de cruzeiro do barco acima do nível do assento, em studs (`0`–`50`). Controla diretamente a altura do deslocamento e pode ser alterada em tempo real; o movimento é reiniciado na nova altura. |
| Boat Speed (slider) | `BoatSpeed` | `300` | Velocidade de navegação do barco em studs por segundo (`10`–`300`). Controla a duração do deslocamento e pode ser alterada em tempo real; o movimento é reiniciado com a nova velocidade. |
| Skill Z / Skill X / Skill C / Skill V (toggles) | `SkillZ` / `SkillX` / `SkillC` / `SkillV` | `true` / `true` / `true` / `false` | Habilita cada tecla de skill individualmente. A skill só é enviada se o modo permitir skills, a categoria da arma estiver selecionada, a arma possuir a habilidade e o toggle correspondente estiver ligado. |
| Auto Buy Boat (toggle) | `AutoBuyBoat` | `false` | Quando o barco selecionado não está disponível, leva o personagem até o dealer/dock antes de comprar. Na Sea 3 o destino é o dock do **Tiki Outpost** em `Vector3.new(-16923.123046875, 9.128168106079102, 434.9346618652344)`; na Sea 2 usa o dock `Vector3.new(-5330, 5, -714)` e nas demais usa o `BoatSpawns` mais próximo quando disponível. O `CommF_:InvokeServer("BuyBoat", chave)` só é chamado dentro de 10 studs do dock, respeitando o barco selecionado, o time e um cooldown local. |
| Boat Protection (toggle) | `BoatProtection` | `false` | Monitora a vida do barco selecionado e, durante eventos marítimos ou quando a vida cai ao limite configurado, ergue o barco para uma altura segura com helpers `BoatProtectBP`/`BoatProtectBV` no assento; os helpers são destruídos ao sair do combate/parar. |
| Dodge Sea Beast (toggle) | `DodgeSeaBeast` | `true` | Ativa o comportamento de esquiva contra ataques de Sea Beast, Rumbling Waters e Terrorshark: pausa os ataques, sai do assento e move o personagem para cima e para longe enquanto houver ameaça/animação de ataque. |

O worker do **Auto Sea Events** é single-worker/single-target, compartilha a prioridade central (`EXCLUSIVE_MODULES`) e verifica bloqueadores antes de cada ciclo: cede a **Auto Raid**, **Auto Farm Chest** e **Auto Quest Bartilo** (que continuam podendo rodar), aguarda leases de **Fruit / Stats** e pausa o **Auto Farm Level** via **Auto Progression**. Iniciar outra automação exclusiva pela UI para o **Auto Sea Events** desligando apenas o toggle mestre (os subsistemas e a **Sea Config** são preservados), e iniciar **Auto Elite Hunter** ou **Auto Yama** também interrompe o **Auto Sea Events**. A navegação só é iniciada quando o personagem está realmente sentado no `VehicleSeat` selecionado (`Humanoid.SeatPart`/`Seat.Occupant`): o módulo embarca reposicionando o root sobre o assento e chamando `seat:Sit(humanoid)`, depois tweena um `CFrameValue` proxy com `TweenService` e aplica `boat:PivotTo` em cada frame para mover o modelo inteiro do barco (casco, assento e partes) usando `BoatHeight` como altura de cruzeiro e `BoatSpeed` como velocidade; o `HumanoidRootPart` acompanha o mesmo deslocamento e o tween/throttle é encerrado ao entrar em combate, desembarcar ou parar. Pelo contrato do módulo, `SetFeature` aceita as chaves de evento/configuração (incluindo `BoatHeight` e `BoatSpeed`, com clamp pelos limites), `GetEventStatuses` retorna os estados internos por evento e `Stop`/`Destroy` limpam barco, assento, tweens, helpers de proteção e status.

**Observação de validação:** como a especificação recebida termina em “Dodge Sea Beast Ativa o comportamento de esquiva”, foram implementados apenas os controles listados explicitamente acima. A detecção em servidor ao vivo de Sea Beasts naturais versus invocados, distinções de modelos de Ship Raid/Haunted Ship Raid/Rumbling Waters, o aceite do `BuyBoat`/embarque no `VehicleSeat` e o comportamento do `VirtualInputManager`/tween do barco dependem do runtime do jogo e devem ser confirmados em jogo.

### Tab Settings

**Seção Farm Config**

| Controle | Flag | Padrão | Faixa (incremento) |
| --- | --- | --- | --- |
| Bring Mob (toggle) | `BringMob` | `true` | — |
| Bring Range (slider) | `BringRange` | `300` | 50 – 500 (10) |
| Bring Limit (slider) | `BringLimit` | `8` | 1 – 20 (1) |
| Tween Speed (slider) | `TweenSpeed` | `250` | 50 – 500 (5) |
| Tween Height (slider) | `TweenHeight` | `15` | 5 – 50 (1) |
| Attack Distance (slider) | `AttackDistance` | `75` | 20 – 200 (5) |
| Attack Interval (slider) | `AttackInterval` | `0.08` | 0.03 – 0.5 (0.01) |
| Auto Equip (toggle) | `AutoEquip` | `true` | — |
| Auto Haki (toggle) | `AutoHaki` | `true` | — |

**Seção Misc**

| Controle | Flag | Padrão | O que faz |
| --- | --- | --- | --- |
| Noclip (toggle) | `Noclip` | `false` | Desliga `CanCollide` das partes do personagem e restaura os valores originais ao desligar/descarregar. |

Todas as flags são salvas automaticamente pela Wand em `ZayroHub/ScriptFlags.json` e restauradas na próxima execução (o `loader.lua` raiz limpa a instância antiga antes de criar a nova). Antes de criar os toggles, a UI pré-carrega as flags salvas em `Settings`, para um módulo iniciado por flag (por exemplo `AutoFarmChest=0`, `AutoFarmBoss=0`, `AutoFarmBone=0`, `Teleport=0` ou `AutoSaber=0`) já começar com o boss, a quest, a ilha, os sliders e o estado correto. `SelectedIsland` é resolvido para a Sea atual antes de criar o toggle **Teleport** e `SelectedRaid` é canonicalizado contra a lista de raids antes de criar os controles da tab **Raid**. As flags de toggle `AutoFarmLevel`, `AutoFarmChest`, `StopBySpecialItems`, `ServerHop`, `AutoFarmBoss`, `FarmAllBoss`, `AutoFarmBone`, `AutoSpinBone`, `Teleport`, `AutoSecondSea`, `AutoSaber`, `AutoSaberV2`, `AutoQuestBartilo`, `AutoRaceV2`, `AutoRaceV3`, `AutoRaid`, `AutoBuyChip`, `AutoAwaken`, `AllowFruitTrade`, `LowHealthRetreat`, `AutoSeaEvents`, `AutoSeaBeast`, `AutoTerrorshark`, `AutoShipRaid`, `AutoHauntedShipRaid`, `AutoShark`, `AutoPiranha`, `AutoRumblingWater`, `SkillZ`, `SkillX`, `SkillC`, `SkillV`, `AutoBuyBoat`, `BoatProtection`, `DodgeSeaBeast`, `AutoQuest`, `AutoQuestBoss`, `AutoQuestBone`, `FruitSniper`, `AutoCollectFruits`, `AutoBuyFruits`, `AutoFruitsHop`, `AutoRandomFruit`, `AutoStoreFruit`, `AutoUpgradeBloxFruit`, `AutoUpgradeSword`, `AutoUpgradeDefense` e `AutoUpgradeEnergy` seguem a mesma regra (`0` = ligado, `1` = desligado). Os dropdowns `SelectedFruitSniper`, `SelectedRaid`, `SelectedBoat`, `SelectedSeaZone` e `AttackMode` salvam o nome selecionado; `SelectedWeapons` salva a lista multi-seleção normalizada na ordem canônica; valores inválidos caem na opção padrão válida. As opções da **Sea Config** são pré-carregadas antes de qualquer callback do toggle mestre poder iniciar o módulo salvo. Os sliders salvam valores numéricos dentro dos limites de `Config.Limits`: `ChestsBeforeHop` (1–100), `RetreatHealthPercent` (10–80), `RetreatHeight` (80–600), `BoatHeight` (0–50) e `BoatSpeed` (10–300), entre outros sliders de combate e movimento.

---

## Como o Auto Farm Level funciona

O módulo roda em **um único worker** (loop de ~0,05s, protegido por `xpcall` + `debug.traceback` para nunca derrubar a UI).

### Seleção de quest

1. Tenta a seleção dinâmica com `require(ReplicatedStorage.Quests)`, usando as mesmas regras do farm original:
   - ignora `BartiloQuest`, `CitizenQuest` e `ImpelQuest`;
   - escolhe a cadeia com o maior primeiro `LevelReq <= level` dentro da sea atual (Sea 1: `< 700`, Sea 2: `700–1499`, Sea 3: `>= 1500`);
   - abaixo do level 10 filtra pelo time: `Pirates` → mobs com `bandit` no nome, `Marines` → `trainee`;
   - copia a cadeia, remove a última etapa se for etapa de boss (Task com valor 1) e escolhe a última etapa com `LevelReq <= level`.
2. Se o módulo `Quests` não existir, usa a tabela estática de `modules/data/quests.lua` (mesmos mobs, níveis e contagens `Kills`).
3. Não há parada em level máximo: passando de 2800 o script continua farmando a última quest estática disponível.

### Leitura do progresso

- Fonte principal: `require(ReplicatedStorage.GuideModule.GuideData).Data.QuestData` (`Info.Name`, `Info.Task`, `Progress`).
- Fallback: listener de `Remotes.QuestUpdate` (usado só quando `GuideData` não está disponível).
- O parser aceita `Task` numérico ou em tabela (`Amount`, `Count`, `Total`, `Need`, `[1]`), `Progress` numérico ou `true`, e nomes com plural/singular (`Bandit`/`Bandits` etc.).

### Auto Quest ligado

- Sem quest ativa ou com quest completa: viaja até o NPC (`GuideModule.Data.NPCList`, com fallbacks por nome em `workspace.NPCs` / `ReplicatedStorage.NPCs`), chama `CommF_:InvokeServer("StartQuest", questId, stageIndex)` até 3 vezes e confirma pela `GuideData`.
- Quest ativa diferente da selecionada: chama `CommF_:InvokeServer("AbandonQuest")` e recalcula no próximo tick.
- Quest ativa compatível e incompleta: farma o mob pendente (trocando de mob quando a task tem mais de um e o primeiro termina).

### Auto Quest desligado

- **Nunca** chama `StartQuest` nem `AbandonQuest`.
- Se houver quest ativa incompleta, farma o mob dela (mostra o nome da quest no status).
- Se não houver quest ativa (ou ela estiver completa), farma o mob da quest selecionada para o level e mostra `Quest: None (Auto Quest off)`.
- Para entregar a quest concluída, ligue o Auto Quest novamente.

### Alvos, grupos e ondas

- **Atualização contínua:** a cada tick (~0,05s) o módulo chama `Core.GetLivingEnemies(mobName)` / `Core.FindEnemies`, que varre `Workspace.Enemies` do zero e retorna todos os NPCs vivos com o nome do mob (ignorando `Ignored` e `Health <= 0`), ordenados pela distância ao jogador. Não há cache de um alvo único: NPCs mortos, removidos ou ignorados saem da lista imediatamente.
- **Onda atual:** todos os NPCs vivos encontrados no início da onda são acompanhados até serem derrotados. Se um deles morrer e renascer (ou um novo NPC aparecer) enquanto ainda houver outro NPC vivo da onda, o respawn/novo NPC fica para a próxima onda; o farm continua imediatamente nos alvos vivos restantes em vez de esperar ou perseguir o respawn. Quando todos os alvos da onda morrem, a próxima onda inclui todos os NPCs vivos no momento (inclusive os respawns), sem parada.
- **Agrupamento:** a partir do alvo vivo mais próximo, o módulo monta o grupo conectado por proximidade (`Internal.AutoFarmGroupRadius = 90`, limitado por `AttackDistance`) e usa a **média das posições do grupo** como centro de farm. O Bring Mob e o Tween usam esse centro, não a posição de um único NPC. Quando o grupo atual termina, o próximo grupo vivo mais próximo é escolhido automaticamente; grupos separados no mapa não são misturados no mesmo centro.
- **Sem ignorar NPCs do grupo:** o Auto Farm Level usa `Internal.AutoFarmMaxTargets = 0` (sem limite de 12) por padrão, então todos os NPCs vivos dentro de `AttackDistance` entram na coleta e no rodízio de ataque. Como listas grandes de extras podem ser rejeitadas pelo servidor, cada pacote M1 segue o **Bacon Hub (OPEM)** e envia no máximo `Internal.FastAttackMaxTargets = 10` alvos (primário + até 9 extras); os demais entram nos próximos ciclos por rotação de menos atacado recentemente. Se `AutoFarmMaxTargets` for positivo, ele limita a coleta; se `AttackTargetsPerCycle` for positivo, ele sobrescreve o limite por pacote. O centro do grupo e o Bring mantêm o grupo ao alcance; se um subgrupo ficar fora do alcance, os alvos restantes passam a ser o próximo grupo/seleção assim que os mais próximos forem derrotados.

### Combate

- **Armas normais (Melee/Sword/Gun):**
  - Resolve `Modules.Net`: se `RE/RegisterAttack`/`RE/RegisterHit` tiverem `Virtual == true` (ou faltarem), usa `Net:RemoteEvent("RegisterAttack")` / `Net:RemoteEvent("RegisterHit", true)`; remotes reais não virtuais são disparados diretamente.
  - `Core.Combat.CollectHits` coleta os alvos vivos dentro de `AttackDistance` ordenados por **(menos atacado recentemente, distância)**. O limite padrão genérico `Internal.MaxTargets = 12` continua valendo para os demais módulos; o Auto Farm Level passa `Internal.AutoFarmMaxTargets = 0`, que remove o corte da coleta e inclui todos os NPCs vivos no raio. Cada ciclo envia **um único pacote M1**, com **um único `RegisterAttack:FireServer(0.43, combo)`** (o `0.43` como primeiro argumento e o combo do moveset como segundo; sem `CombatUtil`, apenas `0.43`) e **um único envio de hits** (nativo ou `RegisterHit`). O primário é a parte de hit do primeiro alvo e `extras` é uma lista de `{model, Head}` (fallback `PrimaryPart`/`HumanoidRootPart`) com os demais alvos do lote; o primário não é repetido em `extras`. Usar `Head` (como o hub OPEM) evita que o servidor rejeite extras em rigs atuais; disparar vários pares `RegisterAttack`/`RegisterHit` no mesmo instante faz o servidor aceitar só o primeiro alvo.
  - **Sistema do Bacon Hub (OPEM):** o combo é calculado por `Modules.CombatUtil` (`GetWeaponName(tool)` → `GetWeaponData(name).Moveset.Basic`) e alterna `1..N`, reiniciando ao trocar de ferramenta; se o módulo não estiver disponível, `RegisterAttack` recebe apenas `0.43`. O lote padrão é **`Internal.FastAttackMaxTargets = 10`** (primário + até 9 extras), igual ao `Fast Targets = 10` do OPEM, porque listas de extras maiores podem ser rejeitadas pelo servidor e deixar só o primário levando dano. Quando há mais alvos coletados do que o limite, os ciclos seguintes usam rotação por **menos atacado recentemente** (empate pela ordem de distância), sem starvation mesmo que o Bring/os mobs mudem a ordem de distância.
  - Se `Internal.AttackTargetsPerCycle` for definido com um valor positivo (por exemplo `2`), ele sobrescreve o limite por pacote (primário + até `N-1` extras); `0` usa o padrão `FastAttackMaxTargets = 10`. O `CollectHits` e o envio compartilham a mesma ordenação por menos atacado recentemente para que nenhum alvo fique permanentemente fora de um limite finito.
  - Se `ReplicatedStorage.Global.SendHitsToServer` existir, ele é **sempre preferido** (como no modo Auto do OPEM), independente de `COMBAT_REMOTE_THREAD`: chama `RegisterAttack:FireServer(0.43, combo)` (ou `0.43` sem combo) e `SendHitsToServer(primário, extras)` uma única vez por ciclo, com a mesma lista `extras` e identidade de thread 2 (`getthreadidentity`/`setthreadidentity`, ou `getidentity`/`setidentity`). Se o envio nativo não existir ou falhar, o Core usa `RegisterHit:FireServer(primário, extras)` como fallback.
- **Blox Fruit:** usa `tool.LeftClickRemote:FireServer(direcao.Unit, combo)`, com combo alternando 1 → 2 → 1 (máx. 2), reset após 0,5s sem atacar. O alvo primário do clique também roda pela ordem de menos atacado recentemente, então a mira direta passa por todos os NPCs do grupo; o golpe em área continua atingindo os próximos.
- **Auto Equip:** equipa via `Humanoid:EquipTool` a primeira Tool do Backpack/Character cuja categoria bata com o tipo escolhido (`GetAttribute("WeaponType")`, depois `ToolTip`, e `LeftClickRemote` como critério de fruta). `"Demon Fruit"` é normalizado para `"Blox Fruit"`. Verificado a cada 0,5s.
- **Auto Haki:** se não existir o filho `HasBuso` no personagem, chama `CommF_:InvokeServer("Buso")` (no máximo 1x por segundo).

### Bring Mob

- Sobe `LocalPlayer.SimulationRadius` **e** `LocalPlayer.MaxSimulationRadius` (como o Bring atual do jogo) com `setscriptable` + `sethiddenproperty` (ou atribuição direta como fallback), refrescando a cada ~0,05s e imediatamente antes dos ataques; confere `SimulationRadius` quando a propriedade é legível. Sem `MaxSimulationRadius`, o teto do motor pode deixar os mobs puxados como "fantasmas" no cliente e o servidor rejeita os hits extras. Se o executor não suportar, o Bring Mob é **desligado automaticamente** (o toggle é sincronizado na UI + notificação) e o farm continua no modo normal.
- **Ownership Check (Bacon Hub/OPEM):** quando `isnetworkowner` existe e `Internal.BringOwnershipCheck = true` (padrão), só puxa/mantém mobs cujo `HumanoidRootPart` está sob posse de física do cliente depois de elevar `SimulationRadius`/`MaxSimulationRadius`. Mobs sem ownership não são movidos no cliente (evita "fantasmas" que o servidor ignora na lista de extras); se a posse for perdida, o mob é solto e volta à posição original.
- Puxa os mobs dentro de `BringRange` ao redor do **centro do grupo** (do mais próximo para o mais distante) até `BringLimit`, empilhando-os em até `Internal.BringSpacing = 2.5` studs do centro (posições estáveis em ângulo áureo, como o espaçamento padrão do Bring do OPEM) e `BringHeight = 3`. O Bring continua sendo atualizado a cada ~0,08s e libera automaticamente registros de NPCs mortos/removidos/sem ownership; quando `BringLimit` é menor que o grupo, os demais NPCs do grupo ainda são atacados pelo raio e entram nas vagas conforme os puxados são derrotados.
- Congela cada mob com `WalkSpeed = 0`, `AutoRotate = false`, `CanCollide = false` e `CFrame` direto com `AssemblyLinearVelocity`/`AssemblyAngularVelocity` zeradas (sem `BodyVelocity`, como o Bring do OPEM), gravando atributos `IsGrabbed`, `MidPoint` e `OldPosition`. A limpeza ainda remove `BodyVelocity "FarmingVelocity"` deixado por execuções antigas.
- Ao soltar (morto, troca de quest/mob, perda de ownership, desligar o Bring Mob, parar o farm ou descarregar), restaura posição/rotação originais, atributos, velocidades e colisões. Também há uma limpeza de mobs "presos" de execuções anteriores.

### Movimento (Tween)

- Loop em `RunService.Heartbeat`: move o `HumanoidRootPart` por `CFrame.lookAt` na velocidade `TweenSpeed` (studs/s), sempre olhando na horizontal para o alvo, zerando velocidades e com `AutoRotate = false` enquanto ativo.
- O worker atualiza o destino a cada tick: hover `TweenHeight` acima do centro do grupo vivo atual (ou do alvo único, quando só há um), ponto do NPC ou spawn mais próximo do mob (quando nenhum inimigo está vivo). O grupo é recalculado a cada tick a partir dos NPCs vivos, então a posição de hover acompanha o grupo em vez de ficar presa a um único NPC.
- **Segurança global contra água:** por padrão, `Tween.MoveTo(targetPos, facePos, arriveDistance, minY)` usa o piso de altitude `Core.GetWaterSafeY()` = `Core.GetSeaWaterY()` + `Internal.TweenWaterClearance` (padrão **15** studs). O destino e cada passo do CFrame são limitados a `Y >= piso`, inclusive se o personagem começar abaixo dele. Isso vale para **todos** os módulos que usam o Tween (Auto Farm Level, Farm Chest, Auto Farm Boss, Auto Farm Bone, Auto Second Sea, Auto Saber, Auto Saber V2, Teleport e Auto Raid), inclusive durante hovers, perseguição de alvos na água e deslocamento entre pontos; nenhum módulo precisa passar o piso manualmente.
- `minY` continua aceitando um número para sobrescrever o piso; `minY = false` desativa o piso apenas em chamadas internas explícitas. O **Auto Saber V2** usa um piso próprio mais alto (`Game.SeaWaterY` + `SaberV2WaterClearance` = 35) e mantém o hover seguro mesmo nas esperas/troca de alvo/pós-kill. O **Teleport** usa `minY = false` somente para segurar uma ilha já alcançada; na **Submerged Island** (Sea 3), isso só acontece depois que o remote confirma a entrada no mapa submerso. O **Auto Raid** também usa `minY = false` para manter o hover `60` studs acima dos marcadores das ilhas da raid, inclusive durante a chegada e a luta, e para o salto vertical do **Low Health Retreat** longe dos ataques.
- `Core.TravelTo` e a travessia do portal usam viagem em duas etapas quando o destino fica abaixo do piso: primeiro voam na altitude segura até a posição horizontal do destino e só então descem para o ponto final (NPC, porta, waypoint de portal ou ilha baixa do Teleport). Assim o personagem não atravessa o oceano baixo/submerso, mas ainda chega aos destinos baixos necessários. O **Teleport** só desce até o destino exato depois que `Core.TravelTo` confirma a chegada com segurança. A **Submerged Island** não passa por `Core.TravelTo`: a entrada é feita pelo `RF/SubmarineWorkerSpeak` e o Tween só segura o centro depois da chegada.
- Níveis da superfície da água por Sea em `Game.SeaWaterY`: Sea 1 `0.039425432682037354`, Sea 2 `-0.05731835961341858`, Sea 3 `0.039481014013290405` (exposto também por `Core.GetSeaWaterY(seaIndex)`).

---

## Como o Farm Chest funciona

O módulo `modules/functions/autofarm_chest.lua` roda em **um único worker** (loop de ~0,05s, com `xpcall`) e usa `Core.GetCharacter`, `Core.Equip` e `Core.Combat.EnsureHaki`.

### Descoberta dos baús

A cada ciclo o módulo varre e deduplica todas as fontes conhecidas, ordenando os baús do mais próximo para o mais distante:

- filhos (e subpastas) de `Workspace.ChestModels` — cobre todos os tipos atuais de baú;
- instâncias com tags de baú via `CollectionService:GetTagged`: `_ChestTagged`, `Chest`, `Chests` e `chest`;
- baús legados `Workspace.Chest1`, `Chest2`, `Chest3` (`^chest%d+$`, sem diferenciar maiúsculas) e uma pasta alternativa `Workspace.Chests`;
- `Workspace.Map.MysticIsland.Chests` (com fallback para `MirageIsland`);
- varredura ampla de fallback em `Workspace:GetDescendants()` a cada ~4s (`ChestDeepScanInterval`), procurando qualquer `BasePart`/`Model` cujo nome contenha `chest` fora das pastas conhecidas (ignorando caixas/containers e falsos positivos como NPC/shop/gui).

São ignorados baús sem `Parent` ou com atributos verdadeiros `IsDisabled`, `Disabled`, `Opened`, `IsOpened`, `Collected`, `IsCollected`, `Claimed` ou `IsClaimed`. A posição é resolvida por `BasePart` direto, `RootPart`, `PushBox`, `Hitbox`, `PrimaryPart`, `GetPivot()` ou pelo primeiro `BasePart` descendente (nessa ordem).

### Coleta e abertura

- O deslocamento até o baú é feito com `Core.TravelTo` (**Tween seguro contra água**), sem teleporte instantâneo: o personagem se aproxima com `TweenSpeed` e para dentro de `ChestTravelArriveDistance` (~3 studs). Se o baú estiver abaixo do piso seguro, o trajeto acontece primeiro na horizontal na altitude segura (`Core.GetWaterSafeY()`) e só desce quando já está perto do baú, como nos demais destinos baixos. Se o deslocamento não terminar em `ChestTravelTimeout` (~25s) ou falhar, o baú entra em cooldown e o status mostra `Farm Chest: could not reach <baú>; skipping...`.
- Ao chegar, são disparados `firetouchinterest(root, part, 0)` e `firetouchinterest(root, part, 1)` em cada parte pai de descendentes `TouchTransmitter` (ou no `RootPart`/âncora/baú quando não há `TouchTransmitter`), além de `fireproximityprompt` quando existe um `ProximityPrompt`.
- Depois de chegar, o módulo repete o toque a cada ~0,1s até o baú desaparecer/ficar indisponível ou estourar `ChestOpenTimeout` (~1,5s, contado após a chegada). A coleta é confirmada por vários sinais, não só pela presença do baú: desaparecimento/atributo de aberto, mudança em atributos do baú, `ProximityPrompt.Enabled` de `true` para `false`, aumento de `Transparency` para `>= 0.9`, `CanCollide`/`CanTouch` de `true` para `false`, remoção de descendentes ou mudança nos atributos/leaderstats do jogador (por exemplo `Beli`/dinheiro/XP creditado). Se o baú continuar visível após um sinal de coleta, ele é marcado como processado no servidor atual para não ser contado duas vezes.
- Baús que não apresentam nenhum sinal de abertura entram em cooldown de ~8s (`ChestRetryCooldown`), não contam para o total e são tentados de novo depois. Ao trocar de servidor, a lista de baús processados é limpa.
- Quando não há baús disponíveis, o worker aguarda ~0,5s (`ChestWaitInterval`) antes de procurar novamente.

### Stop by special items

- Com **Stop by special items** ligado, o módulo procura `God's Chalice` e `Fist of Darkness` diretamente no `Backpack` e no `Character` antes de coletar, durante o deslocamento com Tween (cancelando a viagem), durante a tentativa de abertura e logo após cada coleta.
- Ao encontrar um dos itens, o **auto Farm chest** é encerrado, `Settings.AutoFarmChest`, o toggle e a flag são sincronizados como desligados, uma notificação/status é exibido (`Farm Chest stopped: special item found (...)`) e **nenhum hop é feito**, mesmo que o limite de baús já tenha sido atingido.
- Com a opção desligada, os itens são ignorados e o farm continua normalmente.

### Slider e server hop

- `ChestsBeforeHop` (slider **Chests before server hop**, 1–100, padrão 10) define quantos baús coletar no servidor antes de pular. O slider é ignorado quando **server hop** está desligado; nesse caso o módulo nunca consulta a API de servidores nem chama `ReplicatedStorage.__ServerBrowser`.
- Com **server hop** ligado, cada servidor tem seu contador `collected`. O hop é feito antes de coletar o próximo baú quando `collected >= ChestsBeforeHop`. Se não houver baús disponíveis por ~1,5s (`ChestEmptyHopDelay`), o módulo também faz hop antecipado mesmo abaixo do limite.
- A busca usa `GET https://games.roblox.com/v1/games/{PlaceId}/servers/Public?sortOrder=Asc&excludeFullGames=true&limit=100`, com transporte HTTP do loader, `request` (quando disponível), `game:HttpGet` e `HttpService:JSONDecode`, percorrendo até 5 páginas (`ChestHopMaxPages`) via `nextPageCursor` com ~0,4s (`ChestHopPageDelay`) entre páginas. São aceitos servidores retornados como tabela com `id` string diferente do servidor atual, ainda não vistos na mesma busca e com `playing < maxPlayers` (campos numéricos ausentes/inválidos contam como 0; servidores com 0 jogadores e vaga são aceitos, como no exemplo funcional). A ordem é a da própria API (`Asc`), sem reordenação por população.
- Para cada candidato, o módulo exige que `ReplicatedStorage.__ServerBrowser` exista e seja um `RemoteFunction`, e chama `__ServerBrowser:InvokeServer("teleport", jobId)` dentro de `task.spawn` para não travar o worker. A chamada é observada a cada ~0,2s por até ~9s (`ChestHopInvokeTimeout`): erro no `pcall` gera `teleport_failed`, término sem confirmação dentro do prazo gera `attempt_timeout`. Se a chamada retornar com sucesso, o módulo aguarda até ~3s (`ChestHopRequestWait`) uma mudança em `game.JobId`; se o `game.JobId` mudar enquanto o `InvokeServer` ainda estiver pendente, o hop é confirmado na hora.
- São tentados até 8 servidores (`ChestHopMaxAttempts`), com ~1s (`ChestHopAttemptDelay`) entre tentativas. `lastHopJobId` registra a última instância tentada. Só depois de confirmar o novo `game.JobId` o contador `collected`, os baús em cooldown/processados e o tempo sem baús são zerados e `hopCount` é incrementado; `totalCollected` continua acumulando.
- Se a API falhar, não houver servidor válido, o `__ServerBrowser` não existir ou nenhuma das tentativas confirmar o novo servidor, o módulo informa `Farm Chest: server hop failed (...); retrying...` e espera ~3s (`ChestHopRetryDelay`) antes de fazer uma nova busca desde a primeira página, sem spam e sem fallback via `TeleportService`. Os motivos de falha incluem `server_browser_unavailable`, `http_failed`, `decode_failed`, `no_http_service`, `no_servers`, `teleport_failed`, `attempt_timeout` e `not_confirmed`.

### Ciclo de vida e exclusividade

- **Auto Farm Chest** é exclusivo com as demais automações principais: ligar outro módulo (Auto Farm Level/Boss/Bone, Teleport, quests da tab Quest ou **Auto Raid**) desliga e sincroniza o **Farm Chest**; ligar o **Farm Chest** desliga e sincroniza os outros. O **auto Spin bone** continua independente e seu status não sobrescreve o status do Farm Chest. O **Auto Buy Chip** passivo pode continuar ligado, mas adia compras enquanto o **Farm Chest** roda.
- **Auto Equip** e **Auto Haki** continuam funcionando durante a coleta e as esperas, usando a arma selecionada e `Buso` com limite de ~1x/s.
- O estado exposto por `GetState()` inclui `status`, `collected` (servidor atual), `totalCollected`, `hopCount`, `lastChest`, `lastHopJobId` e `lastError`.
- Desligar o toggle ou chamar `Unload` cancela o worker (inclusive durante o Tween), solta o Bring, para o Tween e restaura o personagem.

---

## Como o Auto Farm Boss funciona

O módulo `modules/functions/autofarm_boss.lua` também roda em **um único worker** (~0,05s, com `xpcall`) e usa os mesmos helpers de movimento, combate, Auto Equip e Auto Haki.

### Dados e seleção

- `modules/data/bosses.lua` lista os bosses por Sea (Sea 1: 15, Sea 2: 8, Sea 3: 11), com nomes atuais como canônicos e nomes antigos como aliases.
- O dropdown **Select Boss** mostra somente os bosses da Sea atual no formato `Nome (Lv N)`. Um `SelectedBoss` salvo inválido cai no primeiro boss da Sea; um nome antigo/alias é convertido para o label canônico.
- O spawn é descoberto em tempo de execução varrendo pastas de spawns em `ReplicatedStorage`/`Workspace` e caindo para a posição estática `pos` do boss quando necessário.
- Bosses marcados com `summonOnly = true` (`Megalo Guard`, `Cursed Skeleton Boss`, `Heaven's Guardian`, `Hell's Messenger`, `Cake Prince`) continuam selecionáveis no modo individual, mas são ignorados pelo **Farm all Boss**.

### Modos

- **Auto Farm Boss** (`single`): farma o boss selecionado e, depois de matar, espera o respawn indefinidamente.
- **Farm all Boss** (`all`): percorre em ordem os bosses da Sea que não são `summonOnly`. Depois de uma kill, avança após `BossKillAdvanceDelay` (0,6s); se o boss não estiver presente/spawnado, avança após `BossSpawnWaitTimeout` (20s).
- Os dois modos são exclusivos entre si e também exclusivos com **Auto Farm Level**, **Auto Farm Chest**, **Auto Farm Bone**, **Teleport**, **Auto Second Sea**, **Auto Saber**, **Auto Saber V2** e **Auto Raid**: iniciar um desliga o outro e sincroniza os toggles na UI.

### Auto Quest Boss

- **Ligado:** procura a quest de boss da Sea atual em `ReplicatedStorage.Quests` (uma etapa com task única de quantidade 1, preferindo nível próximo ao boss e nome compatível) e usa `boss.quest` como fallback estático. O level de desbloqueio vem de `LevelReq` (fallback: nível estático/boss).
  - Se houver quest completa, entrega no NPC primeiro.
  - Se a quest ativa for de outro boss/etapa, abandona com `AbandonQuest`.
  - Se desbloqueada e ainda não ativa, viaja até o NPC (incluindo o portal do Underwater City quando for o caso, como `King Neptune`) e chama `StartQuest`, confirmando pela `GuideData`.
  - Se o boss estiver bloqueado pelo level ou não tiver quest de boss, **não** chama `StartQuest` nem `AbandonQuest`.
- **Desligado:** nunca chama `StartQuest` nem `AbandonQuest`; apenas farma o boss selecionado/rotação.
- **Farm all Boss + Auto Quest Boss:** depois da kill, o módulo espera a quest ficar `allDone`, entrega a recompensa no NPC e só então avança para o próximo boss.

---

## Como o Bone Farm funciona

O módulo `modules/functions/autofarm_bone.lua` roda na **Sea 3** e usa os mesmos helpers compartilhados de Bring, Tween seguro contra água, Auto Equip, Auto Haki e combate M1.

- **Requisito de Sea:** ligar o **Auto Farm Bone** fora da Sea 3 encerra o módulo imediatamente, sincroniza o toggle/flag como desligado, informa `Auto Farm Bone requires Sea 3 (current Sea N).` e não chama quests.
- **Mobs de bone:** `Reborn Skeleton`, `Living Zombie`, `Demonic Soul` e `Posessed Mummy` (aliases com acento/variações como `Possessed Mummy` são resolvidos pelo matcher compartilhado). O ponto de referência do Haunted Castle é `Vector3.new(-9506.234375, 172.130615234375, 6117.0771484375)` e os spawns estáticos ficam em `modules/data/spawns.lua`.
- **Quests por level (Auto Quest ligado):**
  - Level `>= 2025`: `HauntedQuest2` stage 1 (`Demonic Soul`, NPC em `Vector3.new(-9516.99316, 172.017181, 6078.46533)`).
  - Level `>= 2000`: `HauntedQuest1` stage 2 (`Living Zombie`).
  - Level `>= 1975`: `HauntedQuest1` stage 1 (`Reborn Skeleton`).
  - Level `< 1975`: nenhuma quest de bone é selecionada; **nunca** chama `StartQuest` nem `AbandonQuest`, apenas farma os undead de bone.
- **Auto Quest ligado:** sem quest ativa ou com quest completa (`allDone`), viaja até o NPC, chama `StartQuest` e confirma pela `GuideData`; quest ativa de outro tipo é abandonada com `AbandonQuest`; qualquer quest ativa cujo mob seja um undead de bone é aceita e seguida; ao completar, entrega/reaceita no NPC.
- **Auto Quest desligado:** nunca chama `StartQuest` nem `AbandonQuest`; farma qualquer um dos quatro undead de bone (ou o mob da quest ativa, se houver) e mostra `Quest: None (Auto Quest off)` quando não há quest aproveitável.
- **auto Spin bone:** worker separado que consulta `CommF_:InvokeServer("Bones", "Check")` e, quando a contagem é um número `>= 50`, chama `CommF_:InvokeServer("Bones", "Buy", 1, 1)` para girar Random Surprise. A contagem é relida a cada ~0,8s; se a leitura falhar ou o servidor rejeitar, o worker evita comprar sem contagem confirmada e faz backoff. Ele **não** para nem é parado pelas automações exclusivas; só é encerrado ao desligar o próprio toggle ou no `Unload`.
- **Bone count:** o parágrafo ao vivo é atualizado por um poller passivo a cada ~0,75s e também é limpo no `Unload`.
- **Exclusividade e Auto Equip:** **Auto Farm Bone** é exclusivo com as demais automações (Auto Farm Level, Auto Farm Chest, Auto Farm Boss, Teleport, quests da tab Quest e **Auto Raid**), mas o **Auto Equip** e o **Auto Haki** funcionam enquanto ele roda.

---

## Como o Teleport funciona

O módulo `modules/functions/teleport.lua` usa `modules/data/islands.lua` (Sea 1: 18 ilhas; Sea 2: 16; Sea 3: 15) e expõe `TravelSea(1|2|3)` para os botões da tab **Teleport**.

- **Botões de Sea:** chamam `TravelMain`, `TravelDressrosa` ou `TravelZou`. Se o jogador já estiver na Sea escolhida, apenas mostram `Already in Sea X.` sem remote e sem parar automações. Em uma troca real de Sea, a UI para as automações concorrentes (inclusive **Teleport**, **Auto Farm Chest** e **Auto Farm Bone**) antes de chamar o remote.
- **Ilhas normais:** `Core.TravelTo` leva o personagem com o Tween seguro contra água; ao chegar, o módulo mantém um Tween ativo segurando a posição exata (inclusive destinos baixos, com `minY = false` apenas após a chegada segura). Alterar a ilha selecionada com o toggle ligado cancela a viagem anterior e inicia a nova.
- **Entradas especiais:** `Sky Island 2`, `Sky Island 3` e `Mansion` usam `CommF_:InvokeServer("requestEntrance", posição)`, aguardam ~0,5s, verificam a proximidade (raio de 120 studs) e repetem após ~2s se necessário. `Under Water Island` continua usando o portal do Underwater City descrito abaixo.
- **Submerged Island (Sea 3):** a entrada é feita somente pelo `RemoteFunction` `RF/SubmarineWorkerSpeak` (em `ReplicatedStorage.Modules.Net`): primeiro `InvokeServer("AskKilledTikiBoss")` e, se o retorno não for `false`, `InvokeServer("TravelToSubmergedIsland")`, sem argumentos extras. O módulo só considera a chegada quando o personagem está abaixo de `Y = -500` e a até 5.000 studs do centro `(11256, -2138, 9888)`; então mantém o Tween no centro com `minY = false`. Se a ilha estiver bloqueada (`AskKilledTikiBoss == false`), o toggle é desligado com a mensagem de requisito. Se o remote faltar, falhar ou recusar (`false`/`-1`), o módulo repete após ~5s. Não há `Core.TravelTo` nem `requestEntrance` para essa ilha.
- **Cursed Ship (Sea 2):** a travessia usa o par de portais do jogo. Na entrada, o módulo viaja com `Core.TravelTo` até `(-6504.41, 83.26, -122.10)`, toca `GhostShip.Teleport` e chama `requestEntrance` para o spawn interno; se a confirmação em `TeleportCursedWait` (~2s) falhar, repete após `TeleportCursedRetry` (~1,5s). Na saída para outra ilha da Sea 2, viaja até o waypoint interno `(920.48, 154.9, 32838.96)`, toca `GhostShipInterior.Teleport` e chama `requestEntrance` para o spawn externo `(-6508.55, 89.03, -132.84)`, ao lado do ponto externo informado. A detecção do interior usa a bounding box de `Map.GhostShipInterior` (padding de 60 studs) com fallback de raio de 1000 studs (`TeleportCursedRadius`); se já estiver dentro, o portal de entrada é pulado.
- **Underwater City:** ao selecionar `Under Water Island` (ou `Underwater City` como alias), `Core.TravelTo` detecta que o destino está dentro de `X > 50000 and X < 70000` e faz a travessia segura pelo portal `Entrance`/`Exit`, com `requestEntrance(spawnPos)` e as mesmas regras de tentativas do portal.
- **Limpeza:** desligar o toggle ou chamar `Unload` cancela o worker, para o Tween, solta o Bring e restaura rotação/velocidade do personagem.
- **Aliases suportados:** além dos labels do dropdown, `Core.ResolveIsland` aceita variações como `Windmill`, `Submerged`, `Cursed`, `Haunted Ship`, `Underwater City`, `First Spot`, `Usopp Island`, `Colosseum`, `Candy Island` e `Mini Sky`.

---

## Como o Auto Quest Bartilo funciona

O módulo `modules/functions/auto_bartilo.lua` automatiza a quest do **Bartilo** na **Sea 2** para jogadores com **Level 850+** (o nível 775 em `quests.lua` é o nível do mob Swan Pirate, não o requisito da quest). Ele usa os helpers compartilhados de viagem/Tween, Bring, Equip, Haki e combate, e confirma cada etapa por dados do jogo/servidor.

- **Pré-requisitos e conclusão:** se o jogador já tiver **Warrior Helmet** no Backpack/Character, a quest é considerada concluída e o toggle é desligado. Fora da Sea 2 ou abaixo do Level 850, mostra o aviso correspondente e desliga somente o próprio toggle. O estado da quest é lido preferencialmente por `CommF_:InvokeServer("BartiloQuestProgress")` sem argumentos, que retorna as flags `KilledBandits`, `KilledSpring` e `DidPlates`. Somente quando a resposta em tabela não está disponível, o módulo usa `CommF_:InvokeServer("BartiloQuestProgress", "Bartilo")`: resultado numérico `3` = concluída, `2` = puzzle do Coliseu (`DidPlates`), `1` = Jeremy e outros valores = iniciar a quest.
- **Etapas:** `!KilledBandits` → **50 Swan Pirates**; `KilledBandits && !KilledSpring` → **Jeremy**; `KilledBandits && KilledSpring && !DidPlates` → **puzzle do Coliseu**; as três flags verdadeiras → **concluída**. O status ao vivo mostra `Auto Quest Bartilo: Swan Pirates n/50`, o andamento do Jeremy e `Auto Quest Bartilo: Colosseum puzzle n/8`.
- **Swan Pirates:** viaja até o Bartilo, abandona uma quest ativa incompatível e inicia `BartiloQuest` pelo NPC. O progresso é lido de `Core.ReadQuestData` (título/tarefa/progresso de Swan Pirate); se os dados de quest não atualizarem dentro da tolerância, continua atacando Swan Pirates e só considera a etapa pronta quando os dados do jogo/servidor confirmam. Ao completar 50, volta ao Bartilo e chama `("BartiloQuestProgress", "Bartilo")` para entregar/sincronizar, repetindo o turn-in se as flags ainda não avançarem.
- **Jeremy:** quando as flags indicam a etapa, retorna ao Bartilo uma vez para sincronizar (`("BartiloQuestProgress", "Bartilo")`), viaja até o spawn do Jeremy e luta usando `Core.FindEnemies`/`FindNearestEnemy`/`FindBossEnemy` e o combate compartilhado. Se Jeremy foi visto vivo e desapareceu, aguarda a confirmação das flags no servidor antes de avançar; se ele reaparecer sem confirmação, luta novamente. A sincronização é repetida a cada `BartiloJeremySyncInterval` (~20s) enquanto a etapa não confirma.
- **Puzzle do Coliseu:** viaja para o centro `(-1836, 14, 1714)` quando está a mais de 45 studs e percorre `Plate1`…`Plate8` (ou os CFrames de fallback). Para cada placa, para o Tween/Bring e dispara o toque seguro sequenciado `firetouchinterest(root, placa, 0)` → pausa de 0,05s → `firetouchinterest(root, placa, 1)` → 0,12s, com fallback para `Core.FireTouch`. Depois chama `("BartiloQuestProgress", "DidPlates")`; se não confirmar, espera ~0,25s e tenta `DidPlates` mais uma vez. Em seguida chama `("BartiloQuestProgress", "Bartilo")` e tenta atualizar o inventário (`RefreshInventory`) para detectar o Warrior Helmet. A conclusão só é aceita com as **três flags verdadeiras** (`DidPlates && KilledBandits && KilledSpring`) **ou** o **Warrior Helmet** no inventário — a flag `DidPlates` sozinha não conclui a quest. Morte, bloqueador de prioridade ou etapa incompleta reiniciam a sequência das 8 placas.
- **Prioridade e pendência:** a ordem é **Auto Raid > Farm Chest + Server Hop > Auto Quest Bartilo > Auto Farm Level, Auto Farm Boss, Auto Farm Bone, Auto Farm Chest (sem hop) e coleta de frutas**. Com o Bartilo ligado durante uma **Raid** (`Settings.AutoRaid`, worker `AutoRaid` rodando ou `IsRaidActive()`) ou com **Auto Farm Chest + Server Hop** ativos, o worker do Bartilo fica pendente exibindo o motivo (`Raid/AutoRaid` ou `Farm Chest + Server Hop/AutoFarmChest`), sem desligar o toggle nem destruir o progresso da etapa; ao terminar o bloqueador, ele retoma automaticamente. Enquanto o Bartilo está desejado (mesmo pendente), o **Auto Farm Level** é pausado com o motivo `AutoQuestBartilo` via **Auto Progression** e retoma quando o Bartilo desliga o próprio toggle; **Auto Second Sea** é suspenso preservando o toggle, e os workers de **Boss**, **Bone** e **Chest** pausam sem apagar toggles (parando Tween/Bring e retomando no próximo ciclo). O **auto Spin bone** continua independente.

---

## Como o Auto Second Sea funciona

O módulo `modules/functions/auto_second_sea.lua` executa a cadeia de quest que libera a Sea 2. Ele só roda na **Sea 1** e com **Level 700+**; abaixo disso continua ativo apenas mostrando `Auto Second Sea requires Level 700 (current N)`. Se já estiver na **Sea 2** (ou em outra Sea que não a Sea 1) ao ligar o toggle, o módulo não executa nada: não mostra status, não envia notificação, não chama remotes e apenas desliga o toggle silenciosamente. Ao chegar na Sea 2 depois de concluir a cadeia, mostra `Auto Second Sea complete - now in Sea 2!` e, quando iniciado sozinho, desliga o toggle e salva a flag como desligada; no handoff coordenado com **Auto Farm Level** (ambos os toggles ligados), o toggle é preservado (veja **Auto Progression**).

0. **Quest já concluída:** consulta `CommF_:InvokeServer("DressrosaQuestProgress")` sem argumentos (retorna `TalkedDetective`, `UsedKey`, `KilledIceBoss`). Se `KilledIceBoss` já estiver marcado, pula todas as etapas abaixo e chama **somente** `TravelDressrosa`, sem viajar até o Detective, a porta ou o Ice Admiral.
1. **Detective / Key:** viaja até o Military Detective (`(4852.29, 5.65, 718.53)`), equipa o Bring fora do caminho e chama `CommF_:InvokeServer("DressrosaQuestProgress", "Detective")` já perto do NPC. Se a Key ainda não aparecer, espera e tenta de novo a cada ~1s.
2. **Porta do gelo:** com a Key no inventário, viaja até o ponto da porta (`(1294.54, 23.65, -1362.72)`), para o Tween, equipa a Key e fica no local disparando toque seguro (`firetouchinterest`/`Touched`) na `Map.Ice.Door`. Além disso, enquanto a Key ainda estiver no inventário e a porta não abrir, chama `DressrosaQuestProgress("UseKey")` como fallback a cada ~0,8s. Se a porta já estiver aberta (ou `UsedKey` já estiver marcado), essa etapa é pulada.
3. **Ice Admiral:** com a porta aberta, procura `Ice Admiral [Lv. 700] [Boss]` pelo resolvedor de bosses do `core.lua`. Se ainda não estiver carregado, vai até a sala do boss (`(1212.38, 21.40, -1429.64)`). Durante a luta usa os mesmos helpers compartilhados: Tween em direção ao boss, Auto Haki, ataque M1 e Auto Equip. Se o tipo escolhido for `Blox Fruit`, ele tenta `Sword` e depois `Melee` como fallback físico (o Ice Admiral é imune a dano elemental).
4. **TravelDressrosa:** depois que o Ice Admiral morre (ou se ele já estava morto antes de iniciar), o módulo espera o servidor registrar a morte e chama `CommF_:InvokeServer("TravelDressrosa")`, repetindo a cada ~5s se ainda não houver teleporte. Se a porta já estava aberta e nenhum boss aparecer na sala após ~2,5s, ele também tenta `TravelDressrosa` para cobrir o caso de a quest já estar pronta.
5. **Conclusão:** ao detectar `PlaceId` da Sea 2, mostra `Auto Second Sea complete - now in Sea 2!`; no uso sozinho desliga o toggle e salva `AutoSecondSea` como desligado, e no handoff do **Auto Progression** mantém o toggle ligado. O status ao vivo informa cada etapa (`requesting Key`, `unlocking Ice door`, `defeating Ice Admiral`, `traveling to Second Sea` etc.).

O módulo usa `ctx.Core` para Tween, Bring (soltando mobs ao viajar), Equip, Combat, leitura de level/Sea e resolução de boss, e `ctx.SetSetting` para manter UI, `Settings` e flags sincronizados.

---

## Como o Auto Progression funciona

O módulo `modules/functions/auto_progression.lua` coordena **Auto Farm Level** e **Auto Second Sea** sem duplicar workers:

- Os toggles das duas funções ficam independentes. Com apenas um ligado, ele funciona como antes; **Auto Second Sea** sozinho continua desligando o próprio toggle ao concluir.
- Com os dois ligados e level abaixo de **700**, o **Auto Second Sea** é suspenso (`StopPreserveToggle`) sem apagar o toggle e apenas o **Auto Farm Level** executa.
- Ao atingir o level **700** (na Sea 1), o **Auto Progression** pausa o **Auto Farm Level** sem desligar o toggle, inicia o **Auto Second Sea** com `preserveToggleOnComplete = true` e mantém somente a missão executando.
- Quando a transição para a Sea 2 é confirmada, o **Auto Farm Level** é liberado e retomado, os dois toggles permanecem ligados e a transição é marcada como concluída para impedir loops de reinício do **Auto Second Sea**. Desligar o toggle do **Auto Second Sea** durante o handoff cancela a missão e devolve a execução ao farm.
- Se uma automação exclusiva (Boss, Farm Chest, Bone Farm, Teleport, Auto Race V2/V3, Auto Raid, Saber etc.) ou um lease de **Fruit / Stats** estiver ativo, o handoff aguarda em vez de iniciar outro worker em paralelo.
- Enquanto **Auto Quest Bartilo** está ligado (inclusive pendente durante **Auto Raid** ou **Farm Chest + Server Hop**), o **Auto Farm Level** é pausado com o motivo `AutoQuestBartilo` sem desligar o toggle e sem iniciar o handoff; um **Auto Second Sea** em execução é suspenso com `StopPreserveToggle`. Quando o Bartilo conclui/desliga, o farm ou o handoff é retomado automaticamente. Baixar o blocker de prioridade (Raid → Chest+Hop → Bartilo) troca o motivo de pausa do farm sem alterar toggles.

O coordenador roda a cada `Internal.ProgressionTick` (~0,1s) e também é chamado imediatamente pelos callbacks de toggle e pelo gerenciador de prioridade.

## Como o Auto Race V2 / V3 funciona

O **Auto Race V2** (`modules/functions/auto_race_v2.lua`) mantém o fluxo de missão já existente no **Alchemist** e a coleta das três flores da raça. A lógica de missão não foi alterada; o módulo recebeu apenas estado de conclusão/erro e opções de preservação de toggle (`Start({ preserveToggleOnComplete = true })`, `StopPreserveToggle`, `HasCompleted`, `GetState`) para ser coordenado sem apagar toggles durante o handoff.

O **Auto Race V3** (`modules/functions/auto_race_v3.lua`) é independente do **Auto Race V2** e executa somente a raça atual:

1. **Identificação e bloqueios:** normaliza a raça (`Fishman` ↔ `Shark`, `Mink` ↔ `Rabbit`, `Skypiea` ↔ `Angel`; `Orbitus`/`Fajita`) e confirma raça V2/V3 pelos dados do jogador, remotes e skills. Antes de agir, exige **Sea 2**, **nível 1000+**, raça **V2** (ou superior), **Don Swan derrotado** e **$2.000.000**; **Draco** encerra com erro por não ser evoluída pelo Arowe. A detecção de Don Swan procura chaves/atributos explícitos (`DonSwan`, `SwanDefeated`, `GetUnlockables` etc.) sem tratar `FlamingoAccess` como prova de derrota; se não houver marcador local, o módulo consulta o Arowe e classifica rejeições conhecidas com timeout/backoff.
2. **Arowe e estado do servidor:** localiza o modelo do **Arowe** no `Workspace`/pastas de NPCs com fallback de posição e mantém distância segura (`AROWE_RANGE = 5`). Usa a chave `Wenlocktoad` do `CommF_` (contrato legado evidenciado nos módulos existentes): `1` lê o estado (`0` sem missão, `1` ativa, `2` completa, `-2` já V3, `-1` falta de Beli), `2` inicia a missão e `3` entrega/compra. O módulo não inventa um remote `Arowe`. Confirma início (`0 → 1`) e compra (`2 → -2` ou marcador V3) pelo servidor, com timeout e no máximo uma nova tentativa; nunca chama a compra final sem o estado `2` e os requisitos completos (exceto o fluxo legado do Cyborg descrito abaixo).
3. **Missões específicas:** com a missão ativa (`1`), executa apenas o objetivo da raça:
   - **Human:** derrota `Diamond`, `Jeremy` e `Orbitus`/`Fajita` em qualquer ordem, marcando cada alvo e aguardando respawn/confirmação quando necessário.
   - **Rabbit:** coleta 30 baús usando as mesmas fontes de detecção do Farm Chest (pastas, tags, atributos de baú desabilitado/aberto, cooldown de toque).
   - **Shark:** ataca somente Sea Beast natural em `Workspace.SeaBeasts`, ignorando modelos invocados (incluindo `Tide Keeper`/nomes e atributos de summon/fake); usa o barco do jogador ou `BuyBoat`/`Dinghy` quando necessário.
   - **Angel:** ativa PvP (`EnablePvp`) e ataca outro jogador de raça **Angel**.
   - **Ghoul:** ativa PvP e derrota 5 jogadores; acompanha mortes do alvo e reinicia a contagem local se o personagem local morrer.
   - **Cyborg:** encontra uma fruta física no personagem/Backpack, equipa-a e a mostra ao Arowe sem consumir a fruta; usa o fluxo legado `3` com missão ativa e, quando o servidor avança para `2`/`-2`, confirma a evolução.
4. **Finalização e erros:** ao confirmar `-2` ou a skill V3, mostra `Race V3 desbloqueada com sucesso!` (ou `Sua raça já está no V3!` se já estava evoluída antes de qualquer compra), limpa a preservação de toggle e desliga o próprio toggle. Requisitos inválidos, timeout de compra e rejeições do Arowe param o worker com status em português e sem compra indevida. `Stop`/`Unload` cancela o worker, solta Tween/Bring e restaura o personagem.

O **Auto Race Manager** (`modules/functions/auto_race_manager.lua`) é iniciado pelo loader depois do **Auto Progression** e chamado imediatamente pelos callbacks dos toggles da tab **Race**. A cada tick (~0,5s, `Internal.RaceManagerTick`), ele reconcilia os toggles com os módulos e a versão da raça:

- **Auto Race V2** é sempre pré-requisito de **Auto Race V3**. Com V3 ligado e V2 desligado em raça V1, apenas mostra no status que o **Auto Race V2** precisa ser ligado; não inicia nenhum worker.
- Com V2 e V3 ligados em raça V1, inicia V2 com `preserveToggleOnComplete = true`; após a confirmação do V2 (dados do jogador/remote), inicia V3 automaticamente, sem rodar os dois juntos.
- Em raça já V2, inicia V3 direto e preserva o toggle do V2 como estava. Com V3 desligado antes de concluir e V2 ainda ligado, o V2 retoma em modo standalone; se V3 falhar antes de concluir, o V2 preservado também pode retomar.
- Respeita `Priority:GetBlockReasonFor("AutoRaceV2"/"AutoRaceV3")`, leases de **Fruit / Stats** e outras automações exclusivas; o **Auto Elite Hunter** é ignorado como bloqueador Race para evitar deadlock. Conclusão real do V3 marca a transição, atualiza o status e não reinicia V2/V3 em loop, mantendo o toggle V2 como estava.

---

## Como a prioridade central, a tab Fruit / Stats e a tab Raid funcionam

O módulo `modules/functions/priority.lua` é a autoridade central de execução, sem desligar toggles:

- **Lease de alta prioridade:** ações de **Fruit / Stats** adquirem um único lease (`Acquire("FruitStats", motivo)`). Enquanto o lease está ativo, o **Auto Farm Level** é pausado pelo motivo `FruitStats`; ao liberar (`Release`/`CanContinue`), o farm retoma automaticamente. Os toggles e flags continuam intactos.
- **Ordem dinâmica:** `Priority:GetBlockReasonFor(nome)` e `ShouldYield(nome)` resolvem **Auto Raid > Farm Chest + Server Hop > Auto Quest Bartilo > demais automações**. O **Auto Raid** é detectado por `Settings.AutoRaid`, worker rodando ou `IsRaidActive()`; **Farm Chest + Server Hop** exige `AutoFarmChest` e `ServerHop` ligados; **Bartilo** é desejado quando `AutoQuestBartilo` está ligado ou o worker está rodando. `GetBlockReasonFor("AutoQuestBartilo")` só retorna bloqueio de Raid ou Chest+Hop; os módulos inferiores nunca bloqueiam o Bartilo. `GetBlockReasonFor("AutoFarmChest")` retorna Raid ou Bartilo quando o hop não está ativo e nunca bloqueia o próprio Chest quando `AutoFarmChest + ServerHop` estão ligados. `IsBlockedByOtherAutomation` retorna o bloqueador dinâmico, depois a exclusividade estática e por fim o bloqueio externo de `NotifyAutomationStarting`.
- **Bloqueio por automações exclusivas:** **Auto Farm Boss**, **Auto Farm Bone**, **Auto Farm Chest**, **Auto Second Sea**, **Auto Quest Bartilo**, **Auto Race V2**, **Auto Race V3**, **Teleport**, **Auto Saber**, **Auto Saber V2** e **Auto Raid** bloqueiam a aquisição do lease. Iniciar uma automação dessas chama `NotifyAutomationStarting`, invalida uma ação de **Fruit / Stats** em andamento (cancelando `TravelTo`/Tween via `CanContinue`) e cria um bloqueio curto de 0,6s, sem alterar os toggles de **Fruit / Stats**.
- **Auto Farm Level e Auto Second Sea:** são coordenados pelo **Auto Progression** em vez de serem tratados como bloqueio externo; o farm é pausável e o **Fruit / Stats** tem prioridade sobre ele, enquanto o **Auto Second Sea** só inicia quando não há lease ativo. Com Bartilo desejado, o farm pausa com `AutoQuestBartilo` e o **Auto Second Sea** é suspenso preservando o toggle.
- **Pausa dos workers inferiores:** **Auto Farm Boss**, **Auto Farm Bone** (farm) e **Auto Farm Chest** verificam `Priority:GetBlockReasonFor` no início de cada ciclo e, quando bloqueados, param Tween/Bring, expõem `pausedByPriority`/`priorityBlocker` no `GetState()`, mostram status de pausa e continuam com o toggle ligado; ao liberar o bloqueador, retomam sem reiniciar o worker. Com **Auto Farm Chest + Server Hop** ativos, o Chest não é pausado pelo Bartilo e continua na frente dele.
- **Auto Raid e Auto Buy Chip:** o **Auto Raid** é exclusivo (`EXCLUSIVE_MODULES`), bloqueia o lease de **Fruit / Stats** e tem prioridade máxima; ligá-lo pela UI interrompe as demais automações exclusivas, exceto **Auto Quest Bartilo**, que fica pendente com toggle/worker preservados até a raid acabar. Iniciar outra automação listada preserva o Bartilo; automações não preservadas o desligam. Quando o **Auto Raid** devolve a exclusividade, o status principal volta ao estado ocioso do **Auto Farm Level**. O **Auto Buy Chip** é passivo (`AutoRaid:IsRunning()` continua `false` quando só ele está ligado): não adquire lease, não chama `NotifyAutomationStarting` e não bloqueia automações; apenas adia a compra quando há lease/ação de **Fruit / Stats** ou outra automação exclusiva ativa (inclusive Bartilo ou Raid). Parar o **Auto Buy Chip** sozinho não sobrescreve o status principal.

O worker de `modules/functions/fruit_stats.lua` lê `Settings` a cada ~0,1s e só adquire o lease ao executar uma ação incompatível: viagem/toque em fruta solta, compra de fruta, gacha, armazenamento ou `AddPoint`. Scans passivos (por exemplo checar loja ou procurar fruta) não pausam o farm.

- **Fruit Sniper / Auto Buy Fruits:** usam `CommF_:InvokeServer("GetFruits", false)` com cache curto de 0,5s. O parser aceita entradas com `ColorName`, `Name` ou a chave da tabela, além de aliases de renomeação (`Mochi`/`Dough`, `Rumble`/`Lightning`, `Barrier`/`Creation`). Somente a fruta escolhida em **Select Fruit Sniper** é considerada; se ela já estiver consumida/equipada (`DevilFruit`, atributo `DevilFruit` ou Tool equipada), a compra é pulada. A compra chama `CommF_:InvokeServer("PurchaseRawFruit", nomeCanônico, false)`, checa Beli quando o preço está disponível, aplica cooldown/backoff e compartilha uma lista de compras recentes para o **Auto Buy** não comprar de novo a fruta que o **Fruit Sniper** acabou de comprar (e vice-versa). A fruta ativa é conferida novamente dentro do lease antes de comprar.
- **Auto Collect Fruits:** varre `Workspace` por `Tool` com `EatRemote`, ignora frutas dentro de modelos com `Humanoid`, escolhe a mais próxima, usa `Core.TravelTo` + toque seguro e confirma a posse quando a Tool entra no Backpack/personagem ou surge uma fruta física correspondente; registra tentativas por fruta (cooldown ~4s, até 5 tentativas, depois ~60s de ignore). O **Fruit Sniper** também coleta a fruta selecionada quando ela está solta no mundo. Enquanto existe um roll de gacha pendente, a coleta aguarda a recompensa física/timeout para não confundir a detecção; com **Auto Store Fruit** ligado, duplicatas comprovadamente cheias/capped são puladas antes da viagem.
- **Auto Fruits Hop:** funciona somente com **Auto Collect Fruits** ligado e nunca é disparado por Sniper/Buy/Random/Store. Depois do atraso de armação e do ciclo de varredura/coleta, só troca de servidor quando não há fruta física no inventário, nenhuma fruta solta coletável pendente (incluindo tentativas em cooldown; duplicatas cheias são ignoradas) e nenhum roll de gacha pendente. Reutiliza `AutoFarmChest:HopServer` (mesma busca HTTP/`__ServerBrowser`, a partir da página 1, sem `TeleportService`), atualiza `lastHopJobId`, incrementa `hopCount` só após confirmar `game.JobId` e mostra `Auto Fruits Hop: server hop failed (<motivo>); retrying...` em falha. Não verifica loja nem a fruta selecionada.
- **Auto Random Fruit:** faz a checagem de requisitos passivamente (sem lease) e só adquire prioridade na compra real. Prefere `ReplicatedStorage.Controllers.GachaClient` (`CheckGachaAsync("ZiolesGacha", "Blox Fruit Gacha")` e `PurchaseGachaAsync("ZiolesGacha")`), aceita também `ReplicatedStorage.Modules.Net["RF/GachaNetworkRF"]` (`Check`/`Purchase` com `BoxName = "ZiolesGacha"`) e, por último, tenta `CommF_:InvokeServer("Cousin", "Buy")` sem exigir `Cousin Check`. O fallback local exige Level 50+ e Beli suficiente para o preço base com desconto máximo de 20% (Plus/Premium), deixando a validação final para o servidor. Requisitos falsos (`Success`, `CanPurchase`, `Ready`, `Allowed`, `RequirementsMet`), cooldown e restrição regional (`PaidRandomItemsRestricted`) geram espera/backoff sem pausar o farm. A compra usa snapshot das frutas físicas e confirma a recompensa atrasada por até ~12s; enquanto o roll está pendente, **Auto Collect** e **Auto Fruits Hop** aguardam e, com **Auto Store Fruit** ligado, novas rolagens aguardam a fruta física ser guardada. Janelas normais de gacha/spinner só são fechadas depois da confirmação da recompensa (respeitando `IsOpen()`/`Enabled` e ignorando janelas de evento/Halloween/spooky), e desligar o toggle cancela a limpeza sem apagar flags.
- **Auto Store Fruit:** procura Tools com atributo `OriginalName` e `EatRemote` no personagem/Backpack, consulta `getInventoryFruits` (com fallback `getInventory`) para contar frutas guardadas e capacidade explícita quando disponível, equipa cada uma, chama `StoreFruit` com chaves canônicas/aliases/especiais (`Name-Name`, `T-Rex-T-Rex`, `Bird-Bird: Falcon`, etc., com fallbacks) e restaura a ferramenta originalmente equipada. Aceita `true` ou a remoção da Tool como sucesso; resultados numéricos/`false`/`nil` continuam testando as demais chaves e, para `false`/`nil`, aguarda ~0,15s pela remoção. Só marca a fruta como cheia/rejeitada depois de todas as chaves falharem, limpa a marca e os timers quando a contagem armazenada muda, e cacheia erros de consulta por ~2s. Sem campo de capacidade, assume 1 cópia por fruta (salvo `+1 Fruit Storage`) e aprende capacidade maior ao observar duplicatas aceitas; reativar o toggle limpa marcas/cache para tentar novamente.
- **Combinações obrigatórias:** `Auto Collect Fruits + Auto Store Fruit` coleta a fruta do chão e guarda automaticamente; `Auto Collect + Auto Store + Auto Random Fruit` coleta/guarda as frutas do chão, faz o roll e guarda também a fruta física sorteada, respeitando tempo de recompensa, limite de armazenamento e prioridade. Se uma ação for cancelada por desligar o toggle necessário, ela para sem alterar os toggles dos demais módulos.
- **Stats:** lê `Data.Points`, `Data.Stats[stat].Level` e `LevelCap` (fallback 2450), alterna round-robin entre os toggles ativos e chama `AddPoint(stat, quantidade)` em lotes de até 50 com intervalo de ~0,35s. Mapeamento: **Blox Fruit** → `Demon Fruit`, **Sword** → `Sword`, **Defense** → `Defense`, **Energy** → `Melee`.

O `Unload` para o **Auto Progression**, o worker de **Fruit / Stats**, o worker de **Auto Raid/Auto Buy Chip**, o **Auto Quest Bartilo** e os demais módulos, reseta a prioridade e encerra os workers antes de destruir a UI.

---

## Como o Auto Raid funciona

O módulo `modules/functions/auto_raid.lua` concentra a tab **Raid** e usa os helpers compartilhados de Tween, Bring, Equip, Combat e `CommF_`:

1. **Lista e seleção:** `GetRaidOptions()`/`RefreshRaidOptions()` leem `ReplicatedStorage.Raids` (mesclando `raids` e `advancedRaids`), normalizam espaços, removem duplicatas sem diferenciar maiúsculas/minúsculas e excluem `Order`/`Order Raid`. A lista fallback fica em `RaidFallbackOptions`/`RaidAdvancedFallback`; `Phoenix` e `Dough` são classificadas como avançadas. `SelectedRaid` é canonicalizada contra as opções aceitas; uma seleção inválida deixa o worker ocioso e informa o erro no **Raid Status**.
2. **Compra de chip:** `BuyChip()` e o worker compartilham a mesma rotina. Sea 2/3, `RaidHostMinLevel = 1100`, personagem válido, raid selecionada e ausência de raid ativa são exigidos; se o chip já existir, a compra é encerrada. O custo é `RaidBasicBeliCost = 100000` para raids básicas ou `RaidAdvancedFragmentCost = 1000` Fragments para avançadas, com troca por fruta somente se `AllowFruitTrade` estiver ligado. Qualquer Tool com `EatRemote` no Character/Backpack bloqueia a compra quando a opção está desligada, e nesse estado o inventário armazenado nunca é lido nem `LoadFruit` é chamado. Com a opção ligada: uma fruta física em mãos tem prioridade; sem fruta física, a rotina lê o inventário armazenado em cache por `RaidStoredInventoryCacheTime = 10s` (`getInventory` com `Type` de fruta, `Count > 0`, `Name`, `Value`; fallback `getInventoryFruits`; o botão manual força leitura fresca), escolhe a fruta elegível de menor valor (desempate pela fruta da raid; avançadas exigem `Value >= RaidAdvancedFruitMinValue = 1000000` ou fruta conhecida/correspondente quando não há valor), chama `LoadFruit`, aguarda a Tool física surgir até `RaidFruitLoadTimeout = 1,5s` (poll `RaidChipPollInterval = 0,15s`), reconfirma a Tool e chama `RaidsNpc:Select(selected)` no máximo uma vez por tentativa travada; se não houver fruta elegível ou o inventário falhar, usa a moeda como fallback. Falha/timeout de `LoadFruit` nunca chama `Select`. O sucesso só conta quando surge uma **Tool** `Special Microchip` (timeout `RaidChipCreateTimeout = 2,5s`); falhas de `Select`/chip aplicam backoff exponencial (`RaidChipRetryBackoff = 12s`, dobrando até `RaidChipRetryBackoffMax = 120s`), e uma compra básica em Beli depois de `Select` sem chip arma o cooldown local `RaidBasicBeliCooldown = 7200s` (2h) apenas para moeda — trocas por fruta continuam permitidas e sucesso não arma cooldown. Sem moeda nem fruta elegível, `Select` não é chamado e o worker aguarda `RaidChipResourceRetry = 10s` (tentativas manuais não são limitadas por esse timer). O cache é invalidado após `LoadFruit`/`Select`, troca de seleção/toggle e reset do worker.
3. **Início da raid:** o worker viaja com `Core.TravelTo` até a zona clássica `RaidSummon2` da Sea atual (Sea 2 `CircleIsland`, Sea 3 `Boat Castle`, com as coordenadas de fallback documentadas na tab **Raid**), chama `Core.Equip.UnequipTools()` para devolver todas as Tools à mochila, aguarda `RaidChipEquipDelay` (~0,4s), reconfirma o chip no inventário, resolve a zona de novo e só então clica — o chip não é equipado antes do clique. Se a viagem interna falhar, não clica; os cliques de início usam `fireclickdetector` (fallbacks `fireproximityprompt`/`Core.FireTouch`), respeitam `RaidStartClickInterval` (~2s) e `RaidStartMaxClicks` (5). Chip consumido faz o worker aguardar o teleporte em vez de clicar de novo; falha de início aplica `RaidStartFailureBackoff` (~8s).
4. **Ilhas e combate:** o estado usa `RaidTimer`, marcadores exatos `Island 1..5`/`RaidIsland1..5` em `_WorldOrigin.Locations` distantes (`RaidIslandOriginMinDistance = 7000`), coordenadas `> RaidFarCoordinate` (40000) e fallback `Map.RaidMap.RaidIsland1..5`. Nomes com sufixo (como `Island NPass`) são ignorados; cada raid guarda `islandPassed` por nome + coordenadas (`%.1f`) e escolhe o marcador ainda não passado mais próximo. Ao teleportar para perto (`RaidIslandNearRadius = 400`) de um marcador não passado, troca imediatamente; senão, retargeta após `RaidIslandClearDelay` (~1,2s) e `RaidIslandRetargetDelay` (~3s). O waypoint fica em `state.hoverIsland`, é tocado a cada `RaidIslandTouchInterval`, paira a `RaidHoverHeight = 60` com `minY = false` (Phoenix Ilha 2 soma `RaidPhoenixIsland2Offset = 300` em X), mantém o Tween para segurar posição sem parar enquanto houver waypoint e usa `RaidIslandArriveDistance` (6). Marcadores antigos e o hover final obsoleto não puxam o jogador de volta após a conclusão.
5. **Low Health Retreat:** quando a vida fica em ou abaixo de `RetreatHealthPercent` com inimigo presente, o worker calcula o afastamento horizontal de ~220 studs (`RaidRetreatHorizontalDistance`) do inimigo mais próximo, sobe `RetreatHeight` com `minY = false`, solta Bring, suprime os ataques e mantém o ponto de fuga (reaplicando o Tween se cair/afastar). Recupera com histerese em `RetreatHealthPercent + RaidRetreatRecoverPercent` (20, teto 95) ou quando os inimigos somem; morte/personagem ausente, toggle desligado, conclusão, parada e unload limpam o estado. O combate normal da raid permanece single-target com `Core.Combat.Attack`.
6. **Conclusão, awakening e retorno:** depois de `RaidFinishGrace`/`RaidNoIslandFinishGrace` e da estabilização (`RaidFinishSettleDelay`), o worker confirma o fim da raid; se `AutoAwaken` estiver ligado e a sala de awakening for detectada, executa `Awakener Check`/`Awakener Awaken` (resultado `1`, limite `RaidAwakenMaxMoves = 12`, parando se faltarem Fragments ou o toggle for desligado). Se ainda estiver longe da sea normal, tenta `Awakener Teleport` até `RaidReturnTimeout` (~6s, retry ~1,5s); só então aplica `RaidPostCompletionDelay` (~3s) e inicia o próximo ciclo. Desligar **Auto Raid** preserva os demais toggles e apenas para o worker exclusivo (o **Auto Buy Chip** passivo continua se estiver ligado), soltando Bring/Tween e restaurando o personagem.

O módulo da tab **Raid** também expõe `GetRaidOptions`, `RefreshRaidOptions`, `HasRaidChip`, `GetPhysicalFruitCount`, `IsRaidActive`, `SetFeature`, `SetRaidEnabled`, `SetBuyChipEnabled`, `Start`, `BuyChip`, `IsRunning`, `GetStatus`, `GetState`, `Sync`, `StopAutomation`, `Stop` e `Destroy` para integração com a UI e a API pública. Em `Core.Equip`, `UnequipTools()` devolve as Tools ao Backpack para permitir o clique no botão da raid; em `Core.Combat`, `CollectHits`/`Attack` continuam filtrando pelo nome do inimigo.

---

## Como o Auto Saber funciona

O módulo `modules/functions/auto_saber.lua` completa o **puzzle inteiro da Saber** (não apenas o Saber Expert). Só roda na **Sea 1** e com **Level 200+**; abaixo disso fica ativo mostrando `Auto Saber requires Level 200 (current N)`. Se a Saber já estiver no inventário ou a Sea atual não for a 1, ele encerra na hora, desliga o toggle e salva a flag como desligada.

1. **Placas do Jungle:** se `Map.Jungle.QuestPlates.Door` ainda estiver fechada, posiciona o `HumanoidRootPart` no `CFrame` de cada `Plate1..Plate5.Button` e dispara toque seguro (`Core.FireTouch`) para ativar as 5 placas. Depois espera a porta abrir.
2. **Tocha:** com a porta das placas aberta, coleta a `Torch` em `Map.Jungle.Torch` (fallback de posição `(-1610.01, 11.50, 164.00)`), tocando a peça e aguardando a ferramenta aparecer no inventário.
3. **Cortina do Deserto:** equipa a Torch e vai até `Map.Desert.Burn.Part` (`(1122.27, 0.04, 4388.70)`). O jogo queima a cortina quando a Tocha está equipada perto dela; o módulo espera a parte abrir (`Transparency`/`CanCollide`).
4. **Cup:** lê `ProQuestProgress("SickMan")` (com cache de ~0,5s). Enquanto não estiver concluído, obtém a Cup via `ProQuestProgress("GetCup")` e, se necessário, usa o fallback físico `Map.Desert.Cup`. Equipa a Cup e vai até o vazamento da Frozen Village (`(1397.74, 37.35, -1321.54)`), para exatamente no ponto para o Handle da Cup tocar a água, aguarda o preenchimento e chama `ProQuestProgress("FillCup", cupTool)` e depois `ProQuestProgress("SickMan")`.
5. **Rich Man / Mob Leader / Relic:** consulta `ProQuestProgress("RichSon")`:
   - `nil`: chama `ProQuestProgress("RichSon")` para iniciar a conversa;
   - `0`: procura e derrota `Mob Leader [Lv. 120] [Boss]` com o combate compartilhado;
   - `1` (ou quando já há Relic): se a Relic ainda não estiver no inventário, chama `ProQuestProgress("RichSon")` para recebê-la; equipa a Relic e vai até a porta da sala da Saber (`(-1462.45, 41.71, 46.31)`), posicionando-se no ponto e aguardando `Map.Jungle.Final.Part` abrir. O door usa toque/proximidade seguro enquanto a Relic está equipada.
6. **Saber Expert e recompensa:** com `Map.Jungle.Final.Part` aberta, vai até a sala (`(-1458.90, 29.89, -50.63)`) e procura `Saber Expert [Lv. 200] [Boss]`. Quando ele desaparece após a luta (ou se o script for iniciado com ele já morto, após ~3s de espera), chama `ProQuestProgress("PlaceRelic")` a cada ~2s até a ferramenta `Saber` aparecer no inventário. Então mostra `Auto Saber: Saber obtained!`, para o worker e desliga o toggle.

Durante o puzzle, o módulo equipa temporariamente `Torch`, `Cup`, `Relic` e `Key` conforme cada etapa; nas lutas contra Mob Leader e Saber Expert o Auto Equip volta a equipar a arma escolhida (`Select weapon`) e o Auto Haki é aplicado continuamente. Se o script for iniciado no meio do puzzle, ele pula etapas já concluídas com base no estado das portas/partes do mapa, no `ProQuestProgress` e nos itens do inventário.

---

## Como o Auto Saber V2 funciona

O módulo `modules/functions/auto_saber_v2.lua` automatiza o **upgrade da Saber para Saber V2** (PvP), não o puzzle da Saber V1. Ele funciona em **qualquer Sea**.

1. **Pré-requisitos:** verifica se a `Saber` V1 está no inventário (Backpack ou Character) e lê `Bounty/Honor` em `LocalPlayer.leaderstats["Bounty/Honor"].Value` (com fallback para `LocalPlayer.Data.Bounty`/`Honor`). Sem Saber ou com menos de `1.000.000` de Bounty/Honor, mostra o requisito, desliga o toggle e salva a flag como desligada. Se `Bounty/Honor` ainda não estiver disponível, aguarda os dados carregarem.
2. **Alvos PvP:** procura jogadores em `Workspace.Characters` e também percorre `Players:GetPlayers()` como fallback, ignorando o próprio jogador, personagens mortos e quem não tenha `Data.Level`. O nível do alvo precisa ser compatível (~25% para mais ou para menos, cobrindo também a janela de recompensa do alvo). O módulo prioriza o jogador elegível mais próximo.
3. **Combate e segurança contra água:** usa o Tween compartilhado (que já tem piso global contra água para qualquer módulo) com um piso extra calculado por Sea (`Game.SeaWaterY[sea] + SaberV2WaterClearance`, com margem de 35 studs: Sea 1 ≈ `35.039`, Sea 2 ≈ `34.943`, Sea 3 ≈ `35.039`): tanto o destino do hover (`posição do alvo + TweenHeight`, limitada ao piso) quanto cada passo do CFrame ficam acima da água, mesmo que o alvo esteja nadando ou afundando. Se o jogador já estiver abaixo desse piso ao iniciar, o primeiro tick do Tween o sobe para fora da água. Enquanto não há alvo, na troca de alvo ou após uma kill (espera pela mensagem de upgrade), o módulo mantém um hover seguro no ponto atual em vez de parar o Tween e cair; alvos inacessíveis muito abaixo do piso (diferença maior que `AttackDistance`, como áreas submersas profundas) são ignorados na seleção. Também usa o **Auto Equip** para a arma escolhida (`Select weapon`), o **Auto Haki** (`Buso`) e o mesmo combate M1 do hub (`Core.Combat.AttackModel`, inclusive `Blox Fruit`). Se não conseguir causar dano em um alvo em ~8s, coloca-o em cooldown e troca de alvo. Cada alvo pode ser derrotado até 3 vezes na mesma execução; depois disso é ignorado para evitar kills sem recompensa.
4. **Confirmação do upgrade:** depois de uma kill, aguarda ~1,2s e monitora mensagens do sistema por `TextChatService.MessageReceived` e por `TextLabel`/`TextButton`/`TextBox` novos ou alterados em `PlayerGui`. Ao detectar `Something weird has occurred to your Saber.`, mostra `Auto Saber V2 complete - Saber upgraded!`, para o worker e desliga o toggle. Se a mensagem de falta do item aparecer, encerra informando o requisito. Ao concluir, o módulo devolve o personagem ao ponto onde o toggle foi ligado (se não estiver em água profunda) antes de encerrar o Tween, evitando cair na água quando a kill/upgrade acontece sobre o oceano. Sem mensagem de upgrade, o módulo **não** conclui por engano: continua procurando outro jogador elegível.
5. **Sem alvo no servidor:** permanece ativo mostrando `Auto Saber V2: waiting for a player with similar level (Lv N)...` até aparecer um jogador compatível ou o toggle ser desligado. O módulo **não** farma Bounty/Honor sozinho; para chegar a 1.000.000 use **Auto Farm Boss** ou outros meios antes de ligar o toggle.

O módulo segue a mesma exclusividade dos outros: ligar **Auto Saber V2** para **Auto Farm Level**, **Auto Farm Chest**, **Auto Farm Boss**, **Auto Farm Bone**, **Teleport**, **Auto Second Sea**, **Auto Saber** ou **Auto Raid** (e vice-versa). O **Auto Equip** e o **Auto Haki** funcionam normalmente enquanto ele roda, e o `Unload` cancela o worker e limpa os watchers de chat.

---

## Underwater City (Sea 1)

O tratamento do portal do Underwater City vale **somente na Sea 1** e é automático para o **Auto Farm Level** (quests `FishmanQuest` 375/400), **Auto Farm Boss** (ex.: `Fishman Lord`), o **Teleport** para `Under Water Island` e qualquer chamada de `Core.TravelTo` que precise cruzar o portal.

- **Dentro:** `X > 50000 and X < 70000` (limites estritos).
- **Portais:** `Workspace.Map.TeleportSpawn.Entrance` (fora) e `.Exit` (dentro), com fallback para `Workspace.TeleportSpawn`.
- **Waypoint de entrada (fora):** `Vector3.new(4033.20, -4.91, -1810.42)`.
- **Waypoint de saída (dentro):** `Vector3.new(61158.64, -4.14, 1941.33)`.
- **Spawn interno:** `Vector3.new(61163.8515625, 11.759522438049316, 1819.7841796875)`.
- **Spawn externo:** `Vector3.new(3864.679931640625, 6.74, -1926.2099609375)`.
- Fluxo: viaja até o portal usando o Tween seguro (trajeto acima da água e descida final só perto do waypoint), para o Tween, dispara o toque (`firetouchinterest`/`Touched`) e chama `Remotes.CommF_:InvokeServer("requestEntrance", spawnPos)` com o spawn do lado de destino.
- Espera ~1,5s, confere se o jogador realmente mudou de lado e repete até 3 tentativas (com cooldown de 0,25s entre elas). Ao sair/entrar, o status mostra a travessia pelo portal; em falha, mostra `Underwater portal failed (...)` e o worker tenta de novo no próximo ciclo.
- O tween é parado antes do toque/teleporte para evitar que o destino antigo puxe o jogador de volta.

---

## Noclip

- Fica na tab **Settings → Misc** e persiste na flag `Noclip`.
- Enquanto ligado, aplica `CanCollide = false` em todas as `BasePart` do personagem e reaplica a cada `RunService.Stepped` (cobrindo partes novas e respawn).
- Guarda o `CanCollide` original de cada parte: ao desligar ou no `Unload`, restaura exatamente o valor original (partes que já eram `false` continuam `false`).
- É apenas desligamento de colisão (não é fly/anti-fall): não altera gravidade, velocidade vertical ou posição.

---

## Configuração (`src/games/blox-fruits/config.lua`)

O arquivo retorna uma tabela com:

- `Game` — nome, pasta e `SeaPlaceIds`.
- `Window` — `Title`, `SubTitle`, `ScriptFolder`, `LibraryURL` (Wand UI) e `DiscordInvite` (convite do servidor Discord, padrão `https://discord.gg/aRNrnpneCa`).
- `Weapons` — opções do dropdown (`Melee`, `Sword`, `Gun`, `Blox Fruit`).
- `FruitOptions` — opções do dropdown **Select Fruit Sniper** (nomes atuais e renomeados de frutas, como `Dragon-Dragon`, `Leopard-Leopard`, `Dough-Dough`/`Mochi-Mochi`, `Lightning-Lightning`/`Rumble-Rumble`, `Creation-Creation`/`Barrier-Barrier`).
- `RaidFallbackOptions` / `RaidAdvancedFallback` — fallback do dropdown **Select Raid** (`Flame`, `Ice`, `Sand`, `Dark`, `Light`, `Magma`, `Quake`, `Buddha`, `Spider`, `Phoenix`, `Dough`; avançadas `Phoenix` e `Dough`) usado quando `ReplicatedStorage.Raids` não está disponível.
- `Defaults` — valores iniciais de todas as configurações (farm level, Farm Chest como `AutoFarmChest`, `StopBySpecialItems`, `ServerHop`, `ChestsBeforeHop`, Boss Farm como `SelectedBoss`, `AutoFarmBoss`, `AutoQuestBoss`, `FarmAllBoss`, Bone Farm como `AutoFarmBone`, `AutoQuestBone`, `AutoSpinBone`, Teleport como `SelectedIsland`, `Teleport`, Quest como `AutoSecondSea`, `AutoSaber`, `AutoSaberV2`, `AutoQuestBartilo`, Quest como `AutoSecondSea`, `AutoSaber`, `AutoSaberV2`, `AutoQuestBartilo`, `AutoRaceV2`, `AutoRaceV3`, Fruit / Stats como `SelectedFruitSniper`, `FruitSniper`, `AutoCollectFruits`, `AutoBuyFruits`, `AutoFruitsHop`, `AutoRandomFruit`, `AutoStoreFruit`, `AutoUpgradeBloxFruit`, `AutoUpgradeSword`, `AutoUpgradeDefense`, `AutoUpgradeEnergy`, Raid como `SelectedRaid`, `AutoRaid`, `AutoBuyChip`, `AutoAwaken`, `AllowFruitTrade`, `LowHealthRetreat`, `RetreatHealthPercent`, `RetreatHeight`, Sea Events como `SelectedBoat`, `BoatHeight`, `BoatSpeed`, `SelectedSeaZone`, `SelectedWeapons`, `AttackMode`, `SkillZ`, `SkillX`, `SkillC`, `SkillV`, `AutoBuyBoat`, `BoatProtection`, `DodgeSeaBeast` e `Noclip`).
- `Limits` — `Min`, `Max`, `Increment` dos sliders (também usados para limitar valores salvos), incluindo `ChestsBeforeHop` (`Min = 1`, `Max = 100`, `Increment = 1`).
- `Flags` — nome de cada flag persistida em `ScriptFlags.json` (inclui `SelectedBoss`, `AutoFarmChest`, `StopBySpecialItems`, `ServerHop`, `ChestsBeforeHop`, `AutoFarmBoss`, `AutoQuestBoss`, `FarmAllBoss`, `AutoFarmBone`, `AutoQuestBone`, `AutoSpinBone`, `SelectedIsland`, `Teleport`, `AutoSecondSea`, `AutoSaber`, `AutoSaberV2`, `AutoQuestBartilo`, `AutoRaceV2`, `AutoRaceV3`, `SelectedFruitSniper`, `FruitSniper`, `AutoCollectFruits`, `AutoBuyFruits`, `AutoFruitsHop`, `AutoRandomFruit`, `AutoStoreFruit`, `AutoUpgradeBloxFruit`, `AutoUpgradeSword`, `AutoUpgradeDefense`, `AutoUpgradeEnergy`, `SelectedRaid`, `AutoRaid`, `AutoBuyChip`, `AutoAwaken`, `AllowFruitTrade`, `LowHealthRetreat`, `RetreatHealthPercent`, `RetreatHeight`, `SelectedBoat`, `BoatHeight`, `BoatSpeed`, `SelectedSeaZone`, `SelectedWeapons`, `AttackMode`, `SkillZ`, `SkillX`, `SkillC`, `SkillV`, `AutoBuyBoat`, `BoatProtection`, `DodgeSeaBeast` e `Noclip`).
- `Internal` — constantes de ajuste (alvos máximos genéricos `MaxTargets = 12`, `AutoFarmMaxTargets = 0` do Auto Farm Level (0 = coleta todos os NPCs vivos agrupados dentro de `AttackDistance`; valor positivo limita a coleta com rotação LRU), `AutoFarmGroupRadius = 90` (distância máxima para agrupar NPCs, limitada por `AttackDistance`), `FastAttackMaxTargets = 10` (máximo de alvos por pacote M1, primário + extras, igual ao `Fast Targets = 10` do OPEM/Bacon Hub; `AttackTargetsPerCycle = 0` usa esse padrão e um valor positivo sobrescreve o limite com rotação LRU), `AttackCooldownArgument = 0.43` (primeiro argumento de `RegisterAttack`), `BringSpacing = 2.5`/`BringOwnershipCheck = true`/`SimulationRadiusRefresh = 0.05` do Bring estilo OPEM, intervalos, distâncias, timeout de NPC, tentativas de `StartQuest`, combo de fruta, `TweenWaterClearance` (piso global contra água, padrão 15), tempos do boss como `BossSpawnWaitTimeout`/`BossKillAdvanceDelay`/`BossQuestRetryCooldown`, parâmetros do portal `UnderwaterWait`/`UnderwaterRetries`/`UnderwaterInsideMinX`/`UnderwaterInsideMaxX`, parâmetros do Farm Chest `ChestTravelArriveDistance`/`ChestTravelTimeout`/`ChestOpenTick`/`ChestOpenTimeout`/`ChestWaitInterval`/`ChestRetryCooldown`/`ChestDeepScanInterval`/`ChestEmptyHopDelay`/`ChestHopMaxPages`/`ChestHopMaxAttempts`/`ChestHopInvokeTimeout`/`ChestHopRequestWait`/`ChestHopAttemptDelay`/`ChestHopPageDelay`/`ChestHopRetryDelay`, parâmetros do Bone Farm `BoneCountRefresh`/`BoneSpinInterval`/`BoneSpinCost`, parâmetros do Teleport `TeleportArriveDistance`/`TeleportTravelTimeout`/`TeleportRetryDelay`/`TeleportEntranceWait`/`TeleportEntranceRadius`/`TeleportSubmergedRadius`/`TeleportSubmergedMaxY`/`TeleportSubmergedWait`/`TeleportSubmergedRetry`/`TeleportCursedRadius`/`TeleportCursedBoxPadding`/`TeleportCursedPortalRadius`/`TeleportCursedWait`/`TeleportCursedRetry`, parâmetros das quests como `SecondSeaMinLevel`/`SecondSeaDoorWait`/`SecondSeaRoomWait`/`SecondSeaTravelRetry`, `SaberMinLevel`/`SaberPlateWait`/`SaberPlaceRelicRetry`/`SaberExpertWait`, parâmetros do PvP `SaberV2BountyRequired`/`SaberV2LevelWindow`/`SaberV2TargetTimeout`/`SaberV2BlockedRetry`/`SaberV2KillWait`/`SaberV2KillRotateCooldown`/`SaberV2MaxKillsPerTarget`/`SaberV2ChatScanInterval`/`SaberV2ChatScanWindow`/`SaberV2WaterClearance`, parâmetros do Bartilo `BartiloMinLevel`/`BartiloProgressRefresh`/`BartiloTravelTimeout`/`BartiloNpcArriveDistance`/`BartiloQuestStartRetry`/`BartiloQuestDataGrace`/`BartiloSwanTurnInRetry`/`BartiloJeremySyncInterval`/`BartiloPlateTouchGap`/`BartiloPlateStepDelay`/`BartiloDidPlatesRetryDelay`/`BartiloPuzzleRetryDelay`/`BartiloPuzzleConfirmGrace`/`BartiloDeathWait`, e parâmetros de progressão/Fruit Stats como `ProgressionTick`/`FruitStatsLoopInterval`, `FruitSniperPoll`/`FruitSniperBuyCooldown`, `FruitAutoBuyPoll`/`FruitAutoBuyCooldown`/`FruitBuyFailureBackoff`/`FruitStockCacheTime`, `FruitCollectScanInterval`/`FruitCollectArriveDistance`/`FruitCollectTravelTimeout`/`FruitCollectTouchWait`/`FruitCollectRetryCooldown`/`FruitCollectMaxAttempts`/`FruitCollectIgnoreTime`, `FruitHopCheckInterval`/`FruitHopSuccessCooldown`, `FruitRandomCheckInterval`/`FruitRandomFailureBackoff`, `FruitStoreRetryCooldown`, `StatAllocationBatch`/`StatAllocationInterval`/`StatLevelCap`, e parâmetros da tab Raid como `RaidLoopInterval`/`RaidHostMinLevel`/`RaidBasicBeliCost`/`RaidAdvancedFragmentCost`/`RaidChipToolName`, `RaidChipCreateTimeout`/`RaidChipPollInterval`/`RaidChipRetryBackoff`/`RaidChipRetryBackoffMax`/`RaidChipResourceRetry`/`RaidBasicBeliCooldown`/`RaidStoredInventoryCacheTime`/`RaidChipEquipDelay`, `RaidInvalidRetry`/`RaidTravelTimeout`/`RaidTravelArriveDistance`/`RaidButtonInteractRadius`/`RaidButtonRetryDelay`, `RaidStartTimeout`/`RaidStartClickInterval`/`RaidStartMaxClicks`/`RaidStartFailureBackoff`, `RaidEnemyScanRadius`/`RaidIslandCurrentRadius`/`RaidIslandOriginMinDistance`/`RaidFarCoordinate`, `RaidFruitLoadTimeout`/`RaidAdvancedFruitMinValue`, `RaidIslandClearDelay`/`RaidIslandTouchInterval`/`RaidIslandRetargetDelay`/`RaidIslandNearRadius`/`RaidHoverHeight`/`RaidPhoenixIsland2Offset`/`RaidIslandArriveDistance`, `RaidRetreatHorizontalDistance`/`RaidRetreatRecoverPercent`/`RaidRetreatArriveDistance`, `RaidFinishGrace`/`RaidNoIslandFinishGrace`/`RaidFinishSettleDelay`, `RaidAwakenInterval`/`RaidAwakenMaxMoves`, `RaidReturnTimeout`/`RaidReturnRetry`/`RaidPostCompletionDelay`).

Para mudar padrões ou limites, edite apenas `src/games/blox-fruits/config.lua`; o loader do jogo, `core.lua`, `ui.lua` e os módulos leem tudo de lá. Depois rode o build para atualizar `dist/zayro.lua`.

---

## API pública

```lua
local hub = getgenv().ZayroHub

hub.Name            -- "Zayro Hub"
hub.Game            -- "Blox Fruits"
hub.Version         -- "1.0.0"
hub.Settings        -- tabela de configurações em uso
hub.State           -- { Status = "...", RaidStatus = "...", SeaStatuses = { AutoSeaEvents = "...", ... } }
hub.Modules         -- módulos de função carregados
hub.Priority        -- gerenciador central de prioridade (também em hub.Modules.Priority)
hub.Ctx.Priority    -- mesma instância
hub.Ctx.AutoProgression -- coordenador Auto Farm Level <-> Auto Second Sea

local farm = hub.Modules.AutoFarmLevel
farm:Start()
farm:Stop()
farm:SetEnabled(true / false)
farm:Toggle()
farm:IsRunning()
farm:GetStatus()
farm:GetState()
farm:Pause("motivo")          -- pausa sem desligar toggle (usado por prioridade/progressão)
farm:Resume("motivo")         -- remove o motivo de pausa e retoma
farm:IsPaused()
farm:GetPauseReasons()        -- tabela de motivos ativos

local priority = hub.Priority
priority:Acquire("FruitStats", "motivo") -- retorna true ou false, motivo
priority:Release("FruitStats")
priority:CanContinue("FruitStats")
priority:IsHighPriorityActive()
priority:GetActiveOwner()
priority:GetActiveReason()
priority:IsBlockedByOtherAutomation()
priority:GetBlockReasonFor("AutoFarmLevel") -- "AutoRaid"/"AutoFarmChest"/"AutoQuestBartilo"/nil
priority:ShouldYield("AutoFarmLevel")       -- true/false, motivo
priority:NotifyAutomationStarting("AutoFarmBoss")
priority:Reset()

local sea = hub.Modules.AutoSeaEvents
sea:Start()
sea:Stop()
sea:SetEnabled(true / false)
sea:Toggle()
sea:IsRunning()
sea:IsEnabled()
sea:GetStatus()
sea:GetEventStatuses()          -- tabela com o label de cada evento
sea:GetState()
sea:Sync()
sea:SetFeature("AutoSeaBeast", true)
sea:SetFeature("SelectedBoat", "Guardian")
sea:SetFeature("SelectedSeaZone", "Zone 5")
sea:SetFeature("SelectedWeapons", { "Melee", "Sword" })
sea:SetFeature("AttackMode", "M1 + Skills")
sea:SetFeature("SkillZ", true)
sea:GetSelectedBoatKey()        -- chave Pirate/Marine resolvida para BuyBoat
sea:GetSelectedZone()           -- nome, posição e raio da zona atual
sea:GetSelectedWeapons()
sea:Destroy()

local bartilo = hub.Modules.AutoQuestBartilo
bartilo:Start()
bartilo:Stop()
bartilo:SetEnabled(true / false)
bartilo:Toggle()
bartilo:IsRunning()
bartilo:IsPending()
bartilo:GetPendingReason()
bartilo:GetStage()
bartilo:GetProgress()
bartilo:HasCompleted()
bartilo:GetStatus()
bartilo:GetState()
bartilo:Destroy()

local progression = hub.Ctx.AutoProgression
progression:Start()
progression:Stop()
progression:Reconcile("manual")
progression:NotifyToggle("AutoFarmLevel", true)
progression:IsHandoffActive()
progression:IsTransitionComplete()
progression:GetState()

local raceV2 = hub.Modules.AutoRaceV2
raceV2.GetRaceInfo()                    -- nome da raça, versão atual e dados de leitura
raceV2:Start()                          -- inicia Auto Race V2 (lógica de missão existente)
raceV2:Start({ preserveToggleOnComplete = true })
raceV2:SetPreserveToggleOnComplete(true)
raceV2:StopPreserveToggle()             -- para o worker sem desligar o toggle
raceV2:Stop()
raceV2:SetEnabled(true / false)
raceV2:Toggle()
raceV2:IsRunning()
raceV2:HasCompleted()
raceV2:GetStatus()
raceV2:GetState()                       -- running, completed, lastCompletionMessage, lastError, etc.

local raceV3 = hub.Modules.AutoRaceV3
raceV3.GetRaceInfo()                    -- raça e versão (considera V2/V3/V4)
raceV3:SetPreserveToggleOnComplete(true / false)
raceV3:Start({ preserveToggleOnComplete = true })
raceV3:StopPreserveToggle()
raceV3:Stop()
raceV3:SetEnabled(true / false)
raceV3:Toggle()
raceV3:IsRunning()
raceV3:HasCompleted()
raceV3:GetStatus()                      -- status em português (requisitos, missão, Arowe e erros)
raceV3:GetState()

local raceManager = hub.Modules.AutoRaceManager
raceManager:Start()
raceManager:Stop()
raceManager:Reconcile("manual")
raceManager:NotifyToggle("AutoRaceV3", true / false)
raceManager:IsRunning()
raceManager:IsHandoffActive()
raceManager:IsTransitionComplete()
raceManager:IsV2Active()
raceManager:IsV3Active()
raceManager:GetActiveMode()             -- "AutoRaceV2" | "AutoRaceV3" | nil
raceManager:GetStatus()
raceManager:GetState()
raceManager:Destroy()

local fruitStats = hub.Modules.FruitStats
fruitStats:Start()
fruitStats:Stop()
fruitStats:SetFeature("FruitSniper", true) -- FruitSniper, AutoCollectFruits, AutoBuyFruits, AutoFruitsHop, AutoRandomFruit, AutoStoreFruit, AutoUpgradeBloxFruit, AutoUpgradeSword, AutoUpgradeDefense, AutoUpgradeEnergy
fruitStats:SetEnabled("FruitSniper", true / false)
fruitStats:SetEnabled(true / false)
fruitStats:Sync()
fruitStats:IsRunning()
fruitStats:GetStatus()
fruitStats:GetPriorityReason()
fruitStats:GetState()         -- contadores e cooldowns (purchases, collected, stored, stats, rolls, hopCount, lastHopJobId etc.)
fruitStats:Destroy()

local autoRaid = hub.Modules.AutoRaid
autoRaid:GetRaidOptions()        -- cópia da lista atual (live + fallback)
autoRaid:RefreshRaidOptions()    -- recarrega ReplicatedStorage.Raids e canonicaliza SelectedRaid
autoRaid:HasRaidChip()           -- true somente para Tool chamada Special Microchip
autoRaid:GetPhysicalFruitCount() -- Tools com EatRemote em Character/Backpack
autoRaid:IsRaidActive()          -- timer, ilha próxima, coordenada distante ou inimigo
autoRaid:SetFeature("AutoRaid", true / false)
autoRaid:SetFeature("AutoBuyChip", true / false)
autoRaid:SetFeature("AutoAwaken", true / false)
autoRaid:SetFeature("AllowFruitTrade", true / false)
autoRaid:SetFeature("LowHealthRetreat", true / false)
autoRaid:SetFeature("SelectedRaid", "Flame")
autoRaid:SetRaidEnabled(true / false)
autoRaid:SetBuyChipEnabled(true / false)
autoRaid:Start()                 -- liga AutoRaid
autoRaid:BuyChip()               -- compra manual assíncrona (mesmos guardas/cooldown/cache/fallback de fruta)
autoRaid:Sync()                  -- reconcilia worker com as flags
autoRaid:StopAutomation()        -- para só o Auto Raid; preserva Auto Buy Chip
autoRaid:Stop()                  -- para Auto Raid e Auto Buy Chip (preserva toggles alheios)
autoRaid:IsRunning()             -- true somente para Auto Raid exclusivo
autoRaid:GetStatus()
autoRaid:GetState()              -- status, contadores, ilha, compras, auto awaken etc.
autoRaid:Destroy()

local chestFarm = hub.Modules.AutoFarmChest
chestFarm:Start()
chestFarm:Stop()
chestFarm:SetEnabled(true / false)
chestFarm:Toggle()
chestFarm:IsRunning()
chestFarm:GetStatus()
chestFarm:GetState()              -- status, collected, totalCollected, hopCount, lastChest, lastHopJobId, lastError
chestFarm:HopServer(options)      -- reutilizado pelo Auto Fruits Hop (prefix, isRunnable, wait, setStatus, onAttempt)

local boss = hub.Modules.AutoFarmBoss
boss:Start()                    -- boss selecionado (Settings.SelectedBoss)
boss:StartAll()                 -- rotação Farm all Boss
boss:Stop()
boss:SetEnabled(true / false)   -- liga/para modo single
boss:SetAllEnabled(true / false)-- liga/para rotação
boss:Toggle()
boss:GetMode()                  -- "single" | "all" | nil
boss:IsRunning()
boss:GetStatus()
boss:GetState()

local secondSea = hub.Modules.AutoSecondSea
secondSea:Start()               -- opcional: { preserveToggleOnComplete = true, coordinated = true }
secondSea:Stop()
secondSea:StopPreserveToggle()  -- para o worker mantendo o toggle ligado
secondSea:SetPreserveToggleOnComplete(true / false)
secondSea:SetEnabled(true / false)
secondSea:Toggle()
secondSea:IsRunning()
secondSea:GetStatus()
secondSea:GetState()

local saber = hub.Modules.AutoSaber
saber:Start()
saber:Stop()
saber:SetEnabled(true / false)
saber:Toggle()
saber:IsRunning()
saber:GetStatus()
saber:GetState()

local saberV2 = hub.Modules.AutoSaberV2
saberV2:Start()
saberV2:Stop()
saberV2:SetEnabled(true / false)
saberV2:Toggle()
saberV2:IsRunning()
saberV2:GetStatus()
saberV2:GetState()

local boneFarm = hub.Modules.AutoFarmBone
boneFarm:Start()                    -- Auto Farm Bone (Sea 3)
boneFarm:Stop()                     -- para também o auto Spin bone
boneFarm:StopAutomation()           -- para apenas o farm; mantém o spin
boneFarm:SetEnabled(true / false)
boneFarm:Toggle()
boneFarm:StartSpin()                -- auto Spin bone independente
boneFarm:StopSpin()
boneFarm:SetSpinEnabled(true / false)
boneFarm:IsRunning()
boneFarm:IsSpinRunning()
boneFarm:GetStatus()
boneFarm:GetState()

local teleport = hub.Modules.Teleport
teleport:Start()                    -- ilha de Settings.SelectedIsland na Sea atual
teleport:Stop()
teleport:SetEnabled(true / false)
teleport:Toggle()
teleport:TravelSea(1 / 2 / 3)       -- TravelMain / TravelDressrosa / TravelZou
teleport:IsRunning()
teleport:GetStatus()
teleport:GetState()

hub.Core.ResolveIsland(seaIndex, "Windmill")
hub.Core.GetIslandList(seaIndex)
hub.Core.GetIslandNames(seaIndex)
hub.Core.GetBonesCount()
hub.Core.SpinBone()                 -- CommF_:"Bones", "Buy", 1, 1

hub.Core.Noclip:SetEnabled(true / false)
hub.Core.Noclip:IsEnabled()

hub:Unload()        -- para os módulos, solta mobs, restaura personagem/Noclip, fecha a UI e limpa getgenv().ZayroHub
```

Alterações de configuração feitas pelo código devem usar `hub.Ctx.SetSetting("BringMob", false)` (ou `"ServerHop"`, `"ChestsBeforeHop"`, `"AutoFarmLevel"`, `"AutoSecondSea"`, `"FruitSniper"`, `"AutoRaid"`, `"AutoBuyChip"`, `"AutoAwaken"`, `"AllowFruitTrade"`, `"LowHealthRetreat"`, `"RetreatHealthPercent"`, `"RetreatHeight"`, `"SelectedRaid"`, etc.) para manter toggles/sliders sincronizados com a UI e com as flags persistidas. Nos toggles coordenados, `SetSetting`/`NotifyToggle` preservam o estado dos toggles e apenas controlam a execução. A Wand UI não expõe `SetValue` para dropdowns; alterações programáticas de `WeaponType`, `SelectedBoss`, `SelectedIsland`, `SelectedFruitSniper` ou `SelectedRaid` atualizam `Settings` e a lógica dos módulos, mas o texto exibido no dropdown só muda ao recarregar a UI — o botão **Refresh Raid List** recria as opções e tenta `SetValue` via `pcall` quando esse método existe.

---

## Como adicionar um novo módulo

1. Crie `src/games/blox-fruits/modules/functions/meu_modulo.lua` retornando `function(ctx) ... return M end`.
2. Registre no `src/games/blox-fruits/loader.lua` (antes da UI, como `AutoFarmLevel`, `AutoFarmChest`, `AutoFarmBoss`, `AutoFarmBone`, `Teleport`, `AutoSecondSea`, `AutoSaber`, `AutoSaberV2`, `Priority`, `AutoProgression`, `FruitStats` e `AutoRaid`), inclusive no `Unload` se o módulo tiver worker.
3. Adicione os controles em `src/games/blox-fruits/ui.lua` e, se precisar persistir, a flag em `src/games/blox-fruits/config.lua` (e no pré-carregamento de flags salvas da UI). Se o módulo for uma automação exclusiva, inclua-o em `stopOtherAutomations` e nos callbacks dos outros toggles; se for auxiliar/independente (como o **auto Spin bone**), mantenha-o fora da exclusividade.
4. Use `ctx.Core` (Tween, Bring, Equip, Combat, leitura de quest, bosses, portal Underwater, `FireTouch`, `FindToolByName`/`EquipToolByName`, Noclip etc.), `ctx.Settings`, `ctx.Notify`, `ctx.SetStatus` e `ctx.SetSetting`.
5. Rode `cd tools && node build.js`, teste o bundle e publique somente os três arquivos públicos (`loader.lua`, `dist/zayro.lua` e `README.md`).

---

## Limitações e observações

- O **Auto Farm Level**, o **Auto Farm Chest**, o **Auto Farm Boss** e o **Auto Farm Bone** não trocam de sea, ilha ou barco sozinhos: o movimento é por CFrame/Tween. A única travessia automática especial dos farms é o portal do Underwater City na Sea 1. Para trocar de Sea use os botões da tab **Teleport** (que dependem dos remotes `TravelMain`/`TravelDressrosa`/`TravelZou`). O **server hop** do Farm Chest só troca para outro servidor do **mesmo PlaceId**, sem mudar de Sea.
- O **Auto Farm Level** atualiza os alvos a cada tick e, por padrão (`Internal.AutoFarmMaxTargets = 0`), coleta **todos os NPCs vivos agrupados dentro de `AttackDistance`**, enviando um **pacote M1 por ciclo** no sistema do **Bacon Hub (OPEM)**: `RegisterAttack:FireServer(0.43, combo)` + hits nativos via `Global.SendHitsToServer` quando disponível (fallback `RegisterHit(primário, extras)`), cada alvo adicional como `{model, Head}` ou fallback `PrimaryPart`/`HumanoidRootPart` em `extras`. Cada pacote carrega no máximo `Internal.FastAttackMaxTargets = 10` alvos (primário + até 9 extras); os demais são cobertos nos ciclos seguintes por rotação de menos atacado recentemente, então todos os NPCs coletados são derrotados. A onda atual mantém os NPCs vivos originais como prioridade e deixa respawns/novos spawns para a próxima onda enquanto ainda houver alvo vivo, evitando ficar preso a um único NPC. O limite genérico `Internal.MaxTargets = 12` continua valendo para os demais módulos; se `AttackTargetsPerCycle` for positivo, ele sobrescreve o limite por pacote; se `AutoFarmMaxTargets` ou `MaxTargets` forem positivos, a coleta também é limitada com a mesma rotação. O caminho de **Blox Fruit** (`LeftClickRemote`) continua separado, com um clique por ciclo no alvo primário rotacionado (o golpe de fruta já é em área no jogo).
- O **Auto Farm Level** não teleporta nem força ataques fora de `AttackDistance`: NPCs muito distantes do grupo atual são tratados como o próximo grupo/seleção conforme os mais próximos são derrotados; se o servidor bloquear dano por distância, o centro do grupo/Bring aproxima os mobs, mas configurações muito baixas de `AttackDistance` ou `BringLimit` ainda podem exigir mais deslocamento. O script não controla o respawn do jogo: quando **todos** os NPCs vivos do mob somem, ele viaja para o spawn conhecido e espera o próximo respawn, sem travar em um NPC específico.
- O **Farm Chest** ainda depende de encontrar os baús e de `firetouchinterest`/`fireproximityprompt`; além das pastas/tags conhecidas, há uma varredura ampla em `Workspace` a cada ~4s e confirmação por atributos, propriedades do baú, prompt ou progresso do jogador. Se o jogo esconder totalmente o objeto, usar nomes sem `chest`, bloquear o toque ou não atualizar nenhum sinal de recompensa/abertura, alguns baús podem entrar em cooldown de ~8s ou ser pulados; o módulo não garante coleta de baús bloqueados por quest, evento ou anti-cheat. Ele se desloca até o baú com o Tween seguro (`Core.TravelTo`, sem teleporte instantâneo); se o baú estiver inacessível ou o trajeto não terminar em `ChestTravelTimeout` (~25s), ele é colocado em cooldown e pulado.
- O **server hop** do Farm Chest depende de `HttpService:JSONDecode`, da API pública `games.roblox.com/v1/games/{PlaceId}/servers/Public` e do `RemoteFunction` `ReplicatedStorage.__ServerBrowser` (`InvokeServer("teleport", jobId)`). A API é consultada em ordem `Asc` com `excludeFullGames` e até 5 páginas; o módulo tenta até 8 candidatos, espera até ~9s por cada chamada do remote e até ~3s pela mudança de `game.JobId`. Rate limit, falha de HTTP, lista vazia/só servidores cheios, `__ServerBrowser` ausente, erro/timeout do remote ou ausência de confirmação fazem o módulo mostrar o erro no status e tentar de novo após ~3s; não há fallback via `TeleportService`. O slider **Chests before server hop** só vale com **server hop** ligado; sem baús por ~1,5s o hop pode acontecer antes do limite. `Stop by special items` verifica apenas `God's Chalice` e `Fist of Darkness` no Backpack/Character e, ao parar, não faz hop.
- O **Bone Farm** só roda na Sea 3 e depende dos remotes `Bones` (`Check` e `Buy`), das quests `HauntedQuest1`/`HauntedQuest2` e dos spawns do Haunted Castle. O formato de retorno de `Bones Buy` pode variar no servidor; o módulo confirma a contagem antes de comprar, faz backoff em falhas e não compra quando `Bones Check` não retorna um número. O **auto Spin bone** gasta 50 Bones por giro e não garante o prêmio obtido.
- O **Teleport** usa coordenadas estáticas de `modules/data/islands.lua`; se o mapa do jogo mudar, ajuste as posições/aliases. A tab não recria o dropdown ao trocar de Sea: recarregue o script para atualizar a lista de ilhas da nova Sea. `Sky Island 2`/`Sky Island 3`/`Mansion` dependem de `requestEntrance`. A **Submerged Island** (Sea 3) depende de `ReplicatedStorage.Modules.Net` e do `RemoteFunction` `RF/SubmarineWorkerSpeak` (`AskKilledTikiBoss` e depois `TravelToSubmergedIsland`); se o remote não existir, aparecer `Teleport: SubmarineWorkerSpeak unavailable; retrying...`, e se o servidor recusar ou não confirmar a chegada em ~8s o módulo tenta novamente após ~5s. Se o servidor mudar o formato dos remotes, o módulo continua tentando e mostra o erro no status. O **Cursed Ship** (Sea 2) depende das partes `Map.GhostShip.Teleport` e `Map.GhostShipInterior.Teleport` (com fallback para `TeleportSpawn`), de `requestEntrance` e da bounding box/posição do modelo `GhostShipInterior`; se o mapa mudar esses nomes ou o servidor recusar o `requestEntrance`, o módulo repete após ~1,5s e mostra `Teleport: Cursed Ship entry/exit not confirmed; retrying...` ou `... entrance/exit failed; retrying...` no status.
- O **Auto Second Sea** só executa a cadeia da Sea 1 para a Sea 2 quando o jogador já tem Level 700+ e está na Sea 1; ele não farma level, não compra itens e não substitui a progressão normal. Ele depende de `Map.Ice.Door`, dos remotes `DressrosaQuestProgress` (`Detective`/`UseKey` e leitura sem argumentos) e `TravelDressrosa`; a porta abre por proximidade/toque com a Key equipada e `UseKey` é usado como fallback. Se a quest já estiver concluída (`KilledIceBoss`), o módulo apenas chama `TravelDressrosa`. Se o jogo mudar o nome/estrutura desses elementos, ajuste `auto_second_sea.lua`.
- O **Auto Saber** só roda na Sea 1 com Level 200+ e depende das partes do mapa (`Map.Jungle.QuestPlates.Door`, `Plate1..Plate5.Button`, `Map.Jungle.Torch`, `Map.Desert.Burn.Part`, `Map.Jungle.Final.Part`), do remote `ProQuestProgress` e de toque seguro (`firetouchinterest`/`Touched`). O fallback físico de `Map.Desert.Cup` e o toque nas placas/portas ajudam em versões diferentes do jogo, mas atualizações que mudem o mapa ou os remotes ainda podem exigir ajustes em `auto_saber.lua`.
- O **Auto Quest Bartilo** só roda na **Sea 2** com **Level 850+** (ou encerra se já possuir **Warrior Helmet**) e depende de `CommF_:InvokeServer("BartiloQuestProgress")`/`("BartiloQuestProgress", "Bartilo" | "DidPlates")`, do NPC do Bartilo, dos spawns de Swan Pirate/Jeremy e das `Plate1..Plate8` do Coliseu (com fallbacks de CFrame), além de `firetouchinterest`/`Core.FireTouch`. A confirmação de conclusão exige as três flags do servidor ou o Warrior Helmet; se o formato dos retornos, o tempo de spawn do Jeremy, o número real de Swan Pirates confirmado por `ReadQuestData` ou a necessidade de interação física com o Bartilo variarem no servidor, o módulo continua tentando/aguardando e pode precisar de ajuste em `auto_bartilo.lua`. A sincronização de progresso é consultada em `BartiloProgressRefresh` (~0,5s), e o puzzle pode ser refeito do início após morte, bloqueio de prioridade ou falta de confirmação.
- O **Auto Race V3** depende do contrato legado `CommF_:InvokeServer("Wenlocktoad", "1" | "2" | "3")` (usado também pelo V2 e por referências existentes) e do modelo do **Arowe** no mapa; não foi possível validar o comportamento ao vivo no servidor/Delta. A confirmação de **Don Swan** usa chaves/atributos explícitos quando disponíveis e, caso contrário, depende das mensagens de rejeição do Arowe com backoff — `FlamingoAccess` não é tratado como prova de derrota. A detecção de Sea Beast natural versus invocado usa atributos/nomes e heurística de vida máxima (`Tide Keeper`), e o acesso ao mar pode depender de barco (`BuyBoat`/`Dinghy`) ou travessia disponível no servidor. Para **Cyborg**, a fruta física é apenas equipada/mostrada e não consumida; para **Ghoul**, a contagem local reinicia ao morrer, e a confirmação final sempre depende do servidor. A missão de **Shark** pode exigir navegação em alto-mar e a de **Angel/Ghoul** depende de PvP ativo e de outros jogadores válidos no servidor. Se o jogo mudar o nome do remote, o estado da quest ou a estrutura do NPC Arowe, ajuste `auto_race_v3.lua`/`auto_race_manager.lua`; o módulo mostra o erro no status e desliga apenas o próprio toggle.
- O piso global do Tween atua enquanto o Tween está ativo; desligar manualmente o toggle sobre o mar deixa a gravidade normal agir. O **Auto Saber V2** complementa isso mantendo hover seguro nas esperas e devolvendo o personagem ao ponto inicial seguro ao concluir.
- O **Auto Saber V2** depende de já possuir a Saber V1, de `1.000.000` de Bounty/Honor e de uma kill PvP válida em jogador de nível compatível — ele não farma Bounty/Honor nem obtém a Saber V1 automaticamente. A detecção do upgrade usa a mensagem do sistema no chat (`TextChatService`/labels de `PlayerGui`); se o jogo não exibir essa mensagem ou a kill não contar (jogador na safe zone, limite de 3 kills, kill suspeita ou Saber V2 já desbloqueada), o módulo continua aguardando/procurando outro alvo em vez de concluir. O `AttackModel` do combate compartilhado é usado para enviar hits em personagens de jogadores fora de `Workspace.Enemies`.
- O **Auto Progression** só transfere a execução para o **Auto Second Sea** quando os dois toggles estão ligados, o jogador está na Sea 1 com level 700+ e não há automação exclusiva/lease de **Fruit / Stats** ativo. Se o servidor mudar os remotes da missão (`DressrosaQuestProgress`/`TravelDressrosa`) ou o mapa (`Map.Ice.Door`), o handoff permanece tentando como o módulo standalone; desligar um dos toggles cancela a coordenação sem apagar o outro toggle.
- A tab **Fruit / Stats** depende dos contratos atuais do jogo: `CommF_` (`GetFruits(false)`, `PurchaseRawFruit(nome, false)`, `getInventoryFruits`/`getInventory`, `StoreFruit`, `Cousin`, `AddPoint`), `ReplicatedStorage.Controllers.GachaClient` (`CheckGachaAsync`/`PurchaseGachaAsync`) ou `ReplicatedStorage.Modules.Net["RF/GachaNetworkRF"]` (`Check`/`Purchase` com `BoxName = "ZiolesGacha"`) quando presentes, frutas físicas com `EatRemote`/`OriginalName`, `Data.Points`/`Data.Stats` e o mesmo server hop do Farm Chest. Se o jogo mudar nomes, formato de retorno, preços, campos de capacidade ou remotes, as compras/armazenamento/gacha/stats podem falhar ou aguardar; o script mostra o erro no status, aplica backoff e nunca desliga os toggles sozinho. O **Auto Store Fruit** depende de o servidor aceitar `StoreFruit` e de espaço no storage; como o campo exato de capacidade pode variar, ele usa campos conhecidos quando presentes, assume 1 cópia por fruta por padrão e aprende capacidade maior ao observar duplicatas aceitas. O **Auto Random Fruit** não garante a fruta sorteada, depende de Level 50+, saldo e cooldown de 2h do Zioles, e a recompensa física pode chegar com atraso; o **Auto Fruits Hop** só troca para outro servidor do mesmo PlaceId e requer **Auto Collect Fruits** ligado.
- A tab **Raid** depende dos contratos atuais do jogo: `ReplicatedStorage.Raids` (`raids`/`advancedRaids`), `CommF_:InvokeServer("RaidsNpc", "Select", raid)`, `CommF_:InvokeServer("getInventory")`/`("getInventoryFruits")`/`("LoadFruit", fruta)`, `CommF_:InvokeServer("Awakener", "Check")`/`("Awakener", "Awaken")`/`("Awakener", "Teleport")`, do chip `Special Microchip` como Tool, de `PlayerGui.Main.TopHUDList.RaidTimer`, dos marcadores `_WorldOrigin.Locations`/`Map.RaidMap` e das zonas `CircleIsland.RaidSummon2` (Sea 2) e `Boat Castle.RaidSummon2` (Sea 3). Se o jogo mudar nomes, coordenadas, formato de retorno, valores de fruta, custos ou remotes, a compra/início/progressão podem falhar ou aguardar; o módulo mostra o erro no **Raid Status**, aplica backoff e não desliga os toggles sozinho. O suporte a **Order** (`Order`/`Order Raid`) fica intencionalmente fora porque usa outro fluxo/remote não verificado; `RaidSummon` não é usado. O **Auto Awaken** só funciona com a fruta correspondente equipada e Fragments suficientes, não garante despertar todos os moves e depende de `Awakener Teleport` para sair da sala quando necessário. A lista de raids, o formato real de `RaidsNpc Select`, a aceitação de frutas armazenadas (incluindo a regra exata de correspondência em raids avançadas), o teleporte/retorno, o recuo de vida baixa e o combate da raid não podem ser confirmados sem execução no jogo/Delta; o fallback de opções, o filtro por `Value`/frutas conhecidas e as proteções evitam compras repetidas, `Select` sem moeda/fruta elegível, `LoadFruit` descontrolado e cliques remotos sem chip/viagem concluída. O cooldown de 2h da compra básica em Beli é local e complementar ao cooldown do servidor; trocas por fruta não armam esse cooldown e a confirmação do chip depende do nome exato da Tool. O obfuscador é uma barreira de engenharia reversa, não proteção absoluta.
- Não usa skills de fruta, nem lojas além das ações explícitas das tabs **Fruit / Stats** e **Raid** (raids são tratadas apenas pelo **Auto Raid**); o combate é M1 (arma ou fruta).
- O Bring Mob depende do executor expor `sethiddenproperty`/`setscriptable` (ou `SimulationRadius`/`MaxSimulationRadius` graváveis). Sem isso ele se desliga sozinho e avisa.
- Bosses `summonOnly` sem coordenadas fixas (`Megalo Guard`, `Cursed Skeleton Boss`, `Heaven's Guardian`, `Hell's Messenger`) dependem do spawn aparecer em `Workspace.Enemies` para serem encontrados; eles são selecionáveis no modo individual, mas ficam fora do Farm all Boss.
- O Noclip só altera `CanCollide`; não é fly nem anti-fall. Os valores originais são restaurados ao desligar ou descarregar.
- A UI é baixada em tempo de execução de `https://raw.githubusercontent.com/tlredz/Library/refs/heads/main/redz-V5-remake/main.luau` (créditos: tlredz / Redz Library).
- Se o jogo atualizar nomes de remotes, módulos ou estrutura de quests/bosses, ajuste `src/games/blox-fruits/core.lua`, `src/games/blox-fruits/modules/functions/*` e `src/games/blox-fruits/modules/data/*`.
- A ofuscação (`lua-obfuscator`) dificulta a leitura do bundle, mas não é proteção criptográfica absoluta: código executado no cliente pode, em tese, ser capturado em tempo de execução. O código-fonte em `src/` e as ferramentas em `tools/` nunca devem ser enviados ao repositório público.

---

## Publicando no GitHub

O desenvolvimento fica em dois repositórios:

- **Privado (`Pixelpv/zayro`):** contém `src/`, `tools/`, `.gitignore` e o README de desenvolvimento. É onde os módulos são editados e versionados.
- **Público (`Pixelpv/zayrohub`):** contém somente estes arquivos:

```
loader.lua
dist/zayro.lua
README.md
```

Nunca envie `src/`, `tools/` (incluindo `tools/node_modules/`) nem bundles legíveis de depuração para o repositório público.

Fluxo de publicação:

```bash
# 1) Gere o bundle no clone privado
cd /caminho/do/zayro
cd tools
npm install
node build.js
cd ..

# 2) Copie o bundle gerado para o clone público
cp dist/zayro.lua /caminho/do/zayrohub/dist/zayro.lua

# 3) Publique no repositório público
cd /caminho/do/zayrohub
git add loader.lua dist/zayro.lua README.md
git commit -m "Atualiza bundle do Zayro Hub"
git push origin main
```

> O `dist/zayro.lua` é ignorado no repositório privado e só é versionado no `zayrohub`. O script do Delta continua usando a mesma URL pública (`Pixelpv/zayrohub/loader.lua`).
