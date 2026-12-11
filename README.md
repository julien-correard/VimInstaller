# Installation rapide de Vim sous Windows (PowerShell)

Script personnel pour installer Vim rapidement sur les machines virtuelles de mon labo pendant ma formation.

Il évite de refaire à la main, à chaque nouvelle VM, toujours les mêmes étapes : vérifier l'archive, la décompresser et rendre `vim` utilisable depuis n'importe quel terminal.

## Ce que fait le script

1. **Vérifie l'intégrité de l'archive** : calcule le hash SHA256 du zip et le compare à celui attendu. Si les deux ne correspondent pas, l'installation est annulée.
2. **Décompresse l'archive** dans `C:\Program Files`.
3. **Ajoute Vim au `Path`** de l'utilisateur (`C:\Program Files\Vim\Vim92`) pour pouvoir lancer `vim` depuis PowerShell ou `cmd`.

## Contenu du dépôt

| Fichier | Rôle |
|---|---|
| `Install-Vim.ps1` | Le script d'installation (à renommer selon le nom réel du fichier) |
| `gvim_9.2.1479_x64_signed.zip` | Archive officielle de Vim 9.2.1479 (64 bits), non modifiée |
| `README.md` | Ce fichier |

Le zip est inclus dans le dépôt pour tout récupérer d'un seul coup avec un `git clone` sur une VM, sans dépendre d'un téléchargement externe.

## Utilisation

1. Cloner le dépôt (ou copier le script et le zip dans le même dossier) :

   ```powershell
   git clone <url-du-depot>
   cd <nom-du-depot>
   ```

2. Ouvrir **PowerShell en tant qu'administrateur** (le script écrit dans `C:\Program Files`).

3. Lancer le script depuis le dossier qui contient le zip :

   ```powershell
   powershell -ExecutionPolicy Bypass -File .\Install-Vim.ps1
   ```

4. **Fermer puis rouvrir le terminal**, puis vérifier :

   ```powershell
   vim --version
   ```

## Important

- Le script doit être lancé **depuis le dossier contenant le zip**, car l'archive est cherchée par son nom, en chemin relatif.
- Il est écrit pour **Vim 9.2.1479**. Pour une autre version, adapter les variables en début de script :
  - `$VimHash` : le hash SHA256 de la nouvelle archive,
  - `$NomArchive` : le nom du nouveau zip,
  - `$CheminInstallation` : le dossier de version (par exemple `\Vim\Vim92`).
- Le `Path` est modifié pour l'utilisateur courant uniquement, et le script ne vérifie pas s'il contient déjà Vim : l'exécuter plusieurs fois ajoute plusieurs fois l'entrée.
- Si le dossier d'installation existe déjà avec des fichiers, la décompression peut échouer.

## Vérifier le hash soi-même

Pour contrôler l'archive à la main :

```powershell
Get-FileHash .\gvim_9.2.1479_x64_signed.zip -Algorithm SHA256
```

Le hash attendu est `89EECACFC4F72DC98A6FDCF8A4B46A14FF5B6F8A61D935E07BB228EF5D0D0463`. Comme le zip et le hash sont dans le même dépôt, cette vérification protège surtout contre un téléchargement ou une copie corrompue. Pour une vérification indépendante, comparer avec la source officielle sur [vim.org](https://www.vim.org) ou le dépôt des builds Windows de Vim.

## Licence

Le script est un projet personnel d'apprentissage. Vim n'est pas de moi : il est distribué sous la [licence Vim](https://vimdoc.sourceforge.net/htmldoc/uganda.html), qui autorise la redistribution de copies non modifiées. L'archive est fournie telle quelle, sans modification.

## Contexte

Projet réalisé dans le cadre de ma formation (administration systèmes et réseaux) pour automatiser une tâche répétitive en PowerShell.
