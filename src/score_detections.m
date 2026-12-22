function s=score_detections(found,truth,fs,tolerance)
% One-to-one matching in chronological order.
arguments
    found (:,1) double
    truth (:,1) double
    fs (1,1) double {mustBePositive}
    tolerance (1,1) double {mustBeNonnegative} = 0.05
end
found=sort(found); truth=sort(truth); used=false(size(truth)); errors=[];
for k=1:numel(found)
    distance=abs(truth-found(k)); distance(used)=Inf;
    [d,j]=min(distance);
    if ~isempty(d) && d<=tolerance*fs
        used(j)=true; errors(end+1,1)=(found(k)-truth(j))/fs; %#ok<AGROW>
    end
end
tp=sum(used); fp=numel(found)-tp; fn=numel(truth)-tp;
s=struct('truePositive',tp,'falsePositive',fp,'falseNegative',fn, ...
    'sensitivity',tp/max(1,tp+fn),'precision',tp/max(1,tp+fp),'timingError',errors);
end
