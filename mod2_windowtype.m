% STFT Window Type Modification: Rectangular vs Hamming

% 1. Load the audio file
[y, fs] = audioread('speech_sample.wav'); 
if size(y, 2) == 2
    y = mean(y, 2); % Convert to mono if necessary
end

% 2. Define the 32 ms Frame Size used in the research paper
frame_32ms = round(0.032 * fs); 
overlap_16ms = round(0.016 * fs); 

figure; % Open a new plot window

% --- Plot 1: Rectangular Window ---
subplot(2,1,1);
% Using 'rectwin' for Rectangular window
spectrogram(y, rectwin(frame_32ms), overlap_16ms, frame_32ms, fs, 'yaxis');
title('STFT Spectrogram - Rectangular Window (Notice the Spectral Leakage)');
colormap(jet);

% --- Plot 2: Hamming Window ---
subplot(2,1,2);
% Using 'hamming' for Hamming window as per the research paper
spectrogram(y, hamming(frame_32ms), overlap_16ms, frame_32ms, fs, 'yaxis');
title('STFT Spectrogram - Hamming Window (Smoother, Leakage Suppressed)');
colormap(jet);