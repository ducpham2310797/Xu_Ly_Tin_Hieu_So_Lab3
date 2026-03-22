// ==========================================
// SCINOTE: CAU (B2) - GOM CHUNG DO THI SO SANH
// ==========================================
// Su dung duong dan tuyet doi ma ban da xac nhan chay thanh cong
exec('E:/HCMUT/HK261/Xu_Ly_Tin_Hieu_So/Lab/Lab3/Additional Exercise/dsp_functions.sci', -1); 

// 1. Khoi tao tin hieu goc x(n)
n_a = -5:5;
xn = [0, 0, 0, 1/3, 2/3, 1, 1, 1, 1, 0, 0]; 
xorigin = 6;

// 2. Thuc hien cac phep bien doi theo thu tu cau b2
// Buoc 1: Dich tre (Delay) 4 mau -> v2(n) = x(n-4)
[v2, org_v2] = delay(xn, xorigin, 4);
n_v2 = (1:length(v2)) - org_v2;

// Buoc 2: Gap tin hieu (Fold) -> y2(n) = v2(-n) = x(-n-4)
[y2, org_y2] = fold(v2, org_v2);
n_y2 = (1:length(y2)) - org_y2;

// 3. Ve chung mot cua so (3 hang, 1 cot)
clf(); // Xoa cua so do thi cu

// --- Do thi 1: Tin hieu goc x(n) ---
subplot(3, 1, 1);
plot2d3(n_a, xn, style=2); plot(n_a, xn, 'ro');
ax = gca(); ax.x_location = "origin"; xgrid();
xtitle('1. Tin hieu goc x(n)', 'n', 'Bien do');

// --- Do thi 2: Tin hieu da tre (Delay) ---
subplot(3, 1, 2);
plot2d3(n_v2, v2, style=3); plot(n_v2, v2, 'ro');
ax = gca(); ax.x_location = "origin"; xgrid();
xtitle('2. Tin hieu tre v2(n) = x(n-4)', 'n', 'Bien do');

// --- Do thi 3: Ket qua cuoi cung (Fold) ---
subplot(3, 1, 3);
plot2d3(n_y2, y2, style=5); plot(n_y2, y2, 'ro');
ax = gca(); ax.x_location = "origin"; xgrid();
xtitle('3. Ket qua cuoi cung y2(n) = x(-n-4)', 'n', 'Bien do');
