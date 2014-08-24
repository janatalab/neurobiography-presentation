# test_music_volume.sce
#
# Plays an audio stimulus to test the volume of the sound in the scanner
##
# 09/09/05 Petr Janata

# Header variable definitions
scenario = "test_music_volume.sce";

scenario_type = trials;

response_logging = log_all;
active_buttons = 1;
button_codes = 1;

response_matching = simple_matching;

# button definitions
$space = 1;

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

# Define some basic sounds we'll be using
# The music_stim will be determined dynamically via PCL and the Matlab interface
sound {wavefile { filename = "alone.wav"; } music_wvf; attenuation=0.0;} music_stim;

# Define the basic trial type
trial {
   trial_type = correct_response;
   trial_duration = $sample_duration;
   start_delay = 0;
   
   picture stim_info;
   
   # play the stimulus
   stimulus_event {
     sound music_stim;    
     code = ""; 
		target_button = $space;
  } stim;
} play_music;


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

trial play_music;
