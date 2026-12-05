% /\/\/\/\/\/\ Lab 5 /\/\/\/\/\/\/\/\
% stretching constrant
img = imread('lowcontrast.png');

[r, c] = size(img);

I1 = zeros(r, c, 'uint8');
lo = double(min(img(:)))
hi = double(max(img(:)))

for i = 1:r
  for j = 1 :c
    I1(i, j) = (double(img(i, j)) - lo) /  (hi - lo) * 255;
  endfor
endfor

% rebuild image from hiegher bits
high = zeros(r,c);

for i=4:7
  high = high + double(bitget(img, i + 1 ) * 2^i) ;
endfor

low = zeros(r, c);

% get lower bits
low = img - high;
figure;
subplot(2,2,1); imshow(img); title('original');
subplot(2,2,2); imshow(I1); title('constrant stretching');
subplot(2,2,3); imshow(uint8(high)); title('higher bits');
subplot(2,2,4); imshow(uint8(low),[]); title('lower bits');
