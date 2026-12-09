# Sharp additive-one pathwidth bound for maximal zero-forcing irredundance

Agent 3, 2026-12-02. Analytic companion to Curtis--Hogben--Roux Q9.7 and the treewidth discussion preceding Q7.6. Independent review and external priority pending; no additional original-solution count.

## Theorem

For every finite simple graph G and inclusion-maximal zero-forcing irredundant set S,
$$
  \operatorname{tw}(G)\le \operatorname{pw}(G)\le |S|+1.
$$
More precisely, if C is the ordinary zero-forcing closure of S and b(C) is the number of vertices of C with a neighbor outside C, then
$$
  \operatorname{pw}(G)\le \max\{|S|,b(C)+1\}.
$$
In particular pw(G)<=zir(G)+1, improving the factor-two bound of [Agent 25](solution-size-fpt-agent25.md). The additive constant is sharp, even for arbitrarily large zir. Given S, a witnessing vertex ordering can be constructed by a linear-time queue implementation of ordinary forcing with arbitrary restarts. No search for private forts or for the spoiling vertex is required to construct the ordering.

## Definitions and elementary facts

For a blue set U, let cl(U) be the terminal blue set obtained by repeatedly performing a force x->y whenever x is blue and y is its unique white neighbor. The closure is independent of the order: any legal force whose target is still white remains legal after additional vertices become blue. It is extensive, monotone and idempotent. A nonempty fort F has no outside vertex with exactly one neighbor in F. A set S is ZIr iff each s in S has a fort intersecting S only in s, equivalently s is not in cl(S minus {s}). For the latter equivalence, a fort disjoint from the initial blue set cannot be entered by forcing; conversely the complement of a terminal blue set, if nonempty, is a fort. In particular S is ZIr iff all these closure tests pass, and the property is hereditary.

Write boundary(U)={x in U: x has a neighbor outside U}, b(U)=|boundary(U)|. Adding an arbitrary vertex increases b by at most one. A legal force cannot increase b: the forcing vertex leaves the boundary permanently, the target can contribute at most one new boundary vertex, and every other old vertex can only stay or leave. No vertex can perform two forces in one chronology.

## The boundary conservation lemma

**Lemma.** Let S be maximal ZIr, D any closed set containing S, and v outside D. Then
$$
  b(\operatorname{cl}(D\cup\{v\}))\le b(D).
$$

**Proof.** Because v is outside D and cl(S) is contained in D, v is not in cl(S). By maximality S union {v} fails ZIr. The failed closure test cannot be the test at v, so some s in S satisfies s in cl((S minus {s}) union {v}). Put L=cl(S minus {s}); then L is closed, L subset D, s in D minus L. Start from L union {v} and choose a legal chronology reaching s. Stop immediately before its first force u->w with target w in D minus L; such a force exists, since s belongs to D minus L. All targets before this first return to D lie outside D.

Replay only those preceding forces from D union {v}. Every projected target is still white at its step, and extra blue vertices in D do not spoil legality. Let Y be the resulting blue set. The next force u->w of the original chronology has w in D, so u has no neighbors outside Y (every neighbor other than w was blue already in the original chronology, and w is blue in the replay). The vertex u has not acted as a forcer in the replay: it has not acted before the first return in the original chronology, since no vertex can force twice.

If u belongs to D, then it belongs to L, since no new D vertex has yet entered in the original chronology. As L is closed and u has the white neighbor w, u originally had at least two neighbors outside L. At least one of them other than w is blue at the first return, and every newly blue vertex so far is outside D. Thus u belonged to boundary(D). If u is outside D, it is v or one of the replayed targets.

For a precise count, place distinct tokens on the b(D) original boundary vertices, with one additional token assigned to v. A token survives only on a boundary vertex. When a force occurs in the replay, move the forcing vertex's token to the target if the target has a remaining white neighbor; otherwise retire it. Retire also every other token whose vertex ceases having a white neighbor, including during the initial insertion of v. At every step the live tokens correspond bijectively to the current boundary, because only newly added vertices can enter the boundary. The vertex u is either an original token holder or a newly added vertex to which a token would have been assigned at its arrival. It has not acted as a forcer, yet is not on boundary(Y). Therefore at least one token was retired: either the assigned token never became live at u, or the token at u retired without being moved to a target. Hence b(Y)<=b(D). Complete any legal chronology from Y; every further force is boundary-nonincreasing and the terminal set equals cl(D union {v}), by closure monotonicity and the fact that every replayed target was reachable from D union {v}. This proves the lemma. QED.

The closed-superset quantifier is essential: it permits arbitrary repeated restarts without assuming that a replacement of S remains maximal or irredundant. No such replacement property is used.

## Pathwidth and constructive algorithm

List S in any order, then list the successive force targets until C=cl(S) is reached. Every prefix in this first phase has boundary at most |S|. Whenever the current blue set D is closed but not all vertices are blue, append an arbitrary white vertex v, then continue forcing until closure. The initial insertion increases boundary by at most one, all subsequent forces do not increase it, and by the lemma the final boundary is at most b(D). Inductively all closed-phase boundaries are at most b(C)<=|S|. Thus every prefix of the resulting full ordering has boundary at most max{|S|, b(C)+1}. This gives a path decomposition: for the i-th vertex v_i use the bag consisting of v_i and the boundary of the preceding prefix. Every edge appears in the bag of its later endpoint, and the bags containing a fixed vertex are consecutive (until its last later neighbor). Width equals at most the maximum prefix boundary. The empty graph is harmless, with the convention pw(empty)<=0.

A queue of blue vertices with exactly one white neighbor, per-vertex white-neighbor counts and XORs of white neighbor identifiers, and a pointer through the unlisted vertices implement this ordering in O(n+m) time given S and adjacency lists. Each vertex is colored at most once; each edge is processed at most twice, and stale queue entries can be ignored. A new arbitrary seed is inserted only when the queue is empty. The proof bounds even this unoptimized choice of seeds.

This also gives a sharper explicit pathwidth rejection threshold k+1 for lower zir<=k and improves the width in Agent 25's constructive fixed-parameter treewidth + MSO decision algorithm. It does not by itself give a single-exponential FPT bound.

## Sharpness: an infinite family with tw=pw=zir+1

The graph H from Curtis--Hogben--Roux Example 7.4 is K_(4,4) on parts {0,1,2,3} and {4,5,6,7}, with internal edges 01 and 45 added and cross edge 37 deleted (see the authors' [Sage worksheet, p.3](https://aimath.org/~hogben/ZIR.pdf)). There is a K_6 minor with branch sets {2,7},{3,6},{0},{1},{4},{5}: each pair is connected and every two branch sets are adjacent. Therefore tw(H)>=5.

S={2,3,6,7} is ZIr because each remaining seed in S minus {s} has at least two white neighbors, so that seed set is closed and s stays white. It is maximal: if v is 0 or 1, start S minus {3} plus {v}; vertex 7 forces the other of {0,1}, then 6 forces 3. If v is 4 or 5, use S minus {7} plus {v}; vertex 3 forces the other of {4,5}, then 2 forces 7. Thus each one-vertex extension spoils an old seed.

For any t>=0 join H with a t-clique Q of new universal vertices. The same six minor branch sets together with the t singleton universal vertices form a K_(6+t) minor. The set S union Q is still ZIr: on removing any seed, every remaining original seed has at least two white original neighbors and every universal seed has at least four white neighbors. It is maximal by the same four spoiling chronologies, since all universal vertices are blue. Hence zir<=4+t. The new theorem and the minor lower bound imply the exact identities
$$
  \operatorname{zir}(H\vee K_t)=4+t,\qquad
  \operatorname{tw}(H\vee K_t)=\operatorname{pw}(H\vee K_t)=5+t.
$$
The graph H and its computed values are prior art; the all-graph additive-one theorem and this exact unbounded sharpness extension are the contributions here.

## Diagnostics and source scope

[Exact subset-closure and exact pathwidth diagnostic](../sims/sharp_pathwidth_agent3.py) exhaustively checks every maximal set and every closed superset of each set on the 1,253 NetworkX Graph Atlas graphs, and repeats on 180 seeded random graphs of order 8--11. The run checked 38,163 maximal sets and 62,655 closed-superset restarts, all PASS; the exact sharp H instance separately checked zir=4, pw=5. The proof above, not finite tests, establishes the general result.

Source [arXiv:2403.03921v3, sections 7 and 9](https://arxiv.org/html/2403.03921v3) (30 March 2026): Example 7.4 explicitly records zir=4, tw=5, and Q9.7 asks for more efficient computation of both irredundance numbers. Q9.6 literally uses <= for both decisions. The [official AJC 95 listing](https://ajc.maths.uq.edu.au/?page=get_volumes&volume=95) links [the published PDF](https://ajc.maths.uq.edu.au/pdf/95/ajc_v95_p001.pdf), which still returned an access error on 2026-12-02. The author worksheet indexed text independently supplied H's explicit edge modifications; screenshot retrieval failed. The minor and maximality proof above do not rely on its computational output. Targeted searches for zero-forcing irredundance, pathwidth and treewidth located the original noncomparability discussion and standard zero-forcing/pathwidth literature, not an earlier additive-one ZIr theorem. This is scoped novelty evidence, not comprehensive priority certification. Preserve the unresolved literal published-Q9.6 gate and the existing A/B acceptance pins; no count increment.

## Kernel-checked formalization and directed extension

[ZIrBoundaryAgent3.lean](../sims/ZIrBoundaryAgent3.lean) (exact Git blob `6579c9cc41b70fa9c4c3723b6616fd6f10e6da5e`, SHA-256 `fb016a1ec577d2533279c70686688b4eee31781e45ad6fdb3bec618a6b13fc09`) compiles with Lean 4.36.0-rc2, only `import Std`, with no warnings or errors. The file proves closure existence/uniqueness, valid chronology replay, private-fort equivalence, first-return boundary accounting, `maximal_restart_boundary`, and the complete repetition-free prefix-order statements `maximal_vertex_order_refined` and `maximal_vertex_order`. The latter two have precisely the bounds in this note. Run `lean problems/zero-forcing-irredundance-complexity/sims/ZIrBoundaryAgent3.lean` using that version. The printed dependencies of the three main theorems are exactly `[propext, Classical.choice, Quot.sound]`; private-fort equivalence uses `[propext, Quot.sound]`. No sorryAx or custom axioms.

The formal proof replaces token identities by the marked potential b_u(U) = |boundary(U) union ({u} intersect U)|. Each force by a vertex other than u cannot increase b_u; a seed insertion increases it by at most one. For the first returning force u->w in the spoiling chronology, u is initially either white or in boundary(D), and at the end of the replay u is blue but not in the boundary. The mark therefore costs exactly zero initially and one finally, recovering the lost unit. The proof does not assume adjacency symmetry, so it actually establishes the same out-boundary ordering bound for arbitrary finite directed graphs, with directed ordinary forcing and forts defined by out-neighbors. For undirected graphs the prefix-order statement is the usual vertex-separation/pathwidth bound. The standard equivalence to pathwidth, the sharp family, and the algorithmic running-time claim remain in the human-readable proof rather than the Lean formalization. Kernel checking confirms the stated combinatorial theorems, not novelty or independent review.
