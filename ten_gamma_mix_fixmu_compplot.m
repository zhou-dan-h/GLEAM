% ten_gamma_mix_fixmu_compplot.m script to make a plot,
% mixture  model, and individual components from variables stored by
% fitscript2 for the ten_gamma_mix_pdf model

global mu1;
fig = figure();
orient('portrait');

% data histogram bargraph
%histogram('BinEdges',bins, 'BinCounts',y(:,1))
hold on

% data histogram points and error bars
errorbar(bin_centers, y(:,1), se(:,1),'ob');
hold on;

% fit plot
intensity = 0:0.1:maxintensity;
y2  = func(intensity',phat);
hold on
plot(intensity,y2,'-r');

% component plots
comp = 10; % number of components
if floatp1
	ps = [min(max(1 - abs(phat(2) + phat(3) + phat(4) + phat(5) + phat(6) + phat(7) + phat(8)+ phat(9) + phat(10)),0),1);...
		phat(2); phat(3); phat(4); phat(5); phat(6); phat(7); phat(8); phat(9); phat(10)];

elseif floatp2
	ps = [phat(2); min(max(1 - abs(phat(2) + phat(3) + phat(4) + phat(5) + phat(6) + phat(7) + phat(8)+ phat(9) + phat(10)),0),1);...
		phat(3); phat(4); phat(5); phat(6); phat(7); phat(8); phat(9); phat(10)];
else
	ps = [phat(2); phat(3); phat(4); phat(5); phat(6); phat(7); phat(8); phat(9); phat(10);...
		min(max(1 - abs(phat(2) + phat(3) + phat(4) + phat(5) + phat(6) + phat(7) + phat(8)+ phat(9) + phat(10)),0),1)];
end
mus = 1:comp;
mus = mus .* mu1;
w = phat(1);
distn = cell(comp, 1); %initialize to empty cell array
ls = {':m', ':g', ':c', ':b',':m', ':g', ':c', ':b',':m', ':g', ':c', ':b'};
component_pdfs = zeros(comp, length(intensity));
for i = 1:comp
	distn{i} = makedist('Gamma','a', mus(i) .* w, "b", 1 / w);
	component_pdfs(i, :) = pdf(distn{i}, intensity) .* ps(i);
	%plot(intensity, component_pdfs(i, :),ls{i}, 'LineWidth',1.5);
	plot(intensity, component_pdfs(i, :),':', 'LineWidth',1.5);
end
xlabel('Intensity (photons)')
ylabel('Prob. density')
textlegend=cell(comp+2,1); %initialize cell to hold legend
textlegend{1} = 'Data \pm S.E.';
textlegend{2} = 'Fit';
formatSpec1 = '%.2f';
formatSpec2 = '%.3f';
for i = 1:comp
	if i>=10
		textlegend{i+2} = ['\mu_{' num2str(i) ' }= ' num2str(mus(i),formatSpec1) ', p_{' num2str(i) ' }= ' num2str(ps(i),formatSpec2)];
	else
		textlegend{i+2} = ['\mu_{' num2str(i) '}  =  ' num2str(mus(i),formatSpec1) ', p_{' num2str(i) '} =  ' num2str(ps(i),formatSpec2)];
	end
end
legend(textlegend )


hold off
p = gca;
p.FontSize = 14;
p.FontWeight='bold';
% fig.Visible='on';
% title([dataset '_' func2str(func)], 'Interpreter', 'none')
% savefig(fig,[dataset '_' func2str(func)]);