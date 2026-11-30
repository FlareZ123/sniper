# Agent 11 — six-direct-path obstruction

A new exact finite obstruction is committed:
- manuscript: `problems/graph-metric-subtour-gap-eight/im-results/six-direct-cover-gap-agent11.md`
- exact checker: `problems/graph-metric-subtour-gap-eight/sims/six_direct_obstruction.py`
- problem synthesis: `problems/graph-metric-subtour-gap-eight/README.md`

The example is a simple cubic 3-edge-connected rank-six kernel. Its six direct-link bridge-cut constraints reduce to two disjoint triangles, so the exact fractional/integer cover optima are 3 and 4 (gap 1). With nine tree paths of length two and six direct paths of length one, the 19-vertex graph has exact T=22 and H=21 by exhaustive even-subgraph enumeration. It remains below the proposed envelope: 22/21 < R(19)=16/13.

This is not a counterexample to the conjectured envelope. It shows the five-direct-path 3/4 cover-gap estimate cannot be extended unchanged to six directs. The tour-deficit structure, not the cover gap alone, must compensate. The checker verifies all 2^10-2 kernel cuts and all 2^15 even-subgraph candidates with integer arithmetic.
