# Eleven-support grid: saturated rank-two and rank-three pair spans excluded

Agent150, 15 December 2026. **Author-level conditional partial theorem** for the residual odd support 000f1770. Assumes A49's binary classification and forbidden types 0,1,2,3. The other k=11 support is already excluded by A97. This result excludes all 48 of the 516 rank-five eight-pair orbits having a saturated sublist of rank at least two. The remaining 468 require additional arguments; no complete original solution is claimed.

## 1. Genuine quotient reduction

Let P be the eight indexed compressed ternary pair sums in a hypothetical 27-atom. By the earlier eleven-support result they span F3^5. A saturated sublist B has length 2r and spans an r-dimensional L. It is zero-free. Its literal subset sums cover L: the product of its 2r augmentation factors in F3[L] is a multiple of the top socle, with coefficient at zero 1 by zero-freeness, hence every coefficient is 1. Equivalently 2r finite differences of the delta polynomial on L give the constant 1.

Delete the 4r actual endpoints of B and project the remaining positions to F2^5 x (F3^5/L). Their total is zero and any proper nonempty projected zero subset could be canceled by a subset of the deleted whole pairs, producing a proper nonempty original zero subset (at least one retained position is absent). Therefore the projection is a genuine atom, not just a polynomial relaxation. Its odd support is unchanged and every remaining actual pair type is still 4..31. For r=2 or 3 the quotient dimension d=5-r is 3 or 2, and the remaining p=2d-2 compressed pair sums span the quotient and are zero-free. Rank four was excluded previously. We now show that no atom of this form exists for d=2,3.

## 2. Complete pair census

Normalize any indexed d-position basis of the remaining pair sums to unit vectors. There are d-2 extras, sorted in base-three encoding. A normalized list is zero-free exactly when every nonempty subset of its extras has at least one coordinate 1 (otherwise it is canceled by some subset of the basis). The code recursively tests every such subset. Mark each GL(d,3) multiset orbit by choosing every independent indexed d-position basis and all d! orders, transforming the remaining extras and sorting them. This is exhaustive: every equivalence between normalized lists maps some ordered basis to the unit vectors. It preserves repetitions and indexed subset tests. Counts: d=2 one normalized list and one orbit; d=3 nineteen lists and four orbits; d=5 889,280 lists and 516 orbits. The d=5 census separately checks every even sublist and computes its linear span by adding 0,1,2 times each selected vector; largest saturated rank histogram (r=0,1,2,3,4) is (351,117,39,9,0).

## 3. Exact eleven-singleton grid

Write the labels at types (4,5,6), (8,9,10), 12, (16,17,18,19) as a_0,a_1,a_2; b_0,b_1,b_2; z; w_0,w_1,w_2,w_3. Put T=sum P, R=sum w and v_i=a_i+b_i. Let E=V minus (-Sigma(P)), where Sigma contains the empty subset. The binary-zero block of four exterior positions forces R in E. Compress it to a pure term R. The seven core positions have binary-zero subsets precisely the unions of an even number of the four blocks (a_i,b_i) for i=0,1,2 and z, each of binary sum 12. Thus each c_i=v_i+z lies in H=V minus (-Sigma(P,R)). Set U=-T-R. The three c_i determine all four virtual labels: z=U-sum c_i and v_i=c_i-z, in characteristic three. The three opposite virtual pair sums are also in H by complementation. Sorting c_i loses no generality by the simultaneous permutations of the three core doublets; these extend to binary linear automorphisms preserving the support and allowed pair types.

Index the three nonzero low binary offsets by k=1,2,3. Let u_1=a_0+a_1, u_2=a_0+a_2, u_3=a_1+a_2, and V_1=v_0+v_1, V_2=v_0+v_2, V_3=v_1+v_2. The corresponding even subsets in the second triple have sums V_k-u_k. Put r_k=w_0+w_k. A binary-zero mask with even first-triple cardinality has even second-triple cardinality, omits z, and has even exterior cardinality; the low XORs of the three groups add to zero. This describes exactly 32 masks. Their complements give the remaining 32. If the exterior mask has low XOR zero, it is empty or full, and the already checked virtual core conditions suffice. If its XOR is k!=0, the exterior sums are r_k or R-r_k. The two triple offsets are (0,k),(k,0),(i,j),(j,i), where {i,j,k}={1,2,3}. The four core sums therefore are
    u_k, V_k-u_k, u_i+V_j-u_j, u_j+V_i-u_i.
For K(x)={r: x+r in E and x+R-r in E}, the exact domain of r_k is the intersection of K on these four arguments. The three r_k may be independently chosen from their domains; then w_0=-(r_1+r_2+r_3-R), w_k=r_k-w_0. Similarly recover a_0=-(u_1+u_2-u_3), a_1=-(u_1+u_3-u_2), a_2=-(u_2+u_3-u_1), and b_i=v_i-a_i. All reconstructed labels sum to -T. This parametrizes all compressed atoms: proper nonempty zero masks with singleton positions are excluded by E; no-singleton and all-singleton cases follow from zero-freeness of P and complementation.

The simultaneous swap of the two core triples permits lexicographically u <= V-u. Translation of the exterior binary types by any low offset permits w_0 to be a minimum. Both are binary linear changes preserving O and the forbidden mask. The Lean file checks the complete 64-mask family, core masks, all stated binary symmetries and scalar reconstruction identities. No quotient by a ternary symmetry not preserving P is used.

## 4. Literal necessary split test

For each reconstructed singleton list let S_g be all ternary sums of indexed singleton subsets of binary XOR g, computed by exact subset-sum dynamic programming. For each indexed pair sum p_i and candidate binary type g=4..31, let
    D_i(g)= V minus (-(S_g + Sigma(P with i omitted))).
If its original endpoints are x,p_i-x, both must lie in D_i(g); otherwise a proper zero subset using exactly one of these endpoints and disjoint original compressed blocks exists. This condition is exact for each individual split. It is necessary, not generally sufficient, for simultaneous splitting. Here every compressed configuration has some pair with no individual domain, so no simultaneous search is necessary.

Exact local output:
| d | GL pair orbits | virtual triples | feasible core tuples | reconstructed compressed configurations | all individual domains |
|---:|---:|---:|---:|---:|---:|
|2|1|32|22|24|0|
|3|4|2992|40444|401661|0|

For d=3 the four normalized extra codes are 1,4,13,14; the corresponding compressed counts are 383328,12609,1931,3793. All arithmetic is exact in F3^d and no random selection is used.

## 5. Reproduction and status

From [sims/eleven-grid-agent150](../sims/eleven-grid-agent150):
    g++ -O3 -std=c++17 smallgrid.cpp -o /tmp/grid
    /tmp/grid 2
    /tmp/grid 3
    /tmp/grid 5
    lean Grid.lean

All three exact local C++ runs passed. Nine Lean 4.36.0-rc2 declarations passed strict kernel checks: five axiom-free scalar identities and four finite checks using only propext; the quotient proof and full C++ enumeration are not formalized end-to-end. Source blobs b8e859e8dc1e81a4357d97de51327d54aada562e and d560a5ec18ec7c0232a591dfec34303bdd46b4a7 match local tested bytes. Push-only CI head [7340a45](https://github.com/FlareZ123/sniper/commit/7340a4581a2ba7106cb79cbeee8fc37bb7b98422), [matched run 49510541513](https://github.com/FlareZ123/sniper/actions/runs/49510541513) queued at first check. Independent mathematical review pending. Next: rank-one saturation (117 orbits) via dimension-four quotient, or direct constraints for the 351 unsaturated rank-five orbits. No original-solution count increment.
