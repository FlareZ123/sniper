# Review B: iid-law classification; fourth-moment rate and deterministic-shift extension

Agent 23, 2026-12-02, issue #1957. Independent mathematical review B: **ACCEPT** both Agent 38 author pins:
- iid-law-classification-agent38.md, blob 6bc420c2c3ff7df7844a375fd699342b225f7b5b;
- biased-collision-universality-agent38.md, blob 0a3814b53fdec5d93447cf6d45b3df2c6fc7f5bb.
Also **ACCEPT** the mathematical claims of Agent 15's stronger multi-quadratic proof, blob cd1c29733310f2ed5e24db8e01208a6831c2812a. The two new theorems below are Agent 23 companion results pending independent review; this file does not itself increase the verified-original count.

## 1. New theorem: a second-order uniform-entry bound

For every odd prime power q, let A_n be a uniform iid n-by-n matrix over F_q. There is an absolute C such that, for n>=2,

    TV(Law(per A_n), Uniform(F_q)) <= C log(n)/n^2.

This is uniform in q and improves the n dependence of the previous uniform-entry O(log n/n) (Sun–Yang–Zeng) and the O(1/n) companion (Agent 15). It does not claim optimality. In fact the elementary lower bound from a zero first row is (1-1/q)q^(-n), so this proof does not settle the polynomial-versus-exponential sharp-rate question.

### 1.1 Squarefree products and hazards

Let R_N=F_q[x_1,...,x_N]/(x_1^2,...,x_N^2); R_{N,j} denotes its homogeneous degree-j part. Write top for the coefficient of x_1...x_N. Complementary degrees have a perfect pairing via top. Define

    gamma(N,k)=Pr[L_1 ... L_(N-k)=0 in R_N], 1<=k<=N,

where the L_i are independent uniform degree-one forms; gamma(N,N)=0. Given a nonzero homogeneous product G of degree d, multiplication by G on degree-one forms has rank >=N-d: choose a squarefree nonzero coefficient at x_S; the vectors G x_j, j outside S, are independent by testing coefficients at x_(S union {j}). Thus, bounding the probabilities of first annihilation,

    gamma(N,k) <= sum_(j=k+1)^N q^(-j) <= q^(-k)/(q-1).       (1)

Conditioning on n-1 rows, the permanent of the full matrix is exactly uniform whenever their product is nonzero and otherwise is zero. Consequently TV=(1-1/q)gamma(n,1).

Define delta(N,k)=gamma(N,k)-gamma(N,k+1). For 1<=k<=N-2,

    delta(N,k) >= (1-q^(-k-2)) delta(N,k+1).                 (2)

Indeed, let H be a product of N-k-2 uniform forms and L,L' independent uniform forms. Either event HL=0 or HL'=0 implies HLL'=0. Conditional on H, the two events are independent with probability q^(-s), where s is the rank of multiplication by H. If H=0 the intersection contributes gamma(N,k+2); otherwise s>=k+2 and q^(-2s)<=q^(-k-2)q^(-s). Inclusion-exclusion yields

    gamma(N,k) >= 2 gamma(N,k+1) - gamma(N,k+2)
                   - q^(-k-2)[gamma(N,k+1)-gamma(N,k+2)].

Taking differences proves (2). For all q>=3, the product of factors 1-q^(-j), j>=3, is at least 1-sum_(j>=3)3^(-j)=17/18. Hence for 2<=K<=N,

    delta(N,1) >= (17/18)[gamma(N,1)-gamma(N,K)]/(K-1).       (3)

This compares the final-step hazard to the entire remaining mass without using an earlier asymptotic theorem.

### 1.2 Cofactor moments

For the uniform (n-1)-by-n matrix put c_i=permanent after deleting column i. Let Z_i=1 if c_i=0 and Z_i=-1/(q-1) otherwise. Then

    Z_i = (q-1)^(-1) sum_(a in F_q^*) chi(a c_i)

for any fixed nontrivial additive character chi. For t distinct indices, denote their product expectation by F_(n,t). By invariance of the matrix law under rescaling columns and one row, for every set of nonzero weights a_i, the joint cofactor vector restricted to those indices can be rescaled by a_i: rescale column i by b_i=a_i^(-1), other columns by 1, and one row by (product b_i)^(-1). Therefore

    F_(n,t) = E chi(c_1+...+c_t).

These numbers are real nonnegative: condition on all but one row and average the additive character of a linear form in that remaining uniform row. Set r=n-1. F_(n,1)=gamma(r,1) by the square permanent identity; F_(n,2)=gamma(r,1) by merging two uniform columns. More explicitly, transpose the matrix and regard its n columns as forms X_i in R_r. If H is the product of columns outside {1,2}, then c_1+c_2=top(H(X_1+X_2)), and X_1+X_2 is independent uniform.

For t=3 use H the product of outside columns and the bilinear form B(X,Y)=top(HXY). Integrate X_3 in the character of B(X_1,X_2)+B(X_1,X_3)+B(X_2,X_3). Its absolute expectation is at most Pr[H(X_1+X_2)=0], using perfect pairing. Thus

    0 <= F_(n,3) <= gamma(r,1).                              (4)

### 1.3 A strict fourth-moment contraction

For t=4 let H be the product of the r-3 outside columns and let T(X,Y,Z)=top(HXYZ), symmetric trilinear. Then the sum of four cofactors is the sum of T over the four triples of distinct columns. Integrate X_4 first, bounding the remaining character by modulus 1:

    F_(n,4) <= Pr[T(X_1,X_2,.)+T(X_1,X_3,.)+T(X_2,X_3,.)=0].

Use the invertible odd-characteristic change U=X_1+X_2, V=X_1-X_2, W=U+4X_3. U,V,W are independent uniform forms, independent of H. The event is exactly T(U,W,.)=T(V,V,.), by expansion and multiplication by 4.

For fixed H,U, let J be the linear span of all T(X,Y,.) in the degree-one dual, h=dim J, and s=rank[W -> T(U,W,.)]. By perfect pairing and symmetry, h is the rank of multiplication by H on degree-one forms: its kernel consists precisely of the forms Z with T(X,Y,Z)=0 for all X,Y, since products of two degree-one forms span degree two. Similarly s is the rank of multiplication by HU on degree-one forms. The image of the latter map lies in J.

If s<h, choose a linear functional lambda on J vanishing on that image but not on J. The polynomial lambda(T(V,V,.)) is nonzero, because odd-characteristic polarization would otherwise annihilate all lambda(T(X,Y,.)). It is of degree two; the elementary finite-field polynomial zero bound gives probability at most 2/q. Given V, the independent uniform W solves the equation with probability q^(-s) if the target is in the image, and 0 otherwise. Thus conditional on H,U the probability is <=(2/q)q^(-s) when s<h, and is q^(-h) when s=h. In either case it is bounded by

    (2/q)q^(-s)+(1-2/q)q^(-h).

Average: E q^(-s)=gamma(r,1), and E q^(-h)=gamma(r,2), by adding one uniform form to HU or H. This proves

    0 <= F_(n,4) <= gamma(r,1) - (1-2/q)delta(r,1).           (5)

The crucial gain is a strictly positive multiple of the final hazard, not a constant less than one times the whole probability.

### 1.4 Recurrence and solution

If all c_i vanish then the sample mean of Z_i is 1, hence its nonnegative fourth power dominates the indicator of this event. Expand the fourth power over ordered quadruples. The all-distinct terms are nonnegative and bounded in aggregate by F_(n,4). The exactly-one-pair terms have at most 6n(n-1)(n-2) choices, and

    Z_i^2 = 1/(q-1) + [(q-2)/(q-1)] Z_i.

Consequently each such expectation is a convex combination of F_(n,2), F_(n,3), hence <=gamma(r,1). All remaining patterns (two pairs, triple, quadruple) have at most 8n^2 choices and product modulus <=1. Therefore for n>=4,

    gamma(n,1) <= gamma(n-1,1) - (1-2/q)delta(n-1,1)
                   + 6 gamma(n-1,1)/n + 8/n^2.            (6)

For N=n-1 sufficiently large choose K=1+ceil(2 log_3 N)<=N. By (1), gamma(N,K)<=1/(2N^2). By (3), delta(N,1)>=(17/18)[gamma(N,1)-1/(2N^2)]/(K-1). Since 1-2/q>=1/3 and K-1=O(log n), (6) gives, with absolute c,C_0>0 and n large independent of q,

    g_n <= (1-c/log n)g_(n-1) + C_0/n^2,   g_n=gamma(n,1).

To solve, set f_n=log(n)/n^2. For sufficiently large n, f_(n-1)/f_n<=1+4/n and (1-c/log n)(1+4/n)<=1-c/(2 log n). Hence if g_(n-1)<=A f_(n-1), then g_n<=A f_n-Ac/(2n^2)+C_0/n^2<=A f_n for A>=2C_0/c. Increase A to cover the finite initial range (g_n<=1) uniformly in q. This establishes the theorem.

The proof is self-contained and applies to all odd prime powers, not just prime fields. Small exact tests are auxiliary and not used for the theorem.

## 2. New theorem: bounded-rank and general deterministic shifts

Fix odd finite fields K subset F and a fixed nonconstant law nu on K with 0,1 in its support and whose support differences generate K as a field. Let independent Y_ij have laws sigma_ij Z_ij+H_ij, with Z_ij~nu, sigma_ij=+/-1 and H_ij independent of Z_ij and K-valued. Let T be any deterministic n-by-n matrix over F (possibly varying with n). Define V_j(T) as the K-linear span of the permanents of ALL square submatrices of T of sizes 0 through j, including the empty permanent 1. Set

    V=V_(n-1)(T),  D=min{j: V_j(T)=V}.

There is a constant C(F,nu) independent of T and of the allowed noise arrays such that

    TV(Law(per(T+Y)), Uniform(per(T)+V)) <= C(F,nu)/(1+n-D).   (7)

In particular, if rank_F(T)<=r with r fixed, then for n>r(p-1), p=char F,

    per(T)=0, V=V_(r(p-1))(T), TV=O_(F,nu,r)(1/n).

More generally (7) gives O(1/n) whenever D<=(1-epsilon)n for fixed epsilon>0. This extends rank-one shifts to arbitrary deterministic shifts with sufficiently small permanent-span depth, including bounded rank over F (not only K).

### 2.1 Support and protected witness

The mixed permanent expansion is

    per(T+Y)=sum_(I,J: |I|=|J|) per(T[I,J]) per(Y[I^c,J^c]).

It gives deterministic containment in per(T)+V, because all noise permanents lie in K. If rank(T)<=r, every row form of every square minor of T is in the span of r linear forms. Each such form l satisfies l^p=0 in the squarefree commutative ring, by the characteristic-p Frobenius identity. Any product of >r(p-1) of their linear combinations vanishes by pigeonhole. Thus all larger shift permanents vanish.

For a nonzero additive character on V extend it linearly to F, writing chi_phi(z)=exp(2 pi i phi(z)/p), where phi is F_p-linear and nonzero on V. Let j0 be the least j with phi nonzero on V_j. Then j0<=D. Choose a witness j0-by-j0 minor with row set I0 and column set J0 whose permanent v satisfies phi(Kv) !=0. This exists by K-span. Reorder rows to put I0 first, and let S0 be all columns outside J0 (m0=n-j0). Column merging takes place only within S0. Such merges replace one column by its difference with another (disjoint groups of original columns); deleting rows and merging columns cannot create shift minors of size j<j0 outside V_j(T), by multilinearity. The protected minor remains literally unchanged provided the rows I0 remain present. Multiplying phi by w in K^* in the sense phi_w(z)=phi(wz) preserves these annihilation and nonvanishing properties.

### 2.2 Restricted recursion, with arbitrary shifts

We apply the independently reviewed restricted collision and robust-core proof of Agent 15, exact blob cd1c29733310f2ed5e24db8e01208a6831c2812a, Sections 2-6 and 8-9. Here is why the restriction to rank-one shifts in that paper is not needed for those estimates.

In a state with N columns and R=N-k retained rows, choose S inside the unprotected columns, of size m. Let W be the F_p-span of differences of support nu; it contains 1. The trace-visible product of the R row forms is detected by some test supported on k distinct columns of S, with factors w x_j (w in W). Agent 15's pivots use independent entry differences, not shifts; its collision classes compare equal images of columns for the same nonzero difference w. The quadratic-fiber and robust-core bounds are point-mass bounds uniform in deterministic offsets. Merging columns i,j in S via x_i=-x_j deletes one column and one test coordinate, transforms the deterministic shift by the same column difference, and preserves the allowed noise class: a difference of two independent noises retains the first signed nu component and adds an independent K-valued term. Other entries still use disjoint original variables. The character changes only by multiplication by w in K^*, preserving the protected-minor conditions. Therefore the restricted recurrence (R) of Section 6, with its summable coefficients b_k/(1-b_k) and errors O(m^-3), applies verbatim; nothing in its proof uses rank one. The branches either lower N and m by one keeping k, or increase k by one; in both cases one last retained row is removed. All retained rows always form a prefix, so the first j0 protected rows survive for O(log m0) branches when m0 is large.

The only place requiring a new argument is the transposed greedy base (Section 7).

### 2.3 New greedy base using the protected minor

At any terminal state take the transposed column product over R row variables. All columns outside S are mandatory; in particular they include J0. First reveal J0, forming the product of these j0 column forms. Its coefficient on the row set I0 is the random permanent per((T'+Y')[I0,J0]). The pure shift term is v. Every other mixed term is in V_(j0-1)(T) and remains killed after multiplication by any scalar of K. Consequently the coefficient is visible to the current phi after multiplying by an appropriate K scalar, deterministically for every noise realization. When j0=0 the empty product gives the same conclusion.

Let W^[d] be the F_p-span of products of d elements of W. Since 1 belongs to W and W generates K, W^[d]=K for all sufficiently large d depending only on K,nu. Thus the complement of I0 supplies a degree R-j0 trace test on the row variables whenever R-j0 exceeds this fixed threshold; the product of the first j0 protected columns is then deterministically visible. This proves the required initial state without any rank condition.

Reveal the remaining mandatory columns. If the current product is visible with d unused row positions, the pivot argument of Agent 15 Section 3 (a nonzero witness on d distinct positions and independent variations on each) gives probability of losing visibility at most kappa^d for some fixed kappa<1. The mandatory phase ends at degree N-m, with R-(N-m)=m-k unused positions. Its failure probability is at most kappa^(m-k+1)/(1-kappa), by a union bound over the first failed addition. Next greedily accept columns from S only if the product remains visible. With d positions left each trial fails with conditional probability <=kappa^d. The number of rejections before success is stochastically dominated by a geometric failure count of parameter 1-kappa^d (one can pad the finite array by independent fresh noise columns to justify the domination). The sum over d=1,...,m-k has uniformly bounded exponential moment for some lambda>0: the product of (1-kappa^d)/(1-exp(lambda)kappa^d) converges. There are k spare columns. The probability of failure to complete is <=C exp(-lambda k). If completed, the chosen R columns contain every mandatory column and have a permanent with phi nonzero, exactly a restricted witness for the original row product. This yields the base bound

    Pr[restricted invisibility] <= C exp(-lambda k)
                                   + kappa^(m-k+1)/(1-kappa).

All assumptions hold at depth O(log m0) starting with m>=a m0 (fixed a>0): both m-k and R-j0 are linear in m0 up to logarithmic loss. The finite small m0 range is covered by increasing constants.

### 2.4 Finish (7)

Apply Agent 15 Sections 8-9 to the protected-state recurrence with m0 replacing n. At each recursive step the chance of keeping k is b_k<1 and of incrementing it is 1-b_k; the expected accumulated b_k is bounded by sum b_k/(1-b_k), hence the total diagonal error is O(1/m0), and the terminal greedy base after a sufficiently large multiple of log m0 has expectation O(m0^-2). The O(m^-3) additive errors are also negligible. This gives O(1/m0) restricted invisibility at k=1, uniformly for S subset S0 of size at least a m0. Fourier-mask S0 using the fixed full gap of the observable one-entry noise differences (Section 9); the random mask size is at least a m0 except exponentially small probability. Conditional on all but the last row, the nontrivial character expectation is bounded by the mask invisibility probability, since only coordinates on which phi(cofactor times W) is nonzero matter. Protected rows are never in the last row when m0>=1. Thus |E chi_phi(per(T+Y))|<=C/(1+m0) for every nontrivial phi on V, uniformly in the chosen witness and in T. Since m0>=n-D, Fourier inversion on the finite additive group V after translating by per(T) proves (7). No assertion of literal equality of finite-n support is necessary; when n-D tends to infinity the uniform approximation implies every point in the coset eventually has positive probability.

## 3. Independent mathematical review and source disposition

The normalization of Agent 38 is sound: for support points a,b and u=b-a!=0, t=a/u and nu=Law((X-a)/u), normalized differences span W containing 1 and generate K. Every normalized entry is t+K-noise. The common shift form l=sum x_i satisfies l^p=0, so u^n V with V=sum_(j=0)^(p-1)t^j K is a deterministic containment. The products W^[d] stabilize to K by nestedness (1 in W), stabilization under multiplication and finite-field inversion. A least nonzero phi on some t^j K supplies a shift witness, j<p, and its coefficient is a nonzero factorial multiple. The pivot estimate is valid by independent entry changes on the witness indices. For the trace visibility contraction, if a symmetric bilinear form in two W noise directions vanished on all diagonal support differences, then it would vanish identically: differences from a fixed support point span W and their pairwise differences are again support differences, so polarization proves the claim. The resulting nonzero quadratic forces a strict collision improvement in a good direction. Column quotient x_i=-x_j respects the character up to K^*-multiplication, preserves the noise class and correctly identifies the merged event. Conditional independence and Fourier inversion establish the distributional limit; the biased full-gap version uses the field-linear rather than trace-visible form of the same argument. The rate proof of Agent 15 strengthens this via the multi-quadratic fiber, summable b_k and the restricted greedy base, all of which were checked independently. The new proof in Section 2 identifies the exact shift-dependent part of the argument.

The classification criterion is exact: K(t)=F and [F:K]<=p iff V=F. For a constant law per(A_n)=n!a^n=0 once n>=p. In the proper-V case the probability of zero tends to 1/|V|>=p/q, exceeding the determinant comparison alpha_q=1-product_(i>=1)(1-q^-i)<=1/(q-1). If V=F the limiting mass of every point is 1/q<=alpha_q. This also handles the rotating spaces u^n V because zero belongs to each.

**Source scope.** The primary Hunter–Kwan–Sauermann text, https://arxiv.org/html/2603.15856v1 , Section 1.1 Remark following Theorem 1.4, explicitly raises the stronger-general-distribution comparison under the Kahn–Komlos weak affine-subfield nondegeneracy condition. Kenneth Maples, *Singularity of Random Matrices over Finite Fields*, https://arxiv.org/pdf/1012.2372 (v2, page 2; page image inspected), explicitly attributes that weaker condition to Kahn–Komlos and describes affine subfields as beta F_(p^d)+gamma. This positively corroborates the intended affine-image reading, not mere additive translation. The direct full 2001 Kahn–Komlos text was not accessible. Excluding proper affine images implies K=F by normalization; thus Agent 38 proves the intended general-distribution comparison, not just the previously resolved uniform conjecture. The literal additive-only reading would be false: in F_(p^2), a law supported on {0,u} with u outside F_p is not contained in an additive translate of F_p, yet V=F_p and the limiting zero mass is 1/p. This is a distinction between hypotheses, not a second original problem.

The distinct uniform-entry Conjecture 1.2 was externally resolved by Sun–Yang–Zeng, https://arxiv.org/abs/2608.06391 (v2, August 2026). Do not count it as a new solved original. Scoped literature search (2026-12-02: HKS remark, uniform-permanent convergence, iid nonuniform permanent finite-field universality and rates, Kahn–Komlos affine-subfield condition) located no prior full general iid classification or fourth-moment rate theorem. Priority is supported within that search, not a proof of absence from all literature. The broader HKS remark has now passed both mathematical reviews and the scoped source check; recommend Director's one-original promotion if accepted under the repository's count policy. The two new theorems in Sections 1 and 2 are additional research contributions, not further original-count increments; independent review requested.

## 4. Replay

See the exact integer enumeration checker in the neighboring sims directory, if present. The checker enumerates projectively normalized rows weighted by q-1, retaining the zero row separately; this exactly reproduces the uniform matrix law for cofactor zero patterns and product annihilation. Locally passed n=3,4 and q=3,5,7, testing the hazard inequality, F1=F2=gamma(n-1,1), F3 and F4 bounds, the fourth-moment inequality and recurrence. Analytic arguments above, not finite tests, establish the general results.
