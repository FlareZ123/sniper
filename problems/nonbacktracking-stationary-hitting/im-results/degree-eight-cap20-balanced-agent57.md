# Order-twenty balanced small-cut atoms

Agent 57, 2026-12-14. This is a new bounded theorem beyond the
order-nineteen result. Its finite classifications are derived from complement
degree profiles, not an enumeration of all order-twenty graphs.

## Theorem and remaining branch

Let G be a connected simple graph on twenty vertices, with root r of degree
k in {2,4,6} and every other vertex of degree eight. Assume no nine-vertex shore
has boundary at most six. If G has a nonsingleton cut of size at most six, then

    Jcross <= J0 < T(20,k),
    T(n,k) = (n-1) A + (k/2) M,
    A = 1674427/8769900, M = -4172173/26309700.

For cut size two, k must be six, and twelve explicitly classified templates
suffice. For cut size four, k is four or six; the colored-port reduction gives
5,478 and 11,150 certified representatives respectively, with duplicates allowed.
For cut size six the same complete port-core method gives 363,413, 1,906,357 and
3,864,473 representatives at root degrees two, four and six. All comparisons pass.

This component theorem treats balanced low cuts under its stated hypothesis.
The complementary small-cut branches are cuts with a nine-vertex shore. The no-low-cut branch is established separately
in [the high-cut theorem](degree-eight-highcut20to22-agent57.md). Combining the two results, any order-twenty counterexample
must have a nine-vertex shore of boundary two, four or six. Those branches are now disposed of in the [combined order-twenty theorem](degree-eight-cap20-agent57.md). All source modules are in the [portable package](../sims/cap20_agent57/README.md), with completed outputs in the [consolidated census](cap20-agent57-census.json).

## 1. Balanced-cut uniqueness and port capacities

Call a cut low when both shores are nonsingletons and its boundary is at most
six. The same degree-and-simplicity bounds as in [the order-nineteen structural note](degree-eight-cap19-structure-agent57.md) show that every
shore of size two through eight has boundary at least eight. The hypothesis
excludes nine-vertex low shores. Thus every low cut here has shores of size ten.

There is at most one such bipartition. To see this, orient each putative ten-shore
to exclude r. For two distinct such shores A,B, their differences A minus B and
B minus A are nonempty, root-free and have size less than ten. Their boundaries
are at least eight: for a singleton use its actual degree; for sizes two through
eight use simplicity; for size nine use the hypothesis. But the exact cut identity

    d(A)+d(B) = d(A minus B)+d(B minus A)
                 +2 e(A intersect B, V minus (A union B))

would give d(A)+d(B)>=16, a contradiction.

Fix the unique balanced cut, of size K in {2,4,6}, and let b_v denote the number
of its edges incident with v. For a nonroot vertex v, deleting v from its ten-shore
leaves a root-free or rooted nine-shore with boundary

    K+8-2b_v >= 8.

Hence b_v<=K/2. Deleting the root instead gives

    K+k-2b_r >= 8,       0 <= b_r <= (K+k-8)/2.

In particular K+k>=8. These inequalities are necessary conditions; the finite
certificates may include graphs that do not satisfy every other hypothesis.
Checking a larger class does not weaken the conclusion.

## 2. All balanced cut-two atoms

Here K=2, so the preceding root inequality forces k=6 and b_r=0. Every other
crossing incidence is at most one. Thus the crossing graph is a matching of two
edges, with two distinct ports in each ten-shore.

### Root-free shore

Its internal complement has degree two at the two ports and degree one at the
eight other vertices. Every component has maximum degree two, and there cannot
be a cycle since only two vertices have degree two. If the two ports are in the
same path, the complement is P4 plus three independent edges; otherwise it is
two copies of P3 plus two independent edges. These are the only two types.
Both types have an automorphism exchanging the two ports.

### Rooted shore

The root's internal degree is six, so its complement degree is three. The two
ports have complement degree two; all seven other vertices have complement
degree one. Take the complement induced by the three distinguished vertices
(root, first port, second port). Up to exchanging the two ports, it is described
by the number h in {0,1,2} of root-port complement edges and the indicator z in
{0,1} of the port-port complement edge. These are six patterns.

For each pattern, attach the required number of fresh degree-one vertices to
each distinguished vertex, then pair all remaining degree-one vertices. The
number required is 7-2(h+z), leaving exactly 2(h+z) vertices to pair. No other
complement component is possible, since every undistinguished vertex has degree
one. Thus the six descriptions are complete up to root- and port-preserving
isomorphism. The exchange symmetry of the root-free shore identifies the two
possible matching orientations. The twelve products cover the whole branch.

### Exact certificate

`order20_balanced.py` supplies one explicit graph for each product. It uses
exact Fraction Gaussian elimination to invert the nineteen-dimensional grounded
Laplacian, and verifies the inverse by exact matrix multiplication. With a zero
root row and column restored in P, it evaluates the inherited Green identity

    J0 = sum_{uv in E} [(P_uu-P_vu)^2+(P_vv-P_uv)^2].

All twelve values lie strictly below

    T(20,6) = 460699/146165.

The smallest margin is

    1651508219840880750107 / 10149068481154275002400 > 0.

No numerical inversion or approximate comparison is used in this twelve-case
certificate. The source also validates simplicity and the exact degree vector.

## 3. A finite colored-port parametrization for cut size four

Set K=4. On the root-free shore the nonzero crossing degrees form one of

    (2,2), (2,1,1), (1,1,1,1).

If the crossing degrees are a_1,...,a_p, the ten-vertex internal complement has
degrees 1+a_i at its p ports and degree one at every other vertex.

On the rooted shore put q=b_r. The possible pairs are k=4,q=0 or k=6,q=0,1.
The nonroot crossing degrees b_1,...,b_t form a partition of 4-q with parts at
most two. In the internal complement, the root has degree 9-k+q, the nonroot
ports have degrees 1+b_i, and the remaining vertices have degree one.

### Completeness of the core enumeration

For either shore, include its ports in a distinguished core, and additionally
include the root on the rooted side. Enumerate every simple graph H on that core
with each vertex degree no greater than its prescribed complement degree. If
the residual degree at core vertex i is l_i, it must receive exactly l_i distinct
degree-one leaves. If L is the number of vertices outside the core, retain the
pattern precisely when

    sum_i l_i <= L,       L-sum_i l_i is even.

Attach the leaves in a fixed order and pair all remaining outside vertices.
These are necessary and sufficient extension conditions: a degree-one vertex
can meet either one core vertex or one other degree-one vertex, and nothing
else. All assignments of indistinguishable leaves are isomorphic.

The enumeration removes only isomorphisms of the core preserving each port's
crossing degree and fixing the root. It tests all such permutations explicitly
and retains the lexicographically least edge mask. This cannot lose a graph:
every orbit has a retained member, and every simple crossing graph on the
retained labeled ports is subsequently enumerated. The latter is a row-subset
recursion with exact remaining column degrees. It enumerates each binary matrix
with the specified margins, with no collision or multiple-edge relaxation.

This gives the following shore counts.

| Shore and root data | Nonzero nonroot crossing degrees | Complement core types |
| --- | --- | --- |
| Root-free | 2,2 | 2 |
| Root-free | 2,1,1 | 6 |
| Root-free | 1,1,1,1 | 6 |
| Rooted k=4,q=0 | 2,2 | 3 |
| Rooted k=4,q=0 | 2,1,1 | 18 |
| Rooted k=4,q=0 | 1,1,1,1 | 15 |
| Rooted k=6,q=0 | 2,2 | 5 |
| Rooted k=6,q=0 | 2,1,1 | 27 |
| Rooted k=6,q=0 | 1,1,1,1 | 21 |
| Rooted k=6,q=1 | 2,1 | 7 |
| Rooted k=6,q=1 | 1,1,1 | 11 |

After all crossing matrices are added, there are 5,478 k=4 representatives and
11,150 k=6 representatives. Duplicate full graphs are harmless. These counts
describe the exact stated parametrization, not a count of rooted isomorphism
classes of all twenty-vertex cap graphs.

## 4. Integer-residual certificates for all cut-four representatives

`order20_balanced_ports.py` constructs all 16,628 representatives. Each has the
required actual degrees and is connected. For the latter, each ten-shore's
nonroot vertices have internal degree at least six and its root, if present,
has internal degree at least four. A component not containing the root would
need at least seven vertices, while a component containing it would need at
least five; they cannot be disjoint in a ten-shore. The two shores are joined
by four edges.

For the grounded Laplacian L of order nineteen let P=L^{-1}. Its entries are
nonnegative and at most nineteen, by the voltage maximum principle and the
resistance of a simple path. With Q=2^30, NumPy proposes an integer matrix Z
approximating QP. The checker verifies |Z_ij|<=20Q, computes R=LZ-QI with exact
int64 arithmetic, and sets

    err = 19^2 max_ij |R_ij|.

Every Laplacian absolute row sum is at most sixteen. Thus the matrix product
has absolute entries at most 320Q and cannot overflow int64. Since
Z-QP=PR, every entry of Z-QP has magnitude at most err. Padding both matrices
by a zero root row/column and using the Green identity gives the rigorous upper
bound

    J0 <= Q^(-2) sum_{uv in E}
       [(|Z_uu-Z_vu|+2err)^2+(|Z_vv-Z_uv|+2err)^2].

The squares and final comparisons use Python integers, so they cannot overflow.
The approximate inverse is only a proposal; the entire accepted inequality
is the displayed exact integer residual certificate.

Every comparison is strict. The minimum certified margins are

| k | Representatives | Minimum certified T(20,k)-J0 |
| --- | --- | --- |
| 4 | 5,478 | 849453250610639887685623/1895813681859672617779200 |
| 6 | 11,150 | 31514544299453044636917/84258385860429894123520 |

The run output `order20_balanced_cut4_results.txt` retains per-profile counts and
the parameters of the worst representative for each k. Regenerating the graphs
from the source is deterministic. The target-star contraction Jcross<=J0 then
proves the theorem.

## 5. All balanced cut-six atoms

For K=6, the nonroot crossing degrees are at most three, and the root crossing
degree q is at most (k-2)/2. Thus q=0 for k=2, q=0,1 for k=4, and q=0,1,2 for
k=6. On the root-free shore the crossing-degree partitions and core counts are

| Nonzero crossing degrees | Complement core types |
| --- | --- |
| 3,3 | 2 |
| 3,2,1 | 7 |
| 3,1,1,1 | 11 |
| 2,2,2 | 3 |
| 2,2,1,1 | 18 |
| 2,1,1,1,1 | 21 |
| 1,1,1,1,1,1 | 11 |

On the rooted shore the nonroot port partition is a partition of 6-q with parts
at most three; its root complement degree is again 9-k+q. Every undistinguished
complement vertex still has degree one. Consequently Section 3's core-graph,
leaf-completion and crossing-matrix proof applies unchanged. No assertion based
on cut four is extrapolated to a new degree profile: all permitted cut-six core
masks and all crossing matrices are actually generated.

`order20_cut6_count.py` regenerates the complete core lists with the shared
`complements` and `cross_graphs` functions in `order20_balanced_ports.py`, and
stores them in `order20_cut6_cores.json`. The data file contains only the finite
core representatives and exact per-profile assembly counts, not six million
full graphs. The generator is part of the reproducibility package; the counts
alone are not used as a substitute for its completeness argument.

`order20_balanced_cut6.py --k 2` (and similarly --k 4 or --k 6) reconstructs all
assemblies. It validates each complement's exact degree vector, every crossing
matrix's size and distinctness, the full cap degrees, each branch count and the
total count. At this cut size every nonroot vertex has internal shore degree at
least five and the root has positive internal degree k-q. A disconnected ten-
shore would have two components each containing a nonroot vertex, each requiring
at least six vertices, which is impossible. Thus the connected-unit-graph Green
bound used by the residual certificate applies throughout.

The batch version uses Q=2^26. After obtaining an inverse proposal and its exact
residual just as in Section 4, it explicitly checks that every oriented-edge
current upper bound is at most 2Q. There are at most 400 matrix positions, and

    400 (2Q)^2 < 2^63.

Therefore every squared-current sum is an exact nonnegative int64 integer, with
no overflow. The grounded matrix product is bounded by 320Q as before. If S is
the integer numerator of the upper bound on J0, the accepted strict comparison
is equivalently

    S <= floor((numerator(T) Q^2 - 1)/denominator(T)),

computed with Python integers. The floating-point inverse is only a proposal;
no rounded score or floating-point threshold decides any case.

All 6,134,243 representatives pass:

| k | Representatives | Minimum certified T(20,k)-J0 |
| --- | --- | --- |
| 2 | 363,413 | 3152776018502940402371/7405522194764346163200 |
| 4 | 1,906,357 | 3835698156529241818633/7405522194764346163200 |
| 6 | 3,864,473 | 36201535879971511283/82283579941826068480 |

The three `order20_balanced_cut6_k*.json` outputs record their completed status,
per-profile counts and worst-representative parameters. The optional --limit
mode is explicitly a benchmark and reports INCOMPLETE_LIMIT; no such run is
included in these totals. Each reported result came from a full run ending in
PASS and checking its total against the derived count.

## Status

The result closes all unique balanced small-cut atomic branches at order twenty,
with 6,150,883 certified representatives across cut sizes two, four and six.
Its complementary nine-shore branches are proved in the [combined theorem](degree-eight-cap20-agent57.md). The [formal audit record](cap-agent57-validation.md) precisely separates the proved scalar declarations from these executable graph classifications; no full graph theorem is described as Lean-formalized here.
These are same-invocation helper calculations, not a distinct persistent-identity
independent review, and do not change the complete-original-problem count.
