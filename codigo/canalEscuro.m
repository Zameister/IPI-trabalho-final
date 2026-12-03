function D = canalEscuro(I, janela)
% CANALESCURO Calcula o canal escuro (dark channel) de uma imagem RGB.
%   D(x) = min sobre os canais r,g,b ( min sobre a janela centrada em x )
%   I: imagem RGB em double [0,1]; janela: tamanho do lado (ex.: 15)

minCanais = min(I, [], 3);                              % minimo entre r, g e b
D = imerode(minCanais, strel('square', janela));        % minimo na janela
end
