% /\/\/\/\/\/\/\/\/\/\/\/ lab 6 /\/\/\/\/\/\/\/\/\/\/\/\/\
% == Q1: Average / Median Filtering

% Average
img = imread('gradient_noise.png');

[r, c] = size(img);

out  = zeros(r,c,'uint8');

for i=1:r;
  for j=1:c;
    s = double(0);
    for di = -1:1;
      for dj=-1:1;
        ii = di + i;
        jj = dj + j;
        if ii > 0 && ii < r + 1 && jj > 0 && jj < c + 1 ;
          s = s + double(img(ii, jj));
        endif
      endfor
    endfor
    out(i,j) = uint8((s / 9));
  endfor
endfor


% Median
medout = zeros(r, c, 'uint8');
for i=1:r
  for j=1:c
    list = [];
    for id = -1:1
      for jd = -1:1
        ii = i + id;
        jj = j + jd;
        if ii > 0 && ii < r + 1 && jj > 0 && jj < c + 1
          list(end + 1) = img(ii, jj);
        endif
      endfor
    endfor
    medout(i, j) = median(list);
  endfor
endfor


figure
subplot(1,3,1); imshow(img); title("Original")
subplot(1,3,2); imshow(out); title("Avarage Filtering")
subplot(1,3,3); imshow(medout); title('median Filtering')
