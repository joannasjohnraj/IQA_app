Implementation of "Subjective Image Quality Assessment with Boosted Triplet Comparisons"

@ARTICLE{2021arXiv210800201M,
        author = {{Men}, Hui and {Lin}, Hanhe and {Jenadeleh}, Mohsen and {Saupe}, Dietmar},
        title = "{Subjective Image Quality Assessment with Boosted Triplet Comparisons}",
        journal = {arXiv e-prints},
        keywords = {Computer Science - Computer Vision and Pattern Recognition},
        year = 2021,
        month = jul,
        eid = {arXiv:2108.00201},
        pages = {arXiv:2108.00201},
        archivePrefix = {arXiv},
        eprint = {2108.00201},
        primaryClass = {cs.CV},
        adsurl = {https://ui.adsabs.harvard.edu/abs/2021arXiv210800201M},
        adsnote = {Provided by the SAO/NASA Astrophysics Data System}
}
% -------------------------------------------------------------------------------------------------
% -------------------------------------------------------------------------------------------------
% -------------------------------------------------------------------------------------------------
% -------------------------------------------------------------------------------------------------
% -------------------------------------------------------------------------------------------------
% -----------------------------Images in KonFiG-IQA---------------------------------------
- 10 source images can be found in "IMAGES/reference_images"

- All images in Experiment I, i.e., KonFiG-IQA PartA ("IMAGES/PartA"): 
each reference image of the 10 sources was distorted by 7 types of distortions at 13 levels

- All images in Experiment II, i.e., KonFiG-IQA PartB ("IMAGES/PartB"): 
each reference image of the 10 sources was distorted by motionblur at 31 levels

% -----------------------Add Distortion and Artefact Amplification----------------------
In "main_adddistortion_amplification.m": 
1) code for adding 7 types of distortions to the reference image 
2) amplify the artefacts of the distorted image w.r.t. the reference


% -------------------------------------------------------------------------------------------------
% -------------------------------------------------------------------------------------------------
% -------------------------------------------------------------------------------------------------
% ------------------------------------DATA---------------------------------------------------------
There are 700592 triplet responses in Experiment I (EXP_I/data1.mat(.csv)).
There are 349738 triplet responses in Experiment II (EXP_II/data2.mat(.csv)) (268740 for plain TC, 80998 for AZF).
There are 75519 DCR ratings in Experiment III (EXP_III/data3.mat(.csv))

% -------------------------------------------------------------------------------------------------
% -------------------------------------------------------------------------------------------------
% -----------------------------Triplet Reconstruction---------------------------------------
For both Experiment I and II, responses from the crowdsourcing experiment can be found in "DATA/EXP_I(resp. EXP_II)"

"main_reconstruction.m": reconstruct JND scales from triplet comparisons
Take Experiment I for example: 
Reconstructed JND scales for all 560 sequences (10 sources * 7 distortions * 8TCs) by calling "reconstruct_all1"



% -------------------------------------------------------------------------------------------------
Note: Ratings from Experiment III (DCR) are provided in DATA/EXP_III
