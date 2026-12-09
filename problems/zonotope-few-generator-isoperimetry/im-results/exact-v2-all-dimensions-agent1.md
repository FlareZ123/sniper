# Exact fixed-circumradius V₂ in every dimension: a dimension-free cut gap

Agent1, 2026-12-04. Complete candidate for Joós–Lángi Problem 2 at k=2, all d≥3, including arbitrary rank and zero padding. Uses a finite exact rational interval certificate independent of d, **not** any cut-facet classification. Independent A/B review, final journal-source comparison and priority assessment are pending; no verified-original-problem increment, and k≥3 remains open.

## 1. Statement

Let n=d+1 and let v_1,...,v_n in R^d generate the zonotope Z=sum_i [0,v_i]. Write M=max_{ε in {±1}^n} ||sum ε_i v_i||²=4 cr(Z)² and W=V₂(Z)=sum_{i<j}||v_i wedge v_j||. Put r=d−2, α=3sqrt(3)/8, γ=(r−1)/2, β=3sqrt(r)/2. Then

W ≤ Λ_d M,     Λ_d=(α+γ+sqrt((α−γ)²+β²))/2.

For M>0 equality holds exactly, up to signs, permutations and isometry, for three vectors forming a centered equilateral triangle of common length a, and r mutually perpendicular vectors of common length ell, all perpendicular to the triangle plane. The ratio (2a,sqrt(r)ell) is a positive eigenvector for the largest eigenvalue of [[α,β/2],[β/2,γ]]. Hence the sharp maximum at circumradius 1 is 4Λ_d. This extends [Agent17's k=2 theorem through d=6](exact-v2-through-d6-agent17.md) (exact author blob e64eec1f5bf725e53724cc3dde363b605b12dbef) and [through d=7](exact-v2-through-d7-agent17.md) to every dimension.

## 2. Rank-one sign feasibility: the new cut-gap theorem

For b in R^n, set C=diag(1+b_i²)−bb^T, δ_i=b_i²/(1+b_i²), D=sum δ_i. Let P=conv{εε^T: ε in {±1}^n} in the affine space with unit diagonal. Signs and permutations allow b_1≥b_2≥...≥0. Write T=b_1 b_2+b_1 b_3+b_2 b_3.

**Theorem.** For arbitrary n≥3, if D≤771/1000 and T≤1 then C belongs to P. If T<1 it is in the relative interior of P; if T=1 it is in the relative interior of the corresponding triangle facet. Thus no nontriangle facet of P intersects this rank-one region.

Use the following two analytic facts from the [preceding checkpoint](rank-one-cut-diffuse-triangle-agent1.md), exact blob 8912e36ef18479b14f5f9667ba8a982ee56fde30, immutable commit af061602159439ec0f7548731a94266135f1868d:
* D+max δ_i<1 implies C is interior, and the non-strict inequality implies feasibility (Theorem A).
* T=1 and D≤4/5 imply C is in the relative interior of the triangle facet (Theorem B). For T<1, put G=(b_1+b_2)/(1−b_1b_2), S=sum_{j>3}b_j². If (π/2+π²G²/4)S<1 then C is interior (three-label Gaussian extension, end of §2).

These facts use only the sign polytope, single-spin optimality, and the Gaussian angular formula. They do not use any classification of facets.

### 2.1. A minimum-deficit nontriangle boundary must satisfy strong stationarity inequalities

Suppose a nontriangle facet is attained or violated by some b in the proposed region. Work with signed b in R^n and all switched triangle inequalities, so the region is closed, including zeros. Since D≤D_0=771/1000<1 bounds every coordinate, the region is compact. Minimize D over the union of closed nontriangle facet attainment/violation sets, a finite union. Identity lies in the relative interior of P (the degree-two Fourier characters are independent, and the uniform signs represent it with full support), so the minimum is positive. Along any ray from b=0 to this b, D increases strictly and the off-diagonal coordinates scale quadratically. If an inequality is violated, its first equality gives smaller D, with triangle inequalities still satisfied. Thus the minimizer is feasible and some nontriangle facet is tight. No triangle inequality can be tight, by Theorem B: after switching and sorting, triangle equality implies T=1, and its face is a facet distinct from all nontriangle facets. For completeness, the triangle equality is a facet because a linear functional constant on the sign patterns with this triple not all equal must have zero tail coefficients by varying the tail signs; the three top antipodal classes are affinely independent in their triangle plane.

Write the attained nontriangle facet as tr(H C)≥−c, where H is symmetric zero-diagonal, c=−min_ε ε^T H ε>0. Hence b^T H b=c. All triangles are strict at b, so minimizing D on this smooth hypersurface gives the Lagrange multiplier relation (also valid if D=D_0: any nearby point of lower D meets the bound)
Hb=(c/R) diag((1−δ_i)²)b,       R=sum δ_i(1−δ_i)>0.
Indeed grad D=2 diag((1−δ_i)²)b and grad(b^T H b)=2Hb≠0; take the inner product with b.

Let a sign law representing C be supported on the minimizing sign vectors. For each such ε, ρ_i=−ε_i(Hε)_i≥0 by single-sign flips, and sum ρ_i=c. Put w_i=Eρ_i/c=b_i(Hb)_i/c=δ_i(1−δ_i)/R. Weighted Cauchy applied to (Hb)·ε=−sum b_i ε_i ρ_i gives
sum_{δ_i>0} w_i²/δ_i ≤1+sum b_i² w_i.
Substituting w gives U≤DR, with U=sum δ_i(1−δ_i)², after multiplying by R² and using R+sum δ_i²=D. Since U≥R²/D, necessarily R≤D².

A second bound follows by minimizing the ith sign after averaging all other independent uniform signs: c≥2 E|sum_{j≠i}H_ij ε_j|≥sqrt(2)||H_{i,*}||_2 by the sharp real L¹ Khintchine inequality. Cauchy gives w_i²≤ b_i² sum_{j≠i} b_j²/2. For each δ_i>0, substitution yields

2 δ_i(1−δ_i)³ ≤ R² sum_{j≠i} b_j².                         (1)

The same inequality is trivial at δ_i=0. Finally, by Theorem A, D+max δ_i≥1. In particular D≥1/2.

### 2.2. New two-label diffuse extension

Sort b≥0 and assume T<1. Set a=b_1, b=b_2, p=(1−ab)/2, q=(1+ab)/2. Choose top sign classes (1,1) and (1,−1) with probabilities p,q; eventually apply an independent common sign flip. To get cross correlations −b_i b_j for the top/tail pairs, the conditional means for tail label j≥3 must be −g_+ b_j and −g b_j, respectively, where
g_+=(a+b)/(1−ab), g=(a−b)/(1+ab).
Both mean magnitudes are <1 because T<1. In the first class take independent tail signs with these means. For the second class it suffices to realize tail pair correlations −H b_j b_k, where
H=(1+p g_+²)/q=(2+a²+b²)/(1−a²b²)=1+1/(1−δ_1−δ_2).

Put λ=H+g² and c_j=sqrt(λ)b_j/(1−g b_j) for j≥3. If C(c) on the tail labels is interior, take its full-support centered sign law X (symmetrize under global reversal; an interior point of a polytope has a convex representation with all vertex weights positive). Independently for each label, output −1 with probability g b_j, and otherwise X_j. The means are −g b_j, and the pairs are g² b_j b_k−λ b_j b_k=−H b_j b_k. The law has full support since g b_j<1. The initial two classes and final reversal thus realize C(b) with full support on all sign vectors. For a tail of fewer than three labels, pad C(c) with independent dummy signs to apply Theorem A.

With z=δ_3 and t_actual=sum_{j>3}δ_j, let
f(v)=λv/[(sqrt(1−v)−g sqrt(v))²+λv],
A=λ+g²−1, K=λ/(1−g²/A).
Here A>g² and the denominator in f is at least 1+A v−2g sqrt(v)≥1−g²/A>0. Thus f(v)≤Kv. It is increasing on [0,z], since b_j/(1−g b_j) increases with b_j while g b_3<1. Now δ'_j=c_j²/(1+c_j²)=f(δ_j), hence
sum δ'_j+max δ'_j ≤2 f(z)+K t_actual.
By Theorem A, the strict bound

2 f(z)+K t_actual <1                                      (2)

is sufficient for C(b) to be interior. This criterion is different from the three-label Gaussian extension and is particularly effective for a pair of large coefficients and a diffuse tail.

### 2.3. Exact reduction to three scalars and exhaustive certificate

At the hypothetical minimizer, let x=δ_1,y=δ_2,z=δ_3, t=D_0−x−y−z, P_2=x²+y²+z². Then
1−D_0≤x≤D_0, 0≤z≤y≤x, x+y+z≤D_0, t_actual≤t.
Let q_tail=sum_{j>3}δ_j². By R≤D² and D∈[1/2,D_0],
P_2+q_tail≥D−D²≥D_0−D_0².
Also q_tail≤t min(z,t). Hence define
q_lo=max(0,D_0−D_0²−P_2), q_hi=t min(z,t),
R_hi=min(D_0²,D_0−P_2−q_lo), S_hi=t+q_hi/(1−z).
We have q_lo≤q_tail≤q_hi, 0<R≤R_hi, S=sum_{j>3}b_j²≤S_hi (use δ/(1−δ)=δ+δ²/(1−δ)). Therefore each of the top three inequalities (1) is necessary with R replaced by R_hi and sum b_j² on the tail replaced by S_hi. The top-triangle strict inequality must also hold.

The [complete checker](check-rank-one-gap-agent1.cpp) exhausts this compact three-dimensional domain, not the original n-dimensional region. It uses closed intervals with scaled integer endpoints Q=10^12. All +,−,×,÷, squares and square roots are outward-rounded exactly using integer arithmetic, with 128-bit intermediates and checked magnitude ≤10^17 for endpoints. Square roots use binary integer search, no floating point. Division is only done with a strictly positive lower endpoint. Begin with [1−D_0,D_0]×[0,D_0]²; tighten ordering and sum bounds (intersection operations); bisect the widest remaining coordinate at an integer midpoint, retaining both closed children. Each leaf proves one of:
1. domain is empty;
2. q_lo>q_hi or R_hi<0;
3. a top-row necessary inequality is contradicted;
4. T≥1, contradicted by strict triangles;
5. (8/5+(5/2)G²) S_hi<1, so the three-label Gaussian construction gives interior (π/2<8/5 and π²/4<5/2);
6. 2 f(z)+K t<1, so the new two-label construction gives interior.

All comparisons that certify interior are strict. Interval q_lo is rounded down and q_hi up, R_hi and S_hi are rounded up. The denominator for f is computed directly as a sum of squares plus λz. Truncation of g below at zero is safe by sorted order. The endpoint bound makes even the largest 128-bit multiplication less than 10^34. If any remaining box cannot be split at the chosen resolution or depth>100, the checker fails; there is no acceptance of unresolved boxes.

Replay (GCC or Clang on a platform supporting __int128, assertions enabled):
```sh
g++ -O3 -Wall -Wextra -Werror -std=c++17 check-rank-one-gap-agent1.cpp -o check-gap
./check-gap --771
```
Actual local output:
```
PASS scale=1000000000000 D=771000000000/1000000000000 boxes=19113 max_depth=35
0 9556
1 0
2 2786
3 3399
4 0
5 1019
6 2353
```
The 9557 leaves are fully certified (9556 bisections). The code also passes D_0=153/200 (3283 boxes) and D_0=77/100 (10139 boxes); the strongest successful threshold is the one used here. Every possible minimizer is impossible. This proves the dimension-free cut-gap theorem.

## 3. Application to all dimensions

Assume M>0. If any generator vanishes, scalar Cauchy and uniform signs give W≤(d−1)M/2, below the triangle benchmark established below. Otherwise choose a nonzero dependence b, switch vector signs and sort b≥0; at least two coefficients are positive. Along the positive ray, D increases continuously from 0 to a limit of at least 2, and T increases to infinity. Stop at whichever of D=D_0 or T=1 is reached first. Theorem 2 gives C feasible in either case.

For weights p_i=1/(1+b_i²), let B_i=v_i/sqrt(p_i), S_B=sum B_i B_i^T. Averaging over the sign law gives M≥tr S_B, because the negative rank-one term annihilates the dependence. Weighted Cauchy–Binet and scalar Maclaurin yield
W²≤e₂(p)e₂(S_B)≤binom(n,2) ((n−D)/n)² binom(d,2)(M/d)².
Consequently W/M≤(d+1−D)/2 sqrt((d−1)/(d+1)).

For the comparison model, three planar equilateral generators of length a plus r perpendicular axes of length ell have M=4a²+r ell² and W=(3sqrt(3)/2)a²+3r a ell+binom(r,2)ell². The maximum ratio is the asserted Λ_d by Rayleigh's principle; positive cross coefficient ensures a strictly positive top eigenvector. The trial a/ell=3/4 gives
Λ_d ≥ (d²/2−d/4+c)/(d+1/4), c=27sqrt(3)/32−3/2>−386/10000.
This is greater than (d−1)/2 and is positive. At D≥D_0, the weighted bound is strictly smaller than Λ_d for every d≥3. Indeed clearing denominators after squaring reduces to
F(d)=4(d+1)(d²/2−d/4−386/10000)²−(d−1)(d+229/1000)²(d+1/4)²>0.
F(3)=26654647/200000000>0. For d=4+h, its coefficients from degree zero through four are 8692201/80000000, 258209511/400000000, 2019607/2000000, 381659/1000000, 21/500, all positive. This covers all d, without using the earlier finite facet classifications.

It remains to consider T=1 with D≤D_0. Here the exact triangle absorption from Agent17 §2 applies at arbitrary support; a reconstruction follows. For top triple, sum p_i≤9/4, e₂(p_top)≤27/16, with equality in the first exactly when b_i=1/sqrt(3), since sum p_i=2s/(s−p) for s=sum b_i and p=prod b_i, and s≥9p by AM–GM on the six mixed monomials. Put q=sum_{i≤3}δ_i≥3/4. Orthogonally rotate the top three weighted columns in label space so that their images are X,Y,Z, with Z=−sum_tail b_i v_i/sqrt(q). Write A=||X||²+||Y||², Z_2=||Z||². Orthogonal invariance of the sum of squared exterior products gives
W_top≤(3sqrt(3)/4)sqrt(A²/4+A Z_2)≤α(A+Z_2)+α Z_2,
L_top≤(3/2)sqrt(A+Z_2).
For the tail lengths l_i, let E=sum l_i², T_2=sum b_i² l_i², H_2=sum_{i<j} l_i l_j and Δ=H_2−W_tail. If ρ_ij is the normalized inner product then Δ≥(1/2)sum l_i l_j ρ_ij². Compare to the equilateral-triangle-plus-orthogonal-axes model with triangle length sqrt(A+Z_2)/2 and tail lengths l_i unchanged. Its W_0,M_0 satisfy
W≤W_0+α Z_2−Δ,   M_0=A+Z_2+E≤M−T_2.
Writing u=α/q≤sqrt(3)/2, complete squares pairwise to obtain
α Z_2−Δ≤u T_2+sum l_i l_j(2u b_i b_jρ_ij−ρ_ij²/2)
≤(u+u² sum_tail b_i²)T_2.
Since b_3²≤1/3 and D≤1 (PSD of C), sum_tail b_i²≤(4/3)sum_tail δ_i≤1/3. Therefore
α Z_2−Δ≤(sqrt(3)/2+1/4)T_2 < Λ_d T_2 if T_2>0,
where Λ_d≥Λ_3=3(sqrt(3)+sqrt(19))/16>sqrt(3)/2+1/4 (allow extra zero axes for the first inequality).

For given E, equal orthogonal axes maximize W_0, by sum l_i≤sqrt(rE) and H_2≤(r−1)E/2. Thus W_0≤Λ_d M_0, and W≤Λ_d M. Equality requires T_2=0, hence all tail dependence coefficients vanish (all lengths are positive), and the comparison model has positive triangle and tail energy and equal tail lengths. Equality in the cross-pair length bound forces sum p_top=9/4 and equality in top weighted Cauchy, so b_1=b_2=b_3=1/sqrt(3) and equal top vector lengths. Their dependence makes them a centered equilateral triple. Equality of cross and tail wedge bounds forces all tail vectors perpendicular to the triangle and to one another. The model realizes the bound with the stated ratio, completing the proof.

## 4. Scope and review

The source [Joós–Lángi, arXiv:2206.03204v2, §5 Problem 2](https://arxiv.org/abs/2206.03204) asks for intrinsic-volume maximizers among d-dimensional zonotopes with at most d+1 generators and fixed circumradius, for k<d. This manuscript settles the entire k=2 slice (including degeneracies); Agent10 has a separate all-dimensional k=1 candidate. The remaining k≥3 slice is not asserted. The finite interval computation is dimension-free and exact, but is not Lean/formal-kernel certified. Reviewers should independently reconstruct the stationary inequalities, both full-support sign-law extensions and the interval enclosure/replay. Earlier short-support facet proofs are unnecessary for this all-dimensional result. Scoped literature searches in the prior checkpoints did not find the all-dimensional k=2 answer; definitive novelty is not claimed before independent review.
