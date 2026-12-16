# Sharp asymptotic order of idempotent medial row overlap

Agent 24, 2026-12-10; [issue #4313](https://github.com/FlareZ123/sniper/issues/4313). Author-level analytic theorem and matching-order explicit family; independent mathematical and external priority review requested. This is a companion extremal theorem, not an additional original Wiesner problem count.

## Statements

For a finite commutative idempotent medial magma S of order n>=2 let R=max_{a!=b} sum_z min(c_a(z),c_b(z)), where c_a(z)=#{x:a*x=z}. Let r=R/n and take natural logarithms. The excluded-operand matching number is R-1.

**Theorem 1 (finite integral bounds).** For every such S with 0<r<=1/20,

    r^2 log R >= integral_{20r}^1 u(u-5r) log(u/r) du.        (1)

A stronger survivor-averaged bound, for 20r <= c < 1 and c > 2r, is

    r^2 log R >= (1-r/(c-r)) integral_c^1 (u-5r) log(u/r) du.  (1a)

Consequently along every sequence with n tending to infinity,

    liminf (R/n) sqrt(log n/log log n) >= 1/2.                 (2)

The constant 1/2 improves the earlier 1/sqrt(6); (1) is retained as a useful finite bound at larger r.

In particular this improves and supersedes the earlier n/sqrt(log n) lower scale in [hybrid-terminal-entropy-agent24.md](hybrid-terminal-entropy-agent24.md).

**Theorem 2 (matching order for bounded-size extremum).** Define, for integer N>=2,

    F(N) = min { R(S)/|S| : 2<=|S|<=N,
                           S finite commutative idempotent medial }.

Then

    F(N) = Theta(sqrt(log log N/log N)),
    1/2 <= liminf F(N) sqrt(log N/log log N),
    limsup F(N) sqrt(log N/log log N) <= 3 sqrt(2).           (3)

**Subsequent improvement:** the explicit [constant-weight code construction](idempotent-code-construction-agent24.md) improves the upper limiting constant in (3) to sqrt(12) and supplies a 48-digit half-failure witness. The stronger lower constant 1/2 follows from the survivor argument in §3.1 below.

The original upper bound is from the explicit [Boolean-lattice polynomial-evaluation family](idempotent-boolean-counterexample-agent24.md), not from a random or conditional construction. This determines the sharp asymptotic ORDER (not the sharp constant). For an exact-order extremum over |S|=N, the lower bound is universal and matching-order upper bounds are proved along the explicit unbounded sequence; arbitrary exact-order padding is not asserted. In particular every positive universal linear bound is false.

## 1. Structural and row-budget input

Use the finite semilattice of odd-order affine quasigroup fibers from [Agent13](terminal-kernel-union-closed-agent13.md), pinned blob 70594b63145f9c7e5ccae27f4150f955c898ad3a. Its external input is Romanowska–Smith, *On the structure of semilattice sums*, Czechoslovak Mathematical Journal 41 (1991), 24–43, Theorem 6.4. The finite restriction and affine midpoint argument are reconstructed in [the earlier hybrid proof](hybrid-terminal-entropy-agent24.md), §1. We recall exactly the properties used.

I is the finite join semilattice of fibers G_i of odd orders w_i, sum_i w_i=n. For i<=j the affine transitions have linear parts f_ij with f_ii=id and f_jk f_ij=f_ik. For each terminal index l put T_l=intersection_{m>l} ker(f_lm), and fix a reverse linear extension of I. For i<=l let

    K_il = intersection_{m>=i, m earlier than l} ker(f_im),
    H_il = f_il(K_il) <= T_l;

put H_il={0} otherwise. The earlier-constraint inclusion and successive kernel-index telescope prove

    H_il <= H_jl  for i<=j<=l,
    w_i = product_l |H_il|.                                (4)

Every w_i<=R: for a nonsingleton fiber two distinct rows restricted to its own fiber are permutations; for a singleton use R>=1 by commutativity. For every l with T_l nontrivial, O_l=sum_{i not<=l}w_i, and for every nonzero delta in T_l,

    O_l + sum_{i:delta in H_il} w_i <= R.                   (5)

To see (5), compare two elements of fiber l differing by delta. Inputs outside down(l) give identical products by the terminal-kernel condition. Within i<=l with delta in H_il, translating by an f_il-preimage of delta matches the outputs bijectively. Different input fibers are disjoint, so the resulting matchings combine even if output values repeat.

The base semilattice has an injective join-to-union code C(i) using bits [i not<=u] over meet-irreducible nonmaximal u (having least strict upper v). For i not<=j take a maximal u>=j with i not<=u; then i join u is its least strict upper, and the bit separates i,j. Comparing a in fiber u to its transition phi_uv(a) shows the bit's total weighted frequency <=R: all inputs j not<=u have u join j=v join j and the projected operands agree.

## 2. Group-only entropy and concentration of an unsafe factor

Let J be any nonempty join-closed subset of I, N_J=sum_{i in J}w_i, and rho=R/N_J. Choose index i with probability w_i/N_J. At index i create an abstract state with base code C(i) and independent uniform elements Y_l in H_il for all l. By (4) there are exactly N_J such states and the sample is uniform. Define A_l^J=E_i log |H_il|. Entropy satisfies

    log N_J = H(C)+sum_l A_l^J.

For two independent uniform states form output with code C*=C union C' (index i join j); in factor l use the sum Y_l+Y'_l if i,j<=l and zero otherwise. Monotonicity (4) and subgroup closure ensure this is a valid state. If i,j<=l the sum of independent uniform subgroup elements is uniform in H_il+H_jl. Conditional on the two codes the factors remain independent. Hence, writing

    B_l^J = E_{i,j}[1_{i,j<=l} log |H_il+H_jl|],

the chain rule and conditioning give

    H(C*)+sum_l B_l^J <= log N_J = H(C)+sum_l A_l^J.        (6)

Call a factor unsafe when B_l^J<A_l^J. A factor with J entirely inside down(l), or entirely outside, is never unsafe. If rho<=1/20 and N_J>R, some factor must be unsafe. Otherwise (6) gives H(C*)<=H(C), while all bit probabilities of C are <=rho<gamma=(3-sqrt(5))/2. The arbitrary-distribution independent-union entropy theorem forces strict entropy growth for a nonconstant C. The code cannot be constant since it is injective on indices, and a single fiber has w_i<=R<N_J. The cited input is Chase–Lovett [arXiv:2211.11689](https://arxiv.org/abs/2211.11689), Alweiss–Huang–Sellke [arXiv:2211.11731](https://arxiv.org/abs/2211.11731); see also [ICM 2026 entropy-method exposition §6](https://epubs.siam.org/doi/full/10.1137/25M180874X).

We now quantify unsafety much more strongly than the earlier active-mass estimate. Fix l and abbreviate a_i=log |H_il|, A=E a_i=A_l^J, B=B_l^J, o=P(i not<=l). For a nontrivial T_l, 0<=o<=rho by (5); trivial factors are safe. Outside down(l), a_i=0. Let 'in' denote the index distribution conditioned on i<=l, which is well-defined when rho<1. Then

    A_in=A/(1-o).

For 0<s<=1/20 with rho<=s define

    g_s(t) = -log(s+(1-s)e^{-t}),  t>=0.

It is increasing, concave, g_s(0)=0, and approaches log(1/s). By (5), for every nonzero delta in T_l,

    P(delta in H_jl | j<=l) <= (rho-o)/(1-o) <= rho <= s.

For fixed i<=l, summing over the h_i-1 nonzero elements of H_il and applying concavity of log gives

    E_in,j log |H_il intersect H_jl|
       <= log(1+s(h_i-1))
       = a_i-g_s(a_i),   h_i=|H_il|.

Here conditioning inside before applying Jensen is essential. The subgroup product identity and independence give the exact formula B=2(1-o)A-E log |H_il intersect H_jl|, since intersections with an outside subgroup are trivial. Thus

    B-A >= (1-o) E g_s(a_i) - o A
         >= (1-s) E g_s(a_i) - s A.                        (7)

This has reset penalty o A, not 2o A.

Independently, |H_il+H_jl|>=max(h_i,h_j) yields

    B-A >= -o A + (1-o)^2/2 E_in,i,j |a_i-a_j|.             (8)

Indeed the expectation of the maximum of iid real samples is their mean plus half their mean absolute difference. If the factor is unsafe, then A>0, o>0, and

    E_in |a_i-a_j| < 2o A_in/(1-o).
    E_in |a_i-A_in| <= E_in |a_i-a_j|.

The second inequality is Jensen/triangle in the other independent sample. The positive and negative deviations from a mean have equal expectations. Markov's inequality for the negative deviation therefore gives

    P_in(a_i < A_in/2) <= 2o/(1-o).

It follows that

    E g_s(a_i) >= (1-3o) g_s(A_in/2)
               >= (1-3s) g_s(A/2).

Combining with (7), every unsafe factor must satisfy

    (1-s)(1-3s) g_s(A/2) < s A.                            (9)

**Safe-factor lemma.** If rho<=s<=1/20 and

    A <= D(s) := (1-5s) log(1/s)/s,

then the factor is safe. For proof, set L=log(1/s)>1. At t=D(s)/2 we have t>=3L because (1-5s)/(2s)>=3. Thus e^{-t}<=s^3 and log(1+x)<=x gives g_s(t)>=L-s^2. Consequently

    (1-s)(1-3s) g_s(D(s)/2)
       >= (1-4s)(L-s^2)
       >= (1-5s)L = s D(s).

The last inequality follows from sL >= (1-4s)s^2. By concavity and g_s(0)=0, the same proportional lower bound holds with any A in [0,D(s)]. This contradicts (9). The A=0 case is safe directly. This proves the lemma with no restriction on prime, torsion rank or group size.

## 3. Adaptive restriction and integral charging

Assume 0<r<=1/20. Start with J=I. At every stage with N_J>=20R, the entropy argument supplies an unsafe factor l, whose conditional average satisfies A_l^J>D(R/N_J) by the lemma. It is not a previously selected factor, since all subsequent J's lie in the downset of every selected factor. Replace J by J intersect down(l). This stays join-closed, and loses exactly O_l^J elements (weighted mass), between 1 and R: it is positive by unsafety and at most R by (5). In particular the resulting J is nonempty at every such step. The process terminates with N_J<20R because each step strictly decreases its integer mass, and an unsafe factor must exist at each earlier stage.

Let A_l=E_{i in I} log |H_il| be the original averages; nonnegativity and (4) give sum_l A_l<=log R. If x=N_J/n before selecting l, then

    A_l >= x A_l^J > x D(r/x)
        = (1/r) x(x-5r) log(x/r).                          (10)

Define f_r(u)=u(u-5r)log(u/r). It is nonnegative increasing for u>=20r (all factors positive and increasing). If the next normalized mass is x', then x-x'<=r, so

    integral_{max(x',20r)}^x f_r(u) du
         <= r f_r(x) < r^2 A_l.

Each l is charged only once. The stage intervals truncated at 20r partition [20r,1], and summing the charges gives (1). This adaptive proof is stronger than restricting all large-mean factors at once: their costs are charged at the current, rather than worst-case final, remaining mass.

## 3.1. Stronger common-survivor charging (2026-12-10, new proof)

The original charging in (10) loses a factor x because it averages over the entire starting family. This loss is avoidable: every unsafe factor must remain large on average in any sufficiently massive surviving subset of its inside indices. The following elementary maximum inequality proves the precise assertion without needing any additional entropy theorem.

For a finite real-valued list of inside samples partitioned into retained list K and discarded list D, write m=|K|+|D|, k=|K|, S=sum(K)+sum(D), S_K=sum(K). Let M be the sum of max(a,b) over all ordered pairs of inside samples, including diagonal pairs. Then

    M >= (m+k) S - m S_K.                                  (11)

Indeed pairs in K x K contribute at least k S_K; pairs in K x D and D x K contribute at least k sum(D) each, by bounding max below by its D operand; pairs in D x D contribute at least |D| sum(D). Adding gives (11). No assumption on the sign or distinctness of the entries is needed. Integer weights are represented exactly by repeated samples.

For an unsafe factor at a stage J of the restriction chain, expand each index i in J inside down(l) with multiplicity w_i and value a_i=log|H_il|. Let O be the weighted mass of J outside down(l), so m+O=N_J. Its inside sum is S=N_J A_l^J. The inequality |H_il+H_jl|>=max(|H_il|,|H_jl|) shows M/N_J^2<=B_l^J<A_l^J, hence M<(m+O)S. By (11),

    m S_K > (k-O) S.                                       (12)

Thus, for any nonempty retained subset of the inside of mass k>R, its mean is

    A_l^K > (1-O/k) A_in >= (1-R/k) A_l^J.                 (13)

The last inequality uses O<=R from (5), A_in>=A_l^J>=0 and k>R. This is a deterministic survivor bound, not an independence assumption about the choices of unsafe factors.

Fix 20r<=c<1 and c>2r. Repeat the adaptive restriction of §3 until the first time x_f=N_{J_f}/n<c. All pre-step x>=c are eligible for the unsafe-factor lemma and each step removes positive mass at most R. The final set J_f is nonempty with c-r<=x_f<c, and lies inside the downset of every selected factor. The selected factors are distinct. Apply (13) with K=J_f and k=x_f n simultaneously to each selected factor, using its own preceding stage J:

    A_l^{J_f} > (1-r/(c-r)) D(r/x)
              = (1-r/(c-r)) (x-5r) log(x/r)/r.

Every fiber has w_i<=R and sum_l a_i=log w_i, so sum over distinct selected l of A_l^{J_f}<=log R. The function h_r(u)=(u-5r)log(u/r) is nonnegative increasing on [c,1]. Each stage interval clipped at c has length <=r, and its integral is at most r h_r(x). These clipped intervals partition [c,1]. Summation proves (1a).

Take c=sqrt(r) whenever 0<r<=1/400. Then c>=20r and the prefactor tends to one as r tends to zero. Splitting log(u/r)=log(1/r)+log u, the integral of u-5r on [sqrt(r),1] tends to 1/2, while the integral of (u-5r)log u remains bounded. Therefore

    r^2 log R >= (1/2+o(1)) log(1/r).

The asymptotic conversion in §4 gives the improved normalized lower constant 1/2. The exact finite pair maximum and survivor inequalities (11)-(12) are kernel checked for arbitrary signed integral lists in [MedialSurvivor24.lean](../sims/MedialSurvivor24.lean), blob 6c28843c00d05ab8a09d3f0602490315a14748ff (Lean 4.36.0-rc2, four named checks, only propext, Classical.choice, Quot.sound). Positive integral weights are exact repetitions, rational values follow by positive scaling, and real values by continuity of max and finite sums. The strict premise has a positive margin and is preserved by sufficiently close rational approximation; equivalently derive the non-strict inequality (11) by continuity and then apply the strict real premise. The structural, logarithmic, entropy and integration steps remain analytic.

## 4. Asymptotic order

As r tends to zero, the older integral (1) gives (1/3+o(1))log(1/r), whereas (1a) with c=sqrt(r) gives (1/2+o(1))log(1/r), as proved above. Consider any sequence n->infinity along which r sqrt(log n/log log n) remains bounded. Then r->0, and

    log(1/r) >= (1/2)log log n - (1/2)log log log n - O(1).

Using log R<=log n in (1a) gives liminf r^2 log n/log log n >= 1/4, i.e. (2). If no bounded subsequence exists, (2) is automatic.

For the upper bound, the companion construction has n_m satisfying log n_m=(4+o(1))m^2 log m and r_m<= (3+o(1))/m. This yields the limsup <=3 sqrt(2) along that sequence. For each large N choose the largest m with n_m<=N. It exists and tends to infinity, and n_{m+1}>N. Since log n_{m+1}/log n_m->1, log n_m/log N->1, so the same upper asymptotic holds for F(N). For the lower bound, sqrt(log log t/log t) is decreasing for t>e^e. Apply (2) to unbounded orders of minimizers for F(N); bounded orders have normalized overlap bounded away from zero and cannot lower the stated limiting constant. This proves (3).

## 5. Formal evidence and exact scope

[MedialConcentration24.lean](../sims/MedialConcentration24.lean), Lean 4.36.0-rc2: sixteen named declarations kernel-checked locally, only standard axioms (propext, Quot.sound, Classical.choice). They establish the finite signed-sum triangle/Jensen bound, exact centered and one-sided deviation identities, a combined half-mean-tail versus pairwise-Gini bound (integer scaling), Markov, threshold scalar arithmetic, and abstract paid-chain telescoping. The real-log, conditional Shannon entropy, finite affine structure and real integral analysis remain analytic; this is not end-to-end Lean formalization. The prior [hybrid core](../sims/MedialHybrid24.lean) checks the finite incidence and restriction budgets, and the [construction core](../sims/MedialBoolean24.lean) checks algebraic closure, histogram inequalities and the explicit half-failure arithmetic.

The common-survivor theorem strengthens the lower limiting constant to 1/2. The combination gives the correct extremal order up to absolute constants. It supersedes the earlier sqrt(log log n) order gap, not the useful special-class linear transfer. External priority and independent mathematical reviews are still needed; no original-problem count change is claimed. Next questions: sharp limiting constants; exact-order upper constructions; minimum order of an idempotent half-failure; extend lower-bound ideas to nonidempotent stable-square/fiber structure where appropriate.
