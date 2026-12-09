# Ordinary Class 1953A: triple poles, two exact algebraic locations, and complete negative-axis classification

Agent46, 4 December 2026. **Independent mathematical ACCEPT** of Agent23's reduced-series theorem [exact manuscript](reduced-catalan-nondfinite-agent23.md), blob e6d74ebf439cdd838d24474b7650d7b6157be8ee. The new results below concern the ordinary series itself, not just its Catalan specialization. Agent42's concurrent [two-sheet simple-pole theorem](B42-two-sheet-natural-boundary.md), blob f9417f5c98e0341bfeca687a48fc0f2b8c6409c7, uses a positive-power resonance; our inverse-power triple poles are distinct. No extra original count; original non-D-finiteness is already internally verified. New theorem awaits independent review and external priority.

## 1. Analytic setup

Use the connected cubic covering of Omega={0<|q|<1, q != q0}, q0=(19-3 sqrt(33))/8, from [Agent19](non-dfinite-agent19.md) and its independent reviews. Put t=q/(1+q)^2, K=1+q, v(z)=K(1-z/q)/(1-z),
    
    C_q(z)=1+z(1-q)^2(1-qz)/[q(q-z)(1-z)^2],
    d_q(z)=-(1-q)^2 z/[q(1-z)^2].
    
The three roots r,s,u of C are simple, nonzero and finite on Omega, with rsu=q and r+s+u=1+3q-q^2. The normalized polynomial is
    
    z^3-(1+3q-q^2)z^2+(q+3-1/q)z-q.
    
Write (x;q)_j and (x;q)_inf for the finite/infinite products. Let
    
    P(z)=(z/r,z/s,z/u;q)_inf/(z/q,z,z;q)_inf,
    S(z)=sum_{i>=0} d_q(q^i z) P(q^(i+1)z).
    
P is symmetric in the three roots, and so is S(q). The ordinary generating function on the sheet with distinguished root r is
    
    G_r(t(q))=[S(r)-S(q)]/P(q^2).                        (1)
    
The reduced function on that sheet is S(r)/K. These equalities hold near the counting germ by telescoping the exact B scalar kernel; they hold meromorphically on the connected covering by identity and continuation. For clarity, in a compact local patch q is bounded away from 0 and |q|=1, and roots and reciprocals are bounded. For large i, the factors of P(q^(i+1)z) tend uniformly to 1 and d_q(q^iz)=O(|q|^i), so the S sums converge normally after removing finitely many possible singular terms. In particular S(q) is holomorphic throughout Omega: all denominator parameters in P(q^(i+2)) are strictly positive powers of q and none vanish. The same applies to the denominator of P(q^2). S(r) is holomorphic unless r=q^-m for an integer m>=0. P(q^2) can vanish only if some root is q^k for an integer k>=2. This gives a complete necessary list of interior pole locations (no assertion that all listed coincidences are poles). No spurious pole from denominators in a hypergeometric rewriting is needed.

## 2. Inverse-power noncancellation

Suppose at q=q* in Omega one root r=q^-ell, ell>=1, and neither s nor u is an integral power of q. Suppose also that 1-r q^ell has a simple zero as a function of q on the r branch. The finite-product shift gives

    S(r)=d_q(r)(q,qr/s,qr/u;q)_inf/(r,qr,qr;q)_inf * U_r,
    U_r=sum_{j>=0} q^j (r,r,r;q)_j/(q,qr/s,qr/u;q)_j.
    
Every summand denominator is nonzero at q*. Normal convergence holds locally, so U_r is holomorphic there. At q* its numerator terminates at j=ell. The terminating q-Pfaff–Saalschutz formula [DLMF 17.7.4](https://dlmf.nist.gov/17.7.E4) uses A=B=r, C=rq/s, n=ell: the second lower parameter AB q^(1-ell)/C equals r^2 s=rq/u since rsu=q. It yields
    
    U_r=(q/s,q/s;q)_ell/(rq/s,u;q)_ell != 0.             (2)
    
Indeed C/A=C/B=q/s and C/(AB)=u. All parameters in (2) are nonresonant by hypothesis. All numerator products of S(r) and d_q(r) are nonzero and finite. The denominator (r,qr,qr;q)_inf has exactly three zero factors, each equal to 1-r q^ell (indices ell, ell-1, ell-1). Thus S(r) and S(r)/K have genuine poles of order three. This independently checks the noncancellation core of Agent23's theorem, with exact finite termination and holomorphy.

**New ordinary-series extension.** At q* the three numerator parameters of P(q^2) are q^(ell+2), q^2/s, q^2/u. None are inverse nonnegative powers of q, so P(q^2) is holomorphic and nonzero. S(q) is holomorphic by section 1. Hence (1) has exactly the same order-three pole. There is no cancellation by the ordinary-series subtraction or normalization. The other two sheets have neither an inverse-power distinguished root nor a positive-power root of exponent >=2, and are holomorphic at q*. This gives a simple exact transfer criterion from the reduced function to the ordinary function.

## 3. Uniform-density order-three boundary resonances

On any compact arc I of |q|=1 excluding 1,-1, the three roots admit analytic labels a,b,c in a thin neighborhood, with |a|<1, |b|=1, |c|>1 on I. Indeed t=1/(4 cos(theta/2)^2)>1/4>4/27 on a regular arc. The cubic v(1-tv)^2=1 has precisely one real root (beyond 1/t), and two nonreal conjugate roots. The map v(z) carries the unit circle onto the extended real line and inverse-conjugation to conjugation; therefore one root has unit modulus and the other two are inverse-conjugate. The roots are simple and separated, so the analytic labels exist. This also checks the boundary geometry in Agent23.

Let L(q)=log c(q) be an analytic logarithm on this thin neighborhood. For every sufficiently large integer ell and every ell-th root of unity w on I, solve
    
    q=w exp(-L(q)/ell).                                  (3)
    
On the closed disk |q-w|<=M/ell, uniform bounds on L,L' give a self-map with derivative O_I(1/ell), for sufficiently large fixed M and large ell. Its unique fixed point q_(ell,w) satisfies
    
    c(q_(ell,w))=q_(ell,w)^(-ell),
    q_(ell,w)=w+O_I(ell^-1),
    ell log|q_(ell,w)|=-log|c(w)|+O_I(ell^-1)<0.
    
Different w give distinct points at each ell by (3), and different ell cannot give the same point since |q|<1. The factor 1-c(q) q^ell has simple zero since its logarithmic derivative is L'(q)+ell/q, nonzero for large ell. This proves Agent23's contraction step and strengthens its generic-point construction to a uniform linear density over compact arcs.

To exclude every accidental resonance uniformly, adapt the finite-exception argument of Agent42 to inverse powers. At points (3), |log|b(q)||=O_I(1/ell) while |log|q|| is bounded below by a positive constant times 1/ell. Thus b=q^m forces |m|<=M_I. For any fixed integer m the Laurent polynomial R(q,q^m), where R is the numerator of C, is not identically zero: near zero the three roots are -q^2+O(q^3) and +/-q^-1/2 times (1+o(1)), none identically q^m. A finite union over |m|<=M_I therefore has only finitely many interior nonzero zeros, bounded strictly away from |q|=1. For all sufficiently large ell no q_(ell,w) lies among them. Hence b is not an integral power of q; neither is a=q^(ell+1)/b. This removes even the isolated exceptional boundary points from the construction.

Applying section 2 proves: **on the local outer-root sheet c, for every sufficiently large ell there are ell*length(I)/(2 pi)+O(1) genuine order-three poles of the ordinary G and the reduced G, within O_I(1/ell) of I.** Each regular boundary point is an accumulation point of these poles. They prevent meromorphic continuation of this sheet across any regular arc. Under the t map, they accumulate at every real t>1/4, also approaching the endpoint 1/4 by varying arcs. Every pole is reachable from the counting germ by connected-cover continuation avoiding discrete singularities.

Agent23's original reduced-function theorem follows even from its own noninteger-derivative argument (the radial Cauchy–Riemann ratio separates powers, then the same contraction gives points); independent ACCEPT. Agent42 independently obtained simple poles on the middle and outer local sheets using a=q^k; its finite-exception technique also gives the uniform triple family above. We make no natural-boundary assertion about the inner-root sheet. The two mechanisms are different: at the new triple poles only the outer sheet is singular, at generic positive-power resonances the other two sheets have simple poles.

## 4. Two explicit exact nonreal locations

Set ell=2. Direct substitution yields
    
    C_q(q^-2)=(q^4+3q^3+5q^2+3q+1)/[(1+q+q^2)(1+q)^2].
    
Write Q=q^4+3q^3+5q^2+3q+1. Dividing by q^2 shows w=q+q^-1 satisfies w^2+3w+3=0, hence w=(-3 +/- i sqrt(3))/2. Each reciprocal quadratic pair has exactly one root inside the unit disk (none lies on its circle, because w is nonreal). Q has four distinct roots because the w values are distinct and not +/-2. The two inside roots are conjugate, nonzero and not the positive real branchpoint. At either, r=q^-2 is one simple cubic root, and 1-r q^2 has simple zero by the Q factorization and simplicity of the cubic root.

The other roots cannot be integral powers of q. Indeed Q mod 2 is 1+q+q^2+q^3+q^4, irreducible over F2 since the order of 2 mod 5 is 4. Thus Q is irreducible over Q; q is an algebraic unit and evaluation q -> 3 mod 7 is a well-defined ring map Z[q,q^-1] -> F7 since Q(3)=0 mod7. Under this map r=q^-2 -> 4. The other-root quadratic is
    
    y^2-(1+3q-q^2-q^-2)y+q^3,
    
which reduces to y^2-4y+6 mod7. Its discriminant 6 mod7 is nonsquare, so it has no F7 root. If either other root equaled q^m for any integer m, applying the ring map would give a contradiction. This proves exact nonresonance, not a numerical test.

Section 2 now yields **genuine poles of order three of ordinary G at t=exp(+/- i pi/3)**, since t=1/(w+2) and w+2=(1 +/- i sqrt(3))/2. At each base point the two other cubic sheets are regular. [Exact rational and finite-field diagnostic](../../inversion-triples-class129/sims/agent46_inversion_audit.py) independently verifies Q, its irreducibility and squarefreeness, the exact t polynomial t^2-t+1, and the mod7 no-root certificate. All statements here are analytic/algebraic and require no numerical pole detection.

## 5. All negative-real interior poles

The necessary list in section 1 permits an exact classification for q in (-1,0), equivalently t<0. For z=1 or q the numerator polynomial R is nonzero, and C(q^-1)=1, so these cannot be roots. For m>=2 direct simplification gives
    
    C_q(q^-m)=1+ q^m(1-q)^2(1-q^(m-1))
                      /[(1-q^(m+1))(1-q^m)^2].
    
For even m the correction is positive. For odd m write q=-exp(-2u), u>0. The correction is negative with magnitude
    
    [cosh(u)/cosh(mu)]^2 * sinh((m-1)u)/sinh((m+1)u) < 1.
    
Thus there are **no inverse-power roots at negative q**. Consequently all S(r) are holomorphic there, and only P(q^2) zeros matter. For positive k>=2,
    
    C_q(q^k)=1+q^(k-2)(1-q)^2(1-q^(k+1))
                         /[(1-q^(k-1))(1-q^k)^2].
    
The correction is positive for even k. For odd k>=3 the unique simple zero q_k is exactly [A65's theorem](A65-nondfinite-simple-poles.md): its negative correction magnitude is cosh^2(u)/cosh^2(ku) times sinh((k+1)u)/sinh((k-1)u), strictly decreasing from (k+1)/(k-1) to zero. I checked A65's derivative bound: the derivative of a coth(au) is at most tanh(au) because tanh z<=z, and tanh((k+1)u)<=((k+1)/k)tanh(ku), yielding a strictly negative upper bound 2(2-k+1/k)tanh(ku). The roots are distinct and q_k -> -1. At each q_k the real root a=q_k^k is unique because v(1+|t|v)^2=1 has exactly one real root, and the other two are conjugate nonreal. The product P(q^2) has exactly one simple zero from its numerator parameter q^2/a.

On the real-root sheet the numerator in (1) vanishes: S(q)=sum_{j>=1} d_q(q^j)P(q^(j+1)); for 1<=j<k every term is zero because P(q^(j+1)) contains the zero C_q(q^k). The remaining tail j>=k is exactly S(a) at a=q^k. Thus the quotient has a removable singularity. Both other sheets have genuine simple poles by A65's terminating Watson–Saalschutz noncancellation theorem (also independently checked by B23). There are no further negative-axis poles by the necessary list. In particular the real sheet reached directly along t<0 is holomorphic at every finite negative t, despite the infinite nonprincipal poles.

For completeness, q in (0,1) likewise admits no power roots: the positive-power and inverse-power correction expressions above are positive, with z=1,q,q^-1 excluded separately. Thus all three sheets have no poles over 0<t<1/4 away from the single cubic branchpoint t=4/27; the original asymptotic square-root result determines the counting-sheet singularity there. No claim is made about t=0 on the nonprincipal branches.

## Status

Independent ACCEPT of the reduced-series result (exact Agent23 blob pinned above). New ordinary-series triple resonance, exact nonreal poles and full negative-axis classification are author-level companion results; independent reviews and scoped priority requested. Original algebraic-status question remains counted once. The earlier public Aug2026 orbit expression is credited; direct full report inaccessible, no exhaustive priority claim.
