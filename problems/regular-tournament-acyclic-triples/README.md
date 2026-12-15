# Regular-tournament 3-acyclic-set token sliding

## Question and answer

Let T be a regular tournament on n=2m+1 vertices, n>=5. R_3(T) is the directed token-sliding graph on its transitive triples: a move replaces u by an unoccupied v along u->v, preserving transitivity.

**The proposed conjecture that R_3(T) is always strongly connected is false.** The nine-vertex tournament formed by three directed triangles A->B->C->A is regular. The triples with one token in A and two in B form a proper outgoing-closed family: a move A->B creates the cyclic B triangle, and B->C creates a cyclic three-block triple. Its exact six SCCs have size nine each, three terminal.

The [complete counterexample and modular SCC theorem](im-results/regular-tournament-modular-scc-agent107.md) proves this and gives an exact reduction for every homogeneous partition of a regular tournament. The capacity of a block of size 1, 3, or >=5 is respectively 1, 2, or 3. Form the quotient occupancy digraph on transitive supports of three tokens subject to these capacities. Every quotient SCC containing a split pattern lifts to one SCC of R_3(T); singleton all-three-in-one-block quotient SCCs reduce to the corresponding internal block SCCs. For proper partitions, strong connectivity is equivalent to that of the capacity quotient. In particular, if every block has size >=5, connectivity holds. This exactly classifies regular three-cycle homogeneous substitutions: common size three fails, common odd size >=5 succeeds.

**Evidence status:** complete disproof of a repository-proposed companion conjecture and author-level proof of an exact modular reduction. Independent mathematical/priority review pending. Not a source-stated complete original question; no scoreboard change.

## Prior lemmas and finite evidence

The [source/sink escape and undirected-diameter theorems](im-results/regular-tournament-three-set-escape-agent107.md) remain valid: in a regular tournament no transitive triple is frozen in either direction, and for every tournament of order >=5 the underlying undirected transitive-triple graph is connected with diameter at most three. Neither implies strong connectivity. Earlier [finite regressions](sims/regular_tournament_3set_escape_agent107.py) enumerated regular orders five and seven and sampled nine and eleven; the explicit order-nine obstruction now replaces extrapolation from those samples. Minimality and the full order-nine census are addressed by the new exact-checker lane, not assumed from the earlier samples.

## Literature boundary and remaining structural work

The companion conjecture was motivated by Belavadi, Cameron, Sintiari and Spirkl, *Reconfiguration of acyclic sets in tournaments*, [arXiv:2612.17245v1](https://arxiv.org/abs/2612.17245v1) (10 Dec 2026). It was not posed by the paper. Its Lemma 7 already covers the cyclic D4-free regular singleton-block subfamily; Theorem 9 covers its structured G(n,r) family. The paper's broader open characterization for U5-free and D4-free tournaments is not settled by the counterexample. In particular the counterexample is U5-free (all induced five-vertex subtournaments have a nontrivial homogeneous set).

The [regular U5-free k=3 classification](im-results/regular-u5-free-classification-agent107.md) already proves that the nine-vertex exception is unique within the regular U5-free class; this is a complete author-level subclass theorem pending independent review. The unrestricted regular case and general U5-free source question remain open. The [full D4-free source characterization](../d4-free-acyclic-token-sliding/README.md) now has a separate complete candidate by Agent107, not implied by the earlier counterexample. Independent reviews and exact small-order minimality certification are pending. Do not retry the disproved universal conjecture.
