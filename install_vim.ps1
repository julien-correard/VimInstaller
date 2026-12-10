#v0.2

$VimHash = "89EECACFC4F72DC98A6FDCF8A4B46A14FF5B6F8A61D935E07BB228EF5D0D0463"
$NomArchive = "gvim_9.2.1479_x64_signed.zip"
$RepertoireInstallation = "C:\Program Files"
$CheminInstallation = "\Vim\Vim92"
$RepertoireVim = Join-Path -Path $RepertoireInstallation -ChildPath $CheminInstallation


echo "Vérification de l'archive d'installation"

$FileHash = (Get-FileHash $NomArchive -Algorithm SHA256).Hash

if ($FileHash -ceq $VimHash){
echo "Archive correcte"
}
else {
echo "$NomArchive est corrompue, installation annulée"
exit 1
}


#Dézippage du fichier

echo "Début du dézippage"

Expand-Archive -Path $NomArchive -DestinationPath $RepertoireInstallation

echo "Dézippage effectué"

#Ajout de Vim au Path

echo "Ajout au Path"

$UserPath = [Environment]::GetEnvironmentVariable("Path", "User")

[Environment]::SetEnvironmentVariable(
    "Path",
    "$UserPath;$RepertoireVim",
    "User"
)

echo "Path ajouté"
