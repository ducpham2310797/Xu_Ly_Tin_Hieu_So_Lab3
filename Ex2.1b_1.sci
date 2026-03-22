// ==========================================
// SCINOTE: CAU (B1) - GOM CHUNG DO THI SO SANH
// ==========================================
// Dung duong dan ma ban da xac nhan chay thanh cong
exec('E:/HCMUT/HK261/Xu_Ly_Tin_Hieu_So/Lab/Lab3/Additional Exercise/dsp_functions.sci', -1); 

// 1. Khoi tao tin hieu goc x(n)
n_a = -5:5;
xn = [0, 0, 0, 1/3, 2/3, 1, 1, 1, 1, 0, 0]; 
xorigin = 6;

// 2. Thuc hien cac phep bien doi
// Buoc 1: Gap tin hieu (Fold) -> v1(n) = x(-n)
[v1, org_v1] = fold(xn, xorigin);
n_v1 = (1:length(v1)) - org_v1;

// Buoc 2: Dich tre (Delay) 4 mau -> y1(n) = x(-n+4)
[y1, org_y1] = delay(v1, org_v1, 4);
n_y1 = (1:length(y1)) - org_y1;

// 3. Ve chung mot cua so (3 hang, 1 cot)
clf(); // Xoa cua so do thi cu

// --- Do thi 1: Tin hieu goc ---
subplot(3, 1, 1);
plot2d3(n_a, xn, style=2); plot(n_a, xn, 'ro');
ax = gca(); ax.x_location = "origin"; xgrid();
xtitle('1. Tin hieu goc x(n)', 'n', 'Bien do');

// --- Do thi 2: Tin hieu dao (Fold) ---
subplot(3, 1, 2);
plot2d3(n_v1, v1, style=3); plot(n_v1, v1, 'ro');
ax = gca(); ax.x_location = "origin"; xgrid();
xtitle('2. Tin hieu dao v1(n) = x(-n)', 'n', 'Bien do');

// --- Do thi 3: Tin hieu dich (Delay) ---
subplot(3, 1, 3);
plot2d3(n_y1, y1, style=5); plot(n_y1, y1, 'ro');
ax = gca(); ax.x_location = "origin"; xgrid();
xtitle('3. Ket qua cuoi cung y1(n) = x(-n+4)', 'n', 'Bien do');
