Practice images - Image Processing

All are 256x256 grayscale uint8, so they work in any lab.

1. shapes.png
   3 objects, one of them has a hole.

- object count = 3 (with 4-connectivity and with 8-connectivity)
- areas: 3721, 3832, 6561 pixels
- hole count = 1 (the disc)
  Try: ccl, hole detection, distance transform.

2. lowcontrast.png
   Same shapes, squeezed into a narrow range (95-155).
   Try: contrast stretching, histogram equalization.

3. dark.png
   Dark image (0-73) that still has detail.
   Try: log transform, gamma below 1.

4. gradient_noise.png
   A ramp plus gaussian noise.
   Try: histogram, average and weighted filters.

5. saltpepper.png
   Same as shapes, with salt and pepper added.
   Try: median against average, and look at the difference.

5x5 matrix for hand testing:
A = [0 0 0 0 0;
0 1 1 0 0;
0 1 0 1 0;
0 0 1 1 0;
0 0 0 0 0];
4-connected = 2 objects
8-connected = 1 object

Images that ship with MATLAB itself:
cameraman.tif, coins.png, pout.tif, moon.tif, rice.png, text.png
