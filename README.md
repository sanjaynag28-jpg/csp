# 🛡️ CSP Automation Helper (v0.2.18)
### DigiPay Web (`digipayweb.csccloud.in`) एवं DigiPay Lite (`digipaylite.in`)

---

## 📥 डाउनलोड लिंक (1-Click Download)

👉 **[यहाँ क्लिक करके Extension ZIP फ़ाइल डाउनलोड करें](https://github.com/sanjaynag28-jpg/csp/raw/main/CSP-Automation-Latest.zip)**  
*(फ़ाइल का नाम: `CSP-Automation-Latest.zip` — इसके अंदर सभी फ़ाइलें और गाइड शामिल हैं)*

---

## 🔑 Access Key

> **Access Key:** `TEST123`  
> *(DigiPay खोलकर यह Key डालें और "✓ Verify" दबाएँ — एक्सटेंशन तुरंत शुरू हो जाएगा)*

---

## 📖 आसान इंस्टॉलेशन गाइड (सिर्फ़ 1 बार करना है)

### चरण 1: फ़ाइल अनज़िप (Extract) करें
1. ऊपर दिए गए लिंक से **`CSP-Automation-Latest.zip`** डाउनलोड करें।
2. डाउनलोड हुई ZIP फ़ाइल पर राइट-क्लिक करके **"Extract All..."** (अनज़िप) करें।
3. इसे अपने कंप्यूटर के किसी सुरक्षित फ़ोल्डर में रखें (जैसे `D:\CSP-Automation` या `C:\CSP-Automation`)।  
   *(⚠️ ध्यान दें: इस फ़ोल्डर को बाद में कभी डिलीट या रीनेम न करें)*

### चरण 2: Chrome में Extension लोड करें
1. Google Chrome खोलें और एड्रेस बार में यह लिखकर Enter दबाएँ:  
   `chrome://extensions`
2. ऊपर दाएँ कोने में **Developer mode** का बटन **ON (चालू)** करें।
3. ऊपर बाएँ कोने में **"Load unpacked"** बटन दबाएँ।
4. अपना Extract किया हुआ फ़ोल्डर (`D:\CSP-Automation`) चुनें और **Select Folder** दबाएँ।  
   *(Chrome में CSP Automation Helper जुड़ जाएगा)*

### चरण 3: DigiPay खोलें और Key वेरिफाई करें
1. **DigiPay Web** या **DigiPay Lite** में लॉगिन करें।
2. नीचे स्क्रीन पर एक्सटेंशन की पट्टी दिखेगी।
3. वहाँ Access Key बॉक्स में Key डालें: **`TEST123`** (या Admin से मिली व्यक्तिगत Key)।
4. **"✓ Verify"** बटन दबाएँ — एक्सटेंशन तुरंत सक्रिय हो जाएगा!

---

## ⚠️ Chrome / Windows "Virus" चेतावनी (ज़रूरी जानकारी)

- पुरानी ZIP में `Setup-AutoUpdate.bat`, `Update.ps1` और `AutoUpdateSilent.vbs` जैसी स्क्रिप्ट थीं। Windows Defender उन्हें गलती से **Trojan:Script/Ulthar.A!ml** समझकर डिलीट कर देता था।
- **v0.2.16 से वो पुरानी VBS/PowerShell स्क्रिप्ट हटा दी गई हैं।**
- v0.2.18 में Auto-Update के लिए 3 सुरक्षित `.cmd` फ़ाइलें हैं — `Setup-AutoUpdate.cmd`, `AutoUpdate.cmd` और `Remove-AutoUpdate.cmd`। ये सिर्फ़ Windows के built-in `curl` और `tar` इस्तेमाल करती हैं (कोई VBS/PowerShell नहीं) और ग्राहक का डेटा नहीं छूतीं।
- अगर Chrome/Defender "This file may be dangerous" दिखाए, तो **Keep / Allow** करें।

---

## 🔄 ऑटो-अपडेट (एक बार सेट करें)

अब हर बार नया ZIP डाउनलोड करने की ज़रूरत नहीं — बस **एक बार** यह करें:

1. ऊपर वाला ZIP डाउनलोड करके **उसी फ़ोल्डर** में Extract करें जहाँ एक्सटेंशन लगा है (`manifest.json` जिस फ़ोल्डर में है)।
2. उसी फ़ोल्डर में **`Setup-AutoUpdate.cmd`** पर Right-Click → **Run as administrator** करें।
   - Admin के बिना भी चलेगा, लेकिन हर 15 मिनट में एक छोटी black window flash हो सकती है।
3. बस! अब हर **15 मिनट** में नया वर्ज़न अपने आप download/extract होगा और Extension अपने आप Reload हो जाएगा (v0.2.16+ में 30 सेकंड के अंदर; बहुत पुराने वर्ज़न में अगली बार Chrome खोलने पर)।

- **पुराने वर्ज़न (v0.2.16 या पहले) वाले PC** को यह setup सिर्फ़ **एक बार** करना होगा। इसके बाद सभी future updates automatic हैं।
- Auto-update बंद करना हो तो **`Remove-AutoUpdate.cmd`** चलाएँ।
- Auto-update सेट नहीं करना? तो पुराना तरीका: नई ZIP डाउनलोड करें → उसी फ़ोल्डर में Extract करें → `chrome://extensions` में **Reload (↻)** दबाएँ। Key और सेटिंग्स सुरक्षित रहती हैं।
- अगर `Setup-AutoUpdate.cmd` चलाने पर Windows SmartScreen warning दे, तो **More info → Run anyway** दबाएँ। यह फ़ाइल सिर्फ़ GitHub से नया वर्ज़न डाउनलोड करके उसी फ़ोल्डर में रखती है।

---

## 🌐 इंटरनेट और लाइसेंस (ज़रूरी)

- Extension हर **5 मिनट** में GitHub से `config.json` जाँचता है। इसलिए Key की **expiry/block/notice** में बदलाव अपने आप 5 मिनट में लागू हो जाता है।
- **बिना इंटरनेट Extension अधिकतम 3 दिन तक चलता है।** लगातार 3 दिन तक इंटरनेट/सर्वर न मिलने पर Extension अपने आप **बंद (lock)** हो जाएगा।
- इसलिए कम से कम **हर 3 दिन में एक बार** इंटरनेट से जुड़ना ज़रूरी है। इंटरनेट वापस आने पर Extension अपने आप चालू हो जाएगा (या "✓ Verify" दबाएँ)।

---

## ⌨️ कीबोर्ड शॉर्टकट (Keyboard Shortcuts)

| शॉर्टकट | कार्य |
|---|---|
| `Alt + 1` | **Balance Enquiry** टैब खोलें |
| `Alt + 2` | **Cash Withdrawal** टैब खोलें |
| `Alt + Shift + P` | एक्सटेंशन पट्टी/पैनल दिखाएँ या छुपाएँ |

---

## 🔒 गोपनीयता और सुरक्षा (Privacy Guarantee)
- ग्राहक का मोबाइल नंबर, आधार नंबर या बैंक डेटा **किसी भी बाहरी सर्वर पर नहीं जाता**।
- सारा डेटा सिर्फ़ आपके अपने कंप्यूटर के Chrome की सुरक्षित अस्थायी मेमोरी में रहता है।

---

## 📞 सहायता और सपोर्ट
किसी भी तकनीकी सहायता या अपनी पर्सनल Access Key के लिए Admin से संपर्क करें।
