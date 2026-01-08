%% Project Digital Communications _FSK
clear all;
close all;
clc;
warning('off','all');
%% Message Signal Generation
Noit = 1e4; % Number of bits
x = randi([0 1], Noit, 1); % Binary message

figure(1);
subplot(2,2,1); 
stairs(x(1:8), 'Linewidth', 2);      
title('Message signal'); 
ylabel('Amplitude'); 
ylim([-0.5 1.5]);

%% Carrier Signal Generation
Tb = 0.002;      
br = 1/Tb;       
fs = 1000;       

fc0 = 3000;      
fc1 = fc0 + br;  

t1 = 0:1/(100*fs):Tb; % Time vector for 1 bit
N = length(t1);       % Samples per bit

% Carrier and quadrature signals
s1 = cos(2*pi*fc0*t1); % for '0'
s2 = cos(2*pi*fc1*t1); % for '1'
s3 = sin(2*pi*fc0*t1); % sin for '0'
s4 = sin(2*pi*fc1*t1); % sin for '1'

subplot(2,2,2); plot(t1, s1); title('Carrier Signal Fc0 (3 kHz)'); xlabel('Time'); ylabel('Amplitude');
subplot(2,2,3); plot(t1, s2); title('Carrier Signal Fc1 (3.5 kHz)'); xlabel('Time'); ylabel('Amplitude');

%% FSK Modulation
mod_Signal = [];

for i = 1:Noit
    if x(i) == 0
        mod_Signal = [mod_Signal s1]; % use fc0
    else
        mod_Signal = [mod_Signal s2]; % use fc1
    end
end

t2 = 0:1/(100*fs):Tb*Noit;

subplot(2,2,4); 
plot(t2(1:8*N), mod_Signal(1:8*N));
title('Modulated Signal for 8 bits'); 
xlabel('Time'); ylabel('Amplitude');

%% Add AWGN
SNRdB = -10; % initial SNR
rx_Signal = awgn(mod_Signal, SNRdB, 'measured');

figure(2);
subplot(2,1,1); plot(t2(1:8*N), mod_Signal(1:8*N));
title('Modulated Signal (8 bits)'); ylabel('Amplitude');
subplot(2,1,2); plot(t2(1:8*N), rx_Signal(1:8*N));
title('Received Signal with AWGN'); ylabel('Amplitude');

%% Demodulation using Non-Coherent Quadrature Receiver
demod2 = [];
for n = 1:N:length(rx_Signal)
    % Extract 1 bit segment
    segment = rx_Signal(n:n+N-1);

    % I/Q correlation for both frequencies
    I0 = sum(segment .* s1);
    Q0 = sum(segment .* s3);
    E0 = I0^2 + Q0^2;

    I1 = sum(segment .* s2);
    Q1 = sum(segment .* s4);
    E1 = I1^2 + Q1^2;

    % Decide based on max energy
    if E1 > E0
        bit = 1;
    else
        bit = 0;
    end

    demod2 = [demod2 bit];
end

%% Recovered Signal Plot
figure(4);
subplot(2,1,1); stairs(x(1:100), 'LineWidth', 2);
title('Original Message Signal'); ylabel('Amplitude');
subplot(2,1,2); stairs(demod2(1:100), 'LineWidth', 2);
title('Demodulated Signal'); ylabel('Amplitude');

%% BER vs SNR Plot
BER_sim = [];
BER_theory = [];

SNR_range = -10:2:10;

for snr = SNR_range
    % Add noise
    noisy = awgn(mod_Signal, snr, 'measured');

    % Demodulation
    demod_bits = [];
    for n = 1:N:length(noisy)
        segment = noisy(n:n+N-1);
        I0 = sum(segment .* s1);
        Q0 = sum(segment .* s3);
        E0 = I0^2 + Q0^2;

        I1 = sum(segment .* s2);
        Q1 = sum(segment .* s4);
        E1 = I1^2 + Q1^2;

        if E1 > E0
            bit = 1;
        else
            bit = 0;
        end
        demod_bits = [demod_bits bit];
    end

    % BER
    errors = sum(x ~= demod_bits');
    BER_sim = [BER_sim errors];

    % Theoretical BER for non-coherent BFSK
    EbN0 = 10^(snr/10);
    BER_theory = [BER_theory 0.5*exp(-EbN0/2)];
end

figure(3);
semilogy(SNR_range, BER_theory, 'r-', 'LineWidth', 2); hold on;
semilogy(SNR_range, BER_sim, 'b--o', 'LineWidth', 2);
legend('Theoretical', 'Simulated');
xlabel('Eb/No (dB)');
ylabel('Bit Error Rate (BER)');
grid on;
title('BER Performance of Non-Coherent BFSK');