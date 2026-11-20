// ignore_for_file: prefer_single_quotes

const Map<String, String> enHelp = {
  'help.title': 'Help & Support',
  'help.search_placeholder': 'Search FAQs...',
  'help.no_results': 'No results found',
  'help.no_results_desc': 'Try searching with different keywords',
  
  // Categories
  'help.category_transactions': 'Currency Exchange Transactions',
  'help.category_deposits': 'Deposits & Wallet Management',
  'help.category_account': 'Account & Troubleshooting',
  
  // Currency Exchange FAQs
  'help.faq_exchange_how_title': 'How do I make a currency exchange transaction?',
  'help.faq_exchange_how_body': 'To exchange currency:\n\n1. Tap "Currency Exchange 🔄" on your dashboard\n2. Select the amount and currencies you want to exchange\n3. Review the exchange rate and fees\n4. Confirm the transaction\n5. Your exchange will be processed instantly\n\nYou can track the status in your recent activity section.',
  
  'help.faq_exchange_rate_title': 'What determines the exchange rate?',
  'help.faq_exchange_rate_body': 'Our exchange rates are updated in real-time based on current market conditions. The rate you see when you initiate a transaction is locked for that specific exchange to ensure transparency and predictability.',
  
  'help.faq_exchange_limit_title': 'Are there limits on exchange amounts?',
  'help.faq_exchange_limit_body': 'Exchange limits depend on your account level and transaction history. Standard users can exchange up to your available wallet balance. For higher limits, please contact our support team.',
  
  'help.faq_exchange_fee_title': 'What fees apply to exchanges?',
  'help.faq_exchange_fee_body': 'Each currency exchange includes a small service fee which is clearly displayed before you confirm the transaction. The fee varies depending on the currency pair and amount being exchanged.',
  
  'help.faq_exchange_failed_title': 'What should I do if my exchange fails?',
  'help.faq_exchange_failed_body': 'If a transaction fails:\n\n1. Check your internet connection\n2. Ensure you have sufficient balance\n3. Try the transaction again\n\nIf the issue persists, the transaction will be automatically reversed and your funds returned to your wallet within 24 hours. Contact support if you need assistance.',
  
  // Deposits & Wallet FAQs
  'help.faq_deposit_how_title': 'How do I deposit money into my wallet?',
  'help.faq_deposit_how_body': 'To deposit money:\n\n1. Tap "Deposit" on your dashboard\n2. Select your preferred payment method (Mobile Money, Bank Transfer, etc.)\n3. Enter the amount you wish to deposit\n4. Follow the payment provider\'s instructions\n5. Once confirmed, funds appear in your wallet\n\nMost deposits are processed within minutes.',
  
  'help.faq_wallet_secure_title': 'How secure is my digital wallet?',
  'help.faq_wallet_secure_body': 'Your wallet is protected by multiple security layers:\n\n• Encrypted data transmission (HTTPS/TLS)\n• Secure token storage on your device\n• Two-factor authentication support\n• Regular security audits\n• PCI DSS compliance\n\nAlways use a strong PIN and never share your credentials with anyone.',
  
  'help.faq_deposit_alert_title': 'What are manual deposit alerts?',
  'help.faq_deposit_alert_body': 'Manual deposit alerts notify you when:\n\n• A deposit is initiated\n• A deposit is pending approval\n• A deposit is successfully credited\n• A deposit transaction fails\n\nYou can manage alert preferences in your account settings. We recommend keeping alerts enabled for security.',
  
  'help.faq_wallet_withdraw_title': 'How do I withdraw money from my wallet?',
  'help.faq_wallet_withdraw_body': 'To withdraw money:\n\n1. Tap "Withdraw" on your dashboard\n2. Enter the withdrawal amount\n3. Select your preferred withdrawal method\n4. Provide necessary details (account number, etc.)\n5. Confirm the withdrawal\n\nWithdrawals typically process within 1-2 business days depending on your bank.',
  
  'help.faq_wallet_balance_title': 'Why isn\'t my deposit showing in my balance?',
  'help.faq_wallet_balance_body': 'Deposits can take time to appear for several reasons:\n\n• Payment processing (usually 5-30 minutes)\n• Bank verification (can take up to 24 hours)\n• Manual review for large amounts\n\nYou can check your transaction status in Recent Activity. If a deposit doesn\'t appear after 24 hours, contact support.',
  
  // Account & Troubleshooting FAQs
  'help.faq_account_login_title': 'I can\'t log into my account',
  'help.faq_account_login_body': 'If you can\'t log in:\n\n1. Verify you\'re using the correct phone number\n2. Check your internet connection\n3. Clear the app cache and try again\n4. Ensure your app is up to date\n\nIf you forgot your PIN, use "Forgot PIN?" to reset it. For persistent issues, contact our support team.',
  
  'help.faq_account_pin_title': 'How do I reset my PIN?',
  'help.faq_account_pin_body': 'To reset your PIN:\n\n1. On the login screen, tap "Forgot PIN?"\n2. Enter your phone number\n3. Verify your identity with OTP\n4. Create a new PIN\n5. Confirm and save\n\nYour new PIN will be active immediately.',
  
  'help.faq_account_verify_title': 'Why is my account pending verification?',
  'help.faq_account_verify_body': 'New accounts require verification for security:\n\n1. We verify your phone number\n2. We may request additional KYC documents\n3. This typically takes 24-48 hours\n\nYou can still use basic features while pending. For faster verification, complete all required steps in your profile settings.',
  
  'help.faq_account_delete_title': 'How do I delete my account?',
  'help.faq_account_delete_body': 'To delete your account:\n\n1. Go to Settings\n2. Scroll to Account Options\n3. Tap "Delete Account"\n4. Enter your PIN to confirm\n5. Your account will be deleted within 7 days\n\nNote: All data will be permanently removed and cannot be recovered.',
  
  'help.faq_app_crash_title': 'The app keeps crashing',
  'help.faq_app_crash_body': 'If the app crashes:\n\n1. Force close the app completely\n2. Restart your device\n3. Clear the app cache (Settings > Apps > ALI BLACK Exchange > Storage > Clear Cache)\n4. Update to the latest app version\n5. Reinstall if issues persist\n\nIf crashes continue, please contact support with details about when they occur.',
  
  'help.faq_connection_title': 'I\'m having connection issues',
  'help.faq_connection_body': 'Connection problems can usually be resolved by:\n\n1. Checking your WiFi or mobile data connection\n2. Switching between WiFi and mobile data\n3. Restarting your router/device\n4. Disabling VPN if you\'re using one\n5. Checking if the ALI BLACK Exchange service is available\n\nIf your connection is good but the app still doesn\'t work, contact support.',
  
  'help.faq_rate_limit_title': 'Why am I seeing rate limits?',
  'help.faq_rate_limit_body': 'Rate limits protect your account from fraud. If you see rate limit messages:\n\n1. Wait a few minutes before retrying\n2. Check that you\'re not attempting too many transactions quickly\n3. Ensure your account is verified\n\nPersistent rate limiting may indicate suspicious activity. Contact support if you need assistance.',
  
  // Settings & Contact
  'help.contact_support': 'Contact Support',
  'help.email_support': 'Email us',
  'help.settings_help': 'Help & Support',
  'help.rate_app': 'Rate the App',
  'help.rate_app_desc': 'Share your feedback on Google Play Store',
};

const Map<String, String> soHelp = {
  'help.title': 'Caawimaad & Taageerada',
  'help.search_placeholder': 'Raadig Su\'aalaha Inta Badan...',
  'help.no_results': 'Natiijo la helay mayo',
  'help.no_results_desc': 'Isku day ereyada kale oo kooban',
  
  // Categories
  'help.category_transactions': 'Muaamaalada Sarifka Lacagta',
  'help.category_deposits': 'Lacag Dhiga & Maamulida Jeebka',
  'help.category_account': 'Akoontu & Xallinta Dhibaatooyinka',
  
  // Currency Exchange FAQs
  'help.faq_exchange_how_title': 'Sidee baan sarifka lacagta isu badalaa?',
  'help.faq_exchange_how_body': 'Si aad u isu badashid lacagta:\n\n1. Tap "Sarifka lacagta 🔄" dashboard-ka\n2. Doorid miiska lacagta iyo curreynrada\n3. Eegga saarifka iyo kharashka\n4. Xaqiiji muaamaalada\n5. Sarifka waxaa lagu shaqeyn doonaa bilhaan\n\nWaxaan raacin karaa xaalka dhaqdhaqaaq yeeska la soo dhaafay.',
  
  'help.faq_exchange_rate_title': 'Maxaa sarifka lacagta lagu gaarsiiyaa?',
  'help.faq_exchange_rate_body': 'Sarifkayangu waxaa lagu cusboonaysiiyaa bilhaan iyadoo lagu salaysan xaalka suuqa. Saarifka aad arktay markii aad bilaabid muaamaalada ayaa lagu xiraa muaamaalada gaarka ah si loo hubiyo caddaalada iyo caqlinta.',
  
  'help.faq_exchange_limit_title': 'Miyaa jiraan xaddidyo miiska sarifka?',
  'help.faq_exchange_limit_body': 'Xaddidyo sarifka ayaa ku xidhan sawira akoontukaaga iyo taariikhtda muaamaalada. Isticmaalayaashu caadiga ah waxay sarifin karaan ilaa miiska lacagta ee lagu heli karo. Si haddii xaddidyo sare lagu samayn karo, fadlan qorta kooxda taageerada.',
  
  'help.faq_exchange_fee_title': 'Maxaa kharashada sarifka?',
  'help.faq_exchange_fee_body': 'Muaamala kasta oo sarifka lacagta leh waxaa lagu bixin karaa kharash yar oo adeeggu yahay. Khashashka wuxuu ku xumaanaa miiska lacagta iyo miiska loo saarifin doono.',
  
  'help.faq_exchange_failed_title': 'Maxaa qaban haddii sarifka kaga fashilmo?',
  'help.faq_exchange_failed_body': 'Haddii muaamaalada kaga fashilmad:\n\n1. Hubsoo xidhka internedka\n2. Hubsoo inay jiraan miiska lacagta\n3. Isku day muaamaalada dib\n\nHaddii dhibaatadu jirto, muaamaalada waxaa si otomadik lagu celin doonaa, miiska lacagta ayaa ku soo noqon doona 24 saacadood gidaad. Qorta taageerada haddii laguu caawina.\n',
  
  // Deposits & Wallet FAQs
  'help.faq_deposit_how_title': 'Sidee baan jeebkaaga ku dhigi karaa lacagta?',
  'help.faq_deposit_how_body': 'Si aad jeebkaaga lacagta u dhigto:\n\n1. Tap "Lacag dhig" dashboard-ka\n2. Doorid habka bixinta aad jeclahay (Mobile Money, Bank Transfer, iwm)\n3. Gali miiska lacagta aad dhigi xiisato\n4. Raac tilmaamaha kor-socodka bixinta\n5. Markii la xaqiijiyay, lacagta waxaa jeebkaaga ku yimaada\n\nIn badan lacagta dhigga waxaa lagu shaqeyn doonaa ilbirihii Godka.',
  
  'help.faq_wallet_secure_title': 'Jeebka deejitaalka ah sidee lagu ilaaliyaa?',
  'help.faq_wallet_secure_body': 'Jeebkaagu waxaa lagu ilaaliyaa qolol ammaan badan:\n\n• Xogta lagu xirtaa lacagta (HTTPS/TLS)\n• Depo token-ka secure-ka ah alaabka qaab\n• Taageerada La xaqiijinta Labada Qofeed\n• Baaris ammaan joogta ah\n• PCI DSS midkoodka\n\nMar hore isticmaal PIN-ka balaadhan oo hadda marmar la siisi ledgerka.',
  
  'help.faq_deposit_alert_title': 'Maxaa abaaruggii lacag dhiga ee looga hadlo?',
  'help.faq_deposit_alert_body': 'Abaaruggii lacag dhiga wuxuu ogeysiiyaa markii:\n\n• Lacag dhig la bilaabay\n• Lacag dhig la sugaya ogolaansho\n• Lacag dhig is dhammaystiran\n• Muaamala lacag dhig oo kaga fashilmo\n\nWaxaan maaratin karaa doorashada abaaruggii akoontu xogta. Waxaan tusaale siinaa in abaaruggu jirto ammaan.',
  
  'help.faq_wallet_withdraw_title': 'Sidee baan jeebkaaga lacagta uga bixin karaa?',
  'help.faq_wallet_withdraw_body': 'Si aad jeebkaaga lacagta uga bixito:\n\n1. Tap "Lacag la bax" dashboard-ka\n2. Gali miiska bixinta\n3. Doorid habka bixinta aad jeclahay\n4. Bixo macluumaadka loo baahan (lambarka akoontu, iwm)\n5. Xaqiiji bixinta\n\nBixin qaybaha ayaa caadiga ah ay kaga shaqeyn doonto 1-2 maalmood shaqo leh iyadoo ku xidhan bankaaga.',
  
  'help.faq_wallet_balance_title': 'Maxaa aan jeebkaaga ku arki karin lacag dhiga?',
  'help.faq_wallet_balance_body': 'Lacag dhiga ayaa qaadi karta waqti dhawr sababo:\n\n• Shaggaca bixinta (caadiga ah 5-30 daqiqo)\n• Baaris banku (waxaa lagu qaadi karta ilaa 24 saacad)\n• Baaris gacanta lacag miiska yar\n\nWaxaan hubka karaa xaalka muaamaalada dhaqdhaqaaq yeeska la soo dhaafay. Haddii lacag dhig aan muuqan karin 24 saacad gudahood, qorta taageerada.',
  
  // Account & Troubleshooting FAQs
  'help.faq_account_login_title': 'Kuma degin karo akoontukaaga',
  'help.faq_account_login_body': 'Haddii kaad geli karo akoontukaaga:\n\n1. Hubsoo inay isticmaalaysid lambarka telefoonka sax ah\n2. Hubsoo xidhka internedka\n3. Nadiif ka samee cache-ka app-ka oo isku day\n4. Hubsoo inay app-ka waa version-ka ugu dambeeyay\n\nHaddii aad ilmaantay PIN-ka, isticmaal "PIN Ilmantay?" si loo reset garayo. Haddii dhibaatooyinka jiraan, qorta kooxda taageerada.',
  
  'help.faq_account_pin_title': 'Sidee baan PIN-kaaga reset karaa?',
  'help.faq_account_pin_body': 'Si aad PIN-kaaga reset garaysid:\n\n1. Screen-ka login-ka, tap "PIN Ilmantay?"\n2. Gali lambarka telefoonka\n3. Xaqiiji id-gaarka lagu gaarsiiyay OTP\n4. Abuuir PIN cusub\n5. Xaqiiji oo kaydi\n\nPIN-kaaga cusub ayaa si toosan u jiri doona.',
  
  'help.faq_account_verify_title': 'Maxaa akoontukaaga sugaya xaqiijin?',
  'help.faq_account_verify_body': 'Akoontu cusub waxaa loo baahan karaa xaqiijin ammaan:\n\n1. Waxaan xaqiiji doonaa lambarka telefoonka\n2. Naf ayaa lagu weydiin karaa dokumatig KYC\n3. Caadiga ah waxaa lagu qaadi doonaa 24-48 saacad\n\nWaxaan hadli karaa feature-yada asaasiga ah iyada oo sugaya. Si lagu dhaqdhaqaaq gacan, dhammeystir tilmaamaha loo baahan profile-ka.',
  
  'help.faq_account_delete_title': 'Sidee baan akoontukaaga tirtirka karaa?',
  'help.faq_account_delete_body': 'Si aad akoontukaaga tirtirtirka garaysid:\n\n1. Tag Settings\n2. Dhaafsoo ilaa Account Options\n3. Tap "Tirdir Akoontu"\n4. Gali PIN-kaaga si loo xaqiiji\n5. Akoontukaagu ayaa lagu tirtir doonaa 7 maalmood gudahood\n\nOgo: Dhamaan xogta ayaa si joogta ah lagu tirtir doonaa oo kuma heli karto dib.',
  
  'help.faq_app_crash_title': 'App-ka waxaa si joogta ah lagu jajabiyaa',
  'help.faq_app_crash_body': 'Haddii app-ka lagu jajabio:\n\n1. Force close app-ka iyada oo giddi ah\n2. Restart alaabka\n3. Nadiif ka samee cache-ka app-ka (Settings > Apps > ALI BLACK Exchange > Storage > Clear Cache)\n4. Cusboonay version-ka ugu dambeeyay app-ka\n5. Dib ku rakib haddii dhibaatooyinku jira\n\nHaddii jajabiyada ay sii jiraan, fadlan qorta kooxda taageerada iyada oo macluumaadka meesha la arko.',
  
  'help.faq_connection_title': 'Waanan qaba dhibaatooyinka xidhka',
  'help.faq_connection_body': 'Dhibaatooyinka xidhka ayaa caadiga ah la xallin karaa:\n\n1. Hubsoo WiFi iyo mobile data xidhka\n2. Iska bedel WiFi iyo mobile data\n3. Restart router-ka/alaabka\n4. Disable VPN haddii aad isticmaalaysid\n5. Hubsoo inay ALI BLACK Exchange adeegga wax shaqo ah\n\nHaddii xidhku fiican yahay laakiin app-ka hadal ma noqdo, qorta taageerada.',
  
  'help.faq_rate_limit_title': 'Maxaa saarifka xaddidka?',
  'help.faq_rate_limit_body': 'Xaddidyo saarifka waxay ilaaliyaan akoontukaaga phishing. Haddii aad arktay messaj xaddidka saarifka:\n\n1. Su\'og daqiqo qaar markaa isku day dib\n2. Hubsoo inaan isku dayan muaamaalada badan oo dhakhso\n3. Hubsoo inay akoontukaagu xaqiijisan yahay\n\nXaddidyo saarifka joogta ah ayaa qaddii la arki karo ogaan walaaciga. Qorta taageerada haddii laguu caawina.',
  
  // Settings & Contact
  'help.contact_support': 'Qorta Taageerada',
  'help.email_support': 'Email naga',
  'help.settings_help': 'Caawimaad & Taageerada',
  'help.rate_app': 'Qiime App-ka',
  'help.rate_app_desc': 'Ka qaybi fikiraada Google Play Store-ka',
};
