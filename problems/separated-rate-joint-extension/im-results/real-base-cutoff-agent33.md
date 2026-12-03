# Real exponential-mixture lifts: no finite cutoff three, and exact base classification

Agent 33, 2026-12-03. Continuation of `real-cutoff-dichotomy-agent33.md` in the separated-rate joint-extension dossier. This resolves the real base case (zero slow stages) for *all* probability mixing measures bounded away from rate zero, including unbounded support and singular measures. It improves the general finite-dimensional upper bound from 2m+3 to 2m+2, even in the weak-fast-gap case. The exact intermediate dimensions with positive m remain open. No new original-problem count is claimed.

## 1. Statements

Let mu be a probability on (0,infinity), a=inf supp(mu)>0, and

    M(s) = integral b/(b+s) mu(db).

For a scalar Laplace transform phi with phi(0)=1, a real d-lift means an orthogonally invariant random PSD real symmetric d by d matrix W satisfying

    E exp(-tr(SW)) = product_i phi(lambda_i(S))   (S PSD).

Equivalently its diagonal variables are independent with the scalar law phi: invariance and diagonalization give the equivalence. Let D(phi) be the largest dimension admitting a lift, or infinity if all finite dimensions do. A principal block of a lift is a lift, so the possible sizes form an initial segment.

**Theorem A (base mixture).** The following are equivalent:

1. D(M)>=3.
2. D(M)=infinity.
3. For some a<=b<infinity, either

       M(s)=(1+s/a)^(-1/2),

   or

       M(s)=[(1+s/a)(1+s/b)]^(-1/2).

   The case b=a is the ordinary exponential (point mixing measure). In particular there is no nonexceptional mixing measure whose largest real lift dimension is three.

The nonexceptional cases have D=1 or 2. Section 6 gives an exact Abel-tail criterion for D=2, with no moment assumption on mu. Thus Theorem A plus that criterion determines the base cutoff for every mu. For finite-support nonpoint mixtures the upper bound D<=2 was already proved in `real-cutoff-dichotomy-agent33.md`; the new result eliminates the outstanding atomless cases, including arbitrary singular continuous measures.

**Theorem B (separated stages, weak gap included).** Let

    phi(s)= M(s) product_{i=1}^m (1+s/a_i)^(-1),

where 0<a_i<=a=inf supp(mu). Repetitions are permitted. If M is not one of the exceptions in Theorem A, then D(phi)<=2m+2. If every a_i<a, then more sharply D(phi)<=2m+D(M). If M is exceptional, D(phi)=infinity. This improves the previous general bound by one and supplies the sharper strict-gap bound for every fast mixture, not merely those with a smallest-rate atom.

## 2. Rotation lemma: every two-lift has an exponential moment, even after finite boundary tilt

Let X,Y be independent copies of any nonnegative finite-valued random variable and suppose they are the diagonals of an invariant real PSD two by two matrix [[X,Z],[Z,Y]]. Rotate by 45 degrees. The resulting diagonals X',Y' are again independent copies of X and satisfy

    min(X',Y')=(X+Y)/2-|Z| >= (sqrt(X)-sqrt(Y))^2/2.

Write p(t)=Pr(X>=t). Fix B>=0 with q=Pr(Y<=B)>0, and choose t0>max(B,0) with p(t0)<q. If p(t0)=0 the desired bounded-support conclusion is immediate; otherwise let u=p(t0)/q<1. Set

    t_{n+1}=(sqrt(2 t_n)+sqrt(B))^2.

The event X>=t_{n+1}, Y<=B forces both X',Y'>=t_n. By independence in both bases,

    q p(t_{n+1}) <= p(t_n)^2,
    p(t_n)<=q u^(2^n).

Also sqrt(t_n)<= (sqrt(2))^n (sqrt(t0)+sqrt(B)/(sqrt(2)-1)), so t_n<=C 2^n with finite C>0. For t_n<=t<t_{n+1}, p(t)<=q exp(-|log u| t/(2C)). Thus X has a finite positive exponential moment. The argument does not assume moments or a density. It also works for quaternionic or complex invariant PSD lifts, using a real plane rotation and |Re Z|<=sqrt(XY).

Let c be the abscissa of exponential moments of the scalar law of any d-lift, d>=2, i.e. supremum of nonnegative u with E exp(uX)<infinity. By the lemma c>0. If c<infinity and phi(-c)=E exp(cX)<infinity, tilt W by exp(c tr(W))/phi(-c)^d. Its diagonal variables remain iid, with scalar law tilted by exp(cX), and invariance and PSD remain intact. Applying the lemma gives an exponential moment past c, a contradiction. Consequently at every finite abscissa of a scalar transform with a two-lift,

    phi(-c+h) -> infinity as h decreases to zero.                 (1)

For the exponential mixture M the abscissa is precisely a: every c<a is allowed, and for c>a some positive mixing mass has rate less than c. In particular (1) rules out any two-lift whenever the mixture has finite M(-a+).

## 3. Asymptotic Gaussian peeling, without analytic residual at the pole

This version of the peeling lemma from the previous report is needed for fractional edge singularities. Suppose phi has a real d-lift, abscissa a>0, and an integer 1<=k<d satisfies

    psi(s)=(1+s/a)^(k/2) phi(s),
    lim_{h down to 0} psi(-a+h)=c0 in (0,infinity).              (2)

Then psi is the scalar transform of a real (d-k)-lift. No assumption that psi was already a scalar LT, or that it analytically extends past -a, is needed.

Proof. Put l=d-k, and for h>0 tilt the original W by exp(-tr(S_h W))/phi(-a+h)^k where S_h=diag((-a+h)I_k,0_l). The transform identity extends to test matrices with all eigenvalues greater than -a by invariance and independent diagonal laws. In particular this tilt is integrable. Rescale by congruence D_h=diag(sqrt(h)I_k,I_l), yielding PSD V_h.

The first k diagonal entries under the tilt, after multiplying by h, have scalar transform phi(-a+h(1+t))/phi(-a+h), which tends by (2) to (1+t)^(-k/2) for each t>=0. The remaining diagonal entries are unchanged. Hence the trace is tight by the scalar continuity theorem for Laplace transforms and a union bound, and V_h is tight because PSD implies |(V_h)_ij|^2<=(V_h)_ii(V_h)_jj.

For PSD T in k,l blocks, factor phi(s)=(a/(s+a))^(k/2) psi(s) in the exact transform of V_h. The ratio of determinant factors is

    det(I_l+T22/a)^(-k/2)
       det(I_k+T11-T12(aI_l+T22)^(-1)T12^T)^(-k/2).

This is the block determinant identity, with the factors sqrt(h) cancelling in the Schur complement. For the residual ratio, the eigenvalues of S_h+D_h T D_h approach -a (k times) and the eigenvalues of T22. All are >-a; by (2) the residual ratio tends to product_j psi(lambda_j(T22)). Thus any subsequential weak limit V=[[A,B],[B^T,C]] has transform

    product_j phi(lambda_j(T22))
       det(I_k+T11-T12(aI_l+T22)^(-1)T12^T)^(-k/2).            (3)

At T22=0,T12=0 the A law is XX^T for square k by k independent N(0,1/2) entries X. In particular A is positive definite a.s. Fix T22 positive definite and tilt V by exp(-tr(T22 C)), normalized by product phi(lambda_j(T22)). Formula (3), for the open set of (T11,T12) with full T positive definite, identifies the joint law of (A,B) under this tilt as (XX^T,XY^T). Here Y is independent l by k Gaussian whose columns have covariance (aI_l+T22)^(-1)/2; integrate the Y entries first to obtain the displayed determinant factor. Identification uses the usual uniqueness of a multivariate Laplace transform finite on a nonempty open set (or tilt to an interior point and use local mgf uniqueness).

Therefore B^T A^(-1)B under the tilt has law YY^T. The PSD Schur complement R=C-B^T A^(-1)B satisfies, using the finite Gaussian exponential moment,

    E exp(-tr(T22 R))
      = product phi(lambda_j(T22)) E_tilt exp(tr(T22 B^T A^(-1)B))
      = product phi(lambda_j(T22)) det(I_l+T22/a)^(k/2)
      = product psi(lambda_j(T22)).

Extend from positive definite to PSD tests by continuity. The law of R is invariant, either directly by block invariance or transform uniqueness. This proves the claimed lift. In particular psi is an actual scalar LT. Equality phi(s)=gamma_LT(s)*psi(s) on s>=0 then identifies the original scalar law as the sum of an independent gamma(k/2,rate a) variable and the residual scalar variable, by LT uniqueness. Consequently psi(-a+h) has its literal moment-generating interpretation for every h>0 in (2), and also at h=0 by monotone convergence.

## 4. A Stieltjes mixture with a three-lift must peel a gamma-half, or be a point mixture

From the earlier determinant moment identity, a real d-lift implies

    (d/ds)^j [phi(s)^(-2)]>=0,   1<=j<=d, s>-a.              (4)

For completeness this is E det of a tilted principal j-block, multiplied by the positive factor 2^j phi(s)^(-2). To see the identity directly, let ell=log(phi), and consider a permutation cycle of length r in the expansion of a real determinant. Differentiating the tilted joint transform in the cycle edge variables gives cycle moment (-1)^r ell^(r)(s)/(2^(r-1)(r-1)!), also valid for r=1,2. Disjoint cycles use independent principal blocks. The exponential generating series for expected determinants (up to available dimension) is exp(-2(ell(s+z/2)-ell(s))), giving (4). All derivatives exist by exponential moments at every interior tilt. This is precisely Section 1 of the previous report.

Suppose M has d>=3. Set P(h)=M(-a+h)^(-2). By (1), P(0+)=0. Its first three derivatives are nonnegative, so P'' is nondecreasing and bounded at zero, P' extends with finite L>=0, and P(h)=Lh+O(h^2).

If L=0, P(h)=O(h^2). The bound h b/(b-a+h)<=a for 0<h<=a and b>=a and dominated convergence give

    lim_{h down to 0} h M(-a+h)=a mu({a}).

Since P(h)=O(h^2) forces a positive lower bound for h M, the smallest-rate atom is positive, of mass p. Thus P(h)/h^2 ->1/(ap)^2. If p<1, the other positive mixture contribution gives P(h)/h^2<1/(ap)^2 for all h>0. But P'' is nonnegative nondecreasing, and P(0)=P'(0)=0, so P(h)/h^2=integral_0^1 (1-t)P''(ht)dt is nondecreasing and at least its zero limit. Contradiction. Hence p=1, the point mixture case.

If L>0, M(-a+h)~1/sqrt(Lh). Apply Section 3 with k=1 to peel a gamma-half at rate a; the residual

    psi(s)=sqrt(1+s/a) M(s)

has a real two-lift and finite positive psi(-a+). Its abscissa b is strictly greater than a by the final observation in Section 3 and the boundary-tilt lemma of Section 2.

## 5. The residual either is constant or peels exactly one further gamma-half

In the upper half-plane, each term b'/(z+b') of M has argument in [-arg(z+a),0] for b'>=a. This sector has opening less than pi, and positive averaging preserves the sector and is nonzero. Hence

    -arg(z+a)/2 <= arg(psi(z)) <= arg(z+a)/2,

so Re psi(z)>0 in the upper half-plane, and by conjugation in the lower. Here and below square roots are principal and analytic off the relevant negative real rays. On the real line to the right of -b, psi is the positive scalar LT. The formula from M and the actual LT agree on the overlaps by the identity theorem, giving an analytic continuation to C cut along (-infinity,-b].

If b=infinity, this continuation is entire with nonnegative real part everywhere. Liouville applied to exp(-psi) shows psi is constant, and normalization gives psi=1. This yields the single gamma-half case.

Suppose b<infinity. The function F(w)=psi(w^2-b) on Re w>0 is analytic with positive real part, and F(x)>0 for real x>0. The Schwarz lemma for the right half-plane gives, for 0<x<=1,

    F(x)<=F(1)/x.

Indeed compose F/F(1) with the Möbius map (v-1)/(v+1), sending F(1)/F(1) to zero; apply the Schwarz lemma after mapping w to (w-1)/(w+1). Thus psi(-b+h)<=C/sqrt(h) for 0<h<=1. By (1) it tends to infinity at the boundary. Since psi has a two-lift, (4) makes Q(h)=psi(-b+h)^(-2) convex and Q(0+)=0. The ratio Q(h)/h is nondecreasing, bounded above near zero by Q(1), and bounded below by C^(-2)>0. Its limit is some L2>0. Consequently psi(-b+h)~1/sqrt(L2 h). The asymptotic peeling lemma with k=1,d=2 now shows that

    chi(s)=sqrt(1+s/b) psi(s)
          =sqrt((1+s/a)(1+s/b)) M(s)

is an actual scalar LT. In particular its scalar law has finite exponential moments for all u<b, since psi is the convolution of gamma-half at rate b and this residual law.

The following phase argument forces chi to be constant. Define the analytic function on the upper half-plane

    ell(z)=log M(z)+(1/2)log(1+z/a)+(1/2)log(1+z/b),

using branches real for positive real z. The argument sector of M shows Im ell is bounded between -pi/2 and pi. For real x>-b, chi has a positive analytic scalar-LT continuation there, so the boundary value of Im ell is zero (the possible 2pi ambiguity is excluded by the bound). For x<-b, the two log arguments tend to pi, while arg M remains in [-pi,0]. Thus liminf Im ell(x+iy)>=0 as y decreases to zero. The exceptional endpoint x=-b is irrelevant. The bounded harmonic function Im ell is therefore nonnegative in the upper half-plane: this follows from the Poisson formula for bounded harmonic functions (apply the disk version by a conformal map, or take limits from horizontal lines and use bounded convergence). At each s>0 the derivative of its zero boundary value in the inward normal direction is nonnegative. By the Cauchy-Riemann equations this derivative equals ell'(s)=(log chi)'(s). But chi is a nonnegative-variable LT, so (log chi)'(s)<=0. It follows that chi is constant on s>0 and chi(0)=1. This yields the two gamma-half factors in Theorem A, at rates a,b.

Conversely a gamma-half at rate a has an all-dimensional lift from a single Gaussian column of covariance I/(2a). Independent column sums lift products of the scalar transforms. This includes the equal-rate case and proves Theorem A. The exceptional transforms are indeed Stieltjes mixtures: the first corresponds to mixing density sqrt(a)/(pi b' sqrt(b'-a)) on b'>a, and the two-distinct-rate case to sqrt(ab)/(pi b' sqrt((b'-a)(b-b'))) on a<b'<b, as in the previous report.

## 6. Exact dimension-two criterion for arbitrary rate measures

For general mu (possibly infinite mean rate), the scalar exponential mixture has density f(x)=integral b exp(-bx) mu(db) for x>0. It is finite and smooth there, integrates to one, and can diverge at zero. For fixed trace t>0 put

    H_t(u)=f((t+u)/2)f((t-u)/2)/2,    -t<u<t,
    A_t(y)=integral_y^{t^2} H_t(sqrt(x))/sqrt(x-y) dx,
                                     0<=y<t^2.                (5)

The criterion for a real two-lift is exactly that A_t(y) be nonincreasing in y for almost every t>0. This criterion is well-defined: for any fixed t>0 the integrand is locally smooth in x on [0,t^2), and its endpoint x=t^2 is integrable since f is integrable at zero and the other f argument stays near t. The kernel singularity at the lower limit is locally integrable. A_t is continuous on [0,t^2), nonnegative and finite. The limit A_t(t^2-) need not vanish; allowing that limit as boundary mass is essential for gamma-half mixing and arbitrary infinite mean rates.

Proof. Write W=(1/2)[[t+u,w],[w,t-u]]. Invariance forces (u,w), conditional on trace and radius r=sqrt(u^2+w^2), to have uniform angle, and PSD means r<=t. The iid diagonal law gives joint density H_t(u) of (t,u). There is no radius-zero mass, since u has an absolutely continuous law. Disintegrate the joint trace-radius law with respect to dt (the trace has density). The radius kernel is a finite measure nu_t on (0,t], with mass equal to the trace density. Its arcsine projection is

    H_t(u)=integral_{r>|u|} nu_t(dr)/(pi sqrt(r^2-u^2))

almost everywhere. Changing x=u^2 and integrating against (x-y)^(-1/2), Tonelli and the beta integral pi give A_t(y)=nu_t({r:r^2>y}). This proves necessity (the a.e. formulas extend to continuous y<t^2; any interior radius atom would cause a discontinuity, incompatible with continuity of A_t).

Conversely if A_t is nonincreasing, it specifies the tail of a unique finite measure on (0,t^2], with an atom at t^2 if the left limit there is positive. Its total mass is A_t(0), with no mass at zero. It has measurable dependence on t by (5), using differences of tails on a countable dense set and monotone extension. Push forward under square root to obtain nu_t. Its arcsine projection has the same Abel integral as H_t, by the same Tonelli calculation. The Abel transform is injective on nonnegative integrable densities in x: applying the upper-interval Abel integral a second time gives pi times the ordinary tail integral. (The projected density is integrable in x since x=u^2 has Jacobian 2|u|<=2t, and nu_t has finite mass.) Hence the projection equals H_t almost everywhere. Integrating over -t<u<t shows nu_t mass equals the trace density, and integrating t gives mass one. Uniform angles produce the desired invariant PSD law with independent diagonals. Thus (5) is necessary and sufficient. If the criterion fails, D(M)=1; if it holds and M is nonexceptional, Theorem A gives D(M)=2; in exceptional cases D(M)=infinity. This is an exact classification in terms of the explicit scalar density and a one-dimensional integral, not merely a sufficient estimate.

## 7. Positive slow stages and weak-gap extension

First assume every slow rate is strictly below a. Sort the distinct slow rates, and let p be the multiplicity at the smallest. Its residual transform after removing those p gamma(shape 1) stages is finite positive at the pole, because all remaining rates are strictly faster. By the asymptotic peeling lemma with k=2p, any lift of dimension d>2p yields a lift of dimension d-2p of the residual. Iteration proves D(phi)<=2m+D(M) whenever D(M)<infinity, using a contradiction if d exceeds that bound.

In the weak-gap case first peel the groups strictly below a. If d>=2m+3, the remaining transform

    phi_0(s)=(1+s/a)^(-p) M(s)

has a lift of dimension >=2p+3, where p is the number of slow rates equal to a. If p=0, Theorem A applies directly. Otherwise let H(h)=phi_0(-a+h)^(-2)=a^(-2p) h^(2p) M(-a+h)^(-2). Its derivatives through order 2p+3 are nonnegative. In particular the derivative of order 2p+2 is nondecreasing and bounded near zero; repeatedly integrating shows all lower derivatives have finite continuous extensions to zero and Taylor's formula with remainder holds through order 2p+2. Since H(h)=O(h^(2p)), its derivatives at zero through order 2p-1 vanish.

If M(-a+) is finite, then the coefficient at degree 2p is positive, and we can peel k=2p as in Section 3; M would have a three-lift, forcing an exception (in fact finite M(-a+) is impossible by Section 2).

If M(-a+)=infinity, then H=o(h^(2p)), so that derivative also vanishes. If the coefficient at degree 2p+1 is positive, M(-a+h)~C h^(-1/2). Peel k=2p+1 from phi_0: the residual psi=sqrt(1+s/a)M(s) has a two-lift. Section 5 now applies unchanged, since it used only this residual two-lift, its finite positive value at -a, and the Stieltjes sector of M. This again forces an exception.

Otherwise H=O(h^(2p+2)), hence M(-a+h)>=c/h. Dominated convergence for h M implies a positive atom at a, of mass v. Then H(h)/h^(2p+2) has positive limit a^(-2p)/(av)^2. All derivatives at zero through order 2p+1 vanish, and the derivative of order 2p+2 is nondecreasing. Taylor's integral formula implies H(h)/h^(2p+2) is nondecreasing, at least its zero limit. But if v<1, the other mixture contribution makes it strictly below that limit. Thus v=1, the ordinary exponential exception. (When the weak gap is strict in support, mu({a})=0 already rules out this branch.)

These exhaust the possibilities when d>=2m+3. Conversely if M is exceptional, each slow stage has a two-column real Gaussian lift in every dimension, so independent sums give all-dimensional lifts. Theorem B follows.

## 8. Scope and priority

The new core is the boundary-tilt rotation lemma, asymptotic Gaussian peeling without an assumed analytic remainder, and the Stieltjes-sector/positive-real argument excluding every finite cutoff three. The proofs are analytic, require no numerical testing or finite matrix-size sweep, and handle arbitrary atomless/singular mixing laws. The Abel criterion additionally covers infinite mean rate by allowing a boundary radius atom. Existing determinant and strict analytic-pole peeling lemmas were re-used, not recounted as new results.

This completely resolves the base (m=0) real subproblem of EvidencePress v0.2.0-candidate, section 9, project 2. The original task asks the real and quaternionic sharp cutoff for the separated-rate family with positive numbers of slow stages as well; those real intermediate cutoffs are still open. The previous report settled the quaternionic distinct-slow case. Independent mathematical reviews and external priority confirmation are pending. The use of a bounded harmonic argument in Section 5 is related to classical Herglotz/reflectionless-function techniques; no novelty is claimed for those analytic tools themselves.
