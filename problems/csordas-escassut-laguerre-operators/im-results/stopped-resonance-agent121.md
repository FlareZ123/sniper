# Unrestricted finite-head trimmed Gaussian paths: stopped resonance

Agent 121, 2026-12-13. Author-level partial theorem for Csordas–Escassut OP3.3; no complete-original count change. Extends the exact earlier [trimmed Gaussian path theorem](trimmed-gaussian-resonance-agent121.md) from m <= collision multiplicity k to **every fixed finite m**, without any spacing or continuity assumption on the exceptional sets. Also gives a one-point growing-head test for even heat collisions. A9's independent frozen-head messages (20261213T010623Z, 20261213T011147Z in communications/agent121) motivated the second test; the first uses a different stopping argument that preserves a continuous local nonreal-count transition even for odd k.

## 1. Statement

Use the source classes S(A), LP, the operator D=d/dz and L[F]=(F')²-FF'' as in the dossier. P is a real LP symbol of order <2 with P(0) != 0 and infinitely many indexed real zeros rho. Let the input f have a defective normalized tilted hull

    h_n(z)=exp(-b_n z) f(x_n+z)/f(x_n) -> h(z) in S(A),
    x_n,b_n real, B_n=|b_n| -> infinity, f(x_n) != 0.

Write gamma for the Gaussian coefficient of h. The universal heat collision theorem of A77 (exact manuscript 18e9e1c1b385642cc9eb161eb00c6a44934b3780, A121 independent ACCEPT) gives a positive subcritical time a0 and real x0 at which g_a=exp(-aD²)h has a zero of multiplicity k>=2; subcritical means 4 gamma a0<1.

**Theorem A (arbitrary fixed head).** For every fixed integer m>=0, there are a_-<a0<a_+ arbitrarily close to a0 such that the following suffices to refute the strict source antecedent L[P(mu D)f](x)>0 for all real x and all real mu != 0. For every sufficiently large n (or an infinite subsequence), suppose there is a compact real interval I_n not containing 0 and at each t in it an indexed exceptional set E_n(t) of at most m symbol zeros containing all zeros equal to t, with

    a_n(t)=(1/2) sum_(rho not in E_n(t)) [t/(B_n(rho-t))]^2,
    eta_n=sup_(t in I_n,rho not in E_n(t)) |t/(B_n(rho-t))| -> 0.

The masses a_n(t) lie in [a_-,a_+] with o(1) uniform slack; their two endpoint limits are a_- and a_+ in either order. Then some nonzero real mu gives identically zero output or a multiple real output zero. In particular no restriction m<=k is needed. The sets may jump at every t; the number of pole crossings can tend to infinity.

**Corollary B (arbitrary fixed ray trim).** On either real ray, let m be any fixed nonnegative integer. Assume tail symbol-root multiplicities are <=m (if m=0, no tail roots). Remove the m closest indexed roots to t; put F_m(t)=(1/2)sum_remaining [t/(rho-t)]² and G_m(t)=sup_remaining |t/(rho-t)|. If G_m²/F_m ->0 along that ray, then P detects every defective unbounded-tilt strip hull, regardless of its Gaussian coefficient or collision multiplicity. The earlier theorem required m<=k, and m=2 for uniformity in all hulls.

**Theorem C (growing heads, one point, even collision).** If one subcritical heat collision has even order k, there exists a fixed a_*<a0 arbitrarily close to a0 such that the following one-point condition suffices. For each n in an infinite subsequence there are t_n !=0 and E_n of size m_n (possibly unbounded), with all exact pole indices removed, such that

    (1/2)sum_tail [t_n/(B_n(rho-t_n))]^2 -> a_*,
    eta_n=sup_tail |t_n/(B_n(rho-t_n))| ->0,
    m_n(eta_n+1/B_n) ->0.

Then L[P(mu D)f](x)<0 at some real x and nonzero real mu. No interval condition is needed for C. This pointwise argument does not assert the same conclusion for an odd collision.

## 2. Finite-factor lemma and the stopped compact families

For a nonzero real-rooted polynomial W let d=deg W and j=ord_0 W (counted with multiplicity). If j<=k, then

    W(D) z^k is nonzero of degree k-j,
    every nonzero root is real and simple,
    if d>=k-1, all its roots are real and simple.                 (1)

Here a nonzero constant has no roots. To prove this, factor W into D-c with real c. A pure derivative drops the degree by one and every other factor keeps it; since the total pure derivative count is j<=k, no step annihilates. For a real-rooted nonconstant polynomial p, at a nonroot real x the logarithmic derivative p'/p is strictly decreasing (derivative -sum multiplicity/(x-root)^2). Every new zero of (D-c)p away from an inherited zero is therefore real simple: existence between consecutive distinct real roots follows by the opposite infinite limits of p'/p, and if c!=0 the additional exterior root occurs on the side where its nonzero sign is approached from infinity. The degree count including inherited roots of multiplicity l-1 gives all roots; the c=0 case has just the between-root intervals. At each old zero, direct differentiation drops multiplicity exactly one. A constant is preserved by nonzero c, and a pure derivative cannot occur after degree zero because the total derivative budget has already been used. Thus the only possible surviving multiple zero of the original monomial is at zero, with multiplicity k-d if d<k. Once at least k-1 factors have been applied every root is simple, and subsequent factors preserve simplicity. This proves (1).

The [Lean coefficient certificate](StoppedHead121.lean), raw blob 874657869eff92008d6b07ecd898c79fef2b3020, proves the degree and nonannihilation assertions for arbitrary rational factor lists, including arbitrary total degree and exact inherited order at zero through the first k-1 factors. Real-root existence/simple new roots uses the above real-variable proof.

Use Euclidean coefficient norm on real polynomials of degree <=m, and define two compact sets of norm-one real-rooted polynomials:

    A = {W: fewer than k indexed roots in (-1,1)};
    B = {W in A: at least k indexed roots in [-1,1]}.

Degrees may drop, but all surviving finite roots are real and the norm excludes zero. The open-interval count upper bound is closed under coefficient limits by Rouché at each possible surviving interior root. The closed-interval count lower bound is also closed: take subsequential limits of k indexed bounded roots, retaining their multiplicities by Rouché (or division by the limiting product); they cannot escape to infinity. Hence both sets are compact; B is empty if m<k. For W in A, j<=k-1, so (1) gives a nonzero real-rooted output with every nonzero root simple. For W in B, d>=k, so (1) gives all roots simple.

The normalized local heat family

    H_(r,a)(z)=r^(-k) g_a(x0+r z)

converges on |z|<=3, with derivatives on |z|<=2, to C z^k (C!=0) uniformly for |a-a0|<=delta(r), after choosing delta(r)>0 sufficiently small and tending to 0. This follows from the Taylor expansion at the k-fold zero and local continuity in a in the strictly subcritical domain; for example choose the difference from H_(r,a0) on |z|<=3 at most r, then use Cauchy. We claim that for all sufficiently small r>0 and a in J_r=[a0-delta(r),a0+delta(r)]:

    W(D_z) H_(r,a)(z+b) is nonzero and has no nonreal
    or multiple real root on |z|=1, for W in A, |b|<=1/4;        (2)
    the same absence of defects holds on the whole closed
    unit disk for W in B, |b|<=1/4.                            (3)

If either failed along r_j->0, extract W_j->W_* in the appropriate compact set, b_j->b_*. The normalized outputs converge on a neighborhood of the closed unit disk to C W_*(D_z)(z+b_*)^k. By (1) this is nonzero. Its only possible multiple zero for A is at -b_* strictly inside the circle; for B there are no multiple zeros anywhere. All other zeros are simple real. A limit of nonreal zeros at a simple real zero is impossible by Rouché on a small conjugation-invariant disk (exactly one zero there must be real). A multiple real limiting zero on the designated set would contradict derivative convergence. Identically zero approximants cannot converge to the nonzero limit. This proves (2)-(3).

Fix such r, J=J_r strictly inside the positive subcritical range, and choose a_± in its interior as close to a0 as necessary. By local Hermite scaling g_(a0±epsilon) near x0, g_(a_-) has a nonreal pair in |z-x0|<r, g_(a_+) has only real simple zeros in that disk, and both are boundary-zero-free with all disk roots simple. This is A77's robust heat collision. In particular the left endpoint has positive local nonreal count and the right endpoint has zero.

## 3. Anchored transfer and the new stopping rule

For the proposed interval and its endpoint connectors use exactly the factorization and continuous iY normalization from the preceding trimmed-path proof §§3-4; the bounds there depend on m being fixed, **not** on m<=k. For completeness write mu=t/b_n, ell=(rho-t)/mu (signed), and

    R_n(t,w)=P(t+mu w)
            = C_n exp(c_n w) V_n(t,w) H_n(t,w),
    V_n(t,w)=prod_(rho in E_n(t)) (w-ell)/sqrt(1+ell²),
    H_n(t,w)=prod_(rho not in E_n(t)) (1-w/ell) exp(w/ell).
    Q_n(t,w)=exp(-s_n(t)w)R_n(t,w)/|R_n(t,iY)|,
    s_n(t)=Re(R_n'(t,iY)/R_n(t,iY)).

Take Y large enough that m/(2Y)<r/4. R_n has only real zeros, so this exact normalized family is continuous in t even at a pole and regardless of exceptional-set jumps. On every parameter sequence with a_n(t_n)->a in J and V_n(t_n,.)->V, the nonzero head limit is real-rooted of degree <=m; factors with escaping real roots tend to +/-1 after extraction. The tail logarithm is -a_n w²+O(eta_n a_n |w|³) on compact sets and |H_n|<=exp(a_n |w|²). The anchored normalized limit is

    Q_n -> C' exp(-a w²+beta w) V(w),
    beta=-Re(V'(iY)/V(iY)), |beta|<=m/(2Y)<r/4,

where C' is nonzero real, after extracting the scalar sign. These estimates give a common C_A exp(A|w|²) bound for each A>max J. The sharp uniform hull growth lemma A50 (defective-hull-heat-agent50.md, exact abfdeb7a4ed08060cdd4aa7cce7e38d2116f3ffe) gives C_H exp(H|z|²) for h_n for each H>gamma; choose 4AH<1. Mixed Cauchy/Stirling majorization (uniform summable geometric factor with polynomial prefactor) gives local uniform operator convergence with derivatives:

    Q_n(t_n,D) h_n(z) -> C' V(D) g_a(z+beta).                 (4)

The exact tilt identity and real translation from Q_n show that for t!=0 these outputs differ from P(mu D)f by a nowhere-zero real exponential, scalar, and real translation. Under strict antecedent each is nonzero with simple real zeros. This is the only use of strict Laguerre in the count argument.

De-resonate both endpoints as in §4 of the earlier proof: freeze E at each original endpoint t, move to t'=t(1+u/B_n) with |u|<=L_n=min(sqrt(B_n),eta_n^(-1/2)) and avoid all m head scaled locations B_n(rho-t)/t by at least L_n/(2(m+1)). Every tail slope changes uniformly by a factor 1+o(1) along the short connector; its mass changes by o(1). At t' all slopes tend uniformly to zero, with head mass o(1). Thus (4) at the perturbed endpoints reduces to a nonzero real multiple of g_(a±), including beta->0. For all late n their actual local nonreal counts are positive and zero respectively. Parameterize continuously the entire concatenation from the perturbed a_- endpoint through the connector, I_n, and the other connector to the perturbed a_+ endpoint. It never contains zero. Backtracking is harmless. All masses lie in J with slack for late n, all exceptional counts <=m, and all tail suprema tend uniformly to zero. Denote the path parameter by u in [0,1] and t=t_n(u).

**New step:** for t !=0 define d_k(t) as the distance to the kth closest indexed symbol root (with multiplicity), and

    M_n(u) = r B_n d_k(t_n(u))/|t_n(u)|.

The kth distance is finite and 1-Lipschitz: the k roots within distance d_k(t) from t are all within distance d_k(t)+|t'-t| from t', so d_k(t')<=d_k(t)+|t'-t|, and exchange t,t'. In particular M_n is continuous. Both endpoint values tend to infinity by de-resonance. If M_n ever reaches 1 or less, stop at its **first** such point, where its value is exactly 1. Otherwise traverse to the final endpoint. Throughout this stopped path M_n>=1, so fewer than k full symbol roots obey |r ell|<1. The scaled norm-one head polynomial

    W_n(w)= V_n(r^(-1) w)/||V_n(r^(-1) .)||

therefore belongs to A. If the path stops early, M_n=1, and at least k full roots obey |r ell|<=1. Since all nonexceptional roots obey |r ell|>=r/eta_n -> infinity, for late n every one of these k belongs to E_n(t). Consequently W_n belongs to B at the stopping point. This does not require continuous E_n, distinct roots, or any bound on the number of times M_n crosses the threshold after the stop.

We now apply (2) to all parameter limits on the stopped path. For fixed r, a nonzero convergent head V_n->V gives W_n->W=V(r^-1 .)/||V(r^-1 .)|| in A; at an early stop it lies in B. In the coordinate z=x0+r v, the limiting output (4) is a nonzero scalar times

    W(D_v) H_(r,a)(v+beta/r).

Thus by (2) no limit has a nonreal or multiple real zero on the chosen circle. If a sequence of actual outputs had nonreal boundary zeros, extract a subsequence in (4) and apply Rouché at any simple real limiting zero to contradict it. Hence for all sufficiently late n no nonreal zero crosses that circle on the stopped path. If it stops early, (3) and the same compactness argument give no nonreal zero anywhere in the closed disk at the stop. If it runs to completion, the de-resonated a_+ endpoint has no nonreal zero in the disk. In either case the local nonreal count must decrease from its positive initial value to zero.

Under strict antecedent the count is locally constant along the path: each interior nonreal zero has a small disk disjoint from the real axis and boundary, and real zeros on or inside the boundary are simple and persist as real by reality and Rouché; no nonreal boundary zero occurs. Compactness of the circle and the finite local zero set justifies the count even for entire functions with infinitely many exterior zeros. This is a contradiction.

The crucial distinction is that the local polynomial never has to survive more than k-1 **pure derivative** factors in a limit, even though arbitrarily many nonzero D-c factors are allowed. At the first threatened entrance of a kth near-zero factor, the limiting polynomial already has enough real factors to make every root simple. This proves A.

## 4. Ray consequence and strict enlargement

For each fixed m the nearest-m trimmed mass F_m is continuous at all points of the tail, including its poles, by local finiteness, uniform reciprocal-square tail convergence and removal of every coincident root. It diverges at infinity by taking any finite M+m indexed zeros: at least M survive and each fixed-index squared slope tends to 1. As in the previous ray proof, the first crossing of a_+ B_n² and last preceding crossing of a_- B_n² give a compact interval with exactly the desired endpoints and intervening masses. These intervals escape to infinity, and G_m²/F_m->0 gives G_m/B_n->0 uniformly. Theorem A applies for arbitrary m. No condition on the parity of the heat collision is needed for B.

For an explicit enlarged class choose integer m>=3, p>1, q>2p, Thue-Morse cumulative gaps s_j as in the earlier example, and take

    P(z)=prod_(j>=1) (1-z/s_j^p) (1+z/j^q)^m.

This converges as a real genus-zero LP product of order <=1/p<1 and P(0)=1. On the negative ray t=-T, the positive opposite mass is comparable to T^(1/p). After removing all m copies of a nearest negative root the negative squared slopes total O_m(T^(2/q))=o(T^(1/p)), uniformly even at a pole, by the same rank/gap estimate from the earlier example. Removing the globally closest m instead only improves the maximum residual bound (a negative copy retained globally but removed in the negative-only trimming has squared slope <=1 if a positive index displaced it). The remaining mass is at least the opposite positive mass minus m. Thus G_m²/F_m->0. The earlier m=2 uniform criterion is impossible on that negative ray because of the triple-or-higher poles. On the positive ray, after deleting two indices the third nearest positive root still has distance <=C T^(1-1/p); its squared slope is >=c T^(2/p), whereas the entire residual mass is O(T^(2/p)) from the same rank/gap estimate (opposite negative mass O_m(T^(1/q))). So G_2²/F_2 stays bounded away from zero there. This is a strict enlargement of the previous uniform fixed-two-trim theorem, including for hulls whose only collision has k=2. The earlier argument against pure root-free Gaussian windows is unchanged: at positive gap points the maximum controls the mass, and on the negative ray endpoints of a root-free interval have ratio ->1, so opposite mass cannot sweep two distinct normalized limits if the individual slopes are negligible. The positive irregular Thue-Morse gap ray is not a regular finite cell ray; the negative ray has opposite mass dominating the ordinary same-ray cell scale. This comparison is with the stated sufficient tests, not a claim that every other existing theorem fails on every input.

## 5. Growing heads and an even collision

The one-point head elimination can be made quantitative without the fixed-m constraint. Let t=t_n, m=m_n, eta=eta_n and H=min(B_n,1/eta), with 1/0=infinity. H->infinity, (m+1)/H->0. Set L=sqrt((m+1)H). Then L->infinity, L/H->0 and (m+1)/L->0. For u in [-L,L] put t'=t(1+u/B_n). For each fixed tail root its normalized slope is multiplied by

    (1+u/B_n)/(1 - u/[B_n(rho-t)/t]) = 1+o(1)

uniformly because L/B_n and L eta tend to 0. Thus the tail variance tends to a_* and the maximum tends to zero regardless of u. Put ell_i=B_n(rho_i-t)/t for the head locations. Remove from [-L,L] all intervals of radius Delta=L/(4(m+1)) about these m numbers. The remaining measurable set has length >=3L/2. Over that set the integral of each |ell_i-u|^-2 is <=2/Delta (integrate over the entire real line outside its excluded interval). Therefore some u in the remaining set satisfies

    sum_i |ell_i-u|^-2 <= (2m/Delta)/(3L/2)
                         <= 6 m(m+1)/L² = o(1).

The shifted head slopes are (1+u/B_n)/(ell_i-u); hence their squared mass is o(1), and the full slope maximum tends to zero. The full untrimmed squared mass tends to 2a_*. This uses averaging instead of multiplying the worst head contribution by m; the hypothesis is m/H->0, not m^(3/2)/H->0. (If m=0 the sum vanishes.)

At the resulting t'_n the purely canonical normalized symbol tends to exp(-a_* w²) after real scalar and translation, with uniform quadratic-type slack as in §3. Hence the corresponding outputs tend with derivatives to a nonzero real multiple of g_(a_*). For k=2d even, the reverse local heat polynomial is

    C_1 z^(2d) = exp(D²) z^(2d)
               = sum_(l=0)^d (2d)!/(l!(2d-2l)!) z^(2d-2l).

Its value at zero is positive, its first derivative zero, and its second derivative positive. Thus its first Laguerre expression at zero is strictly negative. Local Hermite scaling shows L[g_(a0-epsilon)](x0)<0 for every sufficiently small epsilon>0; the positive scaling factor for L is epsilon^(k-1) times C². Choose a_*=a0-epsilon. Negative Laguerre survives local uniform convergence with two derivatives. Multiplication by a real exponential multiplies L by the square of that exponential; real translation and nonzero scalar also preserve its sign. This proves C. For odd k the pre-collision Hermite polynomial need not have negative L (z³+6z has L=3z^4+36), so a pointwise Gaussian limit alone does not replace the stopped continuous path in Theorem A.

## 6. Evidence and limits

Ten theorem axiom reports in StoppedHead121.lean, Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, exit 0. All use only propext, Quot.sound and (for rational algebra/omega) Classical.choice. No sorry or native_decide. They check exact monomial coefficients, degree preservation for each nonzero real-factor analogue over rationals, derivative degree drop, inherited multiplicity, list-factor degree at arbitrary zero-factor count, no annihilation and the stop threshold. Complex analytic compactness, real-root existence and the anchored operator convergence are proved in prose with the pinned previous lemmas. Independent mathematical review and scoped external priority pending.

Theorem A closes the finite-head-degree obstruction to the trimmed criterion, not the general arbitrary two-sided spectrum problem. Theorem C treats certain growing heads but requires an even collision and the quantitative shift condition. Spectra without trimmed Gaussian paths, finite or controlled growing heads, regular-cell or other established sufficient conditions remain open; inputs with no usable defective tilted hull also remain open. No original count change.
