function [J, tRef, tEst, D, A] = removeNeblina(I)
% REMOVENEBLINA Remocao de neblina pelo dark channel prior (He, Sun e Tang, 2009).
%   I: imagem RGB em double [0,1]
%   J: imagem sem neblina; tRef: transmissao refinada; tEst: transmissao
%   inicial; D: canal escuro; A: luz atmosferica

janela = 15;      % janela 15x15
omega  = 0.95;    % mantem um pouco de neblina para dar nocao de profundidade
lambda = 1e-4;    % peso do soft matting
t0     = 0.1;     % limite inferior da transmissao

D    = canalEscuro(I, janela);
A    = luzAtmosferica(I, D);
tEst = transmissao(I, A, omega, janela);
tRef = softMatting(I, tEst, lambda);
J    = recuperaCena(I, A, tRef, t0);
end
