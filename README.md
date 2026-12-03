# Remoção de neblina com o Dark Channel Prior

Trabalho final de Introdução ao Processamento de Imagens (UnB).

Reprodução do artigo: K. He, J. Sun e X. Tang, "Single Image Haze Removal Using Dark Channel Prior", IEEE CVPR 2009.

**Alunos:** Arthur Souza Chagas (221037385) e Luidgi Varela Carneiro (231011669)

## Estrutura

```
codigo/       funções em MATLAB
imagens/      imagens de entrada com neblina
resultados/   saídas geradas pelo main.m
relatorio/    relatório (PDF e fonte LaTeX)
```

## Como rodar

Requer MATLAB com o Image Processing Toolbox (ou GNU Octave com o pacote `image`).

1. Abra a pasta `codigo` no MATLAB.
2. Execute `main`.

O script processa todas as imagens `.png` da pasta `imagens` e salva em `resultados`, para cada uma: canal escuro, transmissão inicial, transmissão refinada, imagem sem neblina, imagem sem o refinamento e mapa de profundidade. O soft matting leva cerca de 1 minuto por imagem de 600×400.

## Funções

| Arquivo | Etapa |
|---|---|
| `canalEscuro.m` | canal escuro: mínimo entre R, G, B e mínimo numa janela 15×15 |
| `luzAtmosferica.m` | luz atmosférica A: 0,1% pixels mais claros do canal escuro |
| `transmissao.m` | transmissão inicial, com ω = 0,95 |
| `softMatting.m` | refinamento: resolve (L + λU) t = λ t̃, com λ = 10⁻⁴ |
| `recuperaCena.m` | imagem sem neblina, com t₀ = 0,1 |
| `removeNeblina.m` | executa as quatro etapas em sequência |
| `main.m` | processa todas as imagens e salva os resultados |
