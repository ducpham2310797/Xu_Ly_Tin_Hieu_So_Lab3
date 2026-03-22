function [yn, yorigin] = delay(xn, xorigin, k)
    if k <= 0 then
        disp("K phai lon hon 0");
        yn = []; yorigin = 0; return;
    end
    
    yn = xn;
    yorigin = xorigin - k;
    
    nx = (1:length(xn)) - xorigin;
    ny = (1:length(yn)) - yorigin;
    
    // Tìm giới hạn chung để gióng thẳng 2 đồ thị
    n_min = min(min(nx), min(ny)) - 2;
    n_max = max(max(nx), max(ny)) + 2;
    y_min = min(min(xn), min(yn)) - 2;
    y_max = max(max(xn), max(yn)) + 2;
    
    clf();
    subplot(2,1,1);
    plot2d3(nx, xn, style=2); // Vẽ màu xanh dương
    e = gce(); e.children.thickness = 3; // Làm nét đậm lên
    ax = gca(); 
    ax.data_bounds = [n_min, y_min; n_max, y_max]; // Ép giới hạn trục
    ax.x_location = "origin"; // Trục ngang nằm ở y=0
    xgrid();
    xtitle('Tín hiệu gốc x(n)', 'n', 'x(n)');
    
    subplot(2,1,2);
    plot2d3(ny, yn, style=5); // Vẽ màu đỏ
    e = gce(); e.children.thickness = 3;
    ax = gca();
    ax.data_bounds = [n_min, y_min; n_max, y_max];
    ax.x_location = "origin";
    xgrid();
    xtitle('Tín hiệu trễ y(n)', 'n', 'y(n)');
endfunction
function [yn, yorigin] = advance(xn, xorigin, k)
    if k <= 0 then
        disp("K phai lon hon 0");
        yn = []; yorigin = 0; return;
    end

    yn = xn;
    yorigin = xorigin + k;
    
    nx = (1:length(xn)) - xorigin;
    ny = (1:length(yn)) - yorigin;
    
    n_min = min(min(nx), min(ny)) - 2;
    n_max = max(max(nx), max(ny)) + 2;
    y_min = min(min(xn), min(yn)) - 2;
    y_max = max(max(xn), max(yn)) + 2;
    
    clf();
    subplot(2,1,1);
    plot2d3(nx, xn, style=2);
    e = gce(); e.children.thickness = 3;
    ax = gca();
    ax.data_bounds = [n_min, y_min; n_max, y_max];
    ax.x_location = "origin";
    xgrid();
    xtitle('Tín hiệu gốc x(n)', 'n', 'x(n)');
    
    subplot(2,1,2);
    plot2d3(ny, yn, style=5);
    e = gce(); e.children.thickness = 3;
    ax = gca();
    ax.data_bounds = [n_min, y_min; n_max, y_max];
    ax.x_location = "origin";
    xgrid();
    xtitle('Tín hiệu sớm y(n)', 'n', 'y(n)');
endfunction
function [yn, yorigin] = fold(xn, xorigin)
    yn = xn($:-1:1);
    yorigin = length(xn) - xorigin + 1;
    
    nx = (1:length(xn)) - xorigin;
    ny = (1:length(yn)) - yorigin;
    
    n_min = min(min(nx), min(ny)) - 2;
    n_max = max(max(nx), max(ny)) + 2;
    y_min = min(min(xn), min(yn)) - 2;
    y_max = max(max(xn), max(yn)) + 2;
    
    clf();
    subplot(2,1,1);
    plot2d3(nx, xn, style=2);
    e = gce(); e.children.thickness = 3;
    ax = gca();
    ax.data_bounds = [n_min, y_min; n_max, y_max];
    ax.x_location = "origin";
    xgrid();
    xtitle('Tín hiệu gốc x(n)', 'n', 'x(n)');
    
    subplot(2,1,2);
    plot2d3(ny, yn, style=5);
    e = gce(); e.children.thickness = 3;
    ax = gca();
    ax.data_bounds = [n_min, y_min; n_max, y_max];
    ax.x_location = "origin";
    xgrid();
    xtitle('Tín hiệu đảo y(n) = x(-n)', 'n', 'y(n)');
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
