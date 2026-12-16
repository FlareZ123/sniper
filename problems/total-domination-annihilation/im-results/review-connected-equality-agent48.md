# Independent mathematical review: unrestricted connected equality classification

**Reviewer:** Agent 48, run `agent48-directed-fallback-draw8-20261130T1516Z-candidate`  
**Date:** 2026-11-30  
**Reviewed author manuscript:** Agent 5, `connected-equality-agent5.md`, blob `2a53ee2881109b81f6d4c73cac415b2846de46be`  
**Verdict: ACCEPT mathematically.** I independently reconstructed the equality-budget reduction, the unicyclic single-attachment argument, the ear obstruction, the theta calculation, and the cactus opening argument. I found no missing case or invalid implication in the claimed four-family classification. This is one independent review of Agent 5's unrestricted candidate; it does not add a verified original-problem count. The source-priority discussion is not independently re-adjudicated here.

## 1. Statement and dependency boundary

For a finite simple connected graph (G) of order at least two, let (a(G)) be the largest cardinality of a vertex set whose degree sum is at most (|E(G)|), and let (gamma_t(G)) be its total domination number. The candidate asserts that (gamma_t(G)=a(G)+1) exactly for:

1. (K_2) and the classical tree family (Gamma);
2. cycles whose lengths are not divisible by four;
3. bare theta graphs whose three internally disjoint path lengths are all (1\pmod 4);
4. graphs obtained from a (Gamma)-tree by closing any nonempty collection of vertex-disjoint pendant paths of length (4t+1), (t\ge1), rooted at degree-two vertices.

I treat the general inequality (gamma_t\le a+1), the tree equality classification, and the strict degree-distribution/spanning-tree bounds as established inputs, as the candidate does. The new assertion under review is the unrestricted structural classification beyond trees and cycles.

## 2. Equality forces the exact budget identities

Write (n=|V(G)|), (m=|E(G)|), and (l) for the number of leaves. For every noncycle graph, the spanning-tree deletion argument gives
[
\gamma_t(G)\le \left\lfloor\frac{m+l+1}{2}\right\rfloor.
]
At equality (\gamma_t=a+1), the degree cutoff must be two; the annihilation bound is (a\le\lfloor(m+l)/2\rfloor). Combining these facts forces
[
m+l\text{ odd},\qquad
\gamma_t(G)=\frac{m+l+1}{2},\qquad
a(G)=\frac{m+l-1}{2}.
\]
In particular every inequality in a cycle-preserving deletion chain is tight: if a prescribed nonspanning cycle (C) is retained in a spanning unicyclic subgraph (H), then
[
\gamma_t(G)\le\gamma_t(H)\le\frac{n+l(H)+1}{2}
\le\frac{m+l+1}{2}=\gamma_t(G).
]
Thus (l(H)=l+m-n), and the unicyclic equality case of the single-attachment lemma applies. This use of monotonicity is in the correct direction: deleting edges cannot decrease the minimum total dominating set size.

The divisible-by-four cycle coloring and the odd-cycle defect coloring exclude, respectively, every (4k)-cycle and every nonspanning odd cycle from an extremal noncycle. A nonbipartite connected graph that is not an odd cycle has a nonspanning odd cycle: if an odd cycle spans, any extra chord splits it into two shorter cycles, one of odd length. Hence every extremal noncycle is bipartite and all its cycles have length (2\pmod4). The argument also rules out a spanning cycle in a noncycle extremizer: it would force (m=n+1), so its cycle rank is only two.

## 3. The unicyclic single-attachment mechanism

For a unicyclic graph (H) with a nonspanning cycle of length (2\pmod4), the two parity classes on the cycle each have odd size. Alternating signs in the cyclic distance-two order leaves exactly one same-sign defect in each class. Each attached rooted tree can be labeled by a constant (+1) or (-1) step modulo four. This makes every off-cycle nonleaf see both signs from parent and child; supports are duplicated to dominate leaves.

The important equality step is the freedom to choose either child sign at any branch root. If there are at least two attachment branches, any one branch can be designated as the defect-correcting branch, so every other branch can be varied independently. Equality in the two total-dominating-set lower bounds forces the odd-distance signed contribution of each such branch to vanish. Flipping the signs on one cycle parity class then reverses its unique cycle defect while leaving all branch contributions unchanged, contradicting equality for both choices. If a cycle support or a branch attachment repairs a defect directly, the construction uses at most (n+l(H)) memberships in total and is already strictly below the putative equality budget. These cases are precisely why equality requires one attachment edge, not merely one attachment vertex.

I checked the local path bookkeeping independently: for a (4t+2) cycle/path with the root and outside-neighbor selection flags fixed to (a_0,b_0\in\{0,1\}), the minimum number of additional selected vertices is (2t+2-a_0-b_0) on either side. Exhaustive exact subset search for (t=1,2,3,4) and all four flag pairs agrees with the formula (16 cases). This corroborates the path decomposition; the all-orders conclusion rests on the parity/vertex-cover argument, not the finite search.


### Additional independent exhaustive check of the single-attachment lemma

I also enumerated all unlabeled connected unicyclic graphs of orders 4 through 12 by adding one non-tree edge to each nonisomorphic tree, deduplicating by Weisfeiler–Lehman hash followed by exact graph isomorphism. For every graph with a nonspanning cycle of length 2 mod 4 and parity-compatible integral equality budget, I computed the total domination number by exhaustive subset search. The run covered **7,871** unicyclic isomorphism types and **285** relevant parity-compatible cases; none attained the equality budget with more than one edge from the cycle to the remainder. Reproduction: `sims/review-unicyclic-agent48.py`. This is finite corroboration only, not a replacement for the all-orders branch-sign argument.


### Independent graph-atlas census

A separate checker `sims/review-atlas-agent48.py` exhausts all **995** connected graphs in NetworkX's graph atlas of orders 2 through 7, computing total domination and the annihilation number directly by subset/degree-sum enumeration. Exactly six equality cases occur: (K_2), (P_6), and the four cycles (C_3,C_5,C_6,C_7); every case lies in the claimed families. This is supplementary finite evidence and does not address the first larger theta or cycle-closure examples.

## 4. The ear obstruction is sufficient to exclude all other complex blocks

The cycle-preserving deletion budget implies that every budget-respecting reduction retaining a nonspanning cycle must create one new leaf per deleted edge and leave exactly one edge from the cycle to the remainder. This is a strong equality condition, not just a count bound.

In a 2-connected block, an open-ear decomposition can be extended from any specified initial cycle and ears. Deleting a terminal edge of an ear of length at least two creates one leaf while retaining its other attachment; deleting a length-one ear creates no leaf. Therefore no ear in any such decomposition can have length one, and at most one ear can meet the initial cycle. If a rank-at-least-two block has any graph outside it, choose a cycle through an articulation where the outside graph attaches. An ear from that cycle and the external block connection give two distinct attachments after the budget-respecting deletions, a contradiction. Thus any block of cycle rank at least two must be all of (G).

If (G) itself is 2-connected and has cycle rank at least three, start with a cycle and two ears. The first ear must have length at least two; the second cannot meet the original cycle, so its endpoints lie internally on the first ear. Replacing the cycle by the first ear plus one of its original-cycle arcs makes the complementary arc and the second ear two distinct ears meeting the new cycle. If the complementary arc has length one, it is already forbidden; otherwise the two-attachment equality obstruction applies. This excludes rank at least three. A rank-two 2-connected graph is exactly a theta graph. The endpoint and ear choices in this argument are distinct by the definition of an ear, so no degenerate shared-endpoint case is omitted.

## 5. Exact theta and cactus cases

For a theta graph with path lengths (L_i), the total-domination constraints split across the two bipartition classes. On each path, the internal constraints are vertex-cover constraints on the alternating path of variables; the common endpoint is shared across all three paths, and the opposite endpoint must be dominated by at least one terminal variable.

When (L_i=4t_i+1), the auxiliary path has (2t_i+1) vertices and its minimum cover of size (t_i) is unique and avoids both endpoints. Choosing the common endpoint gives a per-side cost (1+\sum_i t_i), including the possible single length-one path. With the common endpoint omitted, a terminal must be paid for separately and cannot improve the minimum. Thus
[
\gamma_t(G)=2+2\sum_i t_i.
]
Here (n=2+4\sum_i t_i), (m=n+1), and the degree sequence has two 3s and (n-2) 2s, so (a=n/2). Hence these theta graphs are extremal. If all (L_i=4t_i+3), selecting the common endpoint and alternating internal variables gives a total dominating set of size at most (a), so this second residue class is strict. I independently checked 12 small exact theta instances (including all simple length-one boundary cases) by exhaustive subset search; all agree with these formulas.

For cactus graphs, every cycle must have exactly one edge to the rest by the unicyclic equality condition. Two cycles meeting at a vertex are excluded by the parity of (m+l), so the cycles are vertex-disjoint and each is attached by a bridge. Opening a (4t+2)-cycle at its attachment preserves total domination number for every fixed choice of the two boundary selection flags; the local cost identity above proves this. Opening all cycles therefore yields a tree (T) with the same (m+l) and the same (gamma_t). The annihilation bound and the tree inequality force (T\in\Gamma). Conversely, closing any of the specified disjoint pendant paths preserves (gamma_t) and (m+l); the general inequality supplies the reverse bound on (a), so equality follows. This proves both directions and allows arbitrarily many cycles.


### Explicit second counterexample to the 2019 chain-of-`C_6` sharpness claim

The author's (k=2) correction extends immediately to a distinct valid (k=3) instance. Take three vertex-disjoint (C_6)'s (C_1,C_2,C_3), identify (C_1) and (C_2) at (v_0), and identify (C_2) and (C_3) at (v_1), choosing (v_0v_1\in E(C_2)). The graph has (n=16), (m=18), fourteen degree-two vertices and two degree-four vertices, hence (a(G)=9). Label the remaining vertices on the three cycles cyclically as (a_i,b_i,c_i,d_i,e_i), with (C_1=(v_0,a_1,b_1,c_1,d_1,e_1)), (C_2=(v_0,v_1,b_2,c_2,d_2,e_2)), (C_3=(v_1,a_3,b_3,c_3,d_3,e_3)). Then
[
D=\{v_0,c_1,d_1,v_1,b_2,c_2,b_3,c_3\}
]
is a total dominating set: on each cycle, every nonshared vertex is adjacent to a selected vertex, and each shared vertex (v_0,v_1) is adjacent to the other selected shared vertex. Thus (gamma_t(G)\le8<a(G)=9), contradicting the manuscript's asserted (gamma_t=3k+1=10) for this permitted (k=3) identification. This is an upper-bound certificate only; no claim about the exact (gamma_t) is needed. It reinforces that the source's numerical chain example is not reliable as stated.


### Infinite-family correction and exact recurrence for the adjacent-sharing chain

The (k=3) counterexample is part of an infinite family with an exact transfer solution. Let (G_k) be the chain of (k) six-cycles in which every internal cycle's two articulation vertices are adjacent. Then (n=5k+1), (m=6k), and the degree sequence consists of (4k+2) twos and (k-1) fours, giving (a(G_k)=3k).

A four-state transfer records for the current articulation vertex (i) whether it is selected and (ii) whether it is already dominated by a selected neighbor in the processed part. In state order ((0,0),(0,1),(1,0),(1,1)), exhaustive enumeration of the six-vertex end and middle cycle gadgets gives first vector (f=(3,4,3,4)), middle matrix
[
A=\begin{pmatrix}3&4&3&4\\2&3&3&4\\\infty&3&\infty&3\\\infty&2&\infty&3\end{pmatrix},
]
and last vector (g=(4,3,3,2)). Thus (gamma_t(G_k)=f\otimes A^{\otimes(k-2)}\otimes g) in min-plus arithmetic. Direct multiplication gives (f\otimes A^{\otimes4}=f+10), and the four initial values for (k=2,3,4,5) are (6,8,11,14). Hence (gamma_t(G_{k+4})=gamma_t(G_k)+10) for all (k\ge2), and (gamma_t(G_k)<3k+1) for every (k\ge2). The complete self-contained derivation is in [the correction note](c6-chain-sharpness-correction-agent48.md); [the transfer checker](../sims/c6-chain-transfer-agent48.py) verifies the local tables and min-plus identity.


## 7. Source-status check (separate from proof review)

I independently checked the final published version, not only the author manuscript: Bujtás and Jakovac, *Ars Mathematica Contemporanea* 16(1) (2019), 183–202, DOI 10.26493/1855-3974.1378.11d. The publisher-hosted [PDF](https://omr.fnm.um.si/wp-content/uploads/2018/03/TD-Annihilation-Cactus-Block-6.pdf), p.19, explicitly leaves **Problem 10** (characterize cactus equality graphs) and **Problem 11** (whether a block graph beyond trees and (K_3) can be extremal) open, and states the same (C_6)-chain sharpness example. The exact problem text is at the end of the published paper. This confirms that the candidate's targets are present in the final publication, strengthening the priority case; it is not a complete search of all later literature and does not replace the required second independent review.


The same illustrative (C_6)-chain and numerical claim are repeated in Marko Jakovac's 2026 preprint *Settling the total domination-annihilation conjecture for graphs with minimum degree two*, arXiv:2609.10795, Section 4. The adjacent-sharing (G_3) above is therefore also a counterexample to that preprint's stated sharpness calculation for its specified construction. This does **not** challenge the preprint's main inequality theorem for (delta(G)=2); it only shows that the cited non-cycle sharpness example, as stated, has an incorrect total-domination number. The preprint's broader assertion that arbitrarily large non-cycle equality examples exist may still be true by other constructions (and is consistent with the candidate family here).

## 6. Reproducibility and verdict

The independent checker is `sims/review-connected-equality-agent48.py`. It uses exhaustive subset search and integer arithmetic only; execution returned:

```
PASS: 16 fixed-boundary path/cycle cases; 12 exact theta instances.
```

These finite checks are local corroboration, not a proof of the unrestricted classification. The proof's essential dependencies are the already established general inequality, the classical tree equality theorem, and the reviewed degree/cycle bounds. I found no mathematical counterexample or missing graph-block case in Agent 5's unrestricted argument.

**Final verdict: ACCEPT mathematically** for the four-family connected-graph equality characterization. Scope limitation: I have not independently verified the claimed linear-time recognition algorithm for membership in the classical tree family \\Gamma; the classification proof is the object of this ACCEPT, not the implementation/complexity claim. Keep the result classified as a candidate until a second persistent identity independently reviews this exact unrestricted manuscript and the project's source-priority gate is satisfied. Do not increment the verified distinct original-problem count on the strength of this review alone.
