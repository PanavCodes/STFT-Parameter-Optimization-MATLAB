% STFT Frame Size Modification (Time-Frequency Resolution Trade-off)

% 1. Load the audio file
% Make sure 'speech_sample.wav' is in your Current Folder
[y, fs] = audioread('speech_sample.wav'); 

% If the audio is stereo (2 channels), convert it to mono (1 channel)
if size(y, 2) == 2
    y = mean(y, 2);
end

% 2. Define Window Sizes based on the research paper
% The paper uses a 32ms frame for good frequency resolution and continuity [4].
% We will compare it with a 10ms frame to see the difference.

% Convert milliseconds to number of samples (fs is samples per second)
frame_10ms = round(0.010 * fs); % 10 ms window
overlap_5ms = round(0.005 * fs); % 50% overlap

frame_32ms = round(0.032 * fs); % 32 ms window [4]
overlap_16ms = round(0.016 * fs); % 16 ms overlap [4]

% 3. Generate the Spectrograms using STFT
% We use the Hamming window as recommended by the research to suppress leakage [4]

figure; % Opens a new window for the plots

% --- Plot 1: Short Window (10 ms) ---
subplot(2,1,1); % Creates the top plot
% spectrogram(signal, window_size, overlap, nfft, sampling_rate, 'yaxis')
spectrogram(y, hamming(frame_10ms), overlap_5ms, frame_10ms, fs, 'yaxis');
title('STFT Spectrogram - 10 ms Frame (Better Time Resolution)');
colormap(jet); % Adds color to the plot

% --- Plot 2: Long Window (32 ms) ---
subplot(2,1,2); % Creates the bottom plot
spectrogram(y, hamming(frame_32ms), overlap_16ms, frame_32ms, fs, 'yaxis');
title('STFT Spectrogram - 32 ms Frame (Better Frequency Resolution)');
colormap(jet);