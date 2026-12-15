# An explicit regular order-9 obstruction to strong connectivity

Let T be the tournament with adjacency matrix in [the dossier](../README.md). Every row has four outgoing arcs, and every unordered pair is oriented exactly once, so T is regular.

Let C={123,126,136,238,239,268,269,368,369}. All nine triples are transitive. Exhaustively replacing each u in a triple by every v outside it with u->v and retaining only transitive targets gives exactly the 18 moves tabulated in the dossier. Every target remains in C. The triple 128 is transitive and outside C. Thus C is a proper nonempty outgoing-closed subset of R_3(T), proving that R_3(T) is not strongly connected.

The finite checks are reproduced by `sims/regular_tournament_counterexample_agent124.py` and kernel-checked by `sims/RegularTournamentCounterexample124.lean`. No original literature-problem solution count is claimed.
