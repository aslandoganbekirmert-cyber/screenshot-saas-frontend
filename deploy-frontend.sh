#!/bin/bash

# Screenshot SaaS Frontend - Otomatik GitHub Deploy Script
# Bu script'i çalıştırarak frontend'i GitHub'a push edebilirsiniz

set -e

echo "🚀 Screenshot SaaS Frontend - GitHub Deploy"
echo "=========================================="
echo ""

# Renk kodları
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# GitHub kullanıcı adı iste
echo -e "${BLUE}GitHub kullanıcı adınızı girin:${NC}"
read -p "Username: " GITHUB_USER

if [ -z "$GITHUB_USER" ]; then
    echo "❌ GitHub kullanıcı adı boş olamaz!"
    exit 1
fi

# Repository adı
REPO_NAME="screenshot-saas-frontend"
REPO_URL="https://github.com/$GITHUB_USER/$REPO_NAME.git"

echo ""
echo -e "${YELLOW}ℹ️  GitHub'da şu repository'yi oluşturun:${NC}"
echo "   https://github.com/new"
echo "   Repository name: $REPO_NAME"
echo "   Public veya Private (tercihinize göre)"
echo ""
read -p "Repository'yi oluşturdunuz mu? (y/n): " CONFIRM

if [ "$CONFIRM" != "y" ]; then
    echo "❌ İşlem iptal edildi"
    exit 1
fi

echo ""
echo -e "${BLUE}📦 Git repository başlatılıyor...${NC}"

# Git init (eğer yoksa)
if [ ! -d ".git" ]; then
    git init
    echo "✅ Git repository başlatıldı"
else
    echo "ℹ️  Git repository zaten mevcut"
fi

# .gitignore kontrolü
if [ ! -f ".gitignore" ]; then
    echo "⚠️  .gitignore bulunamadı!"
    exit 1
fi

echo ""
echo -e "${BLUE}📝 Dosyalar staging'e ekleniyor...${NC}"
git add .

echo ""
echo -e "${BLUE}💾 Commit oluşturuluyor...${NC}"
git commit -m "Ready for Cloudflare Pages deployment

- Modern React + Vite frontend
- Tailwind CSS styling
- Supabase authentication
- Screenshot management UI
- Responsive design

🚀 Ready to deploy to Cloudflare Pages"

echo "✅ Commit oluşturuldu"

echo ""
echo -e "${BLUE}🌿 Branch ayarlanıyor...${NC}"
git branch -M main

echo ""
echo -e "${BLUE}🔗 Remote repository ekleniyor...${NC}"
git remote remove origin 2>/dev/null || true
git remote add origin "$REPO_URL"
echo "✅ Remote eklendi: $REPO_URL"

echo ""
echo -e "${BLUE}📤 GitHub'a push ediliyor...${NC}"
git push -u origin main

echo ""
echo -e "${GREEN}✅ Frontend başarıyla GitHub'a push edildi!${NC}"
echo ""
echo "=========================================="
echo -e "${YELLOW}📋 Sıradaki Adımlar:${NC}"
echo ""
echo "1. Cloudflare Pages'e git:"
echo "   https://dash.cloudflare.com/pages"
echo ""
echo "2. 'Create a project' > 'Connect to Git'"
echo ""
echo "3. Repository seçin: $REPO_NAME"
echo ""
echo "4. Build settings:"
echo "   - Framework: Vite"
echo "   - Build command: npm run build"
echo "   - Output: dist"
echo ""
echo "5. Environment variables ekleyin:"
echo "   VITE_BACKEND_URL=https://your-backend.railway.app"
echo "   VITE_SUPABASE_URL=https://zknmizsvqnzameeycqjf.supabase.co"
echo "   VITE_SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inprbm1penN2cW56YW1lZXljcWpmIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjE0MTM4MTQsImV4cCI6MjA3Njk4OTgxNH0.zGQoPjLoYYlYfhQNvfiYs4PteXclg72xrPdyWR7pfZE"
echo ""
echo "6. 'Save and Deploy' butonuna tıklayın!"
echo ""
echo "=========================================="
