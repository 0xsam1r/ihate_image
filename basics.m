%/\/\/\/\/\/\/\/\/\/\/\/\/\/\/ Attention /\//\/\/\/\/\/\/\/\/\/\/\/\/\/\/\/\/\/\\/
% apply every code in this file by yourself to get the most benefits
% written by 0xsam1r (0xsam1r@proton.me)
% run using the the green run icon above or by typing file name in command window
% image is a matrix
% Don't forget to save your file t-t
%=================================================================================

% read image inside varable img
img = imread('../dark.png');

% print pixel at index row 7, colmun 8
img(7,8)

% get sizes of image
[r,c] = size(img);

oneImage = ones(r,c,'uint8');

zerosImage = zeros(r,c,'uint8');

% print value
r
c

# loop throw image each line colmuns line by line
for i=1:r
  for j=1:c
  % copy image into oneImage
  oneImage(i, j) = img(i,j);
  endfor
endfor

% show iamge in new windw
figure; imshow(oneImage);

% ==== welcome to image color ranges =====
% use image min and max values as color ranges
figure; imshow(oneImage, [])

% use color ranges from 1 to 17
figure; imshow(oneImage,[1,17])
