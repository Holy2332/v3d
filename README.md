# v3d — modélisation 3D en ligne de commande pour Roblox

`v3d` est l'outil de modélisation 3D de **VibeStarter**. Écrit en Rust, il construit
des modèles pour Roblox à partir d'un script texte, et sort un paquet prêt à publier.

```
v3d 0.1.0 commit 2c6aef84a54f76da83f2d9586f25d248e34ca717 package 2 scene 9 x86_64-linux
```

Ce dépôt contient **le binaire** (Linux x86-64) et sa **documentation extraite** :
le manuel intégré, la grammaire du langage de script, un exemple de manifest.

---

## Installer

```bash
bash install.sh
```

Ou à la main, depuis WSL :

```bash
install -m 755 bin/v3d /usr/local/bin/v3d
v3d --version
```

Depuis PowerShell :

```powershell
wsl -e v3d --version
wsl -e v3d new
wsl -e v3d run build.v3
```

Dépendances : `libc.so.6`, `libgcc_s.so.1` — rien d'autre.

---

## Utiliser

```bash
v3d new                      # crée scene.v3d
vim build.v3                 # écrire un script
v3d run build.v3             # construit la scène
v3d look                     # rendu console
v3d publish pkg              # exporte le paquet
v3d spec                     # le manuel intégré
```

Un script minimal :

```
mat stud color=#cccccc
add box a size=2,1,2
paint a stud
```

`v3d run` répond :

```
+ a 12t 24v 2x1x2 at 0,0,0
+ mat stud color=#cccccc metal=0 rough=0.5
= 1 objects 12t asset: ok; whole 2x1x2 from y=-0.5 (0.5 under the floor);
  0.4x a player (5 studs); 1 MeshPart, a 12t (20000 per MeshPart)
```

`v3d publish pkg` sort :

```
pkg/
├── manifest.json                 description complète (JSON)
├── meshes/<sha256>.glb           la géométrie
├── textures/<sha256>.png         color, roughness, metalness
└── apercu/planche.png            774x774
    apercu/modele.glb             pour Roblox Studio
```

Les refus sont explicites — `v3d` dit toujours quoi faire :

```
refused publish-faults: 1 fault a player would see: b floats 0.75 from a along -y
  [floats]; fix: move it by 0,-0.75,0; or, kept on purpose: publish pkg allow=b:floats
```

---

## Documentation

| Fichier | Ce que c'est |
|---|---|
| `docs/v3d-manuel.txt` | **le manuel intégré complet** (2,8 Mo) — toutes les pages `spec` |
| `docs/v3d-grammar.gbnf` | la grammaire du langage de script, en GBNF |
| `docs/v3d-verbes.txt` | les verbes extraits du manuel |
| `docs/v3d-manifest-example.json` | un vrai `manifest.json` produit par `publish` |
| `docs/v3d-publish-session.txt` | une session complète : new → run → publish |
| `docs/v3d-wsl.md` | mode d'emploi WSL : options, cycle, Claude Code |
| `docs/FICHE-VIBESTARTER.md` | l'ensemble de la reconnaissance VibeStarter |

---

## Le langage de script

Un script `.v3` est une suite de lignes ; chaque ligne est une suite de **gestes**
séparés par `|`, chaque geste est un **verbe** + ses **mots** :

```
root      ::= line ( "\n" line )* "\n"?
stmt      ::= assign | for | if | def | assert | print | return | global | pipe
pipe      ::= gesture ( sp "|" "\n"? sp gesture )*
gesture   ::= verb ( sp1 word )*
verb      ::= [A-Za-z_] [A-Za-z0-9_-]*
```

Avec des variables, `for`, `if`, `def`, `assert`, `print`, `return`. La grammaire
complète est dans `docs/v3d-grammar.gbnf`.

Quelques verbes : `add`, `cut`, `separate`, `weld`, `move`, `rot`, `scale`, `paint`,
`mat`, `select`, `ls`, `look`, `bake`, `rig`, `skin`, `anim`, `clip`, `place`,
`delete`, `rename`, `dup`, `publish`, `import`, `export`.

Unités : studs, Y vers le haut, -Z devant, degrés, repère monde.

---

## Origine et licence

`v3d` est un outil **propriétaire** de VibeStarter. Son code source n'est pas publié.
Le binaire de ce dépôt provient de l'image invitée `vibestarter-guest.squashfs`
de VibeStarter 4.7.3 (version 0.1.0, commit 2c6aef84).

Il est déposé ici pour **archivage et usage personnel**. Tous les droits sur v3d
appartiennent à leurs auteurs.
