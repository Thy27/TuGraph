# TuGraph – Chương 5: Các chức năng của TuGraph

Các câu truy vấn Cypher dùng trong Chương 5 của tiểu luận *Tìm hiểu hệ quản trị cơ sở dữ liệu đồ thị TuGraph và triển khai mô hình mạng xã hội để phân tích quan hệ bạn bè* (môn Lý thuyết đồ thị, UEH).

Thực hiện: Lê Mai Thy

## Nội dung

| File | Nội dung |
|---|---|
| `01_quan_ly_du_lieu.cypher` | Mục 5.1: tạo đỉnh, tạo cạnh, cập nhật thuộc tính, xóa cạnh, xóa đỉnh (DETACH DELETE), truy xuất dữ liệu |
| `02_truy_van_du_lieu.cypher` | Mục 5.2: truy vấn một đỉnh, cạnh liên kết, quan hệ hai cấp, lọc theo tuổi, đếm và thống kê theo thành phố |
| `03_kiem_tra_du_lieu.cypher` | Kiểm tra dữ liệu trên TuGraph Browser: liệt kê nhãn, đếm đỉnh theo nhãn, đếm cạnh theo loại |

## Cách chạy

1. Chạy TuGraph 4.5.2 bằng Docker:
   ```
   docker run -d -p 7070:7070 -p 7687:7687 -p 9090:9090 --name tugraph_demo tugraph/tugraph-runtime-centos7:4.5.2
   ```
2. Mở `http://localhost:7070`, đăng nhập TuGraph Browser.
3. Nạp schema và dữ liệu mạng xã hội U01–U06 (nhãn `Person`, cạnh `FRIEND_OF`) theo Chương 4.
4. Chép từng câu trong file `.cypher` vào ô truy vấn rồi bấm chạy.

Lưu ý: các câu xóa trong `01_quan_ly_du_lieu.cypher` sẽ xóa cạnh U01→U02 và đỉnh U01. Chạy các truy vấn ở `02_truy_van_du_lieu.cypher` trên dữ liệu đầy đủ trước khi thử phần xóa.

## Tài liệu tham khảo

- TuGraph DB. *TuGraph documentation (Community Edition 4.5.2)*. https://tugraph-family.github.io/tugraph-db/en/4.5.2/guide
- Kirk, D. (2023). *Contemporary mathematics*. OpenStax. https://openstax.org/books/contemporary-mathematics/pages/12-key-concepts
