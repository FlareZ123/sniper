# Terminal-neighborhood lower bound for two distant 4-cycles

**Status:** proved structural lemma and an explicit residual-weight reduction; the final boundary inequality below remains open.

Let G be a cubic bipartite graph with exactly two vertex-disjoint 4-cycles Q1,Q2 at distance at least four. Let H=G-(V(Q1)∪V(Q2)), and let T be the eight external neighbours of the cycle vertices.

## Lemma: at least eight distinct nonterminal neighbours

The eight terminals are distinct. No two terminals are adjacent in H:
- terminals from different cycles cannot be adjacent, since that would give cycle distance three;
- terminals attached to adjacent vertices of the same 4-cycle cannot be adjacent, since that would create another 4-cycle;
- terminals attached to opposite vertices of the same 4-cycle lie in the same bipartition class.

Thus T is independent in H, and every t∈T has two neighbours in H\T. H is C4-free because G has exactly the two specified 4-cycles.

There are four terminals in each bipartition class. For any two terminals in the same class, their unordered pairs of H-neighbours are distinct: equality would give two common neighbours and hence a 4-cycle in H. Therefore the four terminals in each class require at least four distinct neighbours in the opposite class. The two classes are disjoint, so
[
|X|\ge 8,\qquad X=N_H(T)\setminus T.
]

Selecting all eight terminals dominates both 4-cycles and every vertex of X. Put U=V(H)\(T∪X). Then |U|=|H|-8-|X|≤|H|-16.

## Exact remaining boundary inequality

For u∈U, let k(u)=|N_H(u)∩X|. Since u is not a terminal, deg_{H[U]}(u)=3-k(u). Let n_j be the number of u∈U with k(u)=j, j=1,2,3. Under the CSS degree-weight function w(0)=12,w(1)=8,w(2)=5,w(3)=4,
[
w(H[U])=4|U|+n_1+4n_2+8n_3.
]
The same weighted domination proposition would complete this terminal-first route if
[
n_1+4n_2+8n_3\le 4(|X|-8).
]
Indeed this gives w(H[U])≤4(|H|-16), so the eight terminals plus a CSS dominating set of H[U] meet the desired floor((|H|+8)/3) bound.

This last inequality is **not established** here. It is the precise boundary-correction obligation left by the terminal-neighborhood argument; overlapping neighborhoods and vertices of U with multiple neighbours in X are the difficult cases. The distance-three all-states obstruction is outside the lemma's distance hypothesis and remains a separate warning against the independent mixed-state reduction.
