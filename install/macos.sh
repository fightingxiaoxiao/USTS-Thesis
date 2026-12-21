#!/bin/bash
# 仅供首次安装。已装过 TeX 时不覆盖原有配置。
set -euo pipefail
if command -v xelatex >/dev/null || [[ -x /Library/TeX/texbin/xelatex ]]; then
  echo '已找到 XeLaTeX，跳过安装。请按第 1 章检查三条版本命令。'
  exit 0
fi

mirror=https://mirrors.tuna.tsinghua.edu.cn/CTAN/systems/mac/mactex
tmpdir=$(mktemp -d)
trap 'rm -rf -- "$tmpdir"' EXIT
cd "$tmpdir"
echo '正在从清华大学 TUNA 镜像下载完整 MacTeX，请保持网络连接。'
curl -fSL --proto '=https' --retry 3 -o MacTeX.pkg "$mirror/MacTeX.pkg"
curl -fsSL --proto '=https' --retry 3 -o MacTeX.pkg.sha512 "$mirror/MacTeX.pkg.sha512"
read -r expected rest < MacTeX.pkg.sha512
actual=$(shasum -a 512 MacTeX.pkg)
if [[ "$expected" != "${actual%% *}" ]]; then
  echo '安装包校验失败，已停止。请稍后重试。' >&2
  exit 1
fi
/usr/sbin/pkgutil --check-signature MacTeX.pkg
echo '请核对安装包签名，再输入 Mac 管理员密码。输入时不会显示字符。'
sudo /usr/sbin/installer -pkg "$tmpdir/MacTeX.pkg" -target /
echo '请重新打开终端，按第 1 章检查三个版本号。'
