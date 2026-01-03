function RT = extract_lines(H,rhos,thetas,N)

% H - hough transforms
% rhos - related rho values
% thetas - related theta values
% N - number of peaks to identify
%
% RT - a N rows by 2 columns array of the peak rho and theta values

RT = zeros(N,2);

% -------------------- put your code in below ---------------------------

% NOTES: the peaks appear as elongated reagions of large values in the
% hough data. Simply identifying local maxima may not be enough as the
% central peak is sometimes slightly reduced if the lines are not exactly
% straight. You will also need to make sure you do not pick multiple
% peaks which are associated with the same line estimate.

% The suggested method of approach is to look for a global maxima over a
% region LARGER than a simple 5x5 neighbourhood. This maxima is then
% treated as the strongest line and the rho,theta value recorded. The
% region around this point is then zeroed, and the process repeated for
% the next brightest line. ie.
%
% for i=1 to N
%    1. find brightest maxima using local neigbourhood estimates (this will 
%        probably require a double for loop etc)
%    2. record the rho,theta value
%    3. blank out the neighbourhood around the identified maxima
%

% Copy H so we can suppress peaks without destroying original
Hwork = H;

% Size of suppression neighbourhood (odd number)
winR = 7;   % rho direction
winT = 7;   % theta direction

for n = 1:N
    
    % 1. Find global maximum in Hough space
    [maxval, idx] = max(Hwork(:));
    
    if maxval == 0
        break; % no more lines
    end
    
    [r_idx, t_idx] = ind2sub(size(Hwork), idx);
    
    % 2. Record rho and theta values
    RT(n,1) = rhos(r_idx);
    RT(n,2) = thetas(t_idx);
    
    % 3. Suppress neighbourhood around peak
    rmin = max(r_idx - floor(winR/2), 1);
    rmax = min(r_idx + floor(winR/2), size(Hwork,1));
    tmin = max(t_idx - floor(winT/2), 1);
    tmax = min(t_idx + floor(winT/2), size(Hwork,2));
    
    Hwork(rmin:rmax, tmin:tmax) = 0;
    
end

% ---------------------put your code in above ---------------------------

figure;

imagesc(thetas,rhos,H); %axis equal tight;
colormap(gray);
title('Hough Transform - Detected Maximas');
xlabel('Theta');
ylabel('Rho');
hold on;
plot(RT(:,2),RT(:,1),'bo');
hold off;
drawnow;

return

% -----------
% END OF FILE
