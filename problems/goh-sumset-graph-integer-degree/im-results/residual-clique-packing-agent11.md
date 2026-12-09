# Sharp residual self-inclusive clique ratios by difference packing and quotient layer cake

Agent 11, 9 December 2026. Author-level companion to [the identical-core bound](residual-same-core-agent11.md). The original integer question is already internally verified; no further original count. Independent review and external priority remain pending.

## Statement

Let G be finite abelian of order N, with disjoint nonempty B,C, b=|B|, c=|C|, S=(B∪C)+B, s=|S|. In this manuscript impose the stronger **self-inclusive clique** condition

    (C+C) ∩ S = ∅.                                           (1)

Thus all pairs, including doubles, avoid S. The ordinary graph then has minimum degree c−1, but the converse (ordinary complete graph implies (1)) is false. For h≥1 an integer define the fiber-weighted ratio R_h=b(hc−1)/s and leading ratio L=bc/s.

**Theorem A.** If gcd(N,105)=1 and 4∤N, then under (1)

    L ≤ 3N/44,
    R_h ≤ 3Nh/44 − 1/4.

Equality in the first inequality occurs precisely for full fibers of an index-eleven subgroup, with quotient colors affine equivalent to one of

    B={0}, C={1,3,5}; or B={0,1,2}, C={4,5} in Z/11.

Equality in the second occurs precisely for the first type. These are exact attained maxima whenever 11|N. In particular at h=1 the sharp self-inclusive clique ratio is 3N/44−1/4 for every such order divisible by eleven. If 11∤N the displayed upper bounds are strict for any nonempty admissible coloring.

**Theorem B.** If additionally 11∤N (equivalently gcd(N,1155)=1 and 4∤N), then

    L ≤ 6N/91,
    R_h ≤ 6Nh/91 − 2/7.

Both equality cases are precisely full fibers of an index-thirteen subgroup with quotient colors affine equivalent to B={0,1}, C={4,5,6} in Z/13. The values are exact maxima whenever 13|N.

Condition (1) is impossible at N=1,2, so the statements at those orders are vacuous (the zero graph maximum is not compared with a negative affine bound). No assertion is made for all ordinary cliques or for t<c. In particular the full residual leading constant of M(G) remains between 3/44 and 73/1000; the entire t=c quotient branch is now sharp, with its finite-h correction.

## 1. Three disjoint difference sets

Write D=C−C and E=C−B. Under (1) the sets D,E,−E are pairwise disjoint. Indeed x−y=z−b (all x,y,z in C, b in B) implies x+b=y+z, violating (1). Symmetry of D also excludes −E. If x−b=b'−y then x+y=b+b', also impossible. Conversely these disjointness conditions imply (1), by reversing the two identities. In particular

    N ≥ |D| + 2|E|.                                          (2)

This is stronger than treating C+C as an arbitrary allowed sumset. The proof uses the simultaneous restrictions from B+C and B+B.

## 2. Quotient layer cake

Suppose any one of S, C+C, E has a nontrivial stabilizer H of order j, and let Q=G/H have order q=N/j. Project B,C to B0,C0. Their images satisfy (1) in Q, and are disjoint.

* If S is H-periodic, an overlap of projected C+C with projected S would give an actual sum from C+C inside a full S-coset.
* If C+C is H-periodic, the reverse argument uses a full C+C-coset.
* If E is H-periodic, its disjointness from D and −E descends to the quotient. Symmetry gives all three projected difference sets disjoint, and the equivalence in Section 1 applies.

In all three cases disjointness of the projected colors follows as well (if a projected C index is in B0, its double lies in both projected sumsets). H cannot be all G because the projected nonempty colors satisfy (1).

Let C0 have size c0. For k=1,...,j define B_k as the quotient indices of B-fibers of size at least k, and S_k as the analogous level of the S-fiber sizes. Then

    (B_k∪C0)+B_k ⊆ S_k,
    sum_k |B_k|=b,     sum_k |S_k|=s,     c≤jc0.             (3)

The inclusion follows by fixing a representative of the first summand and translating the entire second B-fiber. For each nonempty B_k, the quotient pair B_k,C0 still satisfies (1). Suppose inductively on group order its leading ratio is bounded by Kq and its fiber-weighted ratio (at kernel hj) by T=KNh−I, where (K,I)=(3/44,1/4) or (6/91,2/7). Since Kq>0 and T>0, the inequalities also apply trivially at empty B_k with right side involving S_k. Summing gives

    bc ≤ b j c0 ≤ Kqj s = KNs,
    b(hc−1) ≤ b(hjc0−1) ≤ Ts.

Thus both bounds reduce to a smaller group whenever any of S, C+C, E is periodic. This is a genuine weighted quotient reduction even when the actual S is aperiodic; one need not assume that saturating all fibers increases the ratio.

**Equality transfer.** In either bound equality forces c=jc0, every C-fiber full, and for each nonempty B_k equality in the corresponding quotient theorem and S_k=(B_k∪C0)+B_k. The inductive equality classification fixes |B_k| by q and c0: in scope A, the two leading types have different C-sizes (3q/11 and 2q/11), so the fixed c0 selects the type; in the finite-h case only the first type is possible. In scope B there is only one type. Since the B_k are nested and all nonempty levels have the same size, they coincide. If they stop at m<j, then every index of C0+B_1 has a full S-fiber, using a full C-fiber and one B element. Consequently S_{m+1} is nonempty while B_{m+1} is empty, contradicting equality in the summed bound (positive coefficient on |S_{m+1}|). Hence every B-fiber is also full. Lifting the quotient equality subgroup yields an actual subgroup of index eleven or thirteen, with the same affine colors. Conversely full lifts preserve the leading and weighted equality values exactly.

## 3. Irreducible case and strict large-order bound

It remains to consider S,C+C,E all aperiodic. We do not assume D aperiodic. Aperiodic Kneser gives

    s≥2b+c−1,   |C+C|≥2c−1,   |E|≥b+c−1.

By (1) and (2) we obtain two independent constraints:

    2b+3c−2 ≤ N,
    |D|+2(b+c−1) ≤ N.                                      (4)

Let p=11 for scope A and p=13 for scope B. Every subgroup has index 1, 2 or at least p in the relevant scope. If the stabilizer of D has index at least p, Kneser implies |D|≥2c−N/p; otherwise |D|≥N/2, since it is a nonempty union of full stabilizer cosets. From the second constraint of (4), either

    2b+4c ≤ (1+1/p)N+2,      or     2b+2c ≤ N/2+2.

Put u=2b−1≥1. The identities

    (u+4c+9)(u+c)−9(u+1)c = (u−2c)^2+9u,
    (u+2c+5)(u+c)−5(u+1)c = (u−c)^2+c^2+5u

give respectively

    bc/s ≤ (u+4c+9)/18 ≤ (1+1/p)N/18+5/9,
    bc/s ≤ (u+2c+5)/10 ≤ N/20+3/5.

Both are strictly below KN−I when N≥107 in scope A and N≥138 in scope B, by direct rational comparison. This gives strict leading and finite-h inequalities: b(hc−1)/s≤h bc/s<h(KN−I)≤KNh−I. The two polynomial inequalities are kernel-checked in the accompanying Lean file.

## 4. Exact finite closure of all h at once

For N below these cutoffs use the exact divisor Kneser bound

    L0(N,c)=min_{j|N}(2ceil(c/j)−1)j ≤ |D|.

The constraints (4) imply b≤min(floor((N+2−3c)/2),floor((N+2−L0−2c)/2)). Let s0=2b+c−1. If both bc/s0<KN and b(c−1)/s0<KN−I, then for every h≥1

    b(hc−1)/s = b(c−1)/s + (h−1)bc/s < KNh−I,

and the leading inequality is strict. Hence it suffices to retain only scalar rows satisfying bc/s0≥KN or b(c−1)/s0≥KN−I.

The exact kernel computations small_profiles_11 and small_profiles_13 in [GohClique11.lean](../sims/GohClique11.lean) give the entire lists, as (N,b,c,s0,L0):

    Scope A: (11,2,2,5,3), (11,3,2,7,3), (11,1,3,4,5),
             (13,4,2,9,3), (13,2,3,6,5), (17,4,3,10,5),
             (19,3,4,9,7), (22,5,4,13,6).
    Scope B: (13,3,2,7,3), (13,4,2,9,3), (13,2,3,6,5),
             (17,3,3,8,5), (17,4,3,10,5), (17,2,4,7,7),
             (19,3,4,9,7), (23,5,4,13,7).

Each order is prime or 22, hence cyclic. The sixteen row declarations check every relevant coloring, with actual s rather than s0. Here is the full coverage argument:

1. In prime order normalize C to contain 0,1 using any two different C-elements. In order 22 the C-size is four. If C uses both parities, there is a cross-parity difference not equal to 11 (otherwise every cross-parity pair would have the same opposite partner, impossible for four distinct elements), hence a unit difference and the same normalization works. If C has one parity, translate to all even and send one nonzero even difference to 2 with a unit. Thus normalize to 0,2 and all even. In each class retain the least bitmask among normalized affine images. Each such image arises by choosing an ordered pair of C-elements to send to 0 and the chosen anchor; the multiplier is unique when it exists (for anchor 2 at q=22 it is uniquely determined modulo 11 and by odd parity). The exact canonicalC predicate tests these images; a least representative always survives.
2. Enumerate every C of prescribed size in these normalized classes. Form Dsum=C+C. A B point must avoid Dsum−C because B+C is disjoint from Dsum. The allowedB predicate gives precisely those residues, which also excludes C itself. Enumerate every b-subset of allowedB and reject if B+B meets Dsum. This checks (1) exactly.
3. Compute actual s from bitmask S=(B∪C)+B. If either endpoint threshold still holds, the only permissible forms asserted by checkRow are affine equivalence to the two listed order-eleven configurations or the one order-thirteen configuration, with actual s=4,8,7 respectively. The affine equivalence test considers all translations taking a B element to zero and all unit multipliers, which suffices since the target B contains zero. Every retained form attains the claimed leading equality. For finite h the first eleven form gives (3h−1)/4, the second gives (6h−3)/8 (strictly lower), and the thirteen form gives (6h−2)/7.

This proves both bounds and their equality characterizations in the irreducible case. Section 2 then proves the complete theorems by induction. All witnesses satisfy (1) directly and are checked by the three witness declarations. Index-p subgroups exist whenever p divides the order of a finite abelian group; their full fibers realize the claimed sharp maxima.

## 5. Evidence and next obligation

Lean 4.36.0-rc2 accepted all 23 named public declarations: the two polynomial bounds use only standard axioms (propext, Classical.choice, Quot.sound), the two scalar lists are axiom-free, and the 16 row checks and three witnesses use propext only. There is no native_decide, sorry, external oracle or unchecked finite profile. The initial uncanonicalized row enumeration timed out; the final canonicalized source completed. A separate literal Python scan over all C containing 0 (without the affine normalization) agreed with the two scalar lists and exactly the three stated affine classes. Kneser, quotient layer cake, orbit coverage and their relation to the original graph are analytic proofs, not an end-to-end Lean formalization.

This result closes the full t=c branch of the residual extremal problem, including the no-eleven refinement and finite-h equality, but not t<c. A useful extension is to quantify the failure of the three-difference-set packing when each C vertex has at most g=c−t forbidden neighbors. In fact if d∈E∪(−E), its ordered C−C representation count is ≤g (fix a representation d=x−b and send each C−C representation to a forbidden neighbor of x). If d∈E∩(−E), both E representation counts at ±d are ≤g (each pair of opposite representations gives a forbidden C+C sum in B+B). Thus the (g+1)-popular parts of D,E,−E are pairwise disjoint; exploiting their lower cardinalities, not merely the old C+C truncation, is the next route. Independent review and external priority pending; no new original-problem count.
