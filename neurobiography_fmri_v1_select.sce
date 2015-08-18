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
scan_period = 1030;  # TR in msec -- if changing, make sure it is also modified in PCL file
pulses_per_scan = 1;

response_logging = log_all;
active_buttons = 8;
button_codes = 1,101,102,103,104,105,50,60;

response_matching = simple_matching;

# button definitions
$space = 1;
$pinky_l = 2;
$ring_l = 3;
$middle_l = 4;
$index_l = 5;
$thumb_l = 6;
$start = 7;
$finish = 8;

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
$sample_duration = 30000;  # duration of musical excerpts = 31000 
$cue_attenuation = 0.05;

# Define some basic sounds we'll be using
# The music_stim will be determined dynamically via PCL and the Matlab interface
sound {wavefile { filename = "low_note_harm.wav"; preload=false; } music_wvf; attenuation=0.0;} music_stim;

sound {wavefile { filename = "nostalgic.wav";}; attenuation=$cue_attenuation;} nostalgia_snd;
sound {wavefile { filename = "happy.wav";}; attenuation=$cue_attenuation;} happy_snd;
sound {wavefile { filename = "sad.wav";}; attenuation=$cue_attenuation;} sad_snd;
sound {wavefile { filename = "vividness.wav";}; attenuation=$cue_attenuation;} vivid_snd;
sound {wavefile { filename = "frequently_remembered.wav";}; attenuation=$cue_attenuation;} freq_remember_snd;
sound {wavefile { filename = "number_of_memories.wav";}; attenuation=$cue_attenuation;} num_memories_snd;
sound {wavefile { filename = "spontaneously.wav";}; attenuation=$cue_attenuation;} spontaneous_snd;
sound {wavefile { filename = "eyes_closed.wav";}; attenuation=$cue_attenuation;} eyes_closed_snd;
sound {wavefile { filename = "eyes_open.wav";}; attenuation=$cue_attenuation;} eyes_open_snd;
sound {wavefile { filename = "photo_coming.wav";}; attenuation=$cue_attenuation;} photo_coming_snd;
sound {wavefile { filename = "ok.wav";}; attenuation=$cue_attenuation;} ok_snd;
sound {wavefile { filename = "music_done.wav";}; attenuation=$cue_attenuation;} music_done_snd;

# Create the placeholder for the picture
picture {bitmap {filename = "default.jpg"; preload=false;} picture_data; x=0; y=0;} picture_stim;

# Define the basic trial types for playing music and showing pictures
trial {
   trial_type = fixed;
   trial_duration = $sample_duration;
   start_delay = 0;
   
   # picture stim_info;
   
   # play the stimulus
   stimulus_event {
     sound music_stim;    
     code = ""; 
   } music_event;
} play_music;

trial {
   trial_type = fixed;
   trial_duration = $sample_duration;
   start_delay = 0;
   
   # picture stim_info;
   
   # play the stimulus
   stimulus_event {
     picture picture_stim;    
     code = ""; 
   } picture_event;
} show_picture;

# Define the trial types associated with the post-stimulus judgments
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
			caption="Nostalgia";
		};
		x=0; y=0;
	};
	
	stimulus_event {
		sound nostalgia_snd;
		code = "nostalgia_cue";
		response_active = true;
	};	
} make_nostalgia_judgment;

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
			caption="Happy";
		};
		x=0; y=0;
	};
	
	stimulus_event {
		sound happy_snd;
		code = "happy_cue";
		response_active = true;
	};	
} make_happy_judgment;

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
			caption="Sad";
		};
		x=0; y=0;
	};
	
	stimulus_event {
		sound sad_snd;
		code = "sad_cue";
		response_active = true;
	};	
} make_sad_judgment;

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
			caption="Vividness";
		};
		x=0; y=0;
	};
	
	stimulus_event {
		sound vivid_snd;
		code = "vividness_cue";
		response_active = true;
	};	
} make_vividness_judgment;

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
			caption="Frequently Remembered";
		};
		x=0; y=0;
	};
	
	stimulus_event {
		sound freq_remember_snd;
		code = "freq_remember_cue";
		response_active = true;
	};	
} make_freq_remember_judgment;

trial
{
	trial_type = specific_response;
	trial_duration = forever;
	terminator_button = 2,3,4,5;
	
	start_delay = $stim_judge_delay;
	
	picture
	{
		text
		{
			caption="#Memories";
		};
		x=0; y=0;
	};
	
	stimulus_event {
		sound num_memories_snd;
		code = "num_memories_cue";
		response_active = true;
	};	
} make_num_memories_judgment;

trial
{
	trial_type = specific_response;
	trial_duration = forever;
	terminator_button = 2,3,4,5;
	
	start_delay = $stim_judge_delay;
	
	picture
	{
		text
		{
			caption="Spontaneous";
		};
		x=0; y=0;
	};
	
	stimulus_event {
		sound spontaneous_snd;
		code = "spontaneity_cue";
		response_active = true;
	};	
} make_spontaneity_judgment;

trial
{
	trial_type = fixed;
	trial_duration = stimuli_length;

	sound photo_coming_snd;
	time = 0;	
} photo_coming_cue;

trial
{
	trial_type = fixed;
	trial_duration = stimuli_length;
	start_delay = 100;
	sound eyes_closed_snd;
	time = 0;
} eyes_closed_cue;

trial
{
	trial_type = fixed;
	trial_duration = 29000;
	start_delay = 1000;
	sound eyes_closed_snd;
	time = 0;
} rest_period;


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
   trial_type = specific_response;
   terminator_button = $space, $finish;
   trial_duration = forever;  
   
   picture{
      text{
         caption = "Hit space to begin the run";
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

