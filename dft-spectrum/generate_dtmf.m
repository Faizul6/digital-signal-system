%% Part (e) — DTMF generator function
% Save this as: generate_dtmf.m

function signal = generate_dtmf(digits)
    % Input:  digits — vector of digits e.g. [1 2 3 4]
    % Output: signal — dual tone audio signal
    
    % Parameters
    fs        = 8000;          % sample rate = 8kHz
    t_tone    = 0.075;         % 75ms tone duration
    t_break   = 0.030;         % 30ms break duration
    
    % DTMF frequency table
    % Row: index corresponds to digit layout
    row_freqs = [941, 697, 697, 697, ...   % 0,1,2,3
                 770, 770, 770, ...         % 4,5,6
                 852, 852, 852, ...         % 7,8,9
                 941, 941];                 % *,#
    
    col_freqs = [1336, 1209, 1336, 1477, ...% 0,1,2,3
                 1209, 1336, 1477, ...      % 4,5,6
                 1209, 1336, 1477, ...      % 7,8,9
                 1209, 1477];               % *,#
    
    % Time vectors for tone and break
    t_tone_vec  = (0:round(fs*t_tone)-1)  / fs;
    t_break_vec = zeros(1, round(fs*t_break));
    
    % Build signal digit by digit
    signal = [];
    
    for i = 1:length(digits)
        d = digits(i);
        
        % Get frequencies for this digit
        f_row = row_freqs(d+1);    % +1 for MATLAB indexing
        f_col = col_freqs(d+1);
        
        % Generate tone = sum of two cosines
        % Exactly: x(t) = cos(2π·f_row·t) + cos(2π·f_col·t)
        tone = cos(2*pi*f_row*t_tone_vec) + ...
               cos(2*pi*f_col*t_tone_vec);
        
        % Normalize to prevent clipping
        tone = tone / max(abs(tone));
        
        % Append tone + break
        signal = [signal, tone, t_break_vec];
    end
end