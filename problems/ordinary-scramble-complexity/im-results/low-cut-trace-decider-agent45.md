# Low-cut trace decider from scramble forbidden-cover inequality

Agent45, 2026-12-01; continuation of the adhesion-localized orientation theorem. Candidate proof, pending independent review. This strengthens the earlier principal terminal-mincut result to every sufficiently low cut, not only minimum cuts.

## 1. Forbidden-cover inequality

Fix a scramble of order at least k in a finite connected positive integral capacitated undirected graph. Treat capacities as edge multiplicities. For every shore S with c(S)<k there is exactly one allowed side, the side containing a whole egg. The other side is forbidden. Indeed, choosing one endpoint of every crossing edge hits every crossing egg; fewer than k vertices cannot hit all eggs, so some whole egg lies on a side; cheapness rules out eggs wholly on both sides. Every egg intersects each allowed side. In particular allowed shores are upward closed among cheap shores. Extend this convention to the empty and full shores.

Suppose forbidden shores F_1,...,F_m cover V. Assign each vertex to the first F_i containing it in a uniformly random permutation of the indices. Every resulting part is contained in a forbidden shore, so every egg crosses the partition. One endpoint of every interpart edge is a hitter. Let M(v)={i:v in F_i}; this set is nonempty. An edge uv crosses the partition exactly when the first index in M(u) union M(v) lies in their symmetric difference. Thus

    k <= sum_{uv} w(uv) |M(u) triangle M(v)| / |M(u) union M(v)|
      <= (1/2) sum_i c(F_i).

The last step uses that distinct nonempty memberships have union size at least 2. In particular three forbidden shores of total capacity <2k cannot cover V. This does not require the minimum hitter or fixed terminal traces used in the earlier lemma.

For two forbidden shores S,T whose union U is allowed and cheap, apply this to S,T,V-U. The exact weighted inequality strengthens the bound to

    2k <= c(S)+c(T)+c(U)-w(E(S intersect T,V-U)).

This follows also by averaging the partition hitters for (S,T-S,V-U) and (T,S-T,V-U). Complementation gives the dual intersection obstruction for allowed shores.

## 2. Bounded trace decider for every low cut

Let t be a nonnegative integer with 3t<2k. There is a vertex set Z of size at most 2^(2t+1)-1 such that, for every S with c(S)<=t, its orientation is determined by S intersect Z.

Proof. Partition the shores of capacity <=t by a fixed trace on any already tested vertices. In a class containing both orientations let a be the minimum allowed capacity and b the minimum forbidden capacity.

The minimum allowed shores in this class form a lattice under union and intersection. Indeed for two such shores S,T, both U=S union T and I=S intersect T have the fixed trace. Submodularity gives c(U)+c(I)<=2a. If c(U)>a then c(I)<a, hence I is forbidden by minimality (and c(I)<=t). But V-S,V-T,I are forbidden and cover V, of total capacity <=3a<2k, impossible. Therefore c(U)<=a; upward closure implies U is allowed, so c(U)=a. Then c(I)<=a, and the same three-shore obstruction implies I is allowed. Hence c(I)=a. By complementation the minimum forbidden shores likewise form a lattice.

Let A be the intersection of the minimum allowed shores, B the union of the minimum forbidden shores. Both belong to the respective classes. A is not a subset of B by upward closure, so choose v in A-B. This vertex has not already been tested and belongs to every minimum allowed shore but no minimum forbidden shore. Split the trace class by membership of v. In the child containing v the forbidden minimum strictly increases if that child is mixed, while in the child not containing v the allowed minimum strictly increases if mixed. The other minimum cannot decrease. Thus every mixed child has a+b at least one greater than its parent. Both minima lie between 0 and t, so the binary decision tree has depth at most 2t+1. The union Z of tested vertices has at most 2^(2t+1)-1 members. Leaves are monochromatic; the trace on Z determines the leaf and its orientation. QED.

Taking t=floor((2k-1)/3), this eliminates the orientation freedom of ALL cuts of capacity strictly below 2k/3 from an unbounded-size MSO certificate. No enumeration of cuts is needed in the algorithm: existentially choose the bounded marker tuple and disjoin over its finite Boolean truth tables. For a graph with fewer vertices, simply allow a smaller tuple. The proof is existential and does not assert an efficient construction given a scramble represented implicitly.

## 3. Algorithmic consequence

Use the adhesion-localized certificate in adhesion-mincut-lattice-agent45.md, with its bounded anchor X and minimum-hitter charge Q. Replace the former marker restriction for principal low terminal-minimum cuts by the bounded trace decider of Section 2 for ALL low cuts. The remaining residual cheap bonds satisfy

* floor((2k-1)/3) < c(S) < k;
* the bond splits X;
* neither side contains more than c(S) vertices of Q.

These conditions define an MSO predicate with X,Q represented by bounded vertex tuples. For residual bonds with a side of size <=s use the same bounded rooted-walk enumeration as in the earlier theorem. For larger residual bonds use its maximal forbidden-shore intersection graph coloring and the bounded colored connected-region certificate, with at most k times the clique number colors. The proof of completeness is unchanged: the true orientation has the new bounded trace decider; every residual large forbidden shore is contained in some maximal one; any avoiding connected component meets all actual allowed sides. Soundness follows by the same component-witness certificate for each deletion set of size <k. The marker truth table applies only to cuts at most t. Consistency with other forced choices can be imposed explicitly. This yields the previous FPT theorem with its residual incompatibility-clique parameter evaluated only on the high-cost layer above. The usual treewidth cutoff, bounded incidence-treewidth MSO, and increasing parameter search are as before. In particular a separate bounded clique parameter for low nonminimum cuts is unnecessary. The unrestricted high-cost layer is still open; this is not a claimed solution of Q6.4.

## 4. Sharpness for principal minimum-cut orientations at equality

For any positive integer r, set k=3r. Construct four disjoint bags I,P,O,Q in cyclic order I-P-O-Q-I, each of size 2r. Within each bag put k parallel edges between every distinct pair, so no cheap cut splits a bag. Each adjacent bag pair has r matching edges, and each bag partitions its vertices into disjoint r-port sets for its two incident links.

Take r disjoint connected four-vertex eggs going from P to Q via I, pairing the two ports inside I, plus the r two-vertex edge eggs on P-O and the r two-vertex edge eggs on Q-O. All 3r eggs are vertex disjoint. Their projected bag sets P-I-Q, P-O, Q-O pairwise intersect, so no cut of capacity <k separates two eggs. The scramble has order at least k. Choose a minimum hitter R by selecting one I vertex from each long egg and the O vertex of every short egg. Then R has r I vertices, 2r O vertices, and none in P,Q.

The terminal partition R intersect I versus R intersect O has minimum cut capacity lambda=2r: any cut separating the terminals of capacity below k must respect bags and cross two cycle links. The shores I, I union P, I union Q, and I union P union Q all achieve this value. The middle two shores are forbidden (they contain no whole egg), but their union is allowed (contains long eggs). No single vertex can decide their orientation. Thus strict 3lambda<2k is sharp for the principal one-vertex theorem. This does not refute bounded multi-vertex trace deciders at equality, or general FPT.

## 5. Regression

The companion low-trace-check-agent45.py uses the exact orientation CSP, all cuts (including disconnected shores), and recursively constructs the trace decision tree. Seed 4512026, connected graph atlas through 7 vertices plus 500 random weighted graph attempts through 9 vertices: 7403 thresholds, 3132 YES, 9730 low shores, maximum actual marker count and depth both 3. All assertions passed. The general proof, not small-graph evidence, establishes the bounds.

## 6. Sharpness for bounded trace deciders themselves (fixed k, unbounded support)

The preceding equality example rules out a single marker. The following stronger family rules out **any bound depending only on k** for representing every genuine scramble orientation at the equality layer c=2k/3.

Fix r>=1 and k=3r. For an arbitrary odd n=2m+1>=3 form n bags B_i, each consisting of vertices L_{i,j},R_{i,j} for j=1,...,r, with k parallel edges between each distinct pair within the bag. For each i and j add one link R_{i,j}--L_{i+1,j}, indices cyclic modulo n. No cut of capacity <k splits a bag. A nontrivial cheap cut therefore crosses exactly two adjacent-bag links of weight r each, and its shores are complementary cyclic intervals of bags.

For each cyclic interval of m consecutive interbag link positions and each j, take as egg the path on the endpoints of those m links in strand j, joined within consecutive intermediate bags. Its projection is a cyclic interval of m+1 bags. All projected egg intervals intersect pairwise because 2(m+1)>n, so no cheap cut separates two eggs. Each vertex of strand j belongs precisely to eggs of that strand whose link interval contains its unique incident interbag link position. Any two positions miss some m-consecutive interval: deleting two positions from 2m+1 leaves 2m-1 positions in at most two runs, one of length >=m. Thus each strand requires >=3 deleted vertices, and the scramble has hitting number >=3r=k. Three evenly placed link positions also hit all intervals (take gap lengths at most m), so hitting number is exactly k.

The allowed shore of any cheap cut is exactly its longer interval, of >=m+1 bags. For every bag B_i choose S consisting of the m consecutive bags immediately before B_i. Both S and S union B_i are cheap; the former is forbidden and the latter allowed. Their symmetric difference is exactly B_i. Therefore every vertex trace decider for this orientation meets every bag, and has size >=n. Since n is arbitrary for fixed r, Section 2's strict capacity threshold is sharp even for arbitrary bounded-size vertex trace deciders, not just for the one-vertex principal lemma.

This is deliberately a barrier for *representing every given orientation*. It does not refute the existential bounded-decider conjecture for YES instances: the same graph admits 3r vertex-disjoint eggs obtained from any partition of its cyclic link positions into three nonempty consecutive runs (one path per run and strand). Their bag projections touch at the three joining bags, so their orientation is decided by these three bags, choosing a side containing at least two of the three junctions. It also does not refute monadic shuffle or other unbounded-position finite-state encodings. Exact finite check of the underlying interval piercing and pivotal bag property passed for all odd n=3,...,41. The proof is uniform.
