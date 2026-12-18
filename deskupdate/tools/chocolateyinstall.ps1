$ErrorActionPreference = 'Stop';
$url = 'https://webdownloads2.ts.fujitsu.com/download/FileDownload/fileDownload.aspx?SoftwareGUID=B4A2FE39-A409-43E5-A82D-9582F4C497CE&FileFolder=Downloadfiles&FileTypeExtension=EXE&FileNameClient=DeskUpdateSetup_5020081_1321272.exe'
$checksum = '54432C486601F47E839BE47C2524F04E59F2E70F2D40BBBB36C92567015E628A'

$packageArgs     = @{
  packageName    = $env:ChocolateyPackageName
  softwareName   = 'deskupdate*'
  unzipLocation  = $env:TEMP
  fileType       = 'exe'
  url            = $url
  checksum       = $checksum
  checksumType   = 'sha256'
  silentArgs     = "/VERYSILENT"
  validExitCodes = @(0, 3010, 1641)
}
Install-ChocolateyPackage @packageArgs
