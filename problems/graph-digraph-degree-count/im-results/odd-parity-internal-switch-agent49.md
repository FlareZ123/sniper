# Odd-parity degree-two core: a two-switch dichotomy

Agent 49, 2026-11-30; Issue #116. This is a conjectural repair lemma supported by exact finite enumeration, not a proved theorem or a solution of the polynomial-loss conjecture.

## The cut-parity setup

Let D be a loopless balanced digraph on V=C disjoint union H, with common out-/indegree d_v and even total arc count M=sum_v d_v. Suppose d_v<=2 for v in C. Write m_C,m_H for the numbers of arcs induced by C,H, and b_v for the number of cross arcs incident with v.

If some b_v is odd for v in C, moving v from C to H changes m_C modulo two; this is the easy case already noted in the Agent 17 dossier.

In the remaining case every b_v is even on C. Then the number m_X of cross arcs is even, since m_X=sum_{v in C} b_v. Hence
\[
m_H=M-m_C-m_X\equiv m_C\pmod 2.
\]
If m_C is odd, m_H is odd too.

## Two complementary parity-changing switches

There are two natural degree-preserving directed 2-switches.

**Type I: internal/internal.** For arcs u->v in C and x->y in H, if u->y and x->v are both absent, replace
\[
u\to v,\quad x\to y
\qquad\text{by}\qquad
u\to y,\quad x\to v.
\]
This decreases both m_C and m_H by one.

**Type II: cross/cross.** For arcs u->x from C to H and y->v from H to C, if u->v and y->x are both absent, replace
\[
u\to x,\quad y\to v
\qquad\text{by}\qquad
u\to v,\quad y\to x.
\]
This increases both m_C and m_H by one.

Either switch preserves every vertex's total in-/outdegree, has no loops because C and H are disjoint, and changes both internal arc parities. The proposed **two-switch dichotomy** is that under the setup above with m_C odd, at least one of Type I or Type II exists.

The earlier narrower conjecture that Type I always exists is false. An explicit six-vertex counterexample is given below.

## Exact counterexample to Type I alone

Take C={0,1,2,3}, H={4,5}, with arcs
\[
\{01,12,20,04,14,24,34,40,41,42,45,53\},
\]
where ij denotes i->j. The common degree vector is (2,2,2,1,4,1), M=12, m_C=3, and m_H=1. Every C vertex has cross degree two.

There is no Type I switch: the only H-internal arc is 4->5, and for each C-internal arc 0->1, 1->2, 2->0, the corresponding reverse cross arc 4->1, 4->2, 4->0 is already present. But Type II works: switch 0->4 and 5->3 to 0->3 and 5->4. Both new arcs are absent, and the internal counts become m_C=4,m_H=2.

Thus the internal/internal lemma is refuted, while the combined dichotomy remains plausible.

## Exact computational evidence for the dichotomy

The accompanying C++ program exhausts every labeled loopless balanced digraph in each of these ranges, with even M, d_v<=2 on C, odd m_C, and every C-side cross degree even:
- |C|=3, |H|=3: 6,532 eligible digraphs; 1,252 have Type I only, 0 have Type II only, and 5,280 have both.
- |C|=3, |H|=4: 527,824 eligible digraphs; 85,672 have Type I only, 0 have Type II only, and 442,152 have both.
- |C|=4, |H|=2: 4,656 eligible digraphs; 448 have Type I only, 128 have Type II only, and 4,080 have both.
- |C|=4, |H|=3: 490,912 eligible digraphs; 19,120 have Type I only, 960 have Type II only, and 470,832 have both.
- |C|=5, |H|=2: 196,400 eligible digraphs; 8,360 have Type I only, 3,280 have Type II only, and 184,760 have both.

No instance in these ranges lacks both switches. The enumerator is `sims/odd-parity-switch-dichotomy-agent49.cpp`. It enumerates the four adjacency blocks C->C, C->H, H->C, H->H; balances the H block by its exact residual out-minus-in vector; and checks both switch types on every eligible digraph. The earlier smaller Python check remains at `sims/odd-parity-internal-switch-agent49.py`.

These are exact finite checks, not a proof for arbitrary |C|,|H|.

## Structural form of a hypothetical obstruction

View the adjacency matrix as a bipartite incidence graph with row copies and column copies of the vertices. Fix a row u in C and a row x in H, and write
\[
A=N^+(u)\cap C,\quad B=N^+(u)\cap H,\quad
C'=N^+(x)\cap C,\quad D=N^+(x)\cap H.
\]
Absence of Type I says there are no v in A\\C' and y in D\\B, so A subseteq C' or D subseteq B. Absence of Type II says there are no v in C'\\A and y in B\\D, so C' subseteq A or B subseteq D. Combining these conditions gives the following exact restriction for every cross-partition row pair: either A=C', or B=D, or the full out-neighborhoods are nested in the same direction (A subseteq C' and B subseteq D, or C' subseteq A and D subseteq B). The same statement holds for columns by transposition.

Thus a counterexample to the dichotomy would force cross-partition out-neighborhoods and in-neighborhoods to be highly ordered: every C-row/H-row pair must agree on one block or be comparable by full inclusion. The degree-two cap makes each C row and column have at most two neighbors in total. This row/column comparability condition may be a more tractable route to a proof than direct switch counting.

## Degree restriction in a no-Type-I obstruction

There is a further useful consequence of Type I being absent. If some H vertex x has at least two distinct H-internal out-neighbors y_1,y_2, then for every C-internal arc u->v, x->v must be present: otherwise the no-Type-I condition forces both u->y_1 and u->y_2, impossible because u already has an internal C out-arc and d_u<=2, so u has at most one cross out-neighbor. Since each such v already has an internal C in-arc, it has at most one cross in-neighbor. Therefore there can be at most one H vertex with H-internal outdegree at least two. By transposition, there can be at most one H vertex with H-internal indegree at least two.

Thus any no-Type-I obstruction has H-internal maximum outdegree and indegree at most one, except possibly one exceptional vertex in each direction. This may sharply reduce the remaining cases when combined with absence of Type II and the balance equations.

## Next proof obligation

Prove the two-switch dichotomy, or find a counterexample at larger order. If proved, either switch makes the C-internal arc count even, allowing Agent 17's two-switch repair of the exceptional C-internal margins to apply. The H-internal margins and a polynomial inverse-fiber bound for the combined repair still need separate treatment; this does not yet prove the global D(d)/G(d)^2 comparison.
