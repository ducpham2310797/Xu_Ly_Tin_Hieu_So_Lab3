// ==========================================================
// BAI TAP 2.6 (b) - VE DO THI CHI TIET CAC BUOC (1) DEN (5)
// ==========================================================

clear; clc; clf;

// n chay tu -5 den 7 de quan sat day du cac phep dich
n = -5:7; 

// 1. Ve do thi tin hieu x(n) [cite: 1289, 1305]
xn = (n >= 0 & n <= 3) * 1; 
subplot(3, 2, 1);
plot2d3(n, xn, style=2); plot(n, xn, 'ro');
xtitle("1. Tin hieu x(n)", "n", "x(n)"); xgrid();

// 2. Xac dinh va ve y(n) = T[x(n)] = x(n^2) [cite: 1289, 1369]
yn = zeros(1, length(n));
for i = 1:length(n)
    n_sq = n(i)^2;
    idx = find(n == n_sq);
    if idx <> [] then yn(i) = xn(idx); end
end
subplot(3, 2, 2);
plot2d3(n, yn, style=5); plot(n, yn, 'ro');
xtitle("2. y(n) = x(n^2)", "n", "y(n)"); xgrid();

// 3. Ve do thi y2'(n) = y(n - 2) (Dich tre ngo ra) [cite: 1289, 1394, 1396]
k = 2;
yn_shifted = [zeros(1, k), yn(1:$-k)];
subplot(3, 2, 3);
plot2d3(n, yn_shifted, style=3); plot(n, yn_shifted, 'ro');
xtitle("3. y_2''(n) = y(n-2)", "n", "y_2''(n)"); xgrid();

// 4. Xac dinh va ve x2(n) = x(n - 2) (Dich tre ngo vao) 
x2n = [zeros(1, k), xn(1:$-k)];
subplot(3, 2, 4);
plot2d3(n, x2n, style=2); plot(n, x2n, 'ro');
xtitle("4. x_2(n) = x(n-2)", "n", "x_2(n)"); xgrid();

// 5. Xac dinh va ve y2(n) = T[x2(n)] = x2(n^2) 
y2n = zeros(1, length(n));
for i = 1:length(n)
    n_sq = n(i)^2;
    idx = find(n == n_sq);
    if idx <> [] then y2n(i) = x2n(idx); end
end
subplot(3, 2, 5);
plot2d3(n, y2n, style=5); plot(n, y2n, 'ro');
xtitle("5. y_2(n) = T[x_2(n)]", "n", "y_2(n)"); xgrid();

// 6. Khung so sanh y2(n) va y(n-2) de ket luan 
subplot(3, 2, 6);
plot2d3(n, yn_shifted, style=3); plot(n, yn_shifted, 'ro');
plot2d3(n, y2n, style=5); plot(n, y2n, 'm*');
xtitle("6. So sanh y_2(n) va y(n-2)", "n", "Bien do"); xgrid();
hl = legend(['y(n-2)'; 'y_2(n)']);
