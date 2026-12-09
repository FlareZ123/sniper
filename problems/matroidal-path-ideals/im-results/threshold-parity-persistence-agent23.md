# Threshold graph path matroids: complete all-length classification and parity persistence

**Scope.** This solves the fixed-length and persistence classification of Nasernejad–Khashyarmanesh–Qureshi (arXiv:2105.05910v2, end of §2) within threshold graphs, including disconnected threshold graphs. It is an analytic companion theorem, not a resolution of their unrestricted questions. The entire nonzero matroidal length spectrum is computable by one quadratic-time arithmetic scan. In particular an even matroidal length forces every larger nonzero length to be matroidal; an odd matroidal length forces every larger odd nonzero length to be matroidal. The parity restriction cannot be removed.

## 1. Notation and theorem

A threshold graph has a partition into an independent set I={u_1,...,u_p} and a clique D={v_1,...,v_q}, with nested neighborhoods
```
0 <= h_1 <= ... <= h_p <= q,
N(u_i) = {v_(q-h_i+1),...,v_q}.
```
This representation follows directly from the isolated/dominating creation sequence: take its isolated vertices (including the first vertex) in reverse creation order, and its dominating vertices in forward order. It includes isolated vertices h_i=0. The ordered ground set is u_1<...<u_p<v_1<...<v_q. Let B_t be the family of t-sets supporting a simple path; we distinguish B_t empty from matroidal.

Define g_0=0 and greedily
```
g_j = min { i > g_(j-1) : h_i >= j }.
```
Stop when no such index exists, and let M be the number of defined positive indices. Thus M is the maximum size of a matching from I to D. Put
```
L = q + M + [M=q and g_M<p].
```
The convention g_0=0 handles an independent graph as well. For j=1,...,M put H_j=h_(g_j), retain every vertex outside N(u_(g_j)) and retain just its j-1 strongest vertices inside that neighborhood. The induced threshold graph has parameters
```
q_j = q-H_j+j-1,
h_i^(j) = min(h_i,j-1) + max(0,h_i-H_j).
```
Compute its own greedy sequence g'_a, size M_j, and define
```
L_j = q_j+M_j+[M_j=q_j and g'_(M_j)<p].
```

**Theorem.** For every t>=2:
* B_t is nonempty iff t<=L.
* When nonempty, B_t is nonmatroidal iff t belongs to at least one of the integer intervals [2j,L_j], j=1,...,M (ignore reversed intervals).
* When matroidal, its matroid is a Schubert (shifted) matroid in the specified order. A minimum Gale basis is given by the coordinatewise minima of all supports; below we give a polynomial construction.
* If B_t is nonempty and matroidal, every nonempty B_u for u>t and u≡t (mod 2) is matroidal. If t is even, this holds without the parity condition.

Consequently a threshold graph has upward persistence from a specified nonzero length t iff t is matroidal and, when t is odd and t+1 is nonzero, t+1 is matroidal. Two consecutive matroidal lengths always suffice. The even and odd good lengths each form a terminal interval within their respective nonzero parity classes. The interval formula gives all failures and both cutoffs in O(pM+n) arithmetic operations given the nested-neighborhood representation, using a difference array for interval union. The usual adjacency-matrix construction costs at most O(n²). No exponential path enumeration is needed.

## 2. Path criterion and longest paths

For a selected set S, let its independent vertices have indices i_1<...<i_a, and its clique vertices have indices d_1<...<d_b. Then S is traceable (when nonempty) iff
```
a <= b+1,
d_(b-j+1) >= q-h_(i_j)+1   for 1<=j<=min(a,b).       (1)
```

Necessity: along a Hamilton path of S, for any nonempty X contained in the independent vertices, counting path edges incident to X gives |X|<=|N_S(X)|+1. If equality holds, both path endpoints lie in X, every vertex of N_S(X) has two incident path edges from X, and no path edge leaves X∪N_S(X). Thus S=X∪N_S(X). The bound a<=b+1 follows. If the inequality in (1) fails for j<=min(a,b), the first j independent vertices have at most j-1 neighbors in S. The only possible equality case would give a=j and b=j-1, contradicting j<=b.

Sufficiency: pair each of the first min(a,b) independent vertices with the correspondingly strongest clique vertex (the latter are distinct). If a<=b, traverse these pairs in increasing independent index, using the clique vertex of each pair to enter the next independent vertex: its neighborhood contains that of the preceding one. Append any unused clique vertices; the case a=0 is just a clique path. If a=b+1, do the same, then append the unmatched easiest independent vertex. Singleton cases are immediate. This constructs a path.

A fully matched independent subset of size a has ordered indices at least g_1,...,g_a, by induction using (1) and the strongest available clique vertices. Conversely the greedy set is matched to the strongest a clique vertices. The largest ordinary support (a<=b) therefore has size q+M, by taking all D and the greedy matched I. A balanced-plus-one support (a=b+1) has size at most 2M+1; it can exceed q+M only if M=q, and is then possible exactly if g_M<p. This proves L and, applied to the capped graph, each L_j. Every smaller positive size is realized by a subpath.

## 3. Shifted basis families and the exact neighborhood condition

For ordered t-sets A=(a_1<...<a_t), B=(b_1<...<b_t), write A<=_G B if a_i<=b_i at every coordinate. The vicinal preorder of our graph is the displayed vertex order: if x<y then N(x) minus {y} is contained in N(y) minus {x}. Replacing a path vertex x by an unused larger vertex therefore preserves every incident path edge. Repeated such replacements imply B_t is upward closed in Gale order.

For any nonempty upward-closed t-uniform family F on an ordered finite ground set, let c_i=min_{A in F} a_i; these strictly increase, so C=(c_1,...,c_t) is a t-set. Then F is a matroid basis family iff C belongs to F. Necessity follows from the minimum-weight greedy basis for a matroid: it simultaneously maximizes every prefix cardinality, hence realizes all coordinate minima. For sufficiency, if C belongs then upward closure gives exactly the t-sets A with A>=_G C. Equivalently these obey |A∩[1,k]|<=r_k:=|C∩[1,k]| for every k. For exchange between A and B, fix x in A minus B and choose the largest y in B minus A. If y>x all prefix counts weakly decrease. If y<x and A-x+y violates a prefix bound, it must be for y<=k<x with A saturated there. All of B minus A lies in that prefix, but at least one of A minus B (namely x) does not, forcing B to violate the same bound. Contradiction. Thus the family is a matroid, with the stated Schubert basis description.

For fixed nonempty B_t let r=floor(t/2), J=min(r,M), and let A be the maximum possible number of independent vertices in a support. If t=2r+1 and g_r is defined with g_r<p, A=r+1 (the balanced-plus-one case). Otherwise A=J; indeed any support then has a<=r, a<=M, and nonemptiness implies t-J<=q, so the greedy J independent vertices and t-J clique vertices are feasible. In either case min(A,t-A)=J.

For every j<=J, the coordinatewise minimum c_j of the ordered supports is u_(g_j). Any support having at least j independent vertices must meet the first j matching inequalities (1); its j-th independent index is at least g_j. A support with fewer than j has a clique vertex in that position, and a support with A independent vertices using the greedy choices achieves all these minima. If A=r+1, its last independent coordinate minimum is u_(g_r+1) by the same reasoning, since that last vertex is unmatched. Thus C has precisely A independent vertices, and at its clique coordinates the matching inequalities (1) are precisely
```
c_(t-j+1) >= v_(q-H_j+1)  for j=1,...,J.
```
Every support has at least J clique vertices. The inequality for c_(t-j+1) holds iff every support has at least j vertices in N_j=N(u_(g_j)). We have proved the central equivalence:
```
B_t is matroidal iff each t-path support meets N_j in >=j vertices
for every 1<=j<=min(floor(t/2),M).                 (2)
```

A path violating the j-th bound uses at most j-1 vertices in the terminal interval N_j. Move those vertices to the strongest j-1 in N_j, using vicinal domination and preserving path edges. Hence a violating support exists iff the capped graph has a t-path. It has longest order L_j by Section 2; its neighborhood counts are exactly h_i^(j) as stated, since the retained strongest vertices contribute min(h_i,j-1) and the weak vertices outside N_j contribute max(0,h_i-H_j). This proves the interval formula.

For explicit C, let r_k=max_{S in B_t}|S∩[1,k]|. The candidate consisting of the r_k-increment positions has exactly the coordinate minima. To compute r_k, for each feasible cardinality c select the strongest c vertices inside the prefix and strongest t-c outside. This dominates every support with that cardinality. Traceability (1) on this canonical set decides existence; feasibility is monotone as c decreases. Binary search gives r_k in O(t log(t+1)), hence C in O(nt log(t+1)); alternatively simply use (2) for the faster spectrum test. A nonmatroidal interval gives an explicit violating support via the constructive capped-graph path, and the coordinatewise minimum is then untraceable.

## 4. Persistence via removable pairs

All N_j are nested increasing with j. If (2) holds at length t, its conditions for the existing j<=J(t) continue at every larger nonzero length, because a larger path contains a t-subpath. Only new j can matter.

**Pair deletion lemma.** Every even traceable set of size 2R can be partitioned into R disjoint edges whose arbitrary nonempty union of pairs is again traceable. Every odd traceable set of size 2R+1 admits such a partition into R disjoint edges and one unpaired vertex, where arbitrary unions of pairs together with the unpaired vertex are traceable. For the odd case and any terminal clique interval N, if the set has at most R-1 vertices in N, the unpaired vertex can be chosen outside N.

Proof: if all independent vertices are matched in (1), match them to the strongest a selected clique vertices. Pair the remaining clique vertices arbitrarily, leaving the weakest remaining clique vertex unpaired in the odd case (b-a is odd, hence positive). Deleting pairs preserves a matching covering every remaining independent vertex; by (1), or the same nested-matching construction, the remaining set is traceable. In the odd case b>=R+1, so if at most R-1 selected clique vertices are in N, the weakest selected clique vertex lies outside N and is the unpaired vertex just chosen. If a=b+1, only the odd case occurs: match the hardest b independent vertices to D, leaving the easiest independent vertex unpaired. Deleting any pairs preserves the matching of all but this easiest remaining independent vertex, hence (1). The unpaired independent vertex lies outside every clique interval. This proves the lemma.

Suppose B_(2r) is matroidal. If J=M, there are no new conditions at any later length, so persistence follows directly. Otherwise J=r<M and every 2r support meets N_r in at least r vertices. For a traceable 2R-set, R>=r, suppose its N_r count s<R. In the pair partition, remove R-r edges, choosing edges incident to N_r preferentially. If at least R-r edges meet N_r, the count decreases by at least R-r and becomes <r; if fewer, remove them all and enough further edges, leaving count zero. The remaining 2r support contradicts (2). Therefore every 2R support contains at least R vertices of N_r. Every 2R+1 support likewise contains such a 2R subpath, so has at least R vertices of N_r. For all new j<=J(u)<=R, N_j contains N_r, hence the bound j follows. This proves unrestricted persistence from an even length.

Now suppose B_(2r+1) is matroidal. If J=M, again no new conditions arise. Otherwise J=r<M. For a traceable 2R+1-set with R>=r, suppose s=|S∩N_r|<R. Use the odd pair partition with its unpaired vertex outside N_r; remove R-r pairs incident to N_r preferentially exactly as above. The remaining 2r+1 support contains <r vertices of N_r, contradiction. Thus s>=R, proving all new conditions j<=J(u)<=R and same-parity persistence. All statements apply also at t=2; the source question starts at t>2.

## 5. Sharp arbitrarily long parity alternation

For every integer l>=2 let G_l be the complete join of a clique U of size l and a block consisting of one edge uv plus l isolated vertices. This is a threshold graph on 2l+2 vertices. Choose D=U∪{v} and I=the l isolates plus u; then q=l+1 and h=(l,...,l,l+1). The greedy indices are 1,...,l+1 and N_j=U for j<=l.

For even t=2r, 2<=r<=l, take r-1 vertices of U, v, r-1 of the isolates and u. It satisfies (1) by matching the r-1 isolates to U and u to v. But it meets N_r=U in r-1 vertices; (2) proves nonmatroidality. For odd t=2r+1, 1<=r<=l, any support contains at least r vertices of U: otherwise it contains at most r clique vertices (since v is the only other one), and (1) forces exactly r clique vertices and r+1 independent vertices. The r hardest independent vertices are isolates and cannot be matched with fewer than r vertices of U, contradiction. Thus all odd lengths are matroidal. The full graph is traceable and its sole full support is matroidal. The exact length pattern for t=3,...,2l+2 is Y,N,Y,N,...,Y,Y. Arbitrarily many good odd lengths cannot certify the intervening evens. This family overlaps the previously analyzed join-of-matchings class; the new theorem concerns all threshold graphs.

## 6. Reproduction, priority, and remaining questions

[Exact C++17 diagnostic](../sims/threshold_path_agent23.cpp): compile with g++ -std=c++17 -O3 and run. It enumerates all binary creation words through order 16 (65,535 words), comparing the interval formula with an independent prefix-rank/shifted criterion at 917,506 lengths. For all 1,023 words through order 10 it additionally computes path supports by full endpoint/subset dynamic programming, checks (1) on 698,027 nonempty subsets, and compares 8,194 lengths with direct basis exchange (464,588 exchange queries). It checks both persistence implications throughout and the sharp family for 99 parameters l=2..100. All PASS locally. The proofs above do not rely on the diagnostic.

Prior art explicitly credited: the threshold Hamilton-path criterion is classical; e.g. *Certifying Fully Dynamic Algorithms for Recognition and Hamiltonicity of Threshold and Chain Graphs*, Algorithmica 85 (2023), Lemma 6.2, DOI 10.1007/s00453-023-01107-1; Harary–Peled, *Hamiltonian threshold graphs*, Discrete Math. 16 (1987), DOI 10.1016/0166-218X(87)90050-3; Mahadev–Peled, *Longest cycles in threshold graphs*, Discrete Math. 135 (1994), DOI 10.1016/0012-365X(93)E0077-H. The characterization of shifted matroid bases as principal Gale families is also established theory (cf. *Shifted and threshold matroids*, Discrete Appl. Math. 378 (2026), DOI 10.1016/j.dam.2025.08.038). We give self-contained proofs of the exact forms needed. Scoped searches on 2026-12-02 for matroidal path ideals of threshold graphs, threshold path matroidality and persistence found the original question and Hamiltonicity/shifted-matroid literature, not the neighborhood condition (2), interval formula, or parity persistence. Wider priority and independent review remain pending. No new verified-original count. General graph persistence, structural classification at arbitrary t, and the half-overlap connectivity conjecture remain unresolved.
