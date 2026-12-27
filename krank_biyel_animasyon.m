% Parametreler: r = 10 cm, L = 50 cm, N = 1500 devir/dakika

function krank_biyel_animasyon
    clc; close all;

    % --- Sabit Mekanizma Parametreleri ---
    r = 10;          % Krank uzunluğu (cm)
    L = 50;          % Biyel uzunluğu (cm)
    N_default = 1500;% Varsayılan devir (dev/dak)
    
    % --- Simülasyon Durum Değişkenleri ---
    isRunning = true;
    theta = 0;       % Başlangıç krank açısı (radyan)
    slowMo = 0.02;   % Ağır çekim katsayısı (1500 d/d çok hızlı olduğu için izlenebilir oran)
    N = N_default;

    % --- Ana Pencere Kurulumu ---
    fig = figure('Name', 'Krank-Biyel Mekanizması Animasyonu (r=10 cm, L=50 cm, 1500 d/d)', ...
                 'Color', 'w', 'NumberTitle', 'off', ...
                 'Position', [120, 100, 1050, 620], ...
                 'CloseRequestFcn', @kapat_callback);

    % --- Üst Grafik: Mekanizma Animasyon Alanı ---
    ax1 = axes('Parent', fig, 'Position', [0.06, 0.42, 0.88, 0.50]);
    axis(ax1, 'equal');
    grid(ax1, 'on');
    hold(ax1, 'on');
    xlim(ax1, [-18, 76]);
    ylim(ax1, [-18, 18]);
    xlabel(ax1, 'X Konumu (cm)', 'FontWeight', 'bold');
    ylabel(ax1, 'Y Konumu (cm)', 'FontWeight', 'bold');
    title(ax1, 'Krank-Biyel Mekanizması (r = 10 cm, L = 50 cm)', 'FontSize', 12, 'FontWeight', 'bold');

    % Referans eksen çizgisi ve krank yörüngesi
    yline(ax1, 0, 'k--', 'Color', [0.6 0.6 0.6], 'LineWidth', 1);
    ang_circ = linspace(0, 2*pi, 200);
    plot(ax1, r*cos(ang_circ), r*sin(ang_circ), 'k:', 'Color', [0.7 0.7 0.7], 'LineWidth', 1.2);

    % Silindir cidarları (ÜÖN: 60 cm, AÖN: 40 cm)
    piston_w = 10;
    piston_h = 8;
    plot(ax1, [40 - piston_w/2, 60 + piston_w/2 + 4], [piston_h/2 + 0.4, piston_h/2 + 0.4], 'k-', 'LineWidth', 2);
    plot(ax1, [40 - piston_w/2, 60 + piston_w/2 + 4], [-piston_h/2 - 0.4, -piston_h/2 - 0.4], 'k-', 'LineWidth', 2);

    % ÜÖN ve AÖN işaret çizgileri
    xline(ax1, L - r, 'r:', 'AÖN (40 cm)', 'LabelVerticalAlignment', 'bottom', 'FontSize', 8);
    xline(ax1, L + r, 'b:', 'ÜÖN (60 cm)', 'LabelVerticalAlignment', 'bottom', 'FontSize', 8);

    % Sabit krank yatağı (O noktası)
    plot(ax1, 0, 0, 'ko', 'MarkerFaceColor', 'k', 'MarkerSize', 8);
    text(ax1, 0, -3.5, 'O', 'HorizontalAlignment', 'center', 'FontWeight', 'bold');

    % Hareketli çizim nesneleri
    h_crank  = plot(ax1, [0 0], [0 0], 'r-', 'LineWidth', 4.5);
    h_conrod = plot(ax1, [0 0], [0 0], 'b-', 'LineWidth', 3.5);
    h_piston = rectangle(ax1, 'Position', [0, -piston_h/2, piston_w, piston_h], ...
                         'Curvature', 0.1, 'FaceColor', [0.85 0.85 0.85], ...
                         'EdgeColor', 'k', 'LineWidth', 1.5);
    h_pinA   = plot(ax1, 0, 0, 'ro', 'MarkerFaceColor', 'w', 'MarkerSize', 7, 'LineWidth', 1.5);
    h_pinB   = plot(ax1, 0, 0, 'bo', 'MarkerFaceColor', 'w', 'MarkerSize', 7, 'LineWidth', 1.5);

    % Anlık bilgi kutusu
    h_info = text(ax1, -16, 15, '', 'FontSize', 10, 'FontWeight', 'bold', ...
                  'BackgroundColor', [0.97 0.97 0.97], 'EdgeColor', [0.7 0.7 0.7]);

    % --- Alt Sol Grafik: Piston Konumu x(θ) ---
    ax2 = axes('Parent', fig, 'Position', [0.06, 0.16, 0.40, 0.19]);
    theta_vec = linspace(0, 2*pi, 360);
    x_vec = r*cos(theta_vec) + sqrt(L^2 - (r*sin(theta_vec)).^2);
    plot(ax2, rad2deg(theta_vec), x_vec, 'b-', 'LineWidth', 1.5);
    hold(ax2, 'on'); grid(ax2, 'on');
    h_dot_x = plot(ax2, 0, L+r, 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 6);
    xlim(ax2, [0 360]); ylim(ax2, [38 62]);
    xlabel(ax2, 'Krank Açısı \theta (°)');
    ylabel(ax2, 'x (cm)');
    title(ax2, 'Piston Konum Değişimi');

    % --- Alt Sağ Grafik: Piston Hızı v(θ) ---
    ax3 = axes('Parent', fig, 'Position', [0.54, 0.16, 0.40, 0.19]);
    omega_init = (2*pi*N)/60;
    v_vec = -r * omega_init * (sin(theta_vec) + (r*sin(2*theta_vec))./(2*sqrt(L^2 - (r*sin(theta_vec)).^2))) / 100; % m/s
    h_v_curve = plot(ax3, rad2deg(theta_vec), v_vec, 'r-', 'LineWidth', 1.5);
    hold(ax3, 'on'); grid(ax3, 'on');
    h_dot_v = plot(ax3, 0, 0, 'bo', 'MarkerFaceColor', 'b', 'MarkerSize', 6);
    xlim(ax3, [0 360]);
    xlabel(ax3, 'Krank Açısı \theta (°)');
    ylabel(ax3, 'v (m/s)');
    title(ax3, 'Piston Hız Değişimi');

    % --- Kontrol Paneli (Alt Şerit) ---
    uicontrol('Parent', fig, 'Style', 'pushbutton', 'String', 'Durdur / Başlat', ...
              'Position', [65, 22, 120, 32], 'FontWeight', 'bold', ...
              'Callback', @toggle_callback);

    uicontrol('Parent', fig, 'Style', 'text', 'String', 'Devir (d/d): 1500', ...
              'Position', [215, 36, 130, 18], 'BackgroundColor', 'w', 'Tag', 'lblRPM');
    h_sldRPM = uicontrol('Parent', fig, 'Style', 'slider', 'Min', 100, 'Max', 3000, 'Value', N, ...
                         'Position', [215, 18, 220, 18], 'Callback', @rpm_callback);

    uicontrol('Parent', fig, 'Style', 'text', 'String', 'Ağır Çekim: %2', ...
              'Position', [475, 36, 130, 18], 'BackgroundColor', 'w', 'Tag', 'lblSlow');
    h_sldSlow = uicontrol('Parent', fig, 'Style', 'slider', 'Min', 0.005, 'Max', 0.1, 'Value', slowMo, ...
                          'Position', [475, 18, 220, 18], 'Callback', @slow_callback);

    % --- Ana Animasyon Döngüsü ---
    tic;
    prev_t = toc;
    while ishandle(fig)
        curr_t = toc;
        dt = curr_t - prev_t;
        prev_t = curr_t;

        if isRunning
            omega = (2 * pi * N) / 60;       % rad/s
            theta = mod(theta + omega * dt * slowMo, 2*pi);

            % Kinematik Hesaplamalar
            Ax = r * cos(theta);
            Ay = r * sin(theta);
            Bx = Ax + sqrt(L^2 - Ay^2);
            By = 0;

            % Hız (m/s)
            v_piston = -r * omega * (sin(theta) + (r*sin(2*theta)) / (2*sqrt(L^2 - Ay^2))) / 100;

            % Çizim Güncellemeleri
            set(h_crank,  'XData', [0, Ax], 'YData', [0, Ay]);
            set(h_conrod, 'XData', [Ax, Bx], 'YData', [Ay, By]);
            set(h_pinA,   'XData', Ax, 'YData', Ay);
            set(h_pinB,   'XData', Bx, 'YData', By);
            set(h_piston, 'Position', [Bx - piston_w/2, -piston_h/2, piston_w, piston_h]);

            % Alt Grafikler Güncellemesi
            deg = rad2deg(theta);
            set(h_dot_x, 'XData', deg, 'YData', Bx);
            set(h_dot_v, 'XData', deg, 'YData', v_piston);

            % Bilgi Metni Güncellemesi
            set(h_info, 'String', sprintf(['Devir: %d d/d  |  \\omega: %.1f rad/s\n' ...
                'Açı (\\theta): %.1f°  |  Konum (x): %.2f cm  |  Hız (v): %.2f m/s'], ...
                round(N), omega, deg, Bx, v_piston));
        end

        drawnow limitrate;
    end

    % --- Callback Fonksiyonları ---
    function toggle_callback(~, ~)
        isRunning = ~isRunning;
    end

    function rpm_callback(src, ~)
        N = src.Value;
        lbl = findobj(fig, 'Tag', 'lblRPM');
        lbl.String = sprintf('Devir (d/d): %d', round(N));
        w_new = (2*pi*N)/60;
        v_new = -r * w_new * (sin(theta_vec) + (r*sin(2*theta_vec))./(2*sqrt(L^2 - (r*sin(theta_vec)).^2))) / 100;
        set(h_v_curve, 'YData', v_new);
    end

    function slow_callback(src, ~)
        slowMo = src.Value;
        lbl = findobj(fig, 'Tag', 'lblSlow');
        lbl.String = sprintf('Ağır Çekim: %%%.1f', slowMo*100);
    end

    function kapat_callback(~, ~)
        delete(fig);
    end
end