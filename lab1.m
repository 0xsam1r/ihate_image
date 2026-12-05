% Lab1 =============================
img = imread('lowcontrast.png');
figure; imshow(img,[])

% == Q1 Reversed (mirror) image
[r, c] = size(img);
for i=1:r
  for j=1:c
    mirrorImg(i,j) = img(i,c-j+1);
  endfor
endfor

figure; imshow(mirrorImg,[]);

% == Q2 Image generation
% a) Gray noise
grayNoise = randi([0,255],150,150,1,'uint8');
figure; imshow(grayNoise);

% b) Thresholding: below 30 becomes 0, above 100 becomes 255, the middle stays
Nimg = zeros(r,c,'uint8');

for i=1:r
  for j=1:c
    if img(i,j) < 30;
      Nimg(i,j) = 0;
    elseif img(i,j) > 100;
      Nimg(i,j) = 255;
    else
      Nimg(i,j) = img(i,j);
    endif
  endfor
endfor

figure; imshow(Nimg, [])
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

