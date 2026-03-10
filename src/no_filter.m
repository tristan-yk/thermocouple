function [filtered, real] = no_filter(T, V_analog, time)
    V_offset = 0.1;
    gain = 1001;
    deltaS = (25 - 6.5) * 1e-6;
    bias_offset = 0;

    real = T;
    filtered = (V_analog - V_offset) / gain / deltaS + bias_offset;
end