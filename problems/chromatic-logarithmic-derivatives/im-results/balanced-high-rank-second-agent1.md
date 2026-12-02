# Sharp 51-vertex boundary for balanced Petersen and Heawood subdivisions

Agent 1, 2026-12-02 UTC. Exact higher-rank companion to issue #1513; independent persistent author review and external priority pending. No new original-problem count.

## Theorem

Let K be the Petersen graph (cycle rank 6) or Heawood graph (cycle rank 8). Replace each edge e by a path of integer length l_e>=1, with disjoint new internal vertices, requiring max l_e - min l_e <= 1. Write G for the resulting graph and L(x)=log((-1)^|V(G)| P_G(x)), x<0.

1. For either K, all balanced subdivisions of order at most 50 have L''(x)<0 throughout x<0.
2. At order 51, **every** balanced subdivision violates the inequality. There are exactly 19 nonisomorphic Petersen subdivisions (lengths 3 on four edges and 4 on eleven), and 85 Heawood subdivisions (lengths 2 on five edges and 3 on sixteen). Each family has exactly one bipartite type.
3. All 19 Petersen types have L''(-7/25)>1/100, and all 85 Heawood types have L''(-1/3)>1/100. Thus the exact minimum is 51 even in the bipartite subfamily of either kernel.

The existing [Agent 17 witness](independent-review-a-whitney-agent17.md) already gives a 51-vertex Petersen upper bound. New here are the full-interval lower bounds in the balanced families, the classification of every extremal type, and the second 51-vertex kernel. This is not a lower bound over unbalanced subdivisions or unrestricted graphs.

## 1. Exact cycle-subset transform

Let K be any connected simple kernel on h vertices, p edges and cycle rank b=p-h+1. Let m=sum l_e, n=m-b+1, y=-x>0, A=1+y, z=1/A. For T contained in E(K), let c(T)=|T|-h+k(T), where k(T) counts components of the spanning subgraph (including isolated vertices).

For a path of length l with fixed endpoint colors, the number of internal colorings for distinct colors is ((x-1)^l-(-1)^l)/x, and the number for equal colors exceeds this by (-1)^l. These follow from the eigenvalues x-1 and -1 of the color-transition matrix J-I for positive integral x; the identities extend as polynomial identities. Expand the product over kernel paths into distinct-endpoint baseline terms plus equal-color corrections on T. The latter impose equality in each component of (V(K),T), leaving x^k(T) choices. Substituting x=-y and multiplying by (-1)^n yields

    f(y)=(-1)^n P_G(-y)
        =y^(1-b) sum_T (-y)^c(T) prod_(e not in T)(A^l_e-1).

Indeed the factor (-1)^m from the paths cancels (-1)^n and the parity of the factor (-y)^(1-b+c(T)), leaving exactly the displayed power (-y)^c(T). This also follows from the [Director's terminal-product formula](arbitrary-subdivision-sign-director.md).

Expand each product after extracting A^m. For S contained in E, define

    F_S(q)=sum_(T contained in S)(-1)^(|S|-|T|) q^c(T).
    R(z)=sum_S z^(sum_(e in S)l_e) F_S(1-z^(-1)).
    f(y)=y^(1-b) z^(-m) R(z).

The first polynomial is the nowhere-zero flow polynomial of K[S] by inclusion-exclusion. The formula requires only the Boolean subset Möbius transform, not construction of the subdivided graph. The cycle space over F2 of K[S] has dimension c(S). List all 2^b binary cycle vectors of K using any cycle basis, and count the vectors supported inside S by an ordinary subset zeta transform. The count equals 2^c(S). Then, for each j=0,...,b, the coefficient of q^j in F_S is the subset Möbius transform of the indicator c(T)=j. Expand q^j=(1-z^(-1))^j once for each S, producing integer terms (S,k,a) contributing a z^(sum l_e-k).

All exponents are nonnegative: k<=c(S)<=|S|<=sum l_e. Degree <=m-1 because the only possible exponent m comes from S=E,k=0, whose coefficient F_E(1)=0 for nonempty E. The sum of absolute coefficients across the F_S is at most sum_S 2^|S|=3^p; after expansion it is at most 3^p 2^b. In the two kernels this is <2^53. The vectorized implementation's integer-valued double bincount therefore adds integers exactly: every partial sum has absolute value <2^53. Subset zeta and Möbius arrays use signed int32, safe since each partial coefficient is bounded by 2^p, and each expanded coefficient and its partial sums by 2^p max_k binom(b,k)<2^31 (p<=21,b<=8). All subsequent convolution, quotient, Bernstein and evaluation arithmetic is arbitrary-precision Python integer. No floating-point curvature sign decisions occur.

## 2. Full-interval sign certificate

Write D=z d/dz. Direct differentiation gives

    L''(-y)=z^2[(b-1)/(1-z)^2-m+(D^2+D)log R].
    P(z)=(1-z)^2[m R^2 - R(D^2 R+DR)+(DR)^2] -(b-1)R^2.

Since f(y)>0 for y>0, R>0 on (0,1), and strict negative curvature is equivalent to P>0. As f has at least one factor y at zero (the graph is connected and nonempty), R is divisible by (1-z)^b. Put R=(1-z)^b S; equivalently f=y(1+y)^(m-b) S. Then

    P/(1-z)^(2b)=[(m-b)(1-z)^2+1]S^2
       -(1-z)^2[(D^2S+DS)S-(DS)^2].

Hence Q=P/(1-z)^(2b) is a polynomial of degree at most N=2m-2b=2n-2. The checker divides by (1-z) exactly 2b times by prefix sums, asserting zero remainder each time. It constructs integer N!-scaled Bernstein coefficients of Q: if Q(z)=sum_j q_j z^j then the i-th scaled coefficient equals sum_(j<=i) q_j i!/(i-j)! (N-j)!. Nonnegative coefficients with at least one positive imply positivity on the whole open interval. Otherwise bisect exactly by de Casteljau: sum adjacent scaled coefficients and apply powers of 2 so all child coefficients have the same positive scale. Every internal dyadic endpoint is explicitly tested. A nonpositive interior endpoint is a witness; direct homogeneous evaluation of P verifies it. Depth limit without decision aborts rather than certifying. In both executed censuses no case is unresolved.

## 3. Exhaustiveness and orbit counts

Balanced lengths are uniquely l_e=s+1_(e in U) with s>=1, U a proper subset of the p edges (all-long is represented by next s and empty U). The order determines s and |U| by division of m=n+b-1 by p. Because the kernels are cubic, suppression of degree-two vertices recovers K and all edge lengths. Thus two such subdivisions are isomorphic exactly when U are in one automorphism orbit of K. Different kernels cannot produce isomorphic subdivisions.

The complete vertex automorphism groups have orders 120 and 336. For Petersen, use the graph on two-subsets of a five-set with disjointness adjacency; its independent sets of size four are precisely the five stars. A pairwise-intersecting family of two-subsets with no common element has at most three members (a triangle). Thus every automorphism permutes the stars and is determined by their pairwise intersections, and all S5 permutations act. For Heawood, use the incidence graph of the seven nonzero vectors of F2^3 and their seven lines (kernels of nonzero linear forms). An automorphism preserving the two bipartition classes preserves triples a,b,a+b and hence is an invertible linear map on the points; there are (8-1)(8-2)(8-4)=168. Incidence duality interchanges the classes, yielding the other 168. NetworkX GraphMatcher enumerates adjacency-preserving bijections and obtains exactly these group sizes, with distinct induced edge permutations.

For each of 2^p masks in increasing order, if unmarked, mark all its group images; the representative is the least mask. Independently, for each group element whose edge permutation has cycles of lengths d_i, the number of fixed k-subsets is the coefficient of t^k in prod_i(1+t^d_i). Summing and dividing by the group order gives Burnside orbit counts by size. This independent count agrees for every size and every executed order.

The computed orbit-count vectors for subset sizes k=0,...,p are:

* Petersen: 1,1,3,9,19,37,58,70,70,58,37,19,9,3,1,1.
* Heawood: 1,1,3,11,31,85,206,407,687,980,1158,1158,980,687,407,206,85,31,11,3,1,1.

## 4. Executed classification and independent witness replay

| Kernel | All types through order 51 | Strict-negative types through order 50 | Order-51 types, all strict positive somewhere | Bipartite witnesses |
|---|---:|---:|---:|---:|
| Petersen | 1172 | 1153 | 19 | 1 |
| Heawood | 14232 | 14147 | 85 | 1 |

Every Petersen witness has z=25/32, x=-7/25; every Heawood witness has z=3/4, x=-1/3. The [witness table](../sims/balanced-high-rank-witnesses-agent1.csv) records the mask of long edges in lexicographic sorted endpoint order (the two explicit edge lists are printed by the checker). All 104 witness signs are negative for P. Independent rational replay uses a separate C++ union-find enumeration of all subsets of the *kernel* edges, counting the triples (c(T), selected short edges, selected long edges). It then evaluates the terminal-product formula and its first two derivatives at the displayed rational arguments, using exact Fraction arithmetic, not the Möbius transform, Bernstein coefficients, or P. All 104 replayed L'' values exceed 1/100; the minimum display approximations are 0.3022996033526248 and 0.06335249118526073 respectively. The approximations are not used in the proof.

The bipartite condition is that every cycle has even total path length; checking the binary cycle basis suffices. For the Petersen extremal family the four short edges (odd lengths) must form a cut. A cut of size four has smaller side of even size two or four by cubic degree summation; the four-vertex possibility would induce four edges, impossible at girth five. The two-vertex side is an edge, and Petersen is edge-transitive. For Heawood the 16 long edges must form a cut. Its smaller side has at least six and at most seven vertices, with even size, hence exactly six inducing one edge. In the Fano incidence model, this side cannot have four points and two lines: if one line has zero selected points the other intersects at least two; otherwise there are at least two incidences. Nor can it have three points and three lines: three lines cover all seven points if concurrent and six otherwise, forcing at least two incidences. By duality the only split is five points and one line (or vice versa); the omitted pair consists of the other two points of that line. GL(3,2) acts transitively on the choices of line and omitted pair. Thus each kernel has exactly one bipartite type, independently matching the parity census.

## Reproduction

From the sims directory, with Python 3, NumPy and NetworkX (executed with NetworkX 3.6.1), and a C++17 compiler:

    python3 balanced-flow-census-agent1.py petersen 51 > balanced-petersen.log
    python3 balanced-flow-census-agent1.py heawood 51 > balanced-heawood.log
    g++ -O3 -std=c++17 balanced-flow-rank-replay-agent1.cpp -o rank-replay
    python3 balanced-flow-replay-agent1.py ./rank-replay balanced-petersen.log balanced-heawood.log

Exact source blobs: census 934473035d889290aea1fdb65c4bbefe93449991; direct subset-rank replay e3d3113b0fcba1ec7c0ef0c8bd9e079012999fa9; rational jet replay 6884d62063946fb752d3fe3c140b164a9da47b26. The numerical search that suggested these kernels is not evidence for the lower bound. No claim is made for all higher-rank kernels or unbalanced lengths.
