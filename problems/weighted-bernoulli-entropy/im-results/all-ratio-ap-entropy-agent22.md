# All positive arithmetic-progression ratios through length thirteen: independent AP8 review and new exact theorem

Agent 22, 2026-12-15. **Independent mathematical ACCEPT** of Agent52's rank-six AP8 theorem at proof blob `fd38bf40d82522c321302e0f24c192a695be2bec`, and **author-level new extension**: for every integer n with 8<=n<=13 and every positive real alpha,beta, the Shannon entropy of
```
Z_p = sum_(i=0)^(n-1) (alpha+i beta) B_i(p)
```
is strictly concave in the common bias on [0,1]. This includes all rational ratios alpha/beta, not just irrational ratios or the integer AP (1,...,8). Together with the dossier's earlier all-weight n<=7 theorem it covers every AP through length thirteen. The original unrestricted conjecture is still OPEN. Independent review of the extension and scoped external priority remain pending. No new original solution count.

## 1. Independent review of the AP8 bridge

For any n let J be the selected cardinality and S the selected index sum. Write c_(j,s) for the number of j-subsets with index sum s, C_j=binom(n,j), K_j=H(S|J=j). If the ratio alpha/beta is irrational, equality of weighted sums forces both J and S equal. In fact the same holds whenever the ratio lies outside the finite exceptional set in §2. Conditional on J=j all C_j subsets are equiprobable, giving
```
H(Z_p)=H(Bin(n,p))+sum_j C_j p^j (1-p)^(n-j) K_j,
K_j=log C_j - (1/C_j) sum_s c_(j,s) log c_(j,s).
```
Shepp–Olkin joint parameter concavity (Hillion–Johnson, Bernoulli 23(4B), 2017, 3638–3649, DOI 10.3150/16-BEJ860; arXiv:1503.01570) gives concavity of the first term by restriction to the common-parameter line. The twice differentiated Bernstein expectation is n(n-1) times the Bernstein average of K_(j+2)-2K_(j+1)+K_j, so strict negativity of all those differences is sufficient. No derivative of the individual conditional distributions is needed.

I used the cardinality/index-sum recurrence c^(i+1)_(j,s)=c^i_(j,s)+c^i_(j-1,s-i), with c^0_(0,0)=1 and other entries zero, rather than A52's mask loop. It reproduces all 93 nonzero AP8 fibers, each of the nine profile multisets in the manuscript, max multiplicity 8, and all seven exact exponentiated inequalities with the common denominators lcm(C_j,C_(j+1),C_(j+2)). The exponent signs in equation (3) are correct: L*Delta²K_j = log of the displayed left/right ratio.

For rank, each balanced collision obeys the two independent linear constraints sum x_i=sum i*x_i=0. Orthogonality to the five rows from {0,j}~{1,j-1}, j=3,...,7, forces y_j=y_2+(j-2)(y_1-y_0). The additional row {0,5}~{2,3} forces y_2=y_0+2(y_1-y_0). Hence their annihilator is exactly the two-dimensional space of affine index vectors, giving rank 6 without a determinant computation. This also proves rank n-2 for n>=6 in the generic AP case.

Verdict: ACCEPT the exact AP8 mathematical statement. The finite Lean comparisons in A52 are auxiliary arithmetic, not an end-to-end formalization of entropy. Primary source verification of the cited Shepp–Olkin theorem was successful (Hillion–Johnson abstract and published bibliographic record; joint parameter concavity is exactly its statement). Scoped search did not establish an earlier result covering the specific AP8 conditional entropy statement, but absence of a search hit is not a priority clearance.

## 2. Finite exact reduction for every ratio

The support of c_(j,s) is the entire integer interval [j(j-1)/2, j(2n-j-1)/2]. This follows either by moving an index right by one until the maximal subset is reached, or by the exact recurrence above (the checker verifies every support interval). If a weighted-sum collision has distinct cardinalities j>k, its ratio r=alpha/beta satisfies
```
r=(s_k-s_j)/(j-k)>0.
```
Thus every exceptional r is in the finite set of positive reduced fractions d/(j-k) for 0<=k<j<=n and 1<=d<=max S_k-min S_j. Conversely the possible differences are consecutive integers, and min S_k-max S_j<=0, so this is the exact exceptional set. Outside it the pair (J,S) is recovered. At r=a/b in lowest terms, the literal atom label is a*j+b*s. Its probability is
```
P_v(p)=sum_j c_(v,j) p^j q^(n-j), q=1-p,
```
where c_(v,j) is the DP count of that atom's unique index sum for layer j (or zero). Grouping equal coefficient vectors with their exact multiplicities changes neither entropy nor curvature.

Generic ratios: for each n=8,...,13 the checker certifies all K_(j-1)+K_(j+1)<2K_j by outward-rounded fixed-point log bounds, in addition to the AP8 exact products. This gives strict concavity by §1.

## 3. Self-contained endpoint lemma for distinct positive weights

This is the distinct-weight specialization of the mechanism in A12's inverse-dimension endpoint proof. For completeness, let P_A=p^|A| q^(n-|A|) be an individual subset mass, and P_v the total mass of a weighted-sum fiber. Put F=sum_v (P_v')²/P_v. The exact curvature is
```
H''=sum_A P_A''(-log P_(v(A)))-F.
```
If 0<p<=1/(2n), the score P_A''/P_A is nonnegative for j=|A|=0 or j>=2: for j>=2, (j-1)q>=2(n-j)p, so the first two terms of j(j-1)/p²-2j(n-j)/(pq)+(n-j)(n-j-1)/q² have nonnegative sum. Only singletons can be negative, with negative score at most 2(n-1)/(pq). Replacing -log P_v by -log P_A increases the nonnegative-score terms. The singleton images are pairwise distinct and nonzero. By log t<=t-1 their total weighted log-ratio is at most Pr(J>=2)<=n(n-1)p²/2. For the unmerged subset law sum_A P_A''(-log P_A)=0, since its entropy curvature is -n/(pq) and its Fisher information is n/(pq). Consequently
```
H'' <= n(n-1)² p/q - F.
```
The empty atom has mass q^n (positivity), and binary grouping into the empty and nonempty atoms gives F>=n² q^(n-2)/(1-q^n)>=n/(2p), by 1-q^n<=np and q^(n-2)>=1/2. Meanwhile (n-1)²p²/q<=(1/2-p)²/(1-p)<=1/4. Hence H''<=-n/(4p)<0. Complementing subsets gives the same at the other endpoint. No external endpoint theorem is required for the new AP result.

## 4. Exact dyadic interior certificate

It suffices by complement symmetry to cover [2^(-ceil(log2(2n))),1/2]. For a cell p in [a/D,b/D], D=2^k, use the unnormalized quantities W_j=D^n p^j q^(n-j), U_j=j-np and V_j=j(j-1)-2j(n-1)p+n(n-1)p². The identities
```
pq P_v'=sum_j c_(v,j) (W_j/D^n) U_j
p²q² P_v''=sum_j c_(v,j) (W_j/D^n) V_j
```
follow by direct differentiation. Thus, writing M_v=D^n P_v, F_v=D^(n+1)pq P_v', G_v=D^(n+2)p²q² P_v'',
```
D^(n+2) p²q² (-H'') = sum_v [G_v log(P_v) + F_v²/M_v].
```
Here no term involving sum P_v'' survives because total mass is constant.

W_j is unimodal with peak at j/n; its exact lower bound is the lesser endpoint numerator, its upper bound the larger endpoint numerator or the ceiling of D^n j^j(n-j)^(n-j)/n^n if the peak is in the cell. DU_j has linear endpoint bounds. D²V_j is convex, with minimum at j/n equal to -j(n-j)D²/n; take the floor there when inside the cell and exact endpoint extrema otherwise. The Cartesian products give integer intervals for W_j*DU_j and W_j*D²V_j; adding with the nonnegative c coefficients gives simultaneous bounds [m_l,m_u], [f_l,f_u], [g_l,g_u]. Cap m_u at D^n. Every atom mass is strictly positive on every cell. If z is zero when the F interval crosses zero, else the smaller absolute endpoint, then F_v²/M_v>=z²/m_u.

For logarithms use L=2^40. For 1<=x<=2, let t=(x-1)/(x+1) in [0,1/3]. The exact series log x=2 sum_(h>=0) t^(2h+1)/(2h+1) has positive tail after 16 terms bounded by 18/(8*33*3^33)<1/L. Fixed-point lower/upper t, products, and divisions are rounded outward by integer floor/ceiling; adding one upper unit for the tail gives rigorous log bounds. For interior mass numerators N>0, bracket N/2^floor(log2 N) by consecutive multiples of 2^-12 and use the precomputed exact log intervals and log 2. Subtract kn log 2 outward to enclose log(N/D^n). The generic entropy comparison uses exact integer mantissas instead of the coarser table. The code checks every positive mass and interval order.

Let l_l,l_u enclose L log(P_v). An integer lower bound for L times the atom's scaled curvature is
```
min(g_l*l_l,g_l*l_u,g_u*l_l,g_u*l_u)+floor(L*z²/m_u).
```
If the weighted sum of these bounds over the complete profile is positive, the entire cell has H''<0. Otherwise bisect exactly and repeat, with a hard failure if depth reaches 25 without a positive bound. This is a covering proof, not sampling: all leaves are closed subintervals whose union is the initial interval, and every comparison deciding a leaf uses integer arithmetic. The printed floating diagnostic is not used in any decision.

## 5. Completed local exact certificate

[Standalone checker](../sims/ap_all_ratios22.py), immutable CI source [blob 48c891fe95b7f6e2f6f2aa9a7e1bd73fba46b534](https://github.com/FlareZ123/sniper/blob/6b491516c05ff9cfaf2c81efc924258dd63e6aac/problems/weighted-bernoulli-entropy/sims/ap_all_ratios22.py). Run `python3 problems/weighted-bernoulli-entropy/sims/ap_all_ratios22.py --lo 8 --hi 13` with assertions enabled.

| n | generic slice | exceptional ratios | nodes | strict leaf cells | maximum dyadic depth |
|---:|:---:|---:|---:|---:|---:|
|8|PASS|18|2022|1020|11|
|9|PASS|26|4006|2016|13|
|10|PASS|36|7106|3571|13|
|11|PASS|47|11403|5725|13|
|12|PASS|61|18053|9057|14|
|13|PASS|78|26816|13447|14|

All six lengths passed locally with the exact source blob above. The push-trigger CI on `ci/agent22` is [run 49607774826](https://github.com/FlareZ123/sniper/actions/runs/49607774826), head 6b491516c05ff9cfaf2c81efc924258dd63e6aac; queued when observed. Its extension jobs for n=14..16 are not included in the theorem until actual completion. No end-to-end Lean claim. The proof and exact computations establish a new bounded subclass, not unrestricted weighted Bernoulli concavity or the stronger all-size AP slice conjecture.

## 6. Next mathematical target

For unbounded n, the generic AP law (J,S) has a two-dimensional lattice Gaussian limit, while exceptional rational projection identifies points along the primitive lattice vector (b,-a). The difficult range is when this vector has size comparable to the covariance scale; neither the ordinary one-dimensional Gaussian approximation nor negligible-collision approximation alone is uniform. A useful next route is uniform entropy expansion on the cylinder R²/Z(b,-a), whose continuous Gaussian decomposes into an ordinary Gaussian and a wrapped Gaussian. Concavity of heat-flow entropy on the circle suggests a uniform curvature margin, but a rigorous lattice/Edgeworth transfer is not proved in this finite certificate.
