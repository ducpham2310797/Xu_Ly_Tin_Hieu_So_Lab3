exec('E:/HCMUT/HK261/Xu_Ly_Tin_Hieu_So/Lab/Lab3/Additional Exercise/dsp_functions.sci', -1); 

// 1. Khoi tao xn, xorigin tu cau (a)
n_a = -5:5; xn = [0, 0, 0, 1/3, 2/3, 1, 1, 1, 1, 0, 0]; xorigin = 6;

// 2. Thuc hien theo quy trinh: Dich trai (Advance) roi Gap (Fold)
// Buoc 1: Dich trai 4 mau -> v(n) = x(n+4)
[v, org_v] = advance(xn, xorigin, 4);

// Buoc 2: Gap tin hieu v(n) -> y(n) = v(-n) = x(-n+4)
[y_c, org_yc] = fold(v, org_v);
n_yc = (1:length(y_c)) - org_yc;

clf();
plot2d3(n_yc, y_c, style=2); plot(n_yc, y_c, 'ro');
e = gce(); e.children.thickness = 2;
ax = gca(); ax.x_location = "origin"; xgrid();
xtitle('Cau (c): Tin hieu x(-n+4) thuc hien bang cach Dich roi Dao', 'n', 'Bien do');
