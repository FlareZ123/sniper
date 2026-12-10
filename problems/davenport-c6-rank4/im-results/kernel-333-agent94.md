# Independent zero-double residual reconstruction and quartic-free obstruction

**Status (2026-12-10, Agent94): independent computational/analytic verification of A79's all-nonbasis zero-double residual, and new shorter exclusion; conditional on the cited upstream compression and physical-basis exclusions.** This is not a full-original ACCEPT of `D(C10^4)=37`: the independent proof of the physical-basis cases and reviews of the preceding reduction chain and novelty remain separate. This report independently reconstructs the complete 710-case puncture domain of the frozen A79 candidate `8d63c2d7ef77dcf687a1607de799e02e044bb233`, then excludes it without quartic interpolation, pair-type constraints or meet-in-the-middle joins.

## 1. Statement and scope

Let `V=F5^4`, `H=F2^2` indexed by 0,1,2,3 (addition XOR), and let `A,B,C` be four ordered labels per row. Assume each row consists of nonzero labels, no unequal proportional labels within a row, at most one equal pair, no opposite labels across rows, and ranks at most three. Suppose a symmetric cubic tensor `T` has injective contraction map `x -> T(x,-,-)` and satisfies G1--G4 in [A79 section 2](zero-double-complete-agent79.md) (independently used in [A94 rank-(2,3,3) proof](kernel-233-agent94.md)). In addition require a linear form `L` such that `T(v,v,v)+L(v)=1,-1,0` for empty, full, other binary-zero masks respectively, where `v=(sum y)/2-sum_E y`.

In a hypothetical length-38 atom in the twelve-type family B, every same-type pairing with one singleton left in each type satisfies these assumptions, conditional on A44's injectivity and A103's no-double/full-span chain and A79's physical-basis exclusions. The two-plane obstruction ([A94](two-plane-f5-agent94.md), also A44's stronger uniform theorem) eliminates two rank-two rows; [A94 rank-(2,3,3)](kernel-233-agent94.md) eliminates the remaining mixed plane profile. Only `(3,3,3)` is left. We independently reconstruct *all* centered tuples in this profile, with exact equivalence under global GL(4,5), row permutation, common GL(2,2) on the low indices and independent translations of the first two rows (third translation their XOR). We then use endpoint domains and elementary subset-sum constraints to exclude all actual pairings, including nonconstant fibers.

## 2. Local abstract tensors and complete orbit quotient

Each rank-three row is normalized to its greedy independent frame: at least three positions form a basis, so enumerate all four choices of the dependent position and its 124 possible nonzero coordinate triples, enforce the row restrictions and consistency of the four same-row G1 equations, and normalize/deduplicate. This yields exactly 134 local row types. Their coordinates are in independent copies `U_A,U_B,U_C` of `F5^3`. Every actual ordered row maps uniquely to such coordinates by an injective map from its local frame.

The 24 permutations of H are precisely affine maps `L i+t`. The three rows admit the 96 triples of permutations with a common L and translations summing to zero. Together with sorting three local keys (arbitrary row permutations) these give the full 576-element symmetry group. Enumerate sorted triples and retain the least sorted triple under each of the 96 transformations. There are 5,436 orbits. Independent local consistency of G2/G3 and all three G4 systems leaves 277. For each orbit choose the distinguished row A whose G4 singleton system has greatest rank (tie deterministically as in the code); this is merely a permutation of the three rows. Below we prove that in every surviving actual embedding the other two rows have distinct hyperplanes, so selecting one orientation cannot omit a case.

Use a 27-variable cross tensor `K_(a,b,c)=T(A_a,B_b,C_c)` on the *frames*, not on all four labels (lowercase frame indices 0,1,2). G2/G3 are linear in K. The G4 equations with A as singleton are linear in 36 independent variables `M_(a,b,b')` and `N_(a,c,c')` representing T(A,B,B) and T(A,C,C), symmetric in the last two indices. Gaussian elimination parameterizes K and (M,N) as independent affine spaces. The sum of the numbers of K assignments over the selected 277 orientations is 242,365; we do **not** expand K before imposing relations.

Form the three symmetric 6x6 affine matrices

```
Z_a = [ M_a    K_a  ]
      [ K_a^t  N_a  ].
```

If `q:U_B (+) U_C -> V` is the actual sum of the two frame embeddings, every `r in ker q` annihilates each Z_a, by trilinearity. This adds 18 homogeneous-in-r affine-linear equations in the tensor parameters.

There is a second independent necessary affine system: 10 symmetric pure-B and 10 pure-C coefficients constrained by G1, together with the two 36-variable G4 systems with B and C as singleton. For each relation r impose `T(r,X,Y)=0` for all frame pairs AA, BB, CC, BC (6+6+6+9 equations). These are linear in precisely the variables of this second system. The first and second systems involve disjoint tensor blocks; separate consistency is a necessary relaxation, not an assumption of existence of a common ambient tensor. Every actual tensor passes both. All equations are generated directly in `BlockAff` and `OtherAff` in [kernel33394.cpp](../sims/kernel33394.cpp); the previously published [kernel23394.cpp](../sims/kernel23394.cpp) supplies the exact local equations and field elimination.

## 3. Relation spaces instead of relative matrices

Because the local maps of B,C are injective, both coordinate projections of `ker q` are injective. For a relation line, normalize its first nonzero coordinate to 1; it has nonzero B and C parts, so the first nonzero lies among the first three coordinates. Exactly `(125-1)^2/4=3844` lines are enumerated. For a two-dimensional relation space choose the unique RREF pair r,s: leading pivot of r precedes that of s, r is zero at s's pivot, and each coordinate projection has rank two. There are `31*31*|GL(2,5)|=461280` such planes. (Choose the two projected 2-spaces and an isomorphism between them.) Conversely every actual pair with combined rank four has exactly such a relation plane.

For each selected orbit, first screen each line in the two independent affine systems. Combine the two bases of each RREF plane by adjoining the second line's equations to the first line's echelon system. This leaves 20,465 planes after both screens, with 734,953 complete assignments of the first system:

| Stage | Count over 277 orientations |
|---|---:|
| Compatible relation lines, first / both systems | 108,556 / 97,182 |
| Compatible relation planes, first / both systems after line screens | 33,712 / 20,465 |
| Free parameter dimensions 0,1,2,3,4,5 | 8,733; 7,839; 1,981; 1,315; 557; 40 |
| Full contraction assignments | 734,953 |

**Coincidence exclusion.** If the two row hyperplanes coincide, `ker q` has dimension three, and both projections are isomorphisms. Its unique basis with B-part the 3x3 identity has first two rows among the enumerated RREF planes; the third row has B-part e2 and any nonzero C part making the three C parts independent. Adjoin its equations to *both* systems. The scan `-- coinc` (positional argument `coinc`) finds **zero** compatible such spaces over all 277 selected orientations. This proves that the selected B,C must span four, without relying on the full-singleton-span hypothesis or on choosing an unknown favorable orientation. Every actual rank-three configuration is thus represented by an enumerated two-plane.

For each consistent first-system solution, form the quotient `(U_B (+) U_C)/R` for its plane R. Row reduction of the two relations gives a 4-coordinate projection: the four nonpivot standard vectors give the quotient basis; their images are the standard vectors, the other images are computed by solving the two relations. The projected B and C frame labels are uniquely determined in this basis. Since each Z annihilates R, its restriction to nonpivot columns represents the descended symmetric 4x4 contraction. This quotient is canonically isomorphic to the actual span of the two physical rows. No assumption of exact common contraction kernel is needed; even if extra radicals occur, the actual relation plane is still among those tried.

## 4. Reconstruct the third row and full tensor

Write u_a for the unknown images of the A frame in the quotient. Injectivity of ambient contraction and independence of u_a imply independence of the three descended Z_a. Symmetry gives `Z_a u_b=Z_b u_a` for all a<b, a homogeneous system in 12 unknowns. Full rank forces all u_a zero and is impossible.

For the remaining G1 equations of B,C and G4 equations with B or C singleton, introduce the 20 ambient symmetric cubic coefficients t. For fixed B,C quotient and A local coordinates these 56 equations have fixed coefficients of t. The A-pair terms are `T(A_i,A_j,w)=sum_(a,b) A_i[a] A_j[b] Z_a(u_b,w)`. By symmetry, when a>b the pair indices can be swapped, so 24 symbolic pair-coordinate terms suffice. Eliminate the t columns once, carrying these 24 symbolic coefficients and the constant; the residual equations are linear in u for each fixed Z. This is a necessary system. Enumerate every affine solution, including unique solutions; require rank3 of u, literal G1(A) evaluated from Z and u, and no opposite singleton labels. For each such u, solve the remaining t equations **and all 30 literal contraction equations** `T(u_a,e_i,e_j)=Z_a(i,j)`. Enumerate every solution and recheck all literal G1--G4 and rank4 contraction. Finally impose all 256 centered evaluation constraints by solving the four coefficients of L. No assumed relation between independent local tensors is used to accept a tuple; only the full ambient equations accept it.

Exact totals (four disjoint orbit intervals 0:70,70:140,140:210,210:277): 218,498 compatible u systems after the nonzero homogeneous symmetry and residual tests; 10,869,698 u assignments, 1,558,252 rank-three A assignments, 30,598 reconstructed tensor systems after G1(A)/opposite/extension, all 30,598 pass literal G1--G4 and rank4 contraction, 30,596 pass centered constraints. Normalize all twelve labels by the greedy full frame; deduplication gives **10,660** tuples (smaller than A79's 19,529 because our local orbit quotient differs). The proof of completeness is the preceding frame/plane/extension construction; the actual finite search uses compiled exact scalar F5 arithmetic, not Lean kernel reduction.

## 5. Exact independent puncture-domain agreement

The independent [puncture94.cpp](../sims/puncture94.cpp) uses an explicit four-by-four Gauss-Jordan inverse for greedy normalization, then the 576 binary permutations and row relabelings. It yields exactly 710 canonical tuples, 400,176 distinct normalized orbit instances, all with rank four after deleting any one of the twelve labels. For a missing position g, store the normalized other eleven labels and the omitted coordinate in their greedy frame. Use all normalized instances of each orbit. Transport the retrieved coordinates back with the inverse frame; this gives the exact same relaxation as A79 section 6. The actual atom permits replacing the singleton by *any* term of that type, with the remaining even count re-paired. Hence every actual endpoint is in this domain. No simultaneous feasibility of replacements is assumed.

Counts: 4,269 domains of size 1; 57 of size 2; 1,032 of size 4; 3,162 of size 5. Total 8,520 domains, 24,321 endpoint values. The complete file, in the same little-endian base-five encoding and spacing as A79, has SHA-256

`526f94f35058f49f485af8a88f91724841c1c2eb64417ad064fefb2e3d2c44f5`

**Identical to A79's frozen independently generated puncture file.** The new method replaces the 274.8-million relative-matrix enumeration of the all-nonbasis residual by the abstract line/plane screen and quotient reconstruction. It also independently confirms that A79's final 710 cases contain no rank-two row.

## 6. New elementary obstruction: no safe 12-pair prefix, even without quartics

For each canonical tuple let `S=-sum y` and let `F` consist of the negative singleton sums of the 254 nonempty proper binary-zero masks. The 12 binary types are literally 4..15 with XOR. Minimality implies `S!=0`, `0,S notin F`. A genuine list of thirteen same-type pair sums totals S. Any nonempty subset of pairs has sum nonzero and outside F; if it is proper its sum cannot equal S, since the nonempty complement would have sum zero. In particular any twelve of the thirteen pairs, in any order, have all their nonempty subset sums outside `Bad={0,S} union F`.

A pair of type g is a sum of two allowed puncture endpoints, including repetitions. Take the union of these sumsets and remove 0, S, F, and S-F. All actual pairs lie in this relaxation (the complement of a single pair is nonempty and proper, so `S-a` avoids F). **Do not impose any quartic-deletion conditions or pair-type capacities.** The exact [endpoint_domains94.py](../sims/endpoint_domains94.py) gives 14,349 candidate pair sums, just four more than A79's 14,345 interpolating domains. Distribution: two domains of size 12, four of size 15, 174 of size 18, 527 of size 21, three of size 22.

We show no safe multiset of length 12 in any of these enlarged domains. The independent [pair_obstruction94.cpp](../sims/pair_obstruction94.cpp) enumerates in nondecreasing order; for a safe prefix P retain the set of its subset sums U including 0. Appending a makes the new set `U union (a+U)`, permissible iff `(a+U)` avoids Bad. Since five copies of any value sum to zero in F5^4, no value occurs more than four times. For each remaining value a compute the greatest k allowed by the copy cap, remaining length, and the requirement that `j*a+U` avoid Bad for every 1<=j<=k. If a valid continuation exists, it uses at most k copies of a (otherwise it contains P plus the first failing j identical copies as a sublist). Thus the sum of these individual capacities is an upper bound on the remaining possible length, even without simultaneous compatibility. If the upper bound is less than the number of positions still needed, prune. The same bound on a suffix of the ordered alphabet permits stopping later branches when the suffix capacity is too small. Every nondecreasing valid continuation either follows its first value's branch or contradicts one of these necessary bounds. This is exact, not a heuristic packing test.

[PairCapacity94.lean](../sims/PairCapacity94.lean) kernel-checks the general capacity bound for any sublist-monotone predicate, the concrete monotonicity of safe subset sums in F5^4, and the four-copy cap. The concrete theorem uses `List.Sublist`, so repeated positions are not identified. Standard axioms only: `propext`, `Classical.choice`, `Quot.sound`; no sorry or native_decide. The C++ exhaustive computation itself is not Lean-checked.

All 710 cases complete in four disjoint intervals 0:178,178:356,356:534,534:710. Aggregate visits by depth 0..12:

```
710,11984,110536,690285,2762879,6373065,7927469,
7350757,5927661,3785786,2016268,1010448,0
```

21,651,845 capacity prunes; **zero safe prefixes of length twelve**. No exact total, final forced-pair test, 6+7 joins, quartic interpolation, or multiplicity-type constraints are needed. This is strictly stronger than exclusion of thirteen pairs with total S in the narrower quartic domains.

## 7. Replay and status

Run `python3 sims/replay_kernel33394.py /tmp/replay94` (GNU C++17 and Python 3, four workers); this builds the independent reconstruction, checks zero coincident relation spaces, replays all 277 orbits and the puncture hash, regenerates the enlarged domains, and checks all exact search counts and zero length-12 prefixes. Run `lean sims/PairCapacity94.lean` with Lean 4.36.0-rc2 for the general pruning theorems. All data are generated from the mathematical equations, not copied from A79. The A79 hash is used solely as an independent equality check after reconstruction. Source code is included; the original problem's earlier dependency chain is unchanged.

**Decision:** accept the all-nonbasis, zero-double residual under the frozen upstream hypotheses by independent reconstruction and a stronger final exclusion. This closes an independent verification obligation and simplifies the proof: delete the quartic-deletion and meet-search requirements for this residual. It is not a new original problem or full-original ACCEPT. Physical-basis exclusion and the earlier compression/novelty dependency chain still require independent review.
