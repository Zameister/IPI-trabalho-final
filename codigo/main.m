% MAIN - Reproducao do artigo "Single Image Haze Removal Using Dark Channel Prior"
% Processa todas as imagens da pasta ../imagens e salva os resultados em ../resultados
clear; close all; clc;
if exist('OCTAVE_VERSION', 'builtin'), pkg load image; end

pastaImg = fullfile('..', 'imagens');
pastaRes = fullfile('..', 'resultados');
if ~exist(pastaRes, 'dir'), mkdir(pastaRes); end

arquivos = dir(fullfile(pastaImg, '*.png'));

for k = 1:numel(arquivos)
    [~, nome] = fileparts(arquivos(k).name);
    I = im2double(imread(fullfile(pastaImg, arquivos(k).name)));

    tic;
    [J, tRef, tEst, D, A] = removeNeblina(I);
    tempo = toc;

    % mapa de profundidade relativo: t = exp(-beta*d)  ->  d proporcional a -log(t)
    prof = -log(max(tRef, 0.1));
    prof = prof / max(prof(:));

    imwrite(im2uint8(D),    fullfile(pastaRes, [nome '_canal_escuro.png']));
    imwrite(im2uint8(tEst), fullfile(pastaRes, [nome '_t_inicial.png']));
    imwrite(im2uint8(tRef), fullfile(pastaRes, [nome '_t_refinada.png']));
    imwrite(im2uint8(J),    fullfile(pastaRes, [nome '_sem_neblina.png']));
    imwrite(im2uint8(recuperaCena(I, A, tEst, 0.1)), ...
            fullfile(pastaRes, [nome '_sem_refino.png']));   % sem soft matting
    imwrite(im2uint8(prof), fullfile(pastaRes, [nome '_profundidade.png']));

    fprintf('%-12s %dx%d  A = [%.3f %.3f %.3f]  tempo = %.1f s\n', ...
            nome, size(I, 1), size(I, 2), A, tempo);

    figure('Name', nome);
    subplot(2, 3, 1); imshow(I);    title('Entrada');
    subplot(2, 3, 2); imshow(D);    title('Canal escuro');
    subplot(2, 3, 3); imshow(tEst); title('Transmissao inicial');
    subplot(2, 3, 4); imshow(tRef); title('Transmissao refinada');
    subplot(2, 3, 5); imshow(J);    title('Sem neblina');
    subplot(2, 3, 6); imshow(prof); title('Profundidade');
end
