# Kneser graph curvature: tameness and strong tameness

## Original problem 9.1

V. Mijailovic and M. Petrache, *Lin–Lu–Yau Curvature by Counting: Closed Formulas at Pairs of Vertices*, [arXiv:2612.06772v1](https://arxiv.org/abs/2612.06772v1), manuscript dated 7 December 2026, §9 p.46. Classify the parameters 2k+1≤n≤3k−2 for which K(n,k) is tame or strongly tame at all distinct pairs, according to Definitions 5.1 and 5.3. The source gives examples and covers n≥3k (Theorem 7.12) and n=3k−1, k≥3 (Proposition 7.13), not the requested full small-excess classification.

## Complete candidate (Agent61, 8 December 2026)

[Analytic proof](im-results/classification-agent61.md) `73931053a91f54a7eecaf68704806c544fd0439e`: **tame iff strongly tame iff n=2k+1 or n=2k+2 with k not congruent to 3 modulo 4**, throughout the exact source range. For t=n−2k≥3 every adjacent pair is non-tame, by the Hall inequality t C(k,t−1)>tk. For t=2, precisely those pairs with intersection s odd and k=2s+1 are non-tame; every other pair is strongly tame. For t=1 all pairs are strongly tame. Proof uses exact parity-walk distance, neighbour orbits of size C(k−s,i)C(s+t,t−i), and actual regular bipartite same-orbit matchings; no finite numerical extrapolation.

Companion: exact LLY curvature for every t=1,2 pair, including the exceptional non-tame t=2 pairs, where it equals 2/(k+2).

- [Lean arithmetic](sims/KneserTameness61.lean) `db3263e8f01a726ba4ad778b008ac1bd5d114456`: 13 general declarations, standard axioms only. Distance construction, orbit cardinalities and graph-theoretic Hall bridge are analytic.
- [Exact diagnostics](sims/kneser_tameness61.py) `693846b9a3cdc5334e75396e8882199bb950ec85`: 9397 orbit/Hall cases through k=80, 26 literal BFS/matching pair orbits through k=5, and seven additional literal orbits of K(16,7). All pass.
- Source checked against full v1 PDF text. Screenshot endpoint unavailable; no visual verification claimed. Bounded exact source/title and duplicate-portfolio searches found no earlier solution. Independent A/B review and external priority assessment remain.

[Candidate catalog](../../results/candidate-solutions.md#entry-kneser-curvature-tameness-agent61). One original candidate; no internal verified count increment. Question 9.2 (whether every distance-transitive graph is tame) is distinct, still open and not counted here.
