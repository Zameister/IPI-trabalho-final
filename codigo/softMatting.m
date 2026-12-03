function t = softMatting(I, tEst, lambda)
% SOFTMATTING Refina a transmissao resolvendo (L + lambda*U) t = lambda * tEst
% (Eq. 15 do artigo), em que L e a matriz Laplaciana de matting de Levin
% et al., calculada em janelas 3x3.

[h, w, ~] = size(I);
N = h * w;
epsilon = 1e-7;      % regularizacao da Laplaciana de matting
nw = 9;              % pixels em uma janela 3x3

indices = reshape(1:N, h, w);
nJanelas = (h - 2) * (w - 2);
lin = zeros(nJanelas * nw * nw, 1);
col = zeros(nJanelas * nw * nw, 1);
val = zeros(nJanelas * nw * nw, 1);
pos = 0;

for j = 2:w-1
    for i = 2:h-1
        idx = indices(i-1:i+1, j-1:j+1);
        idx = idx(:);
        P = reshape(I(i-1:i+1, j-1:j+1, :), nw, 3);   % cores da janela
        mu = mean(P, 1);
        Pc = P - repmat(mu, nw, 1);                    % cores centradas
        Sigma = (Pc' * Pc) / nw;                       % covariancia 3x3
        G = (1 + Pc * ((Sigma + epsilon / nw * eye(3)) \ Pc')) / nw;
        bloco = eye(nw) - G;

        k = pos + (1:nw * nw);
        lin(k) = repmat(idx, nw, 1);
        col(k) = reshape(repmat(idx', nw, 1), [], 1);
        val(k) = bloco(:);
        pos = pos + nw * nw;
    end
end

L = sparse(lin, col, val, N, N);        % entradas repetidas sao somadas
t = (L + lambda * speye(N)) \ (lambda * tEst(:));
t = reshape(t, h, w);
end
