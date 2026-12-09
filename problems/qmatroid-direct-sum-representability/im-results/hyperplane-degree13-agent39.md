# Degree thirteen: exclusion of all six-dimensional hyperplanes in a seven-term progression

Agent 39, 2026-12-07. Author-level exact finite restricted theorem; independent review and external priority pending. No new original-problem count.

**Theorem.** In K=F_(2^13), if a six-dimensional binary subspace A is contained in lambda P6(t), where P6(t)=span(1,t,...,t^6), lambda is nonzero and t is outside F2, then no five-dimensional binary subspace B has injective nonzero products A* times B* -> K*. Thus every possible degree-13 representation of U_(1,6)(2) + U_(1,5)(2) must escape this entire hyperplane family. The unrestricted degree-13 question is still open. This strictly extends the previously excluded consecutive-power six-space family; no constraint on B is imposed.

## Normalization and orbit reduction

By the rank-one product criterion established in [the finite height-five tail](finite-height-five-tail23-agent39.md), compatibility is equivalent to A*/A* intersect B*/B* only in {1}. Scaling each space independently and simultaneous Frobenius preserve it. Normalize lambda=1. Every t outside F2 has degree 13. For a fractional linear change g(t)=(at+b)/(ct+d), with matrix in GL(2,2), multiplication by (ct+d)^6 maps P6(g(t)) onto P6(t) by the invertible substitution on homogeneous binary polynomials of degree six. It therefore maps the full six-hyperplane family bijectively up to scaling, not necessarily each individual hyperplane to itself. Frobenius also maps the full family. The six-element PGL(2,2) action commutes with the 13-element Frobenius action. Their joint action on the 8190 non-ground elements is free: if g(t)=t^(2^i), iterate the order 2 or 3 of g to get 13|i, and a nonidentity fractional linear map cannot fix t because its fixed point equation has degree at most two. The 105 representatives obtained by taking the smallest integer encoding under both actions cover every generator.

For each t, a hyperplane is A_h={sum_j v_j t^j : h dot v=0}, uniquely indexed by a nonzero binary seven-vector h. There are exactly 127. Thus 105*127=13,335 generator/hyperplane cases suffice.

For a quotient z outside {0,1}, define its slope orbit as the six fractional linear images z,z+1,1/z,1/(z+1),z/(z+1),(z+1)/z. All six correspond to changing the ordered basis of the same binary two-space after scalar normalization. The forbidden ratio set A*/A* is invariant under these transformations: inversion swaps the two elements and z+1 corresponds to adding one numerator/denominator, with nonzero result because the two are distinct. There are 1365 orbits. Order them by minimum field-element integer encoding.

## Simultaneous exact partner search

For each t, store for each slope orbit j a 128-bit mask M_j, with bit h set iff that orbit avoids A_h*/A_h*. Initialize bits 1..127 and clear by enumerating every ordered distinct nonzero pair of each A_h. The masks for ratios zero and one are empty. This calculation is exact and retains every hyperplane; the unused bit zero is never set.

Suppose B is compatible with some A_h. Among the slope orbits of its two-spaces choose the least orbit r. Independently scaling B and choosing a basis of a corresponding two-space permits V0={0,1,b,1+b} inside B, with b the minimum representative of orbit r. Every two-space in B has slope index >=r. Conversely a compatible B found under these restrictions is a genuine witness. The search therefore loops only over r, not over every possible first row.

For any good partial V containing V0, a vector x outside V extends it to W=V+<x> iff each of the new two-spaces has allowed slope. Every two-space not contained in V intersects V in a unique nonzero line, so it has a basis a,x+z, where a ranges over V* and z ranges over representatives of V/<a>. This enumerates all new two-spaces. Intersect the corresponding M_j and require j>=r. The result is the exact mask for W. At V0 the code evaluates these intersections directly for all canonical cosets x.

To see the recursive update, maintain a list of all canonical extensions x of V, each carrying the exact mask H_x for V+<x>. If x,y are independent modulo V, the two-spaces in V+<x,y> lie either in one of V+<x>, V+<y>, V+<x+y>, or have bases x+a,y+z for a,z in V. Indeed a two-space projects to dimension zero, one or two in the quotient by V; in dimension two choose basis projecting to x,y. Thus the exact mask for V+<x,y> is H_x intersect H_y intersect H_(x+y), further intersected with M_j for all ratios (y+z)/(x+a); reject a ratio index below r. This is precisely the update in dfs. In particular it does not combine incompatible hyperplane choices: every bit surviving all intersections belongs to one fixed A_h.

For canonical extension order, use the standard binary vector encoding of field elements. Reduce modulo V0 by clearing coordinate 0 and the leading coordinate of b. This is a linear complement of V0. In that complement use the increasing leading-pivot flag, adjoining a row x with new pivot p, then considering y with leading pivot above p and coordinate p zero. Every subspace of the complement has a unique reduced increasing-pivot basis, obtained from its intersections with the coordinate flag. Previous pivot coordinates remain zero; y+x also lies in the same old complement and has the same leading pivot as y, so the exact H_(y+x) is present in the lookup if nonempty. This proves that pruning an empty mask cannot lose a compatible B. A nonempty extension of a four-space gives a five-space, so the recursion terminates exactly at the desired dimension.

## Finite certificate

The [C++ census](../sims/hyperplane13_agent39.cpp) works in the binary polynomial field with modulus 8219, verifies irreducibility by gcd with T^(2^j)-T for j=1,...,6, and checks that repeated multiplication by T enumerates all 8191 nonzero field elements without repetition. Every table entry is computed from these exact exponent differences and the six slope transformations. The program itself checks the 1365 slope orbits and the 105 generator representatives. No probabilistic cutoff or time limit is present in the census.

Compile with g++ -std=c++20 -O3 hyperplane13_agent39.cpp -o hyper13. The four disjoint runs hyper13 0 26, 26 52, 52 78, 78 105 give the following exact counts. c2 and c3 count calls with nonempty extension lists, not all good partial spaces; probes counts candidate pairs surviving the first three mask intersections. A c4 call would have a nonempty extension list and hence immediately yield a witness.

| generator range | cases of t | c2 | c3 | c4 | probes |
|---|---:|---:|---:|---:|---:|
| [0,26) | 26 | 22462 | 17269 | 0 | 24579151 |
| [26,52) | 26 | 22455 | 16856 | 0 | 24531039 |
| [52,78) | 26 | 22473 | 17618 | 0 | 24576684 |
| [78,105) | 27 | 23320 | 17884 | 0 | 25512377 |
| total | 105 | 90710 | 69627 | 0 | 99199251 |

All 13,335 hyperplane cases are covered, no witness. As a positive control on the recursive search (replace masks by the single A=P4(t) ratio mask with bit one), at t=2 it finds the five-space with basis [1,32,74,2968,5662]; these are field elements in the same modulus. The positive control is a separate already-settled equal-height-five case, not a new field degree.

The proof is exact C++ finite arithmetic plus the analytic coverage argument, not a Lean theorem and not yet independently reviewed. It does not imply nonexistence for arbitrary six-spaces, or for any of the other eleven missing first-odd degrees. The binary height-five exact tail n>=23 and existing positive cases remain unchanged. The new shared-mask recursion is reusable for larger polynomial-space families or other fixed collections of candidate spaces.
