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

## Ghi chú

Model là dữ liệu nhị phân, không kèm mã nguồn. Bộ gõ vẫn chạy khi thiếu model — chỉ mất phần
gợi ý từ, bảng gợi ý còn emoji theo từ khóa.
