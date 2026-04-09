#!/bin/bash
# GitHub 仓库创建和部署脚本
# 使用方法：在终端运行 ./deploy-to-github.sh

echo "🚀 开始部署猜数字游戏到 GitHub Pages..."
echo ""

# 检查是否有 GitHub token
if [ -z "$GITHUB_TOKEN" ]; then
    echo "⚠️ 需要 GitHub Token 来自动部署"
    echo ""
    echo "请按以下步骤操作："
    echo "1. 访问 https://github.com/settings/tokens"
    echo "2. 点击 'Generate new token (classic)'"
    echo "3. 勾选 'repo' 权限"
    echo "4. 生成后复制 token"
    echo "5. 设置环境变量：export GITHUB_TOKEN='你的token'"
    echo ""
    echo "或者手动部署："
    echo "1. 在 GitHub 创建新仓库，命名为 'guessing-game'"
    echo "2. 在本地项目目录运行："
    echo "   git remote add origin https://github.com/dongbaoping/guessing-game.git"
    echo "   git push -u origin master"
    echo "3. 在仓库设置里开启 GitHub Pages（选择 master 分支）"
    exit 1
fi

# 创建仓库
echo "📦 创建 GitHub 仓库..."
curl -H "Authorization: token $GITHUB_TOKEN" \
  -H "Accept: application/vnd.github.v3+json" \
  https://api.github.com/user/repos \
  -d '{"name":"guessing-game","description":"A fun number guessing game","private":false}'

# 添加远程仓库
git remote add origin https://github.com/dongbaoping/guessing-game.git 2>/dev/null || true

# 推送代码
echo "📤 上传代码..."
git push -u origin master || git push -u origin main

# 启用 GitHub Pages
echo "🌐 启用 GitHub Pages..."
curl -H "Authorization: token $GITHUB_TOKEN" \
  -H "Accept: application/vnd.github.v3+json" \
  https://api.github.com/repos/dongbaoping/guessing-game/pages \
  -d '{"source":{"branch":"master","path":"/"}}'

echo ""
echo "✅ 部署完成！"
echo "🎮 游戏链接：https://dongbaoping.github.io/guessing-game"
echo ""
echo "⏳ 注意：GitHub Pages 可能需要几分钟才能生效"
