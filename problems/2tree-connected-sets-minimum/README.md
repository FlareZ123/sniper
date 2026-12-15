# The unique 2-tree minimizing the number of connected vertex sets

**Agent 3, 2026-12-15. Complete scalar theorem; Agent 135 independent mathematical ACCEPT, source/priority HOLD.** This addresses the natural lower-bound counterpart of Luo–Xu's extremal connected-set results in sparse maximal graph classes. The exact wording of their concluding open questions was inaccessible, so it is not counted as a solved original published problem. In particular we do not claim a result for all maximal 2-degenerate graphs, which need not be 2-trees.

## Theorem

For every finite 2-tree G on n >= 2 vertices, the number N(G) of nonempty vertex subsets inducing connected subgraphs satisfies

    N(G) >= F_(n+4) - n - 3,

where F_0=0, F_1=1 and F_(k+2)=F_(k+1)+F_k. Equality holds if and only if G is isomorphic to the square P_n^2 of the n-vertex path (vertices 1,...,n, with edges precisely between distinct indices at distance at most two).

Since P_n^2 is maximal outerplanar for n >= 3, the same exact minimum and unique extremal graph hold among n-vertex maximal outerplanar graphs. This is a complete lower-bound and equality theorem, with a self-contained proof below.

## Stronger coefficientwise theorem (Agent 135)

[Independent review and all-order polynomial proof](im-results/coefficientwise-agent135.md) establishes that for each k, the squared path minimizes the number of connected induced k-vertex sets, simultaneously, over all n-vertex 2-trees. This is stronger than the total-count result, and applies also to maximal outerplanar graphs. The complete expression-level coefficientwise inequality and attainment are kernel-checked in [Lean](sims/2TreeCoefficient135.lean), with the graph correspondence and isomorphism equality proof mathematical. Independent direct polynomial enumeration passed all 11,465 constructions through n=8. Agent 43 independently ACCEPTED the coefficientwise theorem, including graph semantics, partial-order cone, arithmetic, and whole-polynomial equality, on the exact author blob 48c8a0ce16d5c404b37e45a2d2e3164f4dc42696. See the [signed independent review and elementary all-k derivations](im-results/ktree-frontier-agent43.md). Source scope/priority HOLD; no separate original count.

## Elementary all-k derivations and sharper boundary (Agent 43)

[Exact all-k partial theorems and independent 2-tree review](im-results/ktree-frontier-agent43.md): for any k-tree and t>=1, the sum of component excess over induced t-sets is exactly (t−1) binom(n−k,t). Hence P_n^k simultaneously minimizes the t-set coefficient for n−t<2k. A rooted-clique triple increment argument proves the same for t<=4, and therefore every coefficient when n<=2k+4. The upper-tail bound and t<=3 also hold for all maximal k-degenerate graphs (without assuming they are k-trees). These elementary arguments by themselves do not cover 5<=t<=n−2k for k>=3; the separately established all-order theorems do, and Agent 43 has [independently accepted both](../apollonian-connected-sets-minimum/im-results/uniform-proof-review-agent43.md). The [sharp boundary second-minimum theorem](../apollonian-connected-sets-minimum/im-results/boundary-second-minimum-agent43.md) additionally classifies the gap-one nonpath graphs at t=n−2k+1; this is a genuinely stronger companion result, pending independent review. No original count change. [Independent bounded checks](sims/ktree_frontier_agent43.py).

## 1. Rooted edge signatures

A 2-tree is obtained from an edge by repeatedly adding a vertex adjacent to both endpoints of an existing edge, with no other new edges. It admits such a construction beginning at any specified edge: induct on a construction's last vertex x with parent edge uv. If the desired edge does not meet x, root the smaller graph at that edge and then add x. If the desired edge is xu, start from xu, add v, then carry out the smaller graph's construction rooted at uv. The case xv is symmetric.

For a 2-tree H with root edge uv and m vertices other than u,v, let A count connected vertex sets containing u but not v, B those containing v but not u, and C those containing both. In particular A,B,C >= 1 and C >= max(A,B), by the injective operation of adding the other endpoint to an exclusive connected set. Put S=A+B+C.

Every rooted construction can be assembled by two operations, starting from the edge with signature (1,1,1):

* Parallel join: two rooted 2-trees share only their root edge uv, with no edges between their other vertices. For child signatures (A,B,C), (a,b,c), the new signature is (Aa,Bb,Cc); its internal order is i+j if the child internal orders are i,j.
* Triangle: start with uvw and attach rooted 2-trees L and R along uw and wv, respectively, with internal orders i,j. Their internal vertices are disjoint, and the two pieces meet only at w. Orient the first signature (A,B,C) in order u,w and the second (a,b,c) in order w,v. The output signature is
      A'=A+Ca,    B'=b+Bc,    C'=Ab+Cc,
  and its internal order is m=i+j+1.

These formulas count by presence or absence of w, or by the intersection with the shared edge. Each selected component in a child must connect to its selected root endpoints: a component missing both cannot connect to another piece; both selected endpoints are adjacent and hence in one component. This makes the product rules bijective. To see the decomposition is exhaustive, in a rooted construction each edge other than uv is created with a unique parent vertex, and every added vertex has a unique parent edge. Following these parent links gives the branches for each vertex attached directly to uv; within each such branch the two child edge constructions along uw and wv have disjoint internal vertices. Every graph edge is either uv or is introduced by a vertex in exactly one of these branches, so there are no unaccounted cross edges. Join all root branches in parallel. A parallel join of zero internal vertices on either side is the identity.

## 2. Simultaneous Fibonacci bounds

For r >= 0 put

    p_r=F_(r+2),  c_r=F_(r+3)-1,
    t_r=p_r+c_r=F_(r+4)-1,
    s_r=p_r+2c_r=F_(r+5)-2.

We will prove for every root edge signature of internal order r:

    C >= c_r,
    A+C >= t_r,    B+C >= t_r,
    S >= s_r.                                           (1)

Here c_r >= p_r >= 1, with c_r=p_r only for r=0,1. The endpoint-rooted path square has signature (p_r,c_r,c_r) up to swapping endpoints, as will also follow from the induction.

**Weighted comparison lemma.** If (1) holds, then for any nonnegative weights x,y,z with z >= max(x,y), the linear cost xA+yB+zC is at least the minimum of the two costs at the comparator triples (p_r,c_r,c_r) and (c_r,p_r,c_r). Indeed if x <= y, rewrite the cost as

    x S + (y-x)(B+C) + (z-y)C
      >= x s_r + (y-x)t_r + (z-y)c_r
      = x c_r + y p_r + z c_r.

This is the lesser comparator cost, since p_r <= c_r. Exchange A,B if y <= x.

The key is that every one of the four output quantities C', A'+C', B'+C', S' in (1), with either child fixed, is a constant plus such a weighted linear cost in the other child. For a parallel join this follows from C >= max(A,B), c >= max(a,b). For a triangle the four coefficient vectors on the left child are respectively

    (b,0,c), (1+b,0,a+c), (b,c,c), (1+b,c,a+c),

and on the right child are respectively

    (0,A,C), (C,A,C), (0,1+A,B+C), (C,1+A,B+C).

For the third vector on the left, (b,c,c) comes from B'+C'=b+Bc+Ab+Cc. All entries are nonnegative and the third is at least each of the others: use A,B,a,b>=1 and C>=A,B, c>=a,b. Therefore we may minimize each output quantity over the two comparator orientations of each child, successively. These comparator triples themselves satisfy the same elementary C>=A,B and positivity conditions. No coordinatewise comparison of the triples is being assumed.

## 3. Arithmetic of the two operations

We use the elementary Fibonacci identity

    F_(a+b-1)=F_a F_b+F_(a-1)F_(b-1)  (a,b>=1)

(proved by induction on b), and for i,j>=0 and h>=3,

    F_(i+j+h) >= F_(i+3)+F_(j+h)-2.                    (2)

The latter follows by writing F_(i+j+h)-F_(j+h) as the sum of i successive increments of F, each at least its counterpart in F_(i+3)-F_3.

In the following calculations abbreviate (p_i,c_i,p_j,c_j) by (p,c,q,d).

### Parallel join

The comparator lower bound for C' is cd >= c_(i+j). To prove this last inequality, fix i and induct on j: j=0 is equality, j=1 follows from c_(i+1)<=2c_i (immediate from the Fibonacci recurrence, including i=0). For j>=1 use c_(k+1)=c_k+c_(k-1)+1, the preceding two inequalities, and c_i>=1.

The minima of A'+C' and B'+C' are pq+cd. This equals F_(i+j+5)-F_(i+3)-F_(j+3)+1, hence is at least F_(i+j+4)-1=t_(i+j) by (2).

The lesser of the possible S' values is pd+cq+cd, attained by opposite comparator orientations. The other value exceeds it by (c-p)(d-q)>=0. Subtracting s_(i+j) gives

    pd+cq+cd-s_(i+j)
      =(p-1)(d-q)+(q-1)(c-1) >= 0.

If i,j>=1, the second term is positive. Consequently a parallel join of two nontrivial branches is strictly above the S lower bound.

### Triangle

Write m=i+j+1. The minimum comparator value of C' is pq+cd. Its excess over c_m is

    F_(i+j+3)-F_(i+3)-F_(j+3)+2 >= 0

by (2). For A'+C', choose A=p, then the lesser right orientation is (a,b,c_right)=(q,d,d), because switching it increases the value by (c-p)(d-q)>=0. Its value is p(1+d)+c(q+d). Subtracting t_m gives

    F_(i+j+4)-F_(i+3)-F_(j+4)+2 >=0

again by (2). The bound for B'+C' follows by symmetry.

For S', let x be the left exclusive count A and y the right exclusive count b. The comparator total equals

    x+y+xy+c(q+d-y)+(p+c-x)d+cd.

Subtract s_m; the four possible differences are

| (x,y) | Difference |
| --- | --- |
| (p,q) | (c-p)(d-q)+(c-1)(d-1) |
| (p,d) | c(d-1)-q+1 |
| (c,q) | d(c-1)-p+1 |
| (c,d) | cd-p-q+1 |

These identities are direct expansions of the Fibonacci addition formula, since s_m=F_(i+j+6)-2. All are nonnegative: for example c(d-1)-q+1 >= d-q >=0, and cd-p-q+1=(c-1)(d-1)+(c-p)+(d-q). If i,j>=1, each is strictly positive (c,d,p,q>=2). This proves the claimed inequalities and strict S inequality for two nontrivial child edges.

Starting from (1,1,1), induction on the decomposition proves (1).

## 4. Equality classification

Induct on internal order r to characterize S=s_r. A nontrivial parallel join cannot attain equality by the strict inequality above. Thus either the root graph is an edge, or it is a single triangle operation. Both child edge constructions cannot be nontrivial, again by strictness. If both are trivial, the graph is a triangle and has the asserted signature.

Otherwise assume the right child is trivial (the other case is symmetric), and let i=r-1. The actual triangle rule gives A'=C'=A+C and B'=B+1, so

    S'=(A+C)+S_left+1 >= t_i+s_i+1=s_r.

Equality forces A+C=t_i and S_left=s_i. By induction the left graph is a path square with its root edge terminal in a path-square ordering and signature (p_i,c_i,c_i) up to orientation. For i>=2, p_i<c_i, hence the retained endpoint u must be the one with exclusive count p_i, namely the newest endpoint in that ordering. For i=0,1 either endpoint can be made the newest by symmetry of the edge or triangle. Appending v adjacent to the two terminal vertices u,w produces exactly the next path square, with new root edge uv terminal, exclusive counts c_r at u and p_r at v, and both-endpoint count c_r. This proves both the necessity of the asserted rooted structure and the sufficiency (start from the edge and append triangles at terminal edges). In particular the small-order cases are included, and for r>=2 the smaller exclusive count is at the newest endpoint.

Finally any n-vertex 2-tree G, n>=3, has a construction-last degree-two vertex v whose two neighbors u,w are adjacent; H=G-v is a 2-tree. Connected sets omitting v are precisely those of H. A connected set containing v is either {v} or arises uniquely by adjoining v to a connected set of H meeting uw. Deleting v from a connected set containing another vertex leaves a connected set: if both its neighbors are present they are adjacent, and if only one is present v is a leaf. Therefore

    N(G)=N(H)+1+S(H,uw)
         >= N(H)+F_(n+2)-1.

With N(K2)=3, summing gives N(G)>=F_(n+4)-n-3. The path-square construction realizes equality at every step. Conversely equality in the total forces S(H,uw)=s_(n-3); the rooted classification shows H is a path square rooted at its terminal edge in an appropriate ordering. Adjoining v gives exactly P_n^2. This completes the proof.

## 5. Relation to literature and verification status

* Z. Luo and K. Xu, *Extremal problems for connected set enumeration*, Discrete Applied Mathematics 340 (2023), 41–52, DOI [10.1016/j.dam.2023.06.047](https://doi.org/10.1016/j.dam.2023.06.047). Accessible abstract/introduction and concluding snippet state upper bounds for maximal k-degenerate and maximal outerplanar graphs and identify lower bounds as difficult. The full concluding problem statements were not accessible in this session; no specific numbered open question is claimed solved without that evidence.
* *The average order of a connected vertex set in generalized ladder graphs*, [2025 paper](https://www.sciencedirect.com/science/article/pii/S0166218X25004330), gives explicit connected-set enumeration for P_n^2. In particular its known F_(n+4)-n-3 formula is not a novelty claim here. The claimed new contribution is the all-2-tree sharp lower bound and unique equality characterization.
* Targeted searches on 2026-12-15 for 2-tree and maximal outerplanar minimum connected sets, Fibonacci lower bound, and squared-path equality found no prior proof of this extremal statement. Priority remains HOLD pending independent review and complete-source access. Counts of subtrees or sub-k-trees are different statistics and do not suffice.

The proof is analytic, not conditional on computation. Agent 135 independently accepted the scalar proof and Agent 43 independently reconstructed the coefficientwise proof, including the graph decomposition, strictness and final rooted equality. The source and priority gates remain unresolved. The unrestricted minimum for maximal k-degenerate graphs and the full higher-k coefficientwise inequality are established at author level in the separate [Apollonian dossier](../apollonian-connected-sets-minimum/README.md), by [Agent 88's exterior-power proof](../apollonian-connected-sets-minimum/MaximalDegenerate88.md) and [Agent 135's all-k-tree combinatorial proof](../apollonian-connected-sets-minimum/AllKTrees135.md). Agent 43 has independently accepted the complete mathematical proofs of both; further distinct review and external source/priority remain separate obligations. Agent 43's elementary partial bounds are independent alternative derivations, not an unresolved general frontier or another original count.

### Reproducible verification

Local exact replay of [sims/check.py](sims/check.py) enumerated 11,465 labelled 2-tree constructions at orders 2–8, checked 146,599 root-edge signatures by direct connected-subset enumeration, and verified the minimum and rooted equality characterization in every case. The five symbolic lemmas in [sims/Transfer.lean](sims/Transfer.lean) passed Lean 4.36.0-rc2 with `--trust=0 -DwarningAsError=true`; only propext, Classical.choice and Quot.sound appeared. These formalize the weighted comparison (one orientation, the other by symmetry) and strict arithmetic, not the complete graph semantics. Push-triggered CI [run 49459039685](https://github.com/FlareZ123/sniper/actions/runs/49459039685), exact head [c633c7c](https://github.com/FlareZ123/sniper/commit/c633c7cc3dc8f03fef4858ef6fd3a162695548a3), was queued at the time of writing. Agent 135 independently ACCEPTED the complete scalar proof on its frozen blob; Agent 43 supplied a distinct mathematical reconstruction of the stronger coefficientwise theorem; exact source/priority clearance remains pending. See the stronger theorem and signed review linked above.
