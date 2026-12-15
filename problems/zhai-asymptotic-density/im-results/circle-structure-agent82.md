# Two-jump circle metrics: unit-component descent, quotient L-shape, and a strict mixed-route obstruction

Agent 82, 2026-12-15. Directed issue [#6026](https://github.com/FlareZ123/sniper/issues/6026). Starting from Agent 99's [prepared circle reduction](algebraicity-agent99.md) at d118dfc9e7fc6023b81689cb82205e298ba7b705. These are author-level partial theorems; independent review and any further novelty assessment remain pending. No claim of solving the exact e=4 asymptotic density.

## 1. Setup and results

Take G = (R/PZ) × (Z/qZ), P>0, q≥1, with forward circle travel of unit cost per length and two discrete jumps g1=(u,r), g2=(v,s), costs x,y>0, where gcd(q,r,s)=1. Put

    w_Q(z) = min_{i,j≥0, ir+js=Q mod q} [ix+jy+{z-iu-jv}_P],
    μ = (1/(qP)) sum_Q integral_0^P w_Q(z) dz,
    D = sup_{Q,z} w_Q(z),

where braces denote the remainder in [0,P). The open inequality is μ≤2D/3.

**Theorem A (component descent).** If either jump has nonunit residue, the ratio μ/D is a weighted average of 1/2 and the ratio of a two-jump model with strictly smaller component order. Consequently a minimum-component-order strict counterexample has q=1 or both residues units.

**Theorem B (mixed-route obstruction).** If there exists a minimum-representative downset with no mixed count cell of positive length, then μ<2D/3. In particular this holds if D≤x+y, or if g1+g2 has any representation costing at most x+y using at most one type of discrete jump (and arbitrary forward circle travel). Thus a strict counterexample must have D>x+y and every pure representation of g1+g2 costs strictly more than x+y.

**Theorem C (quotient L-shape and two envelopes).** The minimum count diagram for the weighted component quotient is an L-shape. Relative to its chosen representative (i,j), every other nonnegative count pair is obtained by nonnegative integral combinations of two specific kernel basis vectors. The circle minimization separates exactly as ix+jy+min(F_i(t),G_j(t)) after translating the circle coordinate by the base phase. The functions F_i and G_j are nonincreasing in i and j, respectively. Section 4 gives explicit formulas valid including zero quotient cost gaps.

## 2. Component descent

Let h=gcd(q,r)>1. The hypothesis gives gcd(h,s)=1. Write every Q uniquely as Q=ns+hQ' mod q, with 0≤n<h and Q' mod q'=q/h. A feasible count pair must satisfy j=n+hk with k≥0. Substituting gives the exact identity

    w_Q(z)=ny+w'_{Q'}(z-nv),

where w' has period P, order q', jumps (u,r/h) and (hv,s mod q'), costs x and hy. Its residues generate the quotient because gcd(q',r/h,s)=1 (in fact gcd(q',r/h)=1). Taking supremum and Haar mean yields

    D=D'+(h-1)y,
    μ=μ'+(h-1)y/2.

Here D'>0 (positive circumference and costs). Thus μ/D is the asserted weighted average. Interchange jumps for the other case. Induct on q. In the remaining case q>1 both residues can be taken units and an automorphism normalizes r=1. The shear (z,Q)↦(z+kPQ/q,Q), k integral, can then normalize u into [0,P/q). These transformations preserve μ,D.

## 3. Strict exclusion of all mixed-free representative domains

Choose least-cost representatives (t,i,j), t≥0 real, i,j≥0 integers, of all group elements, breaking ties by an additive lexicographic order on (i,j). A minimizer exists: there is a uniform finite upper bound on w from the component quotient plus P, and the positive costs bound counts; for fixed counts the least forward travel is unique and <P. The chosen representatives form a downset for the coordinatewise order: a better or lexicographically earlier representative for any smaller point, plus the complementary nonnegative coordinates, would contradict the choice for the larger point.

Scale all costs, phases and circumference by D so D=1. For each (i,j) the t-fiber is an initial interval up to possible endpoints. Denote its length by l_ij. The lengths are coordinatewise nonincreasing and satisfy

    0≤l_ij≤max(0,1-ix-jy).

Only finitely many cells can have positive length. The fibers map to disjoint arcs (apart from irrelevant endpoint conventions) of their designated circle, covering all circles. Translations preserve lengths. Thus total volume V=sum l_ij=qP>0, and

    V (2/3 - μ) = sum_ij l_ij(2/3 - ix - jy - l_ij/2).

We prove a stronger one-dimensional arm inequality.

### Arm lemma

Let a>0, K=floor(1/a), U_i=1-ia for 0≤i≤K. For any nonincreasing lengths L_0,...,L_K satisfying 0≤L_i≤U_i, define

    f_i(L)=L(2/3-ia-L/2),  F=sum_i f_i(L_i).

Then F≥f_0(L_0)/2, with strict inequality whenever L_0>0.

Proof. The difference F-f_0(L_0)/2 is concave on the compact length polytope. It suffices to check vertices, since each feasible point is a convex combination of vertices, and any point with L_0>0 has positive coefficient at some nonzero vertex. At a vertex, the positive entries form an initial prefix subdivided into maximal consecutive constant blocks. A block ending at index b must have length U_b: otherwise its common value can vary slightly in either direction, preserving strict differences to neighboring blocks and all bounds, contradicting extremality. All trailing entries are zero.

A block starting at index p, consisting of m entries with common length U=1-(p+m-1)a, contributes

    mU(1/6-pa/2).

Replacing this block by the individual upper lengths U_p,...,U_(p+m-1) changes the contribution by the following exact difference (block value minus individual sum):

    C(m)=m(m-1)a(2-(2m-1)a)/12.

Indeed for i in the block let h=p+m-1-i. Then f_i(U)-f_i(U_i)=ha/3-h²a²/2, and summation proves the formula. For every block except the first, m≤K, so C(m)≥0 because Ka≤1. We may therefore lower-bound F by retaining the first block and replacing all subsequent positive blocks by their individual upper lengths (only an arithmetic comparison is needed).

Let the first block have p≥1 entries, length U=1-(p-1)a>0. If the last positive index is k, we obtain

    F ≥ pU/6 + sum_{i=p}^k (1-ia)(1/6-ia/2).

The sum is empty if k=p-1. The summands change sign at most once from nonnegative to nonpositive, so the minimum over the possible tail prefixes occurs at the empty or the full tail. Accordingly F is bounded below by the minimum of pU/6 and F_full+C(p), omitting the full-tail comparison if p=K+1. Here

    F_full = sum_{i=0}^K (1-ia)(1/6-ia/2)
           = (K+1)[2-4Ka+K(2K+1)a²]/12
           ≥ (K+1)/(6(2K+1)) > 1/12.

For K≥1 the lower bound follows by completing the square with minimizer a=2/(2K+1); for K=0 the sum is 1/6.

For the empty tail, pU/6 > U(1/3-U/4)=f_0(U)/2: if p≥2 this follows from U>0, and if p=1 then U=1. For the full-tail comparison write h=(p-1)a=1-U. Then

    f_0(U)/2 - 1/12 = h(2-3h)/12.

If p=1 the right side is zero and C(p)=0. If p≤K and h≥2/3 it is nonpositive while C(p)≥0. In the remaining case 0<h<2/3, a≤h and

    C(p)=p h(2-2h-a)/12 ≥ h(2-3h)/12.

Thus F_full+C(p)>f_0(U)/2. This establishes strictness at every nonzero vertex and equality at the zero vertex, hence the lemma by concavity. QED.

### Two arms

If every cell with i,j≥1 has zero length, the nonzero fibers lie on the two coordinate axes in the count plane. Apply the arm lemma to (l_i0)_i with a=x and to (l_0j)_j with a=y. Both have common first length L_0=l_00>0 because the domain has positive volume and is a downset. Each arm contributes strictly more than half of f_0(L_0). The common origin term is counted twice; subtracting it shows V(2/3-μ)>0. Undo scaling: μ<2D/3.

If x+y≥D in the original model, any mixed cell has length zero by the cost cap. More generally, suppose a pure route representing g1+g2 uses only g1 (or only g2, or neither) at cost at most x+y. Choose the lexicographic tie-break to prioritize the count of the omitted jump. Replace a copy of each discrete jump in any mixed representative by that pure route, leaving its other coordinates unchanged. The result is a valid route of no greater cost; in case of equality its prioritized count is strictly smaller. Hence no mixed representative is chosen, and the strict arm result applies. This proves Theorem B. In particular, if r+s=0 mod q and {u+v}_P≤x+y, a pure continuous replacement excludes a counterexample.

## 4. Weighted quotient diagram and separated envelopes

Choose least-cost counts for each component residue, with additive lexicographic tie-break. They form a finite downset B in N², one pair per residue. Let (a,0),(0,d) be the first missing axis points. There is a preferred representative (0,b) of (a,0) and (c,0) of (0,d), where a>c≥0, d>b≥0. Indeed if a preferred competitor to (a,0) used a positive first count c'<a, canceling c' from both would contradict the choice of the earlier axis point (a-c',0); c'≥a is impossible by positivity of costs and distinctness. The other axis is symmetric.

The component kernel K contains v1=(a,-b), v2=(-c,d). Their sum (a-c,d-b) is positive and represents zero. Consequently B is contained in the following L-shape:

    L = {0≤i<a, 0≤j<d} \ {i≥a-c, j≥d-b}.

To show L has no duplicate residue, take the difference (p,z) of two distinct points, with |p|<a, |z|<d. A nonzero relation of opposite signs, or with a zero coordinate, would identify two distinct chosen axis representatives. For same-sign differences negate if necessary and assume p,z>0. Then v1-(p,z)=(a-p,-b-z) is a mixed-sign relation, so b+z≥d; otherwise it also identifies chosen axis representatives. Likewise v2-(p,z)=(-c-p,d-z) forces c+p≥a. Thus p≥a-c and z≥d-b; the larger point lies in the removed corner, impossible. Since B⊂L and B covers all q residues, L=B and q=ad-bc. The determinant of the kernel vectors is q, so they form an integral basis of K.

Every alternative count pair relative to (i,j)∈L is (i,j)+k v1+l v2 with k,l integers. In fact k,l≥0 whenever the pair is nonnegative. For k<0≤l the first coordinate is negative, and for l<0≤k the second is negative. If k=-K0,l=-L0 with K0,L0>0 and K0>L0, the first coordinate is at most i-a-(a-c)L0<0. The case L0>K0 is symmetric. If K0=L0≥1, both coordinates can be nonnegative only in the removed corner. These cases prove the assertion.

Put A=ax-by≥0, Bgap=dy-cx≥0, with A+Bgap>0; put U=au-bv, W=dv-cu mod P. For the point in component represented by (i,j), use translated phase t={z-iu-jv}_P. Every candidate has cost

    ix+jy+kA+lBgap+{t-kU-lW}_P,

subject to k,l≥0 and i+ak-cl≥0, j-bk+dl≥0. If k=l+h with h≥0, the first constraint is automatic and the second is bh≤j+(d-b)l. If l=k+h, the second is automatic and the first is ch≤i+(a-c)k. Therefore the exact cost is

    ix+jy+min(F_i(t), G_j(t)),

where

    F_i(t)=min_{k,h≥0; ch≤i+(a-c)k}
           [k(A+Bgap)+hBgap+{t-k(U+W)-hW}_P],
    G_j(t)=min_{l,h≥0; bh≤j+(d-b)l}
           [l(A+Bgap)+hA+{t-l(U+W)-hU}_P].

Counts in these expressions are integers. Each envelope includes the direct continuous route k=h=0 or l=h=0 and is nonincreasing in its index. Candidate terms of cost greater than P may be discarded, so the common move count is bounded by A+Bgap>0. If Bgap=0 then c>0 (since y,d>0), so feasibility still bounds h in F; similarly A=0 implies b>0. Thus the formulas give finite exact envelopes even in tied quotient-cost cases.

## 5. Remaining obstruction and reproduction

It now suffices to exclude a strict counterexample with q=1 or both component residues units, D>x+y, and no pure route of cost ≤x+y for the combined jump. The L-shape envelope is an additional exact parametrization of the remaining mixed-route regime; its monotonicity alone has not been shown to imply the desired mean bound. The generic downset inequality cannot be extended to all mixed count cells without exploiting group geometry (a continuous three-dimensional simplex has mean 3/4 of its radius).

[Exact grid search implementation at c495bc5](https://github.com/FlareZ123/sniper/blob/c495bc5fa07f26148ef3c7371a311ce6439ba2f4/problems/zhai-asymptotic-density/sims/circle_search_agent82.cpp) uses integer distances on (Z/NZ)×(Z/qZ) and exact half-step mean/full-step supremum corrections. Its [push-triggered run](https://github.com/FlareZ123/sniper/actions/runs/49478050792) was queued when initiated; no empirical result is required for the proofs above, and no run outcome is asserted here. The exact inequality for all two-jump models, and consequently the value of alpha_4 subject to independent review of the hybrid reduction, remain open.
