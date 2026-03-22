// ==========================================
// SCINOTE: BAI 2.2 - BIEN DOI TIN HIEU
// ==========================================
exec('E:/HCMUT/HK261/Xu_Ly_Tin_Hieu_So/Lab/Lab3/Additional Exercise/dsp_functions.sci', -1); 

// 0. Khoi tao tin hieu goc x(n) tu hinh P2.2
// n chay tu -2 den 5 de quan sat
n_goc = -2:5;
xn = [0, 1, 1, 1, 1, 0.5, 0.5, 0]; 
xorigin = 3; // n=0 tai index thu 3 (gia tri 1)

// --- CAU (a): x(n-2) - Dich tre (Delay) 2 mau ---
[ya, org_a] = delay(xn, xorigin, 2);
n_a = (1:length(ya)) - org_a;

// --- CAU (b): x(4-n) = x(-(n-4)) - Gap roi Tre 4 mau ---
[v_b, org_vb] = fold(xn, xorigin);
[yb, org_b] = delay(v_b, org_vb, 4);
n_b = (1:length(yb)) - org_b;

// --- CAU (c): x(n+2) - Dich som (Advance) 2 mau ---
[yc, org_c] = advance(xn, xorigin, 2);
n_c = (1:length(yc)) - org_c;

// Ve do thi minh hoa 3 cau dau
clf();
subplot(3,1,1); plot2d3(n_a, ya, 2); plot(n_a, ya, 'ro'); xgrid();
xtitle('a) x(n-2) - Dich tre 2', 'n');
subplot(3,1,2); plot2d3(n_b, yb, 3); plot(n_b, yb, 'ro'); xgrid();
xtitle('b) x(4-n) - Gap roi Tre 4', 'n');
subplot(3,1,3); plot2d3(n_c, yc, 5); plot(n_c, yc, 'ro'); xgrid();
xtitle('c) x(n+2) - Dich som 2', 'n');
