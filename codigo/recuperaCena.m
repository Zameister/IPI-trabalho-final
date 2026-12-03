function J = recuperaCena(I, A, t, t0)
% RECUPERACENA Recupera a imagem sem neblina (Eq. 16 do artigo).
%   J(x) = (I(x) - A) / max(t(x), t0) + A

t = max(t, t0);
J = zeros(size(I));
for c = 1:3
    J(:, :, c) = (I(:, :, c) - A(c)) ./ t + A(c);
end
J = min(max(J, 0), 1);
end
