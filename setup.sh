#!/usr/bin/env bash
# ─────────────────────────────────────────────────────────────
#  VerseMaps — setup.sh
#  Cria a estrutura de pastas e arquivos do boilerplate.
#  Uso:  curl -L <url> | bash
#        ou:  bash setup.sh [nome-do-projeto]
# ─────────────────────────────────────────────────────────────
set -e

PROJECT="${1:-versemaps-plugins}"
BASE="$(pwd)/$PROJECT"

echo ""
echo "🌍  VerseMaps Boilerplate Setup"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📁  Destino: $BASE"
echo ""

# Verifica dependências mínimas
command -v curl >/dev/null 2>&1 || { echo "❌  curl não encontrado."; exit 1; }

# Cria estrutura de pastas
mkdir -p "$BASE/src/core"
mkdir -p "$BASE/src/plugins"
mkdir -p "$BASE/src/data"
mkdir -p "$BASE/public"

echo "✅  Estrutura de pastas criada"

# Cria package.json
cat > "$BASE/package.json" <<'EOF'
{
  "name": "versemaps-plugins",
  "version": "1.0.0",
  "description": "Plataforma de mapeamento modular baseada em plugins",
  "type": "module",
  "scripts": {
    "dev":   "npx serve . -l 3000",
    "build": "echo 'Nenhum build necessário — ES Modules nativos'"
  },
  "keywords": ["maps", "maplibre", "geospatial", "plugins"],
  "license": "MIT"
}
EOF
echo "✅  package.json criado"

# Cria .gitignore
cat > "$BASE/.gitignore" <<'EOF'
node_modules/
*.zip
.DS_Store
EOF
echo "✅  .gitignore criado"

# Cria README
cat > "$BASE/README.md" <<'EOF'
# 🌍 VerseMaps — Plugin SDK

Plataforma modular de mapas geoespaciais. Cada plugin é uma classe ES Module independente.

## Estrutura

```
versemaps-plugins/
├── index.html              ← App principal (abre no browser)
├── src/
│   ├── core/
│   │   ├── PluginManager.js   ← Gerencia plugins
│   │   └── LocationStore.js   ← Store reativo de locais
│   ├── plugins/
│   │   ├── HeatmapPlugin.js
│   │   ├── Terrain3DPlugin.js
│   │   ├── RadiusPlugin.js
│   │   ├── RulerPlugin.js
│   │   └── ExportPNGPlugin.js
│   ├── data/
│   │   └── locations.json     ← Locais padrão
│   └── index.js               ← Barrel export do SDK
└── public/                    ← Assets estáticos
```

## Uso rápido

```bash
# Servir localmente (requer Node.js)
npx serve . -l 3000

# Ou com Python
python3 -m http.server 3000
```

Abra `http://localhost:3000` no browser.

## Criar um plugin customizado

```js
export default class MeuPlugin {
  static name        = 'meu-plugin';
  static label       = 'Meu Plugin';
  static icon        = '⭐';
  static description = 'Faz algo incrível';

  constructor(map, options = {}) {
    this.map  = map;
    this.opts = options;
  }

  async init()    { /* setup de camadas, sources etc */ }
  toggle()        { /* mostra/esconde */ }
  destroy()       { /* remove camadas e listeners */ }
}
```

Registre no `index.html`:

```js
pm.register(MeuPlugin, { opcaoPadrao: true });
await pm.enable('meu-plugin');
```

## Atalhos

| Tecla         | Ação             |
|---------------|------------------|
| `Ctrl + N`    | Novo local       |
| `Ctrl + F`    | Buscar locais    |
| `Shift + 🖱`   | Colocar pino     |
| `Esc`         | Fechar modal     |

## Licença

MIT © VerseMaps
EOF
echo "✅  README.md criado"

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🎉  Boilerplate pronto em: $BASE"
echo ""
echo "   Próximos passos:"
echo "   cd $PROJECT"
echo "   npx serve . -l 3000"
echo ""
echo "   Ou baixe o ZIP completo com os arquivos do SDK."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
