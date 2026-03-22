// ==========================================
// SCINOTE 1: CAU (A) - Tao va ve tin hieu x(n)
// ==========================================
n_a = -5:5;
xn = zeros(1, length(n_a));

for i = 1:length(n_a)
    if n_a(i) >= -3 & n_a(i) <= -1 then
        xn(i) = 1 + n_a(i)/3;
    elseif n_a(i) >= 0 & n_a(i) <= 3 then
        xn(i) = 1;
    end
end

clf();
plot2d3(n_a, xn, style=2); plot(n_a, xn, 'ro');
e = gce(); e.children.thickness = 2;
ax = gca(); ax.x_location = "origin"; xgrid();
xtitle('Cau (a): Tin hieu goc x(n)', 'n', 'Bien do');
