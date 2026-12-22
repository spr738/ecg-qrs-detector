function r=detect_qrs(v,fs)
% Causal slope-energy QRS detector for synthetic signal experiments.
arguments
    v (:,1) double {mustBeFinite}
    fs (1,1) double {mustBePositive,mustBeFinite}
end
if fs<100 || numel(v)<round(2*fs)
    error('ECG:Input','Use at least two seconds at 100 Hz or higher.');
end
% Remove slow baseline and smooth high-frequency noise with causal averages.
long=max(2,round(0.20*fs)); short=max(2,round(0.018*fs));
baseline=filter(ones(long,1)/long,1,v);
band=filter(ones(short,1)/short,1,v-baseline);
slope=[0;diff(band)]*fs;
width=max(2,round(0.12*fs));
energy=filter(ones(width,1)/width,1,slope.^2);
candidates=find(energy(2:end-1)>=energy(1:end-2) & ...
                energy(2:end-1)>energy(3:end))+1;
init=energy(1:min(numel(energy),round(2*fs)));
signal=max(init)*0.5; noise=median(init);
threshold=zeros(size(energy)); peaks=zeros(0,1); strengths=zeros(0,1);
refractory=round(0.25*fs); lookback=round(0.18*fs);
for j=1:numel(candidates)
    k=candidates(j);
    gate=noise+0.25*(signal-noise);
    if energy(k)>gate && energy(k)>eps
        lo=max(1,k-lookback);
        [strength,local]=max(abs(v(lo:k)-baseline(lo:k)));
        loc=lo+local-1;
        if isempty(peaks) || loc-peaks(end)>=refractory
            peaks(end+1,1)=loc; strengths(end+1,1)=strength; %#ok<AGROW>
            signal=0.875*signal+0.125*energy(k);
        elseif strength>strengths(end)
            peaks(end)=loc; strengths(end)=strength;
        end
    else
        noise=0.875*noise+0.125*energy(k);
    end
    threshold(k)=gate;
end
rr=diff(peaks)/fs;
r=struct('indices',peaks,'times',(peaks-1)/fs,'rrSeconds',rr, ...
    'heartRateBpm',60./rr,'energy',energy, ...
    'band',band,'thresholdAtCandidates',threshold,'candidates',candidates);
end
