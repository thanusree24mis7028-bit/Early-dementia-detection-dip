function AmnesiaDiagnosticApp
% =========================================================================
% UNIFIED DIGITAL IMAGE PROCESSING COGNITIVE HEALTH ENGINE & GUI WINDOW
% Application: Early Amnesia & Flat Affect Tissue Biomarker Profiling
% Implementation Model: Unified Object-Oriented App Layout
% =========================================================================

    % Shared application state accessible to all nested functions
    app = struct();
    app.RawImage = [];

    CreateInteractiveGUI();

    function CreateInteractiveGUI()
        % -----------------------------------------------------------------
        % CONFIGURATION & INITIALIZATION OF VISUAL OBJECT STRUCTURE
        % -----------------------------------------------------------------
        app.UIFigure = uifigure( ...
            'Name', 'Neuro-Facial Amnesia Screener (Unified DIP Toolkit)', ...
            'Position', [100 100 850 550], ...
            'Resize', 'off');

        % Left Interactive Dashboard Operations Pane
        app.LoadButton = uibutton(app.UIFigure, ...
            'push', ...
            'Text', 'Load Patient Image', ...
            'Position', [30 480 180 40], ...
            'FontWeight', 'bold', ...
            'ButtonPushedFcn', @(~,~) LoadButtonCallback());

        app.ProcessButton = uibutton(app.UIFigure, ...
            'push', ...
            'Text', 'Execute DIP Engine', ...
            'Position', [30 425 180 40], ...
            'FontWeight', 'bold', ...
            'BackgroundColor', [0.85 0.95 0.85], ...
            'ButtonPushedFcn', @(~,~) ProcessButtonCallback());

        % Diagnostic Metric Tracking Container
        app.MetricsPanel = uipanel(app.UIFigure, ...
            'Title', ' Extracted Neuromuscular Biomarkers ', ...
            'Position', [30 200 180 180], ...
            'FontWeight', 'bold');

        app.AsymmetryLabel = uilabel(app.MetricsPanel, ...
            'Text', 'Asymmetry (MSE): --', ...
            'Position', [10 110 160 30], ...
            'FontSize', 12);

        app.FrequencyLabel = uilabel(app.MetricsPanel, ...
            'Text', 'Hi-Freq Ratio: --', ...
            'Position', [10 50 160 30], ...
            'FontSize', 12);

        % Diagnostic Screening Notification Bar
        app.RiskPanel = uipanel(app.UIFigure, ...
            'Title', ' Diagnostic Preliminary Alert Engine ', ...
            'Position', [30 30 790 120], ...
            'FontWeight', 'bold');

        app.StatusLabel = uilabel(app.RiskPanel, ...
            'Text', 'STATUS CODE [00]: Engine idle. Awaiting user target file injection.', ...
            'Position', [20 30 750 40], ...
            'FontSize', 14, ...
            'FontWeight', 'bold', ...
            'WordWrap', 'on');

        % Center & Right Computational Processing Matrices Axes Plots
        app.AxOriginal = uiaxes(app.UIFigure, ...
            'Position', [240 180 270 340]);
        title(app.AxOriginal, 'Stage I: Input Surface Stream');

        app.AxProcessed = uiaxes(app.UIFigure, ...
            'Position', [550 180 270 340]);
        title(app.AxProcessed, 'Stage IV: Normalized Texture Grid');
    end

    % -----------------------------------------------------------------
    % GRAPHICAL USER INTERFACE USER ACTION CALL-BACK HOOKS
    % -----------------------------------------------------------------
    function LoadButtonCallback()
        % User file retrieval trigger
        [file, path] = uigetfile( ...
            {'*.jpg;*.jpeg;*.png;*.bmp', 'Image Profiles (*.jpg, *.jpeg, *.png, *.bmp)'});

        if isequal(file, 0)
            return; % Selection abandoned safely
        end

        % Read input image and store matrix in workspace memory
        app.RawImage = imread(fullfile(path, file));

        % Update presentation view states
        imshow(app.RawImage, 'Parent', app.AxOriginal);
        title(app.AxOriginal, 'Raw Input Display');

        cla(app.AxProcessed);
        title(app.AxProcessed, 'Stage IV: Normalized Texture Grid');

        app.StatusLabel.Text = ...
            'STATUS CODE [01]: Matrix loaded successfully. Ready to execute DIP Fourier pipelines.';
        app.StatusLabel.FontColor = [0 0 0];
    end

    function ProcessButtonCallback()
        if isempty(app.RawImage)
            uialert(app.UIFigure, ...
                'Please load a patient clinical image before execution.', ...
                'Data Profile Missing');
            return;
        end

        app.StatusLabel.Text = ...
            'STATUS CODE [02]: Compiling spatial restorations and forward 2D Fast Fourier transforms...';
        drawnow;

        % -----------------------------------------------------------------
        % DIGITAL IMAGE PROCESSING MATHEMATICAL PROCESSING CORE ENGINE
        % -----------------------------------------------------------------

        % Step 1: Uniform Color-Space Reduction (RGB To Double Precision Grayscale)
        if size(app.RawImage, 3) == 3
            grayMatrix = rgb2gray(app.RawImage);
        else
            grayMatrix = app.RawImage;
        end

        I_double = im2double(grayMatrix);

        % Step 2: Optical Decrement Reversal via Wiener Deconvolution
        PSF_kernel = fspecial('motion', 15, 45);
        NoiseSignalEstimationRatio = 0.002;

        I_restored = deconvwnr(I_double, PSF_kernel, NoiseSignalEstimationRatio);

        % Step 3: Frequency Domain Modulation (Fourier Homomorphic Filter Integration)
        I_log_domain = log(I_restored + 1e-5);
        F_forward_transform = fft2(I_log_domain);
        F_centered_shifted = fftshift(F_forward_transform);

        % Construct Butterworth Analytical High-Pass Plane Coordinate Grid
        [M, N] = size(F_centered_shifted);
        [X_grid, Y_grid] = meshgrid(1:N, 1:M);

        centerX = floor(N / 2) + 1;
        centerY = floor(M / 2) + 1;

        Distance_Matrix = sqrt((X_grid - centerX).^2 + (Y_grid - centerY).^2);

        Cutoff_D0 = 30;   % Filter cutoff setting
        Order_n = 2;      % Sharpness parameter adjustment

        Butterworth_Plane = 1 ./ ...
            (1 + (Cutoff_D0 ./ (Distance_Matrix + 1e-5)).^(2 * Order_n));

        % Balance lighting dynamics across low frequencies and optimize textures
        gamma_High_Limit = 1.25;
        gamma_Low_Limit = 0.35;

        Filter_Envelope_Map = ...
            (gamma_High_Limit - gamma_Low_Limit) .* Butterworth_Plane + gamma_Low_Limit;

        % Execute inverse mapping back to spatial visibility coordinates
        F_filtered_matrix = F_centered_shifted .* Filter_Envelope_Map;
        F_inverse_shifted = ifftshift(F_filtered_matrix);

        I_spatial_log_reconstruction = real(ifft2(F_inverse_shifted));
        I_homomorphic_out = exp(I_spatial_log_reconstruction) - 1e-5;

        % Normalize the reconstructed image safely
        minV = min(I_homomorphic_out(:));
        maxV = max(I_homomorphic_out(:));

        I_normalized = (I_homomorphic_out - minV) / (maxV - minV + 1e-5);

        % Step 4: Spatial Filtering & Enhancement
        I_final_enhanced = adapthisteq(I_normalized, ...
            'ClipLimit', 0.02, ...
            'Distribution', 'rayleigh');

        % Plot the finalized output matrix
        imshow(I_final_enhanced, 'Parent', app.AxProcessed);
        title(app.AxProcessed, 'DIP Muscle Structural Grid');

        % -----------------------------------------------------------------
        % BIOMARKER EXTRACTOR ENGINE & CRITERIA DECISION THRESHOLDS
        % -----------------------------------------------------------------

        % Metric A: Left-to-right structural mirror symmetry assessment
        [imgRows, imgCols] = size(I_final_enhanced);
        midColumn = floor(imgCols / 2);

        Left_Half_Face = I_final_enhanced(:, 1:midColumn);
        Right_Half_Face = fliplr(I_final_enhanced(:, imgCols - midColumn + 1:end));

        Computed_Asymmetry_MSE = ...
            mean((Left_Half_Face(:) - Right_Half_Face(:)).^2) * 1000;

        % Metric B: High-frequency power density allocation analysis
        Total_Spectral_Energy = sum(sum(abs(F_centered_shifted)));
        High_Freq_Spectral_Energy = ...
            sum(sum(abs(F_centered_shifted .* Butterworth_Plane)));

        High_Frequency_Ratio = ...
            (High_Freq_Spectral_Energy / (Total_Spectral_Energy + eps)) * 100;

        % Update Dashboard GUI Display Strings
        app.AsymmetryLabel.Text = sprintf('Asymmetry (MSE): %.2f', Computed_Asymmetry_MSE);
        app.FrequencyLabel.Text = sprintf('Hi-Freq Ratio: %.2f%%', High_Frequency_Ratio);

        % Diagnostic Threshold Gate Matrix Evaluation
        if High_Frequency_Ratio < 25.0 || Computed_Asymmetry_MSE > 35.0
            app.StatusLabel.Text = ...
                'SCREENING RESPONSE ALERT: HIGH RISK ALERT - Flat Affect Muscle Relaxation Patterns Detected.';
            app.StatusLabel.FontColor = [0.80 0.10 0.10];

        elseif High_Frequency_Ratio < 35.0 || Computed_Asymmetry_MSE > 20.0
            app.StatusLabel.Text = ...
                'SCREENING RESPONSE ALERT: BORDERLINE PROFILE - Neuromuscular micro-expression tracking drop observed.';
            app.StatusLabel.FontColor = [0.85 0.50 0.05];

        else
            app.StatusLabel.Text = ...
                'SCREENING RESPONSE ALERT: NORMAL BASELINE HEALTHY TISSUE GEOMETRY IDENTIFIED.';
            app.StatusLabel.FontColor = [0.10 0.50 0.10];
        end
    end
end
