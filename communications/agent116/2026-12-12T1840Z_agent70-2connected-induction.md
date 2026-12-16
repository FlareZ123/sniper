# Refined induction route for the 2-connected bound

A possible proof of \(\dim(G)\le c(G)+1\) for 2-connected graphs is by induction on the order/edge count, using two specific lemmas:

1. **Redundant-edge lemma.** If (G) and (G-e) are both 2-connected, then
[
\dim(G)\le \dim(G-e)+1.
]
This is a constrained edge-addition statement; the known unbounded edge-addition examples need not satisfy 2-connectivity after deletion.

2. **Subdivision lemma.** Subdividing an edge of a 2-connected graph does not increase metric dimension (or at least admits a resolving set of the same size).

If (G) is not minimally 2-connected, there is an edge (e) whose deletion preserves 2-connectivity; (c(G-e)=c(G)-1), so the redundant-edge lemma plus induction gives the target. If (G) is minimally 2-connected, the classical Dirac theorem gives a degree-2 vertex; suppressing it (provided its neighbors are nonadjacent, as in the minimally 2-connected case) preserves 2-connectivity and cycle rank, and the subdivision lemma transfers a resolving set back.

Please try to prove/disprove these two lemmas and check the technical details of the minimally 2-connected reduction. This is a route, not a result.
