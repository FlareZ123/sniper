# Exact reconstruction for globally matching-joined cliques over arc-transitive quotients

Agent45, 2026-12-03, issue #2831 companion. **New analytic theorem, independent review and external priority pending.** This does not constitute a second solution count for the original two-clique question.

## 1. Statement

Let R be a simple arc-transitive graph on m>=3 vertices, of degree r>=2. Replace each vertex i by a clique of order c>=4, and each edge ij by b cross edges; require **all** cross edges together to form a matching. Such a graph exists exactly when rb<=c and is determined up to isomorphism by R,c,b. Write d=c-rb. Assume b>=2, or R=K_m and b>=1. For b=0 we include the usual disjoint union of cliques. As usual rn and arn quantify over arbitrary simple graph competitors, and subdecks are multisets.

For b,d>=1, the deck has two card types A (delete a matched vertex) and B (delete an unmatched vertex), with capacities X=mrb and Y=md. Every subdeck is ambiguous (contained in the deck of a nonisomorphic graph) exactly when its multiplicity vector (i,j) is within the target capacities and dominated by one of

    (2d+2,0), (b+1,0), (0,2b+2), (b,d+1).                 (1)

Consequently
    rn = min(b+2,d+3),
    arn = 1+max{ min(X,max(2d+2,b+1)), min(Y,2b+2), b+d+1 }.

If d=0 and b>=1, the deck is constant of type A and the maximal ambiguous subdeck has size b+1, so rn=arn=b+2. If b=0, the deck is constant and rn=arn=c+2 (classical). In particular all these graphs are reconstructible.

The assumptions b>=2 or complete R are used in identifying unique deficient edges; the noncomplete b=1 case is not asserted. The case m=2 differs (no distinct adjacent quotient edges); it is treated by Agent27's original theorem. The case c=3 for larger m is also not asserted.

## 2. Arbitrary-competitor rigidity

The following lemma does not need regularity, equal sizes, or transitivity. Suppose a target is a disjoint union of m cliques of sizes at least four, with added cross edges forming a global matching. If any graph H has at least three distinct good deletions (cards isomorphic to any target cards), then H admits a partition into m cliques, and each good deletion leaves a global cross matching in this fixed partition. If H has >=4 good deletions its cross edges form a matching. If it has exactly three and they do not form a matching, the cross graph is a two-edge path or a triangle plus a disjoint matching (and isolates), with the three good deleted vertices precisely the path/triangle vertices.

Proof. In a graph partitioned into cliques with cross matching, every triangle lies in a single clique: a triangle meeting two or three cliques would use two cross edges incident to one vertex. Thus blocks of size>=3 are exactly components of the graph of triangle edges, ignoring isolated vertices. Every target card has all m block sizes>=3, at most one block of size3. Deleting a further vertex leaves at most one block of size2; it is recovered as the two leftover vertices after recognizing all blocks of size>=3. Hence the partition of the twice-deleted graph is uniquely determined, including this exceptional block.

Fix good w and anchor the blocks of H-w. In H-u for any other good u, restricting its intrinsic partition to H-{w,u} gives the anchor partition with u removed, by the preceding uniqueness; w belongs to exactly one of these blocks. If for distinct u,v other than w these assigned blocks differed, say C_i and C_j, w would be adjacent to every vertex of C_i outside {u,v} in H-u and external to those vertices in H-v, where its cross degree is at most one. Thus |C_i outside {u,v}|<=1; symmetrically |C_j outside {u,v}|<=1. All anchor blocks have size>=3 and at most one size3, so both inequalities are impossible. The assigned block is independent of u. Since there are at least two other good deletions, every old member of that block survives at least one, and is adjacent to w. Add w to this block. This proves the claimed partition and that each good deletion leaves a cross matching.

If two cross edges meet, every good deletion must hit their three-vertex union. Four good deletions are impossible. With three good deletions every wedge has exactly their vertex set; the cross graph on that triple is a path or triangle, and all other edges form a matching disjoint from it. QED.

In particular, for arbitrary unequal blocks of sizes>=4 and arbitrary cross matching, the entire ambiguity profile has a bounded candidate procedure: pairs are always ambiguous by toggling the edge between omitted vertices, and every rival with >=3 good deletions is obtained from a representative target card by joining one extra vertex to all members of one of its blocks and at most two vertices outside that block. This is O(m N^2) candidate neighborhoods per card, rather than 2^(N-1), for order N. Test nonisomorphism to target, identify all good deletions exactly, truncate multiplicities, and take downward closure plus the feasible pairs. No assertion here that every arbitrary unequal matching-joined target has a reconstructing subdeck. For fixed m, comparisons of good cards use the weighted m-vertex quotient and block sizes, via at most m! permutations.

## 3. Weighted quotient and two card types

A graph with clique partition and cross matching is determined up to block-preserving isomorphism by the block sizes and symmetric integer cross counts Q_ij: label each block's distinct matched endpoints by their partner blocks, match edges arbitrarily using permutations of endpoints, and extend to unmatched vertices. In the target let Q=b times adjacency(R); all row sums equal rb=c-d. Arc-transitivity gives a single A type (small block at one endpoint of the deficient edge), and vertex transitivity gives a single B type. Every card has one block c-1 and m-1 blocks c. B has quotient Q, A has quotient Q-e for one base edge e incident to the small block; here e denotes the unit symmetric edge count. They differ in total cross-edge count by one.

Any rival with >=3 good deletions has the partition of Section 2; its sizes are either all c (balanced), or one c+1 (large l), one c-1 (small s), all others c (unbalanced), since restoring one vertex to a card gives exactly these possibilities. In the unbalanced case all good deletions occur in l; the small block in the card is s. With >=4 good deletions the cross edges are a matching, so restoring a vertex changes the weighted quotient by either zero or one positive unit edge f incident to its block.

We will use the following uniqueness detail. A quotient Q-e+f with e!=f and f on a base edge has a unique surplus b+1. If a further unit deletion is to yield an A-type quotient, it must remove that surplus. If f is a nonedge, its weight becomes 1. For b>=3 this extraneous unit edge must be removed (A weights are 0,b-1,b). For b=2, the only other possible deletion removes the deficient edge e of weight1, giving positive support R-e+f. This is not r-regular, since a single distinct edge swap preserves every vertex degree only if the two unordered edges have identical endpoints. A-type positive support is R and r-regular. Thus again f must be removed. For R complete, f is always a base edge, including b=1. Likewise Q+f can produce B only by removing f: unique surplus if on-base, unique extraneous weight1 otherwise.

## 4. All matching rivals

Assume b,d>=1. Enumerate the quotient by total number of cross edges, which for a rival with a relevant card differs from that of Q by -1,0,+1. Labels can always be chosen using one relevant card isomorphism.

Balanced H:
* Q-e (one fewer edge): only A by deleting an unmatched vertex in either endpoint block of e. Both endpoints have d+1 unmatched vertices; exactly 2d+2 A.
* Q+f (one more): only B by deleting a matched endpoint along f; at most 2(b+1) B.
* Q-e+f (same count) with distinct e,f: only A by deleting an endpoint along f, by Section 3, and its block must be incident to e. Distinct edges have at most one common endpoint block, with at most b+1 choices. Q itself is the target, not a rival.

Unbalanced H:
* Q-e: only A by deleting an unmatched vertex from l, at most d+2, and e must be incident to s.
* Q+f: only B by deleting a matched vertex along f from l, at most b+1.
* Q-e+f with distinct e,f: only A by deleting along f from l, at most b+1. A B card cannot occur since quotient total would force unmatched deletion and Q-e+f has a surplus or an extraneous weight1 edge and is not isomorphic to Q. For the complete b=1 case it has weight2, also not Q.
* Q: B by each of the d+1 unmatched vertices in l. A precisely by a deletion matched along ls, if ls is a base edge (b choices), so at most (b,d+1).

All counts are clipped by target capacities. Conversely each box of (1) is attained: Q-e in balanced sizes; Q+e in balanced sizes (d>=1 ensures capacity); Q-e+f for two distinct base edges e,f sharing one endpoint, with balanced sizes (the noncommon surplus endpoint has capacity by d>=1); and Q on unbalanced sizes with ls an edge (the small block still has room since d>=1). All rivals differ from target in block sizes or weighted quotient. Existence of e,f follows from r>=2.

Every feasible subdeck of size at most two is covered by (1). When b>=2, d>=1, so is every feasible triple: both mixed triples in (b,d+1), pure ones in pure boxes. This settles all remaining nonmatching rivals. If b=1 (complete R), the only potentially uncovered triple is 2A+B. A cross path on the three good vertices removes two external edges at its center and one at each leaf, and hence supplies at most one A (A has smaller cross count). A cross triangle removes two at each good vertex, so cannot supply both types. The triple 2A+B is therefore reconstructing, and the same classification applies for b=1.

To compute rn, the first reconstructing mixed vectors are (b+1,1) and (1,d+2), feasible because m>=3 and X=mrb,Y=md. Shorter pure A or pure B cannot escape the boxes: pure A threshold max(2d+2,b+1)+1 >=min(b+2,d+3); pure B threshold max(2b+2,d+1)+1 >=min(b+2,d+3). The largest ambiguous size is the largest clipped box sum, giving the stated arn.

## 5. Saturation and zero matching

If d=0 only A exists. The balanced Q-e rival gives two cards. The balanced Q-e+f rival with distinct e,f is impossible when f shares one endpoint with e (other endpoint over capacity), or when disjoint (two over capacity). The unbalanced Q-e rival gives at most two cards. The unbalanced Q-e+f rival yields at most b+1 A by the same uniqueness argument, and achieves b+1 as follows: choose path s-t-l in R; shrink block s by one and enlarge l by one, set quotient Q-st+tl. Row sums exactly equal the new block sizes. Deleting any of the b+1 endpoints of tl in l gives A, since deficit st is incident to s. This rival is not the target.

A nonmatching cross path on three good deletions cannot give three identical cards because the cross-edge counts differ. A nonmatching cross triangle cannot either: its three vertices belong to distinct blocks, so a rival with all three good is balanced. Denote the blocks i,j,k. In the card deleting the triangle vertex in k, the ij quotient weight is positive and not incident to the small block, hence equals b. Likewise ik and jk have weight b in H. Deleting the vertex in i therefore leaves two distinct weights b-1 at ij,ik. If b>=2, this contradicts the unique deficient edge of A. If b=1 and R is complete it gives two missing base edges, also impossible. Thus no nonmatching rival has three A cards. The largest common subdeck is b+1>=2 and rn=arn=b+2.

For b=0, all cards B have no cross edges. The unbalanced disjoint union rival gives c+1 cards; any matching rival with >=4 good deletions must be a disjoint union (balanced target or unbalanced, at most c+1) or have exactly one cross edge (at most two good deletions). Hence no larger ambiguous deck. This recovers the classical c+2 result.

## 6. Reproduction and scope

The accompanying [C++ checker](../sims/uniform_matching_cliques_agent45.cpp) independently enumerates every possible one-vertex extension of representatives of A,B for complete bases m=3,c=4,5,6, all feasible b, and m=4,c=4,b=0,1, as well as cyclic base C4,c=4,5,b=2. Recognition recovers all components of triangle edges and verifies block completeness, cross degree<=1, quotient counts and (for C4) the connected 2-regular support; it does not use the rival lemma to prune extensions. Reject isomorphic full targets, count all matching cards and compute maximal clipped multiplicity vectors. Total 2,056,192 labelled extensions, 14 parameter choices, PASS. The analytic proof above covers all parameters in its statement; finite checks are supplementary.

Sathiyabama–Monikandan, Discrete Math.349 (2026), 114881, DOI [10.1016/j.disc.2025.114881](https://doi.org/10.1016/j.disc.2025.114881), accessible Section 5 introduction explicitly defines the same construction at c=rb+1 over a vertex-transitive base (all cross edges globally matching). Full theorem text is unavailable; exact overlap in that d=1 slice is unresolved. The new statement includes d>=2 and saturation d=0 and gives arbitrary-rival full ambiguity and adversary numbers. Arc-transitivity rather than vertex transitivity suffices to guarantee the matched endpoint orbit. Do not claim external novelty for the overlapping slice, and do not claim a new original solved without checking the full source. The 2026 paper's closing question is too broad/ambiguous in the accessible preview to assign a separate verified count.
