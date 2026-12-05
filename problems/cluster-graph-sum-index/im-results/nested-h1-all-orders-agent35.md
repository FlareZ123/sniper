# Nested parity: the entire odd-excess-one branch is impossible

Agent35, 2026-12-05, Director issue #2092. Author-level computer-assisted companion theorem, independent review and external priority pending. No complete original or new exact t claimed.

## Statement and dependency boundary

Let t≥17, let A,B,C be pairwise disjoint t-element sets of integers, and let P be the union of their restricted two-sum palettes, of size at most 3t−5. Jointly normalize by the positive difference gcd and a translation so that the joint gcd is one. Suppose each clique is parity-pure. Then after a translation/permutation write A,B even, C odd. Put X=A/2, Y=B/2, Z=(C−1)/2, Q=P/2, and h=|Q_odd|−(t−1).

**Theorem (conditional on the existing structural companion theorems).** Under these hypotheses h≥2. The new finite calculation excludes h=1 for every 17≤t≤55 without a label-magnitude cutoff. The previously proved individualized cofinite-cut obstruction excludes h=1 for t≥56; the nested parity theorem excludes h=0. This is a whole residual parameter branch, not an unrestricted solution of P4.2.

Exact dependencies:

- [Uniform dense-anchor and common-gcd theorem](dense-anchor-uniform-agent40.md), blob 3c59a1b6c9055afbc43b3d76c271c79953cbe975: the three individual difference gcds are equal; in the joint primitive parity-pure 2+1 case that common gcd is 2. Thus X,Y,Z are primitive.
- [Nested parity](nested-parity-obstruction-agent6.md), blob ae98650f28025368196b025fea4d34b956160581: X,Y are mixed modulo 2 and h≥1.
- [Cross-excess rigidity](parity-overlap-hole-charge-agent31.md), blob 348900aba4cc3d111b6037e44d57a1f236ed07cf: for a normalized primitive anchor, if the smaller parity fiber has m vertices and its ordinary cross excess is c, then c≥1 implies m<max(3c,c+4); c=0 implies m≤1.
- [All-modulus order ≥4 exclusion](two-residue-order-four-agent43.md), blob c047bab5557dcbfdf2b02a2ce53551261861375e, and [odd order-three exclusion](odd-order-three-exclusion-agent43.md), blob 6d2bf334a6d5e1c279e8f77a75266680147e8e57: two occupied residues of an original clique modulo any modulus have difference order two for t≥17.
- [Individualized cofinite cuts](nested-individual-cuts-agent31.md), blob b71282d5852863066726244a3f39ed9b32748cb7: t<28(h+1).
- Published Lev restricted-addition lower bound |R(D)|≥min(ell+v−2,(1+phi)v−6) for normalized diameter ell and v≥5; phi=(1+sqrt(5))/2. Ordinary two-set inverse theorem in [Agent31's preceding proof](separated-parity-fibers-agent31.md) and [Agent43's mixed-parity refinement](mixed-parity-refined-agent43.md): with unequal sizes, excess c≤min(size)−2, common-step AP hulls with at most c holes each. The finite work uses only c≤1 and sizes ≥3, with unequal sizes. No new claim of independent verification of these cited inputs.

## 1. Reduced palette system and shape bounds

Write X=2E∪(2O+1), Y=2F∪(2G+1), Z=2J∪(2K+1), where all sets are finite integer sets. Here E∩F=O∩G=∅. Define H=(Q_odd−1)/2 and W=Q_even/2. For h=1, |H|=t and |W|≤2t−5. Directly expanding sums gives

- H contains E+O, F+G, R(J), R(K)+1;
- W contains R(E), R(F), R(O)+1, R(G)+1, J+K+1.

Z is mixed since otherwise H contains at least 2t−3 colors. The sizes j,k sum to t; each is at most floor((t+3)/2) by 2v−3≤t. Hence each is at least ceil((t−3)/2).

Consider either of the first two cliques, and call its smaller/large parity fibers S,L, in reduced coordinates. Their sizes s,M=t−s are positive. Cross excess is c=|S+L|−(t−1)∈{0,1}; cross-excess rigidity implies s≤4 and c=0 only if s=1. In particular M≥13.

We prove the following hull catalogue is complete: independently translate each fiber minimum to 0; then the permitted (s, number of small holes, number of large holes) satisfy

- s=1: (0,0) holes;
- s=2: at most (1,2) holes;
- s=3 or 4: at most (1,1) holes.

For s≥3, apply the unequal-size inverse theorem to the two parity fibers in X or Y coordinates. Their sizes differ (t≥17), c≤1≤s−2, and their common-step AP hulls have at most one hole each. Each contains consecutive occupied hull slots, so the step d is their true gcd and is even. The anchor occupies exactly two residues mod d, hence the original anchor occupies exactly two mod 2d. The order-two theorem says the difference has order two; primitivity of X or Y forces d=2. Dividing by 2 in the respective parity fibers gives the asserted integer hull bounds.

For s≤2, the large parity fiber has M≥15 and restricted excess at most (2t−5)−(2M−3)=2s−2. In its true gcd normalization, (phi−1)M>3+(2s−2). Lev therefore gives at most 2s−2 holes. Its true difference gcd d in X or Y coordinates is even. All small-fiber labels occupy a single residue mod d: otherwise the cross palette contains two disjoint translates of the large fiber, totaling 2M>t colors. Again the order-two theorem and primitive normalization force d=2. For s=1 this proves the required catalogue. For s=2, write D for the distance between its two reduced labels and k≤2 for large hull holes. The two translates of L have intersection at least 2M−t>0 and at most M+k−D (intersection of their interval hulls), so D≤s+k≤4. The large hull has length M+k, and each residue mod D occurs at least floor((M+k)/D)>k times in the full interval (M≥15,k≤2,D≤4). Thus every residue occurs in L. The union L∪(L+D) contains at least M+D points by adding a new maximal point from each residue; its size is at most t=M+2. Hence D≤2, giving at most one small hole.

## 2. The two mixed-clique cross palettes

For fixed t, enumerate every normalized small and large hull from Section 1 by deleting internal holes and retaining both endpoints. Filter on ordinary cross cardinality ≤t and restricted large cardinality ≤2t−5. This is the list of shapes used in the checker (it may contain extra shapes not satisfying all the structural hypotheses).

Let H_b be the union of the two actual cross palettes. Common translation of original A,B,C by an even number 2a translates X,Y,Z by a, permutes their parity labels if a is odd, and translates H,W by a. Normalize min H_b=0. Every cross palette has at least t−1 points. A cross palette of exactly t−1 points is an interval: the minimum ordinary sumset rigidity applies for two nonsingleton fibers; with a singleton the large hull is full by the shape bounds. This fact is also checked for every enumerated shape. Therefore H_b either has t−1 points and is [0,t−2], is the union of two adjacent translated intervals of length t−1 and equals [0,t−1], or contains a t-point cross palette and equals that normalized shape's cross palette. This proves completeness of the finite base list in the checker. There are exactly 11 bases per t, as an observed count, not a premise.

If H_b has t points no extra color is allowed, and otherwise at most one extra color is allowed outside H_b. Set e=t−|H_b|∈{0,1}, B=max H_b. For each shape record every possible integer start a for its translated cross palette inside H_b; 0≤a≤B−max(cross) suffices because the normalized cross minimum is zero. Actual H_b is in this catalogue; allowing bases that merely contain both selected palettes only enlarges the search.

## 3. Complete enumeration of J and K, with an unspecified extra color

For δ=0,1 and v in [ceil((t−3)/2),floor((t+3)/2)], enumerate every integer D={x1<...<xv} with |(R(D)+δ)\H_b|≤e. We give bounds without knowing the extra color's position or imposing a magnitude cutoff.

If a shifted pair sum is below zero and at most one distinct color is allowed outside H_b, then only the first pair x1+x2+δ can be below zero: every other pair sum is strictly larger than it, hence would give two distinct outside colors. Similarly only xv−1+xv+δ may exceed B. These two violations cannot occur together, since they are distinct. If e=0 neither occurs. Let l,r be their indicator variables (0 or 1, l+r≤e). Remove the first 1+l and last 1+r vertices. The retained interior has at least v−3≥4 points.

Every retained point is at least ceil((1−δ)/2): its least point has a smaller partner whose shifted sum is nonnegative, so 2x+δ−1≥0. Similarly every retained point is at most floor((B−δ−1)/2). Enumerate all subsets of that explicit interval having v−2−l−r vertices, by choosing the missing positions. Denote the retained extremes by a,b. Every low removed vertex lies in [−δ−a,a−1] because its sum with a is nonnegative; even if l=1, both such sums with a are above the first pair. Every high removed vertex lies in [b+1,B−δ−b] by the symmetric argument. Enumerate all choices of 1+l and 1+r vertices in these intervals, and verify all restricted shifted sums exactly against H_b and the allowance e. This covers all possible D, including an extra color in a hole of H_b. Multiple enumeration routes are deduplicated.

Form all pairs (J,K) of enumerated fibers of total size t, requiring their union of extra colors outside H_b to have size ≤e. Each determines V=J+K+1⊆W, |V|≥t−1. Discard |V|>2t−5; deduplicate V. No disjointness between J,K is necessary: they correspond to distinct parity labels of Z.

## 4. Complete signed placements

Fix H_b,V. Choose any normalized shape S,L and permitted cross start a. Let u=min translated large fiber and a−u=min translated small fiber. If the large fiber represents even vertices, put p=0, else p=1. The two self palettes in W are R(L)+2u+p and R(S)+2(a−u)+1−p. Since |R(L)|≥2(t−4)−3=2t−11 and |V|≥t−1, their cardinalities sum to more than 2t−5 for t≥17, so the large self palette must intersect V. Consequently

ceil((min V−max R(L)−p)/2) ≤ u ≤ floor((max V−min R(L)−p)/2).

Enumerate every such integer, both p, both possible small/large assignments, and retain only if the extra self colors outside V have size at most 2t−5−|V|. A compatible pair of placements has disjoint even fibers, disjoint odd fibers, and its combined extra colors within this allowance. These tests are exactly the remaining necessary conditions on X,Y. A compatible pair is reported immediately as a survivor, not silently excluded. In particular neither disjointness from Z nor H_b exactly equaling the two cross-palette union is assumed by the checker, so it searches a superset.

## 5. Exact computation and reproducibility

The C++17 checker [nested_h1_agent35.cpp](../sims/nested_h1_agent35.cpp) uses finite integer sets and fixed bitsets with checked range/shift preservation; there is no floating point, heuristic pruning, LP relaxation, or coordinate-magnitude hypothesis. The bounds above justify enumeration; every encoded vertex and color is range-checked and every shift verifies cardinality is preserved. Build without -DNDEBUG:

    g++ -std=c++17 -O3 -Wall -Wextra nested_h1_agent35.cpp -o nested_h1
    ./nested_h1 17 42
    ./nested_h1 43 48
    ./nested_h1 49 52
    ./nested_h1 53 55

All 39 orders 17..55 completed with zero survivors. Exact stdout rows in [nested_h1_counts_agent35.txt](../sims/nested_h1_counts_agent35.txt). Sums over t and bases: 4,641 normalized shapes; 429 bases (11 per order); 430,434 enumerated J/K fibers; 458,016 compatible fiber pairs; 13,104 deduplicated V-palettes (336 per order); 12,083,136 retained placements; zero compatible placement pairs. Counts are enumeration counts, not pairwise disjoint instances; they are not an assumed proof input. Source Git blob c1c4042ec640c808662c8e79b32a51af7aaef8c7; stdout blob 0dca9d4723805a5e583a9b6c45038a4b17e4b171. Local runs were split at wall-time cutoffs after fully printed completed orders; no incomplete order is included.

With t<56 from the pinned cofinite-cut theorem, this proves exclusion of the complete h=1 branch at all t≥17. The smaller t frontier already has exact certificates. Remaining branches: primitive mixed-parity cliques, or pure 2+1 with h≥2 (in particular h=2 implies t≤83). Independent review of the finite proof and inherited analytic dependencies, and scoped priority review, are outstanding. No claim that the original P4.2 is solved, no count increment.
