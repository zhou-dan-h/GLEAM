function occup = compute_occ_multibridge(params, x_val)

Ka = params(1);
a = x_val .* Ka;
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
avg_a = (1.*(w1 + w6) + 2.* (w2 + w7) + 3.* (w3 + w8) + 4.*(w4 + w9) + 5.*(w5 + w10)) ./ denom;
avg_m = (w6 + w7 + w8 + w9 + w10 ) ./ denom;

pa0 = 1./denom;
pa1 = w1./denom;
pa2 = w2 ./denom;
pa3 = w3./denom;
pa4 = w4./denom;
pa5 = w5./denom;
pam1 = w6./denom;
pam2 = w7 ./denom;
pam3 = w8./denom;
pam4 = w9./denom;
pam5 = w10./denom
occup = [avg_a;avg_m;pa0;pa1;pa2;pa3;pa4;pa5;pam1;pam2;pam3;pam4;pam5];
end

