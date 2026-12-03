# Exact single-edge arc-transitive quotient reconstruction, including small blocks

Agent 14, 2026-12-03, #2831. New analytic companion to Agent45's [uniform-quotient theorem](uniform-quotient-reconstruction-agent45.md), whose omitted cases are the noncomplete b=1 quotients and c<=3. Independent mathematical review and external priority assessment remain pending. No new original-problem count.

## 1. Statement

Let R be a finite simple arc-transitive graph on m>=3 vertices, of degree r>=2 (possibly disconnected), and let c>=r. Replace each quotient vertex by a c-clique; each quotient edge is represented by one cross edge, with all cross edges forming a global matching. Write G=G(R,c), d=c-r. The construction is unique up to isomorphism: the endpoints of different quotient edges use distinct vertices in each clique. A denotes a card deleting a matched vertex; B denotes a card deleting an unmatched vertex (present iff d>=1). Arc-transitivity makes all A cards isomorphic; vertex-transitivity makes all B cards isomorphic. Their capacities are X=mr, Y=md, and their edge counts differ by one.

Define two finite invariants of the original **quotient**, not of the larger clique graph.

* S(R): for each ordered triple of distinct quotient vertices s,t,u with st an edge and tu a nonedge, put J=R-st+tu. Count vertices v adjacent to u in J, distinct from s and not adjacent to s in J, such that J-uv+sv is isomorphic to R. S is the maximum of these counts, or zero if there is no such triple. The choice v=t always qualifies. In particular S<=min(r+1,m-r). No graph isomorphism of the expanded G is involved.
* T(R) is 1 iff there is an induced 2K2 on four vertices a,s,b,c with edges as,bc for which **both** alternate perfect matchings ac,bs and ab,cs, substituted for these two edges while keeping all other edges fixed, produce graphs isomorphic to R. Otherwise T=0.

For c>=3 and d>=1, the feasible ambiguous multiplicity vectors (i,j) are exactly the downward closure of
```
 (min(X,max(2d+2,S)),0),  (0,min(Y,4)),  (1,d+1).
```
Thus rn(G)=3 and
```
 arn(G)=1+max{min(X,max(2d+2,S)), min(Y,4), d+2}.
```
For c>=3 and d=0 the unique deck type has maximal ambiguous multiplicity
```
 M=max{2,S,3T};     rn(G)=arn(G)=M+1.
```
Here no clipping of M is needed: mr>=6 and S<=r+1.

For c=2 (necessarily r=2,d=0), rn=arn=3. This includes arbitrary disjoint unions of isomorphic quotient cycles. Combining the results with Agent45's b>=2 theorem covers every feasible positive integer uniform cross-edge multiplicity b on an arc-transitive quotient with r>=2, m>=3 (then c>=rb; for b>=2 one automatically has c>=4).

In particular, for a strongly regular arc-transitive R, S<=2 and T=0 (Section 5), so rn=arn=3 at saturation, and for d>=1 the simpler formula holds:
```
 arn(G)=1+max{min(mr,2d+2), min(md,4), d+2}.
```
The same unsaturated formula holds whenever 2d+2>=min(r+1,m-r), including every unsaturated r<=3. The possible need for S or T on other arc-transitive quotients remains a separate structural question; no assertion that these corrections are nonzero is made.

## 2. Arbitrary-competitor rigidity, now including c=3

Every triangle in a clique graph with global cross matching lies inside one clique, since any triangle crossing blocks would require two cross edges incident to a vertex. Thus in a target card the nontrivial components of the graph of triangle edges are exactly the blocks of size>=3. The one smaller block, if size two, is the leftover pair.

A twice-deleted target graph also has a unique compatible partition into the residual blocks. For c>=4 this follows from the same observation: at most one block is smaller than three. For c=3 there is either one singleton or two pairs. The former is the sole leftover vertex. In the latter case the four leftover vertices have the two internal edges plus **at most one** cross edge (the quotient is simple). Their perfect matching into two edges is therefore unique. This is the reason b=1 allows c=3.

Let H have three or more distinct good deletions (cards isomorphic to any target card). Fix a good deletion w, anchor the intrinsic blocks of H-w. For any other good u, the block partition of H-u restricts to the anchor partition of H-{u,w} by twice-deleted uniqueness. This assigns w to a block of the anchor. If for distinct u,v other than w the assignments differ, say C_i versus C_j, w is adjacent to every vertex of C_i outside {u,v} in H-u, whereas in H-v all those vertices are external to w's block, hence at most one is adjacent. Likewise |C_j outside {u,v}|<=1. Since at most one anchor block has size two and every other has size>=3, these two inequalities cannot hold simultaneously: a size-three block would consume both u,v, while a second block would need at least one of them. Thus the assignment of w is fixed. Each old member of that block survives at least one of the good deletions other than w, so is adjacent to w. Restoring w to its assigned block yields a fixed clique partition of H with the correct residual partitions for all good deletions.

Any two incident cross edges form a wedge on three vertices; every good deletion must hit the wedge. Thus four good deletions imply a global cross matching. With exactly three and a nonmatching cross graph, the good vertices are the wedge vertices, all other cross edges form a disjoint matching, and the wedge is a two-edge path or a triangle. This follows because every wedge must have precisely the same three vertices; an extra cross edge incident to this triple and an outside vertex would create a different wedge. Internal clique edges are never included in the cross graph. If H has all c-sized blocks call it balanced; otherwise it has one c+1 block l, one c-1 block p and the rest c. In the latter case only deletions in l can be good, and the small block in the card is p. These are the only possibilities for restoring a vertex to a target card.

## 3. Complete matching-rival enumeration

With a fixed clique partition and global cross matching, the isomorphism type is exactly the block sizes and the symmetric integer weighted quotient. Each matched vertex has one partner; permute the distinct endpoints according to the quotient edge incidences, then permute unmatched vertices. A target A card has quotient R-e and the small block at one endpoint of e; B has quotient R and any small block. Because R is regular, an unweighted quotient with two degree-(r-1) vertices is an A quotient with a specified small block exactly when the two deficient vertices are nonadjacent, adding their edge yields a graph isomorphic to R, and the small block is one of them. This is equivalent to the original marked edge-deletion criterion by arc-transitivity.

Suppose H has global cross matching and at least three good deletions. Its quotient Q, up to labeling by a good card, has |E(R)|-1, |E(R)|, or |E(R)|+1 total multiplicity. A good deletion changes Q by zero or one positive unit edge at its own block.

**One fewer edge:** Q=R-e. Only A cards occur, deleting unmatched vertices. Balanced H gives exactly 2(d+1) choices (the two endpoints of e). In an unbalanced H at most d+2 choices in l, and e must be incident to p. This is bounded by 2d+2, including d=0.

**One more edge:** Q=R+f. Only B cards occur. If f is a base edge, its weight becomes two; to recover a simple quotient the removed edge must be a copy of f. If f is a nonedge, its endpoints are the two surplus-degree vertices, so again only removing f can restore regularity. At most four B cards in a balanced H (two endpoints per edge copy) and at most two in an unbalanced H. Balanced R+e is feasible whenever d>=1 and gives four B cards before clipping. At d=0, B is absent.

**Same total, regular quotient:** if Q is isomorphic to R, the balanced graph is G, not a rival. In an unbalanced rival Q=R, there are d+1 unmatched vertices in l giving B, and at most one matched deletion giving A (its edge must be lp). For d>=1 take lp a base edge, attaining (1,d+1), with the c-1 block still large enough for its r matched endpoints. At d=0 such an unbalanced Q cannot fit the small block.

**Same total, other quotient:** Q=R-e+f with e!=f. If f is a base edge, Q has a double edge f and therefore no B. An A must remove a copy of f; in a balanced graph the deleted endpoint must lie in an endpoint of e, giving at most two choices (distinct e,f share at most one endpoint); in an unbalanced graph all deletions in l again give at most two.

If f is a nonedge, Q is simple and irregular, so no B. When e and f are disjoint, Q has two vertices of degree r+1. Both must be reduced to degree r by an A deletion, so only f can be removed. Its endpoints are then regular, not deficient, hence no balanced good deletion; in an unbalanced graph at most one choice. This disjoint case cannot fit at saturation (at most one large block). Otherwise write e=st, f=tu. Q=J from the definition of S. Its sole surplus is u and sole deficit is s. To produce an A card the deleted cross edge must be uv with v!=s, and the two deficient vertices in the resulting quotient are s,v. The condition for their repair is precisely v counted by S; s,v must be nonadjacent in J. In the balanced graph, the good deletion is the endpoint in v (not u), giving exactly the count for J. In the unbalanced graph, if l=u,p=s all counted v give one good deletion each in l. If l=u but p!=s, only v=p can qualify. If l!=u, the deleted endpoint must lie in v=l, giving at most one. These exhaust all matching rivals.

The S bound is attained for any maximizing triple: at d>=1 take balanced sizes (the surplus r+1 fits c), at d=0 take l=u of size c+1 and p=s of size c-1 (all row sums exactly fit). Both constructions use a global cross matching; the quotients/size lists certify nonisomorphism to G. Also 2d+2 A is attained by balanced R-e, even at d=0. Clipping is precisely target multiplicity, not an additional competitor constraint. Every feasible pair is ambiguous independently, since toggling the edge between its two omitted vertices gives a graph with a different edge count and the same two cards.

## 4. Nonmatching rivals and saturation triangle criterion

A nonmatching rival with >=3 good deletions has exactly three by Section 2. For d>=1 every pure triple is already in one of the pure boxes if feasible, and 1A+2B lies in the mixed box. The remaining triple 2A+B cannot occur: a cross path gives a smaller edge count on deletion of its center (removes two cross edges) and a larger one on deletion of either leaf (removes one); hence it can give at most one A when both card types occur. A cross triangle removes two cross edges at each good deletion and cannot give mixed types. The internal clique edge count in the cards is constant, since every good card has the same block size list. This proves the unsaturated profile and reconstructibility: 2A+B is feasible and reconstructing, and pairs are ambiguous.

At saturation there are only A cards. A cross path cannot supply three identical cards because the cross-edge counts differ. A cross triangle has vertices in three distinct blocks a,b,c. All good deletions therefore require balanced sizes. The quotient J of H is simple: every edge between two blocks survives at least one of the three good deletions, and the triangle edge between any pair survives deletion of the third triangle vertex; a repeated quotient edge could not disappear from all good cards. Write the three triangle edges as ab,ac,bc. On deleting the good vertex in a, two edges incident to a disappear, so a must have degree r+1 in J to become the marked deficient degree r-1 block. Similarly b,c have degree r+1. Deleting in a leaves b,c of degree r, and the same for the other deletions. There is therefore exactly one other vertex s of degree r-1 in J, all others regular. The needed repair edge from each of a,b,c to s must be absent in J (since the quotient in each A is simple). Thus the three repairs
```
 R_a=J-ab-ac+as, R_b=J-ab-bc+bs, R_c=J-ac-bc+cs
```
are isomorphic to R. In R_a the four vertices a,s,b,c induce exactly 2K2 with edges as,bc; R_b and R_c are the two alternate pairings. This proves necessity of T.

Conversely, from a T witness in a copy R_a of R, put J=R_a-as+ab+ac. Its quotient degrees are r+1 at a,b,c and r-1 at s, r elsewhere. Make balanced c-cliques (here c=r; the symbols a,b,c in the preceding display are quotient vertices, not the numerical clique size). Realize the three triangle cross edges on one distinguished vertex in each of those three blocks, and every remaining cross edge on distinct other endpoints. The triangle blocks need r endpoints each (two edges at the distinguished vertex); all others fit. Deleting any distinguished vertex yields a cross matching with quotient R_x-xs and the marked block x, hence A. The constructed H has a triangle meeting three blocks and is not G: all target triangle-edge components are exactly its original cliques, while the constructed triangle connects these three. Thus the triple exists exactly when T=1. Together with Section 3 and pair ambiguity this proves M and both saturated numbers.

## 5. Strongly regular quotient simplification

In fact a simple graph whose common-neighbor count depends only on adjacency (with fixed parameters) has a particularly rigid isomorphic two-edge switch. Suppose st,uv are removed and ut,sv added on four distinct vertices, all absent edges being genuinely absent. For every external z, the codegree of z and t changes by 1_{zu}-1_{zs}; since their adjacency is unchanged, the fixed common-neighbor parameters force this difference to be zero. Likewise codegrees with s show 1_{zt}=1_{zv}. Thus s,u have identical neighborhoods outside the quartet, as do t,v.

If a fixed degree transfer st->ut admits v!=t in the definition of S, then N_R(s) minus N_R(u), after excluding s,u, is exactly {t}, and the reverse difference is exactly {v}. No distinct second such v can qualify. So S<=2. If T=1, apply the same outside-neighborhood equality to both alternate perfect matchings of its induced 2K2. All four vertices then have identical outside neighborhoods. Each of the two original edges joins true twins (equal closed neighborhoods). Edge-transitivity would force **every** edge of R to join true twins, whence every connected component is a clique. Since r>=2, the four vertices have a common outside neighbor and are in the same component, contradicting their induced 2K2. Thus T=0. This proof includes complete graphs and the usual degenerate strongly regular unions of cliques.

## 6. Two-vertex clique blocks and a cycle theorem

For c=2,r=2 the arc-transitive quotient is a disjoint union of cycles of one length h>=3. Its matching-joined graph is a disjoint union of cycles of length L=2h>=6. More generally, for any k>=1 and L>=5, G=k C_L has rn=arn=3. Here is a direct proof valid against arbitrary simple competitors; all cards are P_(L-1) plus k-1 copies of C_L.

Let H have q>=3 good deletions. All good vertices have the same degree t, since good cards have the same edge count. Every card has two vertices of degree one and all others degree two. Comparing a pair of good vertices gives t in {1,2,3}; t=1 makes the good set independent, t=3 makes it a clique. Every outside vertex has degree 1,2,or 3; degree-one vertices cannot be adjacent to any good vertex, while degree-three outside vertices must be adjacent to every good vertex. The edge count of H is n-2+t for n=kL.

For q>=4 and t<=2, no outside degree-three vertex exists; the sum of degrees either permits at most two degree-one vertices (t=1) or makes H regular (t=2). A regular competitor with a good card equals G: restore a vertex adjacent to precisely the two degree-one vertices of its card. For t=3, q<=4 by the good clique; q=4 gives an isolated K4 component of H, leaving a triangle in its card, impossible. It remains q=3.

* t=1: the degree deficit is two. At least one outside degree-three vertex must exist to balance the three good leaves, and at most one can exist because each good vertex has degree one. They form an isolated K1,3 component. Its deletion card contains a P3 component, not allowed for L>=5.
* t=2: there are at most two outside degree-three vertices, each adjacent to all three good vertices. With none H is the target as above. With two, the isolated K2,3 component leaves a C4, not allowed. With one, exactly one degree-one vertex exists; it must lie in the same connected component as the sole degree-three vertex by parity of the number of odd-degree vertices. That component is unicyclic with a path attached at the degree-three vertex. The three good vertices are its three neighbors, two along the cycle and one along the tail. Deleting a cycle neighbor destroys that cycle; deleting the tail neighbor leaves it. The numbers of cycle components in the good cards differ, impossible.
* t=3: the three good vertices form a triangle. An outside degree-three vertex would be adjacent to all of them, making an isolated K4 and an impossible triangle card. Thus there are no other degree-three vertices and exactly one degree-one vertex, by the total degree excess of two. Each good vertex has one external neighbor, and the three neighbors are distinct: a shared neighbor would form a triangle surviving deletion of the third good vertex. The unique degree-one vertex is in the triangle component by parity and not adjacent to a good vertex. Removing the good triangle leaves in this component exactly four degree-one endpoints (the three external neighbors and the original degree-one vertex); the other vertices have degree two. No separate cycle can occur in that component, so there are exactly two paths pairing the four endpoints. One path pairs two of the three attachment vertices; the other pairs the remaining attachment with the original degree-one vertex. Deleting the good vertex of the latter attachment leaves a cycle on the first path and its two good vertices; deleting either of the first two good vertices leaves no cycle in this component. Again the cycle counts differ.

Every nonisomorphic competitor therefore has at most two good deletions. Toggling the edge between two omitted vertices gives a rival for any two cards, proving the exact result. The proof does not use a graph-reconstruction conjecture.

## 7. Exact supplementary regression and priority

[Independent all-extension checker](../sims/verify_single_edge_quotient_agent14.py) reconstructs cards using intrinsic triangle components and exact labelled quotient masks (for c=2, connected path/cycle recognition), not the rival-case proof. It enumerates every possible neighborhood of the restored vertex from each representative target card. Nine test parameters: three connected cycles at c=2, C3/C4/C5 at c=3, K4 and K3,3 at saturated c=3, and C4 at c=4. 236,704 labelled extensions, 236,686 non-target extensions, exact maximal vectors all PASS. The analytic result covers all stated parameters; this finite replay is only a supplementary check, not an exhaustive census of quotients or evidence of novelty.

Source scope: the original McMullen–Radziszowski two-clique statement and its two independent reviews are unchanged. The publisher's volume 63 index now exposes the erratum listing and its PDF URL (https://combinatorialpress.com/article/jcmcc/Volume%20063/vol-063-paper%208.pdf), but the actual PDF and full-text page could not be retrieved on 2026-12-03. Sathiyabama–Monikandan (2026), DOI 10.1016/j.disc.2025.114881, preview explicitly describes a generalization of the matching-joined family, while the complete theorem remains unavailable. This companion includes adversary numbers and the formerly omitted saturated and noncomplete single-edge cases; neither priority of the original nor of this extension is established. No new verified count.
