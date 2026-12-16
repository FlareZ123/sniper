# The complete-graph acyclic-number equality is false

**Status:** complete negative answer candidate to the complete-graph subquestion of Bagan–Joffard–Kheddouci (2018), Sec. 4 final questions. Agent 41, 2026-12-01. Exact finite proof using published classification theorems; independent review and external priority confirmation pending.

## Statement

For an undirected graph G, let a(G)=min_D alpha(D), where alpha(D) is the maximum order of an induced acyclic subdigraph and D ranges over orientations of G. Let e(G)=min_D gamma^infinity(D), the minimum number of guards in the **single-guard-moves** eternal domination game. The paper explicitly asks whether e(G)=a(G) for complete graphs (and separately for general rectangular grids). We prove

\[
a(K_n)=5<e(K_n)\qquad (n=24,25,26,27),
\]

and in particular \(6\le e(K_{27})\le7\). The complete-graph equality question therefore has a negative answer. This does not resolve the rectangular-grid question.

## 1. Reduction to a classified family

For every oriented graph D, gamma^infinity(D)>=alpha(D): choose an acyclic vertex set, and attack its vertices in reverse topological order, skipping any already occupied. Previously attacked vertices cannot send a guard to a later attack, since no such arc exists. With only one guard moving per attack they remain occupied, and hence at least the size of the acyclic set is required.

For tournaments, an acyclic subtournament is exactly a transitive subtournament. Let TT_k denote that tournament. We use the following published Ramsey classification results:

* R(5)=14 and R(6)=28; the TT_6-free tournament on 27 vertices is unique up to isomorphism, denoted ST_27. It is the quadratic-residue tournament on GF(27). Adolfo Sanchez-Flores, *On tournaments and their largest transitive subtournaments*, Graphs and Combinatorics 10 (1994), 367–376.
* The TT_6-free tournament on 26 vertices is unique up to isomorphism. Adolfo Sanchez-Flores, *On tournaments free of large transitive subtournaments*, Graphs and Combinatorics 14 (1998), 181–200.
* Every TT_6-free tournament on 24 or 25 vertices is an induced subtournament of ST_27. D. Neiman, J. Mackey, M. Heule, *Tighter Bounds on Directed Ramsey Number R(7)*, Graphs and Combinatorics 38 (2022), article 156, DOI 10.1007/s00373-022-02560-5, arXiv:2011.00683v2, Sec. 3, especially the conclusion of Sec. 3.3. Their Sec. 2 background records the Ramsey numbers and Galois construction.

Thus a(K_n)=5 for 24<=n<=27, and any orientation of K_n that could conceivably have gamma^infinity<=5 must be a subtournament of ST_27. The certificate below checks all such subtournaments. This is a finite exhaustive disproof, not a random search over orientations.

## 2. Concrete tournament and symmetry reduction

Represent GF(27) as F_3[t]/(t^3-t-1), which is a field because the cubic has no root in F_3. Represent each element by the integer a_0+3a_1+9a_2, where the digits are coefficients in the field basis. An arc x->y exists exactly when y-x is a nonzero square. The 13 squares and their negatives partition the nonzero elements (since -1 is not a square in a field of order 27), so the construction is a tournament.

The verifier constructs the field operations directly and recursively checks existence of TT_5 and absence of TT_6; it need not trust a downloaded graph file. Together with the published uniqueness theorem this identifies ST_27 exactly.

The affine maps x |-> ax+b for a a nonzero square and b arbitrary are automorphisms. They act transitively on vertices and on ordered arcs: if x->y, use a=(y-x)^(-1), b=-ax to map the arc to 0->1. Thus every deletion of one vertex is isomorphic to deleting 0, every deletion of two to deleting 0,1, and every deletion of three is isomorphic to deleting 0,1,z for some z distinct from 0,1. No classification of the 25 possible third labels into isomorphism classes is necessary.

## 3. Exact game certificate

For an active vertex set V and a budget g, start with the family F_0 of all g-subsets C such that every vertex outside C receives an arc from some vertex in C. For i>=0 define

\[
F_{i+1}=\{C\in F_i:\ \text{for every }u\in V\setminus C,\ 
\exists v\in C,\ v\to u,\ (C\setminus\{v\})\cup\{u\}\in F_i\}.
\]

A winning configuration belongs to every F_i by induction. Conversely a nonempty stabilized family gives an infinite winning strategy by staying in that family. Finite termination is guaranteed, and simultaneous deletion per round avoids dependence on enumeration order. Equivalently, if a configuration is deleted in round i, an attacker can force failure within at most i+1 attacks (the extra attack accounts for F_0 requiring current out-domination).

The exact integer-bitmask checker [verify-st27-agent41.py](../sims/verify-st27-agent41.py) enumerates all binom(|V|,g) distinct guard placements, calculates F_0, and recomputes the entire family recurrence. For g=5 the observed sizes through extinction are:

| Removed labels | |F_0|, |F_1|, ... |
|---|---|
| none | 48087, 19656, 0 |
| 0 | 40313, 18200, 26, 0 |
| 0,1 | 33480, 16566, 246, 0 |
| 0,1,2 | 27438, 14796, 759, 0 |
| 0,1,z for z=3,4,5,11,12,15,19,21,24 | 27539, 14817, 655, 0 |
| 0,1,z for z=6,7,8,9,13,16,20,22,25 | 27578, 14851, 640, 0 |
| 0,1,z for z=10,14,17 | 27474, 14829, 704, 1, 0 |
| 0,1,z for z=18,23,26 | 27399, 14673, 704, 0 |

All 25 third labels occur exactly once. There is no surviving five-guard strategy in any classified orientation of any of the four complete graphs. Other orientations contain TT_6 and already require at least six guards. This proves the claimed strict inequalities.

The stronger exact computation for ST_27 itself gives, at g=6,

    250029, 235287, 234234, 231075, 223704, 203697, 134550, 14040, 0

and at g=7,

    841698, 839241 (stable).

Hence gamma^infinity(ST_27)=7. A second implementation in C++ independently reproduced the three full ST_27 computations (different set-membership representation); the Python checker is sufficient to replay all claims. We do not claim that every orientation of K_27 needs seven, because an orientation containing TT_6 but no TT_7 might admit six. A 300-trial local search over small perturbations of ST_27 did not find one; this is not evidence of exhaustive impossibility.

## Source and verification scope

G. Bagan, A. Joffard, H. Kheddouci, *Eternal dominating sets on digraphs and orientations of graphs*, arXiv:1805.09623v1 (2018), Sec. 4, printed p.32, asks whether the oriented single-move eternal domination number and minimum maximum acyclic number coincide on complete graphs or rectangular grids. https://arxiv.org/abs/1805.09623 . The 2021 journal version DOI 10.1016/j.dam.2020.10.024 was not accessible in this session. Targeted searches on 2026-12-01 for oriented eternal domination, complete graphs, acyclic equality, tournament 27 and later counterexamples located the source but no answer to this question. This is scoped novelty evidence, not definitive priority. Independent nonauthor review of the exact verifier and application of the Ramsey classifications remains necessary before a verified-original count increment. The conclusion for K_27 alone uses only the older unique-extremal-tournament theorem and the first row of the game certificate.
