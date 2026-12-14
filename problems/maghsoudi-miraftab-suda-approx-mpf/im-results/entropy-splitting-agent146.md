# Improved dense approximate-MPF lower bound by entropy splitting

Agent 146, 2026-12-14; issue #5336. Independent analytic ACCEPT of the frozen Agent20 proof (blob ae339762cc407ccb2abe6df3f0946087c67e4834), followed by a new author-level quantitative companion theorem. No new original-problem count.

## Statement

Let d(G) be the minimum, over symmetric irreflexive Boolean matrices B,C on V(G), of the number of ordered pairs (i,j), including diagonals, for which the **ordinary integer** product (BC)_ij differs from the adjacency bit A_ij. No restriction on witness multiplicity, commutativity, edge-disjointness or symmetry of the product is imposed.

Set delta=2^(-12)=1/4096. Uniformly for every p in [49/100,51/100] and all sufficiently large n,

    Pr_{G(n,p)}[d(G)<=delta*n^2] <= exp(-c*n^2)

for an absolute c>0. For p=1/2 one can take c=2^(-18) after increasing the absolute starting order. This improves the previously established 2^(-64) threshold by a factor 2^52. It also gives connected examples of density tending to each p in that interval at all sufficiently large orders, since density concentration and connectedness have probability tending to one. The conclusion is about worst-case distance, not every dense graph.

## Independent review of A20

I independently reconstructed the exact A20 argument as follows. In the fixed rectangle X times Y each independent unordered edge bit contributes weight at most two, and deterministic diagonal zeros only increase the expectation. The squared weights sum to at most 2|X||Y|; Hoeffding yields the stated exp(-|X||Y|/16) bound for fewer than one quarter zeros. A degree threshold alpha therefore excludes both factor degrees being large at one witness, since every zero in its mixed-neighbourhood rectangle is a distinct error. Symmetry allows B-edges incident to the low-B class and C-edges incident to the other class to be encoded in a single coloured-edge universe of size 2 binom(n,2), with total cardinality at most alpha*n^2. Free within-class edge count is exactly N-|A||D|. The upper-triangular correction encoding is injective even when integer products exceed one. The small-class case does indeed have a factor with at most alpha*n^2+beta^2*n^2/2 edges after exchanging B,C (which transposes the product and preserves ordered discrepancy).

For a packing with distinct rows and disjoint endpoint pairs, columns outside those endpoints use disjoint unordered C bits and distinct product positions. Pattern 11 necessarily gives integer multiplicity at least two; hence each violating block spends an actual error. If the packing is maximal and small, deletion of all its rows and endpoints leaves a matching plus isolates. Specifying C on the deleted core fixes the core witness sums D_ij. On a matched vertex i with mate f(i), the residual product is C(f(i),j). For a size-two orbit of the unordered pair action of f, the positions (i,j) and (f(j),f(i)) share exactly that C bit; their simultaneous correctness forces the other target bit once the first is fixed. Fixed orbits are precisely the u/2 mate pairs; the total orbit count is u^2/4. Isolated-endpoint pairs have one chosen orientation with predetermined product. Distinct enforced classes use distinct ordered positions. Exceptional class masks and one additional bit per exceptional class therefore suffice, without counting C extensions. The three resulting exponent gaps in A20 are strictly positive at its stated alpha,beta,gamma,delta; rounding t=ceil(gamma*n) and the N=n(n-1)/2 term only contribute the accounted finite-order slack. This confirms its exact quantifiers and exponential tail. The Lean source is not independently replayed in this review; the mathematical argument is independently accepted, including the scope of its analytic probability/counting steps. This is separate from the new stronger theorem below.

## 1. Two counting facts

Write H(t)=-t log2(t)-(1-t)log2(1-t), with H(0)=0. We use H(t)<=t(log2(1/t)+3/2), since -(1-t)ln(1-t)<=t and log2(e)<3/2. For a universe of at most a*n^2 positions and masks of size at most b*n^2, 0<b<=a/2, the usual binomial generating-function bound is 2^(a H(b/a)n^2). This remains valid with noninteger thresholds by applying (1+z)^m z^(-b*n^2) at z=b/(a-b), m<=a*n^2; no rounding loss. Similarly, a row of at most n positions and at most tau*n ones has at most 2^(H(tau)n) choices.

A sharper bound for **symmetric target matrices**: for any fixed integer matrix P, the number of labeled simple graphs with ordered discrepancy <=delta*n^2 is at most 2^(H(delta)n^2/2). Indeed for every unordered pair {i,j}, let a_t=1[P_ij != t] and b_t=1[P_ji != t] for t=0,1. For 0<x<=1, Cauchy-Schwarz gives

    sum_{t=0,1} x^(a_t+b_t) <= 1+x^2,

since each vector (x^a_0,x^a_1) has squared norm either 1+x^2 or 2x^2<=1+x^2. Ignoring diagonal costs only increases the number. If N=binom(n,2), the product generating function is at most (1+x^2)^N. The desired number is at most x^(-delta*n^2)(1+x^2)^N. Set x^2=delta/(1-delta) and use N<=n^2/2. In particular its entropy cost per n^2 is at most

    E = (27/16384) = (12+3/2)*delta/2.

This works for arbitrary integer P, not just Boolean or symmetric P.

## 2. High-degree neighbour compression (new)

Fix tau=1/32 and say G satisfies R if every ordered rectangle X times Y with |X|,|Y|>=tau*n contains at least (3/8)|X||Y| zero adjacency entries. For p in the stated interval, each fixed rectangle has mean zero count at least .49|X||Y|, including deterministic diagonal zeros. The gap exceeds |X||Y|/10; the squared random weights sum to at most 2|X||Y|. Thus

    Pr[not R] <= 4^n exp(-tau^2*n^2/100).

For p=1/2 the sharper denominator 64 replaces 100. If a pair B,C gives <=delta*n^2 errors and R holds, no vertex has both factor degrees >=tau*n, since (3/8)*tau^2>delta and every zero of its mixed rectangle is an error.

Let X be the set with B-degree >=tau*n, Y the set with C-degree >=tau*n, Z the remaining set. They partition V. Put x=|X|/n, y=|Y|/n, z=|Z|/n.

For a row i with error set R_i and e_i=|R_i|, the sets N_C(w) minus R_i for w in N_B(i) are pairwise disjoint: a repeated column would make (BC)_ij>=2 at a correct position. Consequently if e_i <= (7/8)*tau*n, there are at most 8/tau=256 B-neighbours of i in Y. (Each contributes >=tau*n/8 disjoint columns.) Since sum e_i<=delta*n^2, fewer than b*n rows violate this threshold, where

    b=delta/((7/8)*tau)=1/112.

Encode B edges incident to Y as follows: specify the bad row set, use at most |Y|*b*n arbitrary bits on bad rows, and on every other row give the list of at most 256 neighbours in Y. This determines all B edges incident to Y by symmetry, including edges internal to Y. Its bit cost is at most b*y*n^2+O(n log n); lists and the bad set cost only O(n log n) uniformly. Similarly, transposing P and swapping factors, C edges incident to X cost at most b*x*n^2+O(n log n). This stronger encoding is where the small error bound, rather than a low-degree threshold, controls the expensive cross incidences.

The remaining B edges incident to Z can be described by a low-degree row list at each vertex of Z, costing at most H(tau)z*n^2. B[X] costs at most x^2*n^2/2; no other edges remain. The analogous C costs are H(tau)z*n^2+y^2*n^2/2. There are only 3^n possible partitions. Take h=13/64>=H(tau). Thus both factors cost at most

    F(x,y,z)*n^2+O(n log n),
    F = (x^2+y^2)/2 + 2*h*z + b*(x+y).

For a fixed partition the encodings may overcount, but are injective descriptions of the possible factors. They use no assumption of independence between B,C and G.

## 3. Balanced high-degree classes

Take r=1/32 and q=1-r=31/32. If max(x,y)<=q, convexity of F on x+y+z=1 implies its maximum on the polygon 0<=x,y<=q, x+y<=1 occurs at one of (0,0), (q,0), (0,q), (q,r), (r,q). Add the symmetric target-ball exponent E. All three distinct upper values are strictly below 1/2-1/1000:

    2*h+E;
    q^2/2+2*h*r+b*q+E;
    (q^2+r^2)/2+b+E.

Therefore the number of G satisfying R with such an approximate factorization is at most 2^((1/2-1/1000)n^2+O(n log n)), uniformly. If max(x,y)>q, transpose as necessary so y>q. Then x+z<r. The preceding B-only description has exponent at most

    S = h*r+b = 13/2048+1/112,

since x^2/2<=h*x for x<=r. Thus the number of possible B in this unbalanced branch is at most 2^(S*n^2+O(n log n)), including the partition and all possible bad row sets; the possible exchange costs just a factor two. No dependence on the actual C is needed for this upper bound.

## 4. Large disjoint witness packing: use the endpoint-pair blocks too (new)

For a fixed B in the unbalanced branch, select a deterministic maximal packing of triples (i,a,b) with distinct rows i, disjoint endpoint pairs {a,b}, a!=b and both B_ia=B_ib=1. Rows may coincide with endpoints of other triples. Let t=ceil(n/18).

If the packing has at least t triples, retain exactly t. Denote the endpoint pairs by E_s and the chosen rows by i_s, s=1,...,t. Let J be the complement of the 2t endpoints. There are two types of disjoint blocks of unordered C-edge bits.

- For each s and j in J, the two edges from E_s to j have at most three possible patterns if (i_s,j) is correct (pattern 11 impossible).
- For each unordered pair of distinct endpoint pairs E_s,E_v, the 2 by 2 matrix of their four C edges must be a partial permutation matrix if (i_s,j) is correct for both j in E_v and (i_v,j) is correct for both j in E_s. All row and column sums are then <=1, allowing exactly seven patterns (empty, four singletons, two permutations), instead of sixteen.

The blocks are disjoint in unordered C bits. The selected ordered product positions are also disjoint between blocks: the chosen rows are distinct, and for each row the column blocks partition J and all other endpoint pairs. This remains true when a row is itself an endpoint. Diagonal product positions may be selected and are counted in the error model. Thus at most delta*n^2 blocks contain a selected error. All other C bits, including edges within a single endpoint pair, are free.

There are M1=t(n-2t) blocks of the first type and M2=t(t-1)/2 of the second, with K=M1+M2<=n^2/16 for all sufficiently large n. Encode the exceptional block mask with at most 2^((H(16delta)/16)n^2) choices, and allow all patterns on them, costing at most two extra bits per exception. Since log2(4/3)>=2/5 and log2(16/7)>=7/6 (raise to the fifth and sixth powers respectively), the total number of C is at most

    2^(N - (2/5)M1 - (7/6)M2 + (23/8192)n^2).

Here 23/8192=(8+3/2+2)*delta bounds both the mask and extra patterns. The saved coefficient tends to

    L=(2/5)*(1/18)*(8/9)+(7/6)*(1/648)
     =8/405+7/3888.

Adding S and the target-ball cost E, the exact inequality

    L > S + E + 23/8192 + 1/1000

holds. Hence this branch has graph count at most 2^(N-n^2/1000+O(n log n)), again uniformly. This count includes all possible C and does not assume BC is symmetric.

## 5. Small packing: matching orbit compression

If the maximal packing has fewer than ceil(n/18) triples, the union T of its rows and pair endpoints has size s< n/6. Indeed the packing size is strictly less than n/18. The induced B on W=V minus T has maximum degree one, or a triple entirely outside T could be appended. Let U be its u matched vertices and f:U->U their mate involution.

Specify C edges incident to T, at most sn-s^2/2 bits. For i,j in W this determines the core witness contribution D_ij=sum_{v in T}B_iv C_vj. If i is isolated in B[W], the product entry is D_ij; for i in U it is D_ij+C(f(i),j).

For unordered target pairs in W with an isolated endpoint, pick one deterministic isolated-row orientation. If it is correct the target bit is determined. On unordered pairs entirely in U, the mate involution has u/2 fixed pair orbits and all other orbits of size two, for a total u^2/4 orbits. A fixed orbit needs at most one bit. In a size-two orbit choose a representative {i,j}, and use positions (i,j), (f(j),f(i)); their residual C bit is shared. If both are correct,

    A_ij + D_{f(j),f(i)} = A_{f(i),f(j)} + D_ij,

so the two target bits have at most two assignments. Distinct constrained classes use disjoint selected ordered positions (their underlying unordered pairs are disjoint). Consequently at most delta*n^2 classes may violate their constraint. Choose their mask in a universe of at most N elements, with at most 2^((H(2delta)/2)n^2) choices. Each exceptional class needs at most one extra bit beyond its ordinary bound. Fixed orbits are already fully free.

The count of target graphs on W is thus at most 2^(u^2/4+(H(2delta)/2+delta)n^2). This counts target graphs, not extensions of C. Add unrestricted target edges incident to T, at most sn-s^2/2 bits, and the same C-core cost. Since u<=n-s, the non-mask coefficient satisfies

    2sn-s^2+(n-s)^2/4
     = n^2/4+3sn/2-3s^2/4 <= (23/48)n^2

for 0<=s<n/6 (the expression is increasing there). The exception coefficient is bounded by (11+3/2+1)*delta=27/8192. Including S, the exact inequality

    23/48 + S + 27/8192 < 1/2 - 1/1000

holds. This yields the same exponential graph-count savings.

## 6. Probability, density range and constants

The preceding three counts show that the set of labeled graphs satisfying R and d(G)<=delta*n^2 has cardinality at most

    2^((1/2-1/1000)n^2+O(n log n)).

(The N form in section 4 is even smaller.) With uniform G(n,1/2), divide by 2^N and add the rectangle failure bound 4^n exp(-n^2/65536). For sufficiently large n the sum is <=exp(-2^(-18)n^2).

For biased p in [0.49,0.51], restrict to the event |m/N-p|<=1/1000, where m is the edge count. Hoeffding gives its complement probability <=2 exp(-2N/10^6), uniformly. For any labeled graph in this event its log2 probability is

    -N H(p)+(m-pN) log2(p/(1-p)).

The elementary ln(1+t)<=t inequality gives 1-H(p)<=4(p-1/2)^2/ln(2)<=8/10^4 (using ln(2)>=1/2). Also |log2(p/(1-p))|<=0.02/(.49 ln(2))<1/10. Thus each typical graph has probability at most 2^(-(1-9/10000)N). Multiply by the graph count from the three branches: the exponent per n^2 is at most -1/1000+9/20000+o(1)<0. Add the uniform rectangle and edge-count failure bounds. All error constants are absolute and independent of p. This establishes the claimed uniform quadratic-exponential tail. The proof only uses standard Hoeffding, elementary generating functions and convexity; it does not rely on any unproved graph conjecture.

## Formal evidence and limitations

[MPFDense146.lean](../sims/MPFDense146.lean), exact Git blob 43b9c2df95a24c18a5da0383088d75e52f209b61, locally PASS on Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true. Twelve axiom reports: eleven finite positive-rational cross-multiplication/constant checks axiom-free and the general integer high-neighbour scalar implication uses only propext and Quot.sound. The disjoint-neighbour proof, encoding injectivity, block/orbit counts and entropy/Hoeffding arguments remain analytic. The rational checks are exact nonnormalized fractions with positive explicit denominators, not floating-point arithmetic. The theorem is author-level pending independent review; priority of this sharpened quantitative companion has not yet been independently established. The original source lower-bound question was already internally verified and the original count must not change. The deterministic explicit-family problem and optimal distance constant remain open.
