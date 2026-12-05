% Lab1 =============================
img = imread('shapes.png');

% == Q1 Reversed (mirror) image
[r, c] = size(img);

mirrorImg = zeros(r, c, 'uint8');

for i=1:r
  for j=1:c
    mirrorImg(i,j) = img(i,c-j+1);
  endfor
endfor

figure; imshow(img,[]); title('original')
figure; imshow(mirrorImg,[]);

% == Q2 Image generation
% a) Gray noise
grayNoise = randi([0,255],150,150,1,'uint8');
figure; imshow(grayNoise);

% b) Thresholding: below 30 becomes 0, above 100 becomes 255, the middle stays
noisy = imread('gradient_noise.png');
figure; imshow(img,[]); title('Before Thresholding');

[rn, cn] = size(noisy);

Nimg = zeros(r,c,'uint8');

for i=1:r
  for j=1:c
    if noisy(i,j) < 30
      Nimg(i,j) = 0;
    elseif noisy(i,j) > 100
      Nimg(i,j) = 255;
    else
      Nimg(i,j) = noisy(i,j);
    endif
  endfor
endfor

figure; imshow(Nimg, []); title('after Thresholding');
% c) Binary image
binImg = randi([0,1],150,150,1,'uint8');
figure; imshow(binImg, []);

% d) Colour image
colImg = randi([0,255], 150,150,3,'uint8');
figure; imshow(colImg);


% ==  Flipped image
flipImg = zeros(r,c,'uint8');
for i=1:r
  for j=1:c
    flipImg(i,j) = img(r-i+1,j);
  endfor
endfor

figure; imshow(flipImg,[])

