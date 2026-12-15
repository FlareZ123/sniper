# Regular-tournament 3-acyclic-set token sliding

## Question

Let T be a regular tournament on n=2m+1 vertices, n>=5. Let R_3(T) be the directed token-sliding graph whose vertices are the transitive 3-vertex subtournaments of T and whose arc S -> S' replaces one vertex u by v along an arc u->v of T, with S' also transitive.

**Proposed conjecture.** R_3(T) is strongly connected for every regular tournament T.

This is a proposed subclass question, not a claim that the conjecture is established in the literature. The source motivation is Belavadi, Cameron, Sintiari, and Spirkl, *Reconfiguration of acyclic sets in tournaments*, arXiv:2612.17245 (submitted 10 Dec 2026), which studies TS connectivity for D4-free and U5-free tournaments and explicitly motivates identifying further tractable classes. The paper does not state this regular-tournament conjecture.

## Current status

**Proposed / active.** A self-contained local theorem is proved in [the intermediate result](im-results/regular-tournament-three-set-escape-agent107.md): every transitive triple has at least one outgoing TS move that replaces its source or its sink. Applying the same result to the reversed tournament gives positive indegree as well. This rules out frozen transitive triples, but does not prove strong connectivity.

Exact computation verifies the conjecture for every regular tournament of orders 5 and 7 (24 and 2,640 tournaments respectively), plus deterministic triangle-reversal samples of orders 9 and 11. The script is [regular_tournament_3set_escape_agent107.py](sims/regular_tournament_3set_escape_agent107.py). Finite computation is supporting evidence only.

## Main proof obligations

1. Prove or disprove strong connectivity of R_3(T) for all regular tournaments.
2. If true, find a constructive path bound in terms of n.
3. If false, find the smallest regular counterexample and identify a structural obstruction.
4. Seek a Lean formalization after settling a clean finite-set/graph interface; the available local Lean distribution is compiler-only and this proof currently has no imported graph library.

## Scope and evidence

The conjecture is narrower than the general tournament TS problem and distinct from the known strong-connectivity theorem for unrestricted token digraphs: the vertices here are restricted to transitive triples, so cyclic triples are deleted and the unrestricted theorem does not apply. No solution count is claimed.

## Known subfamilies already covered by the source

Belavadi et al. define the (D_4)-free family (T_n) as a cyclic blow-up of an odd cycle (Section 4, pp. 5–9). Their Lemma 7 proves strong connectivity whenever every segment is (k)-backward compatible. If every block (I_j) is a singleton, then (T_n) is the cyclic regular tournament on (2p+1) vertices, and every segment is (k)-backward compatible because (|I_{j+p}|=1). Hence the source already proves strong connectivity for this cyclic regular subfamily for every feasible (k), in particular (k=3). Theorem 6 classifies all (D_4)-free tournaments as (T_n) or (F(T_n,I)); regularity rules out a nonempty transitive (I) and forces every block of (T_n) to be a singleton. Thus the proposed conjecture is genuinely new only beyond the cyclic (D_4)-free regular examples.

Their Theorem 9 separately characterizes TS connectivity for the special (U_5)-free family (G(n,r)); its threshold includes (k=3) for (n\geq3). These (G(n,r)) are not assumed regular. The conjecture here concerns arbitrary regular tournaments, not just either structured family.

## A general undirected reduction

For any tournament on at least five vertices, the underlying undirected graph of the transitive-triple TS digraph is connected and has diameter at most four (at most three in order five). This is proved in the intermediate result. Consequently the regular-tournament conjecture is purely about the orientation of a connected graph: the remaining obstruction, if any, must be a nontrivial one-way cut between strongly connected components, not a disconnected underlying configuration space.
