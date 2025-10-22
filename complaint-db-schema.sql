-- Şikayet Takip Sistemi - Veritabanı Şeması

CREATE TABLE complaints (
    complaint_id INT PRIMARY KEY,
    customer_id INT,
    department VARCHAR(50), -- 'Teknik', 'Satış', 'Fatura', vb.
    description TEXT,
    status VARCHAR(20),     -- 'Açık', 'İşlemde', 'Çözüldü'
    created_at DATETIME,
    resolved_at DATETIME,
    satisfaction_rating INT -- 1-5 arası, NULL olabilir
);