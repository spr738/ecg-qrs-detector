function tests=test_qrs
tests=functiontests(localfunctions);
end
function setupOnce(~)
addpath(fullfile(fileparts(fileparts(mfilename('fullpath'))),'src'));
end
function testSyntheticDetection(tc)
d=synthetic_ecg(250,12,42); r=detect_qrs(d.voltage,d.fs);
s=score_detections(r.indices,d.rIndices,d.fs,0.05);
verifyGreaterThanOrEqual(tc,s.sensitivity,0.9);
verifyGreaterThanOrEqual(tc,s.precision,0.9);
end
function testMatchingIsOneToOne(tc)
s=score_detections([100;101;300],[100;200],100,0.02);
verifyEqual(tc,[s.truePositive s.falsePositive s.falseNegative],[1 2 1]);
end
function testShortInput(tc)
verifyError(tc,@()detect_qrs(zeros(10,1),250),'ECG:Input');
end
