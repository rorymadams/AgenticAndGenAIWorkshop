function features = slowAnalysis(x)
%SLOWANALYSIS Windowed statistics and anomaly detection for a signal.
%   features = slowAnalysis(x) computes, for each 50-sample trailing window
%   over the vector X: the window mean and sample standard deviation. It
%   then flags anomalies where the current sample deviates from its window
%   mean by more than 3 window standard deviations.
%
%   Returns a struct with fields mean, std (one value per full window,
%   starting at sample 50) and anomalies (indices into X).

x = x(:);
n = numel(x);
w = 50;

mu = [];
sd = [];
anomalies = [];
if n >= w
    windowCount = n - w + 1;
    s = zeros(windowCount,1,'like',x);
    for j = 1:w
        s = s + x(j:j+windowCount-1);
    end
    mu = s / w;
    ss = zeros(windowCount,1,'like',x);
    for j = 1:w
        ss = ss + (x(j:j+windowCount-1) - mu).^2;
    end
    sd = sqrt(ss / (w-1));
    anomalyMask = abs(x(w:n) - mu) > 3 * sd;
    if any(anomalyMask)
        anomalies = find(anomalyMask) + w - 1;
    end
end

features.mean = mu;
features.std = sd;
features.anomalies = anomalies;
end
