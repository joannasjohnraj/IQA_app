%% 7 Types of Distortion
clear

addpath('adddistortion')
addpath('utils')

ref =  imread('IMAGES/reference_images/SRC03_0.png'); % reference image

%% ---- color diffusion
k = 5;
dist_colordiffusion = imcolordiffuse(ref,k);

%% ---- high sharpen
k = 5;
dist_highsharpen = imsharpenHi(ref,k);

%% ---- jitter
k = 5;
dist_jitter = imjitter(ref, k);

%% ----- JPEG 2000
ratio = 100; 
imwrite(ref,'dist.jp2','jp2','CompressionRatio', ratio);
system('j2k_to_image -i dist.jp2 -o dist.bmp');
dist_jpeg2k = imread('dist.bmp');
%% ----- lens blur
k = 15; 
dist_lensblur = imlensblur(ref,k);

%% ---- motion blur
k = 15 ; 
dist_motionblur = immotionblur(ref, k, 45);

%% ---- multiplicative noise
k = 0.5 ;
dist_multinoise = imspecklenoise(ref, k);


%%  visualize  reference image + 7 types of distortions

subplot(2,4,1)
imshow(ref)
title('Reference Image')

subplot(2,4,2)
imshow(dist_colordiffusion)
title('Color Diffusion')

subplot(2,4,3)
imshow(dist_highsharpen)
title('High Sharpen')

subplot(2,4,4)
imshow(dist_jitter)
title('Jitter')

subplot(2,4,5)
imshow(dist_jpeg2k)
title('JPEG 2000')


subplot(2,4,6)
imshow(dist_lensblur )
title('Lens Blur')

subplot(2,4,7)
imshow(dist_motionblur)
title('Motion Blur')

subplot(2,4,8)
imshow(dist_multinoise)
title('Multiplicative Noise')

%% 
%% Generate All Distorted Images for KonFiG-Part A
clear
load('KonFiG-IQA/IMAGES/Parameters/paras_A.mat')
dirsav= 'repoduce_A/';
reproduce_distims_A(paras_A, dirsav) ;

%% Generate All Distorted Images for KonFiG-Part B
clear
load('KonFiG-IQA/IMAGES/Parameters/paras_B.mat')
dirsav= 'repoduce_B/';
reproduce_distims_B(paras_B, dirsav) ;


%% ------------------------- Artefact Amplification -------------------------
%% Amplify the Artefacts w.r.t. the Reference Image
clear
alpha = 3; % amplification factor, default = 2
ref =  imread('IMAGES/reference_images/SRC03_0.png'); % reference image
dist=  imread('IMAGES/PartA/SRC03/highsharpen/SRC03_highsharpen_3.png'); % distorted image
dist_amplified=generate_ampli(ref, dist, alpha);

subplot(1,2,1)
imshow(dist)

subplot(1,2,2)
imshow(dist_amplified)