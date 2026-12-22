function d=synthetic_ecg(fs,seconds,seed)
% Synthetic waveform for algorithm testing. No patient data.
arguments
    fs (1,1) double {mustBeInteger,mustBePositive} = 250
    seconds (1,1) double {mustBePositive} = 12
    seed (1,1) double {mustBeInteger,mustBeNonnegative} = 42
end
if fs<100, error('ECG:Rate','Use at least 100 samples per second.'); end
t=(0:round(seconds*fs)-1)'/fs;
beats=(0.6:0.8:seconds-0.2)';
v=0.06*sin(2*pi*0.33*t);
for k=1:numel(beats)
    q=t-beats(k);
    v=v+0.12*exp(-((q+0.18)/0.035).^2) ...
       -0.18*exp(-((q+0.025)/0.009).^2) ...
       +1.00*exp(-(q/0.012).^2) ...
       -0.25*exp(-((q-0.025)/0.012).^2) ...
       +0.25*exp(-((q-0.22)/0.06).^2);
end
stream=RandStream('mt19937ar','Seed',seed);
v=v+0.015*randn(stream,size(v));
d=struct('time',t,'voltage',v,'rIndices',round(beats*fs)+1,'fs',fs);
end
