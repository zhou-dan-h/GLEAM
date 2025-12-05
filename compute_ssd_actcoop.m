function pc=compute_ssd_actcoop(params ,A, act_occ_fit, med_occ_fit)

if sum(params < 0) >= 1 
    pc = 10000;
    return
end

% if params(3) < 1 
%     pc = 10000;
%     return
%     
% end

%Do the state and weights for activators
Ka = params(1);
a = A .* Ka;
m = params(2);
w = params(3);

w1 = 5.* a;
w2 = a.^2 .* (6 + 4*w) ;
w3 = a.^3 .* (3*(w^2) + 6*w + 1);
w4 = a.^4 .* (3*(w^2) + 2*(w^3)) ;
w5 = a .^ 5 .* (w^4);

w6 = w1 .* m;
w7 = w2 .* (m * 2);
w8 = w3 .* (m * 3);
w9 = w4 .* (m * 4);
w10 = w5 .* (m * 5);


denom = 1 + w1 + w2 + w3 + w4 + w5 + w6 + w7 + w8 + w9 + w10 ;
avg_a = (1.*(w1 + w6) + 2.* (w2 + w7) + 3.* (w3 + w8) + 4.*(w4 + w9) + 5.*(w5 + w10)) ./ denom;
avg_m = (w6 + w7 + w8 + w9 + w10 ) ./ denom;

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

  
    % Compute SSD for this 
    if ~isempty(mo_vals)
       ssd = ssd  + sum(((mo_vals - mo_pred).^2) ./ (msig_vals.^2));    
    end
    
    if ~isempty(ao_vals)
        ssd = ssd + sum(((ao_vals - ao_pred).^2) ./ (asig_vals.^2));
    end
    
end


pc = ssd;
    
end