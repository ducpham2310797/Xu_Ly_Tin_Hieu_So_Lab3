// ==========================================
// SCINOTE: BAI 2.2 - CAU (D), (E), (F)
// ==========================================
exec('E:/HCMUT/HK261/Xu_Ly_Tin_Hieu_So/Lab/Lab3/Additional Exercise/dsp_functions.sci', -1); 

// 0. Khoi tao lai tin hieu goc x(n)
n_idx = -5:5;
xn_base = zeros(1, length(n_idx));
// Gan gia tri: x(-1)=1, x(0)=1, x(1)=1, x(2)=1, x(3)=0.5, x(4)=0.5
xn_base(n_idx == -1) = 1;
xn_base(n_idx == 0) = 1;
xn_base(n_idx == 1) = 1;
xn_base(n_idx == 2) = 1;
xn_base(n_idx == 3) = 0.5;
xn_base(n_idx == 4) = 0.5;

// --- CAU (d): x(n) * u(2-n) ---
yd = zeros(1, length(n_idx));
for i = 1:length(n_idx)
    n = n_idx(i);
    u_2n = 0; if (2-n) >= 0 then u_2n = 1; end
    yd(i) = xn_base(i) * u_2n;
end

// --- CAU (e): x(n-1) * delta(n-3) ---
ye = zeros(1, length(n_idx));
for i = 1:length(n_idx)
    n = n_idx(i);
    // delta(n-3) chi bang 1 khi n=3
    if n == 3 then
        // Gia tri la x(3-1) = x(2)
        ye(i) = xn_base(n_idx == 2);
    else
        ye(i) = 0;
    end
end

// --- CAU (f): x(n^2) ---
yf = zeros(1, length(n_idx));
for i = 1:length(n_idx)
    n = n_idx(i);
    n_sq = n^2;
    // Kiem tra xem n^2 co nam trong dai du lieu cua xn_base khong
    if or(n_idx == n_sq) then
        yf(i) = xn_base(n_idx == n_sq);
    else
        yf(i) = 0;
    end
end

// 3. Ve do thi gom 3 cau vao 1 cua so
clf();
subplot(3,1,1); plot2d3(n_idx, yd, 2); plot(n_idx, yd, 'ro'); xgrid();
xtitle('d) x(n)u(2-n) - Triet tieu phan n > 2', 'n');

subplot(3,1,2); plot2d3(n_idx, ye, 3); plot(n_idx, ye, 'ro'); xgrid();
xtitle('e) x(n-1)delta(n-3) - Lay mau tai n=3', 'n');

subplot(3,1,3); plot2d3(n_idx, yf, 5); plot(n_idx, yf, 'ro'); xgrid();
xtitle('f) x(n^2) - Bien doi thoi gian phi tuyen', 'n');
