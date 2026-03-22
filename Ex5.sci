function [yn, yorigin] = multi(x1n, x1origin, x2n, x2origin)
    // Khởi tạo trục thời gian cho từng tín hiệu
    n1 = (1:length(x1n)) - x1origin;
    n2 = (1:length(x2n)) - x2origin;
    
    // Tìm phạm vi trục thời gian chung
    n_min = min(n1(1), n2(1));
    n_max = max(n1(length(n1)), n2(length(n2)));
    n = n_min:n_max;
    
    // Tạo vector chứa giá trị với kích thước chung, mặc định là 0
    y1 = zeros(1, length(n));
    y2 = zeros(1, length(n));
    
    // Đưa giá trị x1, x2 vào đúng vị trí trên trục thời gian chung
    y1(find(n >= n1(1) & n <= n1(length(n1)))) = x1n;
    y2(find(n >= n2(1) & n <= n2(length(n2)))) = x2n;
    
    // Thực hiện nhân từng phần tử (.*)
    yn = y1 .* y2;
    yorigin = 1 - n_min;
    
    // Tìm giới hạn trục chung để gióng thẳng 3 hình
    n_bound_min = min(n) - 2;
    n_bound_max = max(n) + 2;
    y_bound_min = min([x1n, x2n, yn]) - 2;
    y_bound_max = max([x1n, x2n, yn]) + 2;
    
    // Vẽ đồ thị
    clf();
    subplot(3,1,1);
    plot2d3(n1, x1n, style=2); 
    e = gce(); e.children.thickness = 3;
    ax = gca(); ax.data_bounds = [n_bound_min, y_bound_min; n_bound_max, y_bound_max];
    ax.x_location = "origin"; xgrid(); xtitle('x1(n)', 'n', 'x1(n)');
    
    subplot(3,1,2);
    plot2d3(n2, x2n, style=3); 
    e = gce(); e.children.thickness = 3;
    ax = gca(); ax.data_bounds = [n_bound_min, y_bound_min; n_bound_max, y_bound_max];
    ax.x_location = "origin"; xgrid(); xtitle('x2(n)', 'n', 'x2(n)');
    
    subplot(3,1,3);
    plot2d3(n, yn, style=5);
    e = gce(); e.children.thickness = 3;
    ax = gca(); ax.data_bounds = [n_bound_min, y_bound_min; n_bound_max, y_bound_max];
    ax.x_location = "origin"; xgrid(); xtitle('y(n) = x1(n) .* x2(n)', 'n', 'y(n)');
endfunction
// Test hàm multi
[yn, yorigin] = multi([0, 1, 3, -2], 1, [1, 1, 2, 3], 2)
