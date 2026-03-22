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
