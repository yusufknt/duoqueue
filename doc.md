1️⃣ Uygulamanın Temel Mantığı (Tek Cümle)

Uygulama:

League of Legends oyuncularının hızlı veya planlı şekilde takım arkadaşı bulmasını sağlayan bir matchmaking platformudur.

Uygulamanın ana amacı:

oyuncu → profil oluşturur → eşleşme bulur → oyun oynar → değerlendirme yapar

Bu kadar.

2️⃣ Uygulamanın Ana Sayfa Yapısı

En kullanışlı mobil uygulama yapısı:

Bottom Navigation Bar

Alt menüde 4 sekme olacak.

Ana Sayfa
Eşleşmeler
Turnuva
Profil

Mobil UX için en temiz yapı budur.

3️⃣ Kullanıcı Akışı

Uygulamanın nasıl çalıştığını adım adım anlatıyorum.

1. Kullanıcı Kayıt / Giriş

Kullanıcı uygulamayı açar.

Seçenekler:

Google ile giriş
Discord ile giriş
Email ile giriş

Giriş yaptıktan sonra:

Profil oluşturma ekranı
2. Profil Oluşturma

Kullanıcıdan istenen bilgiler:

Temel bilgiler:

Summoner Name
Server (TR / EUW / NA)
Main Lane
Secondary Lane

OP.GG / Riot API ile otomatik çekilecek bilgiler:

Rank
Winrate
Main Champions

Kullanıcı ayrıca seçebilir:

Oyun tarzı:
- Tryhard
- Chill
- Fun

Mikrofon:
- Var
- Yok

Profil tamamlandıktan sonra:

Ana sayfaya yönlendirilir
3️⃣ Ana Sayfa

Ana sayfa uygulamanın merkezi.

Burada sadece 3 ana seçenek olacak.

⚡ Hızlı Eşleş
📅 Planlı Eşleşme
👥 Takım Kur

Bu sayfa çok temiz olmalı.

Örnek yapı:

--------------------
[ Profil Özeti ]

Rank: Gold 2
Lane: Mid

--------------------

⚡ Hızlı Eşleş
Hemen oyun arkadaşı bul

--------------------

📅 Planlı Eşleşme
İleri tarihli oyun planı oluştur

--------------------

👥 Takım Kur
Turnuva veya clash için takım oluştur
4️⃣ Hızlı Eşleşme Sistemi

Kullanıcı:

⚡ Hızlı Eşleş

tuşuna basar.

Filtreler seçebilir:

Rank aralığı
Lane
Server
Mikrofon

Sonra:

Eşleşme Ara

Smart Matchmaking burada çalışır.

Algoritma şu verileri kullanır:

rank

lane uyumu

winrate

reputation

Sonra kullanıcıya bir oyuncu gösterilir:

Oyuncu: ShadowMid
Rank: Gold 1
Lane: Mid
Winrate: %53
Reputation: 4.6

Seçenek:

Daveti kabul et
Geç

İki kullanıcı da kabul ederse:

MATCH FOUND
5️⃣ Planlı Eşleşme

Bu sistem:

ileriki zaman için oyun planı yapmak.

Kullanıcı:

Planlı eşleşme oluştur

Form doldurur:

Oyun zamanı: Yarın 21:00
Mode: Ranked / Normal / Flex
Aranan lane: ADC
Rank: Gold+
Server: EUW

Sonra:

Post oluşturulur

Diğer kullanıcılar bu postu görür.

Örnek:

Yarın 21:00
Flex oyun

Mid + Jungle var
ADC arıyoruz
Gold+

Katıl

Katılanlar listeye eklenir.

6️⃣ Takım Kurma

Turnuva için takım oluşturma sistemi.

Kullanıcı:

Takım oluştur

Bilgiler:

Takım adı
Server
Rank aralığı

Takım ekranı:

Team: NightHunters

Top ❌
Jungle ❌
Mid ✔
ADC ✔
Support ❌

Eksik rollere oyuncu alınabilir.

7️⃣ Turnuva Sistemi

Turnuva sekmesi olacak.

Alt menü:

Turnuvalar

Burada listelenir:

Weekly Tournament
Entry: Free
Teams: 16
Mode: BO1

Takımlar:

Takım ile katıl

Bracket sistemi:

Quarter
Semi
Final

Kazanan takım:

🏆 profilinde kupa kazanır
8️⃣ Reputation / Toxicity Sistemi

Maçtan sonra kullanıcılar birbirini değerlendirir.

Seçenekler:

Good teammate
Good communication
Toxic
AFK

Profilde görünür:

Reputation: ⭐ 4.7

Smart Matchmaking bunu kullanır.

9️⃣ Profil Sayfası

Profil sekmesi.

Gösterilecek bilgiler:

Summoner Name
Rank
Lane
Winrate
Main Champions
Reputation

Ayrıca:

Match geçmişi
Turnuva başarıları
🔟 Smart Matchmaking

Bu sistem şu kriterlere göre eşleştirir:

Rank yakınlığı
Lane uyumu
Reputation
Winrate
Online durum

Amaç:

uyumlu oyuncu bulmak
11️⃣ Uygulamanın Tam Akışı

Kullanıcı:

giriş yapar
profil oluşturur

Sonra:

hızlı eşleşme
veya
planlı eşleşme

Sonra:

oyun oynar

Sonra:

oyuncuları değerlendirir

Sonra:

turnuva veya takım kurabilir
12️⃣ Uygulamanın Basit Yapısı

4 ana ekran:

Ana Sayfa
Eşleşmeler
Turnuva
Profil

Bu kadar.

13️⃣ Bu MVP'nin Avantajı

Bu yapı:

✅ basit
✅ hızlı geliştirilebilir
✅ kullanıcı için net

Gereksiz hiçbir şey yok.

14️⃣ Bu Uygulamanın En Kritik Özelliği

Uygulamayı başarılı yapacak şey:

Smart Matchmaking

Çünkü Discord bunu yapamaz.

15️⃣ Sana Önemli Bir Soru

Bu uygulama için çok kritik bir ürün kararı var.

Sence uygulama:

1️⃣ sadece duo bulma mı olmalı

yoksa

2️⃣ full takım bulma mı

Çünkü bu karar veritabanı ve algoritmayı tamamen değiştiriyor.