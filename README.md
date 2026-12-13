# Placar de cartas · Card scoreboard

Contador de vitórias para UNO e outros jogos de cartas, em português e inglês.
A win counter for UNO and other card games, in Portuguese and English.

- Toque no cartão de quem venceu para somar +1 / Tap the winner's card to add +1
- Classificação, partidas, desfazer, vários jogos / Standings, rounds, undo, several games
- Placar compartilhado ao vivo entre celulares (Supabase) / Live shared board across phones (Supabase)
- Funciona sem servidor: só HTML, CSS e JavaScript / No build step: plain HTML, CSS and JavaScript

---

## Português

### 1. Publicar no Cloudflare Pages (grátis)
1. No painel da Cloudflare: **Workers & Pages → Create application → Pages → Connect to Git** e escolha este repositório.
2. Framework preset: **None**. Build command: vazio. Build output directory: `/`. Clique em **Save and Deploy**.
3. Cada push no `main` publica o app de novo automaticamente.

Sem as chaves do Supabase o placar é salvo só no aparelho.

### 2. Ativar o placar compartilhado (Supabase, grátis)
1. Crie uma conta em https://supabase.com e um projeto novo (plano Free).
2. Abra **SQL Editor**, cole o conteúdo de `supabase/schema.sql` e clique em **Run**.
3. Em **Project Settings → API** (ou **API Keys**) copie a **Project URL** e a chave **publishable** (ou a antiga **anon public**).
4. Cole as duas no topo do `index.html`, em `window.CARD_CONFIG`, e envie para o GitHub.

**Nunca** use a chave `secret` / `service_role` no app.

### Como usar
- Cada **mesa** tem um código (ex.: `mesa-k3x9qa`). Toque em **Copiar link** e mande para quem joga: todos veem o mesmo placar.
- Toque na cor ao lado do nome para trocar a cor do jogador.
- Projetos grátis do Supabase pausam depois de 7 dias sem uso; é só reativar no painel.

---

## English

### 1. Publish on Cloudflare Pages (free)
1. In the Cloudflare dashboard: **Workers & Pages → Create application → Pages → Connect to Git** and pick this repository.
2. Framework preset: **None**. Build command: empty. Build output directory: `/`. Click **Save and Deploy**.
3. Every push to `main` republishes the app automatically.

Without Supabase keys, scores are saved on the device only.

### 2. Turn on the shared board (Supabase, free)
1. Create an account at https://supabase.com and a new project (Free plan).
2. Open **SQL Editor**, paste `supabase/schema.sql` and click **Run**.
3. In **Project Settings → API** (or **API Keys**) copy the **Project URL** and the **publishable** key (or the legacy **anon public** key).
4. Paste both at the top of `index.html`, in `window.CARD_CONFIG`, and push to GitHub.

**Never** put the `secret` / `service_role` key in the app.

### How to use
- Each **table** has a code (e.g. `mesa-k3x9qa`). Tap **Copy link** and send it to the players: everyone sees the same board.
- Tap the color next to a name to change that player's color.
- Free Supabase projects pause after 7 days without use; restore them from the dashboard.

### Files
| File | What it is |
|---|---|
| `index.html` | The whole app |
| `supabase/schema.sql` | Database tables, access rules and live updates |
| `manifest.webmanifest`, `icon.svg` | Lets phones install it like an app |
