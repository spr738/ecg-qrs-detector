root=fileparts(mfilename('fullpath')); addpath(fullfile(root,'src'));
d=synthetic_ecg(); r=detect_qrs(d.voltage,d.fs);
s=score_detections(r.indices,d.rIndices,d.fs);
fprintf('Synthetic sensitivity %.3f, precision %.3f\n',s.sensitivity,s.precision);
figure; plot(d.time,d.voltage); hold on;
plot((r.indices-1)/d.fs,d.voltage(r.indices),'ro'); xlabel('Time (s)'); ylabel('Amplitude');
