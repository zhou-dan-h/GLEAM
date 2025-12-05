function y = four_gamma_mix_fixmu_pdf(x,varargin)
% pdf values for a four-component gamma mixture model -> this utilizes a  fixed mu
%
% y = ten_gamma_mix_pdf(x,parms)
% y - probability densities
% x - input data
% parms - [w p2 p3 p4 ] 
% where 0 < p <1 are the fractional amplitude of the components with 
%   p1 = 1 - p2 - p3 - p4, 
% means of each component are mu1 (which is a fixed parameter supplied as 
%   a global variable, 2 mu1, 3 mu1, 4 mu1
% width parameter w controls the width of each component 
%   smaller w <=> wider peaks; w = 1 corresponds to a Poisson mixture model
%% 
% Copyright 2022 Jeff Gelles, Brandeis University 
% This is licensed software; see notice at end of file. 
%%
comp = 4; % number of components
parms=cell2mat(varargin);
global parm_names; 
%global usep1 usep2;
%if usep1
%    ps = [parms(2); parms(3); parms(4);...
%    min(max(1 - abs(parms(2) + parms(3) + parms(4)),0),1)];
%    parm_names = {'w'; 'p1'; 'p2'; 'p3'};   
% ps' %output p values as we iterate
%elseif usep2
%	 ps = [parms(2); min(max(1 - abs(parms(2) + parms(3) + parms(4) ),0),1);...
%         parms(3); parms(4)];
%    parm_names = {'w'; 'p1'; 'p3'; 'p4'}; 
%else
    ps = [min(max(1 - abs(parms(2) + parms(3) + parms(4)),0),1);...
        parms(2); parms(3); parms(4);];
    parm_names = {'w'; 'p2'; 'p3'; 'p4'}; 
%end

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


%parm_names = {'w'; 'p1'; 'p2'; 'p3'; 'p4'};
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
