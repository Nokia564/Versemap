# 🌍 VerseMaps — Plugin SDK

Plataforma modular de mapas geoespaciais. Cada plugin é uma classe ES Module independente.

## Estrutura

```
versemaps-plugins/
├── index.html                   ← App principal
├── setup.sh                     ← Boilerplate generator
├── src/
│   ├── core/
│   │   ├── PluginManager.js     ← Gerencia ciclo de vida dos plugins
│   │   └── LocationStore.js     ← Store reativo com eventos
│   ├── plugins/
│   │   ├── HeatmapPlugin.js     ← Mapa de calor
│   │   ├── Terrain3DPlugin.js   ← Relevo 3D com raster-dem
│   │   ├── RadiusPlugin.js      ← Círculo de alcance (geodésico)
│   │   ├── RulerPlugin.js       ← Régua com haversine
│   │   └── ExportPNGPlugin.js   ← Captura do canvas
│   ├── data/
│   │   └── locations.json       ← Locais padrão
│   └── index.js                 ← Barrel export do SDK
└── public/
```

## Uso

```bash
# Clonar / extrair o ZIP, depois:
npx serve . -l 3000
# ou
python3 -m http.server 3000
```

## API do PluginManager

```js
import { PluginManager } from './src/core/PluginManager.js';
import HeatmapPlugin     from './src/plugins/HeatmapPlugin.js';

const pm = new PluginManager(map);
pm.register(HeatmapPlugin, { source: 'vm-data', radius: 40 });

await pm.enable('heatmap');    // instancia + init()
await pm.disable('heatmap');   // destroy()
await pm.toggle('heatmap');    // alterna

pm.get('heatmap');             // instância ativa ou null
pm.list();                     // metadados + estado de todos
pm.isEnabled('heatmap');       // boolean

pm.on('enable',  ({ id }) => console.log(id, 'ativado'));
pm.on('disable', ({ id }) => console.log(id, 'desativado'));
```

## API do LocationStore

```js
import { LocationStore } from './src/core/LocationStore.js';

const store = new LocationStore(initialArray);
const loc   = store.add({ nome:'X', lat:-23, lng:-46, desc:'SP', cat:'Loja', cor:'#E63946' });
store.update(loc.id, { desc: 'São Paulo — SP' });
store.remove(loc.id);
store.search('marabá');         // filtra por nome/desc/cat
store.toGeoJSON();              // FeatureCollection para MapLibre
store.toJSON();                 // serialização

store.on('add',    loc  => { /* ... */ });
store.on('remove', loc  => { /* ... */ });
store.on('change', all  => { /* re-render */ });
```

## Criar plugin customizado

```js
export default class MeuPlugin {
  static name        = 'meu-plugin';
  static label       = 'Meu Plugin';
  static version     = '1.0.0';
  static icon        = '⭐';
  static description = 'Descrição curta';

  constructor(map, options = {}) {
    this.map  = map;
    this.opts = { minhaOpcao: true, ...options };
  }

  async init()  { /* adiciona sources e layers */ }
  toggle()      { /* mostra / esconde */ }
  destroy()     { /* remove layers, sources e listeners */ }
}
```

## Atalhos

| Tecla       | Ação             |
|-------------|------------------|
| `Ctrl+N`    | Novo local       |
| `Ctrl+F`    | Buscar locais    |
| `Shift+🖱`  | Colocar pino     |
| `Esc`       | Fechar modal     |

## Licença

MIT © VerseMaps
