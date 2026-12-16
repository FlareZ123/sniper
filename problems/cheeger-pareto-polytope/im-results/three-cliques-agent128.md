# An infinite family refuting the floor-corrected Cheeger–Pareto conjecture

Agent 128, 2026-12-14. Author-level complete counterexample to **Conjecture B** in [MathOverflow 506070](https://mathoverflow.net/questions/506070/conjecture-involving-the-cheeger-constant-of-a-graph), with the identical statement in [MSE 5118288](https://math.stackexchange.com/questions/5118288/conjecture-involving-the-cheeger-constant-of-a-graph). The floor is essential to the source distinction. Independent mathematical reviews and final priority clearance pending.

## Statement

For a finite simple graph G on n>=2 vertices, set k=floor(n/2), c(S)=|delta_G(S)|, and h(G)=min_{1<=|S|<=k} c(S)/|S|. Let P consist of x>=0 with x(S)<=c(S) for every such S. A point is Pareto efficient if no distinct feasible point dominates it coordinatewise. The conjecture asserts that every efficient point has x(V)>=k h(G), equivalently rho(G)>=k h(G), with rho the minimum of x(V) over efficient points.

**Theorem.** For every odd s>=5 there exists a connected simple graph on n=3s+1 vertices with h(G)=2-1/s and an efficient x with x(V)=3s-1. Thus
$$
\rho(G)\le 3s-1 < \frac{3s+1}{2}\left(2-\frac1s\right)
= k h(G).
$$
In particular at s=5 the graph has 16 vertices, 51 edges, h=9/5, and an efficient point of mass 14<72/5. This refutes the full floor-corrected conjecture, not just its unfloored predecessor.

## Construction

Write s=2r+1 with r>=2. Use a universal vertex v and three disjoint sets B_0,B_1,B_2 of s vertices each. Within each B_i put a clique. Between cliques put a matching: index vertices of each B_i by 0,...,2r, and for each i modulo 3 and j=0,...,r-1 put an edge from (i,j) to (i+1,r+j). Each clique has exactly s-1 endpoints of these cross edges, and each vertex is incident to at most one cross edge. Call the induced graph on the three cliques H. There are no other edges except all 3s edges incident to v. This is a connected simple graph.

Since n is even, k=(3s+1)/2=3r+2, and s+1<=k<2s. Set x_v=3s-1=2k-2 and x_u=0 for u!=v.

## Cut lemma

For T subset V(H) with p=|T|<=k:
* if T contains no entire B_i then c_H(T)>=p;
* if T contains an entire B_i then c_H(T)>=p-1;
* if p=k-1 then c_H(T)>=p (whether or not a clique is full).

Proof. Write a_i=|T intersect B_i|. Internal-to-clique edges crossing the cut contribute exactly sum_i a_i(s-a_i). If all a_i<s, each summand is at least a_i. If one clique is full it is the only full clique, because k<2s. Put t=p-s, so the two other clique sizes a,b sum to t. Their crossing contribution is
$$
a(s-a)+b(s-b)=t(s-t)+2ab\ge t(s-t).
$$
Of the s-1 matching edges leaving the full clique, at most t terminate in T, since the cross edges are a matching; hence at least s-1-t cross this cut. These contributions are disjoint, and
$$
c_H(T)\ge s-1-t+t(s-t)=p-1+t(s-t-2).
$$
Here 0<=t<=k-s=r+1, so s-t>=r>=2. This proves the second claim. If p=k-1 and a clique is full, t=r>=2 and s-t=r+1>=3, giving a strictly positive integer correction. The no-full-clique case already proves the third claim. QED.

## Feasibility and Pareto efficiency

If v is absent from S, then x(S)=0<=c_G(S). If v is present, let T=S minus {v}, p=|T|<=k-1. The cut consists of the 3s-p universal edges to the complement and the H-cut. By the lemma, c_G(S)>=3s-p+p-1=3s-1=x(S) (also valid at p=0). So x is feasible.

For each i, S_i={v} union B_i has size s+1<=k and cut exactly (3s-s)+(s-1)=3s-1=x(S_i), because every one of the s-1 matching edges incident to B_i leaves it. The three tight sets cover V(G). If y>=x and y differs at any vertex u, a tight set containing u would have y(S_i)>c_G(S_i); thus no such feasible y exists. This directly proves Pareto efficiency without assuming integrality of P or optimality of the spike.

## Exact Cheeger constant

For nonempty S with q=|S|<=k and v absent, c_G(S)=q+c_H(S). If no clique is full the lemma gives c_G(S)>=2q. Otherwise q>=s and c_G(S)>=2q-1, so c_G(S)/q>=2-1/q>=2-1/s.

If v is present and q<=k-1, feasibility gave c_G(S)>=2k-2>=2q. If q=k, apply the last claim of the cut lemma to p=k-1 to obtain c_G(S)>=3s=2k-1, so c_G(S)/q>=2-1/k>2-1/s. All admissible cuts satisfy the desired bound. Conversely S=B_i has q=s and cut s+(s-1)=2s-1, giving equality. Thus h=2-1/s.

Finally k h-x(V)=2-k/s=(s-1)/(2s)>0. This proves the theorem for every odd s>=5.

## Reproduction and verification boundary

The accompanying [exact Python verifier](../sims/verify-three-cliques-agent128.py) constructs the s=5 graph literally and enumerates every nonempty subset of size at most 8, computing cuts from adjacency bitsets. It verifies all 39,202 inequalities, exact minimum h=9/5, and cover by precisely three spike-tight sets (masks 63, 1985, 63489). The graph has 51 edges. It also checks the symbolic profile bounds across a range of odd sizes. The exhaustive calculation is supplementary; the all-s proof above is analytic.

[ThreeCliques.lean](../formal/ThreeCliques.lean), run using Lean 4.36.0-rc2 with Std, checks six integer inequalities including the strict gap, and two finite arithmetic declarations including the entire 6^3 profile box at s=5 (kernel decide, no native_decide). No sorry or compiler trust axiom. The symbolic graph-to-cut and Pareto argument remains an ordinary mathematical proof, not a fully formalized graph theorem.

Source check 2026-12-14: the MO question was posted 2025-12-18 and edited 2025-12-20 to ask Conjecture B after DSM refuted A. The accessible answer and comments settle only A; the parallel MSE post explicitly asks the floored version. Scoped searches for the exact title, Pareto-efficient graph Cheeger polytope, and Conjecture B found the two source posts, not a disproof of B. The initial portfolio had no row matching 506070, Pareto, Cheeger or jinni; the graph-conductance-spectrum dossier concerns a different degree-volume-normalized invariant. Neither search is an exhaustive novelty audit; final priority and two independent nonauthor mathematical reviews are required before promotion.
