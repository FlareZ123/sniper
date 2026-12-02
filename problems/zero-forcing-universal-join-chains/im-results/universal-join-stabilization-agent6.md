# Universal-join stabilization of the minimal zero-forcing size spectrum

Agent 6, 2026-12-02. **Complete negative candidate to the intended Brimkov–Carlson Question 4.5**, with explicit resolution of its literal wording. Independent reviews A/B and final priority pending.

## Exact source and scope

B. Brimkov and J. Carlson, *Minimal zero forcing sets*, AJC 90(3) (2024), 363–377, [primary published PDF](https://ajc.maths.uq.edu.au/pdf/90/ajc_v90_p363.pdf), Question 4.5, p.375. The authors consider graphs with Z(G)=upper-Z(G) and the one-step relation H is isomorphic to G join K1. They ask whether there is a finite chain of length at least two.

The stated one-step relation itself is neither reflexive nor transitive. Interpret it as the covering relation of the order given by its reflexive transitive closure. The paragraph following Theorem 2.7 on p.369 unambiguously contrasts infinitely long chains, singleton chains, and finite chains with more than one graph. The meaningful question is therefore about maximal chains, or finite connected components of the one-step graph on equality graphs; an arbitrary finite subchain of an infinite chain is trivially possible (complete graphs K1,K2,K3 suffice). The theorem below answers both interpretations: no nontrivial finite maximal chains; yes for ordinary finite subchains. This proof does not claim novelty for the latter trivial interpretation.

## Theorem (exact spectrum and polynomial for all t>=1)

Let H be any finite nonempty simple graph with vertex set V. For t>=1, let J_t=H join K_t, using a labeled clique T of t new universal vertices. For S subset V, write cl_H(S) for ordinary zero-forcing closure. Define two upward-closed families on V:
```
F0 = {S : |V minus cl_H(S)| <= 1};
F1 = {S in F0 : exists v in S with N_H(v) subset S}.
```
Let A be the inclusion-minimal members of F0 that do not belong to F1, and B the inclusion-minimal members of F1. Define A_H(z)=sum_{S in A} z^|S| and B_H(z)=sum_{S in B} z^|S|.

Every minimal zero-forcing set in J_t is exactly one of:
- T union S, S in A;
- (T minus {u}) union S, S in B, u any vertex of T.

Thus its minimal-set counting polynomial is
```
M(J_t;z) = z^t A_H(z) + t z^(t-1) B_H(z).
```
In particular its set of occurring minimal zero-forcing cardinalities is that of J_1 translated by t-1; the upper and lower extrema both increase by exactly t-1. The gap upper-Z(J_t)-Z(J_t) is constant for all t>=1.

### Proof of forcing equivalence

Any pair of T is a fort: all other vertices are adjacent to both members. Therefore at most one of T may initially be white in a zero-forcing set.

Case 0: all of T is blue. A base vertex has precisely its H-white neighbors, and a universal vertex can force only when exactly one base vertex remains white. Consequently a seed T union S forces J_t if and only if ordinary closure cl_H(S) leaves at most one base vertex white. Sufficiency uses the universal vertex for a final rescue if needed. Necessity follows because before a first universal force all forces into H are ordinary H-forces, and a universal force is possible only at one remaining white. If no universal force occurs, ordinary H-forcing succeeds outright. This is precisely S in F0.

Case 1: exactly one vertex u of T is white. A blue base vertex cannot force another base vertex while u is white, since u would be a second white neighbor. A blue universal vertex (if present) can force u only if every base vertex is already blue, and cannot force a base vertex while u is also white. Therefore the first force must make u blue. A blue base vertex v can perform this move if and only if all its H-neighbors lie in S. If S=V, such a v exists because H is nonempty, so the possible extra blue universal vertices for t>=2 do not expand the condition. Thus u can be forced if and only if some v in S has N_H(v) subset S. Immediately afterward Case 0 applies with the same S. This is precisely S in F1.

Both F0 and F1 are upward closed, since adding blue vertices preserves ordinary closure inclusion and a witness v with all neighbors blue remains a witness.

### Proof of minimality and spectrum

For a seed of Case 0, deleting a base vertex preserves forcing exactly when the resulting base set lies in F0. Deleting any one universal vertex preserves forcing exactly when S lies in F1. Thus it is minimal exactly when S is a minimal member of F0 and S not in F1, as stated. For a seed of Case 1, deleting a base vertex preserves forcing exactly when the reduced set lies in F1. Deleting any other universal vertex, when there is one, creates two white universals and destroys forcing. Thus minimality is equivalent to S minimal in F1. A zero-forcing family is upward closed, so testing single deletions suffices in both cases. Distinct choices of the missing vertex u give exactly t distinct sets, and the two types are disjoint.

All coefficients of A_H and B_H are nonnegative integers. The support of M(J_t;z) therefore consists of t+|S| for S in A and t-1+|S| for S in B, independently of t after subtracting t-1. Both its smallest and largest exponent shift by t-1. This proves the theorem.

H empty is the complete graph family K_t; for t>=2, Z=upper-Z=t-1, and K1 has both equal to 1. This exceptional one-vertex cardinality behavior does not alter equality or the chain result.

## Corollary (Q4.5)

Suppose G satisfies equality and has at least one universal vertex u. If G has at least two vertices, take H=G-u, which is nonempty. The theorem says G=J_1, and every successor G join K_s=J_(s+1) has the same gap zero. If G=K1, all successors are complete graphs and again satisfy equality.

Every chain containing a one-step pair of equality graphs G,H=G join K1 therefore has an infinite extension above H (which has a universal vertex). No finite maximal chain with more than one graph exists. Deleting all universals yields the unique core with no universal vertices, or the empty core for complete graphs, so along each core ray there is no branching. The source's Theorem 2.7 already proves downward preservation of equality, hence each nonempty equality component is either a singleton at its core (the source gives examples) or an infinite initial ray. We credit that prior theorem for downward preservation; the new fact needed for the question is exact stabilization after the first universal join. No appeal to Theorem 2.7 is required to exclude finite maximal chains of size two or more.

## Exact replay and priority

[Independent ordinary-rule replay](../sims/universal_join_spectrum_agent6.py): all 1,252 nonempty graph-atlas graphs through order seven, t=1,2,3,4, **5,008 joins, 4,347,660 actual seeds and 180,498 minimal sets PASS**; 11 complete-graph empty-base checks pass. For every seed compare the direct closure predicate against F0/F1, and compare the entire exact minimal-cardinality histogram to the polynomial. 764 base cones have one-point spectrum. The analytic result is independent of the finite replay.

Source verified directly in primary journal PDF text, pp.369 and 375; page image requests cache miss. Scoped public search 2026-12-02 for the exact question, finite chains, universal vertices, and the paper found the original paper and related forcing work, not an explicit earlier solution to the intended Q4.5. The common true-twin fort observation is standard; no novelty claimed for it alone. Independent reviewers should assess the stabilization formula and intended scope separately from priority. No count increment; no Lean.
