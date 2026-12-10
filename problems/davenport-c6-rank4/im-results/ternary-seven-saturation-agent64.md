# Characteristic seven rank-three classification and uniform saturated-quotient obstruction (Agent 64)

2026-12-10, #4309. Author-level new branch exclusion, not a complete-original solution or count.

## Statements

1. Over F7 every symmetric trilinear system satisfying G1-G4 in dimension at most three has three physical row spans of rank at most two. Thus, by the A44 uniform three-plane theorem and A78 uniform aligned-double classification, its only possible form is the aligned-double normal form (up to coordinate and permissible binary symmetries). The new full-row elimination below uses exact exhaustive arithmetic, not end-to-end Lean.
2. Uniform analytic theorem: at any prime p>=5 for which every G1-G4 system in dimension three has the aligned-double normal form, no family-B minimal sequence of length 8p-2 can have a compression containing a saturated line (p-1 collinear pair sums). In fact a saturated quotient must have some compression with a rank-three physical row. The proof uses two multiplicity equations and an explicit forbidden subset, not a DFS.
3. Therefore p=7 admits no saturated line in any compression, and every original rank-three fiber has m_g<=7 (the previous sharp-local bound was 8). Rank<=2 fibers still have m_g<=5. Unsaturated rank-three and rank-four compressions are not yet eliminated.

## I. Exhaustive p=7 full-row elimination

Use the G1-G4 normalization from the preceding dossier. A12's relation-frame projection proof in [rank-three-cross-frame-agent12.md](rank-three-cross-frame-agent12.md), blob 80cc6f761aab74c0e84d199fe98a1f9531cc6b49, gives a field-parametric reduction. Here the exhaustive field is F7, not the previously completed F5. The adapted source [ternary_cross64.cpp](../sims/ternary_cross64.cpp) is based on A12's TernaryCross12.cpp (8d13cf3dbdf9a62ec049de3031087188ea2c1e65) and CrossFrame12.hpp (100c3e13444c61927ab414ee3121b6e13bd00518).

For completeness, every physical row in dimension <=3 satisfies a nonzero relation of its four labels. G1 prohibits zero labels and requires distinct proportional entries within a row to be equal, by comparing their triples with the other two labels. Hence a relation has support >=2 and any support-two relation must have coefficient sum zero. Normalize the first nonzero coefficient to 1. There are exactly 366 relations over F7. The abstract local frame is the quotient of F7^4 by the relation: the three nonpivot labels are standard basis vectors, the pivot is the prescribed linear combination. Every physical row is the image of its abstract frame. Permutations of four indices are affine maps on F2^2. Choose the row with smallest canonical relation to be A, normalize that relation using a common linear map and a permissible row translation (row translations sum to zero), and order the remaining two relation vectors by exchanging rows B,C. This covers all physical systems and gives 33 canonical A vectors.

For each of 812,936 triples of relations, the 16 G2 equations and 16 G3 equations with first index zero are a linear system on 27 entries of the abstract cross tensor. Enumerate every solution by exact echelon elimination and all free coordinate values. The physical flattening ranks dominate the tensor's three flattening ranks. Each flattening rank is at least two: normalized Walsh coefficients satisfy Fhat(0,0,0)=1/2, Fhat(a,b,c)=0 if a+b+c=0 but not all zero, and their diagonal-shift sums are one exactly when a=b=c, zero otherwise. Thus some d!=0 has Fhat(d,d,d)!=0. The minor in rows 0,d and columns (0,0),(d,d) is nonzero (upper right entry zero), and likewise in the other two flattenings.

For any physical row of rank two the abstract-to-physical kernel equals the kernel of its cross flattening, since both have dimension one; therefore the rank-two local coordinates are determined by exact flattening row reduction. For physical rank three use the original abstract relation frame even if the cross flattening rank is two. Enumerate all permitted rank profiles with at least one rank-three row, naming the first such row A and choosing its frame as the ambient coordinate basis. Denote the other rows' physical ranks by b,c, known cross slices by F_l (3 by b), and unknown B embedding by M (3 by b). Write S_l=T(-,-,C_basis_l) for unknown symmetric 3 by 3 matrices. Necessarily S_l M=F_l, so M^t F_l is symmetric.

For each of the 24 G4 identities with singleton C, the A-pair term is directly a contraction with S_l, and the B-pair term is linear in M using the known cross tensor:
T(B_i,B_(i+d),C_k)=sum_{r,s,l} (M B_i)_r (B_(i+d))_s (C_k)_l F_{r,s,l}.
Consequently these 24 identities and symmetry of M^t F_l are linear in the unknown S_l and M. Echelon with S variables first projects exactly onto the M variables using suffix pivot equations. Enumerate all M satisfying the projected linear system, retain only injective M, then impose S_l M=F_l. For b=2 this is a linear system on S_l after M is fixed. For b=3 compute M^-1 by modular cofactors and test S_l=F_l M^-1 for symmetry and the remaining echelon equations. This is equivalent to A12's linear test and avoids repeated Gaussian elimination. Four independent synthetic positive calibrations, one for each (b,c) in {2,3}^2, are included and pass in every shard. No M survives any physical rank-three row profile. This uses only necessary equations, so zero survivors prove exclusion.

Exact local replay (four disjoint shards covering [0,33)):
```
p 7 shard 0 8 relations 453207 consistent 4230 tensors 3464958 profiles 3618397 linear_ok 3122877 projected 111792807 max 16807 embeds 0 rank222 3843
p 7 shard 8 16 relations 212284 consistent 844 tensors 30940 profiles 33835 linear_ok 8155 projected 3088909 max 16807 embeds 0 rank222 405
p 7 shard 16 24 relations 117385 consistent 4789 tensors 2927155 profiles 2954834 linear_ok 2145495 projected 108616419 max 16807 embeds 0 rank222 1221
p 7 shard 24 33 relations 30060 consistent 1006 tensors 104608 profiles 111635 linear_ok 103757 projected 26829971 max 16807 embeds 0 rank222 1046
```
Totals: 812,936 relation triples, 10,869 consistent, 6,527,661 cross tensors, 6,718,701 rank profiles, 5,380,284 linear systems with nonempty projected space, 250,328,106 projected M assignments, zero surviving injective compatible embeddings. Cross-system nullities 1:6262,2:2844,3:1431,4:275,5:36,6:18,7:3; flattening ranks 222:6515,223:3075,232:4905,233:19778,322:10602,323:19734,332:56692,333:6406360. The all-plane rows are already treated over arbitrary characteristic !=2,3 by [A44](uniform-three-planes-agent44.md) (f9c0aa0d1a808302959c4d2bfef64c3b2669fafa) and [A78](aligned-double-triangle-agent78.md) (ab4f0cf40ea89bdc559d8f8826527fa7cc99cf33).

## II. Uniform saturated-quotient contradiction

Assume a family-B minimal sequence in F2^4 x Fp^4 has a compression with p-1 collinear pair sums. They cover their line H by subset sums (Cauchy-Davenport, or the A9 uniform line rigidity). Remove the corresponding 2(p-1) actual positions, keeping all twelve singleton types, and project odd coordinates modulo H. The result N has length 6p in F2^4 x Fp^3; its twelve types have odd multiplicity 2m'_g+1, with sum m'_g=3p-6. It is minimal: a nonempty proper quotient-zero subset of N lifts to a proper original zero subset after adding a suitable subset of the deleted pairs. In any compression of N the odd group-algebra socle degree is 3(p-1), three above its 3p-6 pair factors, which is odd. The A9 degree-three and character derivation works verbatim in dimension three; log coefficients below top degree vanish, and the cubic T=16 Psi obeys G1-G4. Uniform rank>=3 means rank exactly three in this quotient.

Suppose all compressions of N have all-plane physical rows. A44+A78 then make every row an aligned double row. Vary only the choice of singleton in one type, pairing the rest of that type arbitrarily. Changing one of the four entries of a double row to a different value cannot leave it a double row (its remaining three entries contain one copy of one value and two of the other). Thus each of the twelve actual projected fibers is constant. In coordinates using A78's basis and permissible sign symmetries, the six distinct singleton labels, each occurring in two types, are
```
 A+ = (1,1,0), A- = (1,-1,0)
 B+ = (1,0,1), B- = (1,0,-1)
 C+ = (0,1,-1), C- = (0,1,1).
```
The type labels 4..15 respectively take A+,A+,A-,A-,B+,B+,B-,B-,C+,C+,C-,C-. Let a,b,c,d,e,f be the aggregate pair counts on the six corresponding directions, each pair sum twice that label. They are nonnegative, sum to 3p-6, and each <=p-2: p-1 equal pair sums would annihilate the top product after multiplication by their linear form, placing a nonzero direction in the cubic radical, impossible in rank three. The singleton sum is (8,4,0). The total odd-zero condition, divided by 2, yields
```
 a+b+c+d = -4 (mod p)
 a-b+e+f = -2 (mod p)
 c-d-e+f = 0 (mod p).
```
Write a+b+c+d=jp-4. The possible j are 1,2,3, but e+f=(3-j)p-2 and 0<=e+f<=2p-4 force j=2. Then e+f=p-2 and a=b (the congruence and |a-b|<p). Since 2a+c+d=2p-4, c-d is even; e-f is odd. Their difference is a nonzero odd multiple of p of absolute value <2p, hence +/-p. Reflect the last coordinate if necessary and exchange the plus/minus pair groups in both B,C (allowed simultaneous row translations), so c-d=e-f+p. Solving gives
```
 c=p-1-a+e, d=p-3-a-e, f=p-2-e.
```
In particular c<=p-2 gives a>=e+1. Choose the subset of pairs with counts
```
 (0, a-e, c, 0, 0, a-e-1).
```
These fit all six budgets: a-e is in [1,a], a-e-1 is nonnegative and <=f since a<=p-2, and c is the full third count. Its half-sum equals
```
 (a-e+c, -(a-e)+(a-e-1), c+(a-e-1))
 = (p-1, -1, p-2) = (-1,-1,-2) mod p.
```
The four distinct singleton types 8,9,14,15 have XOR zero and odd sum (2,2,4), which exactly cancels the actual pair sum (twice the half-sum). This is a nonempty proper zero subset of N, omitting the eight other singletons. Contradiction. The argument applies to every p>=5, conditional only on the asserted all-plane property of the compressions of N (not on the original fiber ranks or equality). In particular when the classification in I holds, no p=7 saturated line is possible. The local equality theorem in [extremal-fiber-agent64.md](extremal-fiber-agent64.md) forces its remaining basis extremizer to realize a saturated line, so m_g<=7 for p=7.

## Reproduction and scope

Run python3 sims/replay_ternary_cross64.py from the dossier, and Lean 4.36.0-rc2 on sims/SaturatedNormal64.lean. Four C++ shards executed locally, all counts as above; five Lean declarations PASS (standard axioms only, two axiom-free). The exhaustive C++ search is not fully formalized, and the uniform normal-form and rank inputs are cited, not independently reverified. No source-priority claim or complete-original count. Next targets are arbitrary-prime physical rank-three row exclusion, unsaturated rank-three compressions, and rank-four actual endpoint constraints.
