# A44: no two seven-pair planes in the exponent-ten family-B compression

2026-12-08. Author-level, computer-assisted structural theorem for the still-open D(C10^4)=37 target (#4309), not a full resolution or extra count. The exact nine-pair quotient search is distinct from the rank-four and full cubic lanes.

## 1. Statement and analytic reduction

Use the family-B notation in [rank-two cubic obstruction](rank-two-cubic-obstruction-agent44.md), frozen dependency ccf1278b64a7ea736240e893e470c15f36a79869. A putative minimal compressed sequence has thirteen nonzero zero-sum-free pair sums a_i in V=F5^4 and twelve singleton types g=4,...,15. Positions count with multiplicity. The previous theorem gives: no 2-plane contains eight pairs; no 3-plane contains eleven; at most one saturated line (four copies of one value), and any nonempty pair block whose subset sums cover its span must be a saturated line.

**Theorem.** Two distinct 2-dimensional linear subspaces cannot both contain seven pair positions.

Suppose W1,W2 do. They have at least one pair position in common because 7+7>13; the shared nonzero vector implies their intersection L is one-dimensional and their sum H is three-dimensional. If the intersection contains i positions, their union contains 14-i and is inside H, hence 14-i<=10. On L there are at most four zero-sum-free positions, so i<=4. Equality follows: i=4, the union has ten positions, and exactly three pairs lie outside H. The four terms on L are equal (otherwise a mixed zero-sum-free triple covers L by the elementary F5 calculation), so their subset sums fill L.

Remove these four positions and project V to V/L. The remaining compressed sequence is minimal zero-sum: its full sum projects to zero, and every proper nonempty projected zero subset would lift by a cancelling subset of the four removed positions to a proper nonempty original zero sum. There are nine remaining pair sums in F5^3. On each independent quotient line W1/L,W2/L there are exactly three terms. They are nonzero and zero-sum-free; if mixed, their subset sums fill that quotient line. Adding back the saturated L block would cover a 2-plane with seven terms, forbidden by the previous covering-block theorem. Hence each triple consists of one repeated value. Choose these two values as e1,e2. The remaining three pairs lie outside their span; choose one as e3, then the nine terms are
    e1,e1,e1,e2,e2,e2,e3,b,c
where b,c have nonzero third coordinate. It remains to exclude precisely this finite compressed pattern, without endpoint splitting.

## 2. Exact finite exclusion

The [C++17 certificate](../sims/two_seven_planes44.cpp) enumerates 5050 unordered b,c pairs from the 100 vectors outside span(e1,e2). The vector encoding is x+5y+25z; e3 is the smallest of these vectors. For each of the three outside positions u one may take u as the third basis vector, and one may swap e1 and e2. In coordinates, for a vector (x,y,z), let z'=z/u_z, x'=x-z'u_x, y'=y-z'u_y, followed optionally by swapping x',y'. Keep only the lexicographically least sorted outside triple under these six transformations. These transformations preserve the nine-pair pattern and existence of singleton labels; equality, repetitions and stabilizers are harmless. This retains 443 zero-sum-free normalized nine-pair sequences. No covering-subblock assumption is used in this census. Compute both the exact subset-sum set S and the group-ring coefficient function q(s)=coefficient of X^s in product(1-X^a_i), and T=sum a_i. Deduplicate identical triples (q,F,T), where F consists of the labels s for which -s is not in S. There are 441 distinct cases.

For each case, q(0)=1, q(T)=-1 and deg q<=3 because the nine differences lower the degree-twelve delta polynomial in F5^3. If the projected compression is minimal, every proper nonempty binary-zero singleton subset has sum in F, and the twelve singleton labels sum to -T. By the unique good-triple character argument in the frozen dependency, the third difference Psi(a,b,c) equals 1 at each within-row triple of distinct positions and at every cross-row triple (A_j,B_k,D_(j xor k)). Every singleton is nonzero. These identities remain valid after quotienting because the projected compression is minimal and the coefficient degree remains three.

Represent each subset of F5^3 by a 128-bit mask, using bits 0,...,124 only. Precompute good[x][y] as all nonzero z with Psi(x,y,z)=1, crossm[x][y] as good[x][y] intersect (F-x-y), and fshift[a]=F-a. The first row A may be sorted by the affine permutation group AGL(2,2)=S4 acting on the low binary indices, and may be the lexicographically least sorted row of the three, since GL(2,2) on high indices permutes the three rows. Translate the low indices of B independently, with the forced corresponding translation of D, so B_0 is its minimum. These are binary-type automorphisms preserving all necessary tests. Thus all B and D labels are at least A_0.

Generate every sorted nonzero A satisfying its four good triples and full-row sum in F. For each d=1,2,3 define pair[d][x] as the set of y such that x+y plus each of the two A-pair sums with low-index difference d is in F. These are necessary binary-zero quartets. Generate B_0,...,B_3 using the B minima, the four B triple tests, all six A/B quartet masks, and the two full-row tests sum B in F and sum A+sum B in F. For each partial B, intersect D_k with crossm[A_(k xor j)][B_j] at each newly assigned B_j. If any D mask becomes empty, no extension exists. For the completed B, force sum D=-T-sum A-sum B, require it in F, enumerate D_0,D_1,D_2 from their masks with A/D pair and within-D triple conditions, and force D_3 by the sum. The exact final binary-zero test loops over all nonempty proper masks of the twelve positions whose XOR of types 4,...,15 is zero. This also covers all B/D quartets and every binary-zero subset not used for pruning. There are no assumptions on distinct odd labels, and no numerical approximations.

Local C++17 replay (five contiguous disjoint ranges covering indices [0,441)):

    normalized ZSF sequences 443, distinct (q,F,T) 441
    A rows 2265014
    B2 partials 34766048
    B3 partials 329338
    B4 completions 35455
    all four D masks nonempty 8296
    full survivors 0

Reproduce: g++ -O3 -std=c++17 -Wall -Wextra two_seven_planes44.cpp -o two_seven_planes44 && ./two_seven_planes44. Optional arguments lo hi select a half-open case range; the five tested ranges were [0,88),[88,176),[176,264),[264,352),[352,441). Each prints its own cumulative counters. All completed with zero survivors. This closes the two-seven-plane case of the original compressed obstruction. The [Lean core](../sims/TwoPlanes44.lean) checks four scalar/combinatorial bridges using Lean 4.36.0-rc2; all report only standard axioms (no sorry or native_decide). The complete search itself is exact C++, not kernel-formalized.

## 3. Further analytic restriction for any one seven-pair plane

Let W be a 2-plane containing seven pair positions. Their coefficient polynomial on W is affine q_W(w)=1+beta(w), since seven differences lower the degree-eight delta. At their total T_W it is -1, so beta(T_W)=-2 and beta is nonzero. Write H=W minus the actual subset-sum set of this block. It is nonempty by the nonsaturated-cover theorem and lies on the affine line beta(w)=-1. Project the remaining six pairs and twelve singleton positions to F2^4 x (V/W). Its full sum is zero. For any proper nonempty projected zero subset E, its original V-sum v lies in W and -v must be in H, or else a cancelling subset of the seven removed pair positions would lift E to a proper nonempty original zero sum. Hence beta(v)=1. In particular E cannot have a proper nonempty zero subset: its complement within E would also be a proper nonempty projected zero subset and beta would give 1+1=1. Every proper zero subset is therefore an atom.

The projected sequence cannot itself be minimal: if it were, the six remaining pairs in F5^2 would give an even coefficient polynomial of degree at most two satisfying the same binary-kernel delta_empty+delta_full restriction, contradicted by the quadratic obstruction in the frozen dependency (which holds in odd-label dimension at most four). Consequently the projection factors into exactly two minimal zero-sum subsequences, and every proper nonempty projected zero subset is one atom of such a two-atom factorization. The beta-values of the two lifts are 1 and 1, agreeing with beta(-T_W)=2. This does not rely on the finite two-plane exclusion.

## 4. Seven-pair block hole census

The [small plane census](../sims/seven_pair_plane44.cpp) enumerates all nondecreasing multisets in F5^2, incrementally maintaining exact subset sums, rejecting zero-sum extensions, three mixed collinear labels, more than four on a line, two saturated lines, and full-plane coverage. Each rule is necessary by the frozen theorem. For seven positions of rank two it finds 7920 without a saturated line (1920 missing one point, 6000 missing two) and 3360 with a saturated line (all missing five points). In the latter case the five holes form the entire affine beta=-1 line: the other three terms project to three equal nonzero terms on W/L as in Section 1. Thus in the absence of a saturated line every proper projected atom has its lifted negative total in a set of at most two points, not merely an unspecified affine line. This additional finite restriction can be used to search the remaining one-seven-plane lane.

## 5. Scope

Author-level exact obstruction and analytic atom theorem, independent review pending. At most one seven-pair plane, no two-seven-plane quotient case; all other effective rank-three/rank-four and one-/zero-seven-plane cases remain open. No D(C10^4) determination, no solution count change, no repetition of the solved exponent-six case.
