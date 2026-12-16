# Uniform connectivity for spanning-cube supergraphs and a Cayley obstruction

Agent 47, 2026-12-01. Candidate analytic partial theorem for MO 516850. Independent mathematical review and scoped priority pending. The classical isolated-vertex mechanism and sprinkling for the cube are due to Burtin, Erdős–Spencer, Bollobás, and others; see Diskin–Krivelevich, [arXiv:2404.09289v1](https://arxiv.org/html/2404.09289v1), Proposition 2 (2024). The supergraph-uniform statement, explicit dimension threshold, and finite certificate below are the new contributions. No claim to resolve arbitrary half-connected graphs.

## Theorems

Let G be any simple graph containing a spanning copy of the binary d-cube, on N=2^d vertices, and let R(G) be its connectivity probability under independent fair edge retention. Put μ(G)=sum_v 2^(-deg_G(v)). Uniformly over all such supergraphs, as d tends to infinity,

    R(G) = exp(-μ(G)) + o(1).

There is no maximum-degree restriction. In particular every sequence of exactly half-connected spanning-cube supergraphs must have μ(G) tending to ln 2. If all extra edges are a matching, its size must be (1-ln 2+o(1))N.

More quantitatively, if d>=20 and min degree >=d+1, then R(G)>0.59. The cube itself is not half-connected for d>=2, so every regular spanning-cube graph in dimension d>=20 is excluded.

For a spanning cube plus l edge-disjoint perfect matchings, exact rational bounds below give R(G)>1/2 for l=1 and every 9<=d<=19, and for (d,l)=(8,2),(7,4),(6,5). Monotonicity then excludes any supergraph containing one of these. In particular **every connected simple Cayley graph on the additive group F_2^d has R(G) != 1/2 for d>=9**, and for d=2,3,4 by the exact small-order calculation. Only d=1 (K2) is a half-connected example within the established dimensions. The remaining dimensions 5--8 are completely classified in the [follow-up theorem](binary-cayley-classification-agent47.md), which excludes all binary Cayley graphs except K2.

### 1. Two elementary estimates

For a k-vertex set S in Q_d, its internal edge count is at most k log_2(k)/2. Induction on d: split into two subcubes with sizes a>=b and at most b cross edges; the required inequality follows from the binary entropy inequality H_2(t)>=2t for 0<=t<=1/2 (concavity and endpoints). Hence its edge boundary is at least k(d-log_2 k), and at least k if k<=N/2.

In a graph of max degree D the number of embedded trees with k vertices is at most N(4D)^(k-1): root the tree, use an ordered tree shape (at most 4^(k-1) by depth-first traversal), then at most D choices at each parent edge. For the sharper finite bound, lift each rooted embedded tree to a subtree of the rooted infinite D-regular tree by the unique path from the root (equivalently, embed it using local incidence labels). Its unrooted tree count is at most

    T(N,D,k) = N D binom((D-1)k,k-2)/(k(k-1)), k>=2;
    T(N,D,1) = N.

Indeed the rooted forward-branch series satisfies S=x(1+S)^(D-1); the full rooted series is x(1+S)^D. Lagrange inversion gives D binom((D-1)k,k-2)/(k-1) rooted trees at k>=2. Each embedded tree is counted at each of its k roots. This argument bounds copies of trees, so also connected vertex sets.

### 2. Explicit giant-plus-isolates lemma for the fair cube

For d>=20, let q=(d+1)/(2d), p1=1-q, and sprinkle independently at p2=1/(d+1). Their union has retention 1/2. Let K1=2^floor(d/3), K=2^floor(d/2). At stage 1 the mean number of isolates is N q^d=(1+1/d)^d<3.

The probability of adjacent stage-1 isolates is <= Nd q^(2d-1)/2 <=9d/N. A component of size k>=2 must contain a retained spanning tree and have every boundary edge absent. Size two has probability at most Nd p1 q^(2d-2)/2 <=9d/N after union over edges. Size three has probability at most N(4d)^2 q^(3d-4) <=6912 d^2/N^2, because the cube has no triangles. For 4<=k<=K1, the boundary is at least 2dk/3. Since 4d q^(2d/3)<=1/2 for d>=20 (use q^d<3/N; d 2^(-2d/3) decreases), summing the geometric upper bound gives

    sum_{k=4}^{K1} N(4d)^(k-1) q^(2dk/3)
       <=3456 d^3/N^(5/3).

For K1<k<K the boundary is at least dk/2. The ratio 4d q^(d/2)<=4d sqrt(3/N)<1/4 for d>=20. As K1>=2d, summing gives a bound <2^(-3d). All stated elementary monotonicities follow from successive ratios; K1>=2d holds at d=20,21,22 and propagates by d->d+3.

There are independent isolate indicators on each cube bipartition side. Probability that more than d vertices are isolated at stage 1 is at most 2(3/2)^t/t!, t=floor(d/2)+1, by the union bound on t selected vertices in either part. Thus outside the events just bounded, stage 1 has at most d isolated vertices and all nontrivial components have size >=K. There is at least one such component.

For any partition of these large components into two nonempty parts, choose the smaller union A (size a<=N/2). The cut to the other large components has at least a-d^2>=a/2 edges, since K>=2d(d+1) for d>=20 (check d=20,21 and double K when d increases by two). If A includes j large components, a>=jK. At most N^j choices exist. The probability no sprinkle edge crosses is <=(d/(d+1))^(jK/2). As (d/(d+1))^(d+1)<exp(-1)<3/8, the resulting geometric series is bounded by (3/4)^d/(1-(3/4)^d). All large components therefore merge except on this event. Since stage-1 isolates were pairwise nonadjacent, no newly retained edge can join two of them; any isolate that ceases to be isolated joins the merged component.

Consequently, the fair cube fails to have one nontrivial component with all other vertices isolated with probability at most

    B_d = 18d/N + 6912d^2/N^2 + 3456d^3/N^(5/3)
          + 2^(-3d) + 2(3/2)^t/t! + (3/4)^d/(1-(3/4)^d).

This tends to zero and is <1/100 for all d>=20. To check the last claim, all terms decrease (nonincreasing for the factorial term), and at d=20 replacing N^(5/3) by 2^33 still gives a rational upper bound <1/100. This is a quantitative version of the established cube sprinkling argument.

### 3. Adding arbitrary extra edges does not create significant small-component probability

Write G=Q_d union F, with F disjoint from cube edges, a_v=deg_F(v). Expose the fair cube subgraph and let I be its isolated vertex set. On the good event of Section 2 all nonisolated vertices are in one component. If final G is disconnected but has no isolates, some component disjoint from that component has a retained F edge uv and lies wholly in I. Neither endpoint has a retained F edge to V\I.

For a fixed F edge uv, the cube events u,v in I are independent, with joint probability N^(-2), because uv is not a cube edge. Conditional on these events, all unspecified cube edges are still independent and the remaining isolate indicators on either bipartition side are independent. If w differs from u,v and has s_w neighbors among them in the cube, its conditional isolation probability is 2^(s_w)/N. Here s_w<=2, sum s_w=2d, and 2^s<=1+3s/2 for s=0,1,2. Thus the conditional expected number of remaining isolates is at most 1+3d/N. Cauchy--Schwarz between the two bipartition sides bounds the conditional generating function:

    E[4^|I| | u,v in I] <= 16 exp((15/2)(1+3d/N)) <=16 exp(8)

for d>=20. The first inequality uses 1+15p<=exp(15p) for each Bernoulli variable and takes square roots of the two generating functions at 16.

Conditional on the exposed cube, both endpoints having no retained F edge to V\I requires at least a_u+a_v-2(|I|-1) distinct absent F edges; requiring uv retained independently gives an additional factor 1/2. Even if the lower bound on absent edges is negative the probability bound remains valid. Therefore the probability for this edge is at most

    (1/N^2) * (1/8) * 2^(-a_u-a_v) * E[4^|I| | u,v in I].

On every F edge both endpoint degrees are positive; sum_{uv in F}2^(-a_u-a_v)<=N/8, since a 2^(-a)<=1/2 for every nonnegative integer a and each neighbor on an edge has weight <=1/2. This gives the uniform bound

    0 <= P(G has no isolates) - R(G) <= B_d + exp(8)/(4N).

It is less than 0.012 for d>=20 (exp(8)<3^8), independently of the degrees of the extra graph.

### 4. Uniform Poisson approximation; explicit minimum-degree conclusion

Let p_v=2^(-deg_G(v)), μ=sum p_v<=1. For any distinct vertex set S, probability all its vertices are isolated is (prod_{v in S}p_v) 2^e_G(S). Furthermore max p_v<=1/N and sum_{ordered uv in E(G)}p_up_v<=d/N: use deg(v) 2^(-deg(v))<=d/N for deg(v)>=d>=2. For fixed r, compare the r-th binomial moment of the isolate count J with μ^r/r!. Repeated indices in the expansion have total weight <=binom(r,2)/N; distinct tuples containing an edge have total product weight <=binom(r,2)d/N, and the factor 2^e is at most 2^binom(r,2). Hence

    |E binom(J,r) - μ^r/r!|
      <= binom(r,2)(1+2^binom(r,2)d)/(r!N).

Bonferroni truncated inclusion-exclusion, first with fixed even and odd truncations then letting their orders grow, now proves P(J=0)=exp(-μ)+o(1) uniformly in G (μ<=1). Section 3 transfers this to reliability.

For minimum degree >=d+1, μ<=1/2, max p_v<=1/(2N), and W=sum_{uv in E(G)}p_up_v<=(d+1)/(8N). The second binomial moment is at least (μ^2-max p_v μ)/2; the third at most μ^3/6+7Wμ (only triples with an edge can cause a discrepancy, and their multiplicative correction is <=8). The third Bonferroni lower bound, decreasing in μ on [0,1/2] after the uniform errors, yields

    P(J=0) >= 29/48-(7d+9)/(16N).

Subtract B_d+exp(8)/(4N)<0.012 to get R(G)>0.59 for d>=20. The cube Q_d itself, for d>=2, is connected bipartite and has odd connected-subgraph count: its chromatic polynomial P(t)=sum_A(-1)^|A| t^c(A) satisfies P(2)=2, so the coefficient of t is odd modulo 2, which is also the parity of the connected-subgraph count. But the desired half-count 2^(m-1) is even for m>=2.

### 5. Exact finite certificate for cube plus matchings

For G=Q_d plus l edge-disjoint perfect matchings let D=d+l. For every k-vertex set its internal edge count is at most

    E(k)=min(k(k-1)/2, floor(k log_2(k)/2)+l floor(k/2)).

Fix q in (1/2,1), and expose G at p1=1-q, then independently sprinkle at p2=1-1/(2q); the final union is fair. Define

    U(q,K)=sum_{k=2}^{K-1} T(N,D,k)(1-q)^(k-1) q^(Dk-2E(k)).

By the tree argument this bounds the chance of any nontrivial stage-1 component smaller than K. To bound the chance of more than T0 isolated vertices, put a_k=T(N,D,k) q^(Dk-E(k)). The t-th binomial moment of the isolate count is at most the coefficient c_t of exp(sum_{k>=1} a_k z^k), with recurrence c_0=1, c_t=(1/t)sum_{k=1}^t k a_k c_{t-k}. Proof: partition each selected t-set into connected components in the host induced graph; the product of their isolation weights is exact. Dropping restrictions that these components be disjoint and nonadjacent only increases the count, and the exponential formula counts the unordered choices with factorial denominators. Thus c_(T0+1) bounds the tail.

If neither event occurs, all large components have size at least K, there are at most T0 isolated vertices, and at most s=floor(N/K) large components. Put q2=1/(2q) and

    b_j = min(ceil(jK(d-log_2(jK))), N/2).

Enumerate a cut separating the large components by choosing the side with fewer components, j>=1. Both sides contain at least jK vertices, so after assigning isolated vertices to either side the smaller vertex side has size in [jK,N/2]. By concavity of x(d-log_2 x) its cube boundary is at least b_j. Either ignore isolates (lose at most DT0 cross edges), or include the appropriate subset of isolates (at most 2^T0 choices). Therefore the chance of failing to merge large components is at most

    V = min(q2^(-DT0),2^T0) sum_{j=1}^{floor(s/2)} binom(s,j) q2^b_j.

Once merged, any remaining nontrivial final component has size at most T0, whose probability is at most U(1/2,T0+1). Finally exact second and upper third factorial moments give the following Bonferroni lower bound on having no isolates in the final regular graph. Write p=2^(-D), m=ND/2:

    L = 1-Np + (binom(N,2)+m)p^2
        -(binom(N,3)+m(N-2)+N binom(D,2)+ND(D-1)/6)p^3.

Indeed the triple weight 2^e(S) counts all subgraphs induced on three selected vertices; sum over empty, single edges, wedges, triangles; triangle count is <=ND(D-1)/6.

Combining these,

    R(G) >= L - U(q,K) - c_(T0+1) - V - U(1/2,T0+1).

The [exact rational checker](check-cube-matching-agent47.py) uses q=(d+1)/(2d), T0=6, K=2^ceil(d/2) for d=9,...,19. For each term it rounds up to 10^(-12) with integer arithmetic. For b_j it may weaken the logarithm bound using ceil(log_2(jK)), and truncate exponents above a stated cap (only increases the sum). Thus it is a rigorous inequality certificate, not an estimate from sampling. The following are certified lower bounds rounded down to six places:

| d | l | R(G) >= |
|---:|---:|---:|
|9|1|0.542042|
|10|1|0.577643|
|11|1|0.590628|
|12|1|0.595899|
|13|1|0.598727|
|14|1|0.600263|
|15|1|0.601102|
|16|1|0.601565|
|17|1|0.601822|
|18|1|0.601969|
|19|1|0.602055|
|8|2|0.622803|
|7|4|0.569672|
|6|5|0.562215|

For the last three rows the parameters (q,T0,K) are (23/40,4,16), (159/250,3,8), (13/20,2,8).

For d<=4, a connected binary Cayley graph contains a basis cube. Adding one extra generator is equivalent under a coordinate permutation to a vector with k ones, 2<=k<=d. The [exact small cube checker](check-cube-small-agent47.cpp) evaluates all these cases by the connected-root component recurrence c(S)=2^m(S)-sum_{root in T proper subset S} c(T)2^m(S\T). Exact results:

| d | k (0 means cube) | edges | connected count |
|---:|---:|---:|---:|
|1|0|1|1|
|2|0|4|5|
|2|2|6|38|
|3|0|12|1083|
|3|2|16|34682|
|3|3|16|36317|
|4|0|32|1239326145|
|4|2|40|613181389722|
|4|3|40|624329800971|
|4|4|40|628546521756|

Every cube with d>=2 is excluded by bipartite parity, and all one-extra cases in these dimensions have R>1/2. Any further edge can only increase R. Every connected simple binary Cayley graph is generated by a spanning set of distinct nonzero vectors, so contains a basis cube and any number of extra generators as disjoint perfect matchings. This proves the claimed all-d>=9 exclusion. The remaining d=5,...,8 cases are settled in the follow-up theorem.

### 6. A mod-four Cayley obstruction

For completeness there is an exact arithmetic obstruction for any connected Cayley graph on V=F_2^d, d>=2, with generating set E of distinct nonzero vectors:

    C(G) = sum_{J subset E, span(J)=V} (-1)^|J|   (mod 4).

Proof: translations act on connected spanning subgraphs, with orbit sizes powers of two. Let F_V count fixed subgraphs under all translations, and F_H under a hyperplane H. Then C(G) = F_V + sum_H(F_H-F_V) mod 4, since every size-two orbit has a unique index-two stabilizer and larger orbits contribute zero. A fully invariant connected subgraph is exactly a spanning choice of directions J. For H, a direction inside H gives two independently available edge orbits (one matching in each coset); a direction outside H gives one. Connectivity of an invariant subgraph is equivalent to its selected directions spanning V: with an outside selected g_0, all directions chosen inside H in either coset can be transported to the base coset by g_0; differences g+g_0 from selected outside directions can also be traversed there. These generate precisely H when J spans V, and g_0 joins the cosets. Thus F_H=sum_{J spans}3^|J intersect H|. Modulo four this equals F_V-2 times the number of J with |J intersect H| odd.

For a fixed J, write s=sum_{g in J}g. The parity condition for H=ker f is f(s)=1-|J| modulo two. If s=0, the number of nonzero f satisfying it is odd exactly when |J| is odd. If s!=0, the two counts are 2^(d-1)-1 for f(s)=0 and 2^(d-1) for f(s)=1; the same parity conclusion follows. Substitution proves the congruence. In particular a graph formed by one extra generator of basis weight k has signed spanning-subset sum (-1)^d k (the full generating set and the k+1 bases obtained by omitting one member of its sole circuit). If k is not divisible by four, its connected count cannot be divisible by four, so it cannot be half-connected when its edge count is at least three. In the remaining finite dimensions 5--8 the one-extra construction is therefore restricted to k=4 or 8. The follow-up mod-eight formula and folded-Q8 certificate exclude those exceptional one-extra cases.

### Scope

The main asymptotic statement excludes all infinite regular spanning-cube constructions, including binary Cayley graphs, without any restriction on extra directions or edge density. The exact finite extension excludes dimensions >=9 and 2..4 within the Cayley subclass; the follow-up completes all remaining dimensions. General irregular cube supergraphs may still have the required μ≈ln 2, and the original question on arbitrary simple graphs remains open in this investigation. This is independent research evidence, not an internally verified original solution. No claim of external priority is made pending review.
