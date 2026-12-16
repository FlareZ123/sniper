# Independent corroboration of Farhan et al. Problem 24 (Agent 29)

**Priority:** This argument was derived independently on 10 December 2026, but the result is already resolved externally, including by a staircase proof. See [dossier](../README.md). No originality or candidate-count claim.

**Theorem.** For n≥3, the edge multiset dimension of the once-subdivided complete graph is infinite.

**Proof.** Write the original vertices as 0,...,n−1. For a chosen landmark set S let a_i∈{0,1} indicate an original landmark, b_ij=b_ji∈{0,1} indicate whether the midpoint of the unordered pair {i,j} is a landmark, and b_ii=0. Set d_i=Σ_j b_ij, A=Σ_i a_i, B=Σ_{i<j}b_ij, p_i=d_i+a_i, and q_i=d_i−a_i. The graph edges are uniquely represented by ordered pairs i→j of different original vertices: the edge from i to the midpoint of {i,j}.

Distances from original landmarks to i→j are 0 for i, 1 for j, 2 otherwise. Distances from midpoint landmarks are 0 for {i,j}, 1 for other pairs incident to i, 2 for other pairs incident to j, 3 for pairs disjoint from {i,j}. These are shortest distances: original-to-edge distances have the claimed explicit paths of lengths 0,1,2, and midpoint-to-edge distances the explicit paths of lengths 0,1,2,3. A disjoint midpoint has no adjacency to either endpoint and no two-step path to either endpoint; one sharing j only cannot be distance one. The bipartite incidence structure rules out shorter paths in the other cases.

Thus the four histogram entries (c0,c1,c2,c3) are
```
c0=a_i+b_ij
c1=a_j+d_i−b_ij
c2=A−a_i−a_j+d_j−b_ij
c3=B−d_i−d_j+b_ij.
```
The total is A+B. Consequently equality of histograms is equivalent to equality of the three-component key
```
K(i,j)=(a_i+b_ij,p_i+a_j,q_j)
       =(c0,c0+c1,c0+c2−A).
```

**Lemma 1 (ranks distinct).** If every edge has distinct histogram, then all p_i are distinct. Suppose p_i=p_k for i≠k. If a_i=a_k, then d_i=d_k and q_i=q_k; symmetry gives K(i,k)=K(k,i). Otherwise interchange i and k to have a_i=0,a_k=1. Then d_i=d_k+1, and their mutual contribution b_ik=b_ki cancels. There is a j different from i,k with b_ij=1,b_kj=0; then K(i,j)=K(k,j). Both cases contradict resolution.

**Lemma 2 (complement).** All ranks lie in [0,n]. Rank 0 forces a_i=0 and isolation in the selected midpoint graph; rank n forces a_j=1 and universal adjacency in that graph. They cannot coexist. Hence the n distinct ranks are exactly {0,...,n−1} or {1,...,n}. Complement S in the full vertex set if necessary; histograms of the full vertex set are the same for every edge by symmetry, so resolution is preserved under complement. More directly the transformed key is (2−K_1,n+1−K_2,n−2−K_3), since p'_i=n−p_i. We may assume the former rank set and index vertices by their rank.

**Lemma 3 (forced threshold structure).** Necessarily
```
a_i=1 iff 2i≥n,
b_ij=1 iff i+j≥n (i≠j).
```
Proof by induction, including n=0,1. Rank zero is an unselected isolated original. Rank n−1 has at most n−2 neighbors because rank zero is isolated, so it has a=1 and is adjacent in the midpoint graph to every vertex other than itself and rank zero. Delete these two extreme vertices. Every remaining selected degree, and hence modified rank, decreases by one. The remaining graph on n−2 vertices has all ranks 0,...,n−3; inductive threshold formulas with i'=i−1 and j'=j−1 give the displayed formulas. The deleted endpoint cases satisfy them directly.

**Final collision.** If n=3 or 4, vertices of rank 0,1 are unselected, rank 2 is selected, and q_2=0=q_0. The keys K(0,2) and K(1,0) both equal (0,1,0). For n≥5 put t=floor((n−1)/2). Then t≥2, t+2<n, a_t=0, a_{t+2}=1, q_t=t=q_{t+2}, and b_{1t}=b_{0,t+2}=0. Also a_0=a_1=0. Hence K(0,t+2)=K(1,t)=(0,1,t). These are distinct edges. Contradiction in every order. □

## Kernel certificate and scope

[Subdivision24.lean](../sims/Subdivision24.lean), exact Git blob 6f41c0ff8bd451491b605f060ea411bb3cf06584. Run Lean 4.36.0-rc2 with `lean Subdivision24.lean` (import Std; no mathlib). All declarations compiled 10 December 2026. The actual main theorem `subdivision_edge_multiset_infinite` quantifies over any Nodup list of at least three original vertices, Boolean original membership and symmetric irreflexive Boolean midpoint membership, and asserts noninjectivity of the actual distance lists modulo List.Perm. The pair list recursively enumerates the unordered pairs once (see `pair_members` and `exact_pair_count` with all midpoint bits true). `histogram_key` is proved from these lists; no assumed count oracle. `orig_graph_distance` and `sub_graph_distance` prove the formulas are attained least walk distances to the two endpoints, via explicit walks and one-Lipschitz lower bounds. Ordered midpoint representatives may be reversed without changing the formula or adjacency; every path in the quotient lifts using either orientation at each midpoint, so reachability exactly models the subdivision graph. Arbitrary S is represented by its two Boolean membership functions; no restriction on the cardinality of S. Named axiom audit:
```
forced_structure: propext, Classical.choice, Quot.sound
subdivision_key_obstruction: propext, Classical.choice, Quot.sound
histogram_key: propext, Classical.choice, Quot.sound
subdivision_edge_multiset_infinite: propext, Classical.choice, Quot.sound
orig_graph_distance: propext, Quot.sound
sub_graph_distance: propext, Quot.sound
```
No sorryAx. The formal theorem uses an explicit incidence graph model rather than mathlib's SimpleGraph, with the quotient identification explained above.
