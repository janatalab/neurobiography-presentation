# neurobiography_fmri_v1_select.sce
#
# Runs autobio experiment in the scanner
#
# This script relies on the Matlab extension and also talking to our
# mysql database on atonal.
#
# 09/09/05 Petr Janata
# 18Aug2014 PJ adapted from autobio_select_fmri_v2

# Header variable definitions
scenario = "neurobiography_fmri_v1_select";
pcl_file = "neurobiography_fmri_v1_select.pcl";

scenario_type = fMRI_emulation;  # fMRI_emulation, fMRI
pulse_code = 255;  # id number for pulses
scan_period = 2500;  # TR in msec -- if changing, make sure it is also modified in PCL file
pulses_per_scan = 1;

response_logging = log_all;
active_buttons = 7;
button_codes = 1,101,102,103,104,105,50;

response_matching = simple_matching;

# button definitions
$space = 1;
$pinky_l = 2;
$ring_l = 3;
$middle_l = 4;
$index_l = 5;
$thumb_l = 6;
$start = 7;

# Global sound parameters
$stim_judge_delay = 1000;

# Stimulus and trial definitions
begin;

picture {} default;

picture 
{
	text
	{
		caption = "stim_id:";
	} stim_info_caption;
	x=0;y=0;
} stim_info;

# Set various parameters
$sample_duration = 31000;  # duration of musical excerpts = 31000 
$cue_attenuation = 0.0;

# Define some basic sounds we'll be using
# The music_stim will be determined dynamically via PCL and the Matlab interface
sound {wavefile { filename = "low_note_harm.wav"; preload=false; } music_wvf; attenuation=0.0;} music_stim;
sound {wavefile { filename = "autobiographical.wav";}; attenuation=$cue_attenuation;} autobio_snd;
sound {wavefile { filename = "pleasantness.wav";}; attenuation=$cue_attenuation;} affect_snd;
sound {wavefile { filename = "aroused.wav";}; attenuation=$cue_attenuation;} aroused_snd;
sound {wavefile { filename = "familiarity.wav";}; attenuation=$cue_attenuation;} famil_snd;
sound {wavefile { filename = "memory_focus.wav";}; attenuation=$cue_attenuation;} memory_focus_snd;
sound {wavefile { filename = "music_focus.wav";}; attenuation=$cue_attenuation;} music_focus_snd;
sound {wavefile { filename = "ok.wav";}; attenuation=$cue_attenuation;} ok_snd;
sound {wavefile { filename = "music_done.wav";}; attenuation=$cue_attenuation;} music_done_snd;


# Define the basic trial type
trial {
   trial_type = fixed;
   trial_duration = $sample_duration;
   start_delay = 0;
   
   picture stim_info;
   
   # play the stimulus
   stimulus_event {
     sound music_stim;    
     code = ""; 
   } stim;
} play_music;

trial
{
	trial_type = specific_response;
	trial_duration = forever;
	terminator_button = 3,5;
	
	start_delay = $stim_judge_delay;
	
	picture
	{
		text
		{
			caption="Familiarity";
		};
		x=0; y=0;
	};
	
	stimulus_event {
		sound famil_snd;
		code = "famil_cue";
		response_active = true;
	};	
} make_famil_judgment;

trial
{
	trial_type = specific_response;
	trial_duration = forever;
	terminator_button = 2,3,4,5,6;
	
	start_delay = $stim_judge_delay;
	
	picture
	{
		text
		{
			caption="Pleasantness";
		};
		x=0; y=0;
	};
	
	stimulus_event {
		sound affect_snd;
		code = "affect_cue";
		response_active = true;
	};	
} make_affect_judgment;

trial
{
	trial_type = specific_response;
	trial_duration = forever;
	terminator_button = 2,3,4,5,6;
	
	start_delay = $stim_judge_delay;
	
	picture
	{
		text
		{
			caption="Aroused";
		};
		x=0; y=0;
	};
	
	stimulus_event {
		sound aroused_snd;
		code = "aroused_cue";
		response_active = true;
	};	
} make_arousal_judgment;

trial
{
	trial_type = specific_response;
	trial_duration = forever;
	terminator_button = 3,4,5;
	
	start_delay = $stim_judge_delay;
	
	picture
	{
		text
		{
			caption="Autobiographical";
		};
		x=0; y=0;
	};
	
	stimulus_event {
		sound autobio_snd;
		code = "autobio_cue";
		response_active = true;
	};	
} make_autobio_judgment;

trial
{
	trial_type = specific_response;
	trial_duration = forever;
	terminator_button = 2,3,4,5,6;
	
	start_delay = $stim_judge_delay;
	
	picture
	{
		text
		{
			caption="Music Focus";
		};
		x=0; y=0;
	};
	
	stimulus_event {
		sound music_focus_snd;
		code = "music_focus_cue";
		response_active = true;
	};	
} make_music_focus_judgment;

trial
{
	trial_type = specific_response;
	trial_duration = forever;
	terminator_button = 2,3,4,5,6;
	
	start_delay = $stim_judge_delay;
	
	picture
	{
		text
		{
			caption="Memory Focus";
		};
		x=0; y=0;
	};
	
	stimulus_event {
		sound memory_focus_snd;
		code = "memory_focus_cue";
		response_active = true;
	};	
} make_memory_focus_judgment;

trial
{
	trial_type = fixed;
	trial_duration = 1000;

	sound ok_snd;
	time = 0;	
} ok_sound;

trial
{
	trial_type = fixed;
	trial_duration = stimuli_length;

	sound music_done_snd;
	time = 0;	
} music_done;

trial {
   trial_type = first_response;
   trial_duration = forever;  
   
   picture{
      text{
         caption = "Hit space to begin the experiment";
      } move_on_caption;
      x=0; y=0;
   };  
   code = "pause_screen";
   target_button = $space;
} move_to_next;

trial {
   trial_type = specific_response;
   terminator_button = 7;
   trial_duration = forever;  
   
   picture{
      text{
         caption = "Hit 's' to start the run";
      };
      x=0; y=0;
   };  
   code = "wait_to_start_run_screen";
   target_button = $start;
} start_run;

trial {
	trial_type = fixed;
	trial_duration = 100;
	
	picture{
		text{
			caption = "Initializing Matlab engine";
		} status_caption;
		x=0; y=0;
	};
} status;

