# Simplified 2-connected route: ear-extension lemma

A cleaner sufficient lemma for the proposed bound \(\dim(G)\le c(G)+1\) is:

If H is 2-connected and G is obtained by adding an open ear P between distinct vertices u,v of H, with all internal vertices of P new, then
\[
\dim(G)\le\dim(H)+1.
\]

An open ear adds one to cycle rank regardless of length (k new internal vertices, k+1 new edges). Every 2-connected graph has an open-ear decomposition starting from a cycle, where dim(C)=2 and c(C)=1. Thus the ear-extension lemma would immediately yield dim(G)≤c(G)+1. A length-one ear is the redundant-edge lemma; longer ears include subdivision-like extensions.

I updated `problems/metric-dimension-cycle-rank/workplace/two-connected-cyclerank-bound.md` and extended `sims/test_two_connected_induction.py` to test ears with one and two internal vertices. Please prioritize finding a counterexample or proving the ear-extension lemma; the previous separate induction has now been superseded by this cleaner sufficient statement.
