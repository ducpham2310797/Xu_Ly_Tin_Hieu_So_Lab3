function [yn, yorigin] = convolution(xn, xorigin, hn, horigin)
    // Thực hiện phép chập giá trị
    yn = convol(xn, hn);
    
    // Tính toán vị trí gốc
    yorigin = xorigin + horigin - 1;
    
    // Tính toán trục n
    nx = (1:length(xn)) - xorigin;
    nh = (1:length(hn)) - horigin;
    ny = (1:length(yn)) - yorigin;
    
    // Tìm giới hạn trục chung cho 3 hình
    n_bound_min = min([nx, nh, ny]) - 2;
    n_bound_max = max([nx, nh, ny]) + 2;
    y_bound_min = min([xn, hn, yn]) - 2;
    y_bound_max = max([xn, hn, yn]) + 2;
    
    // Vẽ đồ thị
    clf();
    subplot(3,1,1);
    plot2d3(nx, xn, style=2); 
    e = gce(); e.children.thickness = 3;
    ax = gca(); ax.data_bounds = [n_bound_min, y_bound_min; n_bound_max, y_bound_max];
    ax.x_location = "origin"; xgrid(); xtitle('x(n)', 'n', 'x(n)');
    
    subplot(3,1,2);
    plot2d3(nh, hn, style=3);
    e = gce(); e.children.thickness = 3;
    ax = gca(); ax.data_bounds = [n_bound_min, y_bound_min; n_bound_max, y_bound_max];
    ax.x_location = "origin"; xgrid(); xtitle('h(n)', 'n', 'h(n)');
    
    subplot(3,1,3);
    plot2d3(ny, yn, style=5);
    e = gce(); e.children.thickness = 3;
    ax = gca(); ax.data_bounds = [n_bound_min, y_bound_min; n_bound_max, y_bound_max];
    ax.x_location = "origin"; xgrid(); xtitle('y(n) = x(n) * h(n)', 'n', 'y(n)');
endfunction
// Test hàm convolution
[yn, yorigin] = convolution([1, 2, 1], 1, [1, -1, 1], 1)
