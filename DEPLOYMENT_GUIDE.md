# 🚀 Screenshot SaaS Deployment Guide

## 📋 Overview

Bu guide, Screenshot SaaS uygulamasını Cloudflare Pages (Frontend) ve Railway/Render (Backend) üzerinde deploy etmenizi sağlar.

---

## 🎨 Frontend Deployment (Cloudflare Pages)

### 1. GitHub Repository Oluşturun

```bash
cd /Users/bma/screenshot-saas-frontend
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/KULLANICI_ADINIZ/screenshot-saas-frontend.git
git push -u origin main
```

### 2. Cloudflare Pages'e Deploy Edin

**Adımlar:**
1. https://dash.cloudflare.com/pages adresine gidin
2. **"Create a project"** butonuna tıklayın
3. **"Connect to Git"** seçin
4. GitHub repository'nizi seçin: `screenshot-saas-frontend`
5. **Build settings:**
   - **Framework preset:** Vite
   - **Build command:** `npm run build`
   - **Build output directory:** `dist`
6. **Environment variables (Production):**
   ```
   VITE_SUPABASE_URL=https://zknmizsvqnzameeycqjf.supabase.co
   VITE_SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inprbm1penN2cW56YW1lZXljcWpmIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjE0MTM4MTQsImV4cCI6MjA3Njk4OTgxNH0.zGQoPjLoYYlYfhQNvfiYs4PteXclg72xrPdyWR7pfZE
   VITE_BACKEND_URL=https://your-backend-url.railway.app
   ```
7. **"Save and Deploy"** butonuna tıklayın

### 3. Frontend Kodunu Güncelle

Backend URL'yi environment variable'dan alsın:

```bash
# src/components/Dashboard.jsx ve NewScreenshot.jsx
# Şu satırı değiştir:
const BACKEND_URL = import.meta.env.VITE_BACKEND_URL || 'http://localhost:3000';
```

---

## 🔧 Backend Deployment (Railway veya Render)

### Seçenek 1: Railway (Önerilen - Kolay)

#### 1. GitHub Repository Oluşturun

```bash
cd /Users/bma/screenshot-saas-backend
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/KULLANICI_ADINIZ/screenshot-saas-backend.git
git push -u origin main
```

#### 2. Railway'e Deploy Edin

**Adımlar:**
1. https://railway.app/ adresine gidin
2. **"Start a New Project"** → **"Deploy from GitHub repo"**
3. `screenshot-saas-backend` repository'sini seçin
4. **Environment Variables:**
   ```
   PORT=3000
   SUPABASE_URL=https://zknmizsvqnzameeycqjf.supabase.co
   SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inprbm1penN2cW56YW1lZXljcWpmIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjE0MTM4MTQsImV4cCI6MjA3Njk4OTgxNH0.zGQoPjLoYYlYfhQNvfiYs4PteXclg72xrPdyWR7pfZE
   SUPABASE_SERVICE_ROLE_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inprbm1penN2cW56YW1lZXljcWpmIiwicm9sZSI6InNlcnZpY2Vfcm9sZSIsImlhdCI6MTc2MTQxMzgxNCwiZXhwIjoyMDc2OTg5ODE0fQ.hi91iZgAKMFX2i40WtyyIefd5Bf0GaYVb7jzX4S1A_g
   ```
5. **Deploy** butonuna tıklayın
6. Domain URL'yi kopyalayın (örn: `https://screenshot-saas-backend-production.up.railway.app`)

### Seçenek 2: Render

**Adımlar:**
1. https://render.com/ adresine gidin
2. **"New +"** → **"Web Service"**
3. GitHub repository'nizi bağlayın
4. **Settings:**
   - **Name:** screenshot-saas-backend
   - **Environment:** Node
   - **Build Command:** `npm install`
   - **Start Command:** `npm start`
5. **Environment Variables:** (Yukarıdaki ile aynı)
6. **Create Web Service**

---

## 🔄 Frontend'i Backend URL ile Güncelle

### 1. Environment Variable Ekle

`src/config.js` dosyası oluşturun:

```javascript
export const API_URL = import.meta.env.VITE_BACKEND_URL || 'http://localhost:3000';
```

### 2. Componentleri Güncelle

```javascript
// src/components/Dashboard.jsx
import { API_URL } from '../config';

const response = await fetch(`${API_URL}/api/screenshots`, {
  // ...
});
```

### 3. Git Push

```bash
git add .
git commit -m "Add production backend URL"
git push
```

Cloudflare Pages otomatik olarak yeniden deploy edecek!

---

## ✅ Deployment Checklist

- [ ] Supabase database ve storage hazır
- [ ] Frontend GitHub'a push edildi
- [ ] Backend GitHub'a push edildi
- [ ] Railway/Render'da backend deploy edildi
- [ ] Backend URL alındı
- [ ] Frontend environment variables güncellendi
- [ ] Frontend yeniden deploy edildi
- [ ] Test: Production URL'de login/signup çalışıyor
- [ ] Test: Screenshot oluşturma çalışıyor

---

## 🌐 Production URLs

Frontend: `https://screenshot-saas.pages.dev`
Backend: `https://your-backend.railway.app`

---

## 🐛 Troubleshooting

### CORS Hatası
Backend'de CORS ayarlarını kontrol edin:
```javascript
app.use(cors({
  origin: ['https://screenshot-saas.pages.dev', 'http://localhost:5173']
}));
```

### Environment Variables Yüklenmedi
- Cloudflare Pages: Settings → Environment variables
- Railway: Variables sekmesi

### Puppeteer Çalışmıyor
Railway'de Puppeteer otomatik çalışır. Render'da Dockerfile gerekebilir.

---

## 📊 Monitoring

- **Railway:** Built-in metrics ve logs
- **Cloudflare:** Analytics dashboard
- **Supabase:** Database ve Storage metrics

Başarılar! 🚀
