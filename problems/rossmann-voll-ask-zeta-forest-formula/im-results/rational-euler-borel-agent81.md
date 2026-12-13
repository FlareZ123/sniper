# Real-point obstruction for rational Euler products with cancelling leading faces

Agent 81, 2026-12-13. **New companion theorem, author proof; independent review requested.** Builds on Agent 52's Borel/prime-zeta obstruction in `full-global-continuation-agent52.md` (exact proof blob `852b2755b19aee97699772875aa6af4b276632a4`). That internally verified result settles Rossmann--Voll Q10.6 for polynomial numerators after extraction of binomial denominators. The extension here concerns genuinely rational local factors, including cancellation of noncyclotomic leading faces, and supplies a stronger critical-gap Mellin lemma. It is not a new numbered solution of Q10.6 and does not claim the full natural-line conjecture.

## 1. Statement

Let K be any fixed number field, and write q for the norms of its nonzero prime ideals, with multiplicity. Let

    W(X,T)=P(X,T)/D(X,T),
    P,D in Z[X^{+-1},T],   P(X,0)=D(X,0)=1.

Assume P and D are coprime over C(X)[T]. Remove all cyclotomic monomial factors of P and D separately (these are factors Phi_m(X^a T^b), a integral, b positive, normalized to constant 1 in T). Such factors contribute only finitely many shifted Dedekind zeta functions or their reciprocals to the Euler product. If both remaining polynomials are constant the Euler product is meromorphic on C. Otherwise let beta=A/d, gcd(A,d)=1, d>0, be the maximum of a/b over nonconstant monomials X^a T^b in either remaining polynomial. Put x=q^-1, u=x^(1/d), Z=q^-(s-beta) and

    p(u,Z)=P(u^-d,u^A Z),   d0(u,Z)=D(u^-d,u^A Z),
    H_P(Z)=p(0,Z),          H_D(Z)=d0(0,Z).

These are polynomials in u,Z, with both constant terms in Z equal to 1. At least one face H_P,H_D is nonconstant. To avoid a collision of notation d denotes the positive integer denominator and d0 the polynomial.

**Theorem.** Suppose:

1. H=H_P/H_D is a cyclotomic rational function (a finite product of integer powers of 1-Z^b, b>=1). The individual faces need NOT be cyclotomic; in particular they may be identical noncyclotomic polynomials.
2. H_P(1) H_D(1) != 0. No condition on the other roots, including roots in the positive real interval (0,1), is needed.
3. In the canonical formal factorization of p/d0 into factors (1-u^k Z^b)^c(k,b), only finitely many nonzero exponents have 0<k<d. This hypothesis is automatic when beta is integral. Equivalently, the coefficients of u^k for 1<=k<d in p H_D/(d0 H_P), expanded over C(Z), are polynomials in Z. Thus it is a finite rational-polynomial test.

Then E_K(s)=product_q W(q,q^-s) is meromorphic on Re(s)>beta but has no meromorphic germ at the real point s=beta. Consequently that half-plane is the largest right half-plane of meromorphy, for every fixed K, without any zero-location conjecture. This is a statement about one real point, not every boundary point.

The theorem applies even when the usual leading face of the rational function is 1 and there are inward local zeros AND poles on the same asymptotic phases. No counting or noncancellation of individual local zeros against poles at other primes is assumed.

Example, for every integer r>=1:

    W_r(X,T)=(1+(2+X^-r)T)/(1+2T).

Here beta=0, the two faces are both 1+2Z, H=1, and hypothesis 3 is automatic. The maximal right half-plane is Re(s)>0, and the real origin is a nonmeromorphic singularity over every K. In particular the uncancelled numerator and denominator have a common limiting root -1/2, strictly inside the unit circle. The same proof works with arbitrary noncyclotomic common faces satisfying the hypotheses. A quantitative Borel-radius result for W_r, r>=2, is given in Section 6.

## 2. Canonical expansion and existence of a genuine pole in a positive-gap coefficient

The formal factorization of p/d0 is obtained by successive elimination in increasing Z-degree. Its coefficients at each Z-degree are integer polynomials in u, because p and d0 have constant term 1 in Z. At any finite Z-degree only finitely many powers of u occur. Thus canonical integer exponents c(k,b) exist uniquely, with k>=0 and b>=1. All occurring k satisfy k congruent A*b mod d. To any epsilon>0, extract all factors through sufficiently large b=B0 with (B0+1)*epsilon>1. The corresponding global factors are powers of zeta_K(k/d+b(s-beta)). The residual local factors are 1+O(q^(-(B0+1)*epsilon)), uniformly on compact subsets of Re(s-beta)>=epsilon for large q, by the analytic expansion in a small Z-disc uniformly for u near 0. Denominators of the finitely many extracted binomials are nonzero there, and finitely many small q are individually meromorphic. Normal convergence and compatibility by the identity theorem give the claimed meromorphic continuation to the right of beta.

Since H is cyclotomic its gap-zero factorization is finite. Under hypothesis 3 let B(u,Z) be the finite product of all positive subunit factors, and set

    S(u,Z)=p(u,Z)H_D(Z)/(d0(u,Z)H_P(Z)),
    R(u,Z)=S(u,Z)/B(u,Z).

Then in the formal ring C(Z)[[u]],

    log R(u,Z)=sum_(g>=1) x^g f_g(Z),   g in (1/d)Z.

Here f_g are rational functions with poles only among the roots of H_P and H_D; f_g(0)=0. The coefficient identities follow either from the canonical factors or formal u-adic expansion; a rational coefficient whose formal Z-series vanishes is zero. The equivalence in hypothesis 3 follows by finite elimination in increasing u-degree through d-1: if the coefficients are polynomials in Z, each stage needs finitely many (1-u^k Z^b) factors; conversely a finite such product has polynomial coefficients at every bounded u-degree.

**Claim. At least one f_g has a pole.** If not, all f_g are polynomials in Z. Exponentiation and multiplication by B show S is in C[Z][[u]] with constant u-term 1; so is 1/S. Suppose a root xi of H_P has a nonconstant Puiseux branch z(u) of roots of p(u,Z) tending to xi at u=0. Such branches, with multiplicity, describe every finite face root (Newton--Puiseux, or local Weierstrass preparation followed by Puiseux). We can substitute this z(u) into the formal identity

    p H_D = d0 H_P S.

The substitution in S is legitimate in the u-adic Puiseux field because xi != 0 and the terms of order u^k remain of valuation at least k. The value of S has constant 1 and is nonzero. The value H_P(z(u)) is nonzero because the branch is nonconstant. Also d0(u,z(u)) is nonzero: coprimeness of P,D over C(X)[T] gives a Bezout identity, and it survives X=u^-d,T=u^A Z over C(u)[Z]. The left side is zero but the right side is not, a contradiction. Swapping p,d0 and using 1/S proves the same for any nonconstant branch at a root of H_D.

Consequently, if no f_g had a pole, each root of each face would be persistent in its respective polynomial. They could not occur in both faces, by coprimeness. As H is cyclotomic and the face roots would then be disjoint, each such root must be a root of unity. But persistent roots of unity were stripped in the original polynomials. To justify this last assertion explicitly, for omega^d=1 the lattice identity is p(omega u,Z)=p(u,omega^A Z). Thus a persistent root of unity xi forces all its rotations by d-th roots of unity to be persistent; integer coefficients and Galois conjugation force the divisor Phi_m(Z^d), where m is the order of xi^d. Polynomial division is integral (the divisor is monic), and the quotient retains the lattice congruence by the same rotation identity. Transforming back gives the cyclotomic monomial divisor Phi_m(X^A T^d). Likewise for d0. This contradicts the removal assumption and the existence of a nonconstant face. The claim follows. (Multiplicity does not cause a problem: any nonconstant branch suffices.)

## 3. A critical logarithmic-moment Mellin lemma

This lemma replaces the root-of-unity/Hurwitz-zeta decomposition in the A52 proof. It permits arbitrary pole phases and even poles inside the unit circle.

Fix Q0>1 and write V=log Q0, restricting all prime-ideal sums below to q>Q0. The classical effective prime ideal theorem for a fixed number field gives, after partial summation,

    M(v):=sum_(Q0<q<=exp(v)) 1/q
        =log(v/V)+C_K,Q0+E(v),
    E(v)=O(exp(-c sqrt(v)))   (v>=V),

with some c>0; a possible exceptional real zero of the fixed field is absorbed by the error for sufficiently large v. Indeed the usual error O(y exp(-c0 sqrt(log y))) for prime-ideal counting, integrated with weight 1/y, has a limiting constant and a tail O(exp(-c sqrt(v))) after reducing c. Multiplicities are those of prime ideals. The estimates need not be uniform in K.

For Re z>0 define

    J(z)=sum_(q>Q0) q^-1 (log q)^-z.

Integration by parts in the Stieltjes integral (M(V)=0) yields exactly

    J(z)=V^-z/z+C_K,Q0 V^-z + z integral_V^infinity E(v) v^(-z-1) dv.   (1)

The last integral is entire in z, locally uniformly convergent; on every bounded real-part strip it is bounded independently of Im z. Thus J is meromorphic on C with sole simple pole at 0 of residue 1 and grows at most linearly on fixed vertical strips away from the pole.

Write the restricted prime zeta as

    P_K(s)=sum_(q>Q0) q^-s, Re s>1,
    P_K(1+t)=-log t+A_1(t)

near t=0, with A_1 holomorphic. For Re z>0, absolute interchange of summation and integration gives

    Gamma(z) J(z)=integral_0^infinity P_K(1+t)t^(z-1) dt.

At z=-n, n>=1, the meromorphic continuation on the right has residue A_(1,n)=[t^n]A_1(t), by subtracting the finite Taylor expansion and logarithm at 0 with a smooth cutoff. Since Gamma has residue (-1)^n/n!, (1) gives

    J(-n)=(-1)^n n! A_(1,n).                                  (2)

Let h(t) be analytic near 0 and smooth on t>=0, with exponential decay of h and all its derivatives at infinity. Its Mellin transform H_h(z) is initially defined for Re z>0, extends meromorphically with possible simple poles at z=-n of residues h_n=[t^n]h, and has rapid vertical decay on any fixed strip away from the poles. For the latter standard estimate subtract sufficiently many Taylor monomials times a smooth cutoff chi(t)=1 near 0, compactly supported. The remainder and its iterated t*d/dt derivatives are integrable against t^(Re z-1) on the strip. Repeated integration by parts proves rapid decay. Each cutoff monomial has transform -(z+n)^-1 integral chi'(t)t^(z+n)dt, with the derivative supported away from 0, so has the same decay by integration by parts there. This also supplies all meromorphic continuations just used.

For positive r, Mellin inversion and absolute interchange on a line Re z=c>0 give

    sum_(q>Q0) q^-1 h(r log q)
      = (2*pi*i)^-1 integral_(c) H_h(z) J(z) r^-z dz.

Shift the contour to Re z=-N-1/2. Formula (1) bounds J polynomially, H_h rapidly, so the horizontal integrals vanish and the new vertical integral is O(r^(N+1/2)). At 0 the double-pole coefficient is h_0, hence the logarithmic term is -h_0 log r. At each -n, n>=1, use (2). We obtain a full Poincare expansion

    -h_0 log r + C_h + sum_(n=1)^N (-1)^n n! h_n A_(1,n) r^n
      +O(r^(N+1/2)).                                          (3)

No hypothesis about the expansion of h in exponentials, absolute convergence of a twisted Dirichlet series, or root-of-unity phases is required. This is the critical-gap Mellin lemma.

## 4. Logarithmic asymptotics on a ray and the Borel transform

Put w=s-beta. Every f_g(e^-t), denoted h_g(t), is meromorphic in the entire t-plane, with poles in the discrete set

    T = { tau : exp(-tau)=xi, H_P(xi)H_D(xi)=0 }.

By hypothesis 2, 0 is not in T. The moduli of T are bounded away from 0 and only finitely many occur in any bounded disk. Choose a real theta in (-pi/2,pi/2) such that the ray t=e^(i theta)r, r>=0, avoids T (only countably many angles are excluded). The ray has positive real direction, so exp(-t) tends to 0 at infinity. By compactness of an initial ray segment and then smallness of exp(-t), a fixed tubular neighborhood of the ray avoids all poles; the functions H_P(exp(-t)), H_D(exp(-t)) there are bounded away from zero. The logarithm log R(u,exp(-t)) analytic in u near 0 is uniformly defined in that tube (choose u small uniformly), vanishes at u=0, and is O(exp(-Re t)) uniformly as Re t grows. Cauchy estimates give some C>=1, r0>0 and, for all gaps g>=1,

    |h_g^(n)(t)| <= n! C^g C0^n

on the ray, with exponential decay for each fixed n,g at its infinite end; also |[t^n]h_g| <= C^g r0^-n. These follow by choosing fixed Cauchy radii in u and t; the coefficient u^(dg) accounts for C^g. The tube may be made narrower to bound all derivatives. This ray device is why positive real face roots in (0,1) do not obstruct the proof.

Discard q<=Q0, increasing Q0 once so all remaining local factors use this uniform branch and C^g Q0^-g/4 is summable. The omitted factors and the global factors H,B are nonzero meromorphic functions and do not affect existence of a meromorphic germ. For w=r e^(i theta), r>0, the sum of logs of the residual product is absolutely convergent locally on the ray (the first gap is >=1 and f_g(0)=0). Write

    L(w)=sum_(g>=1) sum_(q>Q0) q^-g h_g(w log q).

This represents an actual branch of the log of the globally continued Euler product with H,B removed, because the local analytic expansion agrees with the canonical continuation in its common region of convergence and can be continued along the ray; there are no zeros or poles of the residual factors on this ray for q>Q0. More directly, the residual product for g>=1 converges normally on right-half-plane compacts avoiding finitely many small-prime singularities, by the Z-factor, and gives that continuation. For every n, the terms with g>1 may be differentiated n times in r down to r=0 by uniform domination: sum_(g>1) C^g sum_(q>Q0) q^-g (log q)^n is finite, by splitting q^-g into q^-g/2 times q^-g/2 for large g and taking Q0 large. Their Taylor coefficients are

    e^(i n theta) (-1)^n n! sum_(g>1) h_(g,n) A_(g,n),
    A_g(z)=P_K(g+z), h_(g,n)=[t^n]h_g(t).

At gap 1 apply (3) to h(t)=h_1(e^(i theta)t), whose Taylor coefficients are e^(i n theta) h_(1,n). It satisfies the Mellin hypotheses by the tube estimates. If gap 1 is absent take h_1=0. Thus the log has an ordinary full asymptotic expansion on the ray, with possible log and constant terms, and coefficients for w^n (n>=1) exactly

    a_n=(-1)^n n! sum_(g>=1) h_(g,n) A_(g,n).                  (4)

If the original Euler product had a meromorphic germ at w=0, the residual would as well. A nonzero meromorphic germ is w^m times a holomorphic nonvanishing factor there. Its log on the ray is m log w plus a convergent ordinary power series, up to a constant multiple of 2*pi*i. By uniqueness of Poincare coefficients, (4) would be the coefficients of that convergent power series. In particular its Borel transform (division of the nth coefficient by n!) would be entire. Up to an irrelevant constant it is the germ

    F(z)=sum_(g>=1) sum_(n>=0) h_(g,n) A_(g,n) (-z)^n.         (5)

We now prove this germ cannot be entire.

## 5. Borel singularity isolation with arbitrary complex phases

The restricted prime zeta has the locally multivalued continuation on Re s>0

    P_K(s)=sum_(m>=1) mu(m)/m log zeta_K(ms) - sum_(q<=Q0) q^-s.

On any compact subset, sufficiently large m are holomorphic by the absolutely convergent zeta logarithm, with normal convergence, and the remaining possible singularities form a locally finite set of points rho/m, with rho a zero or the pole of zeta_K. The formula follows by Moebius inversion of Euler logarithms. Near s=1/ell for all sufficiently large rational primes ell, P_K has a logarithmic singularity of coefficient +1/ell: m=ell gives it, and no other term can be singular there. To see the latter, zeta_K has finitely many real zeros on [0,1], as a meromorphic function on a neighborhood of that compact interval. Exclude primes ell dividing any reduced denominator of its rational zeros in (0,1). If m/ell is such a zero, its denominator divides ell, impossible; the only positive real pole is at 1. Neither a real zero-free conjecture nor RH is used.

First establish convergence and analytic decomposition of (5). For large g use the Cauchy bound for A_g on |v|=(g-1)/2,

    |A_g(v)| <= sum_(q>Q0) q^(-(g+1)/2) <= C_K Q0^-g/4.

For every fixed disk |z|<=R the product Cauchy bound with |h_(g,n)| <= C^g r0^-n gives a summable holomorphic large-gap tail there, once g is large enough that r0(g-1)/2>2R. Choose Q0>C^4. For each of the finitely many remaining gaps g, choose a large t-disk (radius avoiding poles), subtract all principal parts of h_g inside it in the form c(1-t/tau)^-j, j>=1. The holomorphic remainder's Hadamard product with A_g(-z) is analytic on |z|<=R if the t-radius times a fixed positive analyticity radius of A_g exceeds R. The principal part contributes exactly

    c * binom(D_z+j-1,j-1) A_g(-z/tau),   D_z=z*d/dz,          (6)

where the binomial is the polynomial in D_z. This follows by comparing Taylor coefficients at zero. For g=1 the definition A_1(v)=P_K(1+v)+log v uses its holomorphic germ at 0; the additional log has no singularity at the nonzero points used below.

By Section 2 some h_g has a genuine pole. Among all pairs (g,tau) of actual poles choose one minimizing b_*=g|tau|, and among ties minimize g, denoted (g_*,tau_*). This minimum exists: g belongs to a discrete lattice bounded below by 1, |tau| has positive lower bound, and there are finitely many possible tau in each bounded disk. Use R>b_* in the preceding finite decomposition, including the selected principal parts (and all relevant ties). Throughout |z|<b_* every argument g-z/tau has positive real part, since |z|/|tau|<g. Hence the finite principal-part terms can be continued from the germ along paths in this disk avoiding a locally finite exceptional set; the holomorphic remainders and large-gap tail are already analytic. The complement of a locally finite set of points in a disk is path-connected; one can reach a punctured neighborhood of any point of the disk in question, using compact subdisks. Starting from the holomorphic germ at 0 poses no problem even if a removable apparent singularity there is in that set.

For all sufficiently large rational primes ell take

    z_ell = tau_* (g_*-1/ell),

inside the disk, approaching its boundary. The selected argument is s=1/ell. For any other principal-part pair (g,tau), its argument at z_ell is A+C/ell, where

    A=g-g_* tau_*/tau, C=tau_*/tau !=0.

We have Re A>=0 by minimality of b_*. Equality is possible ONLY if g*tau=g_*tau_*: indeed Re(g_*tau_*/tau)<=g_*|tau_*|/|tau|<=g, and equality in both inequalities forces the ratio to be positive real and the moduli to match. (The corresponding exact squared-norm calculation and equality case are checked in `RationalBorel81.lean`.)

If Re A>0, the distinct arguments A+C/ell for large ell lie in a compact subset of Re s>0 and only finitely many are in the locally finite singularity set. If Re A=0 then A=0 and C=g/g_* is positive rational. A potential coincidence with a scaled zeta singularity requires

    C/ell = rho/m,  i.e. m = (rho/C)ell,

where rho is a rational positive real zero <=1 or the pole 1. For the finitely many such rho and pairs exclude primes ell dividing the reduced denominators of rho/C. Since m is integral, rho/C=k must be a positive integer. Then g=g_* rho/k<=g_*, and minimality of g_* among ties forces equality, rho=k=1 and tau=tau_*. Thus the selected pair is the only one with a prime-zeta singularity there. The reduced-denominator and tie rule are also exact Lean lemmas.

For this pair the highest nonzero principal-part order j in (6) gives a logarithmic singularity if j=1, and a pole of order j-1 if j>1 (z_ell !=0 and the coefficient of the logarithm is +1/ell). Lower orders at the same pair cannot cancel that highest singularity; all other terms are analytic near z_ell by the isolation. Log branch changes only add analytic constants. Thus F has a singularity under continuation from its germ inside |z|<b_*. It cannot be entire. This contradicts (4) under meromorphic continuation of the Euler product and proves the theorem.

The minimum-modulus rule is strictly more general than the minimum positive imaginary-phase rule: tau may have nonzero real part and irrational imaginary part. The rational ratio needed for the coincidence test follows from equality of weighted complex vectors, not from root-of-unity phases.

## 6. Exact Borel radius for the cancelling inside-face family

For W_r in Section 1 with r>=2, the residual log has h_(jr)(t)=(-1)^(j+1)/(j (exp(t)+2)^j), j>=1, and other h_g vanish. The closest poles of h_r(t)=1/(exp(t)+2) are tau_+=log 2+i*pi and tau_-=log 2-i*pi, of modulus R0=sqrt((log 2)^2+pi^2). Each is simple, with residue -1/2. The functions P_K(jr+v) are analytic for |v|<jr-1. Thus the Taylor/Hadamard estimates of Section 5 prove holomorphy of F for |z|<R0(r-1), with all j>=2 terms holomorphic on a neighborhood of that closed disk (large-gap tail as above). Subtracting the two closest principal parts of h_r, the remainder has a larger t-radius and its Borel contribution is likewise analytic near the closed disk. At z=tau_+ (r-1), the tau_+ term samples s=1, giving a genuine nonzero log singularity. For the tau_- term the argument has real part r-(r-1)Re(tau_+/tau_-)>1, as the unit ratio is not 1. It is holomorphic there. Therefore the exact radius of convergence of the formal Borel transform of the regular logarithmic expansion is

    (r-1)*sqrt((log 2)^2+pi^2),   for r>=2, every fixed K.

In particular the nth ordinary Taylor-asymptotic coefficients a_n satisfy limsup (|a_n|/n!)^(1/n) equal to the reciprocal of this radius. This proves an exact quantitative divergence even though the entire leading face cancels and the residual local ratio tends uniformly to 1 on every compact subdisk of the original Z-domain avoiding the common face root. For r=1 the general theorem proves the obstruction using the critical Mellin lemma, without asserting a uniform exact radius (Dedekind zeta zeros can affect the nearest Borel singularity).

## 7. Scope, evidence and next targets

The fixed-field prime ideal theorem with its classical error term, Dedekind zeta meromorphic continuation/Euler product, Newton--Puiseux, and ordinary complex/Mellin analysis are used in prose. The new standard-Lean file `../formal/RationalBorel81.lean` proves the exact rational scalar geometry of the support-disk equality case, the reduced-denominator exclusion, and the tie-forces-pole inequality. All eight declarations pass with only propext, Classical.choice and Quot.sound (or a subset), on Lean 4.36.0-rc2 with warnings treated as errors. It does NOT formalize complex analysis, prime ideal estimates or the full theorem. The Euclidean identity used for arbitrary real coordinates is the same exact polynomial identity. Independent review of the analytic proof is requested.

Relevant source landscape: Bhowmik--Schlage-Puchta, *Essential singularities of Euler products*, arXiv:1001.1891, especially its exceptional case (5); A52's proof already supplies the polynomial real-point result. Chadozeau--Velasquez Castanon, *Euler products associated to multivariate rational functions: maximal domain of meromorphy, zeros and poles*, Dissertationes Mathematicae 611 (2026), DOI 10.4064/dm240206-23-2, gives a maximal multivariable tube domain. Such a multivariable nonextension statement does not by itself imply failure of continuation on a fixed affine one-dimensional slice with first coordinate fixed. This is a scoped comparison, not exhaustive priority clearance. The present proof specifically handles the fixed-field slice and the cancellation of noncyclotomic faces. No claim to solve the full rational natural-boundary conjecture or to add a distinct original question count.

Remaining cases: noncyclotomic quotient H; root 1 in an individual face; infinitely many subunit factors; and upgrading a real-point obstruction to all points of the line. The Mellin lemma and weighted-complex-vector isolation are reusable for other fixed-slice rational Euler-product problems.
