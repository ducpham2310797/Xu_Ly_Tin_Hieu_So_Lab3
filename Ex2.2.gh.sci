
// ==========================================
// SCINOTE: BAI 2.2 - CAU (G, H) THEO HINH P2.2
// ==========================================
exec('E:/HCMUT/HK261/Xu_Ly_Tin_Hieu_So/Lab/Lab3/Additional Exercise/dsp_functions.sci', -1); 

// 1. Khoi tao dung tin hieu x(n) tu hinh P2.2
n_idx = -5:5;
xn = zeros(1, length(n_idx));
xn(n_idx == -1) = 1;
xn(n_idx == 0) = 1;
xn(n_idx == 1) = 1;
xn(n_idx == 2) = 1;
xn(n_idx == 3) = 0.5;
xn(n_idx == 4) = 0.5;

// 2. Tinh toan phan chan (xe) va phan le (xo)
n_res = -4:4;
xe = zeros(1, length(n_res));
xo = zeros(1, length(n_res));

for i = 1:length(n_res)
    n = n_res(i);
    
    // Lay gia tri x(n)
    v_n = 0;
    idx_n = find(n_idx == n);
    if idx_n <> [] then v_n = xn(idx_n); end
    
    // Lay gia tri x(-n)
    v_inv = 0;
    idx_inv = find(n_idx == -n);
    if idx_inv <> [] then v_inv = xn(idx_inv); end
    
    xe(i) = 0.5 * (v_n + v_inv);
    xo(i) = 0.5 * (v_n - v_inv);
end

// 3. Ve do thi giong het mau tham khao
clf();
subplot(2,1,1);
plot2d3(n_res, xe, style=2); plot(n_res, xe, 'bo'); // Mau xanh
ax = gca(); ax.x_location = "origin"; xgrid();
xtitle('Do thi thanh phan chan cua y(n)', 'n', 'x_e(n)');

subplot(2,1,2);
plot2d3(n_res, xo, style=5); plot(n_res, xo, 'ro'); // Mau do
ax = gca(); ax.x_location = "origin"; xgrid();
xtitle('Do thi thanh phan le cua y(n)', 'n', 'x_o(n)');

// In sequence ra console de kiem tra
disp("Sequence phan le xo(n):");
disp(xo);
