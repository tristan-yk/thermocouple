function [filtered, real, error] = kalman_filter(T, V_analog, time)
    V_offset = 0.1;
    gain = 1001;
    deltaS = (25 - 6.5) * 1e-6;
    bias_offset = 0;

    qT = 1e-9;
    qT_dot = 1e-6;
    Q = diag([qT, qT_dot]);
    R = 1;

    persistent P x t_old
    if isempty(P)
        P = [1 0; 0 1];
    end
    if isempty(x)
        x = [0; 0];
        x(1) = (V_analog - V_offset) / gain / deltaS + bias_offset;
    end
    if isempty(t_old)
        t_old = time;
    end

    % constants
    dt = time - t_old;
    A = [1 dt; 0 1];
    H = [1 0];

    % predict
    x_hat = A * x;
    P_minus = A * P * A' + Q;

    % measurement difference
    z = (V_analog - V_offset) / gain / deltaS + bias_offset;
    y = z - H * x_hat;

    % correct
    S = H * P_minus * H' + R;
    K = P_minus * H' / S;
    x = x_hat + K * y;
    P = (eye(2) - K * H) * P_minus * (eye(2) - K * H)' + K * R * K';

    real = T;
    filtered = x(1);
    error = real - filtered;
    if time < 0.1
        error = 0;
    end

    t_old = time;
end