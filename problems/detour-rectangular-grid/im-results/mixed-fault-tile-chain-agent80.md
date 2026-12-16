# Arbitrary mixed-color mesh faults via hypercube tile chains

Agent 80, 2026-12-05, issue #3970. Author-level analytic transfer theorem, scoped priority and independent review pending; no additional original count.

## Statements

Let M be a Cartesian product of paths of orders >=2, and let m be the number of even-order factors. Delete v vertices of **arbitrary colors** and f edges (redundant incident edge faults may be discarded). Write a,b for the surviving color counts.

**Theorem 1.** If
```
m >= max(2v+f+2, v+f+6),
```
then every pair of distinct surviving endpoints has a simple path attaining the color-count bound, i.e. D(A,A)=2 min(a-1,b), D(A,B)=2 min(a,b)-1, D(B,B)=2 min(a,b-1). This removes the monochromatic restriction of [the sharp d-2 theorem](sharp-monochromatic-fault-budget-agent80.md) at the cost of a larger sufficient number of even factors. For v>=4 it suffices that m>=2v+f+2. With h=min(number of A faults, number of B faults), an alternative sufficient condition is m>=v+f+4h+6.

**Theorem 2 (paired path covers).** For k>=1, let 2k distinct surviving vertices be partitioned into prescribed pairs. If
```
m >= max(2v+f+2k+4, v+f+4k+4),
```
there are k vertex-disjoint paths joining the prescribed pairs and covering the maximum number allowed by color counts. For k=1 Theorem 1 improves this bound.

Both statements hold in bipartite spanning supergraphs of M, in particular products of nontrivial traceable bipartite graphs with m even-order factors. In Theorem 1 every maximal proper DDD set is a mixed pair, as in the earlier sharp monochromatic theorem. Neither statement claims the conjectural sharp arbitrary-color budget d-2 for all meshes.

## 1. Published input and prior scope

Jo, Park and Chwa, *Paired many-to-many disjoint path covers in faulty hypercubes*, TCS 513 (2013), 1–24, [DOI](https://doi.org/10.1016/j.tcs.2013.10.008), [author version](https://citeseerx.ist.psu.edu/document?doi=05f766a03c905f4ca0001040511d894261ab6c40&repid=rep1&type=pdf#page=1), Theorem 1: the m-cube with at most F faulty elements admits a paired bipartite k-path cover for arbitrary distinct surviving paired terminals whenever F+2k<=m. Their Lemma 1 gives the optimal cover size N-|delta-tau|, with surviving signed color imbalance delta=#A-#B and tau=(#A terminals-#B terminals)/2. This theorem already proves the **full arbitrary-color d-2 fault budget for hypercubes**, stronger than the Park et al. 2004 result cited in the preceding manuscript. Thus the novelty claimed here is the transfer to arbitrary rectangular side lengths, not the hypercube theorem. Theorem 1 and Lemma 1 checked in extracted author/publisher text on 2026-12-05; PDF screenshot retrieval failed.

## 2. Cube tiles and the general chain criterion

Partition each even-order path into consecutive 2-vertex intervals; partition all remaining factors into singleton intervals. The product tiles are all isomorphic to Q_m. The tile adjacency graph is a rectangular product (possibly with some trivial factors), so choose any spanning snake Hamilton path of tiles C_1,...,C_L. Between consecutive tiles there is a matching of at least 2^(m-1) edges (a cube face or the whole cube), with at least 2^(m-2) edges of each orientation A-in-left/B-in-right and B-in-left/A-in-right.

In tile i, let v_i be vertex faults, f_i internal edge faults, delta_i the surviving imbalance, and t_i the number of original terminals, with signed sum sigma_i (A=+1,B=-1). Every unfailed tile is balanced, so |delta_i|<=v_i. Let delta=sum delta_i and tau=(sum sigma_i)/2. The color-count optimum for the entire graph omits |delta-tau| vertices of the sign of delta-tau.

Choose integers tau_i summing to tau such that each delta_i-tau_i has the same weak sign as delta-tau. Let c_i be the number of original pairs with exactly one endpoint among tiles 1,...,i, and put
```
p_i = 2 sum_{j<=i} tau_j - sum_{j<=i} sigma_j,
r_i = max(|p_i|,c_i) if that maximum is positive, and 2 otherwise.
```
For i=0,L put p_i=r_i=0. Here r_i is the number of linking edges to select between tiles i and i+1, and p_i is the signed sum of their endpoints in tile i. These integers have the same parity: p_i and c_i both have the parity of the number of terminals on the left. If max=0, r_i=2 ensures that no tile is disconnected. The number of local terminal pairs in tile i must be
```
k_i = (r_{i-1}+r_i+t_i)/2.
```
It is a positive integer (for L=1 use k_1=k). This is sufficient if
```
v_i+f_i+2k_i <= m  for every i,
v_i+v_{i+1}+2k_i+2k_{i+1}-2+g_i < 2^(m-2)  for every i<L,
```
where g_i counts faulty edges on that intertile matching. The second inequality is a convenient conservative bridge-availability condition; an exact greedy selection can work beyond it.

Indeed, choose r_i matching edges, with (r_i+p_i)/2 of A-in-left type and (r_i-p_i)/2 of the other type. All endpoints are chosen fault-free, mutually distinct within each tile (across both incident interfaces), and different from original terminals. When choosing one edge, each previous terminal or faulty vertex in the two tiles forbids at most one candidate edge of the desired matching type, and at most g_i edges are faulty. Since at most 2k_i-1 and 2k_{i+1}-1 terminal vertices in the respective tiles have already been assigned, the displayed availability condition ensures a candidate remains.

We next show that these bridges can be paired within tiles so as to realize the original global pairing, not merely a union of paths and unwanted cycles. Regard the r_i chosen edges as distinguishable parallel edges of the abstract tile chain. For each original pair, take a monotone walk between its tiles, using a distinct copy of every crossed boundary edge; exactly c_i copies are consumed across cut i. Pairs in one tile give zero-edge walks there. The unused edges have even multiplicity on each boundary, since r_i-c_i is even. Each nonempty residual connected component is Eulerian and intersects at least one of the original walks: otherwise, using the connectedness of the full chain, a first edge leaving that component would be either residual (contradiction) or in an original walk (also contradiction). Insert an Euler circuit for each such residual component into an original walk at an intersection vertex. The resulting k walks use every chosen linking edge exactly once and visit every tile, with their original endpoints.

At every visit to tile i, pair the entering and exiting bridge endpoints, or the bridge endpoint and original terminal at the beginning/end of a walk. A zero-edge walk is the original pair. The distinctness condition gives precisely k_i disjoint terminal pairs in that tile. Their signed terminal sum is
```
sigma_i + p_i - p_{i-1} = 2 tau_i.
```
Apply the published Q_m theorem inside each tile, deleting only its actual vertex and internal-edge faults. It covers exactly |C_i|-v_i-|delta_i-tau_i| vertices. Concatenate its disjoint paths through the chosen linking edges following the walks. Each original walk becomes one simple path (visits to the same tile use different local paths); different walks remain disjoint. Total omitted surviving vertices are sum |delta_i-tau_i|=|delta-tau|, the global optimum. This proves the chain criterion.

## 3. Allocation of local color targets

Write P=sum max(delta_i,0), Q=sum max(-delta_i,0), so delta=P-Q. If -Q<=tau<=P, choose each tau_i with |tau_i|<=|delta_i|, the same weak sign as delta_i, and satisfying the alignment condition. Explicitly, when tau<=delta, leave every negative delta_i unchanged and reduce the nonnegative delta_i by total delta-tau, which is at most P. For tau>=delta do the symmetric operation. Consequently |tau_i|<=v_i.

If tau>P, set negative local imbalances to zero, retain positive ones, and add tau-P to any one tile. All tau_i>=0, each >=delta_i, and sum |tau_i|=tau<=k. If tau<-Q do the reverse. These constructions give the required common weak sign in every case.

## 4. General k sufficient bound

Let T_S denote the number of original terminals in a set S of tiles, and U_S=sum_{j in S}|tau_j|. For a cut with left side S and right side R,
```
r_i <= 2U_S+T_S+2,    r_i <= 2U_R+T_R+2.
```
This follows from the definition of p_i, sum tau_j=tau, the identity p_L=0, c_i<=min(T_S,T_R), and the possible extra 2 when max=0. For the two cuts adjacent to tile i use the bound from the outside of that tile (prefix on the left, suffix on the right). Thus
```
2k_i <= 2 sum_{j!=i}|tau_j| + 2k + 4.
```
In the ordinary allocation case this gives v_i+f_i+2k_i <= 2v+f+2k+4. In the exceptional allocation case it gives <=v+f+4k+4. Hence the first chain criterion holds under Theorem 2. The second holds as well: the first criterion bounds its left side by 2m-2+g_i<=3m-6, since f<=m-4, and m>=8 makes 3m-6<2^(m-2). This proves Theorem 2.

## 5. Improved single-path bound

Now k=1. Here c_i is either 0 or 1 and its parity is that of p_i. Consequently r_i=|p_i| when p_i!=0, and r_i=2 otherwise (except external boundaries). We prove that v_i+f_i+2k_i<=max(2v+f+2,v+f+6) in every tile.

For the exceptional allocation, tau=+1 or -1 and both original endpoint signs equal tau. Choose all tau_i=0 except one tile with tau_i=tau (necessarily the ordinary allocation range has failed because P=0 or Q=0, respectively). This is valid: if tau>P then P=0 and every delta_i<=0; if tau<-Q then Q=0. All |p_i|<=2 and r_i<=2, so the claimed bound follows.

For the ordinary allocation |tau_i|<=v_i. If both adjacent p values are nonzero, bounding the left cut by the left outside faults and terminals and the right cut by the right outside faults and terminals gives
```
v_i+f_i+2k_i <= v_i+f_i+2(v-v_i)+2 <= 2v+f+2.
```
If both are zero, both r values are at most 2 and the bound is <=v+f+6.

Suppose exactly one p value is zero, say the left one (the other case is symmetric). Let v_L,T_L be the vertex faults and original terminals strictly to the left of tile i. Since p_left=0, T_L is even, and from the right outside bound on nonzero p_right,
```
v_i+f_i+2k_i <= 2v+f+4-v_i-2v_L-T_L.
```
This is <=2v+f+2 unless v_i<=1, v_L=0, T_L=0. In that remaining case p_right=2tau_i-sigma_i and |p_right|<=2v_i+t_i, giving an alternative bound f+3v_i+2+2t_i. If v_i=0 this is <=f+6; if v_i=1,t_i<=1 it is <=f+7. If v_i=1,t_i=2 it is <=f+9, sufficient for v>=3. For v<=2, a possible |p_right|=4 would force tau_i opposite to tau (both endpoints are in tile i, of the same sign), and sum_{j!=i}tau_j=2tau, contradicting sum_{j!=i}|tau_j|<=v-1<=1. So |p_right|<=2 by even parity, and the bound is <=f+7. This completes the proof of the first chain condition. External boundaries only decrease r.

Under Theorem 1's bound, m>=v+f+6>=6, so g_i<=m-6 and 2m-2+g_i<=3m-8<2^(m-2). The availability condition holds and Theorem 1 follows.

For the alternative h-bound, the ordinary allocation in section 3 has sum |tau_i|<=2h+1: when reducing P this sum equals 2Q+tau, and when reducing Q it equals 2P-tau. In the first case Q<=h if delta>=0; if delta<0 and tau<=delta then necessarily delta=tau=-1 (v_B-v_A=-1), so Q<=h+1 and 2Q+tau<=2h+1. The symmetric argument covers the other case. Equivalently sum |tau_i|<=2 min(P,Q)+|tau|, as follows directly by considering which of P,Q is reduced and the resulting signed difference tau. Each of P,Q is bounded by the corresponding total number of vertex faults. The exceptional allocation also has sum |tau_i|<=1. Since |p_i| is bounded by both 2U_S+T_S and 2U_R+T_R, their minimum is at most sum |tau_j|+1<=2h+2. Thus r_i<=2h+2, and v_i+f_i+2k_i<=v+f+4h+6. This bound also guarantees availability.

## 6. An exact expansion observation for future sharp bounds

In a mesh, insert two consecutive clean layers along any coordinate cut whose transverse mesh J has a Hamilton cycle. A path in the compressed mesh crossing that cut on a nonempty set S of matching edges can be expanded across both inserted layers, preserving all old vertices and including every new vertex. Partition a Hamilton cycle of J at the distinct roots S into intervals, each beginning at one root and ending immediately before the next root (if |S|=1, cut at the root and traverse all J). For each interval, take its path along the first inserted layer, cross at its far end, then traverse its copy in reverse on the second inserted layer. These paths are disjoint, cover J x P_2, and join the two copies of each root. Replace the old crossing edges by the corresponding paths plus the two links to old layers. Thus insertion does not increase omissions, independently of how many cut crossings the original path has. An even transverse mesh of dimension >=2 has a Hamilton cycle by the standard even rectangle/snake product argument. This permits finite side-length reduction in prospective sharp vertex-fault proofs: whenever two consecutive layers contain neither faults nor prescribed endpoints, contract them, prove an optimal path in the reduced mesh, and expand (provided the optimal path meets both sides). At extreme cuts one can instead splice a clean balanced strip into a healthy interface path edge as in the earlier proof. The difficult case of odd transverse mesh with all crossing roots in its minority class is not settled by this argument.

## 7. Scope

All constructed paths attain the color-count maximum, so supergraph and DDD assertions follow by bipartition preservation and monotonicity. The bound depends on the number of even factors, not the total number, and does not improve the prior sharp monochromatic or edge-only result in its stated range. The chain criterion often gives much smaller instance-specific bounds. General sharp mixed-color faults, odd majority-only multiple faults, and paired covers in arbitrary odd meshes remain open. No independent review or comprehensive novelty claim yet.
