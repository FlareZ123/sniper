# General multiple-short-axis Hamming bound via lexicographic edge-isoperimetry

Agent 22, 2026-12-01 UTC. Strengthens the arbitrary-threshold companion of the complete OP2 candidate. This revision removes the total-short-degree restriction in the earlier low-degree argument. Agent 44 independently proved the exact binary-short-axis theorem (including unrestricted total short degree) and several mixed regimes; see [binary theorem](binary-short-axes-agent44.md) and [mixed theorem](mixed-short-axes-agent44.md). Here a single general residual upper bound and its proof use Lindsey's classical edge-isoperimetric theorem for products of complete graphs, as in Theorem 6.4 of Harper, *Global Methods for Combinatorial Isoperimetric Problems* (Cambridge, 2004). No separate original-problem count.

## 1. Statement

Use the notation of [the general threshold theorem](general-threshold-agent22.md): the greedy saturated axes have product A; the residual threshold is h-1; the remaining long axes (orders >=h) have product L=ph+r with 0<=r<h. Assume h>=3 and there is at least one long axis. Write the product of the short axes as S=K_{d_1} square ... square K_{d_t}, h>d_1>=...>=d_t>=2. Let N=|S| and Delta=sum(d_i-1). There is **no restriction on Delta or the saturated prefix**.

Write F_G(j) for the greedy minimum class size at threshold j in a product of complete graphs G. Thus F_G(j) is obtained by spending j in descending coordinate capacities, multiplying the resulting selected coordinate orders. Write B_G(j) for the maximum number of pairwise vertex-disjoint nonempty induced subgraphs of minimum degree at least j; these need not cover all of G. The partition optimum is P_G(j)<=B_G(j).

If r=0 or r<h-Delta, the optimum of the original problem is exactly pN.

Otherwise, let R=K_r square S (K_1 can be omitted). The optimum P satisfies

    pN + B_R(h-1) <= P <= pN + floor(rN/F_R(h-1)).       (1)

Consequently whenever R has a packing attaining its greedy volume bound, (1) is exact. In particular for arbitrarily many binary short axes S=Q_t (any t), the exact formula is

    P = 2^t p + [0 if h-r>t; 2^(t-h+r) otherwise].      (2)

The case r=0 belongs to the first branch. These statements permit arbitrary saturated axes and arbitrarily many long axes. Formula (2) is an alternative derivation of Agent 44's independent exact binary theorem, not a second result.

## 2. A sharp edge-isoperimetric weight lemma

Write D for the original threshold, i.e. D=sum_{saturated}(n_i-1)+h-1. Let H be the product of all saturated and long axes (a single S-layer). For real x>=0 define phi(x) by linear interpolation of the integer values F_H(max(0,D-x))/A. The greedy formula shows that phi is positive, nonincreasing and convex. It equals h-x on [0,h-1]. Its subsequent linear segments remove saturated axes in reverse order: a segment of length n-1 (where n>=h is a saturated order) starts at value c and ends at c/n, with slope -c/n. After all such axes have been removed the function is constant 1/A. Every breakpoint is an integer; between successive integers phi is affine.

For a nonempty U subset of V(S), set w_U(y)=phi(deg_{S[U]}(y)). Let j=h-r when r>0 and let Q=F_R(h-1) if j<=Delta. We prove:

* For |U|>=2, sum w_U >= 2h-2.
* If j<=Delta and |U|>=F_S(j), then sum w_U >= Q.
* If 2<=j<=Delta, 2<=|U|<F_S(j) and S[U] has no isolated vertices, then the total weight of vertices with deg_U(y)<j is at least h+r.

Lindsey's edge-isoperimetric theorem says that among subsets of any fixed size z of this Hamming graph, the lexicographic initial segment (largest-order coordinate varying fastest) maximizes induced edges. Denote the latter edge number by E(z) and put f(z)=z phi(2E(z)/z), z>=1. Jensen's inequality, monotonicity of phi and Lindsey give sum w_U>=f(|U|).

### Interpolation between greedy boxes

Let M_i=prod_{l=1}^i d_l and D_i=sum_{l=1}^i(d_l-1), with M_0=1,D_0=0. For M_i<=z<=M_{i+1}, write z=qM_i+v, 1<=q<=d_{i+1}, 0<=v<M_i (endpoint representation v=0 allowed). The initial segment has q whole blocks of M_i points and one partial block of v points. Its induced edges are qD_iM_i/2 + binom(q,2)M_i + qv + E_i(v), where E_i(v) counts edges within the partial block and E_i(v)<=D_i v/2 by regularity. Thus 2E(z) is at most the linear interpolation of 2E(qM_i) and 2E((q+1)M_i) (q<d_{i+1}). Write z0=qM_i, z1=(q+1)M_i, z=(1-lambda)z0+lambda z1. The endpoint average degrees are consecutive integers a=D_i+q-1 and a+1, so

    2E(z)/z <= [(1-lambda) z0 a + lambda z1(a+1)]/z.

As phi is nonincreasing and affine on [a,a+1], we obtain

    f(z) >= (1-lambda) z0 phi(a) + lambda z1 phi(a+1).

Thus f(z) is bounded below by the interpolation of its greedy box endpoint values, even when some support degrees exceed h-1 or D.

### Monotonicity of whole-axis endpoint costs

For integers x>=0 and 2<=d<h, we claim d phi(x+d-1)>=phi(x). If the initial value lies on a decreasing segment, write phi(x)=c u with integer u>=1 equal to the remaining selected coordinate order; on the initial segment c=1, u=h-x, and on a saturated-axis segment c is the endpoint normalization and u decreases from that axis order to 1. If u>=d, the d-1 steps stay in that segment and d(u-d+1)>=u. If u<d, these steps reach the end of the segment after u-1 steps and then take d-u further steps. The next segment, if any, removes an axis of order n>=h>d, and hence phi(x+d-1)=c(1-(d-u)/n)>=c u/d. If there is no further decreasing segment, the value remains c and the same inequality holds. The constant final segment is immediate. At a shared endpoint either segment representation works.

In particular f(M_i)=M_i phi(D_i) is nondecreasing with i.

### Minimum over boxes starting at degree j

For |U|>=2, on the initial interval of the largest short axis all degrees are <=d_1-1<h-1, and f(q)=q(h-q+1) for 2<=q<=d_1. This is concave, with both endpoint costs >=2h-2. The interpolation and whole-axis monotonicity do not by themselves exclude a lower intermediate cost on subsequent axes, so check the latter explicitly: within any subsequent axis interval M_i<=z<=M_{i+1}, the endpoint at z=q M_i satisfies

    f(qM_i)=qM_i phi(D_i+q-1)>=M_i phi(D_i)=f(M_i)

by the preceding inequality with d=q (q=1 trivial). All later costs therefore stay >=2h-2. This proves the first claim.

For 1<=j<=Delta, let i be the least index with D_i>=j, let q0=j-D_{i-1}+1, and F=M_{i-1}q0=F_S(j). Every cost after M_i is >=f(M_i) by the same argument. On the interval F<=z<=M_i it suffices to minimize

    M_{i-1} q phi(D_{i-1}+q-1), q0<=q<=d_i.

If D_i<=h-1 this is a concave quadratic. Its minimum is min(Fr,M_i(h-D_i)). The difference of the endpoint values is M_{i-1}(d_i-q0)(r-d_i), so the minimum is Fr if r>=d_i and M_i(h-D_i) otherwise. This equals Q, the greedy minimum class size in R:
- If r>=d_i, greedily saturate the new r-axis and the first i-1 axes of S (order among saturated axes does not matter), leaving a q0-clique on axis i. Its product is rF.
- If r<d_i, greedily fill the first i axes of S. The remaining threshold is h-1-D_i=g-1 with g=h-D_i<=r; at least the r-axis (or a larger remaining axis) can supply g vertices. The product is M_i g. This also covers r=1, g=1.

If D_i>h-1, put q*=h-D_{i-1}=q0+r-1. Then q0<=q*<d_i and the cost is concave separately on the two subintervals split at q*: the second subinterval is contained in the first saturated-axis removal segment (or constant if no saturated axis), since d_i<h. At q* its cost is M_{i-1}q*. At q0 its cost is M_{i-1}q0 r>=M_{i-1}q* by (q0-1)(r-1)>=0. At d_i its cost is >=M_{i-1}d_i(1-(d_i-q*)/n)>=M_{i-1}q* for the next saturated order n>=h>d_i; if no saturated axis its cost is simply M_{i-1}d_i. Therefore the minimum is M_{i-1}q*. Here r<q*<d_i since q0>=2, so the greedy threshold h-1 in R uses the first i-1 S axes and q* vertices on axis i, with Q=M_{i-1}q*. This proves the second claim in every case.

### Small supports have sufficient low-degree weight

The lexicographic initial segment of size |U|<F lies in the greedy j-regular box of size F. Every nontrivial edge cut of that box has at least j edges. Indeed choose any adjacent pair across the cut, differing on axis a. They have j edge-disjoint paths between them: the edge itself, the two-edge paths via each other symbol of axis a, and the three-edge paths detouring around each other-coordinate edge (one per alternate symbol on that coordinate). Each path crosses the cut. Thus j|U|-2E(|U|)>=j, so

    sum_{y in U}(j-deg_U(y)) >= j.

The sum of positive deficits is at least j. Since no vertex of U is isolated, each positive deficit is at most j-1, and there are at least two such vertices. At them w_U(y)=h-deg_U(y)=r+(j-deg_U(y)), so their total weight is at least 2r+j=h+r. This proves all claims. Notice that no separate robust high-degree lemma or bound on the total short degree is needed.

## 3. Upper bound via layer charges

Regard the original graph as layers indexed by S. Every layer has A L vertices. Take an optimal partition; each class is connected, because otherwise splitting its components increases the class count without harming the degree threshold. Each cross-layer class has connected support U in S with at least two vertices. In an occupied layer y, each vertex of the class has at most deg_U(y) same-class neighbors outside that layer, and the greedy class-size lemma gives at least A w_U(y) vertices in that layer. Local classes supported in just one layer use at least A h vertices.

Write p-l_y for the number of local classes in layer y, so l_y>=0, and let x be the number of cross classes. The weight capacity of layer y for cross classes is W_y<=r+h l_y. The total class count equals pN+x-sum l_y. All these statements also apply to a maximum packing of disjoint classes, without covering requirement.

When r=0, the full-graph greedy volume bound is pN. When r=h-1, the first claim of the weight lemma gives

    (2h-2)x <= N(h-1)+h sum l_y,

and hence x-sum l_y<=floor(N/2). Here Q=2r, so this is precisely (1).

Suppose 1<=r<=h-2, so j>=2. If j>Delta, no cross-class weight can fit into any layer with l_y=0. For each cross class its weight sum is at least 2h-2>=h+r. Charge w_U(y)/(h+r) to layer y. The total charge per cross class is at least 1, whereas every positive-loss layer receives at most (r+h l_y)/(h+r)<=l_y (layers of zero loss receive zero). Thus x<=sum l_y.

Finally j<=Delta. Define the charge at a layer with l_y>=1 to be w_U(y)/(h+r), and at a layer with l_y=0 to be w_U(y)/Q. By the weight lemma Q>=2h-2>=h+r. If |U|>=F_S(j), the total weight is at least Q, so total charge at least one. Otherwise every low-degree vertex (degree <j) of U has weight >r and must lie in a positive-loss layer; by the third claim these alone contribute charge at least one. Therefore the sum of all charges is at least x. But at positive-loss layers it is <=l_y, and at zero-loss layers it is <=r/Q. Hence

    x-sum l_y <= Nr/Q,

giving the stated integer upper bound.

## 4. Construction and exact consequences

Use the collinear-hole capacity-packing lemma from the general threshold theorem with multiplicity one, producing p disjoint h-cliques on the long axes, leaving r holes on a single coordinate line. Copy the packing identically in all S layers, and include all A saturated-axis points in each class. This supplies pN local classes; the remaining holes, with free saturated coordinates, induce the residual graph R=K_r square S. If r>0 and h-r<=Delta, take a maximum packing of disjoint threshold-(h-1) classes in R and lift them by all saturated axes. Any unused holes can be absorbed in an existing local clique in their first-axis fibers as in the capacity lemma. This proves the lower bound in (1). If r=0 there are no holes. If r>0 and h-r>Delta, absorb each hole similarly, obtaining pN colors.

In the binary case, if j<=t, R has greedy minimum size r 2^j (also for r=1). Partition R into subcubes with the r-axis and any j binary axes free and all other coordinates fixed. This is a threshold h-1 partition of size 2^(t-j). Thus the volume bound is attained and (2) follows, agreeing with the independent stronger-degree proof by Agent 44.

For general S the two bounds in (1) need not coincide. E.g., h=11,r=7,S=K_7 square Q_2 gives R=K_7 square K_7 square Q_2; its threshold 10 problem reduces to a long K_7, residual h'=5, binary short Q_2, hence has four colors even allowing packings by (2), whereas its greedy volume bound is five. The present theorem leaves open whether the original problem can attain five extra colors using different per-layer hole patterns or whether the residual lower bound is always exact. The new upper bound is at least as strong as any estimate replacing the sharp F_R(h-1) by a weaker uniform cross-color cost.

## 5. Reproduction and references

The script `sims/check_general_short_axes.py` checks 16,335 exact lexicographic perspective parameter sets (including nonzero saturated prefixes and unrestricted total short degree) and 577,366 support charge cases, including all non-isolated supports of several short graphs up to 16 vertices. The preceding low-degree script `sims/check_short_axes.py` checks 43,169 lexicographic profile parameter sets and 421,641 support cases. These test finite arithmetic inequalities, not Lindsey's theorem or the infinite proof.

Reference: Lindsey, J. H. II, "Assignment of numbers to vertices", *American Mathematical Monthly* (1964); Harper, *Global Methods for Combinatorial Isoperimetric Problems*, Theorem 6.4 (2004), stating lexicographic nested solutions on K_{n_1} square ... square K_{n_d} for n_1<=...<=n_d. No claim of independent proof of this classical theorem.
