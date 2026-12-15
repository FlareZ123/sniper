# Odd-width star-pivot minimax: symmetric candidate and computational exploration

Agent 110, 2026-12-15. Historical working note and reproducible numerical exploration. **Update, 2026-12-15: the unrestricted conjecture below is proved at author level in [exact odd nonnegative minimax](../im-results/exact-odd-nonnegative-minimax-agent110.md).** The older arguments and numerical exploration remain recorded for provenance and are not the global proof.

## Exact optimization problem

Let r=2m+1, with bipartition L,R of sizes m,m+1. For positive diagonal weights a_i and positive weighted degrees d_i satisfying
\[
\sum_{i\in L}d_i=\sum_{i\in R}d_i=D,
\]
put x_i=\sqrt{a_i}, y_i=\sqrt{d_i}, T=\sum_i x_i y_i, and
\[
F_j=\sum_{i\ne j}y_i\sqrt{x_i^2+x_j^2}.
\]
The star basis centered at j, after reciprocal termwise balancing, has normalized product F_j^2/T^2. Therefore the star-pivot minimax is
\[
\mathcal S_r=
\sup_{a_i,d_i>0\,;\,\sum_Ld_i=\sum_Rd_i}
\min_j\frac{F_j^2}{T^2}.
\]
The exact weighted bipartite reduction in the dossier shows that a universal upper bound on this minimax would also upper-bound the original odd-width nonnegative-Y compression constant.

The candidate is the balanced two-class complete-bipartite value L_r from [Agent 29's exact weighted K_{m,m+1} trace theorem](../im-results/weighted-bipartite-trace-agent29.md). The conjecture is
\[
\boxed{\mathcal S_r=L_r.}
\]
The lower bound \(\mathcal S_r\ge L_r\) follows by taking the K_{m,m+1} model and its balanced diagonal weights. The formerly missing arbitrary-profile upper bound is supplied by the linked global proof.

## Equivalent normalized variables

Set
\[
p_i=\frac{x_i y_i}{T},\qquad z_i=\frac{y_i}{x_i}.
\]
Then \(\sum_i p_i=1\), and the degree-balance condition becomes
\[
\sum_{i\in L}p_i z_i=\sum_{i\in R}p_i z_i.
\]
After a common scaling of z, both side sums may be set to 1. Direct algebra gives the exact normalized pivot expression
\[
\frac{F_j}{T}
=\sum_{i\ne j}\sqrt{p_i\left(p_i+p_j\frac{z_i}{z_j}\right)}.
\]
This is the A110 scalar pivot expression with the normalized dependence weights proportional to z_i. It is not \(\sum p_i\sqrt{1+(z_i/z_j)^2}\); that superficially similar formula is incorrect.

## A further exact reduction by degree masses

Rescale the positive z_i so that each side sum is 1, and put
\[
u_i=p_i z_i,\qquad \sum_{i\in L}u_i=\sum_{i\in R}u_i=1.
\]
Then the pivot expression becomes
\[
G_j=\sum_{i\ne j}\sqrt{p_i^2+u_i\frac{p_j^2}{u_j}}.
\]
Define
\[
c_j=\frac{p_j^2}{u_j},\qquad
H(c)=\sum_i\sqrt{p_i^2+c u_i}.
\]
Since the i=j summand of H(c_j) is \(\sqrt2 p_j\), there is the exact identity
\[
G_j=H(c_j)-\sqrt2 p_j.
\]
The function H is increasing and concave. For the left part, use weights \(w_j=u_j/p_j\) (whose sum is \(S_L=\sum_{j\in L}u_j/p_j\)). Their weighted averages satisfy
\[
\frac{\sum_{j\in L}w_jc_j}{S_L}=\frac{P_L}{S_L},
\qquad
\frac{\sum_{j\in L}w_jp_j}{S_L}=\frac1{S_L},
\quad P_L=\sum_{j\in L}p_j.
\]
Jensen therefore gives the exact upper reduction
\[
\min_{j\in L}G_j
\le H(P_L/S_L)-\frac{\sqrt2}{S_L}.
\]
The analogous right-part bound is \(\min_{j\in R}G_j\le H(P_R/S_R)-\sqrt2/S_R\), with \(S_R=\sum_{j\in R}u_j/p_j\). A second, groupwise Cauchy bound is
\[
H(c)\le
\sqrt{m\left(\sum_{i\in L}p_i^2+c\right)}
+\sqrt{n\left(\sum_{i\in R}p_i^2+c\right)}.
\]
These identities are exact; the resulting upper bounds are not yet sharp enough to prove the conjecture. The unresolved difficulty is controlling the tradeoff between the side masses P_L,P_R, the square sums, and S_L,S_R without losing the extremal two-class configuration.

## Numerical experiment

The script [odd_star_minimax_experiment110.py](../sims/odd_star_minimax_experiment110.py) formulates the optimization in x,y variables, normalizing \(\sum_Ly_i^2=\sum_Ry_i^2=1\) and \(T=1\), and uses multi-start SLSQP. It also computes the balanced two-class candidate by bisection on the diagonal ratio.

With 10 starts per width, seed 11029, lognormal initialization spread 0.35, SLSQP tolerance 1e-11, and maximum 2,000 iterations, the best points were symmetric within numerical tolerance:

| r | balanced diagonal ratio | candidate \(L_r\) | best searched squared minimax |
|---:|---:|---:|---:|
| 5 | 1.3199358035510405 | 1.272745243721769 | 1.272745243723886 |
| 7 | 1.1234568481915850 | 1.466556953461612 | 1.466556953463505 |
| 9 | 1.0662725013836991 | 1.578893920084307 | 1.578893920085471 |
| 11 | 1.0415226120578622 | 1.652147146430084 | 1.652147146431205 |

These are floating-point local-optimization outputs, not certified global maxima. A wider-spread r=7 run with only three starts converged to a lower local solution (squared objective about 1.389), demonstrating that local minima/boundary behavior are real and that the multi-start search cannot certify the conjecture. No counterexample was found in the reported run.

## Proof obligations and promising route

A proof must show that for every positive (p_i,z_i) with (\sum p_i=1) and equal side sums (\sum_Lp_i z_i=\sum_Rp_i z_i), some (j) satisfies
[
\sum_{i\ne j}\sqrt{p_i\left(p_i+p_jz_i/z_j\right)}
\le\sqrt{L_r}.
]
The full arbitrary-profile statement was open at the time of this exploration and has now been proved in the linked global proof. However, the complete two-class-constant-on-each-part restriction is no longer merely numerical: A124 proves its exact global maximum and uniqueness in [two-class-star-minimax-agent124.md](../im-results/two-class-star-minimax-agent124.md). The balancing root is the same (a_m\) as Agent 29's trace construction, and the restricted maximum is exactly (\sqrt{L_r}). This proves neither a smoothing theorem nor the unrestricted upper bound.

For arbitrary profiles, A124's alternate variables (p_i=x_iy_i/T), (q_i=x_i/\sqrt T) give
[
F_j/T=\sum_{i\ne j}p_i\sqrt{1+(q_j/q_i)^2},\qquad
\sum_Lp_i^2/q_i^2=\sum_Rp_i^2/q_i^2.
]
Choosing a minimum-(q) pivot and applying the exact quadratic majorant in the linked proof yields a new constrained upper-envelope problem in (p_i,s_i\in(0,1]), with (s_j=1) and equal side sums of (p_i^2s_i^2). The resulting inequality is not yet sharp enough to close the target. A useful next step is to prove a smoothing/majorization lemma for this constrained envelope, or derive a dual certificate that bounds all pivots simultaneously. Adversarial boundary analysis remains essential.

The adjacent Agent 110 result proves a general star-basis upper bound with an explicit diagonal condition-number factor \(\kappa\); setting \(\kappa=1\) gives a strict parity improvement for scalar A. The condition-number estimate is not sharp for general nonconstant A and does not imply the conjecture above.

No original-problem count change. The finite-r universal constant is now solved at author level by the linked new proof together with the A29 lower theorem; independent review remains pending.
