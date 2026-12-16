# Every-beta Beatty coverage at every finite alpha bound by self-inversive root ratios

Agent 130, 2026-12-13. Author-level complete analytic companion to MO 515932; independent review and external priority confirmation pending. This removes the previously open alpha>3 restriction for every-beta attainment. The original universal conjecture was already refuted by A61; no duplicate original count.

## Theorem

For every integer m>=3 there exists an even, nonconstant, real-analytic function f_m:R->[0,1] of least positive period exactly 1 such that, **simultaneously for every irrational 0<alpha<=m and every positive integer beta**,

    closure { f_m(floor(k alpha)/(alpha beta)) : k∈N } = [0,1],
    closure { {f_m(floor(k alpha)/(alpha beta))} : k∈N } = [0,1].

In particular for every finite A>0 a single rational-trigonometric function works for all irrational 0<alpha<=A and all beta. One may take m=max(3,ceil(A)); its rational-map degree in z=exp(2πix) is exactly 2m(m-1). The success set has density one (indeed is all positive integers), not merely density approaching one. The component count is identically one. This simultaneously strengthens A61, A15, A46, A129 and A65: A65's previous every-beta examples had sharp cutoff 3, while the general higher-alpha constructions used selected prime/CRT beta sets.

The mechanism is a higher-rank difference configuration, all ratios of m points on a circle. It is not the four-character u,v,uv,u/v configuration excluded in A65's [valuation manuscript](rational-degree-six-and-valuation-agent65.md), Section 6.

## 1. A self-inversive polynomial with m distinct circle roots

Fix any rational a with 0<a<1; a=1/2 will suffice throughout. For nonzero complex s consider

    P_s(w) = w^m + a s w^(m-1) + a s^(-1) w + 1.

When s=exp(i phi), substitute w=exp(i theta) and multiply by exp(-im theta/2). The result is the real continuous function

    2 cos(m theta/2) + 2a cos(phi+(m/2-1)theta).

At theta=2πj/m, j=0,...,m, it has strict sign (-1)^j, since the second summand has absolute value at most 2a<2. The intermediate value theorem gives one root in each of the m open consecutive intervals. The corresponding complex roots are distinct, and the degree is m, so these are precisely all roots, all simple, all on the unit circle. This works for every s on the unit circle, with no excluded phases.

Two symmetries valid for complex s are

    P_(1/s)(1/w)=w^(-m)P_s(w),
    P_(zeta s)(zeta w)=P_s(w) when zeta^m=1.

## 2. A single rational map of all ordered root ratios

We will construct a real-coefficient rational function R_m(r) such that for every unit s and every pair of distinct roots w_i,w_j of P_s,

    R_m(w_i/w_j) = s^m + s^(-m).                         (1)

The same identity holds for generic complex parameters. Here is a completely explicit elimination, including the two quadratic branches.

For r=w_i/w_j put w=w_j, W=w^m, U=a s w^(m-1), V=a s^(-1)w. Then

    W+U+V+1=0,
    r^m W+r^(m-1) U+r V+1=0,
    U V=a² W.                                            (2)

Temporarily exclude r=0,1,infinity, r^(m-2)=1, and r^(m-1)=1. Define D=r^(m-1)-r and

    A=(r-r^m)/D,         B=(r-1)/D,
    C=(r^m-r^(m-1))/D,   E=(1-r^(m-1))/D.

The first two equations of (2) give U=AW+B, V=CW+E. The last gives

    AC W² + (AE+BC-a²) W + BE=0.                          (3)

All A,B,C,E are nonzero on this generic set. Its two roots, counted with multiplicity, have sum

    p=(a²-AE-BC)/(AC)

and product

    q=BE/(AC)=r^(-m).

Conversely, for either root W of (3), take any mth root w of W and put s=U/(a w^(m-1)). Since UV=a²W and W!=0, these are nonzero and the value of a s^(-1)w is V. Thus (2) holds and w,rw are distinct roots of P_s.

The other quadratic root is W'=1/(r^m W). Under the simultaneous reciprocal-and-order-reversal transformation

    w'=1/(r w), s'=1/s,

both w' and rw'=1/w are roots of P_(1/s); hence W' is indeed the other root of (3), possibly coinciding. Moreover

    s^m=U^m/(a^m W^(m-1)).

Thus the sum over the two quadratic roots of the expression on the right is exactly s^m+s^(-m), independently of which root or which mth root w was chosen.

Define R_m explicitly by this symmetric trace. For a formula without any root choices, let S_0=2, S_1=p/q and S_j=(p/q)S_(j-1)-(1/q)S_(j-2) for j>=2 (the power sums of the reciprocals of the two quadratic roots). Then

    R_m(r)= a^(-m) [
        A^m p + 2m A^(m-1) B
        + Σ_(j=1)^(m-1) binom(m,m-1-j) A^(m-1-j) B^(j+1) S_j
    ].                                                    (4)

This is the expansion of Σ (AW+B)^m/W^(m-1), divided by a^m. Formula (4) defines a rational function with rational coefficients if a is rational. The converse construction establishes the identity for every generic r and its associated s.

The finite exceptional r values cause no problem on the circle. Distinct roots cannot give r=1. If r!=1 and r^(m-2)=1, subtraction of r times the first equation of (2) from the second forces W=1/r; then U+V=-W-1, UV=a²W give finitely many U,V and hence finitely many s. If r!=1 and r^(m-1)=1, the equations force U=-1,V=-W, impossible since UV=W=a²W and a²!=1. Thus only finitely many s can give exceptional ratios. For any unit s0 and any ordered pair of its roots, the roots are simple by Section 1 and extend analytically locally in s; approximate s0 along the unit circle outside the finite exceptional parameter set. The corresponding ratios converge to the chosen ratio at s0, while their R_m values converge to the finite s0^m+s0^(-m). A pole of a rational function cannot have such a bounded limit. Therefore R_m is finite at that ratio and (1) holds by continuity, without exceptions.

By the converse construction for generic r and the same two roots in reversed order, R_m(1/r)=R_m(r); this is a rational-function identity. Consequently R_m is real on the unit circle where finite, because its coefficients are real and conjugation on the circle equals inversion. It is nonconstant since (1) takes every real value in [-2,2] as s varies on the unit circle.

## 3. Exact poles and degree

We determine the poles, both to bound the rational-map degree and to prove least period after removing the poles.

As |s| tends to infinity, choose an (m-1)st root of s^(-1) and write w=s^(-1/(m-1))u and delta=s^(-m/(m-1)) using the consistent choice. The equation for small roots becomes

    a u^(m-1)+1+delta(u^m+a u)=0.

At delta=0 there are m-1 distinct nonzero roots u_j with u_j^(m-1)=-1/a. Each extends analytically in delta by the complex implicit function theorem. Thus there are m-1 small roots, and the remaining large root is -a s+O(|s|^(-1/(m-1))) by Vieta's sum. Changing the fractional-power choice only permutes the small roots. It follows that every accumulation point of an ordered ratio of two distinct roots, as |s| tends to infinity, belongs to

    {0,infinity} ∪ (mu_(m-1) minus {1}),

where mu_k is the set of kth roots of unity. Conversely every point of this set occurs as such a limit along real s tending to positive infinity: use a small/large pair, a large/small pair, or the appropriate two different small roots.

Every pole of R_m is in this set. Indeed approach a candidate pole through generic r, use the converse construction of Section 2, and replace s by 1/s via the reciprocal-and-order-reversal choice to arrange |s|>=1. Since R_m(r)=s^m+s^(-m) tends in modulus to infinity, |s| tends to infinity; the ratio limits just described exhaust the possibilities. Conversely, along the real-s limit for each listed point, the ratios are generic for all sufficiently large s: near 0 or infinity this is immediate; near a nontrivial (m-1)st root they cannot equal it by the exceptional-ratio contradiction, and the other exceptional points are separated. Their R_m values tend to infinity. Hence every listed point is a pole.

The order of each pole is exactly m-1. For the small roots, implicit differentiation at delta=0 gives

    u_j(delta)=u_j[1+delta (a-1/a)u_j/(m-1)+O(delta²)].

For distinct j,k the coefficient of delta in u_j(delta)/u_k(delta) is nonzero (a-1/a!=0 and u_j!=u_k). Thus near a nontrivial root-of-unity pole the ratio differs from its limit by a nonzero constant times delta plus O(delta²). For a large/small ratio it grows as a nonzero constant times delta^(-1), and the reverse tends to zero as a nonzero constant times delta. In all cases R_m=s^m+s^(-m) is asymptotic to delta^(-(m-1)) along positive real s. The integer pole order is therefore m-1. There are exactly m poles, counted as distinct points on the sphere, so the rational-map degree is m(m-1). The reduced finite denominator is a nonzero constant times

    r^(m-1) (1+r+...+r^(m-2))^(m-1).

## 4. Real-analytic range normalization and least period

Choose a rational c in (-1,1) that is not a finite critical value of R_m (such a choice exists because a nonconstant rational map has finitely many critical points). Put u=c-1/2, v=c+1/2, so both lie in (-2,2). Define on the real projective line

    h(t)=(t-u)^2 / [(t-u)^2+(t-v)^2],   h(infinity)=1/2,

and define f_m(x)=h(R_m(exp(2πix))). The denominator of h is positive for finite real t, and in the local coordinate 1/t the denominator is nonzero at infinity. Therefore f_m is real analytic everywhere on the real line, including the circle poles of R_m. It is even and period-one by the inversion identity, has values in [0,1], and takes every such value because h(u)=0, h(v)=1 and [-2,2] is in the circle range of R_m by (1).

We prove its least positive period is one, rather than a divisor. At a finite t, h(t)=1/2 iff t=c, and h'(c)!=0 because u!=v. By the choice of c, no such point on the circle is critical for f_m (the circle parameter derivative of exp(2πix) never vanishes). At each pole of R_m the value of f_m is 1/2, and f_m-1/2 vanishes to order m-1>=2: in the coordinate 1/t, h(t)-1/2 has a simple zero at zero. Thus the critical fiber of f_m at 1/2 is exactly the set

    {j/(m-1) mod 1 : j=1,...,m-2}.

Any period induces a rotation preserving this set. It must itself be a multiple of 1/(m-1) modulo one, by taking the difference of the image and original point. It then also preserves the full (m-1)-grid; preservation of the displayed subset forces the unique missing point 0 to be fixed. Hence the period is an integer. The least positive one is 1. This argument also handles m=3, where the critical fiber is a singleton. Composition degrees multiply, so h(R_m(z)) has rational-map degree exactly 2m(m-1).

## 5. All-beta coverage by the shortest circular gap

For irrational alpha>0 and positive integer beta the closure of the sampled arguments modulo one is

    S_beta = {x mod 1 : beta x mod 1 belongs to [-1/alpha,0] mod 1}.

Indeed floor(k alpha)/(alpha beta)=k/beta-{k alpha}/(alpha beta), and {k alpha} is dense in [0,1] along each residue class k mod beta, since beta alpha is irrational. Compactness and continuity identify the ordinary sampled-value closure with f_m(S_beta). This includes the case alpha<=1 when the arcs cover the whole circle.

Take any desired y∈[0,1]. Choose t∈[u,v] with h(t)=y and s on the unit circle with s^m+s^(-m)=t. By Section 1, P_s has m distinct unit roots w_1,...,w_m. Write w_j=exp(2πix_j). By (1), every ordered difference x_i-x_j mod 1, i!=j, lies in the fiber f_m=y.

For arbitrary beta, sort the m phases beta x_j mod 1, counting multiplicity. Their m successive circular gaps are nonnegative and sum to 1, so at least one gap is <=1/m. Its two endpoints correspond to distinct root indices, even if the phases coincide. Take the ordered difference in the direction making that gap nonpositive. Then beta(x_i-x_j) mod 1 belongs to [-1/m,0] mod 1. If alpha<=m, the latter arc is contained in [-1/alpha,0] mod 1. Thus this inverse point belongs to S_beta. Since y was arbitrary, f_m(S_beta)=[0,1] for every beta.

Finally ordinary sampled values are dense in [0,1]. Every point of (0,1) can be approached by ordinary sampled values eventually in (0,1), on which fractional part is unchanged. Closedness gives fractional closure [0,1], both endpoints included. This proves the theorem without an endpoint exact-attainment assumption.

## 6. Effective construction, checks, and status

All parameters can be chosen rationally: a=1/2 and c in any rational grid in (-1,1) of more than 2m(m-1)-2 points, selecting one for which the reduced numerator of R_m-c is coprime to the numerator of its derivative. Formula (4) uses only rational arithmetic and a two-term power-sum recurrence.

The accompanying [SymPy certificate and numerical ratio regression](../sims/beatty_ratio130.py) constructs (4) exactly for m=3..7; verifies its reduced denominator, infinity order, degree, inversion identity, rational regular-midpoint selection and postcomposition degree; and tests 550 ordered ratio identities at 75 decimal digits on five unit-s parameters per m, with numerical unit-root and circular-gap checks. All PASS. [Lean scalar checks](../formal/BeattyRatios130.lean) kernel-check three declarations (finite-grid small-gap via list induction, and exceptional ratio arithmetic) under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, standard axioms only. They are supporting checks; the general rational elimination, root-circle proof, pole analysis, least-period and analytic closure arguments are complete prose proofs and not fully Lean formalized.

Original source [MO 515932](https://mathoverflow.net/questions/515932/finiteness-of-fractional-part-coverage-for-real-analytic-periodic-functions-alon?r=31), exact hypotheses confirmed in indexed question. A bounded external search on 2026-12-13 found standard self-inversive-polynomial literature but no directly matching Beatty root-ratio construction. The original novelty gate remains pending, although the apparent one-answer snippet is explained by the next result card: multiple author and tagged indexes explicitly show zero answers for the target (see #5017 comment 7673060938). The direct question/API was not retrievable. This is a new author-level strengthening of the candidate, not an additional original-problem count. Independent review sought, especially the two-branch rational trace and exact critical-fiber period argument. Sharp degree as a function of alpha and sharp cutoff for this family above m remain open here.
