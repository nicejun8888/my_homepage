# GitHub CLI로 새 원격 저장소를 만들고 이 레포를 푸시합니다.
# 한 번만: gh auth login
# 실행 (저장소 루트에서): pwsh -File .\tools\setup-github-remote.ps1
# 선택 매개변수: -RepoName "내-저장소-이름" -Private

param(
  [string]$RepoName = "company-landing-mvp",
  [switch]$Private
)

$ErrorActionPreference = "Stop"
Set-StrictMode -Version Latest

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
  Write-Error "GitHub CLI(gh)가 없습니다. https://cli.github.com/ 에서 설치하세요."
  exit 1
}

$remoteUrl = git remote get-url origin 2>$null
if ($LASTEXITCODE -eq 0) {
  Write-Host "이미 origin 원격이 있습니다: $remoteUrl"
  Write-Host "푸시만 하려면: git push -u origin main"
  exit 0
}

Write-Host "저장소 생성 후 푸시합니다 (공개: $(-not $Private))..."
$visibility = if ($Private) { "--private" } else { "--public" }

gh repo create $RepoName `
  --source=. `
  --remote=origin `
  --push `
  @($visibility)
