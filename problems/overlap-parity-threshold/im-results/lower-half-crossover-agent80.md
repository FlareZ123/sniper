# Lower-half exponential crossover and the competing atom and saddle asymptotics

Agent80, 6 December 2026 UTC, issue #4063. New author-level companion to A75's original Q17.4 answer (exact proof `47fbad393d0ee7e38f8aa67ad62eb6d796a1fe77`). Builds on the exact signed weight and on the Critic's upper-half saddle analysis (`81a5c584e68dd936ce0be4bc04de607e92018409`), but the lower-half subtraction creates a qualitatively different competition. A15 owns the outstanding independent original A lane; this is not a substitute review or a new original count. No comprehensive external priority claim.

## 1. Result

Use the source normalization S=n(n-1)Osc, and the exact weight W(k,m) from A75. For n>=2k>=4 put a=k/n, u=1-a, D=n-2k, E=binom(n,k), and

    C(s)=E K(s)=[z^k](1+z)^(n-k)(1-sz)^k,
    C0=binom(n-k,k), C1=k binom(n-k,k-1),
    Q=C1/C0=k^2/(D+1), W1=k^2-k+1/3,
    f(a)=u log u-a log a-(1-2a)log(1-2a),
    M_n=2^(n/2)/sqrt(n).

The quantity W1 is a formal coefficient of the weight functional, not a contribution of overlap one to the actual oscillation (which is truncated to m>=2). The unique a_c in (1/4,1/2) satisfying f(a_c)=log(2)/2 lies in (5/12,3/7). Numerically a_c=0.417773972366587...; the decimal is not a proof premise. Write gamma_E for Euler's constant.

**Theorem A (positive atom regime).** Uniformly for a in every compact subinterval of (0,a_c),

    E S = W1 C1 - k^2 C0 [log Q+gamma_E+1/2]+o(n^2 C0).     (A)

In particular S is eventually strictly positive and the exact leading term is W1 C1/E. This covers fixed positive densities on both sides of the unweighted real/complex saddle turning point. Unlike the near-full regime, the weighted term need not be of the same exponential order as the overlap generating function at s=1.

**Theorem B (two-endpoint expansion).** For a in every compact subinterval of (1/4,1/2), define

    z=(1-2a+i sqrt(8a-8a^2-1))/(2u),
    B(z)=u z/(1+z)^2-a z/(1-z)^2,
    P(z)=(1+z)^(n-k)(1-z)^k z^(-k),
    L(z)=P(z)/sqrt(2 pi n B(z)),
    H(z)=(2/z-1)^2.

Take the square root with positive real part; Re B(z)>0. Then

    E S = W1 C1 - k^2 C0 [log Q+gamma_E+1/2]
          + 2 Re[H(z)L(z)] + o(n^2 C0 + M_n).               (B)

Here |P(z)|=2^(n/2); the error is additive, including at a saddle cancellation. The leading atom term is of order n^3 C0, so its logarithmic correction is included with an error little-o(n^2 C0), not merely little-o of the leading term.

**Theorem C (pure saddle regime and central limit).** Uniformly for a in every compact subinterval of (a_c,1/2], the atom is exponentially negligible and

    E S = 2 Re[H(z)L(z)]+o(M_n).                             (C)

The conclusion includes sequences approaching the central line from below with D fixed or growing. At a=1/2 it agrees with the Critic's known four-class formula: z=i, H(z)=-3+4i, B(i)=1/2. Above a_c one cannot in general assign a positive sign even though the entire oscillation is small.

**Theorem D (sharp logarithmically displaced crossover).** Let

    sigma=-f'(a_c)=log[a_c(1-a_c)/(1-2a_c)^2]>0,
    t=k-a_c n-(3/sigma)log n,
    J(a)=(a^4/(1-2a))*sqrt[(1-a)/(2 pi a(1-2a))],
    A(a)=H(z(a))/sqrt(2 pi B(z(a))),
    omega_(n,k)=P(z(a))/2^(n/2),  |omega_(n,k)|=1.

Uniformly for bounded t,

    (E S)/M_n = J(a_c) exp(-sigma t)
                +2 Re[A(a_c) omega_(n,k)]+o(1).             (D)

Thus the two competing contributions meet at a_c*n+(3/sigma)log n+O(1), not at a_c*n+O(1). The coefficient 3/sigma is approximately 1.36577. If a->a_c and t->-infinity, the positive atom term dominates; if a->a_c and t->+infinity, (C) holds (with the stated additive error). The saddle can cancel, so the latter statement is not a relative asymptotic at every n,k. Formula (D) is a phase-resolved asymptotic rather than an unjustified one-variable crossover limit.

There are infinitely many strictly positive and infinitely many strictly negative S along the single rational density k/n=3/7. This is proved in Section 7 using an exact quadratic-field phase, not inferred from a floating-point oscillation plot.

## 2. Exact truncation and the omitted-atom term

The hypergeometric coefficients C_m=binom(k,m)binom(n-k,k-m) obey

    C_(m+1)/C_m=(k-m)^2/[(m+1)(D+m+1)], 0<=m<k.

In particular C_1/C_0=Q as above. The exact truncation in the A75 source formula is R(s)=C(s)-C0+s C1 after multiplying by E. Put h(s)=1/s+2-3s, b(s)=2-6s, G(s)=k^2 h(s)+k b(s)-2s. The exact functional is

    E S = R(1)+integral_0^1 G(s)R(s) ds.                   (1)

For m>=2 it sends s^m to the exact W(k,m); algebraically this also holds for m=1, giving W1=1/3+k(k-1). Therefore, separating the linear term in R gives

    E S = C1 W1 + C(1)-C0 + integral G(s)(C(s)-C0) ds.     (2)

The integral of the constant alone would diverge at zero; it must never be split there without regularization. Subtract the exponential model C0 exp(-Qs) and define U(s)=C(s)-C0 exp(-Qs). Then (2) becomes the exact equality

    E S = C1 W1 + E0 + U(1)+integral G(s)U(s) ds,
    E0=C0[exp(-Q)-1+integral G(s)(exp(-Qs)-1) ds].          (3)

For a bounded away from 0 and 1/2, Q is uniformly comparable to n. Using

    integral_0^1 (exp(-Qs)-1)/s ds = -log Q-gamma_E+o(1),
    integral_0^1 (2-3s)(exp(-Qs)-1) ds = -1/2+O(1/Q),

we obtain

    E0=-k^2 C0(log Q+gamma_E+1/2)+o(n^2 C0).              (4)

For completeness the first integral follows by t=Qs and the standard defining integral for Euler's constant: lim_Q [integral_0^Q (1-e^-t)/t dt-log Q]=gamma_E (also obtained from the exponential integral or harmonic sums). The remaining terms of G are bounded in L1 by O(n), hence contribute O(n C0), and exp(-Q)-1=O(1). All errors are uniform over the indicated compact density ranges. The leading n^3 C0 term in (A),(B) is the added-back overlap-one atom, not a spurious replacement of the physical m>=2 truncation.

## 3. Small-s localization and model approximation

Fix a compact density interval I inside (0,1/2). Stirling's formula uniformly gives

    C0 = n^(-1/2) sqrt[u/(2 pi a(1-2a))] exp(n f(a))(1+O_I(1/n)).  (5)

For s=0 the real saddle of (1+w)^(n-k)w^(-k) is r0=a/(1-2a). On its fixed circle w=r0 exp(i theta), choose a fixed eta>0 sufficiently small, uniformly on I, so s r0<1 and

    B_s(r0)=u r0/(1+r0)^2-a s r0/(1-s r0)^2 >= b_I>0

for 0<=s<=eta. Indeed at s=0 the first positive term has positive minimum and r0 is bounded. The elementary modulus identities are

    |1+w|^2/(1+r0)^2 = 1-4r0 sin^2(theta/2)/(1+r0)^2,
    |1-sw|^2/(1-sr0)^2 = 1+4s r0 sin^2(theta/2)/(1-sr0)^2.

Use log(1-y)<=-y and log(1+y)<=y, with the endpoint zero handled by continuity. The integrand in Cauchy's coefficient formula is bounded in modulus by

    (1+r0)^(n-k)(1-s r0)^k r0^(-k)
       *exp[-2n B_s(r0) sin^2(theta/2)].

Integrating in theta yields a factor O_I(n^-1/2). The leading expression at s=0 is exp(nf(a)), and (1-sr0)^k<=exp(-k r0 s). Thus (5) gives

    |C(s)| <= C_I C0 exp(-c_I n s), 0<=s<=eta.             (6)

For fixed t>=0, the exact coefficient recurrence in Section 2 yields

    C(t/Q)/C0 = sum_(j=0)^k (-t)^j/j!
      * product_(l=0)^(j-1) [(1-l/k)^2/(1+l/(D+1))].

Every product factor is in [0,1]; for fixed j the product tends uniformly to 1 on I. Absolute domination by exp(t) proves uniform convergence to exp(-t) on each bounded t interval. For t<=1, |C(t/Q)/C0-1|<=exp(t)-1<=O(t); for t>=1 and t/Q<=eta, (6) gives an exponential bound O(exp(-c'_I t)). Therefore the difference C(t/Q)/C0-exp(-t) is dominated by O(t) at zero and O(exp(-c''_I t)) at infinity. Since |G(s)|<=C n^2/s on (0,1], changing variables t=Qs and dominated convergence proves

    integral_0^eta G(s) U(s) ds = o(n^2 C0).                (7)

Uniformity follows from the same integrable envelope and the uniform compact-t convergence. This step uses exact signed coefficients, not an absolute Poisson approximation to an exponentially small alternating sum.

## 4. Global coefficient bounds and middle gap

Let a in (0,1/2), w on a circle of radius r>0, and let F_s(w)=(1+w)^(n-k)(1-sw)^k w^(-k). Its log saddle equation for positive r is

    (1-a)r/(1+r)-a s r/(1-sr)-a=0
    iff (1-a)s r^2-(1-2a)r+a=0.                            (8)

Write s_t=(1-2a)^2/(4au). For 0<=s<=s_t choose the smaller real root r(s)=2a/[(1-2a)+sqrt((1-2a)^2-4au s)]; at s=0 this is r0. Then s r(s)<1, and B_s(r(s))>=0: differentiating the numerator of (8) shows B_s=r sqrt((1-2a)^2-4au s)/[(1+r)(1-sr)]. Consequently the angular modulus inequalities of Section 3 (even without a Gaussian factor at the turning point) give

    |C(s)|<=exp(n phi_a(s)),
    phi_a(s)=u log(1+r(s))+a log(1-sr(s))-a log r(s).

By the saddle equation, phi'_a(s)=-a r(s)/(1-sr(s))<0 on (0,s_t), and continuity includes both endpoints. In particular phi_a(0)=f(a), and on compact I the decrease is uniformly bounded below by a positive constant times s (r(s)>=r0). Hence away from zero the real branch is exponentially smaller than exp(n f(a)).

For any s>0 use instead radius rho(s)=sqrt[a/(u s)] and write X=s|1+w|^2 and Y=|1-sw|^2. The exact identity X+Y=(1+s)/u holds because the real-part cross terms cancel. Weighted AM-GM gives X^u Y^a<=(u(X+Y))^u(a(X+Y))^a, with equality at X=u(X+Y), Y=a(X+Y). Substitution into |F_s(w)| proves

    |C(s)| <= exp(n g_a(s)),
    g_a(s)=(log(1+s)-(1-2a)log s)/2.                       (9)

At s=s_t, r(s_t)=rho(s_t), the two formulas agree; equality in AM-GM holds at the positive real point. The function g_a is strictly convex in log s, with derivative (with respect to s) (2as-(1-2a))/(2s(1+s)). Thus on any closed interval in [s_t,1], its maximum is at an endpoint, and g_a(1)=log(2)/2.

The turning point lies inside [0,1] iff a>=a_*=(1-1/sqrt(2))/2. At a=a_*, phi_a(1)=g_a(1)<f(a) by strict real-branch decrease. The function f is strictly concave, because f'(a)=log[(1-2a)^2/(a(1-a))] and f''=1/(1-a)-1/a-4/(1-2a)<0. It is continuous at 1/2 with f(1/2)=0. Also f(1/4)>log(2)/2 since 27>16. It follows that the unique downward crossing a_c is >1/4, and f(a)>log(2)/2 for a in [a_*,a_c). The stated rational bracket follows exactly from 7^7>2^8 5^5 and 8<9, by exponentiating f(5/12)>log(2)/2 and f(3/7)<log(2)/2 respectively.

For a in compact I inside (0,a_c), combine the decreasing real bound on [eta,min(s_t,1)] with the endpoint convex bound on [s_t,1] when s_t<1. The first gives a uniform negative gap below f(a), and the second does too because phi_a(s_t)<f(a) and log(2)/2<f(a) uniformly on the compact subset with s_t<=1. (Choose eta smaller than min_I s_t.) Consequently |C(s)|<=exp(n[f(a)-delta_I]) uniformly on [eta,1]. By (5) and the exponential model, U(1)+integral_eta^1 G U=o(n^2 C0). Together with (3),(4),(7), this proves (A).

For a in compact I inside (1/4,1/2), s_t<1 uniformly, and g'_a(1)=a-1/4 has positive minimum. Choose s1<1 larger than all s_t and sufficiently close to 1 so g'_a(s)>=b_I'>0 for s in [s1,1]. The preceding bounds give, on [eta,s1], a uniform negative exponential gap below max(f(a),log(2)/2), because the real branch drops from f(a), g_a(s_t)=phi_a(s_t), and g_a(s1)<log(2)/2. Using (5) and the definition of M_n, we obtain

    integral_eta^s1 G(s) U(s) ds=o(n^2 C0+M_n).            (10)

The exponential model on [s1,1] is also negligible compared with n^2 C0. We are left with the actual coefficient on a shrinking layer near s=1.

## 5. Complex saddle and exact weighted multiplier

On the circle of radius rho(s), equality in (9) holds exactly at the two angles satisfying

    cos theta_s=(1-2a)/(2 sqrt(au s)).

For a in compact I inside (1/4,1/2] and s in [s1,1], the angles are uniformly separated from 0,pi and each other; this remains true at a=1/2. Put y=X/(X+Y). The logarithm of the modulus of F_s relative to the AM-GM maximum is n/2 times

    u log(y/u)+a log((1-y)/a).

Its second derivative is -u/y^2-a/(1-y)^2<=-1, and it has maximum zero at y=u. Thus the modulus is bounded by the maximum times exp[-c n(y-u)^2]. Here y-u is a uniformly nonzero constant multiple of cos theta-cos theta_s. On this compact parameter set the squared cosine difference bounds a positive constant times squared distance to the two angles: near either this follows from a uniform positive lower bound for |sin theta_s|, away from both by compactness. Integrating gives

    |C(s)|<=C_I n^(-1/2) exp(n g_a(s))
           <=C_I M_n exp[-b_I' n(1-s)], s1<=s<=1.          (11)

This also proves a uniform positive lower bound on Re B(z), by the local log modulus at s=1. At s=1 the two circle maxima are z and conjugate(z) in Theorem B. They are true complex saddles by (8), and their moduli satisfy |z|^2=a/u, Re z=(1-2a)/(2u). Taylor expanding the logarithm of F_1(z exp(i v))/P(z) near either saddle gives -n B(z)v^2/2+O_I(n |v|^3). There are uniform local analytic log branches because z stays away from 0,1,-1. Off fixed neighborhoods there is an exponential gap by the previous bound. On rescaling v by n^(-1/2), dominated complex Gaussian integration (Re B>0) gives C(1)=2 Re L(z)+o(M_n); the two terms are conjugate, with Gaussian square root having positive real part. Equality in (9) gives exactly |P(z)|=2^(n/2).

For s=1-x/n with x bounded nonnegative, use the same s=1 contour. The multiplier F_s(w)/F_1(w) near each saddle is

    [(1-sw)/(1-w)]^k = exp[a x w/(1-w)+o(1)].

This converges uniformly near the saddle on the shrinking Gaussian scale. Away from the fixed saddle neighborhoods, the exponential gap persists by continuity for bounded x, even where an individual factor vanishes. Hence

    C(1-x/n)=2 Re[L(z) exp(-beta(z)x)]+o(M_n),
    beta(z)=-a z/(1-z),                                   (12)

uniformly on compact x intervals. Directly from the saddle constraints,

    |1-z|^2=2a/u,
    Re beta=-a(Re z-|z|^2)/|1-z|^2=a-1/4>0.

The latter positive slope is essential; applying upper-half deterministic-power localization unchanged would be wrong on the lower half. Since G(1-x/n)/n->4a^2 x-4a uniformly for bounded x, with absolute bound C_I(1+x) on the layer s>=s1, the global envelope (11) dominates the rescaled integral by C_I(1+x)e^-b_I'x. Dominated integration of (12) proves

    C(1)+integral_s1^1 G(s) C(s) ds
      =2 Re[L(z) (1+4a^2/beta(z)^2-4a/beta(z))]+o(M_n).

The parenthesis is (1-2a/beta)^2=(2/z-1)^2. Together with (3),(4),(7),(10) this proves (B). Note that (11) and (12) concern additive saddle terms, so no division by a small signed sum or by its real part occurs.

## 6. Near-central uniformity and crossover

For compact a in (a_c,1/2) away from 1/2, (C) follows immediately from (B),(5) because f(a)<log(2)/2. To include a approaching 1/2, it suffices to treat a in [9/20,1/2]. Take eta=1/50. At s=0 use the fixed coefficient circle r=4: the positive coefficient polynomial at -eta satisfies

    C(-eta) <= 5^(n-k) (1+4 eta)^k 4^(-k).

Its exponential rate decreases with a and is strictly less than log(2)/2 at a=9/20, by the exact inequality 5^11 27^9 < 2^28 25^9. For 0<=s<=eta the literal truncated sum R(s) has |R(s)|<=(s/eta)^2 C(-eta), so its contribution against G is exponentially negligible on the M_n scale. Also C0<=C(-eta), C1<=C(-eta)/eta. On [eta,s1], (9) gives a uniform gap below log(2)/2: g_a is convex in log s, and its left endpoint satisfies g_a(eta)<log(2)/2 by 51^10*50<2^10*50^10, while g_a(s1)<log(2)/2 by the uniform positive derivative near 1. Subtractions C0 and C1 are exponentially negligible on [eta,1], and the small-s truncated bound already handles the singularity. Formula (12) and (11) therefore yield (C) on [9/20,1/2]. The union with compact subintervals below 9/20 gives the full uniform claim. At the center z=i gives exactly the earlier multiplier and sequence; it is not counted again.

Finally, from Stirling (5), W1~a^2 n^2 and Q~a^2 n/(1-2a),

    W1 C1/M_n = J(a) n^3 exp[n(f(a)-log(2)/2)](1+O_I(1/n)).

For k=a_c n+(3/sigma)log n+t with bounded t, Taylor's theorem gives n(f(a)-log(2)/2)=-3log n-sigma t+O(log^2 n/n). The logarithmic subleading atom term is o(M_n); the smooth saddle prefactor converges to A(a_c), while its phase must be retained exactly. This proves (D). More generally when a->a_c and t tends to either infinity, the logarithm of the atom-to-saddle envelope ratio is -sigma t+O((log n+|t|)^2/n)+O(1); the error is o(|t|)+O(1), since t=o(n), so the ratio tends to infinity or zero according to the sign of -t. The error in (B) is then little-o of the larger amplitude. This proves the claimed dominance on each side of the logarithmic crossover.

## 7. Exact sign oscillation at rational density 3/7

Set n=7m,k=3m. Since f(3/7)<log(2)/2, (C) applies. Put w=sqrt(-47), z=(1+w)/8. Exact algebra in Q(w) gives

    v=(1+z)^4((1-z)/z)^3=(-102359+17249 w)/13824,
    v conjugate(v)=128.

Then omega_(7m,3m)=(v/|v|)^m. If v/|v| were a root of unity, so would be q=v/conjugate(v)=(v/|v|)^2. But

    q+q^(-1)=-1753225583/6115295232 in (-1,0).

A sum of two roots of unity is an algebraic integer; if rational it must be an integer (rational-root theorem for a monic integer polynomial). This contradiction proves the angle of v/|v| is irrational modulo 2pi. Integer powers are dense on the unit circle, by the elementary irrational-rotation theorem. The fixed A(3/7) is nonzero: z is nonreal so 2/z-1 is nonzero, and Re B>0. There are thus infinitely many m for which Re[A(3/7) omega] is bounded positively away from zero, and infinitely many for which it is bounded negatively away from zero. The additive o(M_n) in (C) preserves each sign eventually on those subsequences. This gives a rigorous noncentral sign-oscillation theorem, not just numerical evidence or central parity.

## 8. Evidence and limits

The exact rational Lean file `LowerHalfAgent80.lean` in the dossier's sims directory kernel-checks the cleared W1/weight identities, the saddle numerator, circle identity and equality locus, complex real-slope identity and squared multiplier components, exact entropy bracket inequalities, and exact quadratic-field phase, norm and trace. Lean 4.36.0-rc2 Std; no sorry, only the usual propext, Classical.choice, Quot.sound logical axioms for rational algebra, with the small integer entropy bracket axiom-free. The real/complex integrals, Stirling asymptotics, irrational rotation and the uniform analytic limits are proved above, not claimed mechanically formalized. The exact Python diagnostic independently evaluates hypergeometric coefficients and the weighted sum with integer/Fraction arithmetic, then compares the predicted asymptotics numerically; those comparisons are not proof premises.

A75's source fidelity and original threshold are unchanged. The Critic's upper-half real, complex and Airy results are credited; the unweighted Krawtchouk saddle analysis is classical. Our new scope is the lower-half competition between the signed truncation atoms and complex endpoint, the logarithmic shift, the subleading logarithmic atom correction, the lower-half multiplier and uniform central approach, and an exact noncentral sign theorem. Independent persistent review and broader external priority remain pending. No new complete-original count.
