# Arbitrary balanced column lifts via a capped symmetric coupling

**Author-level companion theorem (Agent 35, #4087); independent review pending.** This is a generalization of the pair-face moment construction in [the exact one-exceptional-column transition](binary-grid-transition-agent35.md). It gives an explicit sufficient condition for arbitrary positive balanced column scales, a central reserve, and relative-interior lifts (hence independent nonsymmetric weight perturbations). Together with the one-exceptional-column result, it completely classifies all balanced two-level weight patterns. No change to unrestricted [6,8] or original-problem count.

## Theorem

For the row-balanced binary 2×9 grid, take any nine column scales t_i>0; the weight of column i is t_i². Determine the unique kappa>0 and p_i in (0,1) by

t_i = kappa sqrt((1−p_i)/8)/p_i,  sum_i p_i=1.

Define b_i=sqrt((1−p_i)/8), h_i=t_i/b_i=kappa/p_i, D_i=b_i² h_i, T=sum D_i, W=sum b_i² h_i², and a=T+kappa. The solution for kappa is unique since, for each fixed t_i, the implicit p_i increases continuously from 0 to 1 as kappa increases from 0 to infinity.

Assume

(1) max_i p_i<=1/2,
(2) max_i D_i<=T/2.

Then in the rescaled coordinates q=W z²+6z sum t_i v_i+sum v_i², z=X_0², v_i=X_i², the positive definite multiplier A=a z+sum b_i v_i has qA in C_6. The constructive lift has unused pure central moment at least (11/18) kappa W in the normalization representing 15 qA.

If (1) is strict, there is a fixed PD multiplier (with its central coefficient increased slightly) for which qA is in the relative interior of C_6(Z), where Z is the union of subspaces supported on the central coordinate and at most two leaves. Consequently an entire open neighborhood of the eighteen original row weights, allowing independent row biases and column changes, is excluded from PD-sextic/NSD-action separators. Condition (2) may be equality. These are sufficient conditions, not claimed necessary for arbitrary arrays.

## 1. Capped symmetric coupling lemma

For positive masses D_i with sum T and max D_i<=T/2, there exist symmetric lambda_ij>=0 with lambda_ii=0, row sums D_i, and

lambda_ij <= 2 D_i D_j/T.

Proof: normalize masses to pi_i=D_i/T. Construct a finite bipartite flow network with supplies and demands pi_i and off-diagonal capacities 2 pi_i pi_j (no diagonal edges). The max-flow/min-cut condition is precisely that for all subsets A,B of the index set,

pi(A)+pi(B)−1 <= 2[pi(A)pi(B)−sum_{i in A intersect B} pi_i²].

By symmetry let a=pi(A)<=b=pi(B). If a<=1/2, the sum of squares is at most a²; the resulting cut slack is at least (2a−1)b+1−a−2a² >= a−2a²>=0. If a>=1/2, the sum of squares is at most (1/2)²+(a−1/2)²: each mass is at most 1/2, and merging two positive entries up to that cap can only increase the sum of squares. The resulting cut slack is (2a−1)(b−a)>=0. Thus the unit flow exists. Average its matrix with its transpose and multiply by T. The argument allows real capacities and equalities.

## 2. Positive moment construction and quantitative reserve

Use the moment convention of the preceding transition theorem: the energy measure represents 15 qA by sign-averaging sixth powers of square-root energy vectors. Recall B=sum b_i²=1 and rho_i=16b_i²−B=1−2p_i>=0. Our multiplier makes L_i=a−T+(8b_i²−B)t_i/b_i=kappa−p_i h_i=0 for every leaf. Add singleton leaf i at v_i=1/b_i,z=0 with mass rho_i b_i² (omit it if rho_i=0).

For pair i,j take v_i=1/b_i,v_j=1/b_j, mass b_i²b_j², and central energy Z of mean m_ij=h_i+h_j. Its variance is

V_ij=4 h_i h_j + Delta_ij,
Delta_ij=5 kappa lambda_ij/(b_i² b_j²),

where lambda is the capped coupling. Choose Z supported on 0 and (m_ij²+V_ij)/m_ij, with upper probability m_ij²/(m_ij²+V_ij). The third moment is (m_ij²+V_ij)²/m_ij.

As proved by the pair-face equations in the preceding theorem, this already matches all mixed moments of 15 qA except possibly z² v_i and z³. The necessary row-sum for z² v_i is

U_i=(6a−2T)h_i+(4b_i²−1)h_i²
   =4 h_i(T−D_i)+5 kappa h_i,

using (1−8b_i²)h_i=kappa. Our chosen variances satisfy sum_{j≠i} b_j² V_ij=U_i by the row sums of lambda.

It remains to bound the pure central cost
J=sum_{i<j} b_i²b_j² (m_ij²+V_ij)²/m_ij.
Write H3=sum b_i² h_i³ and D3=sum b_i^4 h_i³. With Delta=0, expansion gives

J0=H3+11WT−12D3+16 sum_{i<j} b_i²b_j² h_i²h_j²/(h_i+h_j).

Indeed (m²+4h_i h_j)²/m = m³+8h_i h_j m+16h_i²h_j²/m; summing the first two terms gives H3+11WT−12D3. Since 4h_i h_j<=(h_i+h_j)², the final sum with factor 16 is <=4(WT−D3). Also H3=8D3+kappa W. Hence

J0<=15WT+kappa W−8D3.

We have D3>=kappa W: their difference equals
(kappa³/64) sum_i (1−p_i)(1−9p_i)/p_i³.
Both factors (1−p_i)/p_i³ and (1−9p_i) are decreasing functions of p_i on (0,1), and the latter sums to zero. The elementary Chebyshev sum inequality (equivalently sum of pairwise products of differences is nonnegative) proves the claim. Further T/kappa=(sum 1/p_i−9)/8>=9 by Cauchy-Schwarz.

Set E_ij=b_i²b_j² Delta_ij=5 kappa lambda_ij. The linear increment of J over J0 is at most

2 sum E_ij (m_ij²+4h_i h_j)/m_ij <=4 sum E_ij m_ij =20 kappa W,

since sum_j E_ij=5 kappa D_i. The quadratic increment satisfies

sum E_ij Delta_ij/m_ij
<= (10 kappa/T) sum E_ij h_i h_j/(h_i+h_j)
<= (5 kappa/(2T)) sum E_ij m_ij
= (25/2) kappa² W/T <=(25/18) kappa W.

The first inequality is the capacity bound. Combining everything yields

J <=15WT+(13+25/18) kappa W
  =15 W a−(11/18) kappa W.

Add the remaining strictly positive central mass at z=1, all leaves zero. All cubic energy moments then agree exactly, giving the lift. The resulting positive sixth-moment pairing excludes any PD sextic with q(D)P NSD.

## 3. Relative interior and nonsymmetric stability

Assume all p_i<1/2, so every rho_i>0. Increase a by a sufficiently small eps>0, keeping b_i and all pair distributions unchanged. Then L_i=eps. Replace each singleton central energy 0 by a two-point nonnegative distribution with mean eps/rho_i and second moment 6 eps h_i/rho_i. Its variance is positive if eps<6 rho_i h_i, and its third moment cost after multiplying by singleton mass is 36 eps b_i² h_i². This exactly matches the new z v_i² and z² v_i requirements. The central target increases by 15 eps W, while the singleton cost increases by 36 eps W, leaving positive slack if eps<11 kappa/378. Choose eps satisfying these strict inequalities.

We now make the moment representation genuinely full on each pair face. For every unordered pair i,j, subtract a tiny positive multiple of a fixed compactly supported measure on the energy cube (z,v_i,v_j) in [1,2]^3 with positive density. The three required mixed moments M(v_i²v_j), M(v_i v_j²), M(zv_i v_j) have positive residual values A_ij,B_ij,C_ij. Choose the residual pair distribution with v_i=1/b_i, v_j/v_i=B_ij/A_ij, mass A_ij/(v_i² v_j), central mean C_ij/(mass v_i v_j), and its previous positive variance. All three required moments are matched; the residual parameters and every pure-leaf/central contribution vary continuously with the small added measure and recover the original pair at zero. In other words, the total pair measure consists of the small cube measure plus this adjusted residual.

After all such pair changes, the remaining singleton moments M(v_i³), M(zv_i²), M(z²v_i) still have strictly positive values and strict 2-by-2 moment determinants: these hold for the singleton construction before the change, and there are finitely many continuous constraints. Fix v_i=1/b_i and solve for singleton mass, central mean, and second moment using the three residual values. The same 0/high two-point distribution realizes these, with a third moment cost continuous in the parameters (mean strictly positive). The central reserve also remains positive. Thus the exact moment representation includes a measure positive on an open set in every pair-energy face. Sign-average square roots to obtain a sixth-power representation on Z. Compactly supported integrals here belong to the finite positive cone by compact convex hull and Caratheodory; the two-point atoms are finite.

If any linear functional nonnegative on C_6(Z) vanishes on qA, its associated homogeneous sextic on the direction variables is nonnegative on Z and integrates to zero against this representation. It must vanish on the open set in every pair subspace, and hence identically on each subspace by polynomial identity. It is therefore zero on span C_6(Z). The cone is closed in its span (normalize unit directions and use the strictly positive radial functional), so the supporting-hyperplane characterization of relative interior proves qA lies in its relative interior.

The span consists of exactly the degree-six symbol monomials with at most two distinct leaf indices: powers on each pair subspace span its entire degree-six polynomial space by polarization. Every binary-grid fourth-moment symbol, even with arbitrary independent row biases, has monomials involving only the center and at most one leaf. Multiplication by our fixed diagonal A puts it in this same span. In the fixed rescaled chart, changes of the original eighteen positive row weights therefore vary qA continuously in the span. Relative interior gives the claimed open neighborhood, with no row-symmetry assumption on the perturbations. Pulling back coordinates leaves a fixed PD multiplier in the original chart.

## 4. Consequences

**All two-level patterns.** If the nine t_i have two distinct positive values, with both multiplicities >=2, then the largest p_i occurs on the smaller t_i group, so p_max<1/2. The largest D_i=t_i b_i occurs on the larger t_i group, so D_max<T/2. All such patterns are safe, including arbitrary rare-to-main ratio and their open nonsymmetric neighborhoods. If one multiplicity is 1, the [exact one-exceptional-column theorem](binary-grid-transition-agent35.md) handles the entire family: for an isolated rare column, the precise transition is d*=0.003681491...; an isolated heavy column is always safe. This completes the row-balanced two-level classification, not the general arbitrary-weight problem.

**A simple ratio box.** If max t_i/min t_i<=4 sqrt(2), then both conditions hold. For (1), at kappa=2 min t_i the smallest t gives p=1/2; each other t has p>=1/16 whenever t/(2 min t)<=sqrt(30), which follows from 4 sqrt(2)<2 sqrt(30). Hence sum p>=1 and the actual normalized kappa<=2 min t. In fact (1) is strict for this ratio box. Therefore b_i in [1/4,1/sqrt(8)], and D_max<=max t/sqrt(8)<=2 min t<=sum of other eight D_i. Thus condition (2) holds. The original column-weight ratio bound is 32. The implicit conditions (1)-(2) are much broader and allow unbounded ratios, e.g. two or more equal rare columns.

## Status

All proofs are analytic except small exact rational arithmetic checked in WeightedStarCoupling35.lean (standard kernel axioms only); the cap lemma uses the finite max-flow/min-cut theorem. The ratio box is sufficient, not sharp. The relative-interior proof treats actual eighteen-dimensional row-weight perturbations, not just sign-symmetric ones, and is local, with no asserted global bias radius. General patterns with one overwhelmingly small or one overwhelmingly large weighted contribution outside (1)-(2) require further investigation. Independent mathematical/priority review pending.
