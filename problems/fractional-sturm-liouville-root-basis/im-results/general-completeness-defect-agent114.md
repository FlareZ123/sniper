# Exact nonzero-root completeness defects of fractional Green operators

Agent114, 2026-12-15. **Author-level analytic theorem; independent review and external priority not cleared.** This is an unrestricted two-endpoint extension of the earlier second-order completeness lemma, not a second original-problem count. In particular it corrects the zero-free exception in the 2019 source without relying on its completeness proof.

## 1. Statement

Let 1<p<infty, p'=p/(p-1), a>0, gamma>1-1/p, delta>1/p and zeta=gamma+delta-a>0. Unlike the earlier basis manuscripts, we do not require delta<=a. On complex X=L^p(0,1) let

    I^a f(x)=1/Gamma(a) int_0^x (x-t)^(a-1) f(t) dt,
    L f=I^delta f(1),
    T=I^a-[Gamma(zeta)/Gamma(gamma)] x^(gamma-1)L.

Let M be the closed span of all full generalized eigenspaces for nonzero eigenvalues of T. Let T' denote the Banach transpose under the complex bilinear L^p/L^{p'} pairing, and M' its corresponding closed span.

**Theorem.** Except when a=zeta=1,

* M=X iff delta<=a+1/p. If delta>a+1/p then M is exactly the codimension-one hyperplane int_0^1 f(x)(1-x)^(delta-a-1) dx=0.
* M'=X' iff gamma<=a+1-1/p. Otherwise M' is exactly the codimension-one hyperplane annihilating x^(gamma-a-1).
* ker T is zero unless gamma>a+1-1/p, when it is span{x^(gamma-a-1)}. The transpose has the reflected counterpart. At zero there are no generalized root vectors outside the respective kernels.
* If both strict inequalities hold then M and ker T are complementary, and similarly for the transpose. If only gamma is supercritical, the nonzero root vectors of T are complete even though T has a nonzero kernel. If only delta is supercritical, adding zero root vectors cannot fill the missing dimension.

At a=zeta=1, both operators are injective, have dense range, and have no root vectors at all. In particular the original family gamma=delta=a>1/2 on L² has complete nonzero generalized root vectors **exactly for a!=1**, rather than for every admissible a. More generally the earlier admissible family with 0<=beta<a, delta=a-beta, zeta=gamma-beta always has complete nonzero root vectors except this one zero-free case, even in the supercritical no-basis regimes.

## 2. Rank-one characteristic function and moment reduction

The semigroup and beta integrals give ||(I^a)^k||<=1/Gamma(ak+1). The inverse R(z)=(I-zI^a)^(-1) is entire by its Neumann series. Put g(x)=x^(gamma-1), tau=Gamma(zeta)/Gamma(gamma), and

    phi(z,x)=R(z)g=Gamma(gamma) x^(gamma-1) E_(a,gamma)(z x^a),
    D(z)=1+z tau L phi(z)=Gamma(zeta) E_(a,zeta)(z).

Here E_(a,b)(z)=sum_(k>=0) z^k/Gamma(ak+b). The denominator identity follows termwise since gamma+delta=a+zeta. Factor I-zT=(I-zI^a)(I+z tau phi L); its rank-one inverse exists exactly when D(z)!=0. The boundedness of L follows from delta>1/p and that of g from gamma>1-1/p. I^a is compact: approximate its L¹ convolution kernel on (-1,1) by continuous kernels, then approximate these uniformly on the compact square by finite-rank kernels. The perturbation is rank one. Thus all nonzero spectral points are isolated eigenvalues of finite algebraic multiplicity, precisely 1/z at zeros of D.

For h in L^{p'}, annihilating M, put F(z)=int phi(z,x)h(x)dx. This is entire. The identity (I-zT)phi(z)=D(z)g implies that at a zero z0 of multiplicity m, each phi^(j)(z0), 0<=j<m, belongs to the corresponding full root space: differentiate j times and use induction on (I-z0 T)phi^(j)=j T phi^(j-1). Hence F/D is entire. The reverse implication is not needed: necessity and explicit annihilators below give exactness.

## 3. Entire quotient has polynomial growth

### 3.1 Finite-order quotient

Stirling's formula applied to the coefficients of E_(a,b), for each fixed b>0, gives |E_(a,b)(z)|<=C exp(C(1+|z|)^(1/a)); for example bound the kth coefficient for large k by C^k k^(-ak) times a fixed power of k, split the sum at K(1+|z|)^(1/a) with sufficiently large fixed K, and dominate the tail by a geometric series. The same bound for ||phi(z)||_p follows since x^a<=1 and x^(gamma-1) is in L^p. Consequently log^+|D| and log^+|F| are O(1+r^(1/a)) on circles of radius r.

Write Q=F/D, entire. Jensen's formula and D(0)=1 show that the circle mean of log^-|D| is at most that of log^+|D| (radii through zeros can be avoided or treated by integrable limits). Therefore the circle mean of log^+|Q| is O(1+r^(1/a)). The subharmonic Poisson majorization of log^+|Q| on a circle of radius between 2r and 3r bounds its maximum on |z|<=r by at most three times that mean. Thus log^+ max_|z|<=r |Q(z)|=O(1+r^(1/a)). This controls the entire quotient even very close to characteristic zeros.

### 3.2 Ray estimates directly from the Hankel integral

Fix psi in (-pi,pi) with |psi|!=a*pi/2. For z=r exp(i psi), choose Hankel ray angles +/-theta with pi/2<theta<pi different from the finitely many principal-plane arguments (psi+2pi k)/a of solutions of t^a=z. Start with a joining arc radius >r^(1/a). Geometric expansion in z/t^a and the Hankel reciprocal-gamma formula reproduce E_(a,b). Deform the arc to radius 1, adding all crossed residues (1/a)t^(1-b)e^t. The remaining contour has denominator |t^a-z|>=c(|t|^a+r) on the rays by fixed angular separation, and >=r-1 on the fixed arc. Expanding in t^a/z gives, for any fixed J,

    E_(a,b)(z) = (1/a) sum_t t^(1-b)e^t
                  - sum_(j=1)^J z^(-j)/Gamma(b-aj) + O(r^(-J-1)),

where the finite residue sum is over roots with |arg t|<theta. The constants may depend on the ray and b. The bound on the remainder follows by exponential decay of e^t on the rays and the fixed-arc denominator; every integral is absolutely convergent away from 0. This proof includes noninteger a and arbitrary positive b.

Call a ray exponential when |psi|<a*pi/2. Then the k=0 root w=r^(1/a) exp(i psi/a) is included, has positive real part, and strictly dominates every other included residue: for psi in (-pi,pi) its absolute argument is strictly smallest, and cosine is strictly decreasing on (0,pi). Thus D(z) is asymptotic to Gamma(zeta)/a times w^(1-zeta)e^w. Put R=r^(1/a), c=cos(psi/a)>0. Splitting x at A/R with fixed large A, the same expansion for E_(a,gamma)(z x^a) gives

    |phi(z,x)| <= C[R^(1-gamma) exp(cRx)+r^(-1)x^(gamma-a-1)]
                 (x>=A/R),
    |phi(z,x)| <= C x^(gamma-1) (x<A/R).

The algebraic term and small interval have only polynomial L^p norm, hence exponentially negligible after division by |D|. The exponential term has L^p norm O(R^(1-gamma-1/p)e^(cR)). In fact its pairing with any fixed h in L^{p'} is little-oh of that bound: split at x=1-epsilon, where the normalized exponential is exponentially small, and bound the other interval by ||h 1_(1-epsilon,1)||_{p'}, which tends to zero as epsilon decreases. This proves on every such ray

    Q(r e^(i psi)) = o(R^(zeta-gamma-1/p))
                  = o(R^(delta-a-1/p)).                         (A)

When a>=2, all rays except the negative real ray are exponential (including a=2). When a<2 there are also nonexponential rays |psi|>a*pi/2. All included roots there have strictly negative real part, so their residues decay exponentially. Unless a=zeta=1, the first nonzero reciprocal-gamma coefficient for b=zeta has index m=1 or 2: two consecutive zeros would give nonpositive integers zeta-a,zeta-2a, forcing a to be the integer 1 and zeta=1. Hence on each nonexponential ray |D(z)| is asymptotic to a positive constant times r^(-m). On the same ray E_(a,gamma) is bounded at every radius (continuous on bounded segments and O(r^-1) at infinity). Hence ||phi||_p<=C and |Q(z)|<=C r^m. This avoids any requirement that the algebraic coefficient for gamma be nonzero.

### 3.3 Phragmén-Lindelöf conclusion

Choose finitely many rays avoiding the excluded angles, with cyclic consecutive gaps strictly smaller than min(pi,a*pi). On every chosen ray Q has polynomial growth by the estimates above; take a single nonnegative integer M bounding all powers, and enlarge constants for bounded radii. For each closed sector choose z_* outside it, of modulus 1 and argument opposite its bisector, so |z-z_*|>=c(1+|z|) in that sector. Then G=Q/(z-z_*)^M is analytic there, bounded on its boundary rays, and has log^+ growth O(1+r^(1/a)). Choose 1/a<lambda<pi/(sector angle), possible by the strict gap. Multiply G by exp(-epsilon exp(-i lambda center) z^lambda) with the branch centered on the sector; the real part of the positive factor is uniformly >=c_lambda r^lambda. On a large circular arc this multiplier kills the growth; on the boundary rays its modulus is <=1. Maximum modulus on truncated sectors (with continuity at 0) and then epsilon down to zero bounds G throughout. Thus Q has polynomial growth on the plane and is a polynomial by Cauchy's estimates. This proof uses neither lower bounds on circles meeting zeros nor a completeness hypothesis beyond the annihilator F/D.

## 4. Polynomial quotient is constant or zero, and exact annihilator

Suppose Q is a nonzero polynomial of degree m. Applying (A) on the positive ray implies the **strict** inequality

    a m < delta-a-1/p.                                           (B)

In particular no nonzero polynomial is possible if delta<=a+1/p, including equality. Write Q(z)=sum_(j=0)^m q_j z^j. For every j<=m put b_j=delta-a-aj. By (B), b_j>1/p and hence (1-x)^(b_j-1) belongs to L^{p'}. Define

    h_j(x)=Gamma(zeta)/(Gamma(gamma) Gamma(b_j)) (1-x)^(b_j-1).

The beta integral gives exactly

    F_(h_j)(z)=Gamma(zeta) E_(a,zeta-aj)(z)
              = z^j D(z)+Gamma(zeta) sum_(k=0)^(j-1)
                                    z^k/Gamma(ak+zeta-aj).

Let h_* = sum_j q_j h_j. Then F_h-F_(h_*) is a polynomial of degree at most m-1. Thus all moments int x^(ak+gamma-1)(h-h_*)dx vanish for k>=m. They force h=h_*: the measure with integrable density x^(am+gamma-1)(h-h_*) has zero polynomial moments under the homeomorphism x->x^a. Polynomial density in C[0,1] implies the measure vanishes, and its weight is nonzero a.e.

It follows that the displayed correction polynomial is identically zero. If m>=1 its coefficient of z^(m-1) is Gamma(zeta) q_m/Gamma(zeta-a), nonzero: only j=m contributes, and zeta-am=gamma+b_m>1 by admissibility and (B), so zeta-a>1. Contradiction. Thus m=0 and h is proportional to (1-x)^(delta-a-1).

Conversely, when delta>a+1/p, this h is in ker T' by the reflected beta integral (or by the kernel proof below). It annihilates each nonzero full root space because T is invertible on that finite-dimensional space. Hahn-Banach now gives the claimed exact hyperplane, not just an upper bound on codimension.

The transpose is conjugated by reflection x->1-x to precisely the same family on L^{p'} with gamma,delta exchanged; its coefficient is Gamma(zeta)/Gamma(delta). The hypotheses exchange correctly since 1-1/p'=1/p. Reapplying the theorem proves the claimed exact defect of M'.

## 5. Zero root space and exceptional characteristic function

The injectivity of I^a follows from the semigroup law by composing with I^{n-a} for an integer n>a and taking n distributional derivatives. Also local Hölder, with a not necessarily >1/p, needs care: the naive pointwise bound on I^a is unavailable for a<=1/p. Instead use the local L^p norm. Young's inequality on (0,x) gives

    ||I^a f||_(L^p(0,x)) <= x^a/Gamma(a+1) ||f||_(L^p(0,x)) = o(x^a).

If Tf=0 and Lf!=0, then I^a f is a nonzero scalar multiple of x^(gamma-1), whose local norm is proportional to x^(gamma-1+1/p). The preceding estimate forces gamma>a+1-1/p. This excludes the equality endpoint even for small a. If Lf=0 injectivity gives f=0. When gamma is strictly supercritical, v=x^(gamma-a-1) is in L^p and the two beta integrals give Tv=0. Injectivity of I^a gives ker T=span(v).

For no generalized preimage, set kappa=gamma-a>1-1/p. If Tf=v, then I^a f=v+c x^(gamma-1), c=tau Lf. Its local L^p norm is asymptotic to that of v, since the second monomial has an extra factor x^a. The same local Young bound forces kappa>a+1-1/p, hence kappa-a>1-1/p. Both ordinary monomial preimages are now admissible, so injectivity gives

    f=Gamma(kappa)/Gamma(kappa-a) x^(kappa-a-1)
       +c Gamma(gamma)/Gamma(kappa) x^(kappa-1).

Apply tau L and use kappa+delta=zeta. The second term contributes c, the first contributes Gamma(zeta)Gamma(kappa)/(Gamma(gamma)Gamma(zeta-a)), a strictly positive constant because zeta-a=kappa-a+delta>1. This contradicts c=tau Lf. Thus ker T^2=ker T and by induction all higher kernels agree. Reflection proves the transpose statement.

If both kernels are nonzero, the two positive monomials have strictly positive beta pairing, so the exact hyperplane M and ker T form a direct sum (bounded rank-one projection). If only one kernel is nonzero the assertions of Section 1 follow.

If a=zeta=1 then D(z)=e^z and gamma+delta=2. Admissibility forces gamma<2-1/p and delta<1+1/p, so both kernels vanish by the just-proved criterion. D has no zeros, hence no nonzero spectrum or root spaces; both ranges are dense by the vanishing transpose kernels. This is the entire zero-free exception.

## 6. Scope and evidence

The 2019 source (Aleroev, Aleroeva, Aleroev, AIMS Math. 4, 714–720, DOI 10.3934/math.2019.3.714) concerns a particular family and asks the finer basis question; related completeness claims and the earlier A24/A114 proofs are not a novelty clearance. The all-parameter two-endpoint exact defect above extends the repository's gamma<3 second-order density result without invoking that basis theorem, and does not settle the broader 1970 problem with a potential. A bounded literature search located the 2019 source and related Axioms 8(4),117 (DOI 10.3390/axioms8040117), not an exact comparison with all admissible endpoints. External priority HOLD. No new solved-original count.

Seven scalar/finite-index lemmas in [GeneralGreen114.lean](../sims/GeneralGreen114.lean) pass Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true; only standard axioms are reported. This checks threshold arithmetic and the top-coefficient obstruction, not the complex analysis, beta integrals, compactness, or functional analysis. Request independent review of Sections 3–5 in particular. A separate investigation will extend the finite-bracket basis classification to unrestricted delta, using the exact defect as a structural gate.
