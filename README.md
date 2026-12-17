Neuro-Facial Amnesia & Early Dementia Screener (DIP)


📌 Overview

A unified MATLAB Graphical User Interface (GUI) application designed for preliminary screening of early amnesia, dementia, and flat affect neuromuscular biomarkers. The system processes facial images using spatial restoration and frequency-domain homomorphic filtering to quantify facial asymmetry and high-frequency skin/muscle texture complexity.

🛠️ Tech Stack & MATLAB Toolboxes

• Language: MATLAB
• Toolboxes: Image Processing Toolbox (uifigure, deconvwnr, fft2, adapthisteq, fspecial)
• Core Algorithms: Wiener Deconvolution, 2D Fast Fourier Transform (FFT), Butterworth High-Pass Homomorphic Filtering, Rayleigh CLAHE (adapthisteq)

⚙️ Image Processing Pipeline

1. Color-Space Normalization: Converts input RGB facial images to double-precision grayscale matrices.
2. Spatial Restoration (Wiener Deconvolution): Reverses optical motion blur using a Point Spread Function (fspecial('motion', 15, 45)) and Wiener inverse filtering (deconvwnr).
3. Frequency-Domain Homomorphic Filtering: Transforms the restored image into the log-Fourier domain (fft2 + fftshift) and applies a 2nd-order Butterworth high-pass filter (D0 = 30) to normalize uneven lighting while accentuating fine micro-expression textures.
4. Contrast Enhancement: Applies Contrast-Limited Adaptive Histogram Equalization (adapthisteq with Rayleigh distribution) to highlight structural facial muscle grids.

📊 Extracted Biomarkers & Risk Thresholds

• Left-to-Right Structural Asymmetry (MSE): Computes Mean Squared Error between mirrored left and right facial halves (Computed_Asymmetry_MSE).
• High-Frequency Power Density Ratio: Measures the percentage of spectral energy concentrated in high-frequency facial textures (High_Frequency_Ratio).
• Automated Risk Classification: Classifies inputs into Normal Baseline, Borderline Profile, or High Risk Alert based on asymmetry and frequency thresholds.

🚀 How to Run

1. Clone this repository or download AmnesiaDiagnosticApp.m:bash
git clone https://github.com/thanusree24mis7028-bit/Early-dementia-detection-dip.git
Use code with caution.
2. Open MATLAB (ensure the Image Processing Toolbox is installed).
3. Run AmnesiaDiagnosticApp in the MATLAB Command Window.
4. Click Load Patient Image to select a facial image (.jpg, .png, .bmp), then click Execute DIP Engine to view the processed texture grid and diagnostic biomarkers.
