# Summit Stories - Universite Proje Inceleme Dokumani

Bu dokuman, uygulamayi universitede gelistirilmis bir ogrenci projesi olarak aciklamak, ogretmenin sorabilecegi sorulara hazir cevaplar vermek, son teknik degisiklikleri listelemek ve proje yapisini dosya bazinda anlatmak icin hazirlandi.

## 1. Projenin Kisa Tanimi

`Summit Stories`, Bulgaristan'daki dogal ve kulturel noktalari kesfetmeyi oyunlastirma mantigi ile birlestiren Flutter tabanli bir mobil uygulamadir. Kullanici harita veya liste uzerinden gezilecek yerleri gorur, ilgili noktaya fiziksel olarak yaklasinca check-in yapar, not ve fotograf ekler, puan kazanir ve badge acabilir.

Temel fikir:

- kesfedilecek yerleri gostermek
- kullaniciyi fiziksel olarak sahaya cikmaya tesvik etmek
- geziyi bir hikaye ve gunluk deneyimine donusturmek
- puan, seviye ve badge sistemi ile motivasyon saglamak

## 2. Ogretmenin Sorabilecegi Sorular ve Hazir Cevaplar

Asagidaki liste, bir universite hocasinin demo, sunum veya kod inceleme sirasinda sorabilecegi tipik sorulara gore hazirlandi.

### 2.1 Proje fikri ve hedef

**Soru:** Bu uygulamanin temel amaci nedir?  
**Cevap:** Uygulamanin temel amaci, kullanicinin ulkedeki dogal ve kulturel noktalarini kesfederken sadece bilgi tuketen biri degil, deneyimini belgeleyen aktif bir gezgin haline gelmesidir. Bu yuzden harita, check-in, not, fotograf, puan ve badge mekanikleri bir araya getirildi.

**Soru:** Neden bu proje secildi?  
**Cevap:** Ogrenci projesi olarak hem teknik acidan zengin hem de kullanici deneyimi acisindan anlamli bir konu sundugu icin secildi. Konum, harita, local storage, durum yonetimi ve tasarim ayni projede birlestirilebildi.

**Soru:** Hedef kullanici kim?  
**Cevap:** Hedef kullanici geziye, doga yuruyusune, lokal kesfe ve deneyim toplamaya ilgi duyan genc kullanicilar. Uygulama ozellikle universite ogrencileri ve genc gezgin profiline uygun bir oyunlastirma dili kullaniyor.

### 2.2 Teknik tercih ve mimari

**Soru:** Neden Flutter kullanildi?  
**Cevap:** Tek kod tabanindan Android, iOS, macOS ve diger platformlara cikabilmek, hizli prototipleme yapmak ve modern arayuzler gelistirmek icin Flutter secildi.

**Soru:** Durum yonetimi icin neden Riverpod secildi?  
**Cevap:** Riverpod, provider mantigini daha guvenli ve daha okunabilir hale getiriyor. POI listesi, filtreler, konum bilgisi, ziyaret kayitlari ve badge hesaplamalari gibi verileri merkezi ve test edilebilir sekilde yonetmek icin uygun.

**Soru:** Veriler nerede tutuluyor?  
**Cevap:** Mevcut calisir Apple test surumunde yerel veriler Hive ile tutuluyor. Ziyaretler `visits`, duyurulmus badge'ler `badges` kutularinda saklaniyor. POI verileri ise `assets/pois.json` dosyasindan okunuyor.

**Soru:** Bu uygulamada neden local storage var?  
**Cevap:** Kullanici check-in, not ve fotograf gibi deneyimlerini cihazda saklayabilsin diye local storage kullaniliyor. Ayrica Apple tarafinda uygulamayi hizla ayaga kaldirmak icin bulut bagimliliklari gecici olarak devre disi birakildi.

**Soru:** Harita neden her platformda ayni sekilde calismiyor?  
**Cevap:** `google_maps_flutter` paketi Android merkezli sorunsuz calisirken Apple tarafinda eklenti ve native bagimlilik maliyeti daha fazlaydi. Bu nedenle mevcut surumde Android icin interaktif harita korunurken iOS/macOS icin fallback liste akisi eklendi.

### 2.3 Islev ve kullanici deneyimi

**Soru:** Check-in mantigi nasil calisiyor?  
**Cevap:** Uygulama cihaz konumunu aliyor, kullanicinin secili POI'ye olan mesafesini hesapliyor ve `GameConstants.checkInRadiusMeters` degeri olan 150 metre icinde ise check-in izni veriyor. Check-in sirasinda not veya fotograf eklenmesi zorunlu tutuluyor.

**Soru:** Neden not veya fotograf zorunlu?  
**Cevap:** Projenin mantigi sadece koordinat toplamak degil, "story" yani deneyim biriktirmek. Bu nedenle kullaniciya anlamli icerik biraktiran bir akis hedeflendi.

**Soru:** Badge sistemi nasil hesaplanir?  
**Cevap:** Badge sistemi ziyaret sayisi, kategori dagilimi, toplam puan, not ekleme, fotograf ekleme, gece check-in ve su kategorisindeki yerleri ziyaret etme gibi kosullara bakarak hesaplanir. Bu mantik `BadgeService` icinde tanimlidir.

**Soru:** Seviye sistemi nasil calisiyor?  
**Cevap:** Ziyaretlerden kazanilan puanlar toplanir. `GameConstants.levelThresholds` listesine gore kullanicinin seviyesi ve bir sonraki seviyeye kalan puani hesaplanir.

**Soru:** Community feed ve leaderboard neden bos?  
**Cevap:** Mevcut Apple test surumu local mode icin hazirlandi. Firebase tabanli bulut ozellikleri gecici olarak kapatildi. Yani journal yerelde calisiyor ama topluluk ve siralama ekranlari su anda placeholder olarak tasarlandi.

### 2.4 Yazilim muhendisligi ve kalite

**Soru:** Projede hangi yazilim muhendisligi yaklasimlari goruluyor?  
**Cevap:** Katmanlara ayrilmis dosya yapisi, servis siniflari, provider tabanli durum yonetimi, veri modeli kullanimi, sabitlerin merkezilesmesi ve platform uyumlulugu icin runtime kosullari kullaniliyor.

**Soru:** Projenin guclu yonleri neler?  
**Cevap:** Arayuz tarafi kuvvetli, fikir net, oyunlastirma mantigi tutarli, veri modeli sade, local journaling akisi kullanisli ve Flutter yapisi ogrenim seviyesi icin oldukca iyi.

**Soru:** Projenin zayif yonleri neler?  
**Cevap:** Cloud entegrasyonu su an devre disi, test kapsami zayif, bazi ekranlar placeholder, map deneyimi platformlar arasi tam esit degil ve bazi is kurallari servis katmaninda daha da soyutlanabilir.

**Soru:** Bu proje bir ogrenci projesi gibi mi duruyor?  
**Cevap:** Evet. Cunku fikir anlamli ve yaratıcı, UI tarafinda ciddi emek var, ama ayni zamanda bazi yerlerde prototip hiziyla alinmis kararlar, placeholder ekranlar ve platform bagimliliklarindan dogan teknik borclar goruluyor. Bu da gercek bir ogrenci urunu hissi veriyor.

### 2.5 Demo ve savunma odakli sorular

**Soru:** Uygulamanin en onemli demo akisi nedir?  
**Cevap:** Ana demo akisi su: uygulama acilir, POI'ler gorulur, bir POI secilir, detay ekrani acilir, konuma gore check-in uygunlugu hesaplanir, kullanici not veya fotograf ekler, check-in yapar, puan kazanir ve daha sonra Journal ile Badges ekraninda sonucu gorur.

**Soru:** Gercek hayatta nasil gelistirirdiniz?  
**Cevap:** Firebase auth ve Firestore senkronunu geri getirirdim, cloud media upload eklerdim, offline-first sync mantigi kurardim, harita altyapisini platforma gore ayirirdim, analytics ve test kapsamlarini genisletirdim.

## 3. Bu Surumde Neler Degisti?

Asagidaki liste, uygulamayi iOS ve macOS'ta calisir hale getirmek icin yapilan temel degisiklikleri ozetler.

### 3.1 Platform ve build degisiklikleri

- iOS minimum deployment target `14.0` seviyesine yukseltildi.
- iOS ve macOS icin gerekli Podfile dosyalari olusturuldu.
- iOS ve macOS izin tanimlari `Info.plist` dosyalarina eklendi.
- iOS simulator build ve macOS debug build basarili hale getirildi.

### 3.2 Firebase bagimliliginda yapilan degisiklikler

- `firebase_core`, `firebase_auth`, `cloud_firestore`, `firebase_storage` bagimliliklari kaldirildi.
- `lib/firebase_options.dart` silindi.
- `AuthService`, local mode ile calisacak sekilde sade bir stub yapisina cevrildi.
- `AppRuntime` icinde `firebaseEnabled = false` yapilarak local mod merkezi hale getirildi.

### 3.3 Uygulama akisi degisiklikleri

- Uygulama acilisinda `home` ve `routes` cakismasi giderildi.
- Login ekranina `Continue in Local Mode` butonu eklendi.
- Feed ve Leaderboard ekranlari cloud yerine local mode placeholder ekranlarina donusturuldu.
- Profil ekrani local mode bilgisini gosterecek sekilde guncellendi.

### 3.4 Harita ve konum degisiklikleri

- Apple platformlarinda interaktif Google Map yerine liste tabanli fallback ekran eklendi.
- `permission_handler` kullanimi kaldirildi.
- Konum izinleri dogrudan `geolocator` uzerinden yonetilmeye baslandi.

### 3.5 Veri kaydi ve journal degisiklikleri

- POI detay ekranindaki check-in akisi cloud yerine tamamen yerel kayda donduruldu.
- Fotograf yolu ve not bilgisi Hive icine kaydediliyor.
- Journal ekrani bu yerel kayitlari okuyarak gecmis maceralari listeliyor.

### 3.6 Test ve dokumantasyon durumu

- Widget test dosyasi local mode akisina gore duzenlendi.
- Ancak test kapsami hala sinirli; proje runtime olarak calisiyor olsa da test olgunlugu dusuk.

## 4. Uygulamayi Bir Universite Ogrencisi Yazmis Gibi Analiz

Bu proje, tipik bir universite ogrencisinin iyi niyetli ama ayni zamanda yuksek hevesli bir capstone veya donem projesi gibi gorunuyor.

### 4.1 Neden ogrenci projesi hissi veriyor?

- Fikir teknik oldugu kadar duygusal da: gezi, hikaye, badge ve gunluk bir arada.
- Arayuz tarafinda ciddi ozen var; sadece "calissin" degil, guzel gorunsun da hedeflenmis.
- Mimari tamamen rastgele degil; provider, service, model, screen ayrimi yapilmis.
- Buna karsin bazi parcalar tam urunlesmemis; ornegin topluluk ve cloud kisimlari daha kirilgan.
- Kod tabaninda "once demo calissin, sonra rafine ederiz" hissi var. Bu, ogrenci projelerinde cok dogal bir iz.

### 4.2 Guclu yanlar

- Net bir urun fikri var.
- Oyunlastirma mantigi tek bir ekrana sikismamis.
- Local kayit ve badge mantigi kullaniciya hemen gorunen bir deger uretiyor.
- Flutter tarafinda gorsel kalite ortalamanin ustunde.

### 4.3 Gelistirilebilir yanlar

- Cloud entegrasyonu yeniden tasarlanabilir.
- Test kapsamı artirilmali.
- Harita deneyimi platformlara gore daha acik bir abstraction ile kurulabilir.
- Dosya bazli sorumluluklar bazi yerlerde daha iyi ayrilabilir.
- `routes`, auth, profile ve leaderboard gibi ekranlar daha uretim odakli hale getirilebilir.

## 5. Mimari ve Dosya Dosya "Neresi Ne Ise Yariyor?"

Bu bolum, kodu sunarken veya devralirken en faydali referans kisımdir.

### 5.1 Giris noktasi

**`lib/main.dart`**

- Uygulamanin baslangic noktasi.
- Flutter binding'i hazirlar.
- Hive kutularini (`visits`, `badges`) acar.
- `AppRuntime.initializeFirebase()` cagrisini yapar. Mevcut local mode surumunde bu metod bos.
- `MaterialApp` kurulumunu yapar.
- 5 sekmeli ana kabuk olan `MainShell` yapisini yonetir.
- `Map`, `Feed`, `Journal`, `Badges`, `Profile` ekranlari arasindaki alt gezinmeyi yonetir.

### 5.2 Core katmani

**`lib/core/app_runtime.dart`**

- Uygulamanin runtime davranisini belirler.
- Firebase'in aktif olup olmadigini merkezi olarak tanimlar.
- Hangi platformda interaktif haritanin desteklenecegini belirler.
- Su an Apple platformlarinda local mode davranisini bu dosya kontrol eder.

**`lib/core/constants.dart`**

- Renk paleti, bosluklar, radius, gradient ve golge sabitlerini tanimlar.
- Oyun mantigi icin seviye esikleri ve check-in yaricapi gibi is kurallari burada tutulur.

**`lib/core/poi.dart`**

- Haritadaki veya listelerdeki bir lokasyon nesnesini temsil eder.
- `id`, `name`, `type`, `categoryLabel`, `lat`, `lng`, `description`, `tips`, `points` gibi alanlari vardir.

**`lib/core/app_export.dart`**

- Tema, widget ve ortak importlari tek yerden vermek icin kullanilan kolaylastirici export dosyasidir.

### 5.3 Provider katmani

**`lib/providers/providers.dart`**

- Riverpod provider'larinin merkezidir.
- POI listesini yukler.
- Filtreleme ve arama sonuclarini hesaplar.
- Kullanici konumunu alir.
- `visits` verisini state notifier ile yazilabilir hale getirir.
- Badge listesini hesaplar.
- Kullanici puani, seviye durumu, ziyaret sayisi gibi ozet istatistikleri uretir.

### 5.4 Service katmani

**`lib/services/poi_service.dart`**

- `assets/pois.json` dosyasini okuyup `Poi` listesine cevirir.
- Basit bir cache mekanizmasi vardir.

**`lib/services/badge_service.dart`**

- Tum badge tanimlari bu dosyadadir.
- Ziyaret sayisi, puan, not, fotograf, gece ziyareti gibi kosullara gore badge acilimini hesaplar.
- Yeni acilan badge varsa kullaniciya toast/snackbar gosterir.

**`lib/services/auth_service.dart`**

- Onceki auth mantiginin yerini alan sade servis yapisi.
- Su an local mode icin stub olarak calisir.
- Login/register metotlari cloud kapali oldugu icin basarili kullanici dondurmez.

### 5.5 Ekranlar

**`lib/screens/login_screen.dart`**

- Giris ve kayit arayuzunu sunar.
- Su an cloud auth kapali oldugu icin demo veya local mode gecisi acisindan kullanilir.
- `Continue in Local Mode` butonu ile dogrudan ana akis baslatilabilir.

**`lib/screens/map_screen.dart`**

- Uygulamanin kesif merkezi.
- Android'de Google Map tabanli interaktif deneyim saglar.
- Marker olusturma, filtre secimi, POI secimi, kamera kontrolu burada yapilir.
- iOS/macOS gibi ortamlarda fallback liste arayuzune duser.

**`lib/screens/poi_details_screen.dart`**

- Secilen noktanin detay ekranidir.
- POI aciklamasi, ipuclari, puan bilgisi ve mesafe bilgisi burada gosterilir.
- Fotograf secme, not yazma ve check-in islemi burada yapilir.
- Check-in sonunda veriler Hive'a kaydedilir ve badge kontrolu tetiklenir.

**`lib/screens/journal_screen.dart`**

- Kullanicinin kaydettigi ziyaretleri gunluk mantigi ile listeler.
- Foto, not, tarih ve kazanilan puan gosterilir.
- Gecmis bir kayda dokununca ilgili POI detayina geri gidilebilir.
- Tum journal kayitlarini silme aksiyonu da burada bulunur.

**`lib/screens/badges_screen.dart`**

- Kazanilan ve kilitli badge'leri gosterir.
- Kategori bazli filtreleme vardir.
- Genel badge ilerleme durumu ve unlock yuzdesi burada gosterilir.

**`lib/screens/profile_screen.dart`**

- Kullaniciya ait ozet ekranidir.
- Toplam puan, kesfedilen nokta sayisi, badge sayisi ve seviye ilerlemesi gosterilir.
- Local mode durumunda kullaniciyi `Local Explorer` gibi bir rol ile temsil eder.

**`lib/screens/feed_screen.dart`**

- Topluluk akisinin yer tutucu ekranidir.
- Bu surumde cloud kapali oldugu icin sadece bilgi mesaji gosterir.

**`lib/screens/leaderboard_screen.dart`**

- Siralama sisteminin yer tutucu ekranidir.
- Cloud altyapisi geri geldiginde en yuksek puanli kullanicilar burada gosterilebilir.

### 5.6 Widget katmani

**`lib/widgets/` altindaki dosyalar**

- Tekrar kullanilan UI bilesenlerini barindirir.
- `empty_state_widget.dart`: bos veya gecici durumlar icin ortak ekran.
- `glass_card.dart`, `glass_filter_chip.dart`: uygulamanin cam efektli tasarim dilini tekrar kullanmak icin.
- `status_badge_widget.dart`: durum etiketi veya rozet gosterimleri icin.
- `app_button.dart`, `app_navigation.dart`, `app_widgets.dart`: ortak UI yardimcilari.
- `loading_skeleton_widget.dart`: yuklenme durumlari icin gorsel iskelet.

### 5.7 Platform klasorleri

**`ios/`**

- iOS native ayarlari, Podfile, plist izinleri ve Xcode proje dosyalari burada.
- Apple build uyumlulugu icin en cok teknik degisiklik bu klasorde yapildi.

**`macos/`**

- macOS native runner, plist ve pod ayarlari burada.
- Uygulamanin masaustu test edilmesi icin gereken native konfigrasyonlari tutar.

**`windows/`**

- Windows runner ve plugin kayit dosyalari burada.
- Bu tur dosyalar cogu zaman Flutter tarafindan generate edilir.

### 5.8 Test

**`test/widget_test.dart`**

- Temel widget smoke test dosyasidir.
- Su an production kalitesinde kapsamli test yerine baslangic seviyesinde dogrulama gorevi gorur.

## 6. Sunumda Nasil Anlatilabilir?

Sunumda bu uygulamayi su sira ile anlatmak mantikli olur:

1. Problem: gezi uygulamalari genelde pasif liste mantiginda kaliyor.
2. Cozum: lokasyon, hikaye ve oyunlastirmayi birlestiren kesif uygulamasi.
3. Teknoloji: Flutter, Riverpod, Hive, Geolocator, Google Maps.
4. Ana akis: POI sec, detay gor, not/fotograf ekle, check-in yap, badge kazan.
5. Mimari: screen + service + provider + model yapisi.
6. Zorluk: iOS/macOS build ve platform uyumlulugu.
7. Son durum: Apple tarafinda local mode ile calisir hale getirildi.
8. Gelecek isler: cloud sync, leaderboard, topluluk feed, test kapsami.

## 7. Sonuc

Bu proje, hem urun fikri hem de uygulama deneyimi bakimindan ogrenci seviyesi icin guclu bir calisma. En dikkat cekici yani, sadece teknik bir demo degil; ayni zamanda kimlikli bir urun olmaya calismasi. Mevcut surumde Apple platformlari icin local mode tercih edilerek uygulama calisir hale getirildi. Bu da projeyi "yarim kalan" bir durumdan cikarip "sunulabilir ve geliştirilebilir" bir duruma getirdi.
