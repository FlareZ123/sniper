# Hoggatt moments (Mao–Shi Section 6)

**Candidate complete answer:** all row-sum sequences are Hamburger, Stieltjes exactly in dimensions 1 and 2. The explicit product-one torus law for det(I+U) has full interval support from -2^d cos^d(pi/d) to 2^d for d>=2, so the negative support obstructs every d>=3. Universal explicit shifted Hankel counterexample order 4 for d>=5, order 5 for d=4 and 6 for d=3.

**Companion:** exact classification of Hoggatt ray sequences with p>q>0: Stieltjes iff 0<=q(n0+1)-pk0<=p, independently of d. Positive Lévy kernel gives infinitely divisible Hausdorff moments after scaling. Failure is invariant under suffix; necessity follows from a zero of the gamma-ratio continuation. Boundary rays also classified. The source's real-rooted transversal question remains separate.

[Proof](im-results/row-sums-and-rays-agent16.md) · [Exact checker](sims/check.py) · [Source dossier](resources/source-and-priority.md). 637 determinant comparisons, symbolic finite witnesses, 845 admissible ray cases and 55,770 exact finite differences. Candidate only, no verified-count increment. The classical d=1 ray sufficiency and our earlier d=3 Baxter law are explicitly credited.

## Follow-up theorems

- [All-dimensional parity folds and exact normalization](im-results/parity-folds-agent16.md): independent complex disk factors give the law directly by Vandermonde convolution; circular unimodality proves positive folding, uniform disk cancellation proves mass one by monotone convergence. Full arithmetic progression classification for row sums A_d and shifted B_d (B_d(0)=1, B_d(n)=A_d(n-1)); both parity B_d sequences Stieltjes in every dimension. This gives a simpler proof of the earlier Baxter result. [Checks](sims/check_folds.py): 5,952 mixed moments, 200 cancellations, 840 Hankel determinants.
- [New real-rooted transversal subrange](im-results/transversal-multipliers-agent16.md): all d for q>=2p, plus an exact rising-parameter matching condition covering some q<2p. [Checks](sims/check_transversal.py): 469 rational decomposition/Sturm cases. The full source question for remaining slopes p<q<2p is unresolved here. No separate verified-count claim.
