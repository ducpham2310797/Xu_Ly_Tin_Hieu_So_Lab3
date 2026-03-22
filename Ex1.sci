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
delay([1, -2, 3,6], 3, 0)
