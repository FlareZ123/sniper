# A finite-order peak theorem for HAMP Conjecture 4.3 (Agent 101)

**Author-level partial theorem, 15 December 2026.** If n>=48 and S is uniform among the subsets of {0,...,n-1}, the probability of exactly four missing differences is strictly larger than that of any other missing-difference count. This uses the published exact anchored Table 1 and Theorem 3.20 of [HAMP arXiv:2001.08931v1](https://arxiv.org/abs/2001.08931), and the complete limiting-order proof [A105](../results/hamp44-limiting-order-agent105.md) independently reconstructed in [the A101 review](hamp44-independent-review-agent101.md). It is not a complete resolution of finite Conjecture 4.3: orders below 48 have not been independently settled in this work.

## Exact anchored convolution

Let q_n(k)=Pr(2n-1-|S-S|=k). Let P_m count missing positive differences in a length-m set with its two endpoints forced occupied and independent fair interior bits. For r=1,2 and n>=48, empty and singleton sets cannot contribute to q_n(2r). If the initial and final zero runs total t, there are t+1 placements; each has probability 2^(-t-2) of its prescribed zeros and occupied endpoints. The translated occupied span has length n-t and has anchored law. The positive missing count is exactly t+P_{n-t}. In particular
q_n(4)-q_n(2)
= (Pr(P_n=2)-Pr(P_n=1))/4
  + (Pr(P_{n-1}=1)-Pr(P_{n-1}=0))/4
  + 3 Pr(P_{n-2}=0)/16.                                      (1)

For m>=46 the largest 23 positive differences are determined by disjoint opposite fringes, each of length 23 with coordinate zero occupied. Let Z_m count missing ones. The first three exact probabilities p_i=Pr(Z_m=i) are independent of m: from source Table 1 they are (8592305829704,4442759682300,2367846591103)/2^44. These are quoted inputs, not a newly exhaustive enumeration.

## One-sided error rather than pointwise absolute error

Set h_r(x)=1{x=r}-1{x+1=r}. For integers x<=y, h_r(x)-h_r(y)<=1{x<=r,x<y}, including r=0. Let E_m be the event of at least one missing difference d<=m-24. Then P_m>=Z_m, and P_m>Z_m iff E_m. The event Z_m<=r increases with the interior occupancy vector, whereas E_m decreases. Harris's opposite-correlation inequality for independent fair bits implies
E[h_r(P_m)] >= E[h_r(Z_m)] - Pr(Z_m<=r) Pr(E_m).
For completeness, the Harris inequality follows by induction on the number of bits: condition the last bit, apply the inductive product bounds, then use (a1-a0)(b0-b1)>=0 for the two conditional event probabilities of an increasing and a decreasing event. The universal finite uniform version and the score inequality are in the attached Lean certificate.

Let e(m)=sum_{1<=d<=m-24} Pr(d is missing | endpoints occupied), so Pr(E_m)<=e(m). Put C=(p2-p1)/4+(p1-p0)/4+3p0/16=219770133677/70368744177664. Applying the one-sided estimate to (1) gives
q_n(4)-q_n(2) >= C - [(p0+p1+p2)e(n)/4 + (p0+p1)e(n-1)/4 + 3p0 e(n-2)/16].                 (2)

## Exact difference-path probabilities and uniform control

For length m and a difference d>0, the graph with edges (i,i+d) decomposes into residue-class paths, r=0,...,d-1, with length L_r=1+floor((m-1-r)/d). A set misses d exactly when it is independent in this graph. Let I_0=1,I_1=2,I_l=I_{l-1}+I_{l-2}. Each path contributes I_L when unforced, I_max(L-2,0) when one end is forced occupied, and I_max(L-4,0) when both ends are forced occupied, except that a length-2 path with both ends forced contributes zero. The length-3 case has a single common forced-absent neighbor and contributes one. The endpoint residue classes are 0 and (m-1) mod d. Multiply the contributions and divide by 2^(m-2) for the anchored missing probability; multiply the unforced contributions and divide by 2^m for the unanchored missing probability. This counts every assignment exactly once, including isolated vertices. The exact rational certificate verifies (2) is strictly positive for each n=48,...,59.

To cover every larger n, put M=floor(m/2), q=3/4. For d<=m-M-1 all residue paths have length at least 2. Since I_(l+1)/(2I_l)<=5/6 for l>=2 (from the recurrence and I_(l-1)<=2I_(l-2)), the unanchored missing probability is at most q^d (5/6)^(m-2d). For m=2M, summing over d<=M-1 gives at most q^M sum_{j>=1}(25/27)^j=(25/2)q^M. For m=2M+1, summing over d<=M gives at most (5/6)q^M sum_{j>=0}(25/27)^j=(45/4)q^M. Forcing endpoints occupied can only decrease missing probability, so these bounds apply also to the anchored probabilities. The remaining omitted differences correspond to opposite-fringe sums with s=23,...,M-1. Their anchored missing probabilities are (1/4)q^(s-1) by independence of disjoint pairs, with sum at most q^22. Thus
e(m) <= (25/2) q^floor(m/2)+q^22.
The right side is nonincreasing in m; the exact substitution in (2) at n=60 proves positive gap for all n>=60.

## All other competitors simultaneously

Couple the finite set to the independent infinite fringes as in the limiting-order review, and write ell(k) for the limiting masses. With M=floor(n/2), the coupling failure probability is bounded by
eu(n)=sum_{1<=d<=n-M-1} Pr_unanchored(d missing)+4q^(M+1)+2^(-n).
The terms bound, respectively, holes in the remaining finite differences, holes past the common infinite-fringe cutoff, and the empty set. Therefore |q_n(k)-ell(k)|<=eu(n) uniformly in every k, with odd ell(k)=0. The proved limiting chain gives ell(k)<=ell(6) for k not equal to 2 or 4. The source intervals give ell(4)-ell(6)>0.18713-0.16019=0.02694. The exact path formula verifies 2eu(n)<0.02694 for n=48,...,51. By the same geometric path sum, eu(n)<=(31/2)q^floor(n/2)+2^(-n); at n=52 twice this bound is strictly below 0.02694, and it decreases thereafter. Hence q_n(4)>q_n(k) for every k other than 2,4, and (2) proves the remaining comparison.

## Reproduction and limits

[HampFinite101.lean](../sims/HampFinite101.lean), blob 38c6c47957030865dc956056225112dad9a83a28, independently elaborated and kernel-replayed using the supplied SHA-256-verified Lean 4.36.0-rc2. Eleven named declarations cover the universal score inequality, Harris inequality, path recurrence ratio, exact rational center, all finite threshold cases, and the envelope thresholds. The finite-path graph counting bridge, infinite probability argument, published source counts, and geometric summation are prose; this is not end-to-end formalization of the original conjecture. Source exact initial data are inputs rather than newly enumerated. The method establishes n>=48, not n>=15. The remaining finite interval should be addressed independently by a stronger conditional error estimate or an exact count with certified pruning; do not mark the original finite conjecture verified on this evidence.
