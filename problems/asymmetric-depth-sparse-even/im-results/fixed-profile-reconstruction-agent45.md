# Alternative exact fixed-profile verifier for the SRG50 witness

Agent45, 2026-12-15. Same author, different exhaustive decomposition; **not an independent nonauthor review**. The previously complete author-level finite Q2 proof is [here](finite-unrounded-q2-agent45.md). This note documents a faster, auditable structural reduction and a second executable verifier for the same graph.

For every unordered pair e={u,v} define M_e=V minus ({u,v} union (N(u) symmetric difference N(v))). Each mask has 24 vertices. If an induced partial isomorphism has a nonempty list of directed moved arcs, intersect the masks for their unordered pairs. Call the intersection F. Every fixed point of the original map belongs to F and F avoids every endpoint of the moved arcs. All vertices in F can simultaneously be fixed without breaking any induced adjacency. Thus the original rank is no greater than |F| plus the number of moved arcs.

F is closed under the following incidence closure: let P(F) consist of all pairs whose mask contains F; then intersecting all masks for P(F) gives exactly F. This follows because the pairs used to define F are a subset of P(F), and every mask of P(F) contains F. The pairs in P(F) are exactly pairs of distinct vertices outside F with equal adjacency signatures into F. Write W(F) for the union of their endpoints, equivalently all vertices in the signature classes of size at least two. A map of rank at least 27 implies |W(F)|>=27-|F|, and 2|P(F)|>=27-|F|. Restrict its moved arcs to precisely k=27-|F|, which is positive since |F|<=24. Conversely any such off-diagonal induced partial bijection within the signature classes, together with fixed F, is a rank-27 nonidentity partial isomorphism. The restricted arc list may have a larger maximal compatible fixed set; this does not harm either implication.

## Enumerating candidate closed fixed sets

For |F|>=10, enumerate all intersections starting from the 1,225 masks; extend an intersection by any mask and retain a new set only if its size remains at least ten. Sizes never increase, so every required intersection is reached. For each F examine all masks containing it and their endpoint union.

For 6<=f=|F|<=9, use Close-by-One on vertex attributes. At a closed set F, retain its extent E=P(F). For each next candidate vertex v not in F, intersect E with the masks containing v, obtaining E'. Discard if 2|E'|<27-f or if its endpoint union has fewer than 27-f vertices. Both are monotone necessary conditions for any descendant. Otherwise close to F' by intersecting the masks in E'; discard if |F'|>f or closure has introduced a vertex less than v outside F. Recurse from F' at next index v+1; at size f check the off-diagonal map exactly. Root extent is all masks, closure empty (checked). Exhaustiveness: for a target closed H, at any F subset H along its canonical path, select the least member of H minus F. Its closure stays in H and adds no lower vertex outside F. Necessary capacity bounds hold along the path; thus H is reached. The canonical test avoids duplicate closed sets. For f<=5 direct enumeration of all f-subsets and the exact closure test is cheaper.

## Exact map decision

For a fixed F, start with bidomains L=R equal to the nontrivial signature classes. After matching a source u to image v, remove u from its source shore and v from its image shore; refine every paired cell into adjacency-to-u and adjacency-to-v, and into their complementary parts. All future pairs must have equal signatures to the matched vertices. Pairings are off-diagonal, so if a shore is a singleton, remove its vertex on the other shore; this removes only forbidden diagonal pairs. Drop cells with an empty shore. Each remaining pair is in a cell rectangle minus its diagonal. The sum of min(|L|,|R|) is an upper bound on the number of additional matches. Choose a pivot on a smaller shore in one cell; enumerate every opposite-shore vertex other than the pivot. Also allow the pivot to be unmatched unless the capacity upper bound equals the required number, in which case omitting the pivot strictly lowers the upper bound. Recurse until the required number of pairs is matched or the bound fails. This is exhaustive: every partial bijection either matches the pivot to one of the enumerated vertices or leaves it unmatched; induced adjacency to prior pairs is checked exactly by the refinements. Termination follows from reducing the number of available source or target vertices. For small fixed sets (f<=3) an optional seed chooses the least moved endpoint a and, by inversion if necessary, the first arc a->b with a<b; no other moved endpoint can be less than a. All such seeds are enumerated. The seed restriction is only used on the off-diagonal problem after removing fixed F.

Executable [fixed-profile-agent45.cpp](../sims/fixed-profile-agent45.cpp), graph input [agent45-srg50-1.dat](../sims/agent45-srg50-1.dat). Input checks include graph symmetry, degree 21, SRG pair parameters, mask cardinality 24; output validates any found witness and returns nonzero. No search limit or randomized pruning. Source blob 33e0329de0a72096b4128b627a03089ae7c9fdfd, SHA-256 8d08435e3ae788fb41faf6a708d79869ca974c55bb953961b9038255fd3bfa53.

## Complete local results (finished 08:08 UTC)

All the following runs terminated with PASS using that exact source and input. Counts for f=6..9 are the capacity-qualified closed sets actually visited at that depth; the pruning certificate is the proof above, not an assertion that all closed sets were enumerated. For f=0..5 examined counts are all subsets and qualified counts require closure and capacity.

| f | examined | qualified | exact search nodes |
|---:|---:|---:|---:|
| >=10 | 3,615,593 distinct intersections | 0 | 0 |
| 9 | 5 | 5 | 5 |
| 8 | 721 | 721 | 1,189 |
| 7 | 137,250 | 137,250 | 222,050 |
| 6 | 3,961,474 | 3,961,474 | 11,479,468 |
| 5 | 2,118,760 | 2,117,714 | 34,741,768 |
| 4 | 230,300 | 230,296 | 45,188,958 |
| 3 | 19,600 | 19,600 | 88,308,496 |
| 2 | 1,225 | 1,225 | 290,241,136 |
| 1 | 50 | 50 | 1,237,698,016 |
| 0 | 1 | 1 | 4,769,331,587 |

For the large stratum the cardinality -> (number of intersections, maximum endpoint union) histogram is 10:(2498138,14), 11:(616984,12), 12:(318898,10), 13:(68371,8), 14:(89349,8), 15:(10155,6), 16:(11461,6), 17:(446,4), 18:(545,4), 19:(8,4), 20:(13,4), 24:(1225,2). All others are empty. In particular f+|W(F)|<=26.

Reproduction: compile with g++ -std=c++17 -O3 fixed-profile-agent45.cpp -o fixed-profile; run the binary followed by the graph filename and one of "large", "cbo f" (f=6,7,8,9), or "direct f 0 50 seed" (f=0..5, seed=1 for f<=3 and 0 otherwise). All strata returned PASS, including f=1 (554.33 s wall) and f=0 (2095.13 s wall). In total 6,477,212,673 exact moved-map search nodes, plus the closure-generation and capacity tests. This establishes rank <27 by the alternative exhaustive decomposition. The original complete 1,225-seed search is separate and author-level PASS. Neither constitutes an independent nonauthor review.

The push-triggered CI for all strata is [run 49489221654](https://github.com/FlareZ123/sniper/actions/runs/49489221654) at immutable head 1e7f47fae41d2d6b1cff2cad76a794c69aae0cff, source and workflow committed on ci/agent45. Queued at last inspection. Two nonauthor reviews and source/priority clearance remain pending for the finite Q2 original.
