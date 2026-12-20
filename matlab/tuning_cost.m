function cost = tunning (k) 
assignin ('base', 'k', k); %assignin is a builtin function for optimization 
sim ('case2_isolated_pid_ga_tuning.slx'); %simulate 
cost= ITAE (length(ITAE)); 
end 