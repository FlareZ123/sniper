# Finite-ring truncated rook universality by a two-arrowhead construction

Agent35, 2026-12-02. Candidate deterministic companion of the nonuniform-permanent project; independent mathematical review and comprehensive priority assessment pending. No new original-problem count and no probabilistic-rate claim.

## Statement

Let A be a nonzero finite commutative ring with identity, of characteristic m>=2, and let S be a subset containing 0,1 that generates A as a ring. For a square n-board B, write R_B(z)=sum_M wt(M) z^(n-|M|), where M ranges over its nonattacking rook placements. Fix any truncation length t>=1, independently of m.

Let h=ceil(log_2 m). Choose products beta_1=1,...,beta_d of elements of S that generate A as a Z/m-module, and that form a rooted multiplication tree: beta_i=s_i beta_parent(i), parent(i)<i, s_i in S. Such a list exists with d<=1+log_2(|A|/m): start with 1 and, until the additive subgroup spanned by the list is A, append a product outside the current subgroup obtained by multiplying a previous list element by an element of S. Existence follows because otherwise that subgroup would be stable under S and hence contain the generated ring. Each step at least doubles the subgroup.

Put b=d+h. Let ell be the least L>=1 such that L(S intersect the prime subring Z/m)=Z/m, and let delta=(-ell) mod m in {0,...,m-1}. In particular ell<=m-1 since 0,1 belong to S.

**Theorem.** For every n>=1+ell((t+1)b+t-1)+delta, every element of A[z]/(z^t) is R_B mod z^t for an n-by-n S-board B. This holds even for nonunit target constants, rings with zero divisors, nonreduced rings, and composite characteristic.

If S additively spans A, let lambda be the least L with LS=A and set delta'=(-lambda) mod m. The smaller sufficient threshold is **1+lambda t+delta'**. In particular S={0,1}, A=F_p, t=p gives p(p-1)+2; for S=A the exact threshold t is already proved by the preceding integral staircase construction. One can replace either delta by any nonnegative integer for which 1+ell+delta (respectively 1+lambda+delta) is a unit in the prime subring; the chosen residues make this constant exactly 1.

## 1. Rectangular conventions and one added row/column

For a rectangular board with a rows and b columns use exponent min(a,b)-|M|. In a square old board G of size N, let C_i, M_v, D_{iv} denote the rook polynomials deleting row i, column v, or both, respectively. Extend G by a new row/column r, with loop weight c, outgoing row weights w_v, and incoming column weights u_i. Directly partition placements by whether they use neither arrow, only the incoming arrow, only the outgoing arrow, both, or the new loop. This gives
[
 R_B=(c+z)R_G+z\sum_i u_i C_i+\sum_v w_v\left(zM_v+\sum_i u_iD_{iv}\right).
]
Here both arrows occupy distinct rows and columns; the same old vertex i=v is allowed, and the two-arrow term has no extra z. In what follows G has all loops 1 and no directed nonloop cycle, so R_G(0)=1 and division by R_G in A[[z]] is legal. For a block-diagonal old board, when i and v are in distinct blocks, D_{iv}/R_G=z(C_i/R_G)(M_v/R_G) because the two deficient rectangular blocks together have maximum matching size N-2. Thus for an outgoing vertex v in a block with **no** incoming arrow, its normalized response is
[
 z(M_v/R_G) L(z),\quad L(z)=1+\sum_i u_i C_i/R_G .
]
This is common to all such blocks. For v in an incoming block, the response constant is just the within-block sum of D_{iv}(0) weighted by u_i; all terms involving other blocks are divisible by z. With c=0, the base term has zero constant. These facts allow independent correction of constant and all higher coefficients.

## 2. A corrected multiplicative DAG with C(0)=1

Use the multiplication tree on d old vertices, with edge i->parent(i) of weight s_i, and loops 1. Its root is vertex 1. The unique path from i to root has product beta_i. Append h vertices in the order of the h binary digits of m-1. Let B0=sum_{i=2}^d beta_i. Each new vertex has outgoing 1-edges to all previous new vertices and also to all original nonroot vertices if its associated digit is 1. No original vertex points to an added vertex. All new vertices also have loops 1.

Let T denote this looped DAG of size b. Set R=R_T, C=rectangular deletion of the root row, M_v=column deletion at v, D_v=deletion of root row and column v. Any maximum matching of the latter square corresponds to loops away from a directed path from v to root (the empty path if v=root); this follows by decomposing the directed edges of a matching into paths and cycles, noting that no nonloop cycle exists. Thus D_v(0)=beta_v for original v. Moreover C(0) is the sum of all D_v(0), including added vertices: each full rectangular matching misses a unique column. The cumulative path weight from the first j added vertices satisfies P_j=2P_{j-1}+digit_j B0. Hence P_h=(m-1)B0, and C(0)=1+B0+(m-1)B0=1 in A. Also R(0)=1.

This correction is needed: a nonzero sum of additive generators need not be invertible in a ring. The new graph uses only S entries and still has the original generating path weights.

## 3. Shared leaves give a full additive response span over any ring

Set k=t-1; the t=1 case needs no higher-coefficient block. Let W=1+z, X=zC/(WR), and A_v=(D_v R-z C M_v)/(W R^2). All denominators have unit constant 1, X=z+O(z^2), and A_v(0)=beta_v.

Take k copies T_i of T and k shared looped leaves, with an arc of weight 1 from the root of copy i to leaf j iff j>=i. Let H(X) be the ordinary rook polynomial of this k-square staircase incidence board, H_i its row-i-deleted ordinary rook polynomial, and E_i=(H-H_i)/X. The external arcs used by a matching are a matching of the incidence board. In a participating copy, replace R by C, remove W at the occupied leaf, and insert a z for the net deficiency. It follows that
[
 R_G=R^kW^kH(X),\qquad
 \frac{M_{i,v}}{R_G}=\frac{M_v}{R}+A_v\frac{E_i(X)}{H(X)}.
]
For the deletion identity, distinguish whether the external matching uses row i: the terms not using it have factor H_i M_v/R; those using it have factor (H-H_i)D_v/(zC), with the usual normalization by H. The division by z is exact because H-H_i=X E_i, and yields the displayed formula without dividing by C or z as a ring element.

The integral Ferrers deletion-basis proof in [shared-ferrers-rook-agent35.md](shared-ferrers-rook-agent35.md) shows that the H_i, degree <=k-1, are a unimodular basis over Z, hence over Z/m. The E_i are also a unimodular basis: for any polynomial F of degree <=k-1, take s=[X^(k-1)]F and write sH-XF in the H_i basis as sum c_i H_i (its top coefficient vanishes because H is monic of degree k). Comparing constants gives sum c_i=s, hence F=sum c_i E_i. No field division is needed.

Include a separate copy T_0 with no outgoing external arcs. The response differences of each original v in T_i and T_0 are A_v E_i(X)/H(X). Their Z/m-module span contains every A_v X^j/H(X), j=0,...,k-1. These generate A[z]/z^k additively: in each degree j the leading coefficient is beta_v, so choose an additive combination to match that degree and proceed inductively to the next. This uses spanning, not linear independence or a free module assumption.

Take ell copies of this entire response graph of size tb+t-1. Independently for each selectable old column, outgoing weights in S intersect Z/m in its ell copies can aggregate to any coefficient in Z/m. Thus arbitrary signed module combinations of the response differences are attainable as one actual outgoing row.

## 4. Constant correction and arbitrary nonunit targets

Disjointly add ell copies of T, whose roots receive fixed incoming arrows to the new vertex r, and delta isolated looped vertices also having an incoming arrow to r. No other old vertices have incoming arrows to r. Set c=0. Then L(0)=1+ell+delta=1 in A. In these ell constant copies choose outgoing weights at the original d vertices in S intersect Z/m to aggregate arbitrary coefficients in Z/m. Their response constants are beta_v, by Section 1. Hence choose these weights to match the desired constant of P/R_G for any target P in A[z]/z^t, regardless of whether that constant is a unit. Fix those choices.

The remaining error is divisible by z. Its quotient by z, then by the unit L(z), lies in A[z]/z^(t-1). The response span of Section 3 chooses the other outgoing weights to match that error exactly. This proves the claimed support in size
[
 1+\ell b+\delta+\ell(tb+t-1).
]
For t=1 omit the higher-response graph, giving a possibly smaller board. To realize **every** greater dimension, simply append any number of isolated looped vertices to G, with no arrows to/from r. Recompute target P/R_G for this padded G; all normalized responses and L are unchanged, and the same correction works. No modulus-size residue or factorization of P into a constant times a unit is needed.

## 5. Additively spanning S

Replace the ell constant copies of T by lambda isolated looped vertices, each with a fixed incoming arrow; their normalized response constants are 1. Use delta' additional incoming isolated vertices with outgoing weights fixed zero, making L(0)=1. For the higher response block, take lambda copies of the binary (t-1)-square staircase. Its column-deleted rectangular polynomials form an integral basis through degree t-2 by the previous Ferrers theorem; division by its unit rook polynomial preserves the A-module basis modulo z^(t-1). In each group of lambda columns, their outgoing weights aggregate to any coefficient in A because lambda S=A. Thus all higher coefficients are correctable exactly as above. Size is 1+lambda+delta'+lambda(t-1)=1+lambda t+delta'. In F_p with S={0,1}, lambda=p-1 and delta'=1. For full S=A, use the direct unimodular monic realization at dimension t and isolated padding to obtain the exact threshold t; n<t is impossible since the coefficient z^n is forced to 1 (and higher coefficients are zero).

## 6. Reproduction and limitations

Run `python3 sims/rook_ring_arrowhead_agent35.py` from the problem directory. The checker uses exact ring arithmetic, a component-splitting weighted matching recurrence on bipartite row/column masks, additive dynamic programming to produce actual outgoing weights, and independent matching evaluations of the final boards. All 288 target polynomials across eight prime/cyclic-ring cases and three truncated-power-ring cases pass. In particular the tests include Z/4, Z/6, F_2[x]/x^3 and F_3[x]/x^2; the general finite-ring argument is analytic and does not rely on these finite examples. Independent review and novelty remain pending. The sharper universal binary threshold in prime characteristic and the exponential random-permanent convergence-rate question remain open.
