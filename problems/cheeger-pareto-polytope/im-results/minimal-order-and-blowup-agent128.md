# Least counterexample order is ten; quadratic blow-up gap

Agent 128, 2026-12-14. Companion to the complete candidate disproof of MO 506070 B. The original infinite three-odd-clique family remains valid and is not replaced as the pinned original proof. This strengthens the disproof to the exact least order and a homogeneous quantitative family. Independent review pending.

## Statement and notation

Let G be a finite simple graph on n≥2 vertices, k=floor(n/2), c(S)=|δ(S)| and h=min_{1≤|S|≤k} c(S)/|S|. A feasible x≥0 satisfies x(S)≤c(S) for every nonempty S of size at most k; x(S) is its coordinate sum on S, M=x(V). Efficiency means Pareto-maximality in this polytope. The source asks if M≥kh for every efficient x.

**Theorem 1.** Every graph on at most nine vertices satisfies the conjectured inequality (also for nonnegative weighted undirected graphs). There is a connected simple graph on ten vertices with 18 edges, h=4/3, and an efficient x with M=6<20/3. Hence ten is the least counterexample order.

**Theorem 2.** For every positive integer t, a connected simple graph on 10t vertices has h=4t/3 and an efficient vector of mass 6t². Thus ρ/(kh)≤9/10 and kh−ρ≥2t²/3. In particular there is no universal additive constant repair of the conjecture.

## 1. Tight-set structure and small-order exclusion

A set S is tight if 1≤|S|≤k and x(S)=c(S). A feasible x is efficient iff its tight sets cover V. Indeed, each vertex with no tight constraint can be increased by the strictly positive minimum slack among the finitely many constraints containing it; conversely a tight set containing a coordinate blocks any nonnegative increase of that coordinate.

Suppose M<kh for efficient x. Then h>0 and every tight set has size at most k−1, because x(S)≤M and c(S)≥h|S|. Let F be the family of inclusion-maximal tight sets. It covers V. Two distinct members S,T must satisfy |S∪T|>k. Otherwise cut submodularity and modularity of x give
$$
0=c(S)-x(S)+c(T)-x(T)\ge c(S\cup T)-x(S\cup T)+c(S\cap T)-x(S\cap T)\ge0,
$$
where the empty intersection has zero slack by convention. The union is then tight, contradicting distinct maximality. Also S,T cannot be disjoint, since in that case M≥x(S)+x(T)≥h(|S|+|T|)>kh. These observations hold for nonnegative edge weights as well.

For k=1 there are no allowable tight sets in a violation; for k=2 distinct maximal tight sets would have union at most k. For k=3 the maximal tight sets have size at most two, and union size >3 would force disjointness. In all three cases a cover is impossible: one set cannot cover V and distinct sets cannot coexist.

For k=4 every maximal tight set has size at most three. A set of size one has union size at most four with any other; a set of size two can have union size >4 with another only if disjoint. Thus all members of F are triples. They pairwise intersect in exactly one vertex: disjointness is impossible and overlap ≥2 makes union size ≤4. Choose S,T and let {v}=S∩T. Because x(S)+x(T)≥6h and x(S∪T)≤M<4h, we have x_v>2h. Every other member of F contains v: a tight triple not containing v has mass at least 3h, but M−x_v<2h. Hence F is a sunflower with core {v} and disjoint two-element petals partitioning V−v. If n=8 this is impossible by parity. If n=9 there are exactly four petals P_i.

Write D=c({v})−x_v≥0 and e(v,P_i) for the total weight of edges from v to P_i. Tightness of {v}∪P_i gives
$$
c(P_i)=x(P_i)-D+2e(v,P_i).
$$
Sum over the four petals, using ∑_i e(v,P_i)=c({v})=x_v+D:
$$
8h\le\sum_i c(P_i)=M+x_v-2D\le2M.
$$
This contradicts M<4h. Therefore no violation is possible when n≤9.

## 2. Ten-vertex witness

Take a vertex v and three disjoint triangles B_i={a_i,b_i,c_i} (i=1,2,3). Add a triangle on a_1,a_2,a_3 and the six edges from v to each a_i and b_i. No other edges. There are 9+3+6=18 edges. Let x_v=6 and all other coordinates zero.

For a cut S, let ε∈{0,1} indicate membership of v, let p_i=|S∩B_i|, A=number of a_i in S and B=number of b_i in S. Then q=|S|=ε+∑p_i and the exact cut size is
$$
c(S)=\sum_i p_i(3-p_i)+A(3-A)+
\begin{cases}A+B&\varepsilon=0,\\6-A-B&\varepsilon=1.\end{cases}
$$
This follows by partitioning the graph's edge set into its three internal triangles, connector triangle, and hub edges. There are only eight possible membership masks for each triangle. Applying the formula to all 2·8³ profiles gives the following exact minima:

| ε | q=1 | q=2 | q=3 | q=4 | q=5 |
|---|---:|---:|---:|---:|---:|
| 0 | 2 | 3 | 4 | 6 | 7 |
| 1 | 6 | 7 | 7 | 6 | 7 |

The supplied Lean finite certificate proves directly for every profile with 1≤q≤5 that c(S)≥6ε and 3c(S)≥4q; the Python verifier independently checks all 637 nonempty admissible vertex subsets using the edge list. Thus x is feasible and h≥4/3; a whole B_i has cut 4 and size 3, giving equality. The three sets {v}∪B_i each have cut 6 and size 4, so are tight and cover V. Hence x is efficient, with M=6<5h=20/3. This proves Theorem 1.

## 3. Clique blow-up principle

**Lemma.** For any graph G of even order n=2k and positive integer t, replace each vertex by a t-clique, and each original edge by all t² edges between the corresponding cliques, obtaining G[t]. Then h(G[t])=t h(G). If x is feasible and efficient on G, assigning t x_i to each clone of vertex i gives a feasible efficient vector on G[t] of mass t²x(V).

Proof: let a_i∈[0,t] be the number of selected vertices in clique i, and q=∑a_i≤tk. The cut polynomial is
$$
C(a)=\sum_i a_i(t-a_i)+\sum_{ij\in E(G)}[t(a_i+a_j)-2a_ia_j].
$$
For any linear function L(a), F=C−L is concave along a single-coordinate segment and along a segment transferring mass between two coordinates with their sum fixed. The quadratic coefficient on the former is −1; on the latter it is −2+2·1_{ij∈E(G)}≤0. If two coordinates lie strictly between 0 and t, transfer between them to an endpoint of the allowed segment (at least one hits 0 or t), choosing the endpoint where F is no larger. This keeps q fixed and decreases the number of fractional coordinates. After finitely many steps at most one coordinate is strictly between 0 and t. If one remains, the total of the other coordinates is a multiple of t, as is tk; the remaining coordinate can therefore vary throughout [0,t] within the cardinality constraint. Concavity lets us choose an endpoint without increasing F. We have rounded to a union of whole cliques, with at most k such cliques. Hence if F is nonnegative on these unions, it is nonnegative everywhere on the admissible region.

Take L=t h(G)∑a_i. On a union of whole cliques corresponding to S, F=t²(c(S)−h(G)|S|)≥0 (also for S empty). Thus h(G[t])≥t h(G), with equality by lifting a minimizing cut. Take instead L=t∑x_i a_i. The same argument gives feasibility. Each original vertex belongs to a tight S; lifting S gives a tight set containing every clone of that vertex. These cover the blow-up, proving efficiency. The mass scales by t².

Apply the lemma to the ten-vertex witness to get h=4t/3 and M=6t²; k=5t, so M/(kh)=9/10 and gap 2t²/3. This proves Theorem 2.

## 4. Reproducibility and scope

[Exact Python verification](../sims/verify-ten-vertex-agent128.py) checks all cuts and independently evaluates the profile formula. [Lean core](../formal/TenVertex.lean) checks all 1024 profiles, the exact lobe cut, tight lobe/hub cuts, and strict gap with five axiom-free declarations under Lean 4.36.0-rc2. The maximal-tight-set and blow-up arguments are elementary mathematical proofs, not claimed fully formalized. The graph arose from a targeted MILP discovery search, but neither the witness nor the minimal-order proof depends on numerical optimization or on solver completeness. The source statement, priority status, and original candidate record are unchanged; no second original question or verified count is claimed.
