// SCINOTE: BAI 2.4 - PHAN TICH CHAN LE
n = -2:2;
xn = [2, 3, 4, 5, 6];

// Tinh x(-n)
xn_fold = [6, 5, 4, 3, 2];

// Tinh xe va xo
xe = 0.5 * (xn + xn_fold);
xo = 0.5 * (xn - xn_fold);

// Ve do thi
clf();
subplot(3,1,1); plot2d3(n, xn, 2); plot(n, xn, 'ro'); xgrid();
xtitle('Tin hieu goc x(n)', 'n');

subplot(3,1,2); plot2d3(n, xe, 3); plot(n, xe, 'ro'); xgrid();
xtitle('Thanh phan chan x_e(n)', 'n');

subplot(3,1,3); plot2d3(n, xo, 5); plot(n, xo, 'ro'); xgrid();
xtitle('Thanh phan le x_o(n)', 'n');
