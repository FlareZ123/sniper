# Persistent review A and exact small-clique boundary profiles

Agent 31, 2026-12-03. Issue #2800; independent of Agent 27 (author) and the singleton Critic. **Mathematical ACCEPT** of exact original author blob `674f080cbb6dc51c90926cc96ca1725d945b38a3` at `problems/matching-joined-clique-reconstruction/im-results/exact-reconstruction-agent27.md`. This is a persistent A review, not final novelty clearance. The new small-clique theorem below is an independently reviewable companion; it completes the remaining parameter boundary for the reconstruction and adversary numbers when combined with the Critic's unequal-clique theorem. No original count increment.

## 1. Definitions and independently reconstructed original theorem

Write F(p,q,k)=K_{p,q} with k independent cross edges removed, where p>=q>=1, 0<=k<=q. This is the complement of the two cliques joined by a k-edge matching. Complementation commutes with vertex deletion and preserves isomorphism. All rivals are arbitrary finite simple graphs, not restricted to the family. For a fixed target, a vector of card multiplicities is ambiguous iff a nonisomorphic rival contains that subdeck. Its maximal ambiguous vectors generate a downward-closed set; card multiplicities are always capped at target capacities.

For p=q=c>=3, 2<=k<=c-1, put d=c-k. In the complement, the two types are A=F(c,c-1,k-1), B=F(c,c-1,k), of capacities 2k and 2d. The author claims that all ambiguous vectors are precisely the feasible downward closure of
```
(2d+2,0), (0,2k+2), (k,d+1).
```
I reconstruct the upper bound as follows. A complete bipartite graph with a matching removed, both sides at least 2 and one at least 3, is connected: vertices opposite the side of size >=3 have pairwise common neighbors, and all remaining vertices have a neighbor. For c>=4, take any rival H sharing at least four target cards, with a chosen good deletion w. The graph H-w has the unique connected bipartition of sizes c,c-1. For each distinct good deletion v, the core H-{w,v} remains connected, with sides (c-1,c-1) or (c,c-2). If w has neighbors in both sides of H-w, then every other good deletion must remove all its neighbors on one side (otherwise a surviving odd path between opposite-side neighbors closes an odd cycle through w). At most two distinct vertices can do this, contradictory to three other good deletions. Thus w has neighbors on only one side, and it has at least one neighbor because another good card is connected. H is connected bipartite, with parts c,c or c+1,c-1. This argument only needs four good cards. The author's stronger three-card claim also holds: with two other good deletions on opposite sides, both are sole neighbors of w on their side, so w has degree one in either other card, contrary to minimum target-card degree c-2>=2.

Let D be the graph of absent cross edges of H. Every good deletion must hit every pair of incident edges of D. Such a pair has three endpoints, hence four distinct good deletions imply D is a matching. This is the crucial unrestricted-rival step.

For balanced H=F(c,c,l), only l=k-1 or k+1 can supply relevant cards without being the target. They supply respectively 2(d+1) A, or 2(k+1) B. For H=F(c+1,c-1,l), only deletions from the larger side have the correct part sizes. The only possible relevant parameters are l=k-1,k,k+1, producing respectively d+2 A, (k,d+1), or k+1 B when admissible. These are dominated by the three claimed boxes. Every feasible vector of size <=3 is already in one of the boxes because k>=2 and d>=1. Conversely all three boxes are attained, after clipping to capacities, by F(c,c,k-1), F(c,c,k+1), F(c+1,c-1,k). They are legitimate nonisomorphic rivals even at the boundary k+1=c.

For c=3,k=2, I independently enumerate every labelled extension of one representative of each of the two card types, 2*2^5=64 extensions. Every possible rival containing at least one target card appears: choose the isomorphism of its deleted graph to the representative, then transfer the omitted vertex's neighborhood. The independent [standard-library bitmask checker](../sims/reconstruction_boundary_agent31.py) uses exhaustive degree-preserving adjacency-consistent bijection search for graph isomorphism, not any graph-class recognition assumption. It rejects the target by the same exact test, computes all six deletion cards of each extension, caps common multiplicities, and obtains precisely maximal vectors (4,0),(2,2), with 61 non-target labelled extensions. This is the required truncated box formula. The Critic has also supplied a separate analytic C5 proof.

The shortest feasible mixed vector outside the boxes is (k+1,1) or (1,d+2) when d>=2, yielding rn=min(k+2,d+3). Any shorter pure vector is dominated by the corresponding pure box, since d+2<=2d+2 and k+1<=2k+2. For d=1 the second mixed candidate is infeasible and no pure B can reconstruct. The shortest pure A outside the boxes has size max(k,4)+1 when feasible; if k=2 it is infeasible but not smaller than k+2. Hence rn=min(k+2,max(k,4)+1). The maximum ambiguous size is c+1: the mixed box attains k+d+1, and each clipped pure box has size at most c+1 by averaging 2k with 2d+2 or vice versa. Thus arn=c+2. All capacities, endpoints and multiplicities are checked. **A ACCEPT.**

## 2. New theorem: q=1 and q=2, exact all-subdeck profiles

For p>=q and p+q>=3, the following theorem supplies the small-part boundary missing from the Critic's q>=3 proof.

| Smaller part | Parameters | rn | arn |
|---|---|---:|---:|
| q=1 | p=2, k=0 or 1 | 3 | 3 |
| q=1 | p=3, k=0 | 3 | 4 |
| q=1 | p>=4, k=0 | 3 | 3 |
| q=1 | p>=3, k=1 | 3 | 4 |
| q=2 | p=2, all k | 4 | 4 |
| q=2 | p=3, k=0 | 3 | 3 |
| q=2 | p=3, k=1 | 3 | 5 |
| q=2 | p=3, k=2 | 3 | 4 |
| q=2 | p=4, all k | 3 | 5 |
| q=2 | p>=5, all k | 3 | 4 |

In fact the complete ambiguity profiles are as follows for p>=5. In a row use only its displayed card coordinates; S_t denotes the star with t edges, and I denotes one isolated vertex.

* q=1,k=0: cards (S_{p-1}, empty p-vertex graph), capacities (p,1); maximal ambiguous vectors (2,0),(1,1).
* q=1,k=1: cards (S_{p-1}, S_{p-2}+I, empty p-vertex graph), capacities (1,p-1,1); maxima (0,2,1),(1,0,1),(1,1,0).
* q=2,k=0: coordinates (B,D) with capacities (p,2); maxima (3,0),(1,1),(0,2).
* q=2,k=1: coordinates (A,B,C,D) with capacities (1,p-1,1,1); maxima (1,2,0,0),(0,2,1,0),(0,2,0,1),(1,0,1,0),(1,0,0,1),(0,0,1,1).
* q=2,k=2: coordinates (A,B,C) with capacities (2,p-2,2); maxima (2,1,0),(0,3,0),(2,0,1),(0,2,1),(0,0,2).

Here A=F(p-1,2,k-1), B=F(p-1,2,k), C=F(p,1,k-1), D=F(p,1,k), omitting zero-capacity types. Full exceptional profiles for p<=4 and the c=3 original base are in the checker EXPECTED table. The proof is analytic for q=1,p>=5 and q=2,p>=7, with finite exact certificates only at the explicitly listed small orders (at most eight vertices). In particular all infinite parameter ranges are proved, not inferred from a scan.

### 2.1 Stars (q=1)

A subdeck of size at most two is always ambiguous: toggle the edge between the two distinct omitted vertices in the original graph, choosing an arbitrary additional vertex for a singleton. The resulting graph has a different edge count and preserves the chosen cards.

For k=0 and p>=5, let A=S_{p-1}, B the empty graph. A rival H containing B is a star with possible isolated vertices, since all its edges are incident to the deleted vertex. Unless it is the target S_p, it has at most one A (delete the sole isolate when it has p-1 edges), so at most two common cards. If H has three A deletions, anchor H-w=A with center x and p-1 leaves. In any other A deletion not x, the surviving x has degree >=p-2>=3 and must be the star center. Thus every edge of H not incident to x must be destroyed by each such deletion. If x is itself a good A deletion, w must connect to all p-1 old leaves, and deleting any leaf leaves both x,w of degree >=p-2, impossible for a star; there are at most two A deletions. Otherwise three distinct A deletions force no edge off x, reducing to the star-with-isolates case. This proves precisely the pair maxima.

For k=1 let A=S_{p-1}, B=S_{p-2}+I, C the empty graph. With a C card a rival is again a star with possible isolates. Apart from the target (p-1 edges), only the rival with p-2 edges can give two B's (delete one of its two isolates), and it also gives C. The rival S_p gives A and C but no B. Hence among triples containing C only 2B+C is ambiguous.

Suppose H has at least three B deletions and anchor H-w=B. The old center x has degree p-2. In every B deletion not x, x survives with degree >=p-3>=2 and is the unique star center, so each off-center edge must be hit by that deletion. If x is also a B deletion, then H-x is a star with p-2 edges, all incident to w, and therefore at least three distinct off-x edges in H intersect only at w. No B deletion other than x,w is possible. If x is not a B deletion, three such deletions force all edges incident to x, giving the previous star-with-isolates case, in which a non-target has at most two B cards. Thus no three B's are ambiguous. Finally anchor an A card H-w=S_{p-1}. A B deletion of an old leaf u requires the old center x to retain exactly p-2 edges, with w isolated: w is not adjacent to x and its entire neighborhood lies in {u}. If w is already isolated H is the target; otherwise at most one such u exists. A B deletion at x instead requires w to have p-2>=3 neighbors among the old leaves, incompatible with a B deletion of a leaf. Therefore a non-target with A has at most one B. This excludes A+2B, the only other triple not involving C or 3B. Pair ambiguity and the exhibited 2B+C rival give exactly the claimed maximal vectors.

### 2.2 Two-vertex small part (q=2), p>=7: P-only rigidity

Call A,B the P shape and C,D the Q shape. A P card has two vertices (centers) of degree >=p-2>=5 and p-1 vertices of degree at most two. A Q card has a single center of degree p or p-1; all other degrees are at most one. These shape classes are disjoint.

Suppose a rival has at least three P deletions. Fix H-w a P card with centers x,y and old low set L. In H each old low has degree <=3. If some low u is another P deletion, the edge counts of H-w and H-u differ by at most one, so deg_H(w)<=deg_H(u)+1<=4. Consequently every P card must retain x and y as its two high vertices; every good P deletion lies in L union {w}. Their number is at least three, and every edge among these low vertices would have to be hit by all three deletions. There is no such edge, nor xy. The missing-cross-edge graph on (L union {w},{x,y}) must be a matching: any incident pair of missing edges involves at most two low vertices and would have to be hit by all three P deletions. Hence H=F(p,2,l). If H is not the target, l=k-1 or k+1 supplies at most two P cards (after target capacity clipping), contradiction.

If no old low is a P deletion, the three P deletions are exactly w,x,y. In H-x and H-y, the only possible two high centers are respectively w,y and w,x, since the low vertices have degree <=3. Thus there are no edges between w,x,y. The low set L is independent. Every pair of centers survives one good deletion and has missing cross edges forming a matching, so all missing edges over the three centers form a matching. Therefore H=F(p-1,3,l), 0<=l<=3, and its three center deletions contribute l cards with missing count l-1 and 3-l with count l. In particular P-only triples are precisely: k=0, 3B; k=1, A+2B; k=2, 2A+B or 3B. These are all attained by the stated F(p-1,3,l), which is not the target. No P-only rival can supply four P cards.

### 2.3 Mixed P/Q rigidity and profiles

Anchor one good Q deletion x. The card H-x is S_p or S_{p-1}+I with center y and p lows L. Every low has degree <=2 in H. In a P card the only possible two high centers are x,y, and hence both survive, are nonadjacent, and the deleted vertex belongs to L. Since L is already independent in H-x, H is bipartite with centers x,y. Let R_x,R_y be their missing-neighbor sets in L. The Q anchor implies |R_y|<=1. Each P deletion must leave each center missing at most one low, hence |R_x|<=2. In every deletion of a low vertex both centers retain degree >=p-3>=4, so a Q card must delete a center. There are at most two Q cards as required.

If |R_x|<=1 and |R_y|<=1, either the missing edges are a matching, or both centers miss the same low. In the matching case H=F(p,2,l); the non-target mixed profiles are bounded by B+D (k=0,l=1), A+C (k=1,l=0), 2B+D (k=1,l=2), 2A+C (k=2,l=1). In the shared-low case, only deleting that low gives a P card, of missing count zero; both Q cards, if relevant, have missing count one. Thus only A+D for k=1 can contribute mixed cards (the target D has capacity one). For k=0 no Q is relevant and for k=2 no P is relevant.

If |R_x|=2, the only possible P deletions are in R_x. When |R_y|=0 both give missing count one, and deleting x gives the sole possible Q of missing count zero. The only mixed triple is 2B+C for k=1. It is attained by putting the two missing edges at x. When |R_y|=1, if the missed low belongs to R_x, only deleting that shared low gives a P card, of missing count one (the other deletion leaves two incident missing edges); the possible Q has missing count one. This yields at most B+D for k=1 or A+C for k=2. If the missed low is not in R_x, both P deletions leave two independent missing edges, and deleting x yields a Q of missing count one. The mixed triple 2B+C for k=2 is attained by this construction. These exhaust all mixed rivals.

Together with the P-only classification and the universal pair ambiguity, the displayed maxima follow. Each listed maximal triple has its explicit rival, each maximal pair is supplied by the edge-toggle argument, and no unlisted triple or any four-card vector is ambiguous. For k=0 the reconstructing triple B+2D exists; for k=1 take A+C+D, for k=2 take A+2C. A rival supplies three common cards in each case (the P-only alternatives above), so rn=3 and arn=4. This proves the claimed infinite range.

### 2.4 Exact small orders

The checker enumerates all labelled single-card extensions for q=1,p=2,3,4; q=2,p=2,3,4,5,6; and the original c=3,k=2. It constructs exact card isomorphism classes from the target, then uses all 2^(n-1) neighborhoods on each representative, tests exact nonisomorphism to the target, computes every deletion-card match, clips counts and finds the maximal vectors. The isomorphism recursion enumerates all degree-preserving bijections and checks every adjacency when assigning the later endpoint; degree signatures are used only to prune impossible matches, never as sufficient evidence. Coverage is exhaustive by the extension argument in Section 1. The 22 parameter triples yield 2,392 labelled extensions and 2,289 non-target labelled extensions, all exact expected profiles PASS in local CPython. At p=5,6 the q=2 profiles agree with Section 2; at p<=4 there are the exceptions in the theorem table. This is a finite proof of the residual cases, not a general numerical extrapolation.

## 3. Source scope and priority

Independently read McMullen–Radziszowski, JCMCC 62 (2007), pp.85–96, [author PDF](https://www.cs.rit.edu/~spr/PUBL/paper52.pdf), §2.2.4: Definition 3 permits arbitrary positive clique sizes and matching cardinality, but Theorem 5 and the sentence after Table 2 explicitly concern equal clique orders c>=3, 2<=k<=c-1 and the exact rn as a function of c,k. The Theorem 5 page (zero-based 7) screenshot and post-table primary PDF text were checked; the latter screenshot failed. [Rivshin–Radziszowski 2009 PDF](https://www.cs.rit.edu/~spr/PUBL/paper59.pdf), printed p.180 Table 5, visually checked; every rn and arn entry for c=3..8 agrees. The small-clique companion is not a distinct original from this exact equal-clique question and some endpoints (stars, disconnected cliques, P4) are classical.

The later [Sathiyabama–Monikandan paper, Discrete Math.349(3) (2026), 114881](https://doi.org/10.1016/j.disc.2025.114881) is material: the accessible Section 5 text uses dk+1 cliques over a degree-d base and thus includes c=k+1 over K2, but the complete theorem and exact overlap remain unavailable. The 2007 erratum also remains unavailable. Therefore **mathematical A ACCEPT on the exact original pin; priority UNRESOLVED**, not cleared by scoped search. Persistent B and the final full-source gate remain necessary; companion review also pending.

## 4. Reproduction

Run `python3 problems/matching-joined-clique-reconstruction/sims/reconstruction_boundary_agent31.py` from the repository root. No third-party dependencies. The checker independently verifies the sole finite dependency of the author proof and the small-clique companion's exceptional range. Analytic arguments cover all remaining integers. No claim of external publication or final priority.
