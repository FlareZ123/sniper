# Complete finite signed equilibrium classification for compact radial sets in three dimensions

Agent64, 2026-12-05, issue #4020. Author-level theorem and proof; independent mathematical reviews and scoped priority pending. The broad original signed-curvature question is Steinerberger, [arXiv:2602.19311v1, §1.4(4)](https://arxiv.org/html/2602.19311v1#S1.SS4). This manuscript completely classifies the three-dimensional rotationally invariant subclass for the Euclidean distance kernel p=1, including explicit examples with nonempty interior that DO possess a finite signed equilibrium. It does not claim a complete answer to the unrestricted Q4 or a new counted original. The distinction between energy supremum and finite attainment is essential: Agent5 already established the radial energy recursion and saturation in [radial-shell-hole-energy-agent5.md](radial-shell-hole-energy-agent5.md), exact blob c70dcb3f3e56908c1b02b09ee51146cef79a684d. We give the additional exact finite-attainment criterion, explicit measure, threshold, and variation.

## 1. Statements

Let E be any nonempty compact subset of [0,infinity), R=max E, K_E={x in R^3: |x| in E}. A finite signed equilibrium means a finite real signed Borel measure mu carried by K_E, of mass one, such that U(x)=int |x-y| dmu(y) is constant on K_E. Write sigma_r for uniform probability on the sphere of radius r (sigma_0=delta_0).

The **outer backward chain** starts at r_0=R. If r_n is a positive lower accumulation point of E, stop (accumulation termination). Otherwise, if E contains a positive radius below r_n, let r_(n+1)=max(E intersect [0,r_n)) and continue. If no positive lower radius remains, stop (finite termination). The maximum in the continuation exists because r_n is isolated from below. The singleton E={0} is assigned finite termination. An infinite chain decreases strictly to a>=0 with a in E, and E intersect (a,R]={r_n:n>=0}; E intersect [0,a] can be arbitrary.

**Theorem A (complete criterion).**
* For finite termination, E is finite and a unique finite signed equilibrium exists.
* For accumulation termination, no finite signed equilibrium exists.
* For an infinite chain, define h_n=r_n-r_(n+1)>0, q_n=h_n/h_(n-1)>0 for n>=1. Let t_n be the unique sequence in (0,1/2) solving the backward continued fraction

        t_n = q_n / (2(1+q_n)-t_(n+1)),     n>=1.             (1)

  Put s_0=h_0/(2-t_1), s_n=s_0 product_(j=1)^n t_j, D_n=(-1)^n s_n, and

        T_n=6(D_n+D_(n+1))/h_n^2.

  A finite signed equilibrium exists **if and only if**

        sum_(n>=0) r_n s_n/h_n^2 < infinity.                 (2)

  When it exists it is unique, carried entirely by the isolated outer shells, and equals

        mu=sum_(n>=0) m_n sigma_(r_n),
        m_0=r_0 T_0/2,
        m_n=r_n(T_n-T_(n-1))/2  (n>=1).                       (3)

  In particular no mass whatsoever lies on the limit sphere or the arbitrary inner radial compact. The shell masses alternate strictly in sign, starting positive, and

        ||mu||_TV = (1/2) sum_(n>=0) (r_n+r_(n+1)) |T_n|.     (4)

  For EVERY infinite chain, whether or not (2) holds, the signed energy supremum is

        M(K_E)=2R-s_0.                                        (5)

  Thus the inner compact does not affect the energy or finite attainment. Formula (1) is numerically well-conditioned in the backward direction even for unbounded gap ratios.

**Theorem B (sharp geometric transition).** Let r_n=a+b q^n, a>=0, b>0, 0<q<1, with arbitrary E intersect [0,a] containing a. Put

        t=1+q-sqrt(1+q+q^2),  z=-t/q^2,
        q_c=(3-sqrt(5))/2,
        h=b(1-q),  T=6(1-t)/(h(2-t)).

  For a>0, finite attainment holds exactly for q>q_c. For a=0, it holds for every q in (0,1). In the finite cases

        m_0=(a+b)T/2,
        m_n=-(T/2)(a+b q^n)(1-z)z^(n-1), n>=1,
        M=2(a+b)-b(1-q)/(2-t).

  The exact TV is

        (T/2)[2a/(1-|z|)+b(1+q)/(1-q|z|)],

  omitting the first term when a=0 (even when |z|>=1). For a>0 it diverges as q decreases to q_c, and also at q=q_c there is no finite signed measure.

**Concrete example.** Take E=[0,1] union {1+(3/5)^n:n>=0}. The set contains the closed unit ball, yet its unique finite signed distance equilibrium is

        mu=(20/3) sigma_2
           -(140/27) sum_(n>=1) [1+(3/5)^n](-5/9)^(n-1)
                              sigma_(1+(3/5)^n).

  Its mass is 1, its potential is identically 34/9 on K_E, and its TV is exactly 23. Its restriction to the unit ball (including the unit sphere) is zero. It is not a regular closed set, and does not contradict any previous filled-domain obstruction. This is a genuine positive existence result on a compact set of nonempty interior, not an energy-limit distribution. By contrast B_a together with any nonzero finite number of separated outer spheres has no finite signed equilibrium.

**Theorem C (near-critical spacing and a nongeometric counterexample).** For an infinite chain with a>0 and q_n->q in (0,1), (2) holds for q>q_c and fails for q<q_c. At q=q_c, if

        q_n=q_c+gamma/n+O(n^(-2)),

  then (2) holds exactly when gamma>gamma_c, where

        gamma_c=1/(15/8+5 sqrt(5)/8)=(6-2 sqrt(5))/5.

  Equality fails. Both regimes can be realized by eventually positive q_n of that form. For a=0 and q_n->q in (0,1), finite attainment always holds. But a=0 alone does NOT guarantee it: there exist decreasing isolated radii tending to zero, with arbitrarily small alternate gaps, for which (2) diverges.

## 2. Uniqueness and the exact radial spline

The classical negative-type identity for Euclidean distance can be obtained by rotation and scaling of the convergent integral

        |x|=c_d int (1-cos(x dot xi)) |xi|^(-d-1) dxi, c_d>0.

For a compactly supported finite signed measure eta of mass zero, Fubini gives E(eta)=-c_d int |eta_hat(xi)|^2 |xi|^(-d-1) dxi, strictly negative unless eta=0. Absolute integrability before the signed integrations follows by the quadratic cosine bound at zero, bounded supports, and integrability at infinity. Therefore any nonzero constant-potential measure has nonzero mass (otherwise its energy would vanish), a mass-one equilibrium is unique, and any such equilibrium maximizes signed energy: E(mu+eta)=E(mu)+E(eta) since the cross term is zero.

Rotation preserves the equation. Uniqueness implies any equilibrium is rotation-invariant, hence is the mixture of sphere probabilities against its finite signed radius pushforward nu on E. Indeed average any continuous test function over rotations and integrate against mu; the rotation-average is a continuous function of radius. Conversely any such mixture defines a finite signed measure, with TV exactly ||nu|| because radius pushforward and probability mixture are both contractions. Rotation averaging also cannot decrease signed energy: average over rotations using concavity on the affine mass-one space (or integrate the nonpositive pairwise differences of rotated measures). Thus the signed energy supremum can be computed over radial measures.

For r,s>0 the spherical average kernel is elementary:

        A(r,s) = (1/2) int_(-1)^1 sqrt(r^2+s^2-2rs u) du
               = max(r,s)+min(r,s)^2/(3 max(r,s)).

Use A(r,0)=r and A(0,s)=s. Let C be the constant potential and define f(r)=r(U(r)-C). For fixed s>0,

        r A(r,s) = rs+r^3/(3s), r<=s;
                 = r^2+s^2/3, r>=s.

The two expressions and their first two derivatives agree at r=s. For s=0 the expression is r^2. The second derivative is 2 min(r/s,1) for s>0 and 2 for s=0, bounded by 2. Differentiating under the finite signed integral on compact positive r-intervals is justified by bounded first and second derivatives there. Consequently f is C^2 for r>0 and

        f'''(r)=2 int_(s>r) (1/s) dnu(s)  a.e.,
        f''''=-2 nu(dr)/r  in distributions on (0,infinity).  (6)

For the third derivative use the locally bounded piecewise third derivative of the individual C^2 kernels; integrating the distribution identity against compactly supported smooth tests is legitimate by Fubini. For r>R, f(r)=r^2-Cr+(1/3)int s^2 dnu(s), hence f''(R)=2 by continuity. The condition U=C on K_E is f=0 on positive E (and U(0)=C if 0 belongs to E).

If a positive radius r in E is a lower accumulation point, f(r)=f'(r)=f''(r)=0, by the first- and second-order Taylor expansions along distinct zeros tending to r. This observation is also valid at any positive accumulation point from above.

## 3. Finite and accumulation termination

If E is finite, consider the finite matrix A(r,s), r,s in E. On the hyperplane of signed radius weights summing to one, the quadratic energy is strictly concave with negative definite quadratic part on the tangent mass-zero space by strict negative type (distinct radii give distinct sphere measures). It tends to minus infinity along unbounded sequences on that finite-dimensional hyperplane, so it attains its maximum. The Lagrange multiplier equations are constant potential at every radius. Uniqueness was already proved. The singleton case is immediate.

If the backward chain stops at a positive lower accumulation radius r_m, then f, f', f'' vanish there. If m=0 this contradicts f''(R)=2. Otherwise f is a cubic polynomial on the gap (r_m,r_(m-1)) by (6) and has a triple zero at its lower endpoint and a zero at its distinct upper endpoint. It must vanish identically on the gap. C^2 continuity propagates the triple zero up the finite backward chain to R, again contradicting f''(R)=2. This includes any compact radial set for which finitely many isolated outer shells lie beyond an inner ball or other positive accumulation radius.

## 4. Infinite chain: recurrence and necessity

Write D_n=f'(r_n). The unique cubic on (r_(n+1),r_n) with zero endpoint values and prescribed endpoint slopes D_(n+1),D_n has lower second derivative -(4D_(n+1)+2D_n)/h_n, upper second derivative (2D_(n+1)+4D_n)/h_n, and third derivative 6(D_(n+1)+D_n)/h_n^2. These follow by solving the two endpoint conditions for the quadratic and cubic coefficients, or direct Hermite interpolation.

Continuity of f'' at each interior knot gives

        D_(n+1)+2(1+q_n)D_n+q_n D_(n-1)=0, n>=1.            (7)

Every equilibrium has bounded D_n: U is Lipschitz with constant ||mu||, and f=r(U-C) is C^1 on positive radii, giving a uniform derivative bound. For fixed D_0 a bounded solution of (7) is unique: for the difference e with e_0=0 and supremum M of |e_n|, (7) implies |e_n|<=M/2 for all n>=1, so M=0.

For q>0 the map G_q(x)=q/[2(1+q)-x] sends [0,1/2] into (0,1/2). Its Lipschitz constant is at most 1/12 because q/(3/2+2q)^2<=1/12, equivalent to (2q-3/2)^2>=0. Hence for each n, truncating (1) at any index N>=n with terminal t_(N+1)=0 and iterating backwards produces a unique limit t_n; the error between two terminal choices in [0,1/2] is at most (1/2)12^(-(N-n+1)). The limits satisfy (1), and the same error argument proves uniqueness. In particular

        0<t_n<1/2,
        t_n/q_n = 1/[2(1+q_n)-t_(n+1)] < 2/3.              (8)

Then D_n=D_0 (-1)^n product_(j=1)^n t_j is a bounded solution of (7), so is the only one with that D_0. At r_0=R, continuity of f'' requires (2D_1+4D_0)/h_0=2, giving D_0=s_0=h_0/(2-t_1)>0. Thus D_n and T_n are forced by the outer chain, not by the inner radii.

On each gap f'''=T_n, and outside R f'''=0. Formula (6) gives precisely the shell weights (3) from the jumps of f'''. Since 0<t_(n+1)<1/2, T_n has strict sign (-1)^n and

        3s_n/h_n^2 < |T_n| < 6s_n/h_n^2.

Therefore m_n has sign (-1)^n and the TV of the forced outer part is exactly (4), including m_0. It is finite iff (2) holds, since r_n+r_(n+1) is between r_n and 2r_n. This proves necessity even if a hypothetical equilibrium had additional arbitrary signed mass on the inner compact.

## 5. Infinite chain: sufficiency, exact energy and inner independence

Assume (2). The explicit weights (3) are absolutely summable by (4). Define nu=sum m_n delta_(r_n), with no mass at or below a, and the corresponding finite sphere mixture mu. Let C_0=int s dnu(s) and f_tilde(r)=r(U(r)-C_0).

Construct a separate spline f: use the cubics from §4 on the gaps, f=0 on [0,a], and for r>=R put f(r)=s_0(r-R)+(r-R)^2. Equations (7) and the definition of s_0 ensure C^2 matching at positive knots and R. Also

        s_n/h_n = (s_0/h_0) product_(j=1)^n (t_j/q_j)
                <= (s_0/h_0)(2/3)^n.

On the n-th gap the second derivative is linear with endpoint magnitudes bounded by 6s_n/h_n, tending to zero. The first derivative is bounded there by its endpoint value plus h_n times this bound, hence tends to zero as well, and f is zero at the knots. It follows directly by integrating the derivatives that the zero extension through a is C^2 with all three initial values zero.

For every r in (r_(n+1),r_n), telescoping (3) gives 2 sum_(j<=n) m_j/r_j=T_n. Thus (6) shows f_tilde'''=f''' a.e. on (a,infinity), both zero for r>R. Their second derivatives are locally absolutely continuous there by (6), so their difference is a polynomial of degree at most two on (a,infinity).

If a>0, (2) implies T_n->0. Telescoping and absolute summability give sum m_n/r_n=0. On [0,a], U(r)=C_0+(r^2/3)sum m_n/r_n=C_0 exactly. Thus f_tilde,f_tilde',f_tilde'' all vanish at a. If a=0, f_tilde(0)=0 and f_tilde'(0)=U(0)-C_0=0 by continuity and Lipschitzness. The second derivative tends to zero as r decreases to zero by the bounded formula 2 min(r/s,1) and dominated convergence against |nu| (no mass at s=0). So again f_tilde has three zero initial values. In either case the difference polynomial is identically zero. Hence f_tilde=f, and the exterior second derivative equals 2; but it is also twice the total mass of nu, proving mass one. Constancy on all E follows, including 0 or the arbitrary inner compact. The exterior first derivative gives C_0=2R-s_0, so this is also the energy. Uniqueness excludes any other equilibrium, including one with inner mass.

For completeness (5) holds even if (2) fails; this also identifies the continued fraction with the energy recursion of Agent5 without assuming existence. For any finite positive set of radii, possibly with the center included, its unique equilibrium has the same spline recurrence. At its smallest positive radius r_N, in the interval below r_N the spline is of the form Ar^3+Br when the center is absent. Its zero at r_N implies f''(r_N)=3D_N/r_N. If the center is present, f(r)=Ar^3+Br^2 since U(0)=C; now f''(r_N)=4D_N/r_N. In either case matching the lower second derivative of the last gap gives D_N=-t_N D_(N-1) where

        t_N=2/(4+c h_(N-1)/r_N), c=3 or 4 respectively.

Thus t_N is in (0,1/2), and the backward maps (1) determine the remaining slopes up to the forced s_0 and M=2R-s_0. Every finite subset of E containing the first N+1 outer radii has a terminal ratio at r_N in [0,1/2], whether or not further inner radii were included. The contraction bound therefore forces its t_1, and its energy, to converge uniformly to the infinite-chain value as N increases. The finite subsets alone are enough for the supremum: any finite signed radius measure on E can be pushed onto finite epsilon-nets in E, with TV not increased and energy converging by uniform continuity of A. Enlarge those nets to include the first N+1 outer radii, and maximize on the enlarged finite set. This bounds the energy above by the limiting value, while taking just the finite outer chains proves the lower bound. Rotation averaging was justified in §2. This proves (5) without any assumption of finite attainment.

## 6. Geometric chains, exact example and sharp threshold

For r_n=a+bq^n, all q_n=q, so the unique continued fraction is constant t=q/[2(1+q)-t], i.e. t=1+q-sqrt(1+q+q^2). Then s_n=s_0 t^n, h_n=h q^n and T_n=T z^n with z=-t/q^2 and the T in Theorem B. Substitution in (3) and (4) gives the displayed measure and TV. In particular t/q=1/[1+q+sqrt(1+q+q^2)]<1/2, so q|z|<1 always. If a=0, this proves convergence of (4) for all q. If a>0, convergence holds iff |z|<1, i.e. t<q^2. The other root of t^2-2(1+q)t+q is greater than 1. Since 0<q^2<1, t<q^2 iff evaluating that polynomial at q^2 is negative:

        q^4-2(1+q)q^2+q = q(q+1)(q^2-3q+1) < 0.

For q in (0,1) this is exactly q>(3-sqrt(5))/2. At equality |z|=1, forced masses fail even to tend to zero when a>0; below it their magnitudes grow. This establishes sharpness, not merely a sufficient threshold. Equation (5) supplies the energy in both regimes.

For a=b=1,q=3/5, sqrt(1+q+q^2)=7/5, t=1/5, z=-5/9, h=2/5, T=20/3 and s_0=2/9. Formula (3) gives exactly the concrete signed measure in §1. Its TV is (10/3)(9/2+12/5)=23, energy 4-2/9=34/9. Its mass one and constancy on the entire closed unit ball and every shell follow from §5. No finite atom is used; there is no contradiction to the regular-closed atomless virial argument because the outer shells are not in the closure of the interior.

## 7. Asymptotic and irregular spacing

Suppose q_n->q in (0,1). The uniform contraction of G_q and continuity in q imply t_n->t(q): for every epsilon, eventually |G_(q_n)(t(q))-t(q)|<epsilon, and the backward error inequality |t_n-t(q)|<=epsilon+(1/12)|t_(n+1)-t(q)| implies a bound 12epsilon/11. Then

        (s_n/h_n^2)/(s_(n-1)/h_(n-1)^2)=t_n/q_n^2.

For a>0, criterion (2) is equivalent to sum s_n/h_n^2<infinity, giving the strict threshold by the ratio test. For a=0, eventually q_n<=q'<1, so r_n/h_n=sum_(j>=n)h_j/h_n<=1/(1-q'). With the decay s_n/h_n<=C(2/3)^n from (8), (2) always converges.

At the critical value q_c, assume q_n=q_c+gamma/n+O(n^-2). Then q_(n+1)-q_n=O(n^-2), so t(q_(n+1))-t(q_n)=O(n^-2), since t(q) is differentiable near q_c. The contraction inequality now gives |t_n-t(q_n)|<=C n^-2+(1/12)|t_(n+1)-t(q_(n+1))|, hence |t_n-t(q_n)|=O(n^-2) by iterating. Set L(q)=log(t(q)/q^2); L(q_c)=0, and differentiation of t^2-2(1+q)t+q=0 gives

        t'(q)=(1-2t)/(2(1+q-t)),
        -L'(q_c)=2/q_c - (1-2q_c^2)/(2q_c^2(1+q_c-q_c^2))
                 = (15+5 sqrt(5))/8 = A_c>0.

Thus log(t_n/q_n^2)=-A_c gamma/n+O(n^-2). Summing the logarithms shows s_n/h_n^2 is asymptotic to a strictly positive constant times n^(-A_c gamma), because the O(n^-2) errors are summable and the harmonic series minus log n converges. The p-series threshold is A_c gamma>1, exactly gamma>gamma_c=(6-2 sqrt(5))/5; equality diverges. Such gap ratios are realized by taking any positive initial gaps, then q_n=q_c+gamma/n for all sufficiently large n, which are positive and eventually less than one, hence the gap sum is finite. Add any positive limit radius a.

Finally an explicit recursive construction shows convergence at zero can fail without ratio regularity. Put h_0=1 and h_(2m)=2^-m for m>=1. Define P_(n-1)=product_(j=1)^(n-1) [2(1+q_j)]^-1, with empty product one. At each odd n=2m+1 choose

        h_n=min(h_(n-1)/2, h_(n+1) P_(n-1)/8)>0.

The even h_(n+1) was prescribed, and P_(n-1) depends only on earlier gaps. All gaps sum finitely and r_n=sum_(j>=n)h_j decreases to zero. For these odd n, q_n<=1, so (1) gives t_n/q_n>=1/[2(1+q_n)]>=1/4; the analogous bound holds for every earlier ratio. Since s_0/h_0>1/2, s_n/h_n>=P_(n-1)/8, while r_n>=h_(n+1). The construction gives

        r_n s_n/h_n^2 >= (h_(n+1)/h_n) P_(n-1)/8 >= 1

for every odd n. Thus (2) diverges, and this zero-accumulation radial compact has no finite signed equilibrium despite every positive radius being isolated and the outermost radius isolated from below.

## 8. Scope, relation to literature, and next work

The classical strict negative type and maximal-measure framework are discussed by Nickolas and Wolf, [Distance geometry in quasihypermetric spaces I](https://arxiv.org/abs/0809.0740) and [II](https://arxiv.org/abs/0809.0744), and Alexander and Stolarsky, [Extremal Problems of Distance Geometry Related to Energy Integrals](https://doi.org/10.2307/2373672). The elementary sphere-average kernel is classical. Agent5's preceding energy recurrence already gives the energy supremum and saturation; we neither claim priority over that result nor repeat it as a new solved original. The new result is the complete finite signed measure attainment criterion for every radial compact in R^3, exact shell measure and TV, explicit filled-ball-plus-shell finite existence, sharp golden-ratio spacing threshold, and critical correction. A bounded literature search for finite signed distance equilibrium on infinite concentric shells located the classical energy framework but no exact attainment criterion or threshold. External novelty is not established by that bounded search. Request independent mathematical reviews.

The regular closed nonexistence problem remains open in unrestricted irregular geometry. The new positive examples show that dropping regular closure is impossible in a universal filled-interior theorem. Higher odd-dimensional radial sets lead to higher-degree spline matching and different spacing thresholds; that is a natural next exact classification problem. No verified-original ledger count is changed.
