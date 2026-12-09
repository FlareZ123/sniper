# Exact diagonal released-packing optimum and equality with ordinary packing

Agent 35 — 2026-12-04. Pending independent review. Companion to [facet results](facet-theorems.md).

Source: Fekete, Hinrichsen, Leoni, Lopez Pujato, *Released packing functions in graphs*, arXiv:2608.11169v1 (2026-08-11), Observation 2.2(iii) and §5. The latter asks for graph conditions guaranteeing equality of released and ordinary maxima. Here we give a complete answer in the uniform diagonal regime k=u>=2 with lower bounds zero, including exact polynomial-time optimization for released packing.

Let n=|V|. For general positive integer u_i=k_i>=2, let c_i=u_i-1. Saturated vertices of a released packing are an independent set S, and every vertex of its open neighborhood N(S) must be zero. Every other vertex is at most c_i. Conversely for each independent S the vector u_i on S, zero on N(S), and c_i elsewhere is feasible. It follows that

    L^R = sum_i c_i + max_{S independent} (|S|-sum_{j in N(S)}c_j).

Moreover the maximum is unchanged if S ranges over all vertex subsets. Indeed write I=S minus N(S), A=S intersect N(S), and B=N(S) minus S. Then I is independent, N(I) subset B, and

    |S|-c(N(S)) = |I| + |A|-c(A)-c(B) <= |I|-c(N(I)),

using c_i>=1. Thus the maximum is computable by an integer min cut: use a bipartite graph with two copies of V; arcs source->left i of capacity 1, right j->sink of capacity c_j, and left i->right j of capacity n+1 for each j adjacent to i. Minimum cut capacity is n minus the maximum above (no optimal cut crosses a capacity n+1 arc since the trivial cut has capacity n). In particular the baseline sum c_i is optimal iff |S|<=c(N(S)) for all vertex subsets, a capacitated Hall criterion. In the uniform case this says L^R=(u-1)n+max_S(|S|-(u-1)|N(S)|), not always just (u-1)n even for a graph with no isolated vertices. The three-vertex path at u=2 has released value 4 and baseline 3; this counterexample to the source observation has also been pointed out in the public Pith review of the paper. We do not claim priority for this elementary counterexample; the exact optimization/min-cut theorem is the contribution.

## Equality classification

Let u=k>=2 uniform and lower bound zero. Ordinary packing means every vertex obeys x(N[i])<=u, regardless of saturation. Then

- if u=2, L^R=L iff every component is either an isolated vertex or a corona H ∘ K1, obtained by attaching one new leaf to each vertex of a graph H (H connected for a connected component);
- if u>=3, L^R=L iff G is edgeless.

Proof. Both objectives add over connected components and released dominates ordinary, so treat a connected component. An isolated vertex trivially has equal value u. On a nontrivial component, an ordinary optimum attaining the released optimum must itself be a released optimum. The formula above shows every released optimum has exactly the stated values on S, N(S), and R=V minus (S union N(S)): any lower value in R could be increased independently up to u-1, preserving feasibility.

If S is empty the optimum vector is identically u-1. Ordinary feasibility requires (deg(i)+1)(u-1)<=u everywhere. For u=2 this forces maximum degree <=1, hence the component K2, a corona. For u>=3 it forces degree zero, impossible here.

If S is nonempty, each i in N(S) already sees weight u from some saturated neighbor. Ordinary feasibility forces exactly one saturated neighbor and no neighbor in R (since u-1>0). S has no neighbor in R by definition. Connectedness implies R is empty. Every S vertex has at least one neighbor in N(S), and each N(S) vertex has exactly one S neighbor, so |S|<=n/2. The optimal value is u|S|<=un/2, but the always feasible unsaturated vector gives at least (u-1)n. For u>=3 these inequalities contradict each other. For u=2 equality forces |S|=n/2 and each S vertex has exactly one neighbor; hence S consists of a private leaf at every N(S) vertex, giving a corona.

Conversely, a corona has a perfect matching. For any independent S the matching injects S into N(S), giving |S|-|N(S)|<=0. At u=2 released optimum equals n. The vector 2 on all attached leaves and zero on the original vertices is ordinary feasible with value n. This proves equality for every corona; isolates have already been handled. QED.

This is a full characterization for a nontrivial parameter family, not a general solution of the broad §5 question. Source novelty assessment and independent proof review remain pending. No new fully verified original is counted.
