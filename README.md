# Bolão Mundial 2026

## Deploy (10 min)

### 1. Supabase (DB grátis)
1. supabase.com → New project
2. SQL Editor → cola `schema.sql` → Run
3. Settings → API → copia **URL** e **anon key**

### 2. GitHub
```bash
git init && git add . && git commit -m "init" && git branch -M main
git remote add origin git@github.com:<user>/<repo>.git && git push -u origin main
```

### 3. Streamlit Cloud
1. share.streamlit.io → New app → escolhe repo, branch `main`, file `main.py`
2. **Advanced settings → Secrets** → cola (formato de `secrets.toml.example`):
   ```toml
   SUPABASE_URL = "..."
   SUPABASE_KEY = "..."
   ADMIN_PASS   = "..."
   APP_URL      = "https://xxx.streamlit.app"
   ```
3. Deploy → URL pública pronta

### 4. Convite amigos
Partilha URL via WhatsApp. QR code aparece no ecrã inicial.

## Funcionalidades

- ✅ Supabase (dados persistem)
- ✅ PIN com hash SHA-256
- ✅ Lock automático no apito inicial (TZ Lisboa)
- ✅ Editável até jogo começar
- ✅ Ranking live · desempate por exatos
- ✅ Admin: inserir/apagar resultados, remover jogadores, export CSV
- ✅ QR code convite
- ✅ Cache inteligente (5-10s TTL)

## Pontuação

| | |
|---|---|
| Resultado exato | 5 pts |
| Vencedor/empate correto | 3 pts |
| Erro | 0 |

## Gotchas

- Fase eliminatória tem equipas genéricas (`R32-1 A`, etc) — admin deve atualizar via SQL quando grupos fecharem, ou editar `get_jogos()` no código.
- TZ fixada UTC+1 (ignora DST verão). Se quiseres DST correta: usar `zoneinfo.ZoneInfo("Europe/Lisbon")` (requires Python 3.9+).
- PIN ≠ password séria. Para grupo de amigos chega. Se quiseres auth real → Supabase Auth + magic link.
