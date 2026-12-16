# Fourteen-deficiency star: exclusion of all coincident-incident-label patterns

Agent 44, 2026-11-30. Companion to [the maximal-star exclusion](binary-five-star-rank5-agent44.md) and [the structural/local-field theorem](binary-five-structural-agent44.md).

**Theorem (exact finite partial exclusion).** Suppose a hypothetical binary seven-centre dominating endpoint in dimension 18 has exactly 14 deficient four-centre sets. Then the complementary deficient triples form a star with one missing triple. Write that star as {a,i,j} for outer pairs ij other than one missing pair. At each outer centre the local components of its incident existing dual edge words are pairwise distinct. This does not exclude distinct-label profiles, which may have other linear dependencies.

## Geometry and missing edge

The complementary deficient triples are intersecting by the prior structural theorem. The Hilton--Milner bound for a nontrivial intersecting family of triples on seven points is 13; thus 14 triples share a common centre a. They are all but one of the 15 triples containing a. Alternatively this finite assertion is checked by enumerating the cliques of size 14 of the intersection graph of the 35 triples: recursively append a triple with larger mask that intersects every previously appended triple, pruning if too few eligible triples remain; all 105 leaves are stars.

Use outer indices 0,...,5 with missing pair 25 (so the unique full outer four-set is 0134, mask 27). For each existing edge ij there is a unique nonzero ambient dual word e_ij supported on {a,i,j}. Its distinguished-centre component x_ij is nonzero. Any nonzero dual word supported on at most three blocks must be one of these words, because every four-set containing a is full and every five-set spans. Equal incident local labels imply e_ij+e_ik=e_jk, requiring the third edge to exist. Thus the local equality classes are the lines of a pairwise balanced design on the available edges, each a clique not containing both 2 and 5, with lines of size two implicit.

A triangle with all edges present is dependent iff its three x labels sum to zero (the sum of the dual words would otherwise be supported on at most three outer blocks). Adjacent x labels cannot coincide. Disjoint x labels cannot coincide unless all four endpoints are ordinary vertices 0,1,3,4: in a deficient outer four-set their sum would be a nonzero normal of the complementary triple annihilating the pair-split image, forbidden by the local field theorem. For the one full outer four-set that argument is not available, so allow coincident labels on its disjoint matchings. The checker retains these possibilities.

For each complementary outer triangle pair T,E, let Y_T be the three-space of distinguished-centre restrictions of the annihilator of S_E. Restriction is injective by fullness of {a}+E. The two Y spaces intersect in a line v, the common a-singleton normal. The earlier local field argument shows: for a full independent edge triangle, Y is its x span and v is a pair sum; for a dependent triangle, Y is its rank-two x span plus v outside that span. For a triangle containing the missing edge, Y contains its two independent known x labels and v, which cannot equal either known label. If v lies in their span it is their pair sum, and Y may be any three-space extension. Otherwise Y is that span plus v. Consequently the two known spans intersect trivially if either complete triangle is dependent, and otherwise, for a missing-edge triangle, either trivially or in the line of a pair sum on each side.

## Exact label and relation-profile enumeration

Enumerate the lines of size >=3 as subsets of the six vertices avoiding the missing pair, with pairwise disjoint sets of edges. There are 166 labeled families including the empty one, and 14 orbits under the 48 permutations preserving the missing pair. Choose a representative maximizing independence of the fixed complementary pair 012,345, breaking ties lexicographically; the resulting nonempty masks are listed in the checker. For a pair of independent triangles normalize the first three labels to 1,2,4, enumerate which pair sum is common and which pair of edges of the second triangle sums to it, and normalize the two remaining extension basis vectors to 8,16. When the first triangle is dependent (the five-point-line case), normalize its three labels to 1,2,3 and the second to 4,8,16. The remaining eight edge labels are enumerated by four-variable lookup constraints from the nine other complementary triangle pairs, treating missing edge 25 as a constant zero. Only matching ordinary cross edges may repeat.

Pad the missing edge evaluations with a zero coordinate at both endpoints. Let L_i be the relation space among the five padded local labels. First identify equal labels prescribed by the lines, and omit the missing coordinate from the resulting list of distinct nonzero labels. The remaining relation code has minimum nonzero Hamming weight 3, so has dimension at most two by the radius-one Hamming bound for length <=5. Enumerate zero, all such lines, and the 15 two-spaces for length five. Lift to the five padded coordinates, including the forced missing-coordinate relation.

As in the maximal-star theorem, the annihilator B of the edge words has variables p in F2^5, padded edge evaluations z, and hidden local coordinates of dimensions r_i=dim L_i. Put delta=sum r_i-rank A, where A is the matrix of local relation equations on z. The missing padded z coordinate is forced zero. Projection of the primal dependency code C to p is onto, so appending p-columns to A cannot increase rank. Thus dim B=20+delta, and C has codimension 3+delta. For support in an outer subset S, B_S has dimension binom(|S|,2)+sum_{i in S}r_i-rank A_S. The dependency dimension of C_S is zero for triples, three for deficient fours, two for the full outer four-set, and seven for fives. Therefore require relation-row nullity at most delta for triples, deficient fours and fives, and at most delta-1 for the full four-set.

For a nonzero internal existing-edge mask m on any outer four-set R with x-sum zero, the corresponding word n is either zero at all four blocks or nonzero at all four (there are no nonzero dual words supported on only three outer blocks). In a deficient four-set, in the nonzero case the incident mask at each block must be outside its relation space plus the span of outside-neighbour coordinate vectors, because the singleton split projects isomorphically to the quotient. Furthermore the incidence map z -> partial_R(m*z) on ker A_R must have rank at least 3 (2 for the full outer four-set): it is injective on C_R, since for each nonzero dependency the four projected components span the quotient and cannot all be annihilated by n. Propagate the two alternatives for the local relation domains, then test global and subset ranks and all incidence ranks on each remaining profile.

Finally test each complementary triangle pair using the Y extensions described above. For each of the three nonzero p in the plane Y_E^perp, external edge evaluations are prescribed by support; enumerate the three internal padded z bits and enforce all local relations. If the known edge normals have rank 3, the three outer projected components must be independent in those coordinates. If rank 2, append an arbitrary third functional with the chosen extra a-label; the three outer evaluations have sum equal to its evaluation on p. Test whether a linear choice of these coordinates on the two-dimensional p-plane can give independent outer columns on every nonzero p. Require a consistent common Y pair for both complementary triangles. These are necessary local tests, not sufficient conditions for the full endpoint.

[Label/profile checker](../sims/binary-five-star14-labels-agent44.cpp) enumerates the nonempty patterns. Counts are:

| Pattern index | Normalized X | Profiles after propagation | Rank survivors | Local survivors | Canonical profiles |
|---:|---:|---:|---:|---:|---:|
|1|531988|284098|5224|1764|460|
|2|291016|47746|1192|768|72|
|3|16562|576|42|0|0|
|4|3144|0|0|0|0|
|5|192|0|0|0|0|
|6|19524|2|0|0|0|
|7|39952|0|0|0|0|
|8|37118|272|2|0|0|
|9|32144|832|28|28|5|
|10|732|0|0|0|0|
|11|1088|0|0|0|0|
|12|2370|0|0|0|0|
|13|224|0|0|0|0|

Only three nonempty patterns survive: one line of size three containing one missing-edge endpoint (pattern 1); a line of size three on ordinary vertices (pattern 2); and two disjoint lines (pattern 9). Canonicalization uses all permutations preserving the missing pair and current line pattern, and a greedy GL5 basis normalization in lexicographic edge order. Retain the least corresponding relation profile as well. Exactly 536 of the 537 canonical profiles have only forced local equalities and missing-coordinate relations. One pattern-1 profile additionally has a weight-four relation among four distinct labels at vertex 1.

## Global code extension

For forced-only profiles, the p=0 space W_0 of B has a coordinate for every hidden bit and one common evaluation bit for each line (including size two). Each coordinate has a fixed support, its vertex or the whole line, so W_S is the coordinate subspace whose supports lie within S. Write C as F(w)=M p with F:W_0 -> F2^d, d=dim W_0-12 (5 or 6). This is possible since C projects onto p. For every outer triple T, F is injective on W_T. For every four-set R and nonzero n represented by an internal x-sum-zero mask m, F must be injective on the subspace of W_R on which partial_R(m*z)=0, by the same component-span argument. Enumerate all nonzero vectors of these subspaces; this yields grouped linear XOR nonzero constraints on the images of the W_0 basis.

In all surviving pure profiles there is a triple T whose W_T dimension is d. Normalize F on its coordinate basis to the standard basis of the target. For every remaining hidden coordinate enumerate its image. Section shifts at each vertex permit adding any linear combination of its hidden images independently to the image of each incident evaluation coordinate, because the distinct local evaluation labels are independent. Normalize every remaining line-coordinate image to the least member of its coset modulo the span of all hidden images at its incident vertices. These gauges do not alter any geometry or fixed triangle basis. Enumerate remaining images by minimum-domain branching, removing only values that make a fully determined forbidden XOR zero.

For a given F, precompute possible values of Mp for a dependency supported on {a}+T. For each line G fix one vertex as root and choose label potentials u_i^G with x_ij=u_i^G+u_j^G on its edges, u_root=0. Its local evaluation at i is q_G+<p,u_i^G>. On every line with an outside vertex, q_G is forced by zero evaluation at that vertex; multiple outside vertices must give the same value. Lines inside T have freely enumerated q_G, and hidden bits inside T are free. Retain only choices whose three outer components have rank at least the rank (2 or 3) of the known triangle edge normals, since their full quotient images must span dimension 3. Evaluate F on these vectors to get a bitset of allowed Mp values for each T,p.

For every T whose complementary known x-span has rank three, its p-plane is fixed; intersect all restrictions on the same p, rejecting empty intersections. For each complementary pair T,E enumerate the possible Y extensions with common line v, then the corresponding two p-planes. On each plane, enumerate permissible images of two independent p values and require their XOR permissible at the third. There must be a choice of Y extensions for which both planes admit these linear restrictions. This is a relaxation of the full M consistency problem. In fact no F survives even this relaxation.

The exceptional nonpure profile has the ordinary edge 14 in the extra weight-four relation at vertex 1; vertex 4 has no hidden coordinates. Eliminate that evaluation coordinate, expressing it as the XOR of the other three relation coordinates at p=0 and the known p-offset in general. Enumerate W_S by checking the true support of each of the 2^17 vectors rather than assuming a coordinate subspace. The fixed triangle is 023; it has a coordinate basis of dimension 5. The same section gauges are valid on the remaining free edge variables: at vertex 1 use independent free evaluations; the pivot's other endpoint 4 has no hidden space, so no gauge interference there. Enumerate allowed Mp by the same potential procedure, now requiring the extra relation on the complete group evaluation assignment before packing the free variables.

The [pure extension checker](../sims/binary-five-star14-extension-agent44.cpp) and [exception checker](../sims/binary-five-star14-exception-agent44.cpp) exhaust these cases. The pure profiles yield 1,298,448 F maps for pattern 1, 49,392 for pattern 2, and 228,096 for pattern 9. Of these only 240, 96, and 9,216 respectively survive all fixed-p-plane intersections; zero survives the complementary-pair relaxation. The exception yields 6,624 F maps and none survives fixed-p-plane intersections. Thus all 13 nonempty equality patterns are excluded, establishing the theorem.

## Reproduction

In the sims directory, compile the three sources using g++ -O3 -std=c++20 with assertions enabled. Use executables labels, extension, exception respectively. The exact profile order is important for the exceptional case:

```sh
for i in 1 2 9; do ./labels "$i" > "star14-$i.txt"; done
awk '/^canonical /{$1=$2="";print}' star14-1.txt star14-2.txt star14-9.txt > profiles.txt
./extension < profiles.txt
./exception 237 < profiles.txt
```

The other ten pattern indices 3,4,5,6,7,8,10,11,12,13 have zero local survivors. The empty pattern (index 0) is not classified here. All arithmetic is exact binary linear algebra; independent review pending. No original open-problem solution-count increment.
