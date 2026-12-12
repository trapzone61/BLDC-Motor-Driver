function BLDC_Driver_GUI


   
    bgMain       = [0.07 0.10 0.16];   % Deep navy slate background
    bgCard       = [0.11 0.16 0.24];   % Card container surface
    bgInput      = [0.16 0.22 0.32];   % Input & readout surface
    gridColor    = [0.25 0.34 0.47];   % Axes grid color
    txtPrimary   = [0.95 0.97 0.99];   % Primary text
    txtMuted     = [0.68 0.75 0.84];   % Muted label text
    accentCyan   = [0.04 0.80 0.95];   % Electric cyan
    accentAmber  = [0.99 0.70 0.20];   % Warm amber
    accentCoral  = [0.97 0.38 0.45];   % Coral red
    accentMint   = [0.20 0.88 0.65];   % Mint green
    accentViolet = [0.70 0.52 0.98];   % Soft violet

    fig = uifigure( ...
        'Name', 'BLDC Motor Driver Simulator — IRFZ44N / RV4', ...
        'Position', [90 75 1180 720], ...
        'Color', bgMain);

   
    rootGrid = uigridlayout(fig, [2 1]);
    rootGrid.RowHeight = {54, '1x'};
    rootGrid.Padding = [14 14 14 14];
    rootGrid.RowSpacing = 12;
    rootGrid.BackgroundColor = bgMain;

   
    topPanel = uipanel(rootGrid, ...
        'BackgroundColor', bgCard, ...
        'BorderType', 'line', ...
        'HighlightColor', gridColor);

    bannerGrid = uigridlayout(topPanel, [1 2]);
    bannerGrid.ColumnWidth = {'1x', 220};
    bannerGrid.Padding = [16 6 16 6];
    bannerGrid.BackgroundColor = bgCard;

    uilabel(bannerGrid, ...
        'Text', 'THREE-PHASE BLDC DRIVER SIMULATOR   |   IRFZ44N + 1N4007 + RV4 (100k)', ...
        'FontSize', 13, ...
        'FontWeight', 'bold', ...
        'FontColor', txtPrimary);

    lblStatus = uilabel(bannerGrid, ...
        'Text', '● READY', ...
        'HorizontalAlignment', 'right', ...
        'FontSize', 11, ...
        'FontWeight', 'bold', ...
        'FontColor', accentMint);

    
    bodyGrid = uigridlayout(rootGrid, [1 2]);
    bodyGrid.ColumnWidth = {335, '1x'};
    bodyGrid.ColumnSpacing = 14;
    bodyGrid.Padding = [0 0 0 0];
    bodyGrid.BackgroundColor = bgMain;

    
    ctrlPanel = uipanel(bodyGrid, ...
        'Title', 'Circuit & Load Controls', ...
        'FontWeight', 'bold', ...
        'FontSize', 12, ...
        'ForegroundColor', accentCyan, ...
        'BackgroundColor', bgCard, ...
        'BorderType', 'line', ...
        'HighlightColor', gridColor);

    ctrlGrid = uigridlayout(ctrlPanel, [13 1]);
    ctrlGrid.RowHeight = {22, 32, 18, 38, 22, 32, 18, 38, 22, 38, 42, 140, '1x'};
    ctrlGrid.Padding = [14 12 14 12];
    ctrlGrid.RowSpacing = 6;
    ctrlGrid.BackgroundColor = bgCard;

    
    lblVdc = uilabel(ctrlGrid, ...
        'Text', 'Supply Voltage VCC: 12.00 V', ...
        'FontWeight', 'bold', ...
        'FontColor', accentCyan);

    edtVdc = uieditfield(ctrlGrid, 'numeric', ...
        'Value', 12.0, ...
        'Limits', [3 48], ...
        'ValueDisplayFormat', '%.2f V', ...
        'BackgroundColor', bgInput, ...
        'FontColor', txtPrimary, ...
        'FontWeight', 'bold');

    uilabel(ctrlGrid, ...
        'Text', 'VCC Range (3.0 V – 48.0 V)', ...
        'FontSize', 10, ...
        'FontColor', txtMuted);

    sldVdc = uislider(ctrlGrid, ...
        'Limits', [3 48], ...
        'Value', 12.0);

    
    lblPot = uilabel(ctrlGrid, ...
        'Text', 'RV4 Wiper (100k): 70.0 %', ...
        'FontWeight', 'bold', ...
        'FontColor', accentAmber);

    edtPot = uieditfield(ctrlGrid, 'numeric', ...
        'Value', 70.0, ...
        'Limits', [5 100], ...
        'ValueDisplayFormat', '%.1f %%', ...
        'BackgroundColor', bgInput, ...
        'FontColor', txtPrimary, ...
        'FontWeight', 'bold');

    uilabel(ctrlGrid, ...
        'Text', 'RV4 Control Ratio (5% – 100%)', ...
        'FontSize', 10, ...
        'FontColor', txtMuted);

    sldPot = uislider(ctrlGrid, ...
        'Limits', [5 100], ...
        'Value', 70.0);

    
    lblLoad = uilabel(ctrlGrid, ...
        'Text', 'Mechanical Load: 8.0 mNm', ...
        'FontWeight', 'bold', ...
        'FontColor', accentMint);

    sldLoad = uislider(ctrlGrid, ...
        'Limits', [0 30], ...
        'Value', 8.0);

    
    btnGrid = uigridlayout(ctrlGrid, [1 2]);
    btnGrid.ColumnWidth = {'1x', '1x'};
    btnGrid.ColumnSpacing = 8;
    btnGrid.Padding = [0 2 0 2];
    btnGrid.BackgroundColor = bgCard;

    btnRun = uibutton(btnGrid, ...
        'Text', '▶️ Run Simulation', ...
        'BackgroundColor', accentCyan, ...
        'FontColor', [0.05 0.08 0.13], ...
        'FontWeight', 'bold', ...
        'FontSize', 11);

    btnReset = uibutton(btnGrid, ...
        'Text', '↺ Reset', ...
        'BackgroundColor', bgInput, ...
        'FontColor', txtPrimary, ...
        'FontWeight', 'bold', ...
        'FontSize', 11);

    
    txtSummary = uitextarea(ctrlGrid, ...
        'Editable', 'off', ...
        'FontName', 'Consolas', ...
        'FontSize', 10.5, ...
        'BackgroundColor', bgInput, ...
        'FontColor', txtPrimary);

    
    plotPanel = uipanel(bodyGrid, ...
        'Title', 'Simulation Waveforms & Losses', ...
        'FontWeight', 'bold', ...
        'FontSize', 12, ...
        'ForegroundColor', accentAmber, ...
        'BackgroundColor', bgCard, ...
        'BorderType', 'line', ...
        'HighlightColor', gridColor);

    plotGrid = uigridlayout(plotPanel, [3 1]);
    plotGrid.RowHeight = {'1x', '1x', '1x'};
    plotGrid.Padding = [12 10 12 10];
    plotGrid.RowSpacing = 10;
    plotGrid.BackgroundColor = bgCard;

    axSpeed = uiaxes(plotGrid);
    axCurr  = uiaxes(plotGrid);
    axLoss  = uiaxes(plotGrid);

    styleAxes(axSpeed, bgInput, txtPrimary, txtMuted, gridColor);
    styleAxes(axCurr,  bgInput, txtPrimary, txtMuted, gridColor);
    styleAxes(axLoss,  bgInput, txtPrimary, txtMuted, gridColor);

    
    sldVdc.ValueChangedFcn  = @(~, ~) syncAndRun('sldVdc');
    edtVdc.ValueChangedFcn  = @(~, ~) syncAndRun('edtVdc');
    sldPot.ValueChangedFcn  = @(~, ~) syncAndRun('sldPot');
    edtPot.ValueChangedFcn  = @(~, ~) syncAndRun('edtPot');
    sldLoad.ValueChangedFcn = @(~, ~) runSimulation();
    btnRun.ButtonPushedFcn  = @(~, ~) runSimulation();
    btnReset.ButtonPushedFcn= @(~, ~) resetDefaults();

    function styleAxes(ax, bgCol, fgCol, mutedCol, gCol)
        ax.BackgroundColor = bgCol;
        ax.XColor = mutedCol;
        ax.YColor = mutedCol;
        ax.Title.Color = fgCol;
        ax.Title.FontWeight = 'bold';
        ax.Title.FontSize = 11;
        ax.GridColor = gCol;
        ax.GridAlpha = 0.45;
        grid(ax, 'on');
    end

    function syncAndRun(source)
        switch source
            case 'sldVdc', edtVdc.Value = sldVdc.Value;
            case 'edtVdc', sldVdc.Value = edtVdc.Value;
            case 'sldPot', edtPot.Value = sldPot.Value;
            case 'edtPot', sldPot.Value = edtPot.Value;
        end
        runSimulation();
    end

    function resetDefaults()
        sldVdc.Value = 12.0; edtVdc.Value = 12.0;
        sldPot.Value = 70.0; edtPot.Value = 70.0;
        sldLoad.Value = 8.0;
        runSimulation();
    end

    
    function runSimulation()
        lblStatus.Text = '● UPDATING...';
        lblStatus.FontColor = accentAmber;
        drawnow limitrate;

        Vdc = edtVdc.Value;
        pot_pos = edtPot.Value / 100.0;
        T_load = sldLoad.Value * 1e-3;

        lblVdc.Text  = sprintf('Supply Voltage VCC: %.2f V', Vdc);
        lblPot.Text  = sprintf('RV4 Wiper (100k): %.1f %%', edtPot.Value);
        lblLoad.Text = sprintf('Mechanical Load: %.1f mNm', sldLoad.Value);

        
        R_pot = 100e3;      % RV4 = 100 kOhm
        R18 = 1e3;          % R18 = 1 kOhm
        R_dson = 17.5e-3;   % IRFZ44N Rds(on)
        R_ph = 0.65;
        L_ph = 1.2e-3;
        Ke = 0.025;
        Kt = 0.025;
        J = 2.5e-5;
        b = 2e-5;
        pole_pairs = 2;

        v_ratio = pot_pos * (R_pot / (R_pot + R18));
        duty = min(max(v_ratio, 0.05), 0.95);
        v_bus = duty * Vdc;

        dt = 1e-5;
        t_end = 0.5;
        t = 0:dt:t_end;
        N = length(t);

        omega = zeros(1, N);
        theta_m = zeros(1, N);
        i_u = zeros(1, N);
        i_v = zeros(1, N);
        i_w = zeros(1, N);
        p_mos = zeros(1, N);

        for k = 1:N-1
            theta_m(k+1) = theta_m(k) + omega(k) * dt;
            ang = mod(pole_pairs * theta_m(k), 2*pi);
            sector = min(max(floor(ang / (pi/3)) + 1, 1), 6);

            switch sector
                case 1, s_u =  1; s_v = -1; s_w =  0;
                case 2, s_u =  1; s_v =  0; s_w = -1;
                case 3, s_u =  0; s_v =  1; s_w = -1;
                case 4, s_u = -1; s_v =  1; s_w =  0;
                case 5, s_u = -1; s_v =  0; s_w =  1;
                case 6, s_u =  0; s_v = -1; s_w =  1;
            end

            e_u = Ke * omega(k) * sin(ang);
            e_v = Ke * omega(k) * sin(ang - 2*pi/3);
            e_w = Ke * omega(k) * sin(ang + 2*pi/3);

            i_u(k+1) = i_u(k) + ((s_u * v_bus - R_ph * i_u(k) - e_u) / L_ph) * dt;
            i_v(k+1) = i_v(k) + ((s_v * v_bus - R_ph * i_v(k) - e_v) / L_ph) * dt;
            i_w(k+1) = i_w(k) + ((s_w * v_bus - R_ph * i_w(k) - e_w) / L_ph) * dt;

            T_em = Kt * (abs(i_u(k+1)) + abs(i_v(k+1)) + abs(i_w(k+1))) * 0.5;
            omega(k+1) = max(omega(k) + ((T_em - T_load - b * omega(k)) / J) * dt, 0);

            p_mos(k+1) = ((s_u < 0)*i_u(k+1)^2 + (s_v < 0)*i_v(k+1)^2 + (s_w < 0)*i_w(k+1)^2) * R_dson;
        end

        rpm = omega * (60 / (2*pi));
        steady_rpm = mean(rpm(round(0.85*N):end));
        peak_curr = max(abs(i_u(round(0.85*N):end)));
        avg_loss = mean(p_mos(round(0.85*N):end));

        txtSummary.Value = {
            sprintf('Bus Voltage   : %6.2f V', v_bus)
            sprintf('Duty Cycle    : %6.1f %%', duty*100)
            sprintf('Steady Speed  : %6.0f RPM', steady_rpm)
            sprintf('Peak Current  : %6.2f A', peak_curr)
            sprintf('Avg MOSFET P  : %6.3f W', avg_loss)
        };

        
        plot(axSpeed, t, rpm, 'Color', accentCyan, 'LineWidth', 2.0);
        ylabel(axSpeed, 'Speed (RPM)');
        title(axSpeed, sprintf('Rotor Speed  |  VCC = %.1f V, RV4 = %.0f%%, Load = %.1f mNm', ...
            Vdc, edtPot.Value, sldLoad.Value));

        
        idx_z = t >= (t_end - 0.03);
        plot(axCurr, t(idx_z)*1000, i_u(idx_z), 'Color', accentAmber,  'LineWidth', 1.7); hold(axCurr, 'on');
        plot(axCurr, t(idx_z)*1000, i_v(idx_z), 'Color', accentMint,   'LineWidth', 1.7);
        plot(axCurr, t(idx_z)*1000, i_w(idx_z), 'Color', accentViolet, 'LineWidth', 1.7); hold(axCurr, 'off');
        ylabel(axCurr, 'Current (A)');
        lgd = legend(axCurr, {'I_U', 'I_V', 'I_W'}, 'Location', 'northeast');
        lgd.Color = bgCard;
        lgd.TextColor = txtPrimary;
        lgd.EdgeColor = gridColor;
        title(axCurr, 'Steady-State Phase Currents (Last 30 ms)');

        
        plot(axLoss, t*1000, p_mos, 'Color', accentCoral, 'LineWidth', 1.8);
        xlabel(axLoss, 'Time (ms)');
        ylabel(axLoss, 'Loss (W)');
        title(axLoss, 'IRFZ44N Conduction Power Loss');

        lblStatus.Text = '● LIVE SIMULATOR READY';
        lblStatus.FontColor = accentMint;
    end

    runSimulation();
end