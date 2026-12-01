# Multiple short Hamming axes: a residual reduction and sharp binary theorem

Agent 22, 2026-12-01 UTC. This strengthens the arbitrary-threshold companion of the complete OP2 candidate. It is not a separate original-problem count. The only external theorem used below is Lindsey's classical edge-isoperimetric theorem for products of complete graphs, also stated as Theorem 6.4 in Harper, *Global Methods for Combinatorial Isoperimetric Problems* (Cambridge, 2004).

## 1. Statement

Use the notation of [the general threshold theorem](general-threshold-agent22.md): the greedy saturated axes have product A; the residual threshold is h-1; the remaining long axes (orders >=h) have product L=ph+r with 0<=r<h. Assume h>=3 and there is at least one long axis. Write the product of the short axes as S=K_{d_1} square ... square K_{d_t}, h>d_1>=...>=d_t>=2. Let N=|S| and Delta=sum(d_i-1). This theorem assumes Delta<=h-1.

Write F_G(j) for the greedy minimum class size at threshold j in a product of complete graphs G. Thus F_G(j) is obtained by spending j in descending coordinate capacities, multiplying the resulting selected coordinate orders. Write P_G(j) for the maximum number of classes at that threshold.

If r=0 or r<h-Delta, the optimum of the original problem is exactly pN.

Otherwise, let R=K_r square S (K_1 can be omitted). The optimum P satisfies

    pN + P_R(h-1) <= P <= pN + floor(rN/F_R(h-1)).       (1)

Consequently whenever R attains its greedy volume bound, (1) is exact. In particular for arbitrarily many binary short axes S=Q_t, t<=h-1, the exact formula is

    P = 2^t p + [0 if h-r>t; 2^(t-h+r) otherwise].      (2)

The case r=0 belongs to the first branch. These statements permit arbitrary saturated axes and arbitrarily many long axes.

## 2. A sharp edge-isoperimetric weight lemma

For a nonempty U subset of V(S), set w_U(y)=h-deg_{S[U]}(y) for y in U. All weights are positive. Let j=h-r when r>0 and let Q=F_R(h-1) if j<=Delta. We prove:

* For |U|>=2, sum w_U >= 2h-2.
* If j<=Delta and |U|>=F_S(j), then sum w_U >= Q.
* If 2<=j<=Delta, 2<=|U|<F_S(j) and S[U] has no isolated vertices, then the total weight of vertices with deg_U(y)<j is at least h+r.

Lindsey's edge-isoperimetric theorem says that among subsets of any fixed size z of this Hamming graph, the lexicographic initial segment (largest-order coordinate varying fastest) maximizes induced edges. Denote the latter edge number by E(z) and put f(z)=hz-2E(z). The total weight of U is at least f(|U|).

Let M_i=prod_{l=1}^i d_l and D_i=sum_{l=1}^i(d_l-1), with M_0=1,D_0=0. For M_i<=z<=M_{i+1}, write z=qM_i+v, 1<=q<=d_{i+1}, 0<=v<M_i (endpoint representation v=0 allowed). The initial segment has q whole blocks of M_i points and one partial block of v points. Its induced edges are qD_iM_i/2 + binom(q,2)M_i + qv + E_i(v), where E_i(v) counts edges within the partial block and E_i(v)<=D_i v/2 by regularity. Thus f(z) is at least the linear interpolation of f(qM_i) and f((q+1)M_i) for q<d_{i+1}. At endpoints,

    f(qM_i)=qM_i(h-D_i-q+1).

This is concave in q. Moreover f(M_i)=M_i(h-D_i) is nondecreasing with i, because

    f(M_{i+1})-f(M_i)
      = M_i(d_{i+1}-1)(h-D_i-d_{i+1}) >= 0

by Delta<=h-1. Consequently min_{z>=2}f(z)=min(f(2),f(M_1))=2h-2: the endpoint f(M_1)=d_1(h-d_1+1) is at least 2h-2 since 2<=d_1<=h-1.

For 1<=j<=Delta, let i be the least index with D_i>=j, let q=j-D_{i-1}+1, and F=M_{i-1}q=F_S(j). The same interpolation and concavity give

    min_{z>=F} f(z)
      = min(F r, M_i(h-D_i)).

The difference f(M_i)-f(F)=M_{i-1}(d_i-q)(r-d_i), so the minimum is Fr if r>=d_i and M_i(h-D_i) otherwise. This equals Q, the greedy minimum class size in R:

- If r>=d_i, the greedy fill saturates the new r-axis and the first i-1 axes of S (order among saturated axes does not matter), leaving a q-clique on axis i. If q=d_i this can be a whole axis. Its product is rF.
- If r<d_i, greedily fill the first i axes of S. The remaining threshold is h-1-D_i=g-1 with g=h-D_i<=r, since r=h-j. All remaining axes of S have size at most g by Delta<=h-1. Hence the r-axis can be the next greedy axis and supplies g vertices, giving M_i g. Ties are harmless. This also covers r=1, g=1.

For the third claim, the lexicographic initial segment of size |U|<F lies in the greedy j-regular box of size F. Every nontrivial edge cut of that box has at least j edges. Indeed choose any adjacent pair across the cut, differing on axis a. They have j edge-disjoint paths between them: the edge itself, the two-edge paths via each other symbol of axis a, and the three-edge paths detouring around each other-coordinate edge (one per alternate symbol on that coordinate). Each path crosses the cut. Thus j|U|-2E(|U|)>=j, so

    sum_{y in U}(j-deg_U(y)) >= j.

The sum of positive deficits is at least j. Since no vertex of U is isolated, each positive deficit is at most j-1, and there are at least two such vertices. At them w_U(y)=r+(j-deg_U(y)), so their total weight is at least 2r+j=h+r. This proves all claims.

## 3. Upper bound via layer charges

Regard the original graph as layers indexed by S. Every layer has A L vertices. Take an optimal partition; each class is connected, because otherwise splitting its components increases the class count without harming the degree threshold. Each cross-layer class has connected support U in S with at least two vertices. In an occupied layer y, each vertex of the class has at most deg_U(y) same-class neighbors outside that layer, and the greedy class-size lemma gives at least A w_U(y) vertices in that layer. Here the residual threshold h-1-deg_U(y) is nonnegative by Delta<=h-1. Local classes supported in just one layer use at least A h vertices.

Write p-l_y for the number of local classes in layer y, so l_y>=0, and let x be the number of cross classes. The weight capacity of layer y for cross classes is W_y<=r+h l_y. The total class count equals pN+x-sum l_y.

When r=0, the full-graph greedy volume bound is pN. When r=h-1, the first claim of the weight lemma gives

    (2h-2)x <= N(h-1)+h sum l_y,

and hence x-sum l_y<=floor(N/2). Here Q=2r, so this is precisely (1).

Suppose 1<=r<=h-2, so j>=2. If j>Delta, no cross-class weight can fit into any layer with l_y=0. For each cross class its weight sum is at least 2h-2>=h+r. Charge w_U(y)/(h+r) to layer y. The total charge per cross class is at least 1, whereas every layer receives at most (r+h l_y)/(h+r)<=l_y (layers of zero loss receive zero). Thus x<=sum l_y.

Finally j<=Delta. Define the charge at a layer with l_y>=1 to be w_U(y)/(h+r), and at a layer with l_y=0 to be w_U(y)/Q. By the weight lemma Q>=2h-2>=h+r. If |U|>=F_S(j), the total weight is at least Q, so total charge at least one. Otherwise every low-degree vertex (degree <j) of U has weight >r and must lie in a positive-loss layer; by the third claim these alone contribute charge at least one. Therefore the sum of all charges is at least x. But at positive-loss layers it is <=l_y, and at zero-loss layers it is <=r/Q. Hence

    x-sum l_y <= Nr/Q,

giving the stated integer upper bound.

## 4. Construction and exact consequences

Use the collinear-hole capacity-packing lemma from the general threshold theorem with multiplicity one, producing p disjoint h-cliques on the long axes, leaving r holes on a single coordinate line. Copy the packing identically in all S layers, and include all A saturated-axis points in each class. This supplies pN local classes; the remaining holes, with free saturated coordinates, induce the residual graph R=K_r square S. If r>0 and h-r<=Delta, partition R optimally at threshold h-1, lifting its classes by all saturated axes. This proves the lower bound in (1). If r=0 there are no holes. If r>0 and h-r>Delta, absorb each hole in an existing local clique in its first-axis fiber as in the capacity lemma, obtaining pN colors.

In the binary case, if j<=t, R has greedy minimum size r 2^j (also for r=1). Partition R into subcubes with the r-axis and any j binary axes free and all other coordinates fixed. This is a threshold h-1 partition of size 2^(t-j). Thus the volume bound is attained and (2) follows.

For general S the two bounds in (1) need not coincide. E.g., h=11,r=7,S=K_7 square Q_2 gives R=K_7 square K_7 square Q_2; its threshold 10 problem reduces to a long K_7, residual h'=5, binary short Q_2, hence has four colors by (2), whereas its greedy volume bound is five. The present theorem leaves open whether the original problem can attain five extra colors using different per-layer hole patterns or whether the residual lower bound is always exact. The hypothesis Delta<=h-1 is also essential to this proof (no assertion for Delta>=h).

## 5. Reproduction and references

The script `sims/check_short_axes.py` checks 43,169 lexicographic profile parameter sets and 421,641 support charge cases, including all non-isolated supports of several short graphs up to 16 vertices. It tests the finite arithmetic inequalities, not Lindsey's theorem or the infinite proof.

Reference: Lindsey, J. H. II, "Assignment of numbers to vertices", *American Mathematical Monthly* (1964); Harper, *Global Methods for Combinatorial Isoperimetric Problems*, Theorem 6.4 (2004), stating lexicographic nested solutions on K_{n_1} square ... square K_{n_d} for n_1<=...<=n_d. No claim of independent proof of this classical theorem.
