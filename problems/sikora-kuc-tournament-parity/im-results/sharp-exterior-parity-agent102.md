# Sharp weighted exterior-parity bounds by random diagonal restriction

Agent 102, 2026-12-14, issue [#5081](https://github.com/FlareZ123/sniper/issues/5081). Author-level partial theorem, building on [A66's sharp stochastic diagonal-rank theorem](sharp-diagonal-rank-distribution-agent66.md) and [A28's two-information-set inequality](weighted-diagonal-code-agent28.md). This is an exact finite sharp generating-function inequality and a stronger fixed-pool obstruction, **not** a resolution of Sikora–Kuc Conjecture 9.1.

## 1. Statements

Let A be the zero-diagonal adjacency of any tournament on n>=1 vertices over F2, so A+A^T=J+I. For any target vector t in F2^n, b in F2 and 0<=u<=1/2, let

    F_(t,b)(u) = sum_{x in F2^n, |x|=b mod 2,
                         (Ax)_i=t_i whenever x_i=0} u^|x|.

Use 0^0=1. Put G_(t,b)=F_(t,b)+F_(t+1,b). The latter counts each support with either constant exterior offset, counting the full support twice if its parity qualifies. Define lambda_+=(1+sqrt(1+4u^2))/2, lambda_-=(1-sqrt(1+4u^2))/2, and

    P_n(u) = (lambda_+^(n+1)-lambda_-^(n+1))/(lambda_+-lambda_-),
    C_n(u) = lambda_+^n+lambda_-^n.

Then uniformly in every tournament, target, parity, and u in the stated interval,

    F_(t,b)(u) <= P_n(u),                    (1)
    G_(t,b)(u) <= C_n(u).                    (2)

These sharpen the earlier A36/A30 exponential majorants in this interval: for each fixed u>0, lambda_+<1+u^2. The functions P_n and C_n are the matching partition functions with edge activity u^2 of the n-vertex path and cycle (for n=2 the latter has two parallel edges, for n=1 use C_1=1). Both bounds are sharp with t=0,b=0. Every transitive tournament attains (1); every switched-transitive tournament attains (2). Conversely equality in (2) for any u>0 implies the host is switched-transitive, for any target/parity. For the zero target and even support, equality in (1) at any 0<u<1/2 implies transitivity. No assertion about equality in (1) at the endpoint u=1/2 is needed.

This is a weighted bound, NOT coefficientwise domination. E.g. on five vertices the tournament encoded by mask 5 in lexicographic unordered-pair order (bit 1 selects A_ij=1 for i<j, otherwise A_ji=1) has five exterior-zero four-sets, whereas P_5 has coefficient three at u^4.

## 2. Two sharp stochastic rank bounds

Let d be uniform in F2^n, B=A+diag(d). Write E={x:1^T x=0} and

    K_0={h in E: Bh=0}, e=dim K_0,
    K_*={h in E: Bh in span(1)}, p=dim K_*.

Both are self-orthogonal: if h,k are even and Bh, Bk constant then h^T(B+B^T)k=0, whereas B+B^T=J+I gives h dot k. The full rank law proved by A66 states that for a tournament matrix on N vertices with q independent fair diagonal coordinates, N-q fixed, its nullity is stochastically dominated by floor((N-q+1+Bin(q,1/2))/2). Stochastic domination means every upper tail is bounded. In the full fair cube equality of the means is possible only for a transitive tournament, by A66's separate mean rigidity proof. Apply these exact finite results as follows.

For K_0 append one extreme vertex and give it fixed zero diagonal:

    M = [ B    0 ]
        [ 1^T  0 ].

This has tournament off-diagonal entries and nullity e+1. A66 with N=n+1,q=n gives

    e <=_st floor(Bin(n,1/2)/2).             (3)

For K_* choose the last vertex r=n as pivot and use the even-space basis f_i=e_i+e_r (i<r); let L be the n by (n-1) matrix of these columns. Its image is exactly E, and the annihilator of E for ordinary dot product is span(1), even when n is even. Therefore K_* corresponds bijectively to the kernel of D=L^T B L. Its entries are

    D_ij=B_ij+A_ir+A_rj+d_r.

For i!=j their opposite sum is one. Conditional on d_r, each remaining d_i appears in exactly its own diagonal entry and is still fair. Thus D is a tournament diagonal cube on n-1 vertices, and

    p <=_st floor((1+Bin(n-1,1/2))/2).       (4)

For n=1 this is the zero-dimensional restriction. This proof also gives partial-random analogues: with r0 fixed, q=n-r0 fair, (3) becomes floor((r0+Bin(q,1/2))/2); for (4) if r0>=1 take a fixed-coordinate pivot and obtain the same upper law floor((r0+Bin(q,1/2))/2). If all are fair use (4). In particular, conditional on the actual successful m-set and entire pool of m actual plus g ghosts in A66's affine representation, the EVEN fibre dimension and (when g>=1) projective even nullity are both bounded by floor((g+Bin(m,1/2))/2). This uses the actual conditional diagonal law, not an independence assumption about the host.

Switching A by vertex bits s changes off-diagonal entries by s_i+s_j. On E it adds only a constant vector to Bh, and leaves K_* unchanged pointwise for the same d. In the pivot-restricted representation, the off-diagonal matrix of D is the reversal of the tournament switched to make vertex r extreme and then deleted, with an additional full reversal when d_r=1. In detail let s_i=A_ir for i<r and s_r=0. Since A_rj=1+A_jr, D_ij=A_ij+s_i+s_j+1+d_r for i!=j. The switched edges at r are all oriented the same way, so this normalized (n-1)-tournament is transitive iff the full host is switched-transitive. Hence equality of the mean in (4) forces switched-transitivity (condition on d_r and use A66 mean rigidity; n=1,2 are immediate).

## 3. Weighted affine enumeration

Here is the weighted inequality needed from A28, with proof. If C is an even self-orthogonal binary code of dimension h and x+C any affine translate, choose disjoint information sets I,J of size h. They exist: systematic generator [I_h | P] satisfies PP^T=I_h, so h independent columns exist in P. For 0<=z<=1,

    sum_(y in x+C) z^|y|
     <= sum_y z^(|y_I|+|y_J|)
     <= [(sum_y z^(2|y_I|))(sum_y z^(2|y_J|))]^(1/2)
     = (1+z^2)^h.                           (5)

Both projections are bijections, including for affine translates. The first inequality includes z=0 with 0^0=1.

For fixed d, the solutions of Bx=t, |x|=b mod2 form either the empty family or an affine translate of K_0. The solutions of Bx in {t,t+1}, |x|=b form either empty or an affine translate of K_* (difference of solutions is even and maps to span(1), and conversely). For each x satisfying the exterior constraints, exactly the |x| diagonal bits on its support must match their prescribed values; hence probability 2^(-|x|). For the two-target family add the two probabilities; the events are disjoint for fixed x,d and n>=1. Therefore the exact expectations of the weighted solution-family sizes with weight (2u)^|x| are F_(t,b)(u) and G_(t,b)(u), respectively. Apply (5), followed by (3) and (4) to the increasing function v↦(1+4u^2)^v. Set T=1+4u^2. For the first bound the law floor(Bin(n,1/2)/2) has mass binom(n+1,2j+1)/2^n at j. The second law has mass 2 binom(n,2j)/2^n at j. The two binomial expansions are precisely

    E T^floor(Bin(n,1/2)/2)
      = [(1+sqrt(T))^(n+1)-(1-sqrt(T))^(n+1)]/(2^(n+1)sqrt(T)),
    E T^floor((1+Bin(n-1,1/2))/2)
      = [(1+sqrt(T))^n+(1-sqrt(T))^n]/2^n.

This proves (1),(2).

## 4. Sharpness, equality, and a failed stronger coefficient claim

Take a transitive A with A_ij=1 for i<j. An even support has exterior parity zero iff every selected run along the linear order has even length: each outside vertex sees the parity of the suffix of selected vertices, and the total is even. This includes an all-selected even path. Pair consecutive vertices in each run, uniquely; conversely any path matching gives such support. Thus F_(0,0)=P_n. Exterior parity one instead means all internal selected runs are even and both end runs odd, when there is an outside vertex. The matching then uses the wrap edge (n,1) and pairs the remaining runs. For full even support there are exactly two cyclic perfect matchings for n>=2, agreeing with the two exterior targets. This proves G_(0,0)=C_n for the transitive host. Switching preserves the joint condition for even supports, so every switched-transitive host attains it. The matching polynomial identity follows from the path recursion P_n=P_(n-1)+u^2 P_(n-2) (P_0=P_1=1) and C_n=P_n+u^2 P_(n-2) for n>=2; equivalently the roots above.

If (2) is equal at u>0, then the expectation bound based on (4) is equal: the increasing function T^p is strictly increasing on the finite integer range, so all upper tails must be equal. In particular the mean is equal, giving the rigidity of the pivot reduction in Section 2.

For (1) with t=b=0 and 0<u<1/2, equality requires both the rank-tail bound and the weighted inequality (5) at every d to be equal (all d have positive mass). Equality in the first step of (5), with z=2u strictly between zero and one, implies every codeword is zero off I union J. In the Cauchy step equality of the two sequences, both equal to 1 at the zero word, implies |y_I|=|y_J| for all codewords. The linear bijection between the two information sets is therefore a coordinate permutation: each standard basis vector maps to a weight-one vector, and injectivity makes the images distinct. Thus each K_0 is generated by disjoint repeated-coordinate pairs, and its entire weight enumerator equals (1+z^2)^e. The equality of rank laws then implies F_(0,0)(v)=P_n(v) as polynomials. Its degree-two coefficient is n-1, the number of ordinary twin pairs (equal incoming columns outside the pair). The ordinary twin graph has maximum degree two: a vertex cannot have two twins on the same side of its own arc orientation, as comparison of those two twins would contradict complementary edges. Consecutive twins along any path must orient consistently and force the entire path transitive by propagating the identical exterior columns. A cycle of length >=3 is then impossible since the path endpoints disagree on an interior vertex. The graph is a union of paths; n-1 edges force one spanning transitive path. This proves the claimed rigidity. The n=1,2 edge cases are immediate.

The n=5 mask-5 obstruction in Section 1 shows that (1) cannot be interpreted as coefficientwise. The restrictions on u and on the equality case are explicit; no conclusion for u>1/2 follows from the Cauchy argument.

## 5. Consequences and the unresolved central atom

For an iid m-vertex tournament kernel with skew sign s, m odd, let I(k,l)=E product of the k*l cross signs. For even k, l=m-k odd, I(k,l)>=0 by conditioning on the l side and integrating the even k side. Conditional on the k row labels the column-product mean is D in [-1,1], and D^l <= ((1+D)/2)^l. Thus exchangeability and (1) give

    sum_(k even) binom(m,k) I(k,m-k) u^k <= P_m(u)  (0<=u<=1/2).

The right side is strictly smaller in exponential base at fixed u>0 than the A36 graph-code majorant (1+u^2)^(m-1). In particular for the parity imbalance Z=sum_i (-1)^(indegree_i-c_m), the exact signed even-character expansion yields

    E cosh(t Z) <= cosh(t)^m P_m(|tanh t|)    (|tanh t|<=1/2).

This is a sharper finite exponential-moment upper bound in this range, not a sharp central or extreme-atom theorem. The signed cancellations at the full coefficient scale u=1 remain essential. We do not supersede A36's sharp L2 collision asymptotic or A20's sharp product-mixing theorem.

There is also a precise obstruction to obtaining a linear rank deficit merely from parity-success of the actual sample. For an odd successful tournament A, A1=A^T1=c1. For h in K_* even with Bh=t1, summing B h and taking the quadratic form h^T B h show t=d dot h=|h|/2 mod2. Hence K_0 is the kernel on K_* of the linear form |h|/2 mod2 (linearity follows from self-orthogonality). Every K_0 word has weight divisible by four; in particular no weight-two kernel word exists. Nevertheless every switched-transitive successful odd tournament has p distributed exactly as (4) (conditional pivot tournament transitive), and e>=p-1, so E e>=n/4-1. Such a successful switched-transitive representative exists for every odd n: switching by s=A1+c1 makes A1 constant because sum s=0 and n is odd. Thus the absence of weight-two words alone cannot give a uniform linear improvement over the generic mean n/4. The quotient may have many paired projective directions whose even combinations survive.

## 6. Exact constant-weight affine-fibre obstruction

A66 noted a fixed homogeneous-pair pool with many central transversals. The following strengthens that obstruction: for EVERY successful odd m-tournament A, there is a homogeneous-pair pool and admissible ghost diagonal such that EVERY actual-diagonal state has its ENTIRE nonempty affine success fibre on the central layer. The fibre dimension has the exact Bin(m,1/2) law. No rank-only or within-fibre smoothing claim can handle these fixed pools.

Choose b_i in F2 so C=A+diag(1+b) is invertible. This is possible because det(A+diag(v)) is multilinear with full squarefree top monomial of coefficient one, so cannot vanish on the entire Boolean cube. Replace vertex i by actual i and ghost i', with A_pool[i,i']=b_i, A_pool[i',i]=1+b_i; all edges between distinct pairs follow A. Use x0 selecting all actual vertices, which succeeds. In A66's affine equation [A_pool+diag(d+c)]x=d, fix ghost d_(i')=(A_pool x0)_(i')=c+1+b_i and leave actual d_i arbitrary.

Let p_i,q_i be candidate actual/ghost memberships and z_i=p_i+q_i. The ghost row gives

    (Az)_i+(1+b_i)z_i=c+1+b_i.

Since A1=c1, invertibility of C forces z=1. Subtract the ghost row from the actual row; writing e_i=b_i+d_i+c gives

    z_i+e_i p_i=e_i+1.

Thus when e_i=0, p_i can be either bit and q_i=1+p_i; when e_i=1, p_i=1 and q_i=0. These equations are necessary AND sufficient, since both row equations are recovered. The fibre is exactly a product of swaps on the free pairs, dimension #{i:e_i=0}, each support has weight m. On fair actual d this dimension is Bin(m,1/2). Its central atom is identically 1 despite the rank bound and even self-orthogonal differences. This is a fixed-pool obstruction, not a counterexample to the original iid kernel conjecture. The iid ghost supply and geometry must be used.

## 7. Evidence and status

[Lean scalar/list core](Exterior102.lean): strict Lean 4.36.0-rc2 with --error=hasSorry, eleven explicit reports (standard propext, Classical.choice, Quot.sound or axiom-free). Proves even-lift parity and uniqueness, literal row-restriction identity, tournament complement and switching cancellation, and homogeneous-pair subtraction. The stochastic law, information-set existence and matching enumeration are prose, not claimed end-to-end formalized.

[Exact diagnostic](check_external102.py): 34,467 hosts (all labelled through n=6 and 600 seeded n=7,8,9), 2,310,218 diagonal states, 2,899 arbitrary-target checks, 67 successful clone hosts and 2,066 literal clone fibres. Verified both tails, restricted kernel correspondence, weighted bounds and stated equality classifications at rational activities 1/4 and 1/2 (path rigidity tested at 1/4), and the counterexample. PASS.

No original problem count change. These results are new relative to the dossier, building on A66, A28, A36 and A30; external priority and independent review remain pending. The main research issue is still central iid smoothing. The fixed-pool constant-fibre construction retires attempts based solely on a dimension upper bound or on double-evenness; the sharp exterior polynomial provides a new exact tool for a ghost-pool/near-profile argument.
