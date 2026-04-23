% ------- Reconstrction from triplet responses to JND scales
%% reconstruct JND scales for Experiment I 
clear
addpath('utils')
load('DATA/EXP_I/data1.mat')
% --- input: data matrix
%            data structure:
%            [source, distortion type, boost type, triplet_left, triplet_pivot, triplet_right, HIT id, assignment id, worker id, answer, time, 'source-distortiontype-boosttype', 'triplet']
% --- output：reconstructed JND scales
T=cell2table(data1);        
G = findgroups(T.data112);
Tarray = table2array(T(:,1:end));

output_all_1= splitapply(@reconstruct_all1,Tarray,G); 

%% reconstruct JND scales for Experiment II 
clear
addpath('utils')
load('DATA/EXP_II/data2.mat')
% --- input: data matrix
%            data structure:
%            [source, distortion type, boost type, triplet_left, triplet_pivot, triplet_right, HIT id, assignment id, worker id, answer, time, 'source-distortiontype-boosttype', 'triplet']
% data structure: (only 1 distortion type: motion blue)
% [source, distortion type, boost type, triplet_left, triplet_pivot, triplet_right, HIT id, assignment id, worker id, answer, time, 'source-boosttype', 'triplet']
% --- output：reconstructed JND scales
T=cell2table(data2);    
G = findgroups(T.data212);
Tarray = table2array(T(:,1:end));
output_all_2= splitapply(@reconstruct_all2,Tarray,G); 
