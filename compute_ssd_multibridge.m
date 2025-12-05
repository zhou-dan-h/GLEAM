function pc=compute_ssd_multibridge(params ,A, act_occ_fit, med_occ_fit)
if sum(params < 0) >= 1
    pc = 10000;
    return
end
if params(3) < 1 
    pc = 10000;
    return
    
end
%Do the state and weights for activators
Ka = params(1);
%a = A ./ Ka;
a = A .* Ka;
m = params(2);
w = params(3);

w1 = 5.* a;
w2 = 10 .* a.^2;
w3 = 10 .* a.^3;
w4 = 5 .* a.^4;
w5 = a .^ 5;

w6 = 5 .* a .* m;
w7 = 10 .* a.^2  .* (m * w);
w8 = 10 .* a.^3 .* (m * w * w);
w9 = 5 .* a.^4 .* (m * w * w * w);
w10 = a.^5 .* (m * w * w * w * w);


denom = 1 + w1 + w2 + w3 + w4 + w5 + w6 + w7 + w8 + w9 + w10 ;
avg_a = (1.*(w1 + w6) + 2.* (w2 + w7) + 3.* (w3 + w8) + 4.*(w4 + w9) + 5.*(w5 + w10)) ./ denom ;
avg_m = (w6 + w7 + w8 + w9 + w10 ) ./ denom ;

ssd = 0;

for i = 1:length(A)
   
    % Get indices of rows in the data matching current activator condition
    idx_act = act_occ_fit(:,1) == A(i);
    idx_med = med_occ_fit(:,1) == A(i);

    % Extract replicate values and sigmas
    ao_vals = act_occ_fit(idx_act, 2);
    mo_vals = med_occ_fit(idx_med, 2);

    asig_vals = act_occ_fit(idx_act, 3);
    msig_vals = med_occ_fit(idx_med, 3);

    % Use predicted values at index i
    ao_pred = avg_a(i);
    mo_pred = avg_m(i);
    
    
    if ~isempty(mo_vals)
        ssd = ssd  + sum(((mo_vals - mo_pred).^2) ./ (msig_vals.^2));
    end
   
    if ~isempty(ao_vals)
        ssd = ssd + sum(((ao_vals - ao_pred).^2) ./ (asig_vals.^2));
    end
        
end

pc = ssd;
end