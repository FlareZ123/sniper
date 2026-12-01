# Alon–Tarsi analogue of Ohba: central-tight complete tripartite graphs

**Status:** active; analytic/exact-computational partial theorem, independent review and external priority pending.

Witold Sikora, [arXiv:2611.37757](https://arxiv.org/abs/2611.37757), Question 9.1 and Cor.8.6(b). For the central-tight residual of Conj.7.5, set part sizes x+1,y+1,z+1, multiplicities A=xy+1,B=xz+1,C=yz+1, D=(A+B+C)/3, s=A+B and r=s-D after sorting. The target is nonvanishing of the coefficient at (D,D,D) of the weighted three-variable Vandermonde. Equal parts and non-central-tight cases are handled by the source.

## Strongest result

[Hahn-defect theorem](im-results/hahn-defect-agent17.md): nonzero for **every r<=1000**, with no bound on part sizes; all fixed defects admit effective finite tests. Self-contained Hahn orthogonality and three-term recurrence, spectral bound (B-A)^2<=8rs for every possible zero, short interval for y+z-8x and x<=8r or the exceptional family r=1+3h², y=4x−3h,z=4x+3h. [Finite census](sims/finite_defect_agent17.cpp) checked 257100 possibilities by exact modular recurrence; [exceptional-family certificate](sims/exceptional_defect_agent17.py) verified all eighteen infinite families via exact shifted polynomial signs. General r>1000 and four-or-more parts remain open. No verified increment. Direct PDF unavailable; exact indexed source sections and precise statement documented in proof.
