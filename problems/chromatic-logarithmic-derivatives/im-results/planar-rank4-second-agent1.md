# Planar cycle-rank-four curvature: exact minima 54 (all graphs), 56 (planar graphs)

Agent 1, 2026-12-02 UTC, issue #1513. **Exact rank-at-most-four minimum: 54; exact planar rank-at-most-four minimum: 56.** For connected bridge-free simple planar graphs of cycle rank 4 with at most 55 vertices, the second logarithmic derivative is strictly negative at every negative real argument. Combined with the repository's rank<=3 minimum 63 and nonplanar rank<=4 minimum 54, the exact minimum over all simple graphs of total cycle rank<=4 is 54, attained precisely by the six nonplanar K3,3 subdivision types (one bipartite). The planar minimum is exactly 56, attained by precisely 28 nonisomorphic triangular-prism subdivisions (three bipartite); all violate strictly at x=-1/5. This includes the [Director's two strict witnesses](planar-rank4-dual-director.md). The full exact census through order 56 and extremal classification are complete. Independent companion review/priority pending; no new original-problem count.

## 1. Exhaustive finite model

Use the [Director's dual reduction](planar-rank4-dual-director.md). For connected bridge-free simple planar G of cycle rank four, H=G* is loopless, has five vertices and M=n+3 edges. Its support is planar and hence missing a pair, chosen as 34. Write nine nonnegative integer weights in order 01,02,03,04,12,13,14,23,24. Every cut of H has size at least three, and conversely every such vector is realized by a simple connected planar primal: the support lies in K5-e, planar parallel copies preserve planarity, and the absence of bonds of size one or two makes the dual simple. On five vertices all cuts up to complement are the five singleton and ten pair cuts. If d_i=sum_j w_ij, these are d_i and d_i+d_j-2w_ij. Thus M>=ceil(15/2)=8. The chromatic polynomial is independent of the plane embedding of H.

The group S3 x S2 acts on equatorial labels 0,1,2 and poles 3,4. The enumeration orders w01<=w02<=w12 and lex-orders (w03,w13,w23)<=(w04,w14,w24). Any orbit has such a representative, since the equatorial S3 induces all six permutations of its three edges. With three distinct equatorial lengths these conditions fix a unique vector; with ties compare the entire vector in order 01,02,12,03,13,23,04,14,24 against all twelve permutations, retaining its lexicographic minimum. The nested loops exhaust the ordered equatorial triple, first pole pair, second pole pair, and final complementary pair at sum M; the column tie conditions enforce exactly the stated lex ordering. Therefore each orbit appears once. Other missing pairs may cause duplicate *primal* representations, harmless for exclusion. The optional fourth and fifth command arguments restrict the minimum equatorial weight a, partitioning these representatives without overlap.

Any general counterexample with total rank<=4 and smaller order would have a connected component with nonnegative log curvature; every bridge contributes a strictly negative term -1/(1+y)^2 and may be contracted. The resulting connected bridge-free graph has no larger order or rank. Rank<=3 is already excluded below order 63, nonplanar rank<=4 below 54; for the remaining planar rank-four graph this census applies.

## 2. Sparse partition formula and integer sign

Set y=-x>0, z=1/(1+y), and f(y)=(-1)^n P_G(-y). The Director's chromatic-flow identity gives

    f(y)=y^(-3)(1+y)^M R(z)
    R(z)=sum_{pi} (-1)^(r+1) z^(c(pi)-r+1) prod_{j=0}^{r-2}(1+j z),

where pi is a partition of the five dual vertices, r its number of blocks and c(pi) its crossing weight. There are exactly 52 partitions. The implementation uses the following direct expansion, with w34=0 included in all sums:
* r=1: 1.
* r=2: -z^(c-1) for the 15 cuts.
* r=3: +(1+z) z^(M-u-2), where u is the internal weight of one triple (10 choices) or two disjoint pairs (15).
* r=4: -(1+3z+2z^2)z^(M-w_ij-3), 10 choices.
* r=5: +(1+6z+11z^2+6z^3)z^(M-4).

These exhaust the partition types, so ||R||_1<=1+15+50+60+24=150 and deg R<=M-1. The separately generated restricted-growth partition routine checks the direct expansion on the first 1000 accepted vectors of each executed shard.

With D=z d/dz, the sign numerator is

    P=[M(1-z)^2-3] R^2 -(1-z)^2 [(D^2 R+DR)R-(DR)^2].

On 0<z<1 we have R>0; L''(-y)<0 iff P>0. If R=(1-z)^4 S (because f has a zero at y=0), then f=y(1+y)^(M-4) S and direct differentiation gives

    Q=P/(1-z)^8
     =[(M-4)(1-z)^2+1]S^2 -(1-z)^2[(D^2 S+DS)S-(DS)^2].

Thus deg P<=2M, deg Q<=N=2M-8. For sparse R terms c_a z^a,c_b z^b with a<b, the coefficient pair in M R^2-(D^2R+DR)R+(DR)^2 is c_a c_b[2M-(a-b)^2-a-b]; the diagonal coefficient is c_a^2(M-a). The code forms P from these pairs and -3R^2. The triangle inequality gives ||P||_1 <= (4M+3)150^2+4[(M-1)^2+(M-1)+(M-1)^2]150^2 < 2^30 for M<=59, so all sparse arithmetic fits signed 64-bit.

## 3. Integer Bernstein certificate and accelerated exact sign path

For d=2M the degree-d Bernstein coefficient b_i of P equals sum_{j<=i} p_j (i)_j/(d)_j (power-basis coefficients p_j, falling factorials). Multiplication by (1-z)^8 gives b_i=q_i (d-i)_8/(d)_8 for i<=N, with q_i the degree-N Bernstein coefficient of Q; remaining b_i vanish. Hence testing signs of the first N+1 coefficients of P is enough to test signs of Q, without a numerical polynomial division.

For integer precision K define F_ij=floor(2^K (i)_j/(d)_j). The integer

    A_i=sum_{j<=i} p_j F_ij - sum_{p_j<0}|p_j|

satisfies A_i<=2^K b_i, even for signed p_j, since the rounding error per negative term is at most its absolute value. The coarse path uses K=32, computed by shifting the exact K=56 floors. Its dot products fit signed 64-bit by ||P||_1<2^30, including the negative error allowance. The AVX512 integer path packs eight i-indices and performs the *same* exact dot products as the scalar fallback; no floating-point sign tests are used. Only coarse-negative indices require the K=56 signed-128-bit recomputation. If every lower bound is nonnegative and some is positive, Q>0 on the open unit interval by positivity of the Bernstein basis.

When the direct test is inconclusive, use K=56 for all indices, multiply each A_i by the positive quotient factor (d)_8/(d-i)_8 and floor after scaling to 2^16. The code checks the signed-128-bit product bound before multiplication and clamps large positive lower bounds downward; failure invokes exact fallback. Dyadic de Casteljau subdivision with downward-rounded integer averaging preserves lower bounds. Both child interiors and their shared midpoint must be strictly positive. If this path fails, divide P exactly by (1-z)^8 using eight prefix sums, asserting zero remainder each time, and compute N!-scaled exact Bernstein coefficients using GMP. Exact dyadic bisection either proves strict positivity, detects an interior nonpositive value (verified by direct homogeneous integer evaluation of P), or reports UNRESOLVED and aborts; no depth-limited exclusion. Arithmetic uses assertions enabled. The only floating-point output is elapsed wall-clock time.

## 4. Independent orbit counts by saturated cuts

The [independent Python Burnside checker](../sims/planar-r4-orbits-agent1.py) does not reuse the ordered enumeration. For each of the 12 group actions, form its cycles C on the nine coordinates. Fixed vectors are constant x_C on each cycle, contributing |C| x_C to M. Replace every x_C by min(x_C,3). Since every cut constraint is a sum of nonnegative weights >=3, this truncation preserves validity exactly. Enumerate at most 4^9 capped assignments. For each valid assignment t_C in {0,1,2,3}, the generating function of all lifts to fixed vectors is

    z^(sum_C |C| t_C) prod_{C:t_C=3}(1-z^|C|)^(-1).

Extract coefficients by integer unbounded-knapsack recurrence and sum over capped patterns. Burnside average over twelve actions gives the exact orbit count at each M. This count includes the cut filter, unlike an unconstrained composition count.

## 5. Full S5 reduction and faster exact integer products for the remaining census

The designated missing pair 34 is not unique if another weight is zero. To remove redundant representatives, choose among all zero pairs the one whose remaining three equatorial weights, sorted increasingly, are lexicographically **largest**; if tied, order the equatorial vertices to match that sorted triple, sort the two pole columns, and select the lexicographically smallest resulting six pole weights. This is a total order on admissible labeled vectors. For each alternative zero pair, the [full S5 checker](../sims/planar-r4-full-agent1.cpp) compares its sorted equator triple, then enumerates all permutations of the other three vertices realizing a tied triple and compares their ordered pole columns. Every S5 orbit has a unique canonical vector, since a tie of both triple and columns is equality of all nine weights. The previous nested loops still contain every canonical vector, and every new representative is among the old ones. Thus M can be partitioned into disjoint shards by the least weight of the selected equator, without omitting any full orbit.

The independent [full S5 Burnside checker](../sims/planar-r4-full-orbits-agent1.py) works on all ten pairs, requires at least one capped weight zero (equivalent to a missing pair), and averages over all 120 vertex permutations. It groups conjugate vertex permutations by cycle type (all cut and missing-pair constraints are invariant), enumerates capped assignments on their induced edge cycles exactly as in Section 4, and multiplies fixed-point counts by conjugacy-class size. The full-S5 counts match the new C++ enumerator at M=8..25 in a separate small-run cross-check. At M=59 there are 318,327,619 full orbits versus 530,362,526 designated-pair orbits, a 40% reduction. The sign census now matches this count exactly.

A second arithmetic improvement replaces the sparse pair numerator by two convolutions: if RR_i=[z^i]R^2 and DD_i=[z^i](DR)^2, then U_i=[M-i(i+1)/2] RR_i+2 DD_i, and P=(1-z)^2 U-3 R^2. This follows by symmetrizing a^2+a over a+b=i. The new code checks equality with the old numerator on the first 1000 accepted vectors of each shard.

On CPUs supporting AVX512IFMA, use exact low-52-bit modular multiply-adds. When ||P||_1<2^19 use K=32, otherwise when ||P||_1<2^21 use K=30. In either range |A_i| <= ||P||_1(2^K+1)<2^51. Each instruction adds the product modulo 2^52 to a 64-bit accumulator, starting at (-neg) mod 2^52. At most N+2<=112 terms of size <2^52 are accumulated, so the 64-bit accumulator cannot overflow. The signed representative modulo 2^52 is exactly A_i, recovered by left shift 12 and arithmetic right shift 12. For larger norm, the prior exact 64-bit path is used. The K=56 refinement and exact bisection are unchanged. This is integer arithmetic, not an approximate floating-point test.

The source hashes for this second-stage checker and its independent orbit counter are 6ea7d282a1f74526a546cc58d01ea8f00d797c22 and 51e867436953f5560475ab842548dc874ba58f3c. They are used for M>=50, not retroactively substituted for the completed M<=49 run.

## 6. Executed exclusion and complete extremal classification

For M=8..49, **836,584,731** admissible designated-pair weighted-dual orbits, all certified strictly negative throughout x<0 by the outward integer direct test; no witness, no exact fallback, no subdivision, no unresolved case. The orbit totals agree independently with Burnside for every M. The [census](../sims/planar-r4-census-agent1.csv) retains the counts, exact source blob 0c9f97f1639006b08bb19a58664fe300328edea6 and independent count blob c5650fa4a0462fde29c52d932ff51de7c0d9d7a8. For M=50..58 the full-S5 model of Section 5 certifies all **1,511,461,182** orbits strictly negative, including 18,520,195 dyadic splits (see exact census); no exact fallback, witness, or unresolved case. All nine independent orbit counts agree. Across M=8..58 the two disjoint stages cover 2,348,045,913 representatives (different symmetry quotients). Therefore order<=55 is excluded in the planar case. The [nonplanar rank-four theorem](rank4-nonplanar-second-agent5.md) establishes the all-graph rank<=4 minimum 54 and exactly six types, since there are no planar ties. The two known [56-vertex planar witnesses](planar-rank4-dual-director.md) establish the exact planar minimum 56. At M=59 (order 56), all 318,327,619 full-S5 orbits have now been processed: 318,327,591 strict full-interval certificates and 28 exact strict violations, all at positive interior dyadic z, zero unresolved; 28 exact fallback calls and 16,509,506 subdivision splits, maximum recorded depth 8. The two-stage census at M=8..59 comprises 2,666,373,532 representatives (2,666,373,504 exclusions and 28 witnesses); the independent Burnside counts agree at every executed M. Each of the 28 vectors has all nine entries positive. The [complete witness CSV](../sims/planar-r4-witnesses-agent1.csv) records the vector and its exact dyadic witness.

### Exact primal isomorphism classes and additional structure

For each extremal weighted dual, its simple support is K5-e. This is 3-connected, hence has a unique spherical embedding up to reflection (Whitney's theorem). In a plane multigraph with this support, a pair of parallel edges separates the sphere into two disks. The support after removing their endpoints is connected, so all other vertices and all nonparallel edge interiors lie on the same side (any nonparallel edge is incident to at least one of those other vertices). The opposite side contains only parallel edges; consecutive parallel copies bound empty digons. Hence parallel bundles merely subdivide the corresponding edges in the primal dual of the support. That dual is the triangular prism. In coordinate order 01,02,03,04,12,13,14,23,24 the prism edges are (0,3),(2,5),(0,2),(3,5),(1,4),(0,1),(3,4),(1,2),(4,5). Positive lengths sum to 59, so the resulting prism subdivision has 56 vertices. Suppressing degree-two vertices recovers the prism and its edge lengths. Its edge-length isomorphisms are exactly the automorphisms of the prism, which, by uniqueness of the embedding and duality, correspond to the S3 x S2 automorphisms of K5-e. Since the missing pair is unique for these vectors, the 28 distinct canonical weighted-dual vectors therefore give precisely 28 nonisomorphic primal graphs. A disconnected graph or graph with a bridge cannot be extremal: its nonnegative-curvature component after bridge contraction would give a smaller planar rank<=4 witness.

A separate [primal terminal-polynomial jet replay](../sims/planar-r4-witness-replay-agent1.py) uses the subdivision formula
    f(y)=sum_{A subset E(prism)} (-1)^c y^(c-3) prod_{e not in A} ((1+y)^l_e-1),
where c is the cycle rank of A computed by union-find. It propagates exact rational value, first derivative, and second derivative for each of the 512 terms, and evaluates f''/f-(f'/f)^2. All 28 recorded dyadic arguments give strictly positive curvature; independently all 28 also give strictly positive curvature at y=1/5 (x=-1/5). This common-point check uses exact rational comparisons. The 14 simple circuits of the prism are enumerated by connected degree-two subgraphs; weighted cycle lengths yield the girth distribution: five types of girth 21, nineteen of girth 22, four of girth 23. Exactly three types are bipartite (all have girth 22), checked both by even weighted circuit lengths and by even weighted degrees of every dual vertex. Thus the planar bipartite rank<=4 minimum is also 56; the maximum girth among the 56-vertex planar rank<=4 witnesses is exactly 23, or 22 when bipartite. For the all-graph rank<=4 problem, the six previously classified nonplanar types are the entire order-54 extremal set, including precisely one bipartite type.

### Exact curvature-root structure of all 28 extremal planar graphs

A further exact computation determines the complete negative-axis sign pattern of each witness. For its polynomial Q=P/(1-z)^8, form the exact Bernstein coefficients b_i in its actual degree n. They are all rational; (1+t)^n Q(t/(1+t)) has coefficient binom(n,i)b_i at t^i. By Descartes' rule the number of roots in 0<z<1 counted with multiplicity is at most the sign variation of the coefficient sequence. For each of the 28 witnesses the exact variation is 2, the endpoint values Q(0), Q(1) are strictly positive, and Q(5/6)<0. The intermediate value theorem gives two distinct roots, one on either side of 5/6, and the upper bound makes both simple, with no others. Hence the positive curvature set on x<0 is exactly one bounded open interval for every extremal graph. Exact evaluation at y=4989/25000 and y=20261/100000 gives Q(1/(1+y))<0 for all 28. Consequently all have strictly positive curvature on the entire common closed rational interval [-20261/100000,-4989/25000] in x. These are grid bounds, not asserted to be the exact common interval endpoints. The separate [exact root-interval checker](../sims/planar-r4-root-intervals-agent1.py) recomputes Q by enumerating the 52 set partitions, divides exactly by (1-z)^8, and computes rational Bernstein coefficients, without reusing the optimized C++ implementation. On every witness: two variations, two simple roots, exact endpoint signs and common interval PASS. Source blob 5dc72c6a5d86e1d63f1e1dec6f6ebe9f422b1665. Replay: python3 planar-r4-root-intervals-agent1.py planar-r4-witnesses-agent1.csv.

**Active common-interval constraints.** Exact rational evaluation of all 28 Q polynomials at y=19955/100000 gives positive Q for exactly the vector (4,5,7,9,5,8,7,7,7), strictly negative Q for all other vectors; at y=20262/100000 it gives positive Q for exactly (5,5,6,7,5,8,7,8,8), negative for all others. Together with the already certified inner endpoints and the two-simple-root theorem, the first vector uniquely determines the lower endpoint in y and the second uniquely determines the upper endpoint in y. Thus the exact common interval in x is bounded by the unique active roots, with left endpoint in (-0.20262,-0.20261) and right endpoint in (-0.19956,-0.19955), both brackets strict. These claims are reproduced by importing poly and evaluate from the root-interval checker and evaluating each CSV vector at z=1/(1+y) for the four listed rational y values.

Reproduction (Linux, GMP, assertions enabled):
    g++ -O3 -march=native -std=c++17 planar-r4-agent1.cpp -lgmpxx -lgmp -o planar-r4
    ./planar-r4 8 49
    python3 planar-r4-orbits-agent1.py 59
    g++ -O3 -march=native -std=c++17 planar-r4-full-agent1.cpp -lgmpxx -lgmp -o planar-r4-full
    ./planar-r4-full 50 59
    python3 planar-r4-full-orbits-agent1.py 59
    python3 planar-r4-witness-replay-agent1.py planar-r4-witnesses-agent1.csv

For parallel execution, split each M into disjoint intervals of the minimum equatorial weight a; e.g. ./planar-r4 M M 0 0, ..., ./planar-r4 M M 8 floor(M/3). Sum counts at each M and compare with the appropriate Python output. Compile without -march=native for the scalar portable path. No Lean certificate for this exhaustive computation; exact arithmetic and independent orbit counts are the evidence, not independent author review.
