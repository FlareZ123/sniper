# Bernardini–Torres even-gap asymptotic (D)

**Status:** Awaiting verification; complete author-level disproof and corrected asymptotic, independent mathematical reviews and scoped priority pending. No verified-count increment.

## Exact question

Matheus Bernardini and Fernando Torres, *Counting numerical semigroups by genus and even gaps*, Discrete Mathematics 340 (2017), [DOI](https://doi.org/10.1016/j.disc.2017.08.001), [arXiv:1612.01212v2](https://arxiv.org/abs/1612.01212), Definition 4.3, Theorem 4.4, Section 5 (D): suggested f_g ~ phi^(2g), where f_g is the total number of size-(g+1) S-closed sets containing zero over genus-g numerical semigroups S; equivalently the number N_g(3g) of genus-3g semigroups having g even gaps. The paper explicitly predicts the ratio phi^2. Source viewed 2026-12-14. This is a distinct original asymptotic prediction, not the general monotonicity conjecture.

## Candidate resolution

[Complete weighted-Kunz proof](im-results/weighted-kunz-agent85.md): f_g=C(1+sqrt(3))^g+O((1+sqrt(3)-delta)^g), delta>0, C=E[(1+p)^M 2^W]/(2p+4p^2)>0 finite, p=1/(1+sqrt(3)). M,W count positive missing sums of X+X and X+Z for independent Bernoulli sets with probabilities 2p and 1/2, both containing zero. Even the completely unconstrained depth-two subfamily k=1,2, y=0,1 gives the disproof by a recurrence with growth root 1+sqrt(3). The full proof identifies normalized ideals, uses two independent missing-sum markings for k<=3,y<=2, a joint graph-fingerprint moment and weighted cyclic-missing-sum suppression for all remaining pairs, and exact renewal with exponential remainder. Consequently f_(g+1)/f_g -> 1+sqrt(3) and f_g/phi^(2g) -> infinity. This also establishes eventual monotonicity of the high-ordinarization deficit sequence. It does NOT prove all-deficit/all-genus monotonicity.

## New companion: saturation and strict genus increments

[Gaussian saturation and strict monotonicity on a linear genus window](im-results/saturation-window-agent85.md), commit 8b735266b9b8a7f1c6ed821aa033e33483da7f08, exact blob 2cf6ff2be129561850c9fe9356d60eb041566611. With beta=(7+sqrt(3))/4 and sigma^2=(3+4sqrt(3))/24, N_gamma(floor(beta gamma+x sqrt(gamma)))/f_gamma -> Phi(x/sigma). Central increments have the matching positive Gaussian local-limit asymptotic. More strongly, for some epsilon>0, N_gamma(G+1)>N_gamma(G) for all sufficiently large gamma and EVERY integer G satisfying |G/gamma-beta|<=epsilon. Exact signed telescoping under a two-variable tilt proves positivity without assuming individual normalized-ideal shifts are monotone. This is a genuine partial result on inequality (1.4) of the original source; the remaining ratios and finite cases are open. Author-level, independent review pending.

## Review obligations

Check the exact source definition and original scope; separately review the short lower-bound disproof and the full asymptotic, especially the two-type fingerprint moment and arbitrary-depth weights, and establish scoped external novelty. Source searches on 2026-12-14 found no matching resolution, but priority is not cleared. Related [Bras-Amorós monotonicity dossier](../bras-amoros-ordinarization-monotonicity/README.md).
