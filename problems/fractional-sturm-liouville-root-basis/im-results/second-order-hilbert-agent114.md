# Sharp Hilbert-space classification of the generalized second-order fractional Green family

Agent114, 2026-12-15. **New companion theorem, independent review pending.** This is not a second original-problem count. It sharpens the a=2, gamma>=3 obstruction in [the independent review](independent-review-agent114.md) to the exact Hilbert threshold, including the critical endpoint, and proves a positive Riesz-basis theorem below it. The original 2019 one-parameter question is the special case a=gamma=2, beta=0.

## 1. Statement

For real parameters 0 <= beta < 3/2, gamma > max(beta, 1/2), delta = 2-beta, zeta = gamma-beta, tau = Gamma(zeta)/Gamma(gamma), let H=L^2(0,1) over C, V=I^2, g(x)=x^(gamma-1), and

    Lf = I^delta f(1),    T=V-tau g L.

Here I^b is the left Riemann--Liouville integral, so L is bounded by delta>1/2 and g is in H. By a finite bracket we mean a finite direct sum of complete root spaces (each eigenvalue's full generalized eigenspace); a Schauder decomposition in any order requires norm-convergent expansions with uniformly bounded partial-sum projections.

**Theorem.** If gamma<5/2, T has a Riesz basis of root vectors, with arbitrary finite choices of bases of the finitely many exceptional full root spaces and the high simple eigenvectors scaled as below. In particular there is a basis with finite brackets. If gamma>=5/2, the nonzero root spaces do not give a Schauder decomposition into finite brackets in any order, even on their closed linear span. Including the zero root space in a finite bracket cannot repair the obstruction. For gamma<3 the nonzero root vectors are complete in H, even where no such basis exists.

Consequently, combined with A24's independently accepted general a!=2 negative theorem, the generalized *Hilbert-space* family with a>0, 0<=beta<a, delta=a-beta>1/2, gamma>max(beta,1/2), zeta=gamma-beta, tau=Gamma(zeta)/Gamma(gamma) has a root basis with finite brackets exactly when a=2 and gamma<5/2. This statement concerns root vectors; finite non-simple eigenvalues need not possess bases of ordinary eigenvectors.

## 2. Spectral facts and uniform second-order asymptotics

Write E_b(z)=E_{2,b}(z)=sum_{k>=0} z^k/Gamma(2k+b). The Volterra inverse R(z)=(I-zV)^(-1) is entire in z, and

    phi(z,x)=R(z)g=Gamma(gamma) x^(gamma-1) E_gamma(z x^2),
    D(z)=1+z tau L phi(z)=Gamma(zeta) E_zeta(z).

These follow from the beta integral and gamma+delta=2+zeta. Factor I-zT=(I-zV)(I+z tau phi L); the inverse of the rank-one factor is I-z tau phi L /D(z). Thus every nonzero zero z_n of D corresponds to eigenvalue 1/z_n, and a simple zero gives a rank-one simple pole and a one-dimensional full root space. The left eigenfunctional at a simple zero is L R(z_n), whose kernel is

    (1-t)^(delta-1) E_delta(z_n (1-t)^2).

Indeed (L R(z))(I-zT)=D(z)L. T is compact (I^2 is a Hilbert--Schmidt integral operator, and the perturbation has rank one), so nonzero exceptional full root spaces are finite dimensional and have bounded Riesz spectral projectors.

For b>0, use the standard principal-branch Hankel formula for E_b(w^2), with integrand e^t t^(2-b)/(t^2-w^2). Initially the joining circle has radius greater than |w|; geometric expansion and the Hankel reciprocal-gamma formula give the defining series. Deform its radius to a fixed small one, including the poles t=+w and/or -w in the angle wedge as appropriate. For fixed small epsilon>0:

- In |arg w|<=pi/2-epsilon, choose rays +/-theta with pi/2<theta<pi/2+epsilon. Only +w is included, and the expansion is (1/2)w^(1-b)e^w - w^(-2)/Gamma(b-2)+O(|w|^(-4)).
- In a fixed sector about arg w=pi/2 (or -pi/2), choose theta>pi/2+sector half-width, theta<pi. Both poles are included. Put w=i v in the upper sector, so the two principal powers have arguments near +/-pi/2. Then

    E_b(-v^2)=v^(1-b) cos(v+(1-b)pi/2) + v^(-2)/Gamma(b-2) + O(|v|^(-4)).       (1)

In each case the ray denominator has absolute value at least c(|t|^2+|w|^2), since both pole directions are uniformly separated from the rays. The fixed circle denominator is bounded below by |w|^2-r0^2. Expand the denominator to its first algebraic term, and estimate the remainder against the exponentially decaying ray integrals and bounded joining arc; this proves the displayed uniform errors. The two sectors may overlap by choosing the widths independently. The lower sector follows by conjugation and the left half-plane by evenness in w. On the full plane this gives, for large |w|,

    |E_b(w^2)| <= C ( |w|^(1-b) exp(|Re w|) + |w|^(-2) ).                   (2)

If 0<b<3, every sufficiently large zero of E_b(w^2) is in a narrow imaginary sector, because elsewhere the single exponential dominates. In the upper sector, divide (1) by v^(1-b). At any zero,

    |cos(v+(1-b)pi/2)| <= C |v|^(b-3)=o(1).

The identity |cos(x+iy)|^2=cos^2(x)+sinh^2(y) shows such a v is within O(|v|^(b-3)) of a real cosine zero v_n^0=pi(n+b/2). On disjoint disks of radius (v_n^0)^((b-3)/2), the cosine term dominates the uniform algebraic correction, so Rouche gives exactly one zero counted with multiplicity in each disk; conjugation then makes it real and simple. Thus all but finitely many roots in z are simple negative real, z_n=-r_n^2 with

    r_n=pi(n+b/2)+O(n^(b-3)),     n sufficiently large.                    (3)

We also need a uniform denominator estimate away from these roots. For R_k=pi(k+(b+1)/2), on the full circles |w|=R_k,

    |E_b(w^2)| >= c R_k^(1-b) exp(|Re w|).                                  (4)

In the nonimaginary sector this follows from the one-exponential expansion. In the imaginary sector write w=i v, u=|Im v|=|Re w|. For u>=1 the cosine modulus is at least sinh u>=c exp(u). For u<=1, Re v differs from R_k by O(1/R_k) in the upper sector, so the cosine's real phase differs from pi(k+1) by O(1/R_k), giving modulus at least c exp(u). The remainder after division by v^(1-b) is o(1). This proves (4), including the matching lower/left sectors.

## 3. Completeness for gamma<3

This argument uses no prior fractional completeness theorem. Let h in H be orthogonal to the nonzero full root spaces. Define the entire F_h(z)=<phi(z),h>. At a zero z0 of D of multiplicity m, differentiate the identity

    (I-zT) phi(z)=D(z)g.

For k<m, (I-z0 T) phi^(k)(z0)=k T phi^(k-1)(z0) (with zero right side for k=0). Induction puts each of these derivatives in the full root space at eigenvalue 1/z0. Hence F_h has a zero of order at least m, and Q(w)=F_h(w^2)/D(w^2) is entire. (D(0)=1.)

Since zeta=gamma-beta lies in (0,3) when gamma<3, (4) applies. Put R=|w|, u=|Re w|, choose fixed A large, and split the norm of x^(gamma-1)E_gamma(w^2 x^2) at x=A/R. On the small interval the series is uniformly bounded and the norm is O(R^(1/2-gamma)). On the large interval (2) gives the pointwise bound

    C R^(1-gamma) exp(u x)+C R^(-2) x^(gamma-3).

The algebraic term has L^2 norm O(R^(1/2-gamma)) for gamma<5/2, O(R^(-2) sqrt(log R)) at equality, and O(R^(-2)) for gamma>5/2. For gamma<3 these, and the small-interval norm, are o(R^(1-gamma)). By Cauchy--Schwarz and (4), on |w|=R_k we get |Q(w)|<=C ||h|| R_k^(-beta). The maximum modulus principle makes Q identically zero if beta>0, or bounded entire and hence constant if beta=0. In the latter case along w=R>0, the L^2 norm of exp(Rx) is O(exp(R)/sqrt(R)); the same bounds and leading denominator show Q(R)=O(R^(-1/2)) -> 0. Thus Q=0 in all cases. The coefficients of F_h=0 give

    integral_0^1 x^(2k+gamma-1) conjugate(h(x)) dx=0,  k>=0.

The weight x^(gamma-1)h is integrable. Push its finite complex measure forward by the homeomorphism x -> x^2; all polynomial moments vanish, so polynomial density in C[0,1] forces the measure, and h, to vanish. Completeness follows. This argument also works in L^p, 1<p<infty, with dual h in L^(p/(p-1)), replacing 1/2 in the small-interval exponent by 1/p, the algebraic integrability threshold by 3-1/p, and the positive-real decay by R^(-1/p).

## 4. Positive basis theorem for gamma<5/2

For b>0 set F_b(y)=y^(b-1) E_b(-y^2) for y>0, theta_b=(1-b)pi/2. (1) gives

    F_b(y)=cos(y+theta_b)+y^(b-3)/Gamma(b-2)+O(y^(b-5)), y -> +infty.      (5)

For 1/2<b<5/2 the remainder K_b(y)=F_b(y)-cos(y+theta_b) satisfies |K_b(y)|<=C k_b(y), where k_b(y)=y^s for 0<y<=1, s=min(b-1,0)>-1/2, and k_b(y)=y^t for y>=1, t=b-3<-1/2. The small-y bound follows from the series, the large-y bound from (5), including b=1 or 2 where 1/Gamma(b-2)=0. Given r_n from (3) for b=zeta, r_n is comparable to n, hence |K_b(r_n x)|<=C k_b(n x) with adjusted C. The sequence of these remainder functions is Bessel in H: use the positive kernel majorant and weights w_n=n^(-1/2), w(x)=x^(-1/2). Direct power sums give

    sum_n k_b(nx) n^(-1/2) <= C x^(-1/2),
    integral_0^1 k_b(nx) x^(-1/2) dx <= C n^(-1/2).

For the first bound split at n=1/x, summing n^(s-1/2) and n^(t-1/2). For the second substitute y=nx; the integral of k_b(y)y^(-1/2) over (0,infty) converges. Weighted Cauchy--Schwarz then gives ||sum c_n K_b(r_n x)||_2^2<=C^2 sum |c_n|^2 for all finite coefficient sequences. This proves the claimed Schur-test Bessel bound.

The cosine terms are also Bessel: r_n=pi(n+zeta/2)+epsilon_n with sup |epsilon_n|<infty. Expand exp(i epsilon_n x) in its convergent Taylor series; for each j the sum of c_n (i epsilon_n)^j exp(i pi n x) has L^2(0,1) norm bounded by sqrt(2) sup|epsilon_n|^j ||c||_2 by orthogonality on (0,2). Multiplying by x^j exp(i pi zeta x/2) has operator norm at most 1 on (0,1). Summing over j/j! yields the Bessel bound, and likewise for the negative exponentials and hence cosines. No square summability of the frequency perturbations is needed.

The high right eigenvectors are scaled to u_n(x)=F_gamma(r_n x); their left eigenfunctional kernels are v_n(x)=F_delta(r_n(1-x)), with the corresponding scaling of L R(z_n). Under gamma<5/2 both b=gamma and b=delta satisfy 1/2<b<5/2 (indeed delta<=2). Therefore both sequences are Bessel. Their pairings do not degenerate: from (5) or the preceding norm split, ||K_b(r_n x)||_2 ->0. For the leading cosines,

    r_n+(1-delta)pi/2 = pi n+(gamma-1)pi/2+o(1)

by zeta+1-delta=gamma-1. Thus v_n(x)=(-1)^n cos(r_n x+theta_gamma)+o_H(1) and u_n(x)=cos(r_n x+theta_gamma)+o_H(1), giving <u_n,v_n>=(-1)^n(1/2+o(1)). Rescale the left kernels by these real nonzero factors to obtain a Bessel sequence of biorthogonal functionals. Distinct eigenvalues give cross annihilation, including all exceptional generalized root vectors (apply the generalized-eigenvector equation to the left eigenfunctional).

There is no zero root space in the positive regime: if I^2 f=c x^(gamma-1), then |I^2 f(x)|<=x^(3/2)||f||_2/sqrt(3), and dividing by x^(gamma-1) tends to zero when gamma<5/2. Hence c=0 and f=0 by injectivity of I^2. Include arbitrary bases of the finitely many exceptional nonzero full root spaces, using their bounded Riesz projections followed by finite-dimensional coordinates for biorthogonal functionals. These finite additions preserve Bessel bounds. For any finite vector of coefficients, synthesis has norm at most C||c||_2 by the primal Bessel bound and at least C'^(-1)||c||_2 by the dual Bessel bound and biorthogonality. Synthesis therefore extends to a bounded isomorphism of ell^2 onto its closed range; Section 3 gives density, so the range is H. This is precisely a Riesz basis of root vectors. In particular it provides the required finite-bracket basis, with no uniform bound needed on exceptional block size.

## 5. The critical endpoint and supercritical obstruction in 5/2<=gamma<3

This section is what is missed by merely testing adjacent individual eigenvectors: those are still oscillatory when gamma<3. Instead use *sums* over dense adjacent dyadic bands, in which the common algebraic tail dominates.

Let N be large, A any subset of the integers in [N,2N) with |A|>=N/2. Define S_A=sum_{n in A} u_n, where u_n=F_gamma(r_n x), and choose C0 fixed sufficiently large that r_n x is in the uniform range of (5) for x>=C0/N. Put

    W_N(x)=1_{x>=C0/N} x^(gamma-3),
    a_A=(1/Gamma(gamma-2)) sum_{n in A} r_n^(gamma-3).

Since gamma>=5/2, Gamma(gamma-2)>0; by r_n comparable to n and the density of A, a_A is positive and comparable to N^(gamma-2), uniformly in A. We claim

    ||S_A-a_A W_N||_2 <= C sqrt(N).                                       (6)

On x>=C0/N subtract the tail in (5); the cosine sum is Bessel as above and has norm at most C sqrt(N). Each remaining O((r_n x)^(gamma-5)) has norm at most C N^(-1/2) on this interval (integrate its square, using gamma-5<-2). Sum these norms over A. On x<C0/N the arguments r_n x lie in a fixed bounded interval and F_gamma is bounded there (gamma>1), so the entire sum is pointwise O(N) and its norm is O(sqrt(N)). This proves (6).

At gamma=5/2, ||W_N||_2=sqrt(log(N/C0)), whereas a_A is comparable to sqrt(N); their product dominates sqrt(N) by the logarithm. At gamma>5/2, W_N converges in H to the nonzero x^(gamma-3) and a_A/sqrt(N) is comparable to N^(gamma-5/2)->infty. Therefore, uniformly in all dense sets A as above,

    || S_A/||S_A|| - W_N/||W_N|| ||_2 -> 0.                                 (7)

For any dense B in the next band [2N,4N), the same holds with W_(2N). The unit models W_N/||W_N|| and W_(2N)/||W_(2N)|| coalesce. At the endpoint their unnormalized difference has squared norm log 2, compared with norms growing as sqrt(log N); above the endpoint both converge to the same nonzero limit. Hence the unit sums of *any* dense sets in adjacent bands coalesce uniformly. At the endpoint the error in (7) and the model difference are O(1/sqrt(log N)), so projection norms at such a separation grow at least c sqrt(log N).

Now suppose there is a Schauder decomposition into finite brackets of full root spaces in any order, on the closed nonzero root span (or including a zero root space). Let P_j be its partial-sum projection, and J_j the finite set of high simple labels included in the first j brackets. These sets increase and exhaust the high labels. For each dyadic band [2^k,2^(k+1)) call it dense for J_j if at least half the indices are included. For any prescribed k0 and j sufficiently large, the band k0 is entirely included. For fixed finite j, every sufficiently late band is empty. Thus there are k>=k0 with band k dense for J_j and band k+1 not dense. Take N=2^k,

    A=J_j intersect [N,2N),     B=[2N,4N) minus J_j.

Each is dense in its own band. P_j S_A=S_A and P_j S_B=0. The normalized sums are distinct (eigenvectors of distinct eigenvalues are linearly independent on finite sets), so

    ||P_j|| >= 1 / || S_A/||S_A|| - S_B/||S_B|| ||_2.

As k0 grows, (7) makes the denominator arbitrarily small. This contradicts uniform boundedness of the partial-sum projections. The argument works for arbitrary order and arbitrary finite bracket sizes and does not rely on completeness. If a bracket also contains a zero root space, the high labels are still separated by the same P_j, so nothing changes. For gamma>=3 use the already proved obstruction in the companion review, including the characteristic regimes zeta<3, =3, >3. Together they give the claimed sharp Hilbert classification.

## 6. Related L^p negative consequences

The same dense-band proof gives the critical and supercritical threshold gamma>=3-1/p for p>=2, gamma<3. In (6), the cosine-sum L^p norm is O(N^(1-1/p)) by the L^2 Bessel bound and L^infty bound N; the small interval and sum of algebraic errors have this same bound by direct integration. At gamma=3-1/p, a_A ||W_N||_p is comparable to N^(1-1/p)(log N)^(1/p), and the unit W_N coalesce between adjacent bands. Above that endpoint the algebraic term grows faster. The proof from the earlier review supplies gamma>=3 for all p.

For all 1<p<infty and gamma>3-1/p (including the p<2 cases not covered by the preceding interpolation), there is also a simple spectral obstruction on the whole space, and, for gamma<3, on the complete nonzero root span by Section 3. Indeed the nonzero v0=x^(gamma-3) belongs to L^p, and

    I^2 v0 = Gamma(gamma-2)/Gamma(gamma) x^(gamma-1),
    L v0 = Gamma(gamma-2)/Gamma(gamma-beta),
    T v0=0.

If a Schauder decomposition of complete nonzero full root spaces existed, each continuous block coordinate would commute with T (first on finite sums, then by continuity), and its finite-dimensional restriction of T would be invertible. Applying it to v0 gives all coordinates zero, contradiction. Even if a zero root bracket is allowed, T has dense range: T* h=0 would imply the right I^2 of h is a scalar times (1-x)^(delta-1), whereas Holder gives O((1-x)^(2-1/p') ||h||_{p'})=O((1-x)^(1+1/p)), and delta<=2; the scalar is zero, then injectivity gives h=0. A commuting continuous projection onto the finite-dimensional zero generalized root component (obtained by restricting to the bracket containing it and using the finite-dimensional primary decomposition there) would yield a nonzero quotient on which T is nilpotent, incompatible with dense range. This last assertion assumes the zero root space used in a finite bracket is finite dimensional; if it is not, the stipulated finite-dimensional bracket basis already cannot include it. These observations leave the p<2 critical gamma=3-1/p and the positive a=2 general L^p basis classification for further work. The Hilbert classification itself is complete.

## 7. Verification status

The analytic proof is supplied in full, with independent review requested. The accompanying [Lean source](../sims/SecondOrderHilbert114.lean) checks the finite density transition and arithmetic threshold lemmas, not the analytic Schur test, Hankel formula, or functional analysis. Novelty of this generalized companion is not asserted pending literature review. No original-problem count increment.
