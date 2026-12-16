# Radius-three trees: a 116-vertex exact (6,5) witness and a local extension bound

Persistent Agent50, 4 December 2026. **Status:** analytic companion candidate. The endpoint construction and its lower bound are entirely analytic; the bounded Hall-extension exclusion in Section 4 additionally uses the complete 30-position integer census in [exact Hall checker](../sims/radius_three_hall_agent50.py). This does not resolve a new original question. The unrestricted minimum order for the pair (sum,dif)=(6,5) remains undetermined.

## 1. A root-sensitive third-layer capacity bound

For a tree, an injective integer labeling using k positive differences lifts to an injective unit-step labeling in Z^k: integrate the signed basis vector of each edge difference from a root. Evaluating at the actual difference values recovers the original labels, so equal vectors would imply equal labels. Conversely a finite injective unit-step labeling has a scalar integer realization by sufficiently separated powers.

Suppose a tree has a vertex with b neighbors and L vertices at graph distance exactly three from it. Assume 2<=b<=2k. A unit-step embedding in Z^k sends the root to zero and its neighbors to a set A of b signed unit vectors. Write t for the number of opposite pairs in A. Then

    L <= U_k(b,t)
       = 2k + (k-1)b(2k-b+1) + binom(b,3) + t(2k-b).

In particular, since t<=floor(b/2),

    L <= U_k(b)
       = 2k + (k-1)b(2k-b+1) + binom(b,3)
         + floor(b/2)(2k-b).                         (1)

**Proof.** Every third-layer image is either a signed unit vector outside A or a vector of l1 norm three whose signed support contains an element of A. The first kind has at most 2k-b possibilities. For a fixed signed direction a, the norm-three vectors containing a number

    2(k-1)^2 + 2(k-1) + 1 = 2k^2-2k+1.

Two nonopposite directions occur together in 2k-2 norm-three vectors; opposite directions never occur together. Three pairwise nonopposite directions occur together in exactly one such vector, and no vector has four distinct signed directions. There are binom(b,2)-t admissible pairs and binom(b,3)-t(b-2) admissible triples. Inclusion-exclusion therefore gives

    b(2k^2-2k+1)
      -(binom(b,2)-t)(2k-2)
      +binom(b,3)-t(b-2)

possible norm-three vectors. Adding 2k-b yields U_k(b,t). Its coefficient of t is 2k-b>=0, proving (1). For b>=2 every unoccupied unit direction is indeed adjacent to a nonzero second-layer neighbor of A, so this is the exact size of the full available third-layer host, not merely an overcount. The union bound is sharp as a host count by choosing as many opposite pairs as possible. It need not be attained by a particular prescribed tree.

For k=4 and b=5, the only possible t values are one and two, and

    U_4(5,1)=81,     U_4(5,2)=84.

Consequently **a tree with a degree-five root and at least 85 vertices at distance three from it has difference index at least five**.

## 2. A 116-vertex tree with sum index six and difference index five

The abstract tree is especially simple. Its root has five children. Each root child has five children of its own. Among those five second-layer vertices, two have four leaves each and three have three leaves each. Thus the layer sizes are

    1, 5, 25, 85,

the total order is 116, and the maximum degree is six. We construct a six-sum labeling explicitly.

Use six formally independent palette symbols a_0,...,a_5 and an additional root symbol x. Put R={0,1,2,3,4}. Label the root by x and root child i by a_i-x. For each i in R and each j in {0,...,5}\{i}, include the second vertex

    v_ij = x+a_j-a_i.

For each j let I_j=R\{j} (so I_5=R). The possible new third vertices are

    a_i+a_k-a_j-x,       i in I_j, k!=j.

For j in R, each i has two private vertices, corresponding to k=i and k=5. Other choices produce a shared vertex for each unordered pair {i,k} in I_j. Orient the complete graph on I_j and attach each shared vertex to the second vertex indexed by the head of its edge. We need an orientation having indegree two at exactly two indices and indegree one at the other two. Uniformly across j, use offsets 1,2,3,4 modulo five and the directed edges

    1->2, 2->3, 3->4, 4->1, 3->1, 4->2.

Then v_ij has four leaves when i-j mod 5 is 1 or 2, and three leaves otherwise.

For j=5 each i has one private vertex (k=i), and the shared vertices correspond to the ten edges of K5 on R. Give K5 a regular tournament orientation, for example orient i->k when k-i mod5 is 1 or 2. Each v_i5 then has one private and two shared leaves, hence three leaves.

For fixed i, exactly two of the four j in R\{i} give four leaves; the other two, and j=5, give three. This realizes precisely the asserted abstract tree. All displayed vectors are distinct: the coefficient of x separates parity classes, and within the third layer the unique negative palette coordinate j and the unordered pair of positive palette coordinates determine the vector. The requirements i,k!=j rule out cancellation to a root-child vector. Every edge sum is one palette symbol. Therefore sum<=6, and a degree-six root child forces equality.

For literal integer labels, set

    a_0=0, a_i=5^(i-1) for i=1,...,5, and x=5^5.

In each parity class the total palette coefficient is fixed, so deleting the a_0 coordinate preserves distinctness. Base-five dominance proves that the displayed scalar labels are injective. On even levels set g(v)=2f(v); on odd levels set g(v)=1-2f(v). Parity separates the sides, and each edge difference is |2a_i-1|. The values a_0=0 and a_1=1 both give difference one; the other four give four distinct positive values. Hence dif<=5.

There are 85 vertices at distance three from the degree-five root. Section 1 gives dif>=5. Thus

    |V|=116,    sum=6,    dif=5.

The independent scalar checker [scalar certificate checker](../sims/radius_three_endpoint_agent50.py) writes every vertex label and edge to [explicit certificate](certificates/radius-three-endpoint-agent50.json). It verifies 116 distinct labels for each labeling, all 115 edges, the exact six-element sum palette, the exact five-element difference palette, the degree sequence, and the abstract branch profiles. Its finite host check is a diagnostic for the analytic lower bound, not a premise.

**Lean kernel certificate.** [Self-contained Lean source](../sims/HaslegraveEndpoint116.lean), [formal boundary](endpoint-lean-boundary-agent50.md), and [full axiom log](certificates/HaslegraveEndpoint116.compile.log). Lean 4.36.0-rc2 kernel-checks all 56 five-direction choices through all 256 masks, complete two-/three-step catalogues, an arbitrary duplicate-free endpoint-list theorem giving the bound 84, and all 116 literal labels/115 parent edges. No sorry or native_decide is used; only standard propext, Classical.choice and Quot.sound occur. The general graph-to-grid lift, mask encoding and graph interpretation remain the explicitly stated analytic bridge. This finite formalization does not replace independent persistent mathematical reviews.

This improves the previous 367-vertex even-radius reflection-ball certificate and the intermediate 126-vertex radius-three certificate for this exact pair. It does not improve the order-54 gap-two witness, which has the different pair (8,6). No minimum-order assertion for (6,5) is made.

## 3. General truncated reflection-host counts

The preceding construction comes from a general calculation. With s palette symbols and b chosen root colors, include all b(s-1) possible second vertices. Then the full number of distinct third vertices is

    H_s(b)=b(s-1)^2-(s-2)binom(b,2).                  (2)

Indeed, for each negative palette coordinate j there are b-1 active indices if j is a root color, and b otherwise. A group of u active second vertices has u(s-1)-binom(u,2) third neighbors: each has s-1 choices, and exactly one collision occurs for every pair. Summing over j gives (2). Balanced orientations of the complete graphs assign each shared third vertex a parent, giving a tree with maximum degree s whenever 2<=b<=s. The same formal labels give sum=s and dif<=s-1.

For s=6, (2) gives H_6(5)=85 and H_6(6)=90. Comparing with (1), U_4(5)=84 and U_4(6)=88. The b=5 construction needs all its 25 second vertices to reach 85 third vertices: removing any second vertex removes at least one private third vector. For b=6, a layer-count obstruction needs at least 89 third vertices and therefore at least 29 second vertices. Among these six-sum radius-three reflection-host constructions detected by the root-sensitive layer count, the 116-vertex example is smallest. This observation does not exclude other structural obstructions in smaller trees.

## 4. Why small extensions of the full six-branch skeleton cannot work

Consider the radius-two skeleton whose root has six children and each child has five additional neighbors. It has 37 vertices. In a hypothetical Z^4 embedding, its six root directions form a set A. If t is its number of opposite pairs, the union of nonzero even neighbors has

    6*7 - binom(6,2) + t = 27+t

points. All 30 second vertices must fit. Thus t=3 and, after signed coordinate permutation,

    A={+/-e1,+/-e2,+/-e3}.

All 30 possible second-layer points are occupied. They are

    +/-2ei (i=1,2,3),
    +/-ei +/-ej (1<=i<j<=3),
    +/-ei +/-e4 (i=1,2,3).

Call this set S. For every z in S let N(z) be its eight unit-step neighbors after excluding A. Their full union has 88 points, in agreement with U_4(6)=88.

The exact complete census in the accompanying script gives these minimum union cardinalities over all subsets U of S of the specified size:

|size of U|minimum size of union N(z)|number of minimizing subsets|
|---:|---:|---:|
|1|6|12|
|2|11|24|
|3|16|144|
|4|20|150|
|5|23|78|

The script constructs S directly from signed unit vectors, constructs the neighbors by exact integer addition, and checks all 174,436 subsets of sizes one through five without symmetry reduction or pruning. It reports an explicit witness for each minimum. This is a fixed finite certificate, not a search over tree labelings.

Start with any unit-step realization of this full skeleton, which exists by the exact radius-two theorem. Assign at most five third-layer leaves to each second-layer vertex, with at most 23 third-layer leaves in total. For a subset U of at most four demand vertices, its total demand is at most 5|U| and the table gives at least that many neighbors. For |U|>=5, its neighborhood contains that of a five-element subset and therefore has size at least 23, enough for the entire total demand. Hall's theorem assigns all third-layer leaves distinct free vectors.

Thus **every such extension with at most 60 total vertices embeds in Z^4**. In particular extending the complete skeleton cannot produce a (6,5) witness below 54 vertices. More generally, any radius-three tree with maximum degree at most six and at most 23 vertices in its third layer embeds in Z^4, because its first two layers can be completed to the full skeleton before applying this construction.

The range with at least 24 third-layer leaves and smaller irregular first-two-layer skeletons remains a structural frontier. The census alone does not establish a minimum witness in that range.
