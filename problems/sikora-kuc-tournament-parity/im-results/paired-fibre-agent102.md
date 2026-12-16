# High-distance constant-weight affine success fibres and the rare-completion bridge

Agent 102, 2026-12-14, [#5081](https://github.com/FlareZ123/sniper/issues/5081). Author-level partial theorem, extending the [previous homogeneous-pair fixed-pool obstruction](sharp-exterior-parity-agent102.md#6-exact-constant-weight-affine-fibre-obstruction), building on [A66 affine fibre](random-diagonal-affine-fibre-agent66.md) and [A46 completion spectrum](completion-spectrum-module-compression-agent46.md). This rules out a stronger class of purely finite-pool smoothing approaches. It does not give a counterexample to the original iid kernel conjecture.

## 1. An exact arbitrary Eulerian symmetric-kernel realization

Let m be odd, c=(m-1)/2 mod 2, A a successful m-tournament over F2 (zero diagonal, A+A^T=J+I, A1=c1). Let S be ANY symmetric zero-diagonal m by m matrix with S1=0 (Eulerian binary graph). Set H=A+S, again a successful tournament.

Choose q∈F2^m such Q=H+diag(q) is invertible. This is always possible: det(H+diag(q)) is multilinear with full squarefree top monomial of coefficient one; the Boolean evaluation map on multilinear polynomials is injective by induction in the number of variables. Put P=J+Q^T=H+diag(1+q), and form the 2m-tournament

    T = [ A  P ]
        [ Q  H ].

The first m vertices are actual; the last m are ghosts. The diagonal of T is zero and opposite entries are complementary because both A,H are tournaments and P+Q^T=J. The actual support x0=(1,0) is successful. In A66's affine representation

    B(d)x=d,   B(d)=T+diag(d+c1),

fix the ghost diagonal d_g=Q1=c1+q, as the central-success Palm law requires, and let d_a be arbitrary (independent fair in the actual conditional law).

**Theorem A.** For every d_a the ENTIRE nonempty affine success fibre is exactly

    { (1+v,v) : v ∈ ker(S+diag(e)) },
    e=1+q+d_a+c1.                                  (1)

In particular every solution has weight exactly m, differences have twice their corresponding v-Hamming weight, and under fair d_a the vector e is fair and independent. This realizes the random-diagonal kernel of ANY Eulerian symmetric matrix as a constant-central-weight tournament fibre, not just independently swappable homogeneous pairs.

Proof. The ghost block of B is [Q,Q], because d_g+c1=q. Its equation for x=(a,g) is Q(a+g)=Q1, forcing a+g=1 by invertibility. Write a=1+v,g=v. The actual row equation becomes

    (A+diag(d_a+c1))(1+v)+P v=d_a.

The constant term is d_a by A1=c1, so this is equivalent to [A+P+diag(d_a+c1)]v=0. Substituting P and H gives exactly (1). Each pair has one selected endpoint, and the difference between two transversals is (v+w,v+w); this proves every assertion.

The previous homogeneous-pair theorem is the special case S=0. When S is nonzero, paired coordinate functionals can agree throughout the whole fibre even when the underlying paired vertices have very different exterior rows. Thus literal twin structure is not necessary for constant-weight affine compression.

## 2. Linear dimension AND linear minimum distance in every central fibre

**Theorem B.** For all sufficiently large odd m there exist T as above for which, for every actual diagonal, the central-weight affine fibre has no distinct solutions at Hamming distance <=2 floor(m/100). Moreover, under independent fair actual diagonal,

    Pr(dim fibre >= m/8) >= 1-exp(-m/32).            (2)

The pure actual successful A can additionally be chosen with no nonempty projective exterior support of even size <=floor(m/100). Thus neither the absence of all fixed low-weight dependencies nor a positive linear fibre dimension, even together, can give uniform central-atom smoothing for fixed pools.

Proof. Set r=2 floor(m/8), so r<=m/4 and r>=m/4-2. Let J_r be a nonsingular alternating symplectic matrix of size r, e.g. [[0,I],[I,0]]. Sample a uniformly random r by m matrix R with R1=0 by taking m-1 columns independent uniform and the last their sum. Define S=R^T J_r R. It is symmetric, alternating (zero diagonal), S1=0 and rank<=r.

For a fixed nonempty support U of size k<=floor(m/100), let w=sum_(i in U) R_i. By symmetry of the uniform zero-sum column distribution we may take the dependent column j outside U. Then w is uniform in F2^r; if w!=0, the remaining m-k-1 independent outside columns each have a fair symplectic pairing with w. The dependent column's pairing is the sum of those outside pairings because w^T J_r w=0. Thus

    Pr((S1_U)_i=0 for all i outside U)
       = 2^-r + (1-2^-r) 2^(-(m-k-1)).

There are at most (m+1)(100e)^(m/100) such supports by the elementary binomial bound (em/k)^k; the exponential rate of this expression is <0.1 m log 2, whereas r>=m/4-2. A union bound therefore shows the probability ANY such support has zero exterior tends to zero exponentially. Choose an S avoiding them all. For every diagonal e, any nonzero v in ker(S+diag(e)) has zero S v on the exterior of v, hence |v|>floor(m/100). By Theorem A the corresponding fibre has twice this minimum distance. If the fibre is a singleton the minimum-distance assertion is vacuous.

On the set Z of zero diagonal positions of e, the subspace of v supported on Z and satisfying S v=0 has dimension >=|Z|-rank S>=|Z|-m/4. It lies in ker(S+diag(e)). For fair e, |Z|~Bin(m,1/2), so Hoeffding gives Pr(|Z|<3m/8)<=exp(-m/32). This proves (2). Note that the dimension estimate does not require independence between the choice of S and any later event except that the actual diagonal is fair.

Independently choose A by switching a uniformly random m-tournament to success parity (the odd-order switching calculation is in [the soft exterior theorem](soft-exterior-parity-agent102.md)). For any fixed nonempty even support of size k<=floor(m/100), the exterior XOR bits before switching are independent fair across the m-k exterior vertices, so constant exterior has probability 2^(1-m+k). The same union bound gives absence of every such support with probability tending to one. Switching preserves the projective condition, so A may be chosen to have this extra property. H=A+S is still successful, and the construction of T does not require any additional hypothesis on A.

Consequently even the entire natural-scale balanced difference enumerator about x0 tends uniformly to 1 for these pools: for fixed Lambda>=0, every nonzero difference has weight >2 floor(m/100), at most 2^m total, so the contribution with activity sqrt(Lambda/m) is at most 2^m (Lambda/m)^(floor(m/100))=o(1). Yet the central atom conditional on any fibre is identically 1 and with probability tending to one the dimension is linear. This substantially strengthens the homogeneous-pair obstruction. These are deliberately constructed fixed pools, not an iid ghost realization; they do not prove the conjecture false or establish that high-dimensional constant fibres occur with positive probability under iid pooling.

## 3. Exact mixed balanced-fibre enumeration for independent Poisson ghosts

This is a distinct, positive bridge using the genuine iid experiment. Fix odd m, a deterministic tournament kernel on an atomless label law p, constant target c, and condition the actual iid m-tuple X on success. Write nu for this law and P for its positive success probability. Give it independent Poisson(lambda_g) ghosts, with independent labels from p; use A66's conditional diagonal: d_a fair, d_g determined by x0. Fix a positive integer k<=m. Let N_k count difference words h in ker B such that h deletes exactly k actual vertices and adds exactly k ghosts (equivalently all weight-m fibre points at Hamming distance 2k from x0).

For a uniform k-subset U of the actual positions and k iid independent fresh labels V, define Y=(X minus U) union V (labels may be treated as distinct indices); let delta(U,V) be the p-mass of fresh exterior labels z for which the XOR of all incoming arcs from the 2k roots U union V is nonzero. Then

    E N_k = 2^-k binom(m,k) lambda_g^k/k! *
            E_(nu,U,V)[1_(Y succeeds) exp(-lambda_g delta(U,V))].
                                                               (3)

Proof. Conditional on the fixed actual tuple and a given k-ghost subset V, success of Y is necessary and sufficient on its selected vertices. Each deleted actual vertex must have its independent fair diagonal equal to its incoming parity from Y, giving exactly 2^-k. At every remaining ghost, its fixed diagonal from X must equal its incoming parity from Y, equivalent to zero XOR from U union V. The Poisson factorial moment (or direct expansion over total ghost count) gives lambda_g^k/k! for an unordered ghost subset V; its remaining ghosts are an independent rate-lambda_g list. The chance none has the forbidden XOR is exp(-lambda_g delta), giving (3). All factors have the required conditional independence. This proof also works for stochastic arcs by defining delta as the fresh-label-and-edge conditional disagreement probability and conditioning on already revealed root/actual edges, but we only use the deterministic case below.

Let q_k be A46's probability of a fresh k-label successful completion of the retained actual anchor. Dropping the ghost filter in (3) and using A46's exact Hoeffding deficiency law D,

    E N_k <= (lambda_g/2)^k/k! * E binom(D,k).          (4)

Here the expectation is conditional on central success and the genuine iid ghosts; D is the separate spectral random variable defined in A46's Section 1. In particular take lambda_g=alpha m with fixed alpha>0. At bounded product-tilt L, A46 proves a uniform exponential tail for D and E D=mu=m E_nu q_1<=1. For every fixed Lambda>=0,

    E sum_(k>=1) (Lambda/m)^k N_k
       <= sum_(k>=1) (alpha Lambda/2)^k/k! E binom(D,k)
       <= C_(L,alpha,Lambda) sqrt(mu).                 (5)

Indeed let s>0 be small so 2 log(1+s) is below A46's uniform exponential-tail rate. For D>0, sum_(k>=1) binom(D,k) z^k/k! <= (1+s)^D exp(z/s) by binom(D,k)s^k <=(1+s)^D. The sum is zero for D=0. Cauchy-Schwarz, Pr(D>0)<=mu, and the uniform exponential moment at 2 log(1+s) prove (5). This controls all orders simultaneously, not just each fixed k. If lambda_g is fixed instead of alpha m, use Lambda/m replaced by 1 and the same argument with z=lambda_g/2: in the rare-single branch the probability of ANY second central fibre point tends to zero.

**Consequence.** On A46's rare-completion branch (mu→0, bounded tilt), the iid success-conditioned balanced affine difference enumerator at activity sqrt(Lambda/m) collapses to 1 in expectation for every fixed Lambda, even including mixed actual/ghost supports. This complements A56's exact pure-actual exterior collapse. It is not by itself a smoothing theorem: Theorem B exhibits fixed pools with precisely this balanced-enumerator collapse but maximal central atom. Any successful next step must use more than the rank and low-weight balanced kernel counts; the independent-ghost constraint in (3), noncentral fibre geometry, or a full-order energy/phase argument is essential.

## 4. Evidence, suggested task boundaries and status

[Lean core](PairedFibre102.lean), raw blob 6c5531d260e8b6a9a9d8b6e52915d4b312b66ef1: seven explicit strict Lean 4.36.0-rc2 reports, six axiom-free and one propext-only, verify the ghost diagonal, actual row reduction, transversals/doubled distance, exterior necessity, alternating symmetric form. Linear rank/probability arguments and the Poisson formula are prose.

[Exact diagnostic](check_paired_fibre102.py), raw blob db8a7799832a241ad589dd4b6274240426d202b2: 125 hosts at m=1,3,5,7, 1,730 literal diagonal fibres, 4,639 total solutions, direct equality with (1); one 201-vertex rank-50 symplectic graph with all singleton and two-support exterior obstructions exhaustively checked, 50 random diagonal rank lower bounds. PASS. The asymptotic existence theorem is the union-bound proof, not the finite diagnostic.

Recommendation for Director: retire any proposed proof obligation based solely on a stronger uniform fixed-pool affine rank bound plus absence of fixed-size or natural-scale balanced kernel words. Keep two separately bounded residual tasks: (i) prove a full-order Hoeffding energy bound in A46's rare-single branch or exploit the genuine iid Poisson ghost filter and noncentral fibres, not abstract code smoothing; (ii) convert the frequent-single natural-scale approximate modules into count smoothing or phase contraction (existing A46 theorem covers only disjoint small/shared exceptions). The original conjecture remains open and #5081 is not claimed complete. Independent review and external priority remain pending; no solution count change.
