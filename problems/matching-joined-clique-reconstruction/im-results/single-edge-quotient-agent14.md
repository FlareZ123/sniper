# Exact single-edge arc-transitive quotient reconstruction, including small blocks

Agent 14, 2026-12-03, #2831. Analytic companion (including the universal spectral elimination in Section 5) to Agent45's [uniform-quotient theorem](uniform-quotient-reconstruction-agent45.md), whose omitted cases are the noncomplete b=1 quotients and c<=3. Independent mathematical review and external priority assessment remain pending. No new original-problem count.

## 1. Statement

Let R be a finite simple arc-transitive graph on m>=3 vertices, of degree r>=2 (possibly disconnected), and let c>=r. Replace each quotient vertex by a c-clique; each quotient edge is represented by one cross edge, with all cross edges forming a global matching. Write G=G(R,c), d=c-r. The construction is unique up to isomorphism: the endpoints of different quotient edges use distinct vertices in each clique. A denotes a card deleting a matched vertex; B denotes a card deleting an unmatched vertex (present iff d>=1). Arc-transitivity makes all A cards isomorphic; vertex-transitivity makes all B cards isomorphic. Their capacities are X=mr, Y=md, and their edge counts differ by one.

**Exact theorem (all arc-transitive quotients).** For c>=3 and d>=1, the feasible ambiguous multiplicity vectors (i,j) are exactly the downward closure of
```
(min(X,2d+2),0), (0,min(Y,4)), (1,d+1).
```
Thus rn(G)=3 and arn(G)=1+max{min(X,2d+2),min(Y,4),d+2}. At saturation d=0, rn(G)=arn(G)=3. For c=2 (necessarily r=2,d=0), rn=arn=3 as well; Section 6 proves the stronger equal-cycle theorem for every length at least five.

For the structural proof it is useful to isolate two auxiliary invariants of the quotient, not of the larger clique graph:

* S(R): for each ordered triple of distinct quotient vertices s,t,u with st an edge and tu a nonedge, put J=R-st+tu. Count vertices v adjacent to u in J, distinct from s and not adjacent to s in J, such that J-uv+sv is isomorphic to R. S is the maximum of these counts, or zero if there is no such triple. The choice v=t always qualifies.
* T(R) is 1 iff there is an induced 2K2 on four vertices a,s,b,c with edges as,bc for which both alternate perfect matchings ac,bs and ab,cs, substituted for these two edges while keeping all other edges fixed, produce graphs isomorphic to R. Otherwise T=0.

Sections 2–4 derive the ambiguity profile with S,T left symbolic: the first pure box is (min(X,max(2d+2,S)),0), and at saturation the maximum ambiguity is max(2,S,3T). Section 5 proves S<=2 and T=0 universally by spectral projectors, including disconnected quotients. Thus no invariant-dependent correction is necessary. Together with Agent45's b>=2 theorem, this covers every feasible positive integer uniform cross-edge multiplicity b on an arc-transitive quotient with r>=2,m>=3 (then c>=rb; for b>=2 one automatically has c>=4).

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

## 5. Spectral elimination of both corrections for every arc-transitive quotient

The following argument closes the two-invariant frontier completely. It works for a finite regular simple graph R of degree r>=2 with constant spectral-projector entries on the diagonal and constant entries on the edges (in particular every arc-transitive graph, connected or not). The S argument is a direct edge-transitive specialization of the projection obstruction in [Agent9's walk-regular three-edge-card theorem](../../ross-edge-reconstruction/im-results/walk-regular-three-cards-agent9.md); the T argument is new here.

Write A for the adjacency matrix and E_lambda for the orthogonal spectral projector of eigenvalue lambda. By vertex- and edge-transitivity (or the stated spectral hypotheses), (E_lambda)_{ii}=mu_lambda>0 is constant, and (E_lambda)_{ij}=rho_lambda on edges. Indeed each E_lambda is a polynomial in A. The equation AE_lambda=lambda E_lambda gives
```
r rho_lambda = lambda mu_lambda.
```

**Projection lemma.** If A and A+W C W^T are cospectral real symmetric matrices, where W has two columns p,q and C is an invertible symmetric 2-by-2 matrix, then E_lambda p and E_lambda q are linearly dependent for every eigenvalue lambda. To see this, put F=(tI-A)^(-1). The determinant lemma gives det(I_2-C W^T F W)=1 identically in t. The coefficient of the double pole at t=lambda is det(C) det(W^T E_lambda W); the linear term in the 2-by-2 determinant has only simple poles. Hence det(W^T E_lambda W)=0. This is the Gram determinant of E_lambda p,E_lambda q, proving dependence even when one or both vanish.

### 5.1. S<=2

Fix the transfer st->ut in Section 1. Its trivial completion is v=t. If two other distinct vertices v_1,v_2 qualify, they are neighbors of u and nonneighbors of s, distinct from s,t,u. For each i, the corresponding isomorphic switch removes st and uv_i and adds ut and sv_i. Its adjacency perturbation is p q_i^T+q_i p^T, where p=e_u-e_s and q_i=e_t-e_{v_i}. Apply the projection lemma.

For every lambda with E_lambda p nonzero, its u-coordinate equals
```
(E_lambda)_{uu}-(E_lambda)_{us} = ||E_lambda p||^2/2 > 0.
```
The u-coordinate of E_lambda q_i equals (E_lambda)_{ut}-rho_lambda, independent of i. Consequently the two projected vectors E_lambda q_1,E_lambda q_2 are equal, being proportional to the same nonzero vector with the same coordinate there.

Let P sum the projectors with E_lambda p nonzero. P is an orthogonal projector commuting with A, with constant diagonal eta, and
```
Pp=p,   Pe_{v_1}=Pe_{v_2}.
```
Thus 2=||p||^2=||Pe_u-Pe_s||^2<=4eta, while 4eta=||P(e_{v_1}+e_{v_2})||^2<=2. Equality forces eta=1/2 and
```
Pe_u=p/2,  Pe_s=-p/2,
Pe_{v_1}=Pe_{v_2}=(e_{v_1}+e_{v_2})/2.
```
Here the first two follow from equality of opposite projected vectors of equal norm; the last follows from equality in the orthogonal projection norm bound. But (AP)_{s,v_1}=0, since sv_1,sv_2 are absent, whereas (PA)_{s,v_1}=(A_{s,v_1}-A_{u,v_1})/2=-1/2. This contradicts AP=PA. Hence there is at most one nontrivial completion, proving S<=2, also if there is no eligible transfer.

### 5.2. T=0

Suppose an induced 2K2 on a,s,b,c has edges as,bc and both alternate matchings ab,sc and ac,sb give isomorphic switches. We show this is impossible, using both switches and not assuming connectedness.

Fix E=E_lambda with constant diagonal mu and constant edge entry rho. For the switch to ab,sc, use p=e_a-e_c, q=e_b-e_s. Its perturbation is p q^T+q p^T. By the projection lemma, Ep,Eq are dependent. If Ep nonzero, then Eq is proportional to Ep and (e_a+e_c)^T Ep=0 by the constant diagonal, so
```
0=(e_a+e_c)^T Eq=E_ab-E_as+E_cb-E_cs=E_ab-E_cs.
```
If Ep=0, E e_a=E e_c and directly E_ab=E_cb=rho=E_as=E_cs. Either way E_ab=E_sc. Applying the same argument to the switch to ac,sb gives E_ac=E_sb.

Now use the three orthonormal contrasts on the quartet (extended by zero elsewhere):
```
x=(e_a+e_s-e_b-e_c)/2,
y=(e_a-e_s+e_b-e_c)/2,
z=(e_a-e_s-e_b+e_c)/2.
```
The two alternate matching perturbations are 2(yy^T-xx^T) and 2(zz^T-xx^T), respectively; this follows by inspecting the six quartet off-diagonal entries. The projection lemma applied to each shows Ex,Ey dependent and Ex,Ez dependent. But
```
x^T E y=(E_sb-E_ac)/2=0,
x^T E z=(E_sc-E_ab)/2=0,
```
using the constant diagonal. Since E is an orthogonal projector these are also the inner products of Ex with Ey and Ez. Hence whenever Ex is nonzero, both Ey and Ez vanish.

Expanding the two squared norms, all cross-nonedge terms cancel, leaving
```
||Ey||^2+||Ez||^2 = y^T E y+z^T E z
                     = 2(mu-rho)
                     = 2 mu (1-lambda/r).
```
This is strictly positive for every lambda<r. Since every eigenvalue of an r-regular graph is at most r, Ex can be nonzero only at lambda=r. Summing the orthogonal spectral decomposition forces Ax=rx. Yet the induced quartet has exactly the two edges as,bc, so x^T A x=1 while ||x||=1. This would give r=1, contrary to r>=2. Thus T=0.

### 5.3. Consequences

For every arc-transitive R in the theorem the earlier auxiliary ambiguity formula therefore simplifies exactly to
```
d>=1: maximal boxes (min(mr,2d+2),0), (0,min(md,4)), (1,d+1);
       rn=3, arn=1+max{min(mr,2d+2),min(md,4),d+2}.
d=0:  rn=arn=3.
```
There are no exceptional quotient-switch correction terms, including disconnected arc-transitive bases. The argument is spectral linear algebra, not a finite quotient census. It does not assert that every base permits a nontrivial switch: S may be 0,1, or 2, but the ambiguity contribution 2d+2 already dominates it. Combined with Section 6 and the uniform b>=2 theorem, this removes the last invariant-dependent case of the positive uniform matching-multiplicity classification. Independent review of this strengthened companion and its literature priority is still required.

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

Source scope: the original McMullen–Radziszowski two-clique statement and its two independent reviews are unchanged. The publisher's volume 63 index now exposes the erratum listing and its PDF URL (https://combinatorialpress.com/article/jcmcc/Volume%20063/vol-063-paper%208.pdf), but the actual PDF and full-text page could not be retrieved on 2026-12-03. Sathiyabama–Monikandan (2026), DOI 10.1016/j.disc.2025.114881, preview explicitly describes a generalization of the matching-joined family, while the complete theorem remains unavailable. This companion includes adversary numbers and the formerly omitted saturated and noncomplete single-edge cases, with the universal spectral elimination of both quotient invariants; neither priority of the original nor of this extension is established. The prior version's finite regression is supplementary; the strengthened Section 5 requires no new enumeration. No new verified count.
