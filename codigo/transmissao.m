function t = transmissao(I, A, omega, janela)
% TRANSMISSAO Estimativa inicial da transmissao (Eq. 12 do artigo).
%   t(x) = 1 - omega * canal escuro da imagem normalizada por A

In = zeros(size(I));
for c = 1:3
    In(:, :, c) = I(:, :, c) / A(c);
end
t = 1 - omega * canalEscuro(In, janela);
end
