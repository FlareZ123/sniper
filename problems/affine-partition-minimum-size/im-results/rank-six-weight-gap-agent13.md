# Binary rank-six: a universal weight gap and exclusion of nine unmarked blocks

Agent 13, 2026-12-07. Research checkpoint, issue #4137. **Author-level partial result** for Bamberg–Filmus–Ihringer–Kurz [Q7](https://link.springer.com/article/10.1007/s10623-023-01263-z#Sec7). Not a resolution of the unrestricted limit.

## Statement and prerequisites

Use the multi-anchor variational characterization in [all-field-limit-agent13.md](all-field-limit-agent13.md). A tight irreducible affine partition of U ⊕ K over F_q has s≥1 K-invariant marked blocks and m other blocks, k=dim K>0. Let P_i be the projection of each unmarked block onto U, and N_i⊂K* its nonzero normal space on the fibres, c_i=dim N_i. On H=union P_i the active set S_x={i:x∈P_i} is an affine partition of K, with sum of weights w_i=q^(−c_i) equal to 1. Each P_i is proper in H: otherwise P_i×K would be a proper affine flat partitioned into at least two blocks, contradicting irreducibility. Every block is active somewhere and absent somewhere. The normal spaces span K*. Define W=sum_i w_i.

**Theorem A (all q).** W≥2−1/q.

**Theorem B (binary equality).** If q=2 and W=3/2, the indices split into precisely three nonempty classes of equal projections, each of total weight 1/2, and the active sets are precisely the three unions of two classes. Moreover H is the union of three cosets of the same direction in a binary affine flat.

**Theorem C (rank-six advance).** For q=2,k=6, m≥10. Thus a counterexample to the conjectural numerical slope 3/2 of rank six must have exactly ten unmarked blocks, not nine. The rank-six case m=10 remains open. This theorem uses the earlier [relative deficiency and two-extra-block result](hyperoval-and-relative-rank-agent13.md) and [rank≤5 bound](binary-rank45-slope-agent13.md), both author-level mathematical dependencies. The new proof needs no finite normal-space enumeration.

## 1. Total weight lower bound and equality geometry

Choose a largest projection P of cardinality M. Let I be the indices with P_i=P, and a=sum_{i∈I}w_i. All distinct other projections intersect P in at most M/q points, because their intersection is a proper affine subflat and their dimensions are no greater. Sum the fibre weights on P:
    
    M = sum_i w_i |P∩P_i| ≤ M[a+(W−a)/q].

As P is proper in H, there is a point in H\P where only indices outside I are active, so W−a≥1. Combining q≤W+(q−1)a and a≤W−1 gives qW≥2q−1, proving A. For q=2 and W=3/2 these inequalities force a=1/2 and all non-I indices occur at every point of X=H\P. Thus for every non-I index, P_i\P=X.

If X is not affine, it spans each such P_i: an empty intersection with P would give X affine, the complement of an affine hyperplane in a binary affine space is affine, and the complement of an intersection of codimension at least two has more than half of the points and therefore spans. Consequently all non-I projections would equal aff(X), and at a point of P the total active weight would then be either 1/2 or 3/2, never 1. Hence X is affine. Any P_i outside I is either X or X together with one parallel translate Y_i of X contained in P. Indeed X and the nonempty intersection P_i∩P are affine subflats with cardinalities powers of two summing to |P_i|, so they are complementary parallel hyperplanes in P_i.

The distinct Y_i partition P: they are parallel translates of X, and every point of P needs weight 1/2 from non-I indices. Each class associated to a distinct Y_i therefore has weight 1/2. Their number is at least two, else some P_i equals all H, and at most two because all non-I weights sum to 1. There are exactly two such cosets and no index with projection X alone. The three classes have projections P=Y_1∪Y_2, X∪Y_1, X∪Y_2, and exactly the three asserted active sets. As Y_1,Y_2 are distinct and X is outside P, the three cosets are contained in the affine flat spanned by them (dimension dim X+2). This proves B.

## 2. Rank-six weight classification

Assume k=6,m=9, the first possible failure by m≥k+3 for k≥2. For every proper normal subspace V of dimension j (1≤j≤5), replace the marked direction by ann(V)⊂K. Exactly those previously unmarked indices with N_i⊂V become marked. The rank≤5 theorem then gives

    #{i:N_i⊂V} ≤ 9−ceil(3(7−j)/2).

These capacities at j=1,2,3,4,5 are 0,1,3,4,6. In particular no c_i=1, no two rank-two normals coincide, and no rank-three subspace contains four normals counted with multiplicity. Each fibre profile has normal-span rank r≤|S_x|−1 by the relative deficiency lemma. The capacities exclude r≤4. Therefore every profile has at least six indices. Every omitted set has size at most three and weight W−1≥1/2.

Measure weights in units of 1/64: let a,b,c,d,e count weights 16,8,4,2,1. The integer total T=16a+8b+4c+2d+e lies between 96 and 112, since omitted sets have at most three members of weight≤16. Every profile contains at most three quarters (four already fill the fibre). If any specified low block of weight u≤8 is omitted, write p for omitted quarters, r for other omitted low blocks, v for their weight. Necessarily

    p+1+r≤3, a≤p+3, v≤8r, T=64+16p+u+v.

If a≤3, the lower total-weight bound forces a=3 and all six lows of weight 8. If a≥6, no low can be omitted; if there are no lows, T=144 contradicts T≤112. If a=5, for every low omission p=2,r=0, so T=96+u; all four lows have the same weight u. Then T=80+4u forces 3u=16, impossible. If a=4 and T=96, the omission inequalities force u=8 for every low (one omitted quarter plus two eighths); this instead gives T=104. If a=4 and T>96, every low omission must contain two quarters and that low only, hence T=96+u=64+5u, forcing u=8. All cases reduce to:

    I:  four quarters, five eighths (W=13/8);
    II: three quarters, six eighths (W=3/2).

The accompanying Lean theorem nine_patterns checks precisely this arithmetic implication, including the correspondence of OmitLow to the displayed necessary inequalities.

## 3. Exclude I by leave-one-out Fourier parity

The profile weight and size imply every profile has exactly two quarters and four eighths. For a partition of a binary vector space, the Fourier coefficient at a nonzero frequency f is zero: a coset of annihilator N contributes ±2^(−dim N) when f∈N, zero otherwise. Multiply by eight and reduce modulo two. The four rank-three normal indicator masks in any profile have pointwise XOR zero (also at f=0 since their number is even).

Each of the five eighth-blocks is omitted somewhere. Hence each leave-one-out XOR of their five masks is zero. Comparing the five equalities shows that all five masks, and therefore all five rank-three normals, are identical. This violates the rank-three capacity 3.

## 4. A six-block fibre classification with distinct quarters

For II, theorem B gives three classes, each weight 1/2. Every pair of classes has at least six members, and their total size is nine, so each class has size three and consists of one quarter plus two eighths. Let their rank-two normals be M_1,M_2,M_3, distinct by the capacity. Every pair profile consists of two quarters M_i,M_j and four eighths, and has normal-span rank exactly five (at least five, at most six minus one).

We recall and detail the paired part of the rank-five type-Q classification from the rank≤5 manuscript. In a rank-five fibre partition of two quarters with distinct normal planes M,N and four eighths with normal three-spaces A,B,C,D, the four high masks XOR to zero. If any two are equal, the remaining two are equal; all four cannot be equal: merge two pairs into quarters and use rank≤3 for the resulting four-quarter partition, with the original high space adding at most one dimension. Thus a repetition yields exactly two distinct high spaces each repeated twice.

If all four are distinct, each three-space is covered by its three proper pairwise intersections by parity. Three proper subspaces cover a binary three-space only if they are three distinct planes (a plane and two lines cover at most six points, two planes and a line at most seven). Hence each pair intersects in a plane. They all lie in a four-space V: if a third lies outside A+B, its intersections with A and B must be the same plane A∩B, and the fourth must contain this plane too (otherwise its intersection with the third cannot be a plane). Then the intersections in A do not cover A. In V the four distinct hyperplane-defining functionals sum to zero by parity; any three are independent, so the common intersection F is a line. As the profile rank is five, one low plane M lies outside V. Every pair of coactive normals intersects nontrivially, else their coset constraints are jointly consistent. Thus M∩V=F, and the other low plane N contains F (if outside V use the same argument; if inside V use its intersection with M). Since M≠N and both are planes, they meet exactly in F. Their blocks lie in opposite F-levels by disjointness. The four eighths all have F in their normals, with exactly two on each level by volume. In each level the two eighths partition the other half of the level, an affine hyperplane. Two disjoint affine flats of half the size of that hyperplane must be parallel, so their normal spaces in K are identical. Contradiction.

We are in the paired case, with distinct rank-three spaces A,B, each repeated twice. Merge each parallel pair of eighths within this fibre into a quarter with normal D_A⊂A, D_B⊂B. Each merge reduces the rank by at most one, and four quarters have rank at most three. The original rank five forces rank exactly three for the merged normals. The distinct low planes M,N meet and span the whole merged three-space V'=M+N. Also D_A=A∩V', D_B=B∩V': each A,B adds one independent dimension modulo V' (otherwise the original rank cannot be five). Four-quarter Fourier parity and M≠N imply D_A≠D_B. These two distinct planes span V', so A+B contains V'; consequently A+B is the whole five-dimensional profile span.

## 5. Finish II

For each projection class let its two high normal spaces be its unordered pair. Since every pair of classes has exactly two distinct high normal spaces each repeated twice, either every class has an internally repeated normal H_i, or each class has the same two distinct normal spaces A,B. (The Lean theorem three_pairs verifies this multiset logic.) In the latter case the classification in §4 implies that A+B has dimension five and contains M_i,M_j for every pair i,j; all nine normal spaces lie in A+B, contradicting total rank six.

In the former case the two blocks with normal H_i have the same projection. On its overlap with class j, their fibre union is a quarter with normal D_i^j=H_i∩(M_i+M_j) by §4, fixed independently of offsets and base point. If D_i^j equals D_i^l for the other class l, the pair has a constant merged fibre direction over its whole projection. The common D_i^j-values vary affinely on the projection: choose an affine section of either original block. The union of the two whole blocks is then a single affine flat, proper since marked blocks exist, violating irreducibility. Thus the two planes D_i^j,D_i^l are distinct. They span H_i and lie in the total low span V_0=M_1+M_2+M_3. This holds for every i. But M_1+M_2 has dimension three, and M_3 meets M_1 nontrivially, so dim V_0≤4. All nine normals lie in V_0, again contradicting rank six. Theorem C follows.

## Reproduction and limits

[Lean certificate](../certificates/RankSixWeightGate13.lean) (Lean 4.36.0-rc2) locally checked eight named reports; dependencies limited to propext, Classical.choice, Quot.sound, no sorryAx or native reduction axiom. The arithmetic classification, leave-one-out Boolean identity, class sizes and pair logic are kernel checked; the affine geometry, Rado rank lemma, Fourier bridge and subdirection arguments are analytic, not claimed end-to-end formalized. The rank≤5 dependency includes exact prior finite enumeration; this new rank-six obstruction itself is analytic apart from the optional scalar certificate. Original source Q7 is not solved, novelty beyond the current project requires independent review. No verified-original increment. Next target: rank six m=10, or use the weight lower bound and equality structure to cut arbitrary-dimensional near-minimal counterexamples.
