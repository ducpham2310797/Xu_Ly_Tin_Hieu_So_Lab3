function [yn, yorigin] = add(x1n, x1origin, x2n, x2origin)
    n1 = (1:length(x1n)) - x1origin;
    n2 = (1:length(x2n)) - x2origin;
    
    n_min = min(n1(1), n2(1));
    n_max = max(n1(length(n1)), n2(length(n2)));
    n = n_min:n_max;
    
    y1 = zeros(1, length(n));
    y2 = zeros(1, length(n));
    
    y1(find(n >= n1(1) & n <= n1(length(n1)))) = x1n;
    y2(find(n >= n2(1) & n <= n2(length(n2)))) = x2n;
    
    yn = y1 + y2;
    yorigin = 1 - n_min;
    
    // Tìm giới hạn trục chung cho 3 hình
    n_bound_min = min(n) - 2;
    n_bound_max = max(n) + 2;
    y_bound_min = min([x1n, x2n, yn]) - 2;
    y_bound_max = max([x1n, x2n, yn]) + 2;
    
    clf();
    subplot(3,1,1);
    plot2d3(n1, x1n, style=2);
    e = gce(); e.children.thickness = 3;
    ax = gca(); ax.data_bounds = [n_bound_min, y_bound_min; n_bound_max, y_bound_max];
    ax.x_location = "origin"; xgrid(); xtitle('x1(n)', 'n', 'x1(n)');
    
    subplot(3,1,2);
    plot2d3(n2, x2n, style=3); // Vẽ màu xanh lá
    e = gce(); e.children.thickness = 3;
    ax = gca(); ax.data_bounds = [n_bound_min, y_bound_min; n_bound_max, y_bound_max];
    ax.x_location = "origin"; xgrid(); xtitle('x2(n)', 'n', 'x2(n)');
    
    subplot(3,1,3);
    plot2d3(n, yn, style=5);
    e = gce(); e.children.thickness = 3;
    ax = gca(); ax.data_bounds = [n_bound_min, y_bound_min; n_bound_max, y_bound_max];
    ax.x_location = "origin"; xgrid(); xtitle('y(n) = x1(n) + x2(n)', 'n', 'y(n)');
endfunction
function [yn, yorigin] = add(x1n, x1origin, x2n, x2origin)
    n1 = (1:length(x1n)) - x1origin;
    n2 = (1:length(x2n)) - x2origin;
    
    n_min = min(n1(1), n2(1));
    n_max = max(n1(length(n1)), n2(length(n2)));
    n = n_min:n_max;
    
    y1 = zeros(1, length(n));
    y2 = zeros(1, length(n));
    
    y1(find(n >= n1(1) & n <= n1(length(n1)))) = x1n;
    y2(find(n >= n2(1) & n <= n2(length(n2)))) = x2n;
    
    yn = y1 + y2;
    yorigin = 1 - n_min;
    
    // Tìm giới hạn trục chung cho 3 hình
    n_bound_min = min(n) - 2;
    n_bound_max = max(n) + 2;
    y_bound_min = min([x1n, x2n, yn]) - 2;
    y_bound_max = max([x1n, x2n, yn]) + 2;
    
    clf();
    subplot(3,1,1);
    plot2d3(n1, x1n, style=2);
    e = gce(); e.children.thickness = 3;
    ax = gca(); ax.data_bounds = [n_bound_min, y_bound_min; n_bound_max, y_bound_max];
    ax.x_location = "origin"; xgrid(); xtitle('x1(n)', 'n', 'x1(n)');
    
    subplot(3,1,2);
    plot2d3(n2, x2n, style=3); // Vẽ màu xanh lá
    e = gce(); e.children.thickness = 3;
    ax = gca(); ax.data_bounds = [n_bound_min, y_bound_min; n_bound_max, y_bound_max];
    ax.x_location = "origin"; xgrid(); xtitle('x2(n)', 'n', 'x2(n)');
    
    subplot(3,1,3);
    plot2d3(n, yn, style=5);
    e = gce(); e.children.thickness = 3;
    ax = gca(); ax.data_bounds = [n_bound_min, y_bound_min; n_bound_max, y_bound_max];
    ax.x_location = "origin"; xgrid(); xtitle('y(n) = x1(n) + x2(n)', 'n', 'y(n)');
endfunction
// Test hàm add
[yn, yorigin] = add([0, 1, 3, -2], 1, [1, 1, 2, 3], 2)
