# NETAM FILMS PRODUCTION – सेटअप (आसान हिंदी)

## 1. Supabase
1. supabase.com पर free account बनाएं → **New Project**।
2. **SQL Editor** खोलें → `schema.sql` की पूरी फ़ाइल paste करके **Run** दबाएं।
3. **Authentication → Users → Add user**: अपना Email और Password डालें (यही Admin है)।
4. **Authentication → Providers → Email** में **"Allow new users to sign up" बंद (OFF)** करें, ताकि कोई और Admin न बन सके।
5. **Project Settings → API** से `Project URL` और `anon public key` कॉपी करें। (service_role key कभी इस्तेमाल न करें।)

## 2. config.js
`config.js` खोलकर `YOUR_SUPABASE_URL` और `YOUR_ANON_KEY` की जगह अपनी values डालें।

## 3. Logo और Icon
अपना logo `icon-192.png` (192x192) और `icon-512.png` (512x512) नाम से इसी folder में रखें।

## 4. Netlify पर Deploy
1. app.netlify.com → **Add new site → Deploy manually**।
2. `netam` folder को drag & drop करें।
3. Link मिलने के बाद Android Chrome में खोलें → ⋮ menu → **Add to Home screen** (PWA install)।

## 5. उपयोग
- Admin: Home → Admin Login → Clients → New Client → Gallery → फोटो/वीडियो Upload (folder चुनकर)।
- **Share Link** दबाकर client को gallery link भेजें। हर client का link अलग और unique होता है।
- Booking आने पर customer के पास WhatsApp (8817578863) पर details भेजने का बटन आता है।
