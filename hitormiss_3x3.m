function Imatch = hitormiss_3x3(I,M)

if (ndims(I)==3)
  I=I(:,:,2);
end
if (isa(I,'uint8'))
  I=double(I)/255;
end

% --------------- INSERT YOUR CODE BELOW -----------------

% Split template into set (1) and unset (-1) pixels
B1 = (M == 1);     % foreground structure element
B2 = (M == -1);    % background structure element

% Erode image and its complement
E1 = erode_3x3(I, B1);
E2 = erode_3x3(1-I, B2);

% Hit-or-Miss result
Imatch = (E1 & E2);

% --------------- INSERT YOUR CODE ABOVE -----------------


return


% erode_3x3(I,S) - apply erosion using the 3x3 structure element S

function E = erode_3x3(I,S)

% --------------- INSERT YOUR CODE BELOW -----------------

[rows, cols] = size(I);
E = zeros(rows, cols);

% Only process valid interior pixels
for r = 2:rows-1
    for c = 2:cols-1
        
        % Extract 3x3 neighbourhood
        N = I(r-1:r+1, c-1:c+1);
        
        % Erosion rule:
        % all S==1 positions must match 1 in the image
        if all(N(S == 1) == 1)
            E(r,c) = 1;
        end
        
    end
end

% --------------- INSERT YOUR CODE ABOVE -----------------




