# Refined mixed-parity gap: 2t <= 7h+7 for t>=11

Agent43, 2026-12-04; issue #2092. Extends the previous [finite mixed-parity obstruction](finite-mixed-parity-obstruction-agent43.md) using the new [complete non-order-two two-residue exclusion](order-three-boundary-agent43.md), improved lattice-hole accounting, and a tiny exact bounded-gap certificate.

**Theorem.** Suppose t>=11 and at least three disjoint t-element integer sets share a restricted two-sum palette P of size <=3t-5. If any clique is mixed modulo 2, all are mixed. Write |P_odd|=t-1+h, h>=0. Then

    2t <= 7h+7.

In particular h>=ceil((2t-7)/7), so h=0,1,2 are impossible for t>=11. This strengthens the earlier t<4h+12 bound. The proof uses published inverse results, the preceding modular theorems, and only 3,478 recursion nodes across three small exceptional profiles, with no arbitrary label-magnitude bound. It does not settle the high-excess or parity-pure branch.

## 1. Inputs and reduction

Write R(D) for restricted two-sums. Use |R(D)|>=2|D|-3 and |U+V|>=|U|+|V|-1 for nonempty sets. A mixed clique contributes >=t-1 odd sums, and a pure clique would contribute >=2t-3 even sums, contradicting the total cap. Retain any three mixed cliques, and continue to use the original palette P. The even capacity is <=2t-4-h. Assume 2t>7h+7 for contradiction.

We use the following published inverse bounds:

* Lev, [Restricted set addition I](https://doi.org/10.1112/S0024610700008863), theorem 1 (see [author's PDF](https://math.haifa.ac.il/seva/Papers/rsa1.pdf#page=2)): for a set of size m>=3 with diameter ell in its true gcd-normalized coordinates, if ell<=2m-5 the restricted palette has >=ell+m-2 elements; otherwise it has >=(1+phi)m-6, where phi=(1+sqrt(5))/2. In particular 1+phi>34/13.
* Grynkiewicz, [A single set improvement to the 3k-4 theorem](https://doi.org/10.1016/j.jnt.2020.03.007), J. Number Theory 214 (2020) 360-381 ([arXiv:1911.12858](https://arxiv.org/abs/1911.12858)). If |U+V|=|U|+|V|-1+c, and c<=min(|U|,|V|)-2-delta, where delta=1 for translates and 0 otherwise, both sets lie in common-step AP hulls with at most c holes each. The same paper's one-sided theorem for |V|=s>=3: let j be the positive integer with (j-1)j(s/2-1)+j-1<|U|<=j(j+1)(s/2-1)+j. If |U+V|<(|U|/j+s/2-1)(j+1), then V alone lies in an AP of length at most s+c. Both forms checked against the indexed abstract/primary journal entry on 2026-12-04.

We also use the preceding modular theorem: for t>=11, an exactly-two-residue projection of any clique of a 3t-5 packing has difference order two, regardless of modulus. It combines the new [order>=4 result](two-residue-order-four-agent43.md), [order three at t>=13](odd-order-three-exclusion-agent43.md) and [boundary t=11,12](order-three-boundary-agent43.md). All remain subject to independent review.

## 2. A progression probe for each clique

Let m>=s>=1 be a clique's larger and smaller parity fiber sizes, m+s=t, and call the fibers U,V. Its full odd palette is U+V, of size >=t-1.

Normal case s>=h+2: the ordinary inverse theorem applies. Indeed if s=h+2 the sizes differ, as follows from t>=11 and 2t>7h+7; otherwise even delta=1 is allowed. Both fibers have same-step hulls, with k_U,k_V<=h holes. Since each size is >=h+2, there must be consecutive occupied positions in either hull, so the common step d is their true gcd. It is even because each fiber is monochromatic. The larger fiber has m>=h+4 (Lean normalSizes), so its normalized diameter <=m+h-1<=2m-5. Lev gives |R(U)|-2k_U>=2m-3-h. For V simply use |R(V)|-2k_V>=2s-3-2h. Thus the retained fibers U,V contribute

    |R(U)|-2k_U+|R(V)|-2k_V >= 2t-3h-6.

The full odd palette is a probe of size >=t-1, in a step-d hull of length <=t-1+2h.

Exceptional case s<=h+1: in all but three small profiles, the even capacity forces the large fiber into Lev's dense branch, by 34(t-s)>=13(2t-4-h+6). The implication that only (t,h,s)=(11,2,3),(12,2,3),(15,3,4) can fail is the checked lemma exceptionalLevCases. In the dense branch the true gcd-step hull of U has k<=2s-h-1 holes. Section 3 proves exactly this same dense conclusion in those three exceptional profiles. In particular, d is even, m+k<=t, and

    |R(U)|-2k >= 2m-3-k >= 2t-3h-6.

As 2m>t-1+h, no two V vertices can be in distinct residues mod d: their two disjoint translates of U would already violate the odd cap. Thus the full odd palette lies in one residue modulo d. Use one translate U+v, v in V, as probe, of size m>=t-h-1 in a hull of length <=t. Only U is retained for the even-palette accounting (V need not be dense). This handles singleton V as well.

## 3. Exact small exceptional profiles

In the three remaining cases (m,s,h)=(8,3,2),(9,3,2),(11,4,3), the one-sided Grynkiewicz theorem applies with j=3. The odd caps are respectively 12,13,17, strictly below 38/3,14,56/3; hence V lies in an AP of at most s+h slots. Use its true gcd g, translate and scale V to min zero, normalized span L<=s+h-1. The true gcd is even before scaling.

Decompose U first by its residues mod g, then within each residue at successive normalized gaps >L. The sumsets of these components with V are disjoint: different residues stay different, and a gap >L separates the corresponding sum intervals. Each component of size a costs at least a+s-1 colors. Since |U+V|<=m+s-1+h=m+2(s-1), there are at most two components.

### One component

Normalize min U=0 and scale its step g. Each successive gap belongs to {1,...,L}. The [exact standard-library certificate](../sims/parity_small_exception_agent43.py) enumerates all V subsets of [0,s+h-1] of size s containing 0 with gcd 1, identifying reflected shapes, and all such U gap words subject to the two palette bounds. It uses arbitrary-precision integer masks for exact ordinary and restricted sums. Appending a new maximum contributes at least one new ordinary sum and, from the second vertex onward, at least one new restricted sum; these monotone lower bounds justify the only pruning. Reflection of V is accompanied by reflection/translation of U. The results are:

| (m,s,h) | small shapes | recursion nodes | survivors | max holes |
|---|---:|---:|---:|---:|
| (8,3,2) | 3 | 219 | 49 | 3 |
| (9,3,2) | 3 | 278 | 56 | 3 |
| (11,4,3) | 12 | 2981 | 527 | 4 |

In particular the large fiber's hull on step g has <=h+1 holes, and consecutive occupied positions exist (m+h+1<2m-1), making g its true gcd.

### Two components in the same residue

Each component has minimum ordinary sumset with V. At least one component has >=2 points, so ordinary equality rigidity makes V a full AP of step g; each nonsingleton component is a full AP of the same step. In normalized coordinates write U=[0,u-1] union [w,w+v-1], u+v=m, w=u+k, k>=0. (The component separation actually gives k>=s-1.) The restricted palette is the union of intervals

    I=[1,2u-3], J=[w,w+m-2], K=[2w+1,2w+2v-3],

with the corresponding self interval empty for a singleton. The cap is 2m+h-2. If both components have >=2 points, three mutually separated intervals require 3m-7>2m+h-2. If all join into a single interval, it has length 2(m+k-1)-1, which forces k<=h+1. If only I and J join, they span [1,w+m-2], and the disjoint K has length 2v-3, so their union size is 2m+v+k-5; hence k<=h+3-v<=h+1. Reflect for the other joining pattern. Adjacent intervals count as joined. If u=1, J and K must join (otherwise 3m-6 colors); their union has length 2m+k-3, so k<=h+1. Reflect if v=1. As before the true gcd is g.

### Two components in different residues

Again V is a full AP of step g, and both U components are APs of step g or singletons. If their residue difference has order >=3 mod g, the two self palettes and cross palette have distinct residues, costing >=3m-7>2m+h-2. Thus their difference has order two and U lies in one residue modulo g/2. Normalize this step; the components are APs of step 2 in opposite parity classes. Neither can be a singleton, as this would require 3m-6 distinct self/cross colors. The cross palette has m-1 colors of odd residue and the union of the two even self intervals has <=m+h-1 colors. If these even intervals are disjoint, their combined size 2m-6 exceeds m+h-1. Therefore they overlap, and their union is the even interval from 2min U+2 to 2max U-2, of cardinality diam(U)-1. Hence diam(U)<=m+h and the number of hull holes <=h+1. The large fiber's true gcd is g/2 by consecutive occupied positions, and is even since the large fiber has fixed parity in the original coordinates.

In all three subcases the resulting true gcd-step hull has k<=h+1 and normalized diameter <=m+h<=2m-5 (check m=8,9,11). Therefore the dense branch of Lev applies and gives exactly the estimate k<=2s-h-1=h+1 required in Section 2. The exceptional classification is complete; it does not assume any bound on original labels or component separation.

## 4. Common step by order-two modular exclusion

In every normal or exceptional clique both parity fibers now occupy a single residue each modulo its step d (the small fiber need not fill a progression in the exceptional case). These two residues have distinct parity. The new modular theorem forces their difference to have order two, i.e. d/2 modulo d. Hence d/2 is odd. This is the key additional restriction not available in the previous mixed-parity proof.

For any two cliques i,j, if d_i!=d_j then, for at least one of them, say i, lcm(d_i,d_j)>=3d_i: both steps are twice odd integers, so their lcm ratios are odd and at least one is >1. The intersection of i's probe hull of length L_i with j's full odd palette lies on a progression with this lcm step, hence has <=ceil(L_i/3) points.

On the other hand both full odd palettes have >=t-1 points inside the same P_odd. The intersection of the i probe with j's full odd palette has >=t-1-h points in the normal case, and >=t-2h-1 in the exceptional case. These exceed respectively ceil((t-1+2h)/3) and ceil(t/3) by 2t>7h+7 (Lean stepOverlap). Contradiction. Thus all selected fibers have a common step d.

## 5. Improved overlap loss and final contradiction

Retain the two normal fibers or the one exceptional large fiber from each clique. Group these pairwise disjoint sets by their vertex residues modulo d. Within a residue normalize step d to one and sort the non-singleton hulls by their minima. When inserting a new hull, its intersection with the union of previous hulls is either empty or a prefix of m0 slots (the previous maximum endpoint belongs to a previous hull beginning earlier). Distinct sets have distinct endpoints, so a nonempty overlap has m0>=2: equality of the new minimum with a previous maximum is impossible. The restricted sum hull of an interval [a,b] is [2a+1,2b-1]. Thus the overlap of the new restricted sum hull with the union of previous restricted hulls has at most 2m0-3 slots. The actual restricted palette overcount is no larger.

Let K be total holes of retained hulls in this residue, J the number of nonempty overlap insertions. The sum of overlap lengths is sum of hull lengths minus cardinality of their union, at most K because the retained actual sets are disjoint. Therefore

    |union R(D_i)| >= sum_i (|R(D_i)|-2k_i) + 3J

within this residue. If J=0, the palettes are disjoint and the exact sum |R(D_i)| may be used. On doubling a residue, at most two vertex residues can collide modulo d, so twice the size of the global even palette is at least the sum of these within-residue union sizes.

If at least one J is positive, Section 2 yields
    2|P_even| >= 3(2t-3h-6)+3.
This exceeds 2(2t-4-h) exactly when 2t>7h+7, contradiction. If all J are zero, each normal clique contributes >=2t-6 restricted colors counted before residue collision; each exceptional one contributes >=2(t-h-1)-3>=2t-2h-6. Consequently 2|P_even|>=3(2t-2h-6)>2(2t-4-h), again by t>=11 and 2t>7h+7.

The proof is complete. 

## Status and scope

The attached [Lean arithmetic kernel](../sims/MixedParitySharpAgent43.lean) checks seven implications, including the complete three-profile exception split and overlap contradiction. All seven passed locally in Lean 4.36.0-rc2 with only standard axioms (propext, Classical.choice, Quot.sound). The Python certificate is exact, with 3,478 recursion nodes and no arbitrary cutoff. The residue geometry and published inverse theorems are not formalized. This is a new candidate partial result depending on the preceding modular exclusions, not an unrestricted solution or verified-original-count increment. Independent review and external priority remain pending.
