# ============================================
# Conda PowerShell Hook
# ============================================

$Env:CONDA_EXE = "D:\forsoft\anaconda\Scripts\conda.exe"
$Env:_CONDA_EXE = "D:\forsoft\anaconda\Scripts\conda.exe"
$Env:_CE_M = $null
$Env:_CE_CONDA = $null
$Env:CONDA_PYTHON_EXE = "D:\forsoft\anaconda\python.exe"
$Env:_CONDA_ROOT = "D:\forsoft\anaconda"
Import-Module "$Env:_CONDA_ROOT\shell\condabin\Conda.psm1" -ArgumentList @{ChangePs1 = $True}

# ============================================
# Oh My Posh Theme
# ============================================

$ompExe = "$env:LOCALAPPDATA\Programs\oh-my-posh\oh-my-posh.exe"
$ompThemesDir = "$env:USERPROFILE\Documents\PowerShell\omp-themes"
$env:PATH = "$env:LOCALAPPDATA\Programs\oh-my-posh;$env:PATH"

# ====== Theme Selection ======
        # Minimal modern
$ompTheme = "$ompThemesDir\cinnamon-love.omp.json"

# =============================

# ---- 随机图标池 ----
$global:RandomIcons = @("🐱","🐶","🐰","🦊","🐼","🐨","🐷","🐹","🐻","🐸","🐙","🐳","🐧","🦉","🐤","🦩","🐝","🦋","🍓","🍑","🍰","🧁","🍦","🍩","🧋","🎀","✨","🌸","🍀","🦄")
$global:SessionIcons = @("💌","💘","💝","💖","💗","💓","💞","💕","💟","❣","💔")
$global:PathIcons = @("♈","♉","♊","♋","♌","♍","♎","♏","♐","♑","♒","♓","⛎")
$global:CondaIcons = @("🦄","🐼","🦥","🦦","🐧","🦚","🦜")
$global:GitIcons = @("🌸","🌺","🍀","🌷","🌹","🌻","🌼","🌵","✨","💫","🌙","☁️","🌈","🦋","🍃")
$global:SpotifyIcons = @("🎵","🎶","🎸","🎹","🎧","🎤","🎼","🥁","🎺","🎻","🎷")
$global:FailIcons = @("😤","😡","😠","🤬","😈","👿","💀","☠")

$initOutput = & "$ompExe" init pwsh --config "$ompTheme" 2>$null

if ($initOutput -match 'POSH_SESSION_ID = "([^"]+)"') {
    $env:POSH_SESSION_ID = $Matches[1]
}

if ($initOutput -match "init\.(\d+)\.ps1") {
    $initFile = "$env:LOCALAPPDATA\oh-my-posh\init.$($Matches[1]).ps1"
    if (Test-Path $initFile) {
        & $initFile
        $global:_ompExecutable = $ompExe
    }
}

# 每次显示 prompt 前随机抽图标
$global:_ompOriginalPrompt = $function:prompt
$function:prompt = {
    $env:POSH_RANDOM_ICON = $global:RandomIcons | Get-Random
    $env:POSH_SESSION_ICON = $global:SessionIcons | Get-Random
    $env:POSH_PATH_ICON = $global:PathIcons | Get-Random
    $env:POSH_CONDA_ICON = $global:CondaIcons | Get-Random
    $env:POSH_GIT_ICON = $global:GitIcons | Get-Random
    $env:POSH_SPOTIFY_ICON = $global:SpotifyIcons | Get-Random
    $env:POSH_STATUS_FAIL_ICON = $global:FailIcons | Get-Random
    & $global:_ompOriginalPrompt
}
