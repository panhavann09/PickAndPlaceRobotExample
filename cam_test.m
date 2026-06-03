clc
clear

w = webcam('Intel(R) RealSense(TM) Depth Camera 435 with RGB Module RGB', 'Resolution', '1280x720');

preview(w);
pause(2)

I = snapshot(w);

imshow(I)