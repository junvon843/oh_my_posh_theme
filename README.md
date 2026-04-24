# 🎀 Cinnamon Love — Oh My Posh 主题

> 一个充满爱心的 Oh My Posh 主题，**每次敲回车都会随机切换可爱图标**，并完美支持 Conda 环境显示。

---

## ✨ 效果预览

每次执行命令后，prompt 的图标都会随机变换：

```
 🦄 💌 冯忠俊@johnvon  ♎  project  🦚 (base)  🌸 main  🎵  🤯 
```

再敲一下回车：

```
 🍰 💘 冯忠俊@johnvon  ♌  project  🦜 (base)  🍀 main  🎸  😈 
```

### 各位置图标说明

| 位置 | 池子类型 | 特点 |
|------|---------|------|
| 最左侧装饰 | 🐱🐶🐰🦊 萌物池 | 30个通用可爱图标随机 |
| 用户@主机 | 💌💘💝💖 爱心池 | 11个爱心系列随机 |
| 路径 | ♈♉♊♋ 星座池 | 13个星座随机 |
| Conda/venv | 🦄🐼🦥🦦 动物池 | 7个动物随机，**仅激活环境时显示** |
| Git 分支 | 🌸🌺🍀🌷 自然池 | 15个自然/梦幻随机 |
| Spotify | 🎵🎶🎸🎹 音乐池 | 11个音乐相关随机 |
| 状态码 | 成功🤯 / 失败😤😡😠🤬😈👿💀☠ | 成功固定🤯，失败从8个愤怒表情随机，**错误时背景变红** |

---

## 📦 文件说明

| 文件 | 作用 |
|------|------|
| `cinnamon-love.omp.json` | Oh My Posh 主题配置文件 |
| `theme.ps1` | PowerShell 配置脚本（含 Conda Hook + 随机图标逻辑） |
| `cinnamon-love-填表模板.md` | 图标自定义填表模板，按需修改 |

---

## 🚀 快速安装

### 1. 前置要求

- [Oh My Posh](https://ohmyposh.dev/) 已安装
- [Nerd Font](https://www.nerdfonts.com/) 字体（推荐 `CaskaydiaCove NFM`）
- Windows Terminal 或 VS Code 终端
- PowerShell 7+
- Conda（可选，如不需要 Conda 显示可删除相关代码）

### 2. 放置主题文件

将 `cinnamon-love.omp.json` 复制到你的 Oh My Posh 主题目录：

```powershell
# 默认位置
$env:USERPROFILE\Documents\PowerShell\omp-themes\
```

### 3. 引用配置到 Profile

将 `theme.ps1` 的内容**追加或引用**到你的 PowerShell 7 Profile 中。

**方式 A：直接追加**

```powershell
notepad $PROFILE
# 将 theme.ps1 的全部内容粘贴进去
```

**方式 B：模块化引用（推荐）**

```powershell
# 在 $PROFILE 中添加一行：
. "C:\Path\To\theme.ps1"
```

### 4. 生效

**关闭当前终端，新开一个 PowerShell 7 窗口**。

> ⚠️ 注意：`. $PROFILE` 重载通常不行，因为 Oh My Posh 的 prompt 函数需要全新初始化。

---

## 🐍 Conda 环境显示

本主题解决了 Oh My Posh **不显示 Conda 环境**的常见问题：

```powershell
conda activate base
```

显示效果：

```
🦚 (base)
```

原理：`theme.ps1` 中已内置 Conda PowerShell Hook，确保 `CONDA_DEFAULT_ENV` 环境变量被正确设置。

---

## 🎨 自定义图标池

编辑 `theme.ps1` 中的数组即可更换图标：

```powershell
$global:RandomIcons   = @("🐱","🐶","🐰", ...)   # 最左侧萌物池
$global:SessionIcons  = @("💌","💘","💝", ...)   # 用户名池
$global:PathIcons     = @("♈","♉","♊", ...)      # 路径池
$global:CondaIcons    = @("🦄","🐼","🦥", ...)     # Conda池
$global:GitIcons      = @("🌸","🌺","🍀", ...)     # Git池
$global:SpotifyIcons  = @("🎵","🎶","🎸", ...)     # 音乐池
$global:FailIcons     = @("😤","😡","😠", ...)      # 失败池
```

加 100 个也能随机抽，数量不限。

---

## 🔧 技术细节

### 随机图标实现原理

PowerShell 侧在 `prompt` 函数中预先生成随机图标并存入环境变量：

```powershell
$function:prompt = {
    $env:POSH_RANDOM_ICON = $global:RandomIcons | Get-Random
    # ... 其他池子同理
    & $global:_ompOriginalPrompt
}
```

Oh My Posh 侧通过 `{{ .Env.XXX }}` 读取：

```json
{
    "type": "text",
    "template": " {{ .Env.POSH_RANDOM_ICON }} "
}
```

### 成功/失败状态

```json
"template": " {{ if gt .Code 0 }}{{ .Env.POSH_STATUS_FAIL_ICON }}{{ else }}🤯{{ end }} "
```

- `Code = 0` → 固定显示 🤯
- `Code > 0` → 从失败池随机抽取，背景色变为 `#f1184c`（亮红）

---

## 📝 填表定制

如果想让作者帮你改，直接填 `cinnamon-love-填表模板.md`，发回即可一键生成配置。

---

## ⚠️ 已知注意事项

1. **必须新开终端**：修改后不能 `. $PROFILE` 重载，必须关闭标签页重新打开
2. **字体要求**：需要支持 Emoji 的 Nerd Font，否则图标显示为方框
3. **Conda 路径**：`theme.ps1` 中的 Conda 路径是 `D:\forsoft\anaconda`，请根据你的实际安装路径修改
4. **缓存问题**：如果切换主题后未生效，尝试清理 Oh My Posh 缓存：
   ```powershell
   Remove-Item "$env:LOCALAPPDATA\oh-my-posh\omp.cache" -Force
   Remove-Item "$env:LOCALAPPDATA\oh-my-posh\pwsh.*.omp.cache" -Force
   ```

---

## 📄 License

MIT — 随意使用、修改、分享。

---

> Made with 💕 by 冯忠俊
