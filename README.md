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

### Cách làm mỗi bài

1. Tự làm khoảng 8 phút, chỉ tra [kubernetes.io/docs](https://kubernetes.io/docs/).
2. Bấm **Check**. Vẫn bí thì xem **Show solution**, rồi tự gõ lại từ đầu.
3. Ghi lại bài phải xem lời giải, làm lại vào đầu buổi sau.

### Lộ trình 81 bài cốt lõi

Làm lần lượt từ trên xuống, từ dễ đến khó. Link mở thẳng bài khi lab đang chạy. Làm xong thì đổi `[ ]` thành `[x]`.

#### Chặng 1: Nền tảng

**Buổi 1: Pod, label, Secret**

- [ ] [Run an nginx Pod](http://localhost:7080/#/tasks/wl-pod) `wl-pod`
- [ ] [Read a value from a Secret](http://localhost:7080/#/tasks/wl-secret-decode) `wl-secret-decode`
- [ ] [Find and change Pods by label](http://localhost:7080/#/tasks/wl-labels) `wl-labels`
- [ ] [Work across namespaces](http://localhost:7080/#/tasks/wl-namespace) `wl-namespace`
- [ ] [Scale a Deployment](http://localhost:7080/#/tasks/wl-scale) `wl-scale`

**Buổi 2: Cấu hình và rollout**

- [ ] [ConfigMap as a file and an env var](http://localhost:7080/#/tasks/wl-configmap) `wl-configmap`
- [ ] [Secret as env vars and a volume](http://localhost:7080/#/tasks/wl-secret) `wl-secret`
- [ ] [Recreate instead of rolling update](http://localhost:7080/#/tasks/wl-recreate) `wl-recreate`
- [ ] [Roll back a broken rollout](http://localhost:7080/#/tasks/wl-rollout) `wl-rollout`
- [ ] [Canary release with two Deployments](http://localhost:7080/#/tasks/wl-canary) `wl-canary`

**Buổi 3: Job, DaemonSet, probe**

- [ ] [Job and CronJob](http://localhost:7080/#/tasks/wl-jobs) `wl-jobs`
- [ ] [CronJob that never runs](http://localhost:7080/#/tasks/wl-cronjob-fix) `wl-cronjob-fix`
- [ ] [DaemonSet on every node](http://localhost:7080/#/tasks/wl-daemonset) `wl-daemonset`
- [ ] [Wait for a dependency with an init container](http://localhost:7080/#/tasks/wl-init) `wl-init`
- [ ] [Startup, liveness and readiness probes](http://localhost:7080/#/tasks/wl-probes) `wl-probes`

**Buổi 4: Xếp lịch Pod**

- [ ] [Pin Pods with nodeSelector and node affinity](http://localhost:7080/#/tasks/wl-node-affinity) `wl-node-affinity`
- [ ] [Taint a node and tolerate it](http://localhost:7080/#/tasks/wl-taints) `wl-taints`
- [ ] [Fix Pods stuck in Pending](http://localhost:7080/#/tasks/wl-pending) `wl-pending`
- [ ] [PriorityClass and preemption](http://localhost:7080/#/tasks/wl-priority) `wl-priority`
- [ ] [Spread replicas across nodes](http://localhost:7080/#/tasks/wl-spread) `wl-spread`

**Buổi 5: Tài nguyên và HPA**

- [ ] [Autoscale a Deployment on CPU](http://localhost:7080/#/tasks/wl-hpa) `wl-hpa`
- [ ] [HPA targets show unknown](http://localhost:7080/#/tasks/wl-hpa-unknown) `wl-hpa-unknown`
- [ ] [Slow down an HPA's scale-down](http://localhost:7080/#/tasks/wl-hpa-behavior) `wl-hpa-behavior`
- [ ] [LimitRange and ResourceQuota](http://localhost:7080/#/tasks/wl-quota) `wl-quota`
- [ ] [PodDisruptionBudget for a Deployment](http://localhost:7080/#/tasks/wl-pdb) `wl-pdb`
- [ ] [StatefulSet with stable storage](http://localhost:7080/#/tasks/wl-statefulset) `wl-statefulset`

#### Chặng 2: Storage và mạng

**Buổi 6: Volume**

- [ ] [Pick the access mode](http://localhost:7080/#/tasks/st-access-modes) `st-access-modes`
- [ ] [Share files between containers](http://localhost:7080/#/tasks/st-emptydir) `st-emptydir`
- [ ] [Keep a volume's data after its claim](http://localhost:7080/#/tasks/st-reclaim) `st-reclaim`
- [ ] [PersistentVolume, claim and Pod](http://localhost:7080/#/tasks/st-pvc) `st-pvc`
- [ ] [Dynamic provisioning end to end](http://localhost:7080/#/tasks/st-dynamic) `st-dynamic`
- [ ] [New default StorageClass](http://localhost:7080/#/tasks/st-storageclass) `st-storageclass`

**Buổi 7: Sửa lỗi volume**

- [ ] [PVC waits for its first consumer](http://localhost:7080/#/tasks/st-wffc) `st-wffc`
- [ ] [Two default StorageClasses](http://localhost:7080/#/tasks/st-two-defaults) `st-two-defaults`
- [ ] [Pod Pending on a local volume](http://localhost:7080/#/tasks/st-local-pv) `st-local-pv`
- [ ] [PVC stuck in Pending](http://localhost:7080/#/tasks/st-pending-pvc) `st-pending-pvc`
- [ ] [Reuse a Released volume](http://localhost:7080/#/tasks/st-released) `st-released`

**Buổi 8: Service và DNS**

- [ ] [Expose a Deployment inside the cluster](http://localhost:7080/#/tasks/nw-clusterip) `nw-clusterip`
- [ ] [Expose a Deployment on every node](http://localhost:7080/#/tasks/nw-nodeport) `nw-nodeport`
- [ ] [Headless Service DNS](http://localhost:7080/#/tasks/nw-headless) `nw-headless`
- [ ] [DNS names of Services and Pods](http://localhost:7080/#/tasks/nw-dns-names) `nw-dns-names`
- [ ] [Service with no endpoints](http://localhost:7080/#/tasks/nw-readiness) `nw-readiness`
- [ ] [Forward a domain in CoreDNS](http://localhost:7080/#/tasks/nw-dns-forward) `nw-dns-forward`

**Buổi 9: Ingress và Gateway API**

- [ ] [Route two paths with an Ingress](http://localhost:7080/#/tasks/nw-ingress-rules) `nw-ingress-rules`
- [ ] [Serve an Ingress over TLS](http://localhost:7080/#/tasks/nw-ingress-tls) `nw-ingress-tls`
- [ ] [Route traffic with a Gateway and an HTTPRoute](http://localhost:7080/#/tasks/nw-gateway-routes) `nw-gateway-routes`
- [ ] [Send 20% of traffic to the canary](http://localhost:7080/#/tasks/nw-gateway-canary) `nw-gateway-canary`
- [ ] [Add HTTPS and redirect HTTP to it](http://localhost:7080/#/tasks/nw-gateway-https) `nw-gateway-https`
- [ ] [Migrate an Ingress to Gateway API](http://localhost:7080/#/tasks/nw-gateway-migrate) `nw-gateway-migrate`

**Buổi 10: NetworkPolicy**

- [ ] [Let only the frontend and monitoring reach the API](http://localhost:7080/#/tasks/nw-netpol-ingress) `nw-netpol-ingress`
- [ ] [The backend may only talk to the database](http://localhost:7080/#/tasks/nw-netpol-egress) `nw-netpol-egress`
- [ ] [The policy lets in too much](http://localhost:7080/#/tasks/nw-netpol-and-or) `nw-netpol-and-or`
- [ ] [Apply the least-privilege policy](http://localhost:7080/#/tasks/nw-netpol-pick) `nw-netpol-pick`
- [ ] [Default-deny a namespace but keep DNS](http://localhost:7080/#/tasks/nw-netpol-lockdown) `nw-netpol-lockdown`

#### Chặng 3: Quản trị cụm

**Buổi 11: RBAC và chứng chỉ**

- [ ] [Who am I, and what may they do](http://localhost:7080/#/tasks/ar-whoami) `ar-whoami`
- [ ] [A ClusterRole for one namespace](http://localhost:7080/#/tasks/ar-rolebinding-scope) `ar-rolebinding-scope`
- [ ] [Read-only ClusterRole for auditors](http://localhost:7080/#/tasks/ar-clusterrole) `ar-clusterrole`
- [ ] [ServiceAccount with least privilege](http://localhost:7080/#/tasks/ar-rbac) `ar-rbac`
- [ ] [New user through the Certificates API](http://localhost:7080/#/tasks/ar-csr-user) `ar-csr-user`
- [ ] [Check and renew kubeadm certificates](http://localhost:7080/#/tasks/ar-certs) `ar-certs`

**Buổi 12: Helm, Kustomize, CRD, etcd**

- [ ] [Install, upgrade and roll back a chart](http://localhost:7080/#/tasks/ar-helm-install) `ar-helm-install`
- [ ] [Use a chart without Helm](http://localhost:7080/#/tasks/ar-helm-template) `ar-helm-template`
- [ ] [Kustomize overlay for production](http://localhost:7080/#/tasks/ar-kustomize) `ar-kustomize`
- [ ] [Install a CRD and create a resource](http://localhost:7080/#/tasks/ar-crd) `ar-crd`
- [ ] [Install an operator and let it build the app](http://localhost:7080/#/tasks/ar-operator) `ar-operator`
- [ ] [etcd backup and restore](http://localhost:7080/#/tasks/ar-etcd) `ar-etcd`

#### Chặng 4: Sửa lỗi

**Buổi 13: Ứng dụng và node**

- [ ] [Events of a failing Pod](http://localhost:7080/#/tasks/tr-events) `tr-events`
- [ ] [Find the hungriest Pods](http://localhost:7080/#/tasks/tr-top-pod) `tr-top-pod`
- [ ] [Pod in CrashLoopBackOff](http://localhost:7080/#/tasks/tr-crashloop) `tr-crashloop`
- [ ] [Container keeps getting killed](http://localhost:7080/#/tasks/tr-oomkilled) `tr-oomkilled`
- [ ] [Stream a log file with a sidecar](http://localhost:7080/#/tasks/tr-sidecar-logs) `tr-sidecar-logs`
- [ ] [Drain a node for maintenance](http://localhost:7080/#/tasks/tr-drain) `tr-drain`
- [ ] [Service without backends](http://localhost:7080/#/tasks/tr-service) `tr-service`

**Buổi 14: Cụm hỏng**

- [ ] [DNS lookups fail in Pods](http://localhost:7080/#/tasks/tr-coredns) `tr-coredns`
- [ ] [New Services don't route](http://localhost:7080/#/tasks/tr-kube-proxy) `tr-kube-proxy`
- [ ] [Pods stuck in Pending](http://localhost:7080/#/tasks/tr-scheduler) `tr-scheduler`
- [ ] [Deployments create no Pods](http://localhost:7080/#/tasks/tr-controller-manager) `tr-controller-manager`
- [ ] [Worker node NotReady](http://localhost:7080/#/tasks/tr-kubelet) `tr-kubelet`
- [ ] [Pods stuck in ContainerCreating](http://localhost:7080/#/tasks/tr-cni) `tr-cni`
- [ ] [API server down](http://localhost:7080/#/tasks/tr-apiserver) `tr-apiserver`
- [ ] [Control plane down, find the logs](http://localhost:7080/#/tasks/tr-etcd) `tr-etcd`

#### Chặng 5: kubeadm (tự dựng cụm)

Lab chưa có bài về `kubeadm init`, `join` và `upgrade`, nhưng chương trình thi có. Tự làm trên 2-3 máy ảo Linux, gõ tay từng lệnh:

- [ ] [Dựng cụm](https://kubernetes.io/docs/setup/production-environment/tools/kubeadm/create-cluster-kubeadm/) ở phiên bản thấp hơn đề thi một bậc: `kubeadm init`, cài CNI (ví dụ Calico), `kubeadm join` worker
- [ ] [Nâng cấp cụm](https://kubernetes.io/docs/tasks/administer-cluster/kubeadm/kubeadm-upgrade/): control plane trước, sau đó từng worker
- [ ] Đọc hiểu [control plane nhiều node (HA)](https://kubernetes.io/docs/setup/production-environment/tools/kubeadm/high-availability/)

#### Chặng 6: Thi thử

- [ ] Bấm **Start exam** (mặc định 16 câu, 120 phút), không xem lời giải
- [ ] Phần nào điểm thấp thì làm tiếp các bài còn lại của phần đó
- [ ] Đạt trên 80% ở 3 lần thi thử liên tiếp (điểm đậu là 66%)
- [ ] Làm 2 lượt [killer.sh](https://killer.sh) kèm theo khi mua đề thi (gói `CKA-SINGLE` không kèm)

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

## Cách dạy (ghi nhớ cho trợ lý AI)

Phần này dành cho trợ lý AI đọc khi người học nói "dạy buổi N". Làm đúng cách dưới đây, không hỏi lại.

1. **Buổi N** lấy theo mục "Lộ trình 81 bài cốt lõi" ở trên. Buổi 2 là `wl-configmap`, `wl-secret`, `wl-recreate`, `wl-rollout`, `wl-canary`.
2. **Mỗi buổi gồm:**
   - Mục tiêu buổi và vì sao kỹ năng này cần trong đề thi.
   - Khái niệm ngắn: đối tượng là gì, nó nằm ở đâu trong cụm.
   - Lệnh từng bước, mỗi lệnh có giải thích **vì sao** dùng.
   - Bảng viết tắt các cờ và từ viết tắt xuất hiện trong buổi đó.
   - Ví dụ chạy được trên lab, kèm kết quả mong đợi.
   - Bài tập tự làm, kèm cách kiểm tra bằng lệnh.
   - Lỗi hay gặp và cách xử lý.
3. **Bảng viết tắt** luôn có, kể cả khi đã dạy ở buổi trước. Ví dụ: `-n` (namespace), `-l` (label selector), `-o` (output), `-f` (file), `-it`, `--dry-run=client`, `deploy`, `svc`, `cm`, `ns`.
4. **Dịch đề trước khi dạy.** Nếu đề bài trên lab bằng tiếng Anh, dịch nguyên văn đề sang tiếng Việt và để ở đầu buổi, trước mọi lệnh. Giữ nguyên tên tài nguyên, namespace, tên container, image và các giá trị trong đề, không dịch những thứ đó. Sau đó mới đối chiếu từng yêu cầu của đề với lệnh.
5. **Nhắc đọc đề trước.** Namespace và tên tài nguyên lấy từ đề thi của bài, không đoán. Cần nhớ `ssh` vào đúng node trong đề trước khi gõ `kubectl`.
6. **Giọng điệu:** tiếng Việt, ngắn, từng bước. Giải thích "vì sao" trước "làm gì".
7. **Sau buổi:** nhắc người học tự làm lại các bài trong buổi, đánh `[x]` khi làm xong.

## Nguồn

Bài tập, lời giải và giao diện thuộc [MohamedAljoke/cka-sim](https://github.com/MohamedAljoke/cka-sim). Repo này chỉ chứa cấu hình để chạy, image được tải từ đó.
