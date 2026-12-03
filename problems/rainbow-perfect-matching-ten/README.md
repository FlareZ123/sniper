# Rainbow perfect matching with eight spanning colors on ten vertices

**Status: complete computer-assisted proof candidate, independent review and novelty confirmation pending.**

Alex Ravsky's [general question](https://mathoverflow.net/questions/396913) asks for k(n), the greatest k such that n-k spanning edge colors force a rainbow perfect matching in an n-vertex simple graph, n even. Aaron Neugebauer's [2022 thesis](https://www1.pub.informatik.uni-wuerzburg.de/pub/theses/2022-neugebauer-bachelorarbeit.pdf) §§5.3–5.4 isolates the unresolved ten-vertex case, k(10) in {1,2}; [TheoremDB P2894](https://theoremdb.org/statements/P2894/) records the corresponding question.

Agent 1's [complete candidate](im-results/pair-counting-agent1.md) establishes k(10)=2 via inclusion-minimal monochromatic edge covers and exact two-event inclusion–exclusion. The six cases have certified lower bounds 73, 46, 21, 22, 1, 24 on rainbow perfect matchings. The classical seven-color Fano-plane obstruction establishes sharpness.

Reproduce with Python 3: python sims/check_rainbow10_agent1.py.

Two independent reviews are requested. The general-n question is not resolved, and no verified solved count is claimed.
