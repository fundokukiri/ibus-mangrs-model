# Model dự đoán cho MăngRS

Repo dữ liệu riêng của bộ gõ tiếng Việt MăngRS ([ibus-mangrs](https://github.com/fundokukiri/ibus-mangrs)).
Tách ra khỏi repo mã nguồn để zip mã nguồn nhẹ (model ~100 MB) và để model lên đời độc lập
với bộ gõ.

## Nội dung

- `model/mangrs-ngram-v1.1.bin.part000` … `part095` — model n-gram, 96 phần 1 MiB
  (giới hạn file của GitHub). Tổng: 99.999.854 byte.
- `merge_chunks.sh` — nối các phần thành một file model, các phần giữ nguyên.
- `split_chunks.sh` — cắt một file model thành các phần 1 MiB (dùng khi phát hành bản mới).

## Dùng

Cách thường dùng: mở cửa sổ cài đặt MăngRS, bật **Gợi ý từ khi gõ**, bấm **Tải về** — ứng dụng
tự tải, nối và đặt file vào `~/.config/ibus-mangrs/model/`.

Bằng tay:

```sh
git clone https://github.com/fundokukiri/ibus-mangrs-model
./ibus-mangrs-model/merge_chunks.sh /tmp/model
install -Dm644 /tmp/model/mangrs-ngram-v1.1.bin ~/.config/ibus-mangrs/model/
```

Engine cũng nhận `MANGRS_MODEL_PATH=/đường/dẫn/model.bin`. Nhiều bản trong
`~/.config/ibus-mangrs/model/` thì bản có số phiên bản cao nhất được dùng.

Sau khi đặt file, chạy `ibus restart` (hoặc đổi một mục bất kỳ trong cửa sổ cài đặt để cấu hình
nạp lại).

## Nguồn dữ liệu và giấy phép

Model được đếm từ bảy bộ văn bản dưới đây, tổng khoảng 2,5 GB, dựng bằng script huấn luyện
`ngram-mangrs.py` (đếm n-gram 3 bậc, cắt tỉa theo tỉ lệ đếm/backoff, ngưỡng 100 MB):

| Nguồn | Nội dung | Lấy từ |
| :--- | :--- | :--- |
| `vie_mixed_2014_1M` | tiếng Việt hỗn hợp | Leipzig Corpora Collection |
| `vie_news_2020_1M` | tin tức tiếng Việt | Leipzig Corpora Collection |
| `eng_web_2014_1M` | tiếng Anh, văn bản web | Leipzig Corpora Collection |
| `eng_news_2015_1M` | tin tức tiếng Anh | Leipzig Corpora Collection |
| `eng_news_2020_1M` | tin tức tiếng Anh | Leipzig Corpora Collection |
| `eng_wikipedia_2016_1M` | Wikipedia tiếng Anh rút gọn | Leipzig Corpora Collection |
| `viwiki-latest-pages-articles` | toàn bộ Wikipedia tiếng Việt | dumps.wikimedia.org |

Sáu bộ Leipzig tải từ `downloads.wortschatz-leipzig.de/corpora/`, bản dump Wikipedia từ
`dumps.wikimedia.org/viwiki/`.

**Ghi công.** Văn bản Wikipedia dùng theo giấy phép CC BY-SA 4.0, cần giữ phần ghi công
Wikipedia khi phát hành lại. Mỗi bộ của Leipzig Corpora Collection có trang giấy phép riêng
(phần lớn là CC BY 4.0); phải đọc đúng trang của từng bộ và ghi lại ở đây trước khi dựng và
phát hành một bản model mới.

Bảng n-gram trong repo này là dữ liệu phái sinh từ các nguồn trên, phát hành kèm bộ gõ theo
GPL-3.0-or-later; giấy phép của văn bản gốc vẫn ràng buộc phần dữ liệu đó.

## Ghi chú

Model là dữ liệu nhị phân, không kèm mã nguồn. Bộ gõ vẫn chạy khi thiếu model — chỉ mất phần
gợi ý từ, bảng gợi ý còn emoji theo từ khóa.
