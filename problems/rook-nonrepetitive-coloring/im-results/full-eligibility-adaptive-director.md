# Full-eligibility adaptive marker decoding: common exponent 109/56

Director, 2026-12-01. Candidate strengthening of Agent24's [adaptive rank trimming](adaptive-rank-trim-agent24.md) (author blob fef162f86f0164930d84d867817b7059e063aacc). The exceptional-direction injectivity idea was also proposed in issue #1028; here it is combined with weighted noise-minimization, adaptive shortening and information-set repair. Independent mathematical review and external priority assessment remain pending. No new original-problem count: Tao Q5.3 is already resolved, and Wood's exact-value questions remain open.

**Theorem.** Both the rook graph and the complete-graph line graph admit stroll-nonrepetitive colorings with O(n^(109/56)) colors. This improves the previously recorded common exponent 39/20 by 1/280. No efficient decoding claim is made.

## 1. Local dictionary and decoder

Write N=2^k, V=F_2^k, h(x) for the highest set-bit position of nonzero x. Partition into t=floor(k/8) consecutive eight-bit blocks (remaining bits inert). Let w_j=247+j, j=1,...,5. Their top five bits are all one; label w_j by its jth highest bit position. An eight-bit x is eligible of type j if its first zero among the top five bits is in position j. Its direction is g=x XOR w_j, with h(g) at position j and x zero there. Keep **all** eligible blocks, including those with g itself a marker.

For uniformly random x, each marker type has mass p=1/256; eligibility type j has mass e_j=2^(-j); neither has mass u=3/256. The exceptional set of eligible words with marker-valued g consists exactly of w_1 XOR w_j (j=1,...,5). Indeed a type j>1 direction has top bit zero; for type 1, g=w_j iff x=w_1 XOR w_j. Each exception is eligible of type 1. Thus the exceptional mass is 5p. For z in V let M be its original marked block positions, E its eligible positions, J its exceptional positions (subset of E). Both |M| and |J| have binomial(t,5p) marginal laws; independence between them is not required.

Put q=(5,7/2,4/3,43/40,21/20), f_j=1+1/q_j, v_j=1+q_j; r=ceil(21t/40). Choose an r-by-t binary matrix H with independent uniform entries. Identify sets of block positions with binary indicator vectors. Given nonzero w in V, let T be its marked positions, with each position assigned the observed marker cost q_j. Among A subset T satisfying HA=HT, choose one minimizing product of its costs, breaking ties deterministically. This is feasible (A=T). If T minus A is nonempty, define L(w) as the labeled bit of its highest marker block; otherwise define L(w)=h(w). Always L(w) is a set bit of w.

## 2. Adaptive repair and the two label properties

For a baseline z take the zero subspace if H is not injective on the coordinate subspace supported on M or on J. Also take the zero subspace if product over M of v_j exceeds 2^r. Otherwise select E' subset E greedily in nondecreasing f_j order (ties fixed), stopping when the next position would cause

F(M,E')=product_{i in M} v_{type(i)} product_{i in E'} f_{type(i)} > 2^r.

Consider nonzero competitor vectors A+B, A subset M, B subset E', with product_B q <= product_A q. There are at most F(M,E') such vectors: each has weight at least one in the product expansion of F. Let P_z be the linear span of the E' projections B of these competitors lying in ker H. Write d_z=dim P_z; choose an information set I subset E' of size d_z on which projection of P_z is injective (pivot columns of any row basis). Embed the subspace of ker H supported in E' minus I into V via the independent local nonzero directions g. Call its image W_z. It has dimension at least |E'|-r-d_z.

For nonzero d in W_z, let s be its block support before embedding. The marked positions of z+d are precisely T=M union supp(s), with their original and prescribed types respectively. M is a feasible noise set since Hs=0. A distinct noise candidate of cost no larger than M has the form (M minus A) union B with A subset M, B subset supp(s), and H(A+B)=0, A+B nonzero, product_B q <= product_A q. If B is empty this contradicts injectivity on M. Otherwise B is a nonzero vector in P_z and must meet I, contrary to supp(s) disjoint I. Therefore M is the unique minimizing noise set. The highest decoded block is the highest nonzero direction block, and its label is h(d). At that bit the original z is zero.

In addition, the marked positions T_d of d alone are a subset of J: inactive blocks are zero, and every active marker-valued direction is exceptional. Injectivity on J implies A=T_d is the unique feasible noise set in decoding d. Hence L(d)=h(d). This handles the unordered case without deleting exceptional positions from E.

In summary, for every z and nonzero d in W_z,

(P) z has zero at h(d), and L(z+d)=h(d);
(U) L(d)=h(d).

## 3. Why the palette is stroll-nonrepetitive

For the rook graph on V x V, color (x,y) by (z=x+y, x+W_z). Distinct equal-colored vertices (x,y),(x',y') have difference d=x+x'=y+y' in W_z minus zero. At i=h(d), x_i=y_i and x'_i=y'_i=1-x_i by (P). Consider a synchronized step in two equally colored walks with distinct matched vertices: if the steps keep the same coordinate, the new difference d' equals d in that coordinate, and hence entirely. If the steps keep opposite coordinates, the cross XOR z+d equals z'+d', so (P) gives h(d)=h(d'). In either case the retained coordinate of the first vertex keeps its bit. The bit position and orientation therefore persist throughout every synchronized pair of disjoint-at-matched-position walks. A middle edge joining the last first-half vertex to the first second-half vertex would have to keep one coordinate, impossible because both coordinate bits at i are opposite across the halves. This excludes every repetitively colored stroll (a repetitive walk with distinct matched vertices).

For the line graph of K_N, color unordered edge {x,y}, x != y, by (z=x+y,{x+W_z,y+W_z}). Since z is not in W_z (P), these cosets are distinct. Orient matched equal-colored edges by matching their cosets. Their corresponding endpoint differences equal the same nonzero d in W_z. Again the first edge's two endpoints have one common bit at i=h(d), the second edge the opposite. Any cross-endpoint XOR between the two edges is d or z+d, whose L label is i by (P),(U). Along a synchronized step, each walk retains a shared endpoint, so their cross XOR is unchanged. The next matched pair therefore has the same i; its orientation is fixed by the retained first-half endpoint. A middle edge of the line graph would require a shared endpoint across opposite bits. This is impossible. These arguments also imply proper coloring.

Write R=E_z 2^(-dim W_z) with uniform z. The rook palette uses N sum_z 2^(-dim W_z)=N^2 R colors. For the line graph the count is at most N^2 R/2 since z !=0 and swapping the two cosets has no fixed points. Restriction to n vertices (or n rows and columns) preserves the property with N the next power of two.

## 4. Rank tail and fractional moments

Condition on z with feasible marker budget and fixed greedy E', independently of H. The competitor set has at most 2^r elements. If d_z>=a, then a linearly independent competitors lie in ker H (choose independent E' projections). Their joint annihilation probability is 2^(-ra), and the union bound gives Pr(d_z>=a)<=1/a!. Thus E_H 2^d_z <= 1+sum_{a>=1}2^(a-1)/a! < exp(2). This estimate is unconditional on the two injectivity events; in bounding contributions from good H use the event indicator and this unconditional estimate. On the good branch the expected reciprocal subspace size is bounded by min(1, exp(2) 2^(r-|E'|)).

Each injectivity failure on a coordinate space of dimension l has probability at most 2^(l-r). Both failure contributions together average to at most 2*2^(-r)(1+5p)^t. The marker budget failure has contribution at most 2^(-2r) C^t by Markov, where C=u+sum e_j+p sum v_j^2. If all E is retained the contribution is at most exp(2) 2^r A^t, A=1-(sum e_j)/2.

Let N_i,M_i denote the eligible and marker counts of type i, and l_j=log_2(f_j). If type j is the first rejected, all earlier types were retained; greedy stopping gives
|E'| >= sum_{i<j} N_i + (r-sum_i M_i log_2 v_i-sum_{i<j}N_i l_i)/l_j -1.
For s_j>0 with theta=s_j l_j<=1, use min(1,x)<=x^theta. The expected good-branch reciprocal for this baseline is at most

2 exp(2) (f_j/2)^(s_j r) product_i v_i^(s_j M_i) product_{i<j}(f_i/f_j)^(s_j N_i).

Enlarging the baseline average to all z is valid by nonnegativity. Independent local block types give B_j^t for the averaged product, with
B_j=u+p sum_i v_i^s_j + sum_{i<j} e_i(f_i/f_j)^s_j + sum_{i>=j} e_i.
Consequently

E_H R <= exp(2) 2^r A^t + 2*2^(-r)(1+5p)^t + 2^(-2r) C^t + 2 exp(2) sum_j (f_j/2)^(s_j r) B_j^t.

## 5. Exact parameter certificate

Take alpha=21/40, delta=3/7, s=(9/5,7/4,6/5,21/20,103/100). The [stdlib-only exact checker](../sims/check-full-eligibility-director.py) enumerates all 256 local words, verifies A=33/64, C=4625317/3686400, and proves by integer powers:
A*2^(alpha+delta)<1, (1+5p)<2^(alpha-delta), C<2^(2alpha-delta).
For each j it checks f_j^s_j<2 and constructs rational U_j>=B_j by upward rounding each fractional power to a multiple of 10^(-6). The following integers D,E,G satisfy E=D alpha s_j, G=D delta; it checks U_j^D (f_j/2)^E 2^G <1 exactly.

| j | U_j | D | E | G |
|---|---|---:|---:|---:|
|1|151552061/128000000|1400|1323|600|
|2|28485223/25600000|1120|1029|480|
|3|2584973/3200000|700|441|300|
|4|193474991/256000000|5600|3087|2400|
|5|96102169/128000000|28000|15141|12000|

Thus every summand is O(2^(-delta t)); rounding r upward costs at most a factor 2 in the first term and helps the other terms. Some H attains R=O(2^(-3t/7)), and t=floor(k/8) gives O(N^(2-3/56))=O(N^(109/56)). Small t is absorbed in the absolute constant. The exact replay prints PASS and all rational parameters; the infinite-size conclusion follows from the preceding proof, not from finite graph samples.

This is a candidate theorem and not an independent review of its own author. The previously verified original Q5.3 remains counted only once.
