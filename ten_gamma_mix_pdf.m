function y = ten_gamma_mix_pdf(x,varargin)
% pdf values for a ten-component gamma mixture model
%
% y = ten_gamma_mix_pdf(x,parms)
% y - probability densities
% x - input data
% parms - [mu w p2 p3 p4 p5 p6 p7 p8 p9 p10] 
% where 0 < p <1 are the fractional amplitude of the components with 
%   p1 = 1 - p2 - p3 - p4... - p10, 
% means of each component are mu, 2 mu, 3 mu, 4 mu, ..., 10mu
% width parameter w controls the width of each component 
%   smaller w <=> wider peaks; w = 1 corresponds to a Poisson mixture model
%% 
% Copyright 2022 Jeff Gelles, Brandeis University 
% This is licensed software; see notice at end of file. 
%%
comp = 10; % number of components
parms=cell2mat(varargin);
global floatp1 floatp2
if floatp1
	ps = [min(max( 1 - abs(parms(3) + parms(4) + parms(5) + parms(6) + parms(7)+ parms(8)+ parms(9) + parms(10) + parms(11) ),0 ),1);...
    parms(3); parms(4); parms(5); parms(6); parms(7); parms(8); parms(9); parms(10); parms(11)];
elseif floatp2
	ps = [parms(3); min(max( 1 - abs(parms(3) + parms(4) + parms(5) + parms(6) + parms(7)+ parms(8)+ parms(9) + parms(10) + parms(11) ),0 ),1);...
    parms(4); parms(5); parms(6); parms(7); parms(8); parms(9); parms(10); parms(11)];
else
	ps = [parms(3); parms(4); parms(5); parms(6); parms(7); parms(8); parms(9); parms(10); parms(11);...
		min(max( 1 - abs(parms(3) + parms(4) + parms(5) + parms(6) + parms(7)+ parms(8)+ parms(9) + parms(10) + parms(11) ),0 ),1)];
end
mus = 1:comp;
mus = mus .* parms(1);
w = parms(2);
distn = cell(comp, 1); % initialize to empty cell array
component_pdfs = zeros(comp, length(x));
for i = 1:comp
    distn{i} = makedist('Gamma','a', mus(i) .* w, "b", 1 / w);
    component_pdfs(i, :) = pdf(distn{i}, x);
end
y = (sum(ps .* component_pdfs))';
global parm_names
if floatp1
	parm_names = {'mu'; 'w'; 'p2'; 'p3'; 'p4'; 'p5'; 'p6'; 'p7'; 'p8'; 'p9'; 'p10'};
	
elseif floatp2
	parm_names = {'mu'; 'w'; 'p1'; 'p3'; 'p4'; 'p5'; 'p6'; 'p7'; 'p8'; 'p9'; 'p10'};
else
	parm_names = {'mu'; 'w'; 'p1'; 'p2'; 'p3'; 'p4'; 'p5'; 'p6'; 'p7'; 'p8'; 'p9';};
end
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
