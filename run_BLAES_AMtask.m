
%% Author: Martina Hollearn <martina.hollearn@psych.utah.edu>
%%
%% $BEGIN_BCI2000_LICENSE$
%% 
%% This file is part of BCI2000, a platform for real-time bio-signal research.
%% [ Copyright (C) 2000-2021: BCI2000 team and many external contributors ]
%% 
%% BCI2000 is free software: you can redistribute it and/or modify it under the
%% terms of the GNU General Public License as published by the Free Software
%% Foundation, either version 3 of the License, or (at your option) any later
%% version.
%% 
%% BCI2000 is distributed in the hope that it will be useful, but
%%                         WITHOUT ANY WARRANTY
%% - without even the implied warranty of MERCHANTABILITY or FITNESS FOR
%% A PARTICULAR PURPOSE.  See the GNU General Public License for more details.
%% 
%% You should have received a copy of the GNU General Public License along with
%% this program.  If not, see <http://www.gnu.org/licenses/>.
%% 
%% $END_BCI2000_LICENSE$
%% http://www.bci2000.org 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
rng('shuffle'); %randomize stim/image sequence (Seed to clock time)

clear;
close all;

if isunix
    slash = '/';
else
    slash = '\';
end


%% Set the path of the BCI2000 main directory here
%settings.BCI2000path = 'C:\Users\Brunnerlab\Desktop\BLAES_Aim1\Aim1_LongDelay';
%settings.BCI2000path = fullfile('C:','Paradigms');
settings.BCI2000path = '/Users/martinahollearn/Library/CloudStorage/Box-Box/InmanLab/BLAES_task_codes/AM_task';

% Add BCI2000 tools to path
addpath(genpath(fullfile(cd,'..','..','BCI2000','BCI2000Tools')))


%% Settings
settings.SamplingRate          = '2000'; % device sampling rate
settings.SampleBlockSize       = '200';     % number of samples in a block - what's this?
%settings.StimulationDuration   = '1s';
settings.PreRunDuration        = '2s';
settings.PostRunDuration       = '0.5s';
settings.ElaborationDuration   = '17s';
settings.TaskDuration          = '3s';
settings.MaxSearchDuration     = '17s';
settings.InstructionDuration   = '64000s';
settings.DistractorDuration    = '7s'; 
settings.SyncPulseDuration     = '0s';
settings.BaselineMinDuration   = '0.5s';
settings.BaselineMaxDuration   = '1.5s';
settings.NumberOfSequences     = '1';
settings.StimulusWidth         = '40';
settings.WindowTop             = '0';
settings.WindowLeft            = '0';
settings.WindowWidth           = '640';
settings.WindowHeight          = '480';
settings.BackgroundColor       = '0xFFFFFF'; %black
settings.CaptionColor          = '0x000000';
settings.CaptionSwitch         = '1';
settings.WindowBackgroundColor = '0xFFFFFF';
settings.ITI                   = '3s';
settings.beforeISI             = '1s';
settings.betweenISI            = '0.5s';
settings.FixationMin           = '0.5';
settings.FixationMax           = '1.5';
settings.SubjectName           = 'BCI';
settings.DataDirectory         = fullfile('..',slash,',,', slash, 'data');
settings.SubjectSession        = 'auto';
settings.SubjectRun            = '01';
settings.parm_filename         = fullfile(settings.BCI2000path,'parms'); %where the parm file is going and rename it to spec the task name
settings.UserComment           = 'Enter user comment here';
settings.ShadedBoxBlockDuration    = '0.5s';
settings.ShadedBoxStimulusDuration = '0.5s';

settings.instructionpath   = fullfile(settings.BCI2000path, 'instructions');
settings.imagepath    = fullfile(settings.BCI2000path,'imageset');
settings.boxespath     = fullfile(settings.BCI2000path,'imageset','shaded_boxes');
settings.practicepath   = fullfile(settings.BCI2000path,'imageset','practice');

%% Main task setup
ALL_IMAGES = dir(fullfile(settings.BCI2000path,'imageset','Word_list', '*.PNG'));

n_breakouts = 4;
n_images_per_breakout = 12; 

% Check total images are sufficient
total_needed = n_breakouts * n_images_per_breakout;
if length(ALL_IMAGES) < total_needed
    error('Not enough images for %d breakouts of %d images each.', n_breakouts, n_images_per_breakout);
end

% Split into breakout groups
breakout_groups = cell(1, n_breakouts);
for i = 1:n_breakouts
    start_idx = (i-1)*n_images_per_breakout + 1;
    end_idx = i*n_images_per_breakout;
    breakout_groups{i} = ALL_IMAGES(start_idx:end_idx);
end

%% Practice task setup
PRACTICE_IMAGES = dir(fullfile(settings.practicepath, 'Word_list', '*.PNG'));

% Optional: select a fixed number of practice images, e.g., 6
n_practice_images = 6;
if length(PRACTICE_IMAGES) < n_practice_images
    error('Not enough practice images available.');
end

practice_set = PRACTICE_IMAGES(1:n_practice_images);


%% Write out param files
for breakoutnum_iter = 1:n_breakouts
    script_BLAES_AMtask_parameter( ...
        settings, ...
        ALL_IMAGES, ...
        slash, ...
        breakout_groups{breakoutnum_iter}, ...
        breakoutnum_iter, ...
        practice_set ...
    );
end
