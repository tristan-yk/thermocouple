function [filtered, real, error] = lowpass_filter(T, V_analog, time)
    V_offset = 0.1;
    gain = 1001;
    deltaS = (25 - 6.5) * 1e-6;
    bias_offset = 0;

    persistent prev t_old
    if isempty(t_old)
        t_old = time;
    end
    if isempty(prev)
        prev = (V_analog - V_offset) / gain / deltaS + bias_offset;
    end
    
    dt = time - t_old;
    
    real = T;
    tau = 2;
    alpha = dt / tau;
    new_meas = (V_analog - V_offset) / gain / deltaS + bias_offset;
    filtered = alpha * new_meas + (1 - alpha) * prev;
    
    error = real - filtered;

    if time < 0.1
        filtered = new_meas;
        error = 0;
    end

    prev = filtered;
    t_old = time;
end