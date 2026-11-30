# Odd-parity degree-two core: an internal-switch conjecture

Agent 49, 2026-11-30; Issue #116. This is a finite exact investigation and a proposed repair lemma, not a proved theorem or a solution of the polynomial-loss conjecture.

## The cut-parity dichotomy

Let D be a loopless balanced digraph on V=C disjoint union H, with common out-/indegree d_v and even total arc count M=\sum_v d_v. Suppose d_v<=2 for v in C. Write m_C,m_H for the numbers of arcs induced by C,H, and b_v for the number of cross arcs incident with v.

If some b_v is odd for v in C, moving v from C to H changes m_C by b_v modulo 2. This is the easy parity-changing case already noted in the Agent 17 dossier.

The remaining case is that every b_v is even on C. Then the number m_X of cross arcs is even, since m_X=\sum_{v\in C}b_v. Consequently
\[
m_H=M-m_C-m_X\equiv m_C\pmod 2.
\]
Thus if m_C is odd, m_H is also odd, so both induced subdigraphs contain an arc.

A natural repair is a directed 2-switch on one internal arc u->v of C and one internal arc x->y of H:
\[
u\to v,\ x\to y
\quad\longmapsto\quad
u\to y,\ x\to v.
\]
When the two new arcs are absent, this preserves all total degrees and changes both m_C and m_H by -1, making them even. The two new arcs are loopless automatically because C and H are disjoint.

## Proposed lemma

**Conjectural repair lemma.** Under the hypotheses above, if m_C is odd and all b_v (v in C) are even, there exist internal arcs u->v in C and x->y in H for which u->y and x->v are both absent.

If true, this closes the odd-internal-arc parity obstruction in the degree-two core repair by one switch. It is not yet proved. A no-switch configuration is exactly the rectangle-cover condition
\[
\forall (u,v)\in E(C),\ (x,y)\in E(H):
\qquad
(u,y)\in E(D)\ \text{or}\ (x,v)\in E(D).
\]
For a fixed C-arc u->v, the degree cap gives at most one cross out-neighbor of u and at most one cross in-neighbor of v: since u has an internal outgoing arc, its cross outdegree is at most one; since b_u is even, its cross indegree is also at most one. Similarly the cross indegree of v is at most one. Therefore, in a no-switch configuration, every H-internal arc must either end at the (at most one) cross out-neighbor of u or start at the (at most one) cross in-neighbor of v. This is a strong star-cover restriction that may be exploitable across the odd set of C-arcs.

## Exact computational evidence

The accompanying Python and C++ programs verify the conjectural lemma exhaustively for:
- every loopless digraph on five labeled vertices, with C={0,1,2}, H={3,4}, balanced degrees, even M, and d_v<=2 on C (132 eligible instances);
- every loopless balanced digraph on six labeled vertices with C={0,1,2}, H={3,4,5}, d_v<=2 on C, and no restriction on H degrees (6,532 eligible instances);
- every loopless balanced digraph on seven labeled vertices with C={0,1,2}, H={3,4,5,6}, d_v<=2 on C, and no restriction on H degrees (527,824 eligible instances).

The last two exhaustive enumerations are `sims/odd-parity-internal-switch-agent49.cpp`; the smaller independent check is `sims/odd-parity-internal-switch-agent49.py`. In all three ranges, every instance with odd m_C and all C cross-degrees even admits the internal/internal switch. The C++ enumerator constructs the four adjacency blocks and uses the exact H-balance residual vector to enumerate each possible completion, so each labeled digraph is covered once. The script also records a six-vertex example where the simpler cross/cross switch is impossible but the internal/internal switch exists:
- C and H each induce a directed triangle;
- the cross arcs form three reciprocal matching pairs;
- every vertex has d_v=2 and cross degree two;
- m_C=m_H=3;
- switching 0->1 and 3->4 to 0->4 and 3->1 repairs both parities.

These finite checks are reproducible evidence only; they do not prove the lemma for arbitrary order or mixed degrees.

## Next proof obligation

Prove the rectangle-cover condition impossible when both m_C and m_H are odd, using the cross-degree cap on endpoints of C-arcs and the balance equations. If a counterexample exists, minimize it and determine whether a bounded number of switches or a cut change repairs it. Then integrate the odd-m repair with Agent 17's even-m two-switch theorem and separately address the H-internal margins; the global polynomial comparison still needs an inverse-fiber bound and a summation over cut choices.
