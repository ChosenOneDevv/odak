# odak 集中

Terminalde sakura temalı, sade bir odaklanma (pomodoro) sayacı. Tek bir zsh betiği, başka bağımlılığı yok.

*A minimal sakura-themed focus timer for your terminal, written in a single zsh script. The interface is in Turkish.*

![odak ekranı](ekran.png)

## Özellikler

- Odak ve mola turları, büyük rakamlar, ilerleme çizgisi
- Süre bitince masaüstü bildirimi ve kısa bir ses
- Moladan sonra bir tuşa basmanı bekler, masada yokken süre işlemez
- Her odakta ve molada yeni bir Japon atasözü, 233 tanesi bitmeden tekrar etmez
- Konuya göre kayıt ve son 7 günün raporu
- Kalan süre sekme başlığında da görünür
- Kayıtlar bilgisayarından çıkmaz

## Kurulum

zsh gerekir. Bildirimler için Linux'ta `notify-send` (libnotify) kullanılır, yoksa yalnızca terminal zili çalar.

```sh
git clone https://github.com/ChosenOneDevv/odak.git
cd odak
sh kur.sh
```

`~/.local/bin` altına kurulur, yönetici şifresi istemez. Kaldırmak için `sh kur.sh kaldir`.

## Kullanım

| Komut | Ne yapar |
|---|---|
| `odak` | 25 dakika odak, 5 dakika mola, sen çıkana kadar |
| `odak 50` | 50 dakika odak |
| `odak 45 10 3` | 45 dakika odak, 10 dakika mola, 3 tur |
| `odak 25 matematik` | Süreyi konusuyla kaydeder |
| `odak rapor` | Bugün, son 7 gün ve konular |

Sayaç açıkken **boşluk** duraklatır, **n** atlar, **q** çıkar.

![rapor](rapor.png)

Raporlardaki süreler örnektir.

## Ayarlar

| Değişken | Varsayılan |
|---|---|
| `ODAK_KAYIT` | `~/.local/state/odak/kayit.tsv` |
| `ODAK_SOZLER` | Programla gelen `sozler.txt` |

Kendi sözlerini kullanmak için her satıra bir tane yaz ve `ODAK_SOZLER` ile dosyanı göster:

```
七転び八起き|nana korobi ya oki|Yedi kez düş, sekiz kez kalk
```

## Notlar

- 24 bit renk destekleyen bir terminal ve Japonca karakter içeren bir yazı tipi (örneğin Noto Sans CJK) en iyi sonucu verir.
- Linux'ta denendi. macOS için bildirim desteği var ama henüz denenmedi.
- Atasözlerinin Türkçeleri bir sözlükten tek tek doğrulanmadı, bazıları birebir çeviri yerine anlamını verir. Hata görürsen düzeltmen sevindirir.

## Lisans

[MIT](LICENSE)
