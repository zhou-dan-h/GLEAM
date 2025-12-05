function y = ten_gamma_mix_fixmu_pdf(x,varargin)
% pdf values for a ten-component gamma mixture model
%
% y = ten_gamma_mix_pdf(x,parms)
% y - probability densities
% x - input data
% parms - [w p2 p3 p4 p5 p6 p7 p8 p9 p10] 
% where 0 < p <1 are the fractional amplitude of the components with 
%   p1 = 1 - p2 - p3 - p4... - p10, 
% means of each component are mu1 (which is a fixed parameter supplied as 
%   a global variable, 2 mu1, 3 mu1, 4 mu1, ..., 10mu
% width parameter w controls the width of each component 
%   smaller w <=> wider peaks; w = 1 corresponds to a Poisson mixture model
%% 
% Copyright 2022 Jeff Gelles, Brandeis University 
% This is licensed software; see notice at end of file. 
%%
comp = 10; % number of components
parms=cell2mat(varargin);
global parm_names; 
global floatp1 floatp2;
if floatp1
    ps = [min(max(1 - abs(parms(2) + parms(3) + parms(4) + parms(5) + parms(6) + parms(7) + parms(8) + parms(9) + parms(10)),0),1);...
        parms(2); parms(3); parms(4); parms(5); parms(6); parms(7); parms(8); parms(9); parms(10)];
    parm_names = {'w'; 'p2'; 'p3'; 'p4'; 'p5'; 'p6'; 'p7'; 'p8'; 'p9'; 'p10'}; 
% ps' %output p values as we iterate
elseif floatp2
	 ps = [parms(2); min(max(1 - abs(parms(2) + parms(3) + parms(4) + parms(5) + parms(6) + parms(7) + parms(8) + parms(9) + parms(10)),0),1);...
         parms(3); parms(4); parms(5); parms(6); parms(7); parms(8); parms(9); parms(10)];
    parm_names = {'w'; 'p1'; 'p3'; 'p4'; 'p5'; 'p6'; 'p7'; 'p8'; 'p9'; 'p10'}; 
else
    ps = [parms(2); parms(3); parms(4); parms(5); parms(6); parms(7); parms(8); parms(9); parms(10);...
    min(max(1 - abs(parms(2) + parms(3) + parms(4) + parms(5) + parms(6) + parms(7) + parms(8) + parms(9) + parms(10)),0),1)];
    parm_names = {'w'; 'p1'; 'p2'; 'p3'; 'p4'; 'p5'; 'p6'; 'p7'; 'p8'; 'p9'};   
	
end

mus = 1:comp;
global mu1;
mus = mus .* mu1(1);
w = parms(1);
distn = cell(comp, 1); % initialize to empty cell array
component_pdfs = zeros(comp, length(x));
for i = 1:comp
    distn{i} = makedist('Gamma','a', mus(i) .* w, "b", 1 / w);
    component_pdfs(i, :) = pdf(distn{i}, x);
end
y = (sum(ps .* component_pdfs))';


%parm_names = {'w'; 'p1'; 'p2'; 'p3'; 'p4'; 'p5'; 'p6'; 'p7'; 'p8'; 'p9'};
end
%% notice
% This is free software: you can redistribute it and/or modify it under the
% terms of the GNU General Public License as published by the Free Software
% Foundation, either version 3 of the License, or (at your option) any later
% version.

% This software is distributed in the hope that it will be useful, but WITHOUT ANY
% WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR
% A PARTICULAR PURPOSE. See the GNU General Public License for more details.
% You should have received a copy of the GNU General Public License
% along with this software. If not, see <http://www.gnu.org/licenses/>.
