create table Kategori (
id int identity(1,1) primary key,
ad nvarchar(100) not null unique
);

create table satici(
id int identity(1,1) primary key, 
ad nvarchar(100) not null,
adres nvarchar(200)
);
CREATE TABLE Musteri (
    id INT IDENTITY(1,1) PRIMARY KEY,
    ad NVARCHAR(50) NOT NULL,
    soyad NVARCHAR(50) NOT NULL,
    email NVARCHAR(100) NOT NULL UNIQUE,
    sehir NVARCHAR(50),
    kayit_tarihi DATE NOT NULL
);
CREATE TABLE Urun (
    id INT IDENTITY(1,1) PRIMARY KEY,
    ad NVARCHAR(100) NOT NULL,
    fiyat DECIMAL(10,2) NOT NULL CHECK (fiyat >= 0),
    stok INT NOT NULL CHECK (stok >= 0),
    kategori_id INT NOT NULL,
    satici_id INT NOT NULL,
    FOREIGN KEY (kategori_id) REFERENCES Kategori(id),
    FOREIGN KEY (satici_id) REFERENCES Satici(id)
);	
CREATE TABLE Siparis (
    id INT IDENTITY(1,1) PRIMARY KEY,
    musteri_id INT NOT NULL,
    tarih DATETIME NOT NULL,
    toplam_tutar DECIMAL(10,2) NOT NULL CHECK (toplam_tutar >= 0),
    odeme_turu NVARCHAR(20) NOT NULL CHECK (odeme_turu IN ('Kredi Kartý', 'EFT', 'Kapýda')),
    FOREIGN KEY (musteri_id) REFERENCES Musteri(id)
);
CREATE TABLE Siparis_Detay (
    id INT IDENTITY(1,1) PRIMARY KEY,
    siparis_id INT NOT NULL,
    urun_id INT NOT NULL,
    adet INT NOT NULL CHECK (adet > 0),
    fiyat DECIMAL(10,2) NOT NULL CHECK (fiyat >= 0),
    FOREIGN KEY (siparis_id) REFERENCES Siparis(id),
    FOREIGN KEY (urun_id) REFERENCES Urun(id)
);
INSERT INTO Kategori (ad) VALUES
('Elektronik'),
('Giyim'),
('Ev ve Yaþam'),
('Spor'),
('Kozmetik'),
('Kitap');

INSERT INTO Satici (ad, adres) VALUES
('FeritTEKNO', 'Ýstanbul'),
('ModaX', 'Ankara'),
('EvDünyasý', 'Ýzmir'),
('SporMerkezi', 'Bursa'),
('GüzellikMarket', 'Antalya'),
('KitapEvreni', 'Eskiþehir');

INSERT INTO Musteri (ad, soyad, email, sehir, kayit_tarihi) VALUES
('Ahmet', 'Yýlmaz', 'ahmet.yilmaz@gmail.com', 'Ýstanbul', '2024-01-10'),
('Ayþe', 'Demir', 'ayse.demir@hotmail.com', 'Ankara', '2024-02-05'),
('Mehmet', 'Kaya', 'mehmet.kaya@yahoo.com', 'Ýzmir', '2024-03-12'),
('Elif', 'Çetin', 'elif.cetin@gmail.com', 'Bursa', '2024-04-20'),
('Fatma', 'Arslan', 'fatma.arslan@gmail.com', 'Antalya', '2024-05-02'),
('Mert', 'Koç', 'mert.koc@gmail.com', 'Adana', '2024-06-15'),
('Zeynep', 'Aydýn', 'zeynep.aydin@gmail.com', 'Trabzon', '2024-07-10'),
('Hakan', 'Yýldýz', 'hakan.yildiz@gmail.com', 'Konya', '2024-08-01');

INSERT INTO Urun (ad, fiyat, stok, kategori_id, satici_id) VALUES
('Akýllý Telefon', 25000, 50, 1, 1),
('Bluetooth Kulaklýk', 1500, 80, 1, 1),
('Tiþört', 350, 120, 2, 2),
('Spor Ayakkabý', 2200, 60, 4, 4),
('Fondöten', 400, 70, 5, 5),
('Roman Kitabý', 120, 100, 6, 6),
('Kupa Takýmý', 180, 90, 3, 3),
('Süpürge', 850, 40, 3, 3),
('Dambýl Seti', 600, 30, 4, 4),
('Gömlek', 500, 80, 2, 2),
('Saç Kurutma Makinesi', 900, 25, 1, 1),
('Makyaj Fýrçasý', 250, 60, 5, 5);

INSERT INTO Siparis (musteri_id, tarih, toplam_tutar, odeme_turu) VALUES
(1, '2024-07-15', 26500, 'Kredi Kartý'),
(2, '2024-07-18', 900, 'EFT'),
(3, '2024-08-02', 470, 'Kapýda'),
(4, '2024-08-05', 2500, 'Kredi Kartý'),
(5, '2024-08-10', 120, 'Kapýda'),
(6, '2024-08-15', 2800, 'EFT'),
(7, '2024-08-20', 1500, 'Kredi Kartý'),
(1, '2024-08-25', 400, 'Kredi Kartý');

INSERT INTO Siparis_Detay (siparis_id, urun_id, adet, fiyat) VALUES
(1, 1, 1, 25000),   -- Ahmet akýllý telefon aldý
(1, 2, 1, 1500),    -- ayný sipariþte kulaklýk
(2, 11, 1, 900),    -- Ayþe saç kurutma makinesi
(3, 5, 1, 400),     -- Mehmet fondöten
(3, 12, 1, 70),     -- ayný sipariþte makyaj fýrçasý
(4, 4, 1, 2200),    -- Elif spor ayakkabý
(4, 10, 1, 300),    -- gömlek
(5, 6, 1, 120),     -- Fatma roman kitabý
(6, 7, 2, 180),     -- Mert kupa takýmý (2 adet)
(6, 8, 1, 850),     -- süpürge
(7, 9, 1, 600),     -- Zeynep dambýl seti
(8, 3, 1, 350);     -- Ahmet tiþört

SELECT TOP 5 M.ad, M.soyad, COUNT(S.id) AS SiparisSayisi
FROM Musteri M
JOIN Siparis S ON M.id = S.musteri_id
GROUP BY M.ad, M.soyad
ORDER BY SiparisSayisi DESC;

SELECT U.ad AS UrunAdi, SUM(SD.adet) AS ToplamAdet
FROM Urun U
JOIN Siparis_Detay SD ON U.id = SD.urun_id
GROUP BY U.ad
ORDER BY ToplamAdet DESC;

SELECT S.ad AS SaticiAdi, SUM(SD.adet * SD.fiyat) AS ToplamCiro
FROM Satici S
JOIN Urun U ON S.id = U.satici_id
JOIN Siparis_Detay SD ON U.id = SD.urun_id
GROUP BY S.ad
ORDER BY ToplamCiro DESC;

SELECT sehir, COUNT(id) AS MusteriSayisi
FROM Musteri
GROUP BY sehir
ORDER BY MusteriSayisi DESC;

SELECT K.ad AS KategoriAdi, SUM(SD.adet * SD.fiyat) AS ToplamSatis
FROM Kategori K
JOIN Urun U ON K.id = U.kategori_id
JOIN Siparis_Detay SD ON U.id = SD.urun_id
GROUP BY K.ad
ORDER BY ToplamSatis DESC;

SELECT 
    FORMAT(tarih, 'yyyy-MM') AS Ay, 
    COUNT(id) AS SiparisSayisi
FROM Siparis
GROUP BY FORMAT(tarih, 'yyyy-MM')
ORDER BY Ay;

SELECT 
    S.id AS SiparisID,
    M.ad + ' ' + M.soyad AS Musteri,
    U.ad AS Urun,
    SA.ad AS Satici,
    SD.adet,
    SD.fiyat,
    S.tarih,
    S.odeme_turu
FROM Siparis S
JOIN Musteri M ON S.musteri_id = M.id
JOIN Siparis_Detay SD ON S.id = SD.siparis_id
JOIN Urun U ON SD.urun_id = U.id
JOIN Satici SA ON U.satici_id = SA.id
ORDER BY S.tarih DESC;

SELECT U.ad AS UrunAdi
FROM Urun U
LEFT JOIN Siparis_Detay SD ON U.id = SD.urun_id
WHERE SD.urun_id IS NULL;


SELECT M.ad, M.soyad
FROM Musteri M
LEFT JOIN Siparis S ON M.id = S.musteri_id
WHERE S.id IS NULL;

SELECT TOP 3 K.ad AS KategoriAdi, SUM(SD.adet * SD.fiyat) AS ToplamKazanc
FROM Kategori K
JOIN Urun U ON K.id = U.kategori_id
JOIN Siparis_Detay SD ON U.id = SD.urun_id
GROUP BY K.ad
ORDER BY ToplamKazanc DESC;

SELECT id, musteri_id, tarih, toplam_tutar
FROM Siparis
WHERE toplam_tutar > (SELECT AVG(toplam_tutar) FROM Siparis)
ORDER BY toplam_tutar DESC;

SELECT DISTINCT M.ad, M.soyad
FROM Musteri M
JOIN Siparis S ON M.id = S.musteri_id
JOIN Siparis_Detay SD ON S.id = SD.siparis_id
JOIN Urun U ON SD.urun_id = U.id
JOIN Kategori K ON U.kategori_id = K.id
WHERE K.ad = 'Elektronik';
