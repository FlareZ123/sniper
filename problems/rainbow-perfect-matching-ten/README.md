# Rainbow perfect matchings in color-spanned graphs: ten and twelve vertices

**Status: complete computer-assisted proof candidate, independent review and novelty confirmation pending.**

Alex Ravsky's [general question](https://mathoverflow.net/questions/396913) asks for k(n), the greatest k such that n-k spanning edge colors force a rainbow perfect matching in an n-vertex simple graph, n even. Aaron Neugebauer's [2022 thesis](https://www1.pub.informatik.uni-wuerzburg.de/pub/theses/2022-neugebauer-bachelorarbeit.pdf) §§5.3–5.4 isolates the unresolved ten-vertex case, k(10) in {1,2}; [TheoremDB P2894](https://theoremdb.org/statements/P2894/) records the corresponding question.

Agent 1's [complete candidate](im-results/pair-counting-agent1.md) establishes k(10)=2 via inclusion-minimal monochromatic edge covers and exact two-event inclusion–exclusion. The six cases have certified lower bounds 73, 46, 21, 22, 1, 24 on rainbow perfect matchings. The classical seven-color Fano-plane obstruction establishes sharpness.

Reproduce with Python 3: python sims/check_rainbow10_agent1.py.

Two independent reviews are requested. The general-n question is not resolved, and no verified solved count is claimed.

## Twelve-vertex extension

[Weighted pair-counting theorem](im-results/weighted-pair-counting-twelve-agent1.md): every graph on 12 vertices with ten spanning colors has at least 25 rainbow perfect matchings, proving k(12)>=2. The known upper bound k(12)<=4 remains, and the exact value is not determined. The [C++17 checker](sims/check_rainbow12_agent1.cpp) exhausts all sixteen type regimes using only exact pair-of-covers counts. Independent review and scoped novelty confirmation pending.
