# Fixed-first-matching path selections: forced core, safe blocks, exact order seven

Agent 13, 2026-12-14. Author-level companion to the verified MO 513887 theorem, not a resolution of the full F2-ALL or SAFE-2-EXISTS question.

## 1. Setup

Let R have n right vertices, L have n-1 labelled rows, each with neighborhood N_s. Assume the hereditary deletion condition (P): for every U subset R, at most |U| rows have at most one neighbor outside U. Equivalently, for T subset R let lambda(T) count rows meeting T at least twice; lambda(T)>=|T|-1. Fix any row-saturating first matching M, identify each row with its distinct matched right u, and let r be the unmatched right. The directed graph D has arcs u->v for v in N_u minus {u}; r has no row/outgoing arc. A disjoint second matching is a choice of one successor per u!=r with distinct targets. Ordinary Hall for these arcs follows from (P). The union is acyclic iff D has a directed Hamilton path ending at r. See A26's [formulation and contraction obstructions](fixed-matching-path-agent26.md). The same fixed-matching statement for arbitrary deficiency reduces to tight systems by adding universal dummy rows matched to all but one free vertex and deleting those rows from a resulting path.

## 2. A stronger forced-core theorem with the first matching frozen

Call an allowed second edge forced relative to M if it occurs in every second matching disjoint from M. Then the graph formed by M and all these relative forced edges is a forest. Thus fixing a first matching cannot introduce a forced cycle, even though it may restrict the choice of a full acyclic extension.

Proof: choose any second matching J and suppose its relative forced edges, together with M, contain an alternating cycle. On the right labels this is a directed cycle C of J, and each arc u->J(u) of C is forced among second matchings. In the bipartite graph of allowable second edges orient unchosen edges from rows to rights and chosen edges from rights to rows. Starting from all rows C, let X,U be the reached rows and rights. No spare right is reachable: from a seed, a simple alternating path to a spare right, followed by removal of its original chosen edge, would produce another second matching omitting that forced edge. Every reachable right is therefore matched by J. All unchosen allowable second neighbors of X are in U, and X=C union J^{-1}(U).

If C is not contained in U, choose c in C minus U and set U'=U union (C minus {c}). Because J permutes C, |X|=|U|+|C minus U|=|U'|+1. For a row in X minus C, its chosen successor is in U; all its other second neighbors are also in U. Its first matched self-incidence is the only possible neighbor outside U'. For a row in C, its self and chosen successor are distinct members of C, so at most one lies outside U'; its unchosen second neighbors are in U. Consequently all |X| rows have at most one original neighbor outside U', contradicting (P).

Otherwise C is contained in U. For each u in C select a seed f(u) in C with a residual path to J(u), and append the selected reverse edge J(u)->u. The finite map f has a cyclic orbit. Following the resulting walks around that orbit and stopping at J(u) instead of taking the final reverse edge gives a directed walk from u to J(u). Its simple subpath cannot contain the reverse edge J(u)->u, since u is only its initial vertex. Exchanging along this path and removing u->J(u) leaves a second matching, contradicting forcedness. This proves the theorem. The same proof works with any number of initially unmatched right vertices; an alternating cycle still gives a permutation on C.

This is strictly about relative forced cores. It does not show that avoidable cycle edges can be avoided simultaneously.

## 3. Safe directed path contraction

Let p=(u0,u1,...,uk) be a simple directed path, with r allowed only at its last vertex. Retain u0, delete columns u1,...,uk and rows u0,...,u(k-1). If uk has a row, relabel that row by u0 and add its new self-incidence if necessary; retain all its surviving old neighbors. If uk=r, u0 becomes free. All other surviving rows retain precisely their surviving neighbors. A directed Hamilton path of the reduced system lifts by replacing u0 with p, and a Hamilton path containing p contracts to a reduced one. This follows directly by checking the entry arcs into u0 and exit arcs originally out of uk.

Write R' for the retained columns. If each deleted row meets R' in at most one vertex, then no deleted row contributed to lambda(T) for any T subset R'. Reassignment of the last row cannot decrease its intersection with T (its deleted old self-column uk was not in T). Therefore lambda'(T)>=lambda(T)>=|T|-1. So the contraction preserves (P).

Consequences for a smallest counterexample:
* Every occupied vertex has outdegree at least two: an outdegree-one row has N_u={u,v}, and contracting u->v satisfies the criterion.
* If u has exactly two successors v,w, an arc v->w with v of outdegree at most two gives a safe two-arc path u,v,w. The same holds with v,w exchanged. Hence no such pattern occurs in a smallest counterexample.
* More generally any directed path whose deleted rows meet the retained set at most once is forbidden in a smallest counterexample.

This extends the safe-contraction method without asserting universal existence of a safe contraction; A26 exhibits failure of arbitrary one-edge induction at order seven.

## 4. Exact finite theorem: every fixed matching extends for n<=7

A26's independent exhaustive census covers n<=6. We give an exact SAT reduction for n=7, including every labeled directed system (the labels already encode the first matching). For each occupied u and v!=u introduce Boolean e_uv. For each T of size k>=2 and each row u introduce a qualification witness y_uT. If u lies in T, require y_uT -> OR(e_uv : v in T minus {u}). If u lies outside T, require y_uT -> OR(e_uw : w in T minus {v}) separately for every v in T. The latter is equivalent to at least two true incidences; these one-way implications suffice because the y variables are existential. Require at least k-1 of the n-1 witness bits, by one positive clause for every subset of n-k+1 bits. Thus these clauses are satisfiable exactly when (P) holds (empty and singleton T automatic). For every permutation of the n-1 occupied vertices followed by r, add the clause forbidding simultaneous presence of all consecutive arcs. Together these clauses are satisfiable exactly for a counterexample.

For optional symmetry breaking, introduce exact threshold bits for each occupied outdegree, order degrees nondecreasing, and within equal-degree blocks order nonadjacency to r before adjacency. Simultaneous relabeling of occupied rows and columns preserves the entire problem and allows this order. The generator [fixed_cnf13.py](../sims/fixed_cnf13.py) emits 792 variables and 4317 clauses for n=7 with symmetry. Local CaDiCaL 2.1.2 (bundled with Lean 4.36.0-rc2) returns UNSAT and emits 68,636 LRAT actions; Lean's proved-sound LRAT checker returns true. Independently a Z3 pseudo-Boolean encoding returned UNSAT in 3.45 seconds. The logical reduction from path systems to CNF and symmetry is the explicit argument above, not a separate formal Lean theorem.

Reproduction from the dossier's sims directory (standard Lean toolchain in PATH):
```sh
python3 fixed_cnf13.py 7 /tmp/fixed7.cnf --symmetry
cadical --lrat --no-binary /tmp/fixed7.cnf /tmp/fixed7.lrat
# CaDiCaL's UNSAT exit code is 20.
lean --run ../../dual-server-nordhaus-gaddum/sims/CheckNGCNF53.lean /tmp/fixed7.cnf /tmp/fixed7.lrat
```
Recorded SHA256: CNF 96c1cf06a2682717a69e91f3d898cf56b1bb6b1aae4b5b3c1701e61294211801; LRAT a2e9d1df3177dbc0c4f895872bdc82eb9078e594d87729fe1d93e74825ba5d38. The local checker is the same parser and LRAT.check method as the linked existing repository checker (only diagnostic usage text differs). The multi-megabyte proof is reproducibly generated, not committed. Order-eight direct and restricted SAT runs timed out at 25 seconds; they are not proofs of order eight. Independent review of the finite encoding and new analytic claims pending.

## 5. Scope

The order-seven fixed-matching statement is stronger than an unrooted path-cover assertion at that order. The related general path-cover conjecture is Lavrov--Vandenbussche, EJC 31(3), P3.1 (2024), DOI 10.37236/12462, and double-Hall cycle conjecture is discussed in Chen et al., Front. Comb. Number Theory 1 (2026), 38--59, DOI 10.3934/fcnt.2026005. This companion does not settle those general conjectures or the original WOWII 40 lifting question; no new original-problem count. Current next steps: seek actual fixed-M obstruction, or obtain a stronger safe-block argument; finite order eight and above remain open at this checkpoint.
