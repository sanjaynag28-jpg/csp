# 🛡️ CSP Automation Helper (v0.2.18)
### DigiPay Web (`digipayweb.csccloud.in`) एवं DigiPay Lite (`digipaylite.in`)

---

## 📥 डाउनलोड (1-Click Setup)

👉 **[⚡ एक-क्लिक Setup Wizard डाउनलोड करें (`CSP-Setup.cmd`)](https://github.com/sanjaynag28-jpg/csp/releases/download/setup/CSP-Setup.cmd)**

- फ़ाइल डाउनलोड करके **Double-Click** करें — विज़ार्ड खुद latest वर्ज़न `C:\Users\<आपका नाम>\CSP-Automation` में इंस्टॉल कर देगा, Auto-Update चालू कर देगा और Chrome का extensions पेज खोल देगा।
- अगर एक्सटेंशन पहले से लगा है, तो विज़ार्ड उसी पुराने फ़ोल्डर को ढूँढकर **in-place update** करता है — आपकी Key और सेटिंग्स सुरक्षित रहती हैं।

*(वैकल्पिक मैन्युअल तरीका: [CSP-Automation-Latest.zip](https://github.com/sanjaynag28-jpg/csp/raw/main/CSP-Automation-Latest.zip) डाउनलोड करके Extract करें — अंदर सभी फ़ाइलें और गाइड शामिल हैं)*

---

## 🔑 Access Key

> **Access Key:** `TEST123`  
> *(DigiPay खोलकर यह Key डालें और "✓ Verify" दबाएँ — एक्सटेंशन तुरंत शुरू हो जाएगा)*

---

## 📖 आसान इंस्टॉलेशन गाइड (सिर्फ़ 1 बार करना है)

### चरण 1: Setup Wizard चलाएँ (अपने आप इंस्टॉल)
1. ऊपर दिए लिंक से **`CSP-Setup.cmd`** डाउनलोड करें।
2. फ़ाइल पर **Double-Click** करें। (Windows SmartScreen warning आए तो **More info → Run anyway** दबाएँ।)
3. विज़ार्ड खुद 6 स्टेप में सब करेगा — latest वर्ज़न डाउनलोड, इंस्टॉल, Auto-Update ON।
4. इंस्टॉल फ़ोल्डर: `C:\Users\<आपका नाम>\CSP-Automation`  
   *(⚠️ ध्यान दें: इस फ़ोल्डर को बाद में कभी डिलीट या रीनेम न करें — Auto-Update इसी को अपडेट करता है)*

### चरण 2: Chrome में Extension लोड करें (सिर्फ़ नई इंस्टॉल पर, एक बार)
1. विज़ार्ड खुद Chrome में `chrome://extensions` खोल देता है (न खुले तो खुद खोलें)।
2. ऊपर दाएँ कोने में **Developer mode** का बटन **ON (चालू)** करें।
3. **"Load unpacked"** दबाएँ और यह फ़ोल्डर चुनें:  
   `C:\Users\<आपका नाम>\CSP-Automation`  
   *(विज़ार्ड यह path अपने आप clipboard में copy कर देता है — Chrome के folder box में सीधे Paste कर सकते हैं)*
4. Chrome में CSP Automation Helper जुड़ जाएगा।

### चरण 3: DigiPay खोलें और Key वेरिफाई करें
1. **DigiPay Web** या **DigiPay Lite** में लॉगिन करें।
2. नीचे स्क्रीन पर एक्सटेंशन की पट्टी दिखेगी।
3. वहाँ Access Key बॉक्स में Key डालें: **`TEST123`** (या Admin से मिली व्यक्तिगत Key)।
4. **"✓ Verify"** बटन दबाएँ — एक्सटेंशन तुरंत सक्रिय हो जाएगा!

---

## ⚠️ Chrome / Windows "Virus" चेतावनी (ज़रूरी जानकारी)

- पुरानी ZIP में `Setup-AutoUpdate.bat`, `Update.ps1` और `AutoUpdateSilent.vbs` जैसी स्क्रिप्ट थीं। Windows Defender उन्हें गलती से **Trojan:Script/Ulthar.A!ml** समझकर डिलीट कर देता था।
- **v0.2.16 से वो पुरानी VBS/PowerShell स्क्रिप्ट हटा दी गई हैं।**
- v0.2.18 में Auto-Update के लिए सिर्फ़ सुरक्षित `.cmd` फ़ाइलें हैं — `CSP-Setup.cmd`, `Setup-AutoUpdate.cmd`, `AutoUpdate.cmd` और `Remove-AutoUpdate.cmd`। ये Windows के built-in `curl` और `tar` इस्तेमाल करती हैं (कोई VBS नहीं) और ग्राहक का डेटा नहीं छूतीं।
- अगर Chrome/Defender "This file may be dangerous" दिखाए, तो **Keep / Allow** करें।

---

## 🔄 ऑटो-अपडेट (अपने आप चालू)

Setup Wizard चलाने पर Auto-Update **अपने आप** सेट हो जाता है — बाद में कुछ नहीं करना:

1. विज़ार्ड Windows Scheduled Task **`CSP-Automation-AutoUpdate`** बनाता है।
2. यह हर **15 मिनट** में GitHub से नया वर्ज़न जाँचता है और **उसी फ़ोल्डर** में बदल देता है।
3. Extension अगले ~30 सेकंड में अपने आप **Reload** हो जाता है।
4. पुराना वर्ज़न (downgrade) कभी नहीं लगेगा — सिर्फ़ नया वर्ज़न ही आएगा।

- **पुराने वर्ज़न (v0.2.16 या पहले) वाले PC:** नया `CSP-Setup.cmd` सिर्फ़ **एक बार** चलाएँ — यह आपके मौजूदा फ़ोल्डर को ही update करेगा, Key और सेटिंग्स सुरक्षित रहेंगी।
- Auto-update बंद करना हो तो **`Remove-AutoUpdate.cmd`** चलाएँ।
- Auto-update के बिना मैन्युअल तरीका: नई ZIP डाउनलोड करें → उसी फ़ोल्डर में Extract करें → `chrome://extensions` में **Reload (↻)** दबाएँ। Key और सेटिंग्स सुरक्षित रहती हैं।
- अगर Windows SmartScreen warning दे, तो **More info → Run anyway** दबाएँ। ये स्क्रिप्ट्स सिर्फ़ GitHub से नया वर्ज़न डाउनलोड करके उसी फ़ोल्डर में रखती हैं — कोई डेटा नहीं भेजतीं।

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
