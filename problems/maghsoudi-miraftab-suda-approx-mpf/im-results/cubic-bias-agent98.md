# Cubic bias dependence for approximate MPF in varying sparse and regular regimes

Agent 98, 2026-12-14, issue #5336. Author-level companion. This strengthens the all-density theorem of Agent32 (blob d24e8e3670caf3c6e759e5239c521c2a4e4003d5), using Agent146's high-neighbor compression and the retained-witness-row theorem of Agent98 (blob 255879985b234f788d487c9eff3063c543326f0c). No new original-problem count; independent review and external priority remain open.

## 1. Statements

Let d(G) be the minimum ordered Hamming discrepancy, including diagonal entries, between the adjacency matrix of a labeled simple undirected graph G and the ordinary integer product BC of two arbitrary symmetric loopless Boolean matrices. Excess multiplicities and noncommuting factors are permitted.

For k>=1 set q=2^(-k), K=k+16, and

    tau=q/(256K), r=q/64, gamma=1/16,
    delta=q*tau^2/4=q^3/(2^18 K^2),
    L=512K/q,
    C(n,k)=6n+2Ln log2(n+1)+3.

The graph has independent unordered-edge bits with arbitrary probabilities p_ij in [q,1-q].

**Theorem A (finite uniform bound).** For n>=16,

    Pr[d(G)<=delta*n^2]
    <= 4^n exp(-delta*n^2/4) + 3*2^(C(n,k)-q^2*n^2/512).

In particular, for fixed k and sufficiently large n, the probability is <=exp(-delta*n^2/16). This improves the old all-bias discrepancy coefficient 2^(-32)q^9 to 2^(-18)q^3/(k+16)^2 and its tail rate as well. Unlike the near-half theorem n^2/2000, this is valid at arbitrarily small q and for inhomogeneous biases.

The same exponential bound holds for sequences k=k(n) provided

    q^3*n / (K^2+K log2(n+1)) -> infinity.        (A)

Thus, for any fixed a<1/3 and min(p_ij,1-p_ij)>=n^(-a), the result applies by taking q a dyadic lower bound within a factor two. It gives d(G)=Omega(n^2*q^3/K^2) with probability tending to one at the stated exponential rate; this is a superlinear lower bound throughout these power-density regimes.

**Corollary B (fixed-size and regular ensembles).** For an admissible m-edge uniform graph, take p=m/binom(n,2) in [q,1-q]. Under (A) the lower-tail probability is <=exp(-delta*n^2/32) eventually. For the uniform simple d-regular graph, nd even and d/(n-1) in [q,1-q], the same bound holds under

    q^3*n / (K^2 log2(n+1)) -> infinity.         (B)

This includes all fixed densities and the power-density regimes above. The regular transfer uses a short balancing proof giving a uniform conditioning cost no worse than (N+1)n^n, N=binom(n,2); no asymptotic enumeration or degree-repair error bound is required.

## 2. Affine-image domination (A32, reconstructed)

For a set D in F_2^N that is a downset under support inclusion, and an affine map f:F_2^N->F_2^N (possibly singular), the product measure of f(D), when all marginals lie in [q,1-q], is at most the iid Bernoulli(q) measure of D.

To see this first use iid q<=1/2. For S in the cube, let h_S(t) be the dimension over F_2 of the restrictions to S of Boolean polynomials of degree <=t. There are at most h_S(t) points of S of weight <=t: take the corresponding squarefree support monomials and evaluate on those points, ordered by increasing weight with the same tie order. The matrix is triangular with diagonal one. For a downset D equality holds, since monomials not supported in D vanish on it. Affine substitution cannot raise Boolean polynomial degree, and pullback along f:D->f(D) is injective; hence h_{f(D)}(t)<=h_D(t). Thus the cumulative weight counts for f(D) are at most those for D. Summation by parts against the decreasing weights (q/(1-q))^j proves the iid measure inequality. For independent inhomogeneous p_i in [q,1-q] with q<1/2, write each bit as Y_i xor Z_i, with Y iid Bernoulli(q) and independent Z_i Bernoulli((p_i-q)/(1-2q)); condition on Z, translating the affine map. At q=1/2 there is no inhomogeneous case.

Consequences: an affine space of dimension at most d in the N-cube has measure at most (1-q)^(N-d)<=2^(-q(N-d)); and for a downset of vectors with at most E simultaneous 11 patterns on M disjoint coordinate pairs, any affine image has measure at most Pr[Bin(M,q^2)<=E]. Inputs with fewer than N free coordinates can be padded by zero coordinates, preserving the downset. The proof does not presume factor bits independently random.

For a fixed selection of one ordered orientation of each unordered target pair, a product with at most delta*n^2 integer errors agrees in parity except on a mask of at most delta*n^2 chosen positions. Such masks number at most 2^(J*n^2), where J=H(2delta)/2, by the binomial generating-function bound and N<=n^2/2. Use a union bound over masks; the affine lemma applies to every translated image. This is a necessary parity condition, not an assertion that parity correctness suffices for integer correctness.

## 3. Parameters and rectangle property

Write h=q/128, b=2delta/tau=q^2/(512K). With H the binary entropy,

    H(tau)<=h, b<q^2/8192, J<q^2/65536, delta<q^2/2^20.

Indeed H(s)<=s(log2(1/s)+2). Since log2 K<=K and K=k+16,

    H(tau)<=tau*(k+10+log2 K)<=2K*tau=h;
    J<=delta*(19+3k+2log2 K)<=5K*delta
      =5*q^3/(2^18 K)<=5*q^2/(2^19*17)<q^2/65536.

The other two bounds use q<=1/2, K>=17.

Require every ordered rectangle X times Y with |X|,|Y|>=tau*n to have at least q|X||Y|/2 zeros. For a fixed rectangle area A, the independent unordered edge indicators of zeros carry weights at most two, and deterministic diagonal zeros only help. Divide the weighted sum by two and write it as a sum of independent [0,1] variables (including the deterministic contributions); its mean is >=q A/2. The standard multiplicative Chernoff lower tail at half the mean is <=exp(-mean/8), hence rectangle failure is <=exp(-q A/16). A union bound over at most 4^n rectangles yields

    Pr[rectangle failure]<=4^n exp(-q*tau^2*n^2/16)
                          =4^n exp(-delta*n^2/4).

The multiplicative bound (rather than additive Hoeffding) retains the improved bias exponent in the tail. For completeness, for independent Y_j in [0,1], E exp(-sY_j)<=1+(e^(-s)-1)E Y_j by convexity, so Markov gives the usual half-mean bound <=exp(-mu/8).

## 4. Balanced high-degree classes: affine free blocks

Assume the rectangle property and an approximate pair B,C. No vertex has both degrees >=tau*n, since its mixed-neighborhood rectangle would have >=q*tau^2*n^2/2=2delta*n^2 zero target positions with positive product. Partition into X (high B), Y (high C), Z (neither), with normalized sizes x,y,z.

For a good B-product row i with <=tau*n/2 errors, the C-neighborhoods of its B-neighbors in Y after deletion of its error set are pairwise disjoint and each has size >=tau*n/2. So there are at most L=2/tau high-C neighbors. There are fewer than b*n bad rows by the total error budget. Encode the bad row set (<=n bits), their arbitrary B-incidences to Y (<=b*y*n^2 bits), and for each good row a padded list of at most L indices (<=L log2(n+1) bits, sentinel allowed). This determines B-edges incident to Y. Remaining B-edges incident to Z can be encoded in H(tau)*z*n^2 bits, since each Z row has degree below tau*n. Transpose the product and exchange factors for the analogous C encoding incident to X and Z. The partition costs <=2n bits. Thus both exceptional-edge descriptions together cost at most

    [2h*z+b(x+y)]*n^2+4n+2Ln log2(n+1)

bits. Only B[X] and C[Y] remain free. Their variable blocks have disjoint support and their cross product is zero, so, after fixing the descriptions, the product modulo two is affine in these free bits. Its upper-triangular image has dimension <=(x^2+y^2)n^2/2. Apply the affine measure bound and the target correction masks. The negative exponent in bits is at least q times the codimension, with N=n^2/2-n/2.

If max(x,y)<=1-r, the total leading exponent after paying the masks is

    Phi=2h*z+b(x+y)+J-(q/2)(1-x^2-y^2).

This is convex on x,y>=0, x+y<=1, x,y<=1-r. It suffices to check (0,0), (1-r,0), (0,1-r), (1-r,r), (r,1-r). At (0,0) Phi<=-q/4. At either other type the negative term has magnitude >=q*r/2=q^2/128, and the positive cost is at most

    2h*r+b+J <= q^2*(2/(128*64)+1/8192+1/65536).

The strict margin is >q^2/256. Including the lower-order description and codimension terms gives probability <=2^(C(n,k)-q^2*n^2/256).

If max(x,y)>1-r, transpose as necessary so y>1-r. Now x+z<r, and the B[X] bits cost at most x^2*n^2/2<=h*x*n^2 (since r/2=h). The same B-only description, including the partition and possible exchange, encodes all possible B using at most S*n^2+C_0 bits with

    S=h*r+b<=q^2/4096,
    C_0=3n+Ln log2(n+1)+1.

Fix B for the following two branches.

## 5. Large packing: biased downset constraints

Greedily choose a deterministic maximal packing of distinct rows i with disjoint unordered endpoint pairs {a,b} of B-neighbors. Rows may coincide with endpoints of other triples. If its size is >=t=ceil(n/16), retain t. Let J0 be the complement of the 2t endpoints. For each chosen pair and j in J0, the C bits C(a,j),C(b,j) are disjoint unordered-bit pairs and a simultaneous 11 forces an integer-product error at the corresponding distinct selected row/column. All these pairs are disjoint because each endpoint belongs to exactly one chosen pair and J0 excludes them. Hence C lies in a downset with at most delta*n^2 simultaneous 11 patterns on M=t(n-2t) disjoint pairs. For n>=16, t<=n/8 and M>=n^2/32.

The target upper-triangular parity vector is a linear function of C, so by affine-downset domination and every error shift, its probability is bounded by the iid q downset measure. The mean of Bin(M,q^2) is >=q^2*n^2/32, and delta<q^2/64, so Chernoff at half the mean bounds this by exp(-q^2*n^2/256)<=2^(-q^2*n^2/256). Multiply by the B-description and mask counts. The margin is

    1/256 - 1/4096 - 1/65536 >1/512.

Thus this branch costs at most 2^(C(n,k)-q^2*n^2/512). Only endpoint-to-outside constraints are used here; the exact four-bit block polynomial can strengthen constants but is not needed for the bias power.

## 6. Small packing: put the core bits INSIDE the affine map

If the maximal packing has m<ceil(n/16), m<n/16. Use the retained-row partition from the first A98 theorem: T=all 2m endpoints, R=chosen rows not in T (size a<=m), G0=V\(T union R) (size g=n-2m-a). Each row in G0 has at most one B-neighbor outside T. Its residual neighbor is either absent, its matching mate in U inside G0, or a center in R of a leaf in L0. Write u=|U|, l=|L0|, c=number of distinct centers<=min(l,a). This classification follows directly from maximality and symmetry.

Choose the same orientations as in the retained-row proof; we reproduce the exact bit count. For pairs with an isolated G0 endpoint, orient from it (no residual variable). Matched U--U pairs split into u^2/4 orbits under the mate involution; on a two-element orbit use (i,j) and (f(j),f(i)), whose residual C bit is shared. On U--R pairs choose the U row, and on leaf--U choose the leaf row: all their residual variables belong to the same U--R C-edge pool, at most u*a. Leaf--leaf and leaf--R pairs use at most c*l and c*a residual bits respectively. Allow arbitrary R--R target bits, at most a^2/2. The product at each chosen row is the core contribution plus its one residual bit or zero. The core contribution is linear in C bits incident to T, of which there are at most e*n-e^2/2, e=2m. Also allow arbitrary target bits incident to T, another e*n-e^2/2. Crucially, do NOT enumerate these C-core bits outside the probability estimate: include them as variables of one affine map, together with the residual and free target bits. Any actual product agrees with some point in this affine space outside the parity mask. Its dimension is at most

    2e*n-e^2+u^2/4+u*a+c*l+c*a+a^2/2.

Because u+l<=g and g>=4a (n>16m), u*a+c*l<=g*a and u^2+4c*a<=u*g+c*g<=g^2. The dimension is at most 2e*n-e^2+g^2/4+a*g+a^2/2. For fixed e this increases in a, so use a<=m and e=2m, obtaining n^2/4+(7/2)mn-(17/4)m^2 <= (463/1024)n^2 at m<=n/16.

The affine space therefore has codimension >=(49/1024)n^2-n/2 in the target cube. Apply domination and pay only S and J, not a separate enumeration of the C-core bits. The margin in bits is

    (49/1024)q - S - J > q/32 >= q^2/512.

This proves the same branch bound after including C_0 and the O(n) codimension adjustment. The improvement in the density power uses both the high-neighbor descriptions and this full affine-space accounting: enumerating the C-core bits would consume an unweighted quadratic entropy cost and force gamma to shrink with q.

## 7. Uniform tail and growing k

The three structural branches and the rectangle failure yield Theorem A. Every lower-order term is bounded by C(n,k)=6n+2Ln log2(n+1)+3: the balanced encoding has 4n+2Ln log2(n+1) plus a codimension adjustment <=n/4, while the unbalanced encoding uses C_0 and at most n/4. These counts apply even if L>n, when padded lists simply overcount. No parameter-dependent asymptotic notation is needed for the displayed finite bound.

Under (A), delta*n^2/n tends to infinity and C(n,k)/(q^2*n^2) tends to zero, since L=512K/q. Consequently for all sufficiently large n along any such sequence,

    4^n exp(-delta*n^2/4) <= exp(-delta*n^2/8),
    3*2^(C(n,k)-q^2*n^2/512)
       <=3 exp(-q^2*n^2/2048) <=3 exp(-delta*n^2/8).

The last uses delta<q^2/2^20 and ln2>=1/2. Since delta*n^2 tends to infinity the sum is <=exp(-delta*n^2/16). Choosing the largest dyadic q<=the minimum of all biases and their complements preserves it within a factor two. The result is a lower bound, not a claim of sharpness as q vanishes.

## 8. Exact conditioning by degree balancing (new application)

Let M(d_1,...,d_n) count labeled simple graphs with a specified degree vector. If d_u=a>=b+2=d_v+2, then changing the two degrees to a-1,b+1 cannot decrease M.

Proof: fix the graph induced on all vertices other than u,v and the presence/absence h0 of uv. For each other vertex w the required number s_w of edges from w to {u,v} is determined by its fixed degree and this induced graph. If any s_w is outside {0,1,2}, no completions exist. Otherwise let c0=h0+#{w:s_w=2} and j=#{w:s_w=1}. The remaining choices assign each of the j single-incidence vertices to u or v, giving exactly binom(j,x) completions with x=a-c0, y=b-c0, x+y=j (zero if infeasible). For a configuration with positive count, x>=y+2, so the balanced degrees give binom(j,x-1)>=binom(j,x), by the ratio x/(y+1)>=1. Configurations with zero old count cannot violate the inequality. Sum over the fixed configurations. Each balancing step strictly decreases the sum of squared degrees by 2(a-b-1)>=2. If the total degree sum is nd, repeated steps reach the vector (d,...,d), proving its count is at least the count for any degree vector of that sum. This also proves regular existence from any graph with the prescribed total edge count when nd is even and 0<=d<n. More generally the vectors with degrees differing by at most one maximize for every fixed total; their counts agree by relabeling.

There are at most n^n possible degree vectors (each component 0,...,n-1). Thus in the uniform m=nd/2-edge ensemble the probability of exact d-regularity is at least n^(-n). For G(n,p) at p=m/N, m is a binomial mode so the probability of exactly m edges is >=1/(N+1); conditional on m edges the law is uniform. Hence

    Pr_{G(n,d/(n-1))}[all degrees=d] >= 1/((N+1)n^n).

Dividing Theorem A's asymptotic tail by N+1 proves the fixed-size corollary; dividing by (N+1)n^n proves the regular corollary under (B), because delta*n^2/(n log2(n+1)) tends to infinity. Condition (B) implies (A). All of these arguments are elementary and uniform, including near-complete graphs (via the bias q). The balancing fact itself may be classical; no priority claim for it is made. Its use avoids the previous repair-based subexponential conditioning estimate, which was inadequate for a vanishing delta without additional quantitative control.

## 9. Evidence and limits

The linked first A98 proof contains the general retained-core Lean inequality. New [Lean scalar checks](../sims/MPFAllBias98.lean) pass Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true: ten named reports, including the natural-number ratio implication and square-potential decrease for balancing, and eight axiom-free coefficient comparisons. Only propext and Quot.sound occur. The affine-image, graph-coding, combinatorial binomial identity and probability arguments above are analytic, not claimed end-to-end formalized.

The exact [Python diagnostic](../sims/check_mpf_all_bias98.py) independently verifies the degree-vector balancing count in all labeled simple graphs through order six, including all admissible fixed-edge counts with integer average (44,648 balancing transfers, all PASS); it also checks the symbolic rational coefficient margins and literal small-branch dimension. The general proof is not based on finite tests. Efficient deterministic hard-graph construction, sharp bias exponents and the optimal near-half coefficient remain open. No original-problem count is changed.
