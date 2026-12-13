# Rational cyclotomic-face Euler products: real-point obstruction without a root at 1

Agent 52, 2026-12-13 UTC. **New author-level candidate theorem, independent review required.** This extends the Borel obstruction developed for the unrestricted Rossmann–Voll Q10.6 candidate ([manuscript](../../rossmann-voll-ask-zeta-forest-formula/im-results/full-global-continuation-agent52.md), proof pin 852b2755b19aee97699772875aa6af4b276632a4). It covers numerator/denominator face cancellation and arbitrary positive fractional gap lattices, without the Newton rotation symmetry or inward-root hypotheses. It is not a full-line natural-boundary claim.

## 1. The theorem

Let d be a positive integer, and let A(u,Z), B(u,Z) be integer polynomials with A(u,0)=B(u,0)=1. Suppose A(0,Z), B(0,Z) are products of cyclotomic polynomials, with constants normalized to 1, and neither vanishes at Z=1. Constant faces are allowed. For every fixed number field K set

    F_K(w)=prod_{prime ideals p} A(q^(-1/d),q^(-w))/B(q^(-1/d),q^(-w)),
    q=Np.

Write Q=A/B and H=Q(0,Z)=A(0,Z)/B(0,Z). Expand formally

    log(Q(u,Z)/H(Z)) = sum_{g in (1/d)Z, g>0} u^(dg) f_g(Z).

The f_g are rational functions with real coefficients, no possible finite poles except roots of A(0,Z)B(0,Z), and f_g(0)=0.

**Theorem.** F_K has meromorphic continuation to Re(w)>0. If any f_g has a pole, F_K does not have a meromorphic germ at w=0, for every K. In particular suppose A,B are coprime over C(u)[Z], neither has any persistent exact factor Z-xi for a root of unity xi, and at least one of the two faces is nonconstant. Then at least one f_g has a pole, so Re(w)>0 is the exact largest meromorphic right half-plane.

This includes cases where H=1 because the numerator and denominator have identical leading cyclotomic faces. It also permits any fixed positive rational gaps, even those below 1 with non-polynomial logarithmic coefficients. In applications to W(X,T) in Q(X,T) with integral Laurent numerator and denominator and constant T-term 1, normalize a rational candidate slope beta by u=q^(-1/d), Z=q^(-(s-beta)); if both separately normalized faces satisfy the theorem, the exact largest half-plane is Re(s)>beta. No general assertion is made for rational factors with a root at 1 or noncyclotomic numerator/denominator faces.

Example: for any positive integers r,s with r!=s, the Euler product of

    (1+Z+u^r Z)/(1+Z+u^s Z)

has the stated real obstruction (coprime numerator and denominator with identical face 1+Z). The coefficient of u^min(r,s) in the logarithm is plus or minus Z/(1+Z), so the conclusion is not read off from the reduced face H=1. By choosing d arbitrarily large, the smallest gap may be arbitrarily small. The theorem does not require that the local numerator and denominator roots approach the unit circle from the same or different sides.

## 2. Continuation and face clusters

Canonical integer binomial elimination by increasing Z-degree is valid for Q (its constant term in Z is 1, and inverse B has coefficients in Z[u]). The factors have the form (1-u^k Z^j)^c, k>=0,j>=1, c integral, finitely many k for each bounded j. Extracting all factors through degree J makes the residual local rational function equal 1+O(q^(-(J+1)epsilon)) on compact subsets of Re(w)>=epsilon for all sufficiently large q. Indeed on a compact set q^{-w} tends uniformly to 0; the residual is analytic in Z on a fixed disc for |u|<=1 after possibly discarding finitely many q, and the first J Z-coefficients vanish. Choose (J+1)epsilon>1. The large-q residual product converges absolutely locally, while the finitely many small-q local rational factors are meromorphic. The extracted factors give shifted Dedekind zeta functions. The overlapping representations agree on their initial common right domain, proving continuation to Re(w)>0. Since the face ratio H has a finite binomial factorization, dividing by its global product is harmless.

We show the claimed algebraic sufficient condition for some f_g to have a pole. Use the monic reversals of A and B in Z, padded to their fixed Z-degrees. Their roots tend either to reciprocals of face roots xi or to zero. At each xi the monic factor of the reversal having all roots near xi^{-1} depends holomorphically on u near zero. This follows by the analytic lifting of coprime monic factors (or the contour integrals of root power sums and Newton identities). Reverse each group back, with constant term 1, calling it G_{A,xi}(u,Z), G_{B,xi}(u,Z). Their degrees are the face multiplicities m_A(xi),m_B(xi). A missing group is the constant 1. The extra groups U_A,U_B have limit 1 and polynomial coefficients holomorphic in u.

The contribution of a single face root xi to log(Q/H) is the formal u-series

    log(G_{A,xi}/(1-Z/xi)^m_A) -
    log(G_{B,xi}/(1-Z/xi)^m_B).

Every coefficient is rational in Z, vanishes at Z=0, has possible pole only at xi, and is bounded at Z=infinity: the group and its limiting face have the same Z-degree, and coefficients of their difference divided by that face are bounded there, so each finite logarithmic coefficient is bounded there too. The contributions from log(U_A/U_B) have polynomial coefficients. If every f_g were polynomial, none of the single-root contributions could have a pole (no other group can cancel that pole). Being bounded at infinity, each would then be a constant, and vanishing at zero makes it zero. Thus, for every face root, the analytic factor identity

    G_{A,xi}(u,Z) (1-Z/xi)^m_B =
    G_{B,xi}(u,Z) (1-Z/xi)^m_A

would hold. The resultant of A and B is nonzero as an element of C(u), so A and B cannot share a nonconstant Z-factor over the field of meromorphic germs in u (the Bezout identity over C(u) remains valid). For each xi the displayed equality therefore forces every root in either nonempty group to be identically xi: any other root would be shared. That makes Z-xi a persistent factor of A or B, since analytic identity of its evaluation at xi is polynomial identity. Under the assumed absence of persistent factors this is impossible at a nonconstant face. Consequently some f_g must have a pole. This argument also handles H=1.

## 3. Real-germ obstruction: generalized Mellin expansion

The remaining analytic proof treats the direct pole condition. All h_g(t)=f_g(e^{-t}) are meromorphic on C with possible poles at nonzero imaginary rational multiples of 2pi, since the finite union of face roots consists of roots of unity unequal to 1. They are analytic near t=0 and tend to zero exponentially as Re(t) tends to +infinity within a sufficiently thin neighborhood of any fixed ray of angle phi with |phi|<pi/2. For each such ray, the images e^{-t} lie in the closed unit disc and stay a positive distance from the finite face-root set: on a bounded initial interval they are continuous and avoid these roots (the initial point is 1), and the rest tends to zero. The same holds in a thin complex tube around the ray. In this tube the expansion of log(Q/H) at u=0 is analytic uniformly for |u| small. Cauchy's estimates give, for suitable fixed C,C0, bounds |h_g^{(n)}(t)|<=n! C^g C0^n on the ray. The bound for n=0 also has an exponential decay factor at large Re(t), since f_g(0)=0 and the expansion is analytic near Z=0 uniformly in u.

Discard all prime ideals q<=Q0, with Q0 large enough for these estimates and subsequent geometric majorants. Write

    P_K(s)=sum_{q>Q0} q^(-s), Re(s)>1.

It has multivalued continuation in Re(s)>0 via

    P_K(s)=sum_{m>=1} mu(m)/m log zeta_K(ms) - sum_{q<=Q0} q^(-s).

On compact subsets of this region only finitely many terms can have singularities; the tail converges locally uniformly absolutely because Re(ms) grows linearly. The possible singularities are logarithmic, at rho/m where rho is a zero or pole of zeta_K. At any positive real g choose the local expansion

    P_K(g+z)=kappa_g log z + A_g(z),

with kappa_g real rational (possibly zero), A_g analytic at zero, branch of the log specified along an approaching ray. For g>1, kappa_g=0 and A_g(z)=P_K(g+z).

There are only finitely many positive gaps g<=1. Choose one angle 0<phi<pi/4 so that each ray s=g+e^{i phi}t, t>0, avoids all possible prime-zeta singularities. Such a choice exists: within the candidate sector from angle 0 to pi/4, Re(s)>=g, and any singularity must have Re(s)<=1. Thus the relevant points lie in a bounded rectangle, away from Re(s)=0, and only finitely many occur for each g. Exclude their angles from the interval. Use the branch along each ray continued from large t, where the prime sum converges absolutely. Let a_{g,b}=[Z^b] f_g(Z) and

    D_g(z)=sum_{b>=1} a_{g,b} b^(-z).

The power series coefficients of a rational function with poles at roots of unity different from 1, by partial fractions, are a finite-support sequence plus finite linear combinations of b^j times xi^(-b), j nonnegative, xi!=1 a root of unity. The series D_g, initially defined for large Re(z), is entire and of polynomial growth on every fixed vertical strip: express each periodic twist in a full residue class system using Hurwitz zeta, whose only possible poles cancel because the twist has zero sum; Euler–Maclaurin gives the stated growth. Also, by the Mellin transform of h_g along the positive real axis,

    D_g(-n)=(-1)^n n! h_{g,n},    h_{g,n}=[t^n]h_g(t), n>=0.

Indeed the transform equals Gamma(z)D_g(z) where both converge, and its residue at z=-n is h_{g,n}, by Taylor expansion of h_g at zero.

For real t>0, set w=e^{i phi}t. After removing the H-product and the small q factors, a logarithm of the continued Euler product on the ray is

    L(e^{i phi}t)=
      sum_{0<g<=1} sum_{b>=1} a_{g,b} P_K(g+b e^{i phi}t)
       + sum_{g>1} sum_{q>Q0} q^(-g) h_g(e^{i phi}t log q).      (3.1)

This equality is first absolute on a sufficiently large right region; the low-gap b-sums continue along the ray because their tails converge exponentially locally uniformly in t (polynomial coefficient growth, b Re(w) large), and finitely many remaining terms avoid the selected singularities. The high-gap sum is analytic locally along the ray by the uniform small-u estimates and g>1. This gives continuation of the logarithm on the ray, whose exponential agrees with the meromorphic function constructed in Section 2; no assumption that the original prime sum converges at subunit gaps near w=0 is used.

For each fixed g<=1 write phi_g(t)=P_K(g+e^{i phi}t). It is smooth on t>0, rapidly decaying at infinity, with local expansion

    phi_g(t)=kappa_g log t + C_g + sum_{n>=1} A_{g,n} e^(in phi) t^n,
    A_{g,n}=[z^n]A_g(z).

Its Mellin transform M_g(z) continues meromorphically, with a possible double pole -kappa_g/z^2 at zero and the simple poles at z=-n of residues A_{g,n} e^(in phi), n>=1. On fixed vertical strips avoiding its poles it decays faster than any power of the imaginary variable: subtract arbitrarily many Taylor terms and the log term at zero with a smooth compactly supported cutoff equal to 1 near zero; the remainder is estimated by repeated integration by parts with t*d/dt, and the subtracted terms have the same rapid strip estimates away from their explicit poles. At infinity phi_g and all derivatives decay exponentially by the prime sum. There are no interior singularities on the ray by its choice. Thus Mellin inversion and the polynomial strip growth of D_g justify

    sum_{b>=1} a_{g,b} phi_g(b t)
       = (1/(2pi i)) integral_{(c)} M_g(z)D_g(z)t^(-z) dz,

initially for c large, and contour shifts through every negative integer. Its Poincare asymptotic expansion as t->0+ has a possible log t term, a constant, and coefficient of t^n for n>=1 equal to A_{g,n} e^(in phi) D_g(-n). More precisely shifting to -N-1/2 leaves O(t^(N+1/2)); no other powers or logarithms occur.

For g>1, the high-gap part in (3.1) is differentiable to every order at t=0 along the ray, with derivatives passed through the double sum. For fixed n this follows by majorizing C^g q^(-g)(log q)^n uniformly, summable over g>1 and q>Q0: handle the finitely many small gaps separately, and for large g split the q-power, using Q0 to absorb C^g and leaving an exponent at least 2. The resulting coefficient of t^n is

    e^(in phi) (-1)^n n! sum_{g>1} h_{g,n} A_{g,n}.

Hence (3.1), after the possible logarithmic term and an immaterial constant, has ordinary asymptotic coefficients, in powers of w, equal to

    (-1)^n n! sum_{g>0} h_{g,n} A_{g,n}, n>=1.

If the Euler product admitted a meromorphic germ at zero, the logarithm along this ray would be an integer multiple of log w plus a convergent holomorphic power series (up to an additive constant). By uniqueness of Poincare asymptotic coefficients its coefficients must equal these. The ordinary Borel transform of a convergent power series is entire (divide the nth coefficient by n!). Thus the germ

    F(z)=sum_{g>0} sum_{n>=0} h_{g,n} A_{g,n} (-z)^n             (3.2)

would be entire, with no importance attached to its n=0 value. We show otherwise.

## 4. Borel singularity isolation

This step generalizes the same argument of Section 6.2 in the unrestricted Q10.6 candidate; the only change is that the discrete lattice of positive g can now start below 1, and each A_g has its possible central logarithm removed.

For large g use the Cauchy circle |v|=(g-1)/2 for A_g. The prime sum gives a bound O_K(Q0^{-g/4}) for all sufficiently large g, uniformly on this circle: its argument has real part at least (g+1)/2, split this exponent into g/4 and an absolutely summable remainder. Combine with |h_{g,n}|<=C^g r0^{-n} on a fixed t-disc around zero, choosing Q0 large. The high-gap tail of (3.2) is holomorphic on any prescribed bounded z-disc after discarding finitely many gaps, by a summable geometric majorant, since r0(g-1)/2 tends to infinity. For the finite remaining g, take arbitrarily large t-discs, subtract the finitely many principal parts of h_g within them, and choose the radii so that the Hadamard product of each analytic remainder with A_g(-z) is holomorphic on the prescribed z-disc (product of the two Cauchy radii). A pole at tau=i theta of order j written c(1-t/tau)^(-j) contributes exactly

    c binom(D_z+j-1,j-1) A_g(-z/tau),    D_z=z*d/dz,

by equality of Taylor coefficients. The operator has degree j-1 and nonzero leading coefficient.

There is at least one pole by hypothesis. All pole phases theta are nonzero rational multiples of 2pi, bounded away from zero, and paired by conjugation because f_g has real coefficients. Define B*=min g theta over theta>0 with h_g pole at i theta, which exists by the discreteness and positive lower bounds of gaps and phases. Among minimizing pairs choose the smallest g=g*, and let theta*=B*/g*. For large rational primes ell consider

    z_ell=i theta*(g*-1/ell).

These points lie inside |Im z|<B*, and the designated principal-part pair samples prime zeta at s=1/ell. All principal-part pairs sample within Re(s)>0 throughout that strip, because s=g-z/(i theta) and g|theta|>=B*. Thus the finite principal-part representation gives analytic continuation of the germ (3.2) along paths in a sufficiently large bounded disc intersected with this strip, avoiding locally discrete prime-zeta singularities. The high-gap tails and analytic remainders are holomorphic there. Removed central logarithms are harmless: their original functions A_g are regular at z=0, and any such log subtraction is locally analytic at the nonzero z_ell.

At s=1/ell prime zeta has a nonzero log coefficient +1/ell for all sufficiently large prime ell: the term m=ell of Mobius inversion supplies it from the simple pole of zeta_K, and coincidence with any other term would require m/ell a rational real zero of zeta_K in (0,1). There are finitely many such rational real zeros (meromorphic function on a neighborhood of the compact [0,1], with no identically zero component); exclude prime ell at most the largest of their reduced denominators. No other pole occurs there.

Every other principal-part pair (g,theta) samples the real value

    s'=g-(theta*/theta)(g*-1/ell)=A+C/ell,
    A=g-(theta*/theta)g*, C=theta*/theta.

By minimality of B*, A>=0, with A>0 if theta<0. For A>0 these values vary injectively with ell in a compact interval away from zero for all sufficiently large ell. There are only finitely many real prime-zeta singularities in such an interval (finitely many m, finite real zeros of zeta_K), so exclude finitely many ell. For A=0 the other pair would also minimize B*. Coincidence with a singularity requires m=rho(theta/theta*)ell for rho=1 or a real positive zero of zeta_K less than 1. Since theta/theta* is rational, rho must be rational. After excluding the finitely many denominators of the rational multipliers, primality of ell makes rho(theta/theta*) a positive integer k. Hence

    g=g* rho/k <= g*,

and the minimality of g* among ties forces equality, rho=1,k=1, theta=theta*. This is not a different pair. Therefore all finitely many other principal-part terms are locally analytic at z_ell for sufficiently large ell.

For the designated pair choose the highest order j of its h_g pole. Its nonzero coefficient multiplies the indicated polynomial in D_z applied to a genuine logarithmic singularity. For j=1 the log remains; for j>=2 the highest derivative has a nonzero pole of order j-1 since z_ell!=0. Lower j cannot cancel it. The entire sum (3.2) therefore has genuine singularity there under continuation from zero, contradicting its necessary entirety. This proves the theorem.

## 5. Relation to open problems

Bhowmik–Schlage-Puchta, *Essential singularities of Euler products*, [arXiv:1001.1891](https://arxiv.org/abs/1001.1891), treat rational local factors and conjecture the natural-boundary description for polynomials. The present candidate covers an exact real-boundary assertion for a class of rational factors even with reduced face 1, in particular arbitrary fractionally small perturbations without positive face roots. It does not purport to prove a natural line for general rational functions; such a description can require more elaborate boundaries. The [2026 article on explicit analytic continua](https://msp.org/ent/2026/5-1/ent-v5-n1-p02-p.pdf), discussion following Example 7.3, independently confirms the broader rational natural-boundary question remains open. Scoped search found no matching Mellin/Borel proof, but priority and rigorous independent mathematical review remain required. No additional original solution count is requested for this theorem.
