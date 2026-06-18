clear all; close all; clc

r = importrobot('planar3b.urdf');
r.DataFormat = 'row';
show(r, [0 pi/4 pi/2]);
view(0, 90);