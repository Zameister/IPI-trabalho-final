function A = luzAtmosferica(I, D)
% LUZATMOSFERICA Estima a luz atmosferica A (vetor 1x3).
%   1) seleciona os 0,1% pixels mais claros do canal escuro D;
%   2) entre eles, escolhe o pixel de maior intensidade na imagem I.

[h, w, ~] = size(I);
n = max(1, round(0.001 * h * w));            % 0,1% dos pixels

[~, ordem] = sort(D(:), 'descend');
candidatos = ordem(1:n);

Ivet = reshape(I, h * w, 3);
intensidade = sum(Ivet(candidatos, :), 2);    % intensidade = r + g + b
[~, k] = max(intensidade);
A = Ivet(candidatos(k), :);
end
