# cka-test

Luyện thi **CKA** (chứng chỉ quản trị Kubernetes) trên máy Windows: 203 bài thực hành, thi thử có tính giờ và tự chấm điểm. Mỗi bài chạy trên cụm Kubernetes 3 node thật, làm trong terminal trên trình duyệt và `ssh` vào node giống thi thật.

Chưa biết Kubernetes thì nên học [CKAD](https://github.com/dungnt9/ckad-test) trước, CKA thiên về vận hành và sửa cụm.

## 1. Cài đặt (một lần)

Cần Windows 10/11 64-bit, nên có 16 GB RAM và trống 20 GB ổ cứng.

1. Bấm phím Windows, gõ `powershell`, chuột phải chọn **Run as administrator**, chạy lệnh dưới rồi **khởi động lại máy**:
   ```powershell
   wsl --install --no-distribution
   ```
2. Mở lại PowerShell, cài công cụ:
   ```powershell
   winget install -e --id Git.Git
   winget install -e --id Docker.DockerDesktop
   ```
3. Mở **Docker Desktop**, chấp nhận điều khoản, đợi báo **Engine running**.
4. Mở cửa sổ PowerShell **mới**, tải lab về:
   ```powershell
   cd ~
   git clone https://github.com/dungnt9/cka-test.git
   cd cka-test
   ```

## 2. Làm bài đầu tiên

```powershell
.\lab start
```

1. Khi hiện `Ready`, trình duyệt mở http://localhost:7080. Bấm **Start lab** để dựng cụm: lần đầu khoảng 10 phút, các lần sau khoảng 4 phút.
2. Chọn bài **Run an nginx Pod**. Trong terminal, vào node mà đề yêu cầu rồi làm bài:
   ```bash
   ssh cka-sim-control-plane
   kubectl -n wl-pod run web --image=nginx:1.27
   kubectl -n wl-pod get pods
   ```
3. Khi Pod `Running`, bấm **Check** để chấm điểm. Bí thì bấm **Show solution**.

Máy ban đầu của terminal **không có** `kubectl`, đúng như thi thật: luôn `ssh` vào node ghi trong đề trước. Cần quyền root thì dùng `sudo -i`.

### Tắt lab

Đóng trình duyệt **không** tắt lab, nó vẫn chạy ngầm và chiếm khoảng 4 GB RAM. Học xong thì chạy:

```powershell
.\lab stop
```

Lần sau `.\lab start` sẽ dựng một cụm mới, nên hãy làm xong bài đang dở trước khi tắt. Image đã tải và lịch sử được giữ lại.

## 3. Các lệnh

| Lệnh | Việc |
|---|---|
| `.\lab start` | Mở lab |
| `.\lab stop` | Tắt lab |
| `.\lab shell` | Mở terminal của lab ngoài trình duyệt |
| `.\lab status` | Xem lab có đang chạy không |
| `.\lab logs` | Xem log khi có lỗi |
| `.\lab reset` | Bỏ cụm hỏng, sau đó bấm **Start lab** để dựng cụm mới |
| `.\lab delete` | Gỡ lab, xóa cả image và lịch sử |

## 4. Cách học

| Phần | Số bài | Tỉ lệ trong đề thật |
|---|---|---|
| Troubleshooting (sửa lỗi) | 36 | 30% |
| Cluster Architecture (cài đặt, etcd, RBAC, chứng chỉ) | 46 | 25% |
| Services & Networking | 52 | 20% |
| Workloads & Scheduling | 47 | 15% |
| Storage | 22 | 10% |

1. Học **Workloads**, **Storage**, **Networking** trước, rồi **Architecture**, cuối cùng **Troubleshooting**.
2. Tự làm trước, bí thì tra [kubernetes.io/docs](https://kubernetes.io/docs/), sau cùng mới xem lời giải.
3. Làm được phần lớn các bài thì bấm **Start exam** để thi thử (mặc định 16 câu, 120 phút), không xem lời giải.

Điểm đậu là 66%. Nên thi khi đạt trên 80% ở 3 lần thi thử liên tiếp.

## 5. Khi gặp lỗi

| Hiện tượng | Cách xử lý |
|---|---|
| `... is not recognized` | Mở cửa sổ PowerShell mới, vẫn lỗi thì khởi động lại máy |
| `Docker is not running` | Mở Docker Desktop, đợi **Engine running** |
| Docker báo thiếu WSL hoặc virtualization | Chạy `wsl --update`, hoặc bật **Virtualization** trong BIOS |
| `port is already allocated` | Tắt chương trình đang dùng cổng 7080 |
| `kubectl: command not found` | Bạn chưa `ssh` vào node ghi trong đề |
| Máy chậm | Tắt lab CKAD và các container khác, chỉ mở một lab mỗi lúc |
| Cụm hỏng | `.\lab reset`, rồi bấm **Start lab** |

Lab có Docker và cụm riêng, nên không ảnh hưởng tới các cụm hay container khác trên máy.

## 6. Muốn sửa lab

| Muốn đổi | Sửa ở đâu |
|---|---|
| Cổng 7080 | `lab/compose.yaml` (dòng `7080:80`) và `$url` trong `lab/lab.ps1` |
| Bản đề mới hơn | Mã `sha256` của `cka-sim-lab` và `cka-sim-app` trong `lab/compose.yaml`, đổi cả hai cùng lúc |
| Lệnh `.\lab` | `lab/lab.ps1` |

Áp dụng: `.\lab stop` rồi `.\lab start`. Lấy mã `sha256` mới nhất (dòng `Digest`):

```powershell
docker buildx imagetools inspect ghcr.io/mohamedaljoke/cka-sim-lab:main
docker buildx imagetools inspect ghcr.io/mohamedaljoke/cka-sim-app:main
```

Lưu thay đổi lên GitHub:

```powershell
git add .
git commit -m "Mo ta thay doi"
git push
```

## Nguồn

Bài tập, lời giải và giao diện thuộc [MohamedAljoke/cka-sim](https://github.com/MohamedAljoke/cka-sim). Repo này chỉ chứa cấu hình để chạy, image được tải từ đó.
