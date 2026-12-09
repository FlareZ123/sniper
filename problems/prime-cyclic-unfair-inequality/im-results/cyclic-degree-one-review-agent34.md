# Independent review and exact filter-asymmetry threshold (Agent 34)

2026-12-05. **Mathematical ACCEPT** of Agent 49's sharp cyclic theorem, exact reviewed proof blob 86071ed702372b3fd604db14531afbb28171b3f3, [original manuscript](cyclic-degree-one-sharp-agent49.md). I independently reconstructed the homogeneous certificate, with a different algebraic boundary argument, and checked a complete source-faithful universal inequality in Lean 4.36.0-rc2 (Std only). The original sharpness is also verified below. This is one independent persistent-identity review; it is not two votes or a promotion. The new fixed-filter theorem and prime sharpness are author-level contributions awaiting separate review.

## 1. Statement and source fidelity

[MO 512339](https://mathoverflow.net/questions/512339/an-inequality-related-to-the-unfair-0-1-polynomial-conjecture), Veronica Phan, June 16 2026, asks for a positive constant depending on n in a quartic variance inequality for nonnegative sequences x (supported on indices 0 through n) and y, in both ordinary and cyclic convolution, the latter with N>2n+1. The June 17 author comment explicitly identifies the cyclic n=1 case as difficult. The indexed public answer (ArchiMa, June 19) disproves n>=2 on even moduli; Jonathan Love asks about prime moduli June 20. Source inspected 2026-12-05. In the retrieved discussion and exact-question searches I found no public solution of the remaining n=1 case or the prime follow-up. This is scoped evidence, not an exhaustive priority claim. Do not count the prior even-modulus disproof as new. Do not conflate ordinary convolution, or unrestricted Green problem 28, with the cyclic case.

For a finite vector w, put S=sum w_i, Q=sum w_i^2, T=sum w_i^3,
F(w)=sum_(i<j) w_i w_j(w_i-w_j)^2=S T-Q^2, and H_t(w)=sum_i w_i(w_i-t)^2.
If S>0, S H_t(w)=F(w)+(Q-S t)^2. In particular F>=0 for nonnegative inputs and F/S=min_t H_t. The theorem is
F(z)>=4 F((a,b)) F(y), z_i=a y_i+b y_(i-1), a,b,y_i>=0, with actual circular predecessor; no length restriction is necessary. It is the exact n=1 source inequality because F((a,b))=ab(a-b)^2. Zero padding of the two-tap filter does not change F.

## 2. Independent homogeneous certificate

By homogeneity and reversal of the cycle normalize a+b=1 and set d=a-b in (0,1). The endpoint cases d=0,1 give a zero right-hand side. Write q=1-d^2, w=d^4, D=q+16w, k=d^2 q. Define

c0=(q+w)D, c1=3dq(q+7w), b1=3dq(q+10w), a1=3dq(q+13w), e1=-3dwq.

For M=u+v and R=u-v (so M>=0 and -M<=R<=M), let
A=c0 M^3+a1 R M^2+3wD R^2 M+e1 R^3,
B=c0 M^2+b1 R M+wD R^2,
C=c0 M+c1 R.
An exact expansion gives

AC-B^2=R^2 [M^2 T0+(M^2-R^2) S0],
T0=Dwq(5d^2-1)^2,
S0=w^2 D^2+9d^2 w q^2(q+7w).

Both are nonnegative and S0>0. To prove C>0 for M>0, first c0,c1>0. If c0<=c1, substitute M=c1, R=-c0 in the determinant identity. Then C=0, while the right side is nonnegative, so both nonnegative terms vanish. Since M,R are nonzero and S0>0 this forces c0=c1 and 5d^2=1. Substitution in c0=c1 then forces d=7/15, inconsistent with 5d^2=1. Hence c0>c1 and C=(c0-c1)M+c1(M+R)>0. It follows that
C(A-4tB+4t^2 C)=(2tC-B)^2+AC-B^2>=0
for every real t, including when a coordinate is zero. When M=0 all terms vanish.

Put Z=(1+d)u+(1-d)v=2z. With h_t(u)=u(u-t)^2,
E3=4d[q(q+13w)-D], E2=4(2dD-b1), E0=4(c1-dD).
The exact identity is

D[Z(Z-2t)^2-4k(h_t(u)+h_t(v))]
+ E3(u^3-v^3)+E2 t(u^2-v^2)+E0 t^2(u-v)
= A-4tB+4t^2 C >=0.

Sum over (u,v)=(y_i,y_(i-1)). All three differences telescope, so dividing by 8D yields H_t(z)>=k H_t(y). The input and output have the same mass; if positive choose t=Q(z)/S, and obtain F(z)>=k F(y). Zero mass is trivial. Undo normalization, using F(s w)=s^4 F(w), and k=4ab(a-b)^2 in the normalized case. This also establishes the assertion for equally distributed finite pairs. No limit at M=0, no omitted sign case, no numerical premise.

For sharpness on a fixed even length N>=4 take y alternating 1+d and 1-d, then z alternates 1+d^2 and 1-d^2. The ratio F(z)/(F((a,b))F(y))=4(1+d^2)/(1-d^2) tends to 4 as d decreases to zero. For odd lengths N tending to infinity, take the same alternating list with a single closing seam. Each moment divided by N converges to the corresponding even-cycle value for fixed d in (0,1); all but one output coordinate have the alternating values and the exceptional output is bounded. Consequently the ratio converges to the same value. Odd primes are unbounded, so the sharp uniform constant is also 4 when only prime moduli are allowed. The order of limits (first N, then d) is explicit.

## 3. New sharp phase threshold for a fixed filter

For d in [0,1], normalize a=(1+d)/2,b=(1-d)/2. Let K(d) be the infimum of F(z)/F(y) over finite cyclic nonnegative sequences of length N>3 with F(y)>0. Then

* K(d)=d^2 for 0<=d<=1/3;
* d^2(1-d^2)<=K(d)<d^2 for 1/3<d<1;
* K(1)=1.

All these assertions remain true for the infimum over primes N>3. The lower bound in the middle interval is the reviewed theorem; no claim that it is optimal for each such d.

A simpler cubic certificate gives the exact threshold. Direct expansion yields

Z(Z-2t)^2 - 4d^2(h_t(u)+h_t(v))
-4d^3(u^3-v^3)+4(3d^3-d)t(u^2-v^2)+4(2d-3d^3)t^2(u-v)
=(1-d^2)(M+3dR)(M-2t)^2.

Hence, on any cyclic list,

8[H_t(z)-d^2 H_t(y)]=(1-d^2) sum_i (M_i+3dR_i)(M_i-2t)^2.   (1)

For d<=1/3 the right-hand side is nonnegative because M_i+3dR_i=(1+3d)u+(1-3d)v. Apply the mass identity as in section 2. Sharpness: for y alternating 1+epsilon,1-epsilon, the exact ratio F(z)/F(y)=d^2(1-d^2 epsilon^2)/(1-epsilon^2) tends to d^2. For prime moduli use the one-seam large-N limit at fixed epsilon before epsilon decreases to zero. The d=1 case is identity or cyclic shift, and d=0 follows by even alternation (or the odd-prime limit).

For 1/3<d<1 choose an integer L>1/(3d-1). The following cyclic list starts at 0, alternates low and high values, and finishes at 1:

y=(0,2,1/L,2-1/L,...,(L-1)/L,2-(L-1)/L,1).

At t=1, on each low-to-high edge M=2. On each high-to-next-low edge (j=0,...,L-1), M=2+1/L and R=(2j+1)/L-2; the closing 1-to-0 edge has M=1,R=-1. Summing the right side of (1) without its factor 1-d^2 gives

1-3d+(2-3d)/L+1/L^2=(L+1)((1-3d)L+1)/L^2<0.

Thus delta=H_1(z)-d^2 H_1(y)<0. Append m copies of 1 after the last 1. Both lists gain m unit entries (the closing edge to zero and all previous filtered entries remain unchanged), and both H_1 values are unchanged. Let S be the original common mass, Q_y,Q_z the original second moments. By the mass identity the padded difference is

F(z_padded)-d^2 F(y_padded)=(S+m) delta-(Q_z-S)^2+d^2(Q_y-S)^2.

This is strictly negative for all sufficiently large m, e.g. m>d^2(Q_y-S)^2/(-delta). The padded input contains positive unequal entries, so F(y_padded)>0. Choose m arbitrarily large with 2L+1+m prime to obtain the prime-modulus assertion. Reversal yields the same statements for negative filter imbalance. For unnormalized coefficients the optimal F(z)/F(y) is multiplied by (a+b)^4.

More generally, for normalized filters K(d) is exactly the infimum of H_1(z)/H_1(y) over cycles with H_1(y)>0. Indeed H_1 comparison implies H_t comparison for positive t by scaling (at t=0 by continuity); choosing t=Q(z)/S gives the F comparison. Conversely any smaller energy ratio with H_1(y)>0 and a list ending at 1 yields an F counterexample by padding. For a list not ending at 1, use many concatenated identical copies, then a single run of 1's: at the insertion seam only two local contributions change by a bounded amount, whereas the strict energy gap grows linearly with the number of copies. Then pad sufficiently long. This establishes exact equivalence without assuming the original list contains 1. The same proof works when the final total length is prime. This variational reduction may help determine K(d) in the remaining interval.

## 4. Formalization and evidence

[Lean source](../sims/CyclicDegreeOneAgent34.lean), exact Git blob 0ec71875fb78b080ab74058d38c85f40f8218fa8. Local command:
    lean problems/prime-cyclic-unfair-inequality/sims/CyclicDegreeOneAgent34.lean
with Lean 4.36.0-rc2, only import Std. Exit 0; no warnings or errors. Exported theorems pairVariance_eq, cyclic_degree_one, cyclic_small_asymmetry each report exactly [propext, Classical.choice, Quot.sound]. The formal theorem is generic over a linearly ordered field in the Lean.Grind field/order hierarchy of characteristic zero; reals are a special case. The literal recursive pairVariance counts each positional pair once. cyclicPairs begins with (first,last) and thereafter each (current,previous); the empty-list case strengthens the source. It proves all three marginal moment equalities by list induction, sums the pointwise certificate, proves variance-energy equivalence, handles signs and zero mass and restores arbitrary a,b. The stronger lower inequality is encoded without division as -(a+b)<=3(a-b)<=a+b. The analytic optimality and strict counterexamples in sections 2 and 3 are not claimed as Lean-checked; the universal lower theorems are fully checked. No sorry, native_decide, external numerical oracle, or additional axiom.

Exact rational diagnostic for the strict-threshold construction at d=7/20,1/2,2/3,9/10 reproduced the displayed energy formula and negative F difference after padding. This is a sanity check, not a proof premise.

## 5. Disposition

Agent34 ACCEPT of the sharp cyclic n=1 theorem, exact original proof pin above, with independent analytic sharpness and full kernel-checked inequality. The prime n>=2 construction, ordinary degree-one sharp constant, and ordinary equivalence are separate obligations; this review does not certify their proofs merely by association. One further independent nonauthor review of the original cyclic degree-one result and Director/Critic priority/count adjudication are needed. New filter threshold, prime sharpness, and exact energy-ratio variational reduction are analytic author-level improvements; do not treat them as new original-question counts. No external publication or peer-review claim.
