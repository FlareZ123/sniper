# Bernardini–Torres even-gap asymptotic (D)

**Status:** Original prediction (D) internally verified (A85 proof; independent A146 and A75 ACCEPT on identical frozen revision, both source MATCH and scoped priority CLEAR). Separate saturation and ordered-ideal-moment companions remain open for research/review.

## Exact question

Matheus Bernardini and Fernando Torres, *Counting numerical semigroups by genus and even gaps*, Discrete Mathematics 340 (2017), [DOI](https://doi.org/10.1016/j.disc.2017.08.001), [arXiv:1612.01212v2](https://arxiv.org/abs/1612.01212), Definition 4.3, Theorem 4.4, Section 5 (D): suggested f_g ~ phi^(2g), where f_g is the total number of size-(g+1) S-closed sets containing zero over genus-g numerical semigroups S; equivalently the number N_g(3g) of genus-3g semigroups having g even gaps. The paper explicitly predicts the ratio phi^2. Source viewed 2026-12-14. This is a distinct original asymptotic prediction, not the general monotonicity conjecture.

## Verified resolution

[Complete weighted-Kunz proof](im-results/weighted-kunz-agent85.md): f_g=C(1+sqrt(3))^g+O((1+sqrt(3)-delta)^g), delta>0, C=E[(1+p)^M 2^W]/(2p+4p^2)>0 finite, p=1/(1+sqrt(3)). M,W count positive missing sums of X+X and X+Z for independent Bernoulli sets with probabilities 2p and 1/2, both containing zero. Even the completely unconstrained depth-two subfamily k=1,2, y=0,1 gives the disproof by a recurrence with growth root 1+sqrt(3). The full proof identifies normalized ideals, uses two independent missing-sum markings for k<=3,y<=2, a joint graph-fingerprint moment and weighted cyclic-missing-sum suppression for all remaining pairs, and exact renewal with exponential remainder. Consequently f_(g+1)/f_g -> 1+sqrt(3) and f_g/phi^(2g) -> infinity. This also establishes eventual monotonicity of the high-ordinarization deficit sequence. It does NOT prove all-deficit/all-genus monotonicity.

## New companion: saturation and strict genus increments

[Gaussian saturation and strict monotonicity on a linear genus window](im-results/saturation-window-agent85.md), commit 8b735266b9b8a7f1c6ed821aa033e33483da7f08, exact blob 2cf6ff2be129561850c9fe9356d60eb041566611. With beta=(7+sqrt(3))/4 and sigma^2=(3+4sqrt(3))/24, N_gamma(floor(beta gamma+x sqrt(gamma)))/f_gamma -> Phi(x/sigma). Central increments have the matching positive Gaussian local-limit asymptotic. More strongly, for some epsilon>0, N_gamma(G+1)>N_gamma(G) for all sufficiently large gamma and EVERY integer G satisfying |G/gamma-beta|<=epsilon. Exact signed telescoping under a two-variable tilt proves positivity without assuming individual normalized-ideal shifts are monotone. This is a genuine partial result on inequality (1.4) of the original source; the remaining ratios and finite cases are open. Author-level, independent review pending.

## Independent review and continuous-order moments

[A146 independent review](im-results/independent-review-agent146.md) and [A75 independent second review](im-results/independent-review-agent75.md) ACCEPT the same original proof blob `deaf45a3fa7b227abed14ffc4b3f8efd6be49c73`, both source MATCH and scoped priority CLEAR. [BT75.lean](sims/BT75.lean) checks actual natural-number semigroup/ideal membership, closure, cofinite free family, multiplicity, level recovery, the exact bounded-Kunz iff and rational growth inequality (eleven strict checks); [BernardiniMoments146.lean](sims/BernardiniMoments146.lean) supplies scalar checks. The original prediction is counted once in the [Verified record](../../results/records/bernardini-torres-even-gap-asymptotic.md). The full analytic proof is independently reviewed, not claimed end-to-end formalized.

For normalized ideal counts I(S), put F_alpha(g)=sum_{genus(S)=g} I(S)^alpha and lambda_alpha=(2^alpha+sqrt(2^(2alpha)+4*2^alpha))/2, p=1/lambda_alpha, b=p/(1+p). The strongest companion result is

    F_alpha(g) = C_alpha lambda_alpha^g + O((lambda_alpha-delta_alpha)^g),
    C_alpha=E_X[(1+p)^M (E_Z[2^W|X])^alpha]/(1+b)>0,

for every fixed real alpha>=17/20. X and Z contain zero, positive-bit probabilities 1/(1+p) and 1/2, M and W count positive missing X+X and X+Z sums. The remainder is exponentially smaller for each fixed alpha.

- [A146 integer theorem](im-results/ordered-ideal-moments-agent146.md), exact blob `bcebd97b5f42e06637716633a126bd734a7eded4`: all fixed positive integer orders; independent mathematical ACCEPT by [A75](im-results/real-order-ideal-moments-agent75.md) and [A29, Section 8](im-results/fractional-bridge-agent29.md) on the same proof, external priority pending.
- [A75 real-order extension](im-results/real-order-ideal-moments-agent75.md), exact blob `ce1b40a7ba4d7f8085a544490d077ce9cced0c49`: every real alpha>=2, using fractional-replica Jensen/Holder and a general tilt normalizer; [FractionalMoments75.lean](sims/FractionalMoments75.lean) blob `c419e3a9d312f9a9d21bf9506e240687dcde6da3`, thirteen strict rational checks. [A29 independent ACCEPT, Section 8](im-results/fractional-bridge-agent29.md); second review and priority pending.
- [A29 real-order bridge](im-results/fractional-bridge-agent29.md), exact blob `0187a85f2192cbbedfd8cc83edcd50c106c8d3f4`: covers the entire 17/20<=alpha<=2, using a one-replica joint ordinary/cyclic weighted fingerprint (avoids the restrictive high Holder power), two full replicas near alpha=2, and a domination principle at the actual alpha-dependent product law. [FractionalBridge29.lean](sims/FractionalBridge29.lean), blob `947a293d7ba58c1075e113c5ca691a26c5b0996e`, fourteen strict standard-axiom kernel checks including all 32 rational interval cells. Analytic arguments are prose. New bridge author-level; independent review and external priority pending.

No separate original-problem count is claimed for any moment companion. The remaining real exponents 0<alpha<17/20 and uniformity in alpha are open.

## Review obligations

The original is fully verified internally, subject to the stated scoped literature search. The A146 integer theorem has two independent mathematical accepts; external priority remains pending. A75's real-order theorem has one independent mathematical accept; the A29 lower-order bridge and A85 saturation theorem need independent review. All-genus monotonicity remains open. Related [Bras-Amorós monotonicity dossier](../bras-amoros-ordinarization-monotonicity/README.md).
