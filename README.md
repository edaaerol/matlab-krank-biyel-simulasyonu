# Krank-Biyel Mekanizması Simülasyonu (MATLAB)

Bu çalışma, belirli geometrik ölçülere ve devir hızına sahip bir **krank-biyel mekanizmasının** kinematik analizini ve etkileşimli 2 boyutlu animasyonunu MATLAB ortamında görselleştirmek amacıyla hazırlanmıştır.

## ⚙️ Mekanizma Parametreleri

| Parametre | Sembol | Değer |
| :--- | :---: | :--- |
| **Krank Uzunluğu** | r | 10 cm |
| **Biyel Uzunluğu** | L | 50 cm |
| **Varsayılan Devir** | N | 1500 devir/dakika (ω ≈ 157.08 rad/s) |
| **Toplam Strok Boyu** | S | 20 cm (2r) |
| **Alt / Üst Ölü Nokta** | AÖN / ÜÖN | 40 cm / 60 cm |

## 📐 Temel Hareket Denklemleri

Pistonun (B) krank açısına (θ) bağlı anlık konumu ve hızı şu denklemlerle hesaplanır:

* **Konum:**
  `x(θ) = r * cos(θ) + √(L² - r² * sin²(θ))`

* **Hız:**
  `v(θ) = -r * ω * [ sin(θ) + (r * sin(2θ)) / (2 * √(L² - r² * sin²(θ))) ]`

## ✨ Özellikler

* **Ölçekli 2B Animasyon:** Krank, biyel kolu, piston ve silindir cidarları birebir oranlı çizilir.
* **Canlı Grafikler:** Alt panelde pistonun konum (x-θ) ve hız (v-θ) değişimleri anlık işaretçiyle takip edilir.
* **Etkileşimli Kontroller:**
  * Animasyonu durdurma ve başlatma
  * Devir hızını **100 – 3000 d/d** aralığında değiştirme
  * Ağır çekim (slow-motion) oranını ayarlama

## 🚀 Nasıl Çalıştırılır?

1. `krank_biyel_animasyon.m` dosyasını bilgisayarınıza indirin ve MATLAB'de açın.
2. Dosya adının `krank_biyel_animasyon.m` olduğundan emin olun.
3. Üst menüden **Run** butonuna basın (veya `F5` tuşunu kullanın).
4. Klasör uyarısı çıkarsa **Change Folder** seçeneğine tıklayın.

## 📸 Ekran Görüntüsü

<img width="791" height="514" alt="image" src="https://github.com/user-attachments/assets/d6135582-bbe3-4025-9651-f895e2f89b38" />
<img width="782" height="503" alt="Ekran görüntüsü 2026-12-18 000718" src="https://github.com/user-attachments/assets/3b7a2f3e-1426-4c61-bb2d-7ae617c60163" />

