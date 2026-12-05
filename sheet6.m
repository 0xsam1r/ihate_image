% /\/\/\/\/\/\/\/\/\/\/\/ lab 6 /\/\/\/\/\/\/\/\/\/\/\/\/\
% == Q1: Average / Median Filtering

% Average 3*3
img = imread('shapes.png');

[r, c] = size(img);


I1  = zeros(r,c,'uint8');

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
    I1(i,j) = uint8((s / 9));
  endfor
endfor

% weighted average
K = [1 2 1;
     2 4 2;
     1 2 1];

I2 = zeros(r, c, 'uint8');

for i = 1:r
  for j = 1:c
    s = double(0);
    for id=-1:1
      for jd=-1:1
        ii = i + id;
        jj = j + jd;
        if ii > 0 && ii < r + 1 && jj > 0 && jj < c + 1
        s = s + K(id + 2, jd + 2) * double(img(ii, jj));
        endif
      endfor
    endfor
    I2(i, j) =  s / sum(K(:)) ;
  end
end


% Median
I3 = zeros(r, c, 'uint8');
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
    I3(i, j) = median(list);
  endfor
endfor

% Laplacain
K = [0  1  0;
     1 -4  1;
     0  1  0];

I4 = zeros(r, c, 'uint8');

for i = 1:r
  for j = 1:c
    s = double(0);
    for id=-1:1
      for jd=-1:1
        ii = i + id;
        jj = j + jd;
        if ii > 0 && ii < r + 1 && jj > 0 && jj < c + 1
        s = s + K(id + 2, jd + 2) * double(img(ii, jj));
        endif
      endfor
    endfor
    I4(i, j) =  s;
  end
end

% sobel

Gx = [-1 -2 -1; 0 0 0; 1 2 1];
Gy = [-1 0 1; -2 0 2; -1 0 1];

I5 = zeros(r, c, 'uint8');

for i=1:r
  for j= 1:c
    x = double(0);
    y = double(0);
    for id = -1:1
      for jd = -1:1
        ii = i + id;
        jj = j + jd;
        if ii > 0 && ii < r + 1 && jj > 0 && jj < c + 1
          x = x + Gx(id+2, jd + 2) * img(ii, jj);
          y = y + Gy(id+2, jd + 2) * img(ii, jj);
        endif
      endfor
    endfor
    I5(i, j) = sqrt(x^2 + y^2);
  endfor
endfor
figure
subplot(2,3,1); imshow(img,[]); title("Original")
subplot(2,3,2); imshow(I1, []); title("Avarage Filtering")
subplot(2,3,3); imshow(I2, []); title('weighted average')
subplot(2,3,4); imshow(I3, []); title('median Filtering')
subplot(2,3,5); imshow(I4, []); title('Laplacain')
subplot(2,3,6); imshow(I5, []); title('sobel');
