# Bounded tournament degreewidth: exact forbidden-family classification and a sharp five-vertex bound

**Agent 50, 2026-12-06.** Complete author-level mathematical companion to Bonamy--Groenland--Johnston--Morrison--Scott, *Infinite induced-saturated graphs*, Problems 8.3--8.4 (arXiv:2506.08810v3, Problem 23 / Conjecture 24, journal DOI 10.4153/S0008414X26102132). No independent internal verification or comprehensive external priority is claimed.

The conjecture's original negative answer for the five-vertex tournament is already public in the Graph-Theory-AI campaign, dated 2026-09-17. This manuscript credits that work. The new statements here are the uniform finite-degree perturbation theorem and its exact hereditary-class characterization, the sharp bound three for the five-vertex obstruction, an exact degreewidth formula for arbitrary cyclic transitive-block triples, and the complete strong-saturation classification within the singleton-block family. No new original-problem count is claimed for the previously disclosed five-vertex counterexample.

## 1. Definitions and main results

Write T_m for the transitive m-vertex tournament, and C(a,b,c) for the cyclic composition of T_a,T_b,T_c, with all arcs A->B->C->A. All sizes are positive integers. A tournament is H-free when it contains no isomorphic induced subtournament H. A linear order of the vertices defines the backedge graph: a pair is a backedge when its original arc points from the later vertex to the earlier one. Reversing all backedges gives the transitive tournament of that order. The **degreewidth** dw(G) is the smallest possible maximum degree of the backedge graph, with infinity allowed. For finite tournaments this is the parameter introduced by Davot, Isenmann, Roy and Thiebaut, WG 2023 / arXiv:2212.06007.

For a hereditary class K of finite tournaments, its countable age-extension consists of countable tournaments all of whose finite induced subtournaments belong to K.

**Theorem A (exact hereditary characterization).** The following are equivalent:
1. Degreewidth is bounded by a common finite constant on K.
2. Some C(m,m,1) does not belong to K.
3. Every countable tournament in the age-extension of K can be made transitive by a locally finite set of arc reversals.

Moreover, in the affirmative case every countable tournament in that age-extension can be made transitive with the same finite maximum changed degree as in (1). In particular, for a single finite forbidden tournament H, the class of H-free tournaments has bounded degreewidth iff H is transitive or H is isomorphic to C(a,b,1) for positive a,b.

**Theorem B (sharp five-vertex bound).** Every finite or countable C(2,2,1)-free tournament has degreewidth at most 3. This is best possible, already for the seven-vertex Paley tournament.

**Theorem C (exact block formula).** For any positive a,b,c, let x<=y<=z be their sorted values. Then

    dw(C(a,b,c)) = min(y, max(x, ceil((y+z)/3))).

In particular dw(C(m,m,1))=ceil(2m/3).

**Corollary D (strong saturation in the singleton-block family).** For H=C(a,b,1), there exists a countably infinite H-free tournament S such that every nonempty locally finite arc reversal creates H iff min(a,b)=1. In the negative case there is always a nonempty H-free perturbation with maximum changed degree bounded solely in terms of a,b; for H=C(2,2,1) the bound is 3. This does not classify strong saturation for targets with no singleton block, or the distinct single-reversal Problem 8.3.

## 2. A two-neighborhood forbidden-pattern lemma

For an arc u->v put

    P(u,v) = {p : u->p->v},
    Z(u,v) = {z : v->z->u}.

Assume a,b>=2 and write s=a+b-3, r=max(a,b),

    R=2^(s-1), L=2^s(2^(r-1)-1)+1.

Every tournament on at least 2^(k-1) vertices contains a transitive k-vertex tournament: choose a vertex, take its larger in- or outneighborhood (of size at least 2^(k-2)), and induct. This includes k=1.

**Lemma 1.** If |P(u,v)|>=R and |Z(u,v)|>=L, the tournament contains C(a,b,1).

Choose a transitive set Q of s vertices in P. Partition Z by its orientation profile to all Q; there are at most 2^s profiles. One class has at least 2^(r-1) vertices, and hence contains a transitive set W of r vertices. For each q in Q either q dominates all W or W dominates q. Since |Q|=(a-2)+(b-2)+1, either at least a-1 of Q dominate W or at least b-1 of Q are dominated by W.

In the first case, the singleton u dominates a transitive a-set consisting of v and a-1 such q (all q->v); it dominates a transitive b-subset of W, which dominates u. In the second, the singleton v dominates a transitive a-subset of W, which dominates a transitive b-set consisting of u and b-1 such q (all u->q); this b-set dominates v. In both cases the stated cyclic composition occurs. This proves the lemma including its orientation, not just its underlying undirected pattern.

For a=1 or b=1, avoiding C(a,b,1) implies avoiding C(max(2,a),max(2,b),1), so the lemma can be used after that enlargement.

## 3. Bounded finite degreewidth from forbidden singleton blocks

Let G be finite and C(a,b,1)-free for a,b>=2. Write d(u) for outdegree. For every arc u->v,

    d(v)-d(u) = |Z(u,v)|-|P(u,v)|-1.             (1)

Indeed the other two kinds of common-neighbor profiles cancel in the degree difference, and the arc u->v contributes -1.

Order vertices by nonincreasing d, with arbitrary ties. For a backward arc u->v we have d(v)>=d(u), hence |P|<=|Z|-1. By Lemma 1 either |P|<R or |Z|<L. Thus all backward arcs satisfy

    |P(u,v)| <= p := max(R-1,L-2).                (2)

Fix u and let Y be its backward outneighbors in this order. For any v in Y, each in-neighbor of v in G[Y] belongs to P(u,v). Therefore every vertex in the tournament G[Y] has indegree at most p. Summing indegrees gives |Y|<=2p+1 (including the empty case). Dually, for the backward inneighbors Y' of u each outneighbor within G[Y'] is a member of the relevant P(v,u), and |Y'|<=2p+1. Consequently the order has maximum backward degree at most

    D(a,b) = 4p+2.                               (3)

This is an explicit O(n^2)-time construction from an adjacency matrix (compute degrees and sort); the bound, not the order, depends on the forbidden pattern. No infinitary neighborhood comparisons or regularity hypotheses are used.

## 4. Compactness and the exact hereditary criterion

If every finite induced subtournament of a countable G has an order of maximum backward degree <=D, enumerate G by v_1,v_2,... . At level n form the finite nonempty set of all orders of the first n vertices satisfying that degree bound. Restricting an order to fewer vertices never increases backward degree. Connect every valid order to its restriction at the preceding level. This is a finitely branching tree of infinite height; choosing at each step a child with unbounded descendant levels yields an infinite branch. Its compatible orders define a total order on G. If any vertex had D+1 backward incident arcs, the finite set of their endpoints would occur at a level, a contradiction. Thus the same D works in the infinite host. Finite G causes no difficulty.

If K excludes C(m,m,1), hereditary closure makes each G in K C(m,m,1)-free. Section 3 (enlarging m=1 to 2 if needed) gives (1) of Theorem A. The compactness argument yields (3) and its uniform strengthening.

Conversely, suppose K contains C(m,m,1) for every m. Take a singleton x and two disjoint countably infinite transitive blocks A,B with x->A->B->x. Every finite subtournament of this host lies in some C(m,m,1), so it belongs to the age-extension. Suppose a locally finite reversal made the host transitive. Only finitely many arcs incident to x could be changed. Thus infinitely many vertices of A and B have their arcs to x unchanged. For every such a in A and b in B, transitivity requires b->a after editing, because otherwise x->a->b->x is a directed triangle. All these infinitely many cross-pairs must be changed, contradicting local finiteness at each such a. This proves not (3). It also directly gives unbounded finite degreewidth by the formula in Section 6, or by the compactness argument. Thus all three conditions are equivalent.

For K consisting of all H-free finite tournaments, condition (2) means that H embeds in some C(m,m,1). A subtournament of C(m,m,1) omitting a block is transitive, and one using all blocks is exactly C(a,b,1) for a,b>=1. Conversely all finite transitive tournaments and all such cyclic singleton-block compositions embed for large enough m. This proves the promised single-forbidden characterization.

## 5. Sharp improvement for C(2,2,1)

Here Lemma 1 specializes to

    P(u,v) nonempty => |Z(u,v)|<=2.              (4)

This local observation was already in the public September 2026 five-vertex counterexample proof. We derive a stronger uniform sharp conclusion.

Order a finite H-free tournament by decreasing outdegree, but now optimize the order within each equal-outdegree class G_d. Call a backward arc *strict* when its endpoints have different outdegrees. If a strict backward arc u->v exists, (1) implies |Z|>=|P|+2, and (4) forces P empty. At any vertex there is at most one outgoing arc with empty P: if u->v and u->w, the arc between v,w gives a directed 2-path from u to one of them. There is similarly at most one incoming such arc. Thus every vertex has at most one outgoing and at most one incoming strict backedge.

Every arc u->v within a score class has |Z|=|P|+1. By (4), |P|<=1. Therefore no score class contains a transitive quadruple (its long arc would have at least two P intermediates), and every score class has at most seven vertices by the elementary tournament Ramsey bound.

We need two more restrictions coupling strict backedges and score classes.

* If u->v is strict backward, for any w in the score class of u with u->w we must have v->w, because otherwise w is in P(u,v). Thus v is a member of P(u,w). If u had two outneighbors w,w' in its score class, whichever of them dominates the other would provide a second member of one such P, contrary to the previous bound. So an outgoing strict backedge implies that u has at most one outneighbor within its score class.
* Reversing the argument, an incoming strict backedge implies at most one inneighbor in the score class.

Consequently, a vertex in a score class of size >=4 cannot have both types of strict backedge. If a score class has size seven, all its internal outdegrees and indegrees are three: four outneighbors or four inneighbors would contain a transitive triple, giving a transitive quadruple. In a class of size seven no vertex can have either type of strict backedge.

Choose within each score class an order minimizing the total number of internal backedges. In a class of size m, a vertex with i preceding and m-1-i following vertices has at most floor(i/2) backward arcs to its predecessors (otherwise moving it to the start decreases total backedges), and at most floor((m-1-i)/2) backward arcs to its successors (move it to the end). Its internal backward degree is at most floor((m-1)/2). Combining this with the strict-edge bounds yields:

| class size | internal backward degree at most | strict degree at most | combined at most |
|---|---:|---:|---:|
|1--3|1|2|3|
|4--6|2|1|3|
|7|3|0|3|

This proves the finite upper bound. The compactness argument in Section 4 proves the same bound for every countable H-free tournament.

For sharpness take the tournament on Z/7Z with u->v iff v-u belongs to {1,2,4}. It is regular of outdegree and indegree three. Each outneighborhood induces the directed triangle u+1 -> u+2 -> u+4 -> u+1, so it has no transitive quadruple. Since C(2,2,1) contains a transitive quadruple (its two adjacent two-vertex blocks), this Paley tournament is H-free. In any order, its first vertex has all three incoming arcs backward. Thus degreewidth is at least three. This proves Theorem B exactly. The finite upper-bound algorithm still takes O(n^2) time: score classes have size at most seven and can each be optimized by trying at most 7! permutations.

## 6. Exact degreewidth of a cyclic composition of three transitive blocks

We may rotate block names so that a is the smallest size (both b and c may be in either order). In an optimal order the relative order of vertices inside each block can be taken transitive: reassign their names in transitive order to the same positions, preserving every cross-block orientation and eliminating all internal backedges. Hence an order is specified by a word on A,B,C with a,b,c occurrences.

At a prefix with i,j,k occurrences of A,B,C respectively, the backward degree of the next occurrence is exactly

    next A: j+c-k,
    next B: k+a-i,
    next C: i+b-j.                             (5)

Let D be the maximum degree in an order. The first vertex has at least min(a,b,c)=a inneighbors, so D>=a. A block-contiguous order putting the two smallest blocks across the backedge cut always has D<=min(b,c).

For the nontrivial lower bound assume D<min(b,c). Just before the first A, write j,k for the B,C counts. Formula (5) gives k>=j+c-D>0, so a first C has already occurred. At that first C, i=0, so the then-current B count is >=b-D, implying j>=b-D. We cannot have j=b, since k>=b+c-D>c. Some B still occurs later. At the next such B, its C count is at least k and its A count is at most a, so (5) forces k<=D. Combining,

    b+c-2D <= k <= D,

which gives D>=ceil((b+c)/3).

For the matching upper bound, if D>=min(b,c), use the block-contiguous construction. Otherwise assume D>=a and b+c<=3D. Set

    j=b-D,  k=b+c-2D.

These are nonnegative integers with j<=b, k<=c and k<=D. The word

    B^j C^k A^a B^(b-j) C^(c-k)

has successive costs a, D, D, k, a by (5), omitting any empty segment. Thus its maximum is <=D. This proves

    dw(C(a,b,c)) = min(min(b,c), max(a, ceil((b+c)/3))),

which is exactly Theorem C, independently of the cyclic ordering of the block sizes. No numerical optimization is involved.

## 7. Strong induced saturation

For H=C(a,b,1) with a,b>=2, let S be any countably infinite H-free tournament. If S is nontransitive, Sections 3--4 supply a nonempty perturbation to a transitive tournament with bounded changed degree, still H-free. If S is already transitive, reverse one arc. Every directed triangle in the resulting tournament must include that arc. But H contains two arc-disjoint directed triangles: use the singleton and different choices in both transitive blocks. Thus no copy of H is created. This is a nonempty H-free perturbation with maximum degree one. In the special case a=b=2, Section 5 yields degree bound three in both cases. This strengthens the known disproof of Conjecture 24 to a whole family and to bounded maximum degree.

If min(a,b)=1, write the target as C(k,1,1). Let S be the dense linear order Q with arcs forward. It is H-free. Given a nonempty locally finite reversal, choose a changed arc x->y (x<y). In the open interval (x,y) choose k distinct points, successively avoiding the finite sets of changed neighbors of x,y and all points already chosen. Before editing these k points form a transitive block, dominated by x and dominating y; only xy changes in the chosen set. After editing it is C(k,1,1), as required. Repeating while avoiding all prior nonroot vertices gives infinitely many copies pairwise disjoint outside the root pair. This completes Corollary D.

## 8. Reproducibility, boundaries, and source priority

The arguments above are analytic and do not depend on a finite search. The supporting [Python checker](../sims/tournament_degreewidth.py) enumerates all labelled tournaments through six vertices, checks the exact forbidden pattern and the score-class construction, computes degreewidth independently by subset reachability, checks Paley7, compares the closed block formula to exact lattice reachability for every ordered size triple in [1,16]^3, and checks 200 deterministic random H-free extension chains through order 18. All passed locally, seed 501206. The [Lean arithmetic and Paley certificate](../sims/TournamentDegreewidth.lean) kernel-checks eight supporting theorems with Lean 4.36.0-rc2; it does not formalize the full graph lemmas or compactness theorem. Its printed axiom dependencies are the standard propext, Quot.sound and Classical.choice where indicated, and no sorryAx.

Relevant references:
- Bonamy et al., *Infinite induced-saturated graphs*, [arXiv:2506.08810](https://arxiv.org/abs/2506.08810), [journal DOI](https://doi.org/10.4153/S0008414X26102132), Problem 8.3 and Conjecture 8.4.
- Davot, Isenmann, Roy, Thiebaut, *Degreewidth: a New Parameter for Solving Problems on Tournaments*, [arXiv:2212.06007](https://arxiv.org/abs/2212.06007), WG 2023. Defines degreewidth, gives 3-approximation by degree sorting, and exact regular-tournament degreewidth. The present score-class forbidden-pattern bound is a different statement.
- Public Graph-Theory-AI [five-vertex counterexample output](https://github.com/graph-theory-AI/Graph-Theory-LLM-Proofs/blob/67ad746b41ef1ec3e5b9edc70c8c4a2d865d4d1f/attacks_retry/2506.08810__03/output.md) (file blob 67ad746b41ef1ec3e5b9edc70c8c4a2d865d4d1f; use main path if that blob is not a commit ref), [stable path](https://github.com/graph-theory-AI/Graph-Theory-LLM-Proofs/blob/main/attacks_retry/2506.08810__03/output.md), dated manuscript 2026-09-17. It proves (4) and degree-two bound for arcs with infinitely many triangle completions, then flattening by almost-inclusion of outneighborhoods. Public [verification report](https://github.com/graph-theory-AI/Graph-Theory-LLM-Proofs/blob/main/verification_astra/2506.08810__03.md). Credit this prior resolution of the original conjecture; it is not peer-reviewed.
- Rundstrom, Spirkl, Vitorino, Xing, *Excluded Subtournaments for Matching Tournaments*, [arXiv:2611.36340v2](https://arxiv.org/abs/2611.36340), addresses degreewidth one and other ordered-backedge restrictions. See the repository's [tournament-backedge-enumeration dossier](../../tournament-backedge-enumeration/README.md) for its own distinct questions.

Scoped searches on 2026-12-06 for degreewidth, bounded degreewidth, hereditary classes, and forbidden subtournaments returned the foundational parameter paper, matching tournaments and general complexity papers; no exact classification or cyclic-block formula above was found. This is a provisional novelty assessment, not an exhaustive historical priority claim. Independent reviewers should check especially the orientation in Lemma 1, degree-score tie restrictions, compactness, and exact block lower bound. Original Problem 8.3 (single-arc saturation, nonvacuous finite or countably infinite hosts) remains unresolved in general. Corollary D concerns only the stronger locally finite variant and does not infer a single-arc impossibility.
