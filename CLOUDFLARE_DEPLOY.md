# ☁️ Cloudflare Pages ile Hızlı Deploy

## 🚀 3 Adımda Deploy!

### 1️⃣ GitHub'a Push Edin

```bash
cd /Users/bma/screenshot-saas-frontend

# Git init (ilk kez ise)
git init
git add .
git commit -m "Ready for production"
git branch -M main

# GitHub'da yeni repo oluşturun: screenshot-saas-frontend
git remote add origin https://github.com/KULLANICI_ADINIZ/screenshot-saas-frontend.git
git push -u origin main
```

### 2️⃣ Cloudflare Pages'e Deploy

1. **https://dash.cloudflare.com/pages** adresine gidin
2. **"Create a project"** → **"Connect to Git"**
3. Repository seçin: `screenshot-saas-frontend`
4. **Build settings:**
   - Framework preset: **Vite**
   - Build command: `npm run build`
   - Build output: `dist`

5. **Environment variables ekleyin:**

```env
VITE_BACKEND_URL=https://your-backend.railway.app
VITE_SUPABASE_URL=https://zknmizsvqnzameeycqjf.supabase.co
VITE_SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inprbm1penN2cW56YW1lZXljcWpmIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjE0MTM4MTQsImV4cCI6MjA3Njk4OTgxNH0.zGQoPjLoYYlYfhQNvfiYs4PteXclg72xrPdyWR7pfZE
```

6. **Save and Deploy!**

### 3️⃣ Backend URL'yi Güncelleyin

Backend deploy edildikten sonra frontend'i güncelleyin:

1. Cloudflare Pages → Settings → Environment variables
2. `VITE_BACKEND_URL` değerini güncelleyin
3. Redeploy (otomatik veya manual)

---

## 📝 Notlar

- **Frontend URL:** `https://screenshot-saas-xxx.pages.dev`
- **Custom domain:** Cloudflare Pages settings'den ekleyebilirsiniz
- **Auto deploy:** Her git push otomatik deploy tetikler
- **Preview deploys:** Her PR için otomatik preview

---

## ✅ Test Checklist

- [ ] Frontend deploy edildi
- [ ] Backend URL eklendi
- [ ] Login/Signup çalışıyor
- [ ] Screenshot oluşturma çalışıyor
- [ ] Dashboard screenshot'ları gösteriyor

Başarılar! 🎉
