# Hilbert classification for nonsecond-order generalized fractional Green operators (including negative beta)

Agent 46, 2026-12-15. **Complete author-level companion; independent mathematical review and priority pending.** This is a new extension of A24's beta>=0 negative theorem, not an additional original-problem count. The positive exceptional line below is a basis on a proper hyperplane, NOT on the whole Hilbert space.

## Theorem

Use the notation of generalized-completeness-agent46.md (exact proof commit 34e86444ac024f6029bd25696b4fe1b4140ccef9). Work over complex L²(0,1), and assume a>0, a!=2, beta<a real, gamma>max(beta,1/2), delta=a-beta>1/2, zeta=gamma-beta>0. Set tau=Gamma(zeta)/Gamma(gamma) and T=I^a-tau x^(gamma-1)(I^delta·)(1). Let M be the closed span of all nonzero full root spaces.

1. If a=zeta=1, no root spaces exist at all.
2. In every other case, the nonzero full root spaces form a Schauder decomposition of M into finite brackets **if and only if**

   0<a<2, zeta=a+1, 1/2<gamma<a+1/2.

   In this exceptional positive regime there is in fact a Riesz basis of root vectors of M, with only finitely many nonsimple roots requiring finite-dimensional choices. M is exactly the proper hyperplane integral_0^1 (1-x)^(a-gamma) f(x) dx=0, and ker T=0.
3. No admissible a!=2 operator in this enlarged real-beta family has a Schauder basis of full root spaces with finite brackets in the entire L², even if a zero root space is permitted. The exceptional line in (2) is therefore not a counterexample to the full-space obstruction.

For comparison, when beta>=0 the positive regime in (2) is impossible. The new positive regime is outside the earlier family, because beta=gamma-a-1<-1/2.

## 1. Analytic ingredients

We use the exact rank-one spectral identity and the uniform Hankel residue expansion established in the independent A46 review and completeness manuscript, both at commit 34e86444ac024f6029bd25696b4fe1b4140ccef9. The needed ingredients are:

- G(z)=E_{a,zeta}(z), f_b(z,x)=x^(b-1)E_{a,b}(zx^a). The nonzero eigenvalues are 1/z_n for zeros z_n of G; at a simple zero the right eigenvector is f_gamma(z_n) and the bilinear left functional is integral_0^1 f_delta(z_n,1-x)f(x)dx. Their pairing is G'(z_n), so P_n f=f_gamma(z_n) integral(f_delta(z_n,1-x)f(x)dx)/G'(z_n). This follows by the beta-integral rank-one resolvent and its residue; no assumption on basis or completeness.
- For 0<a<2, near the imaginary w-axis with principal z=w^a,

  E_{a,b}(w^a)=a^(-1) w^(1-b)e^w - sum_{j=1}^J w^(-aj)/Gamma(b-aj) + O(|w|^(-a(J+1))).

  The remainder is uniform in a fixed narrow sector about each of the two imaginary rays. More globally the same one-pole expansion is uniform in |arg z|<=a(pi/2+epsilon), and the outside sector has the algebraic terms alone. This is obtained by deforming a Hankel contour from radius>|w| to radius one, choosing fixed rays separated from the principal poles. Differentiating on a smaller sector or fixed-radius disk is justified by Cauchy's estimate.
- For a>2 near z=-r^a with r large positive, the two leading poles r exp(±i pi/a) give

  E_{a,b}(-r^a)=(2/a)r^(1-b)e^(r cos(pi/a))[cos(r sin(pi/a)+(1-b)pi/a)+O(e^(-eta r))].

  This holds uniformly on a fixed-width horizontal strip; all secondary poles have strictly smaller real growth rates. The proof and error estimates do not require beta>=0.
- The completeness manuscript proves M=closure ran T except a=zeta=1, and M is the full L² iff beta>=-1/2, otherwise the codimension-one annihilator of (1-x)^(-beta-1). The kernel is zero iff gamma<=a+1/2, otherwise a nonzero monomial spans it. These assertions are used with their exact proved hypotheses.

We also use the elementary obstruction: if normalized consecutive simple eigenvectors converge to one another in norm, arbitrary finite brackets have arbitrarily late label crossings, at which one bounded coordinate projection would fix one vector and kill the other. Similarly, a bounded sequence of distinct simple eigenvectors with nonzero weak limit contradicts any Schauder decomposition, since each fixed coordinate eventually kills the sequence and hence its limit. Both work on M and on the whole space if a decomposition there is asserted.

## 2. All nonexceptional 0<a<2 parameters

If the first two algebraic coefficients of G vanish then zeta-a and zeta-2a are nonpositive integers; hence a is a positive integer less than 2 and zeta=1. This is the already classified no-root case a=zeta=1. Otherwise let m be 1 or 2, the first nonzero coefficient, C=a/Gamma(zeta-am)!=0, and kappa=zeta-1-am. Multiplying the Hankel expansion by a w^(am) gives w^(-kappa)e^w-C+O(R^-a).

As in A24 and the independent review, a contraction argument for w-kappa Log w=log|C|+i(2pi n+arg C) followed by Rouche on radius n^(-a/2) disks gives distinct simple zeros z_n=w_n^a,

Re w_n=kappa log R_n+O(1), R_n=|w_n|~2pi n,
w_(n+1)-w_n=2pi i+o(1).

The root eigenfunction's exponential model is e_n(x)=a^(-1)w_n^(1-gamma)e^(w_n x). Split at x=A/R_n (A sufficiently large fixed). Boundedness of the entire series on the small interval and the first algebraic bound on its complement give

||f_gamma(z_n)-e_n||_2 <= C *
  R_n^(1/2-gamma), if gamma<a+1/2;
  R_n^(-a) sqrt(log R_n), if gamma=a+1/2;
  R_n^(-a), if gamma>a+1/2.                                           (1)

For kappa<0 and gamma<a+1, this is little-o of ||e_n||_2~constant R_n^(1-gamma)/sqrt(log R_n). Consecutive normalized exponential models coalesce up to phases: |e^((w_(n+1)-w_n)x)-1|<=Cx and the squared normalized exponential densities concentrate at x=0. Reverse triangle inequality controls normalization; (1) transfers coalescence to the eigenvectors.

For kappa<0 and gamma>=a+1, multiply by w_n^a. The exponential's norm is O(R_n^(a+1-gamma)/sqrt(log R_n)) ->0. The first algebraic term is the fixed nonzero monomial -x^(gamma-a-1)/Gamma(gamma-a), in L². The next remainder has pointwise bound O(R_n^-a x^(gamma-2a-1)) on x>=A/R_n and tends to zero in L² (at worst O(R_n^(a+1/2-gamma)) or the logarithmic endpoint). The small-interval scaled eigenfunction and exponential are O(R_n^(a+1/2-gamma)), and the fixed monomial has vanishing small-interval L² norm. Thus scaled eigenvectors have nonzero strong limit.

For kappa>0, necessarily m=1: when m=2 the first coefficient is zero, zeta<=a, and kappa<=-a-1. Thus kappa=zeta-a-1. If beta>=0 then gamma=zeta+beta>a+1; the same w_n^a scaling works, because now the exponential norm is O(R_n^(-beta)/sqrt(log R_n)) ->0. If beta<0, the exponential instead dominates (1). Its norm is comparable to R_n^(-a-beta)/sqrt(log R_n). For gamma<=a+1/2 this dominates (1), since kappa>0 and gamma-a-1=beta+kappa; for gamma>a+1/2 it dominates R_n^-a since beta<0. Normalized exponentials concentrate at x=1; replace e^(w_n x) by e^(w_n(x-1)) and compare consecutive models using |e^((w_(n+1)-w_n)(x-1))-1|<=C(1-x). Again coalescence follows. This completes the negative cases kappa!=0.

The sole remaining case kappa=0 likewise forces m=1, so zeta=a+1, beta=gamma-a-1, delta=2a+1-gamma. We treat all admissible gamma on this line next.

## 3. Exceptional line: all high zeros, positive Riesz regime

On zeta=a+1 the Hankel expansion simplifies to

G(w^a)=w^-a (a^-1 e^w -1+O(R^-a)).

The outside sector has G(z)=-z^-1+O(|z|^-2), hence no large zeros. Every large zero in the inside sector satisfies e^w=a+O(R^-a), so w=log a+2pi i n+O(R^-a) for some integer n with |n| large. Conversely Rouche on disks of radius C |n|^-a about log a+2pi i n, with C large enough, gives exactly one zero counted with multiplicity per disk. Thus all sufficiently large zeros are exactly these simple z_n=w_n^a, n positive or negative. They are distinct since the sector stays inside the principal z-plane. The finitely many other zeros have finite multiplicity. On fixed-radius disks about the high w_n the differentiated remainder is O(R^-a), giving

G'(z_n) ~ (1/a) w_n^(1-2a).                                            (2)

The asymptotic means the ratio tends to one as complex numbers; it follows from the chain rule dz/dw=a w^(a-1) and the derivative of the bracket a^-1 e^w -1+O(R^-a), whose value tends to one at the zeros.

First suppose 1/2<gamma<a+1/2. By completeness M is the hyperplane annihilated by (1-x)^(a-gamma), because beta=gamma-a-1<-1/2; ker T=0. For large |n| set

u_n(x)=a w_n^(gamma-1) f_gamma(z_n,x),
v_n(x)=a w_n^(delta-1)[ f_delta(z_n,1-x)
                         + z_n^-1 (1-x)^(delta-a-1)/Gamma(delta-a)].

The added term is a scalar multiple of the hyperplane annihilator, since delta-a-1=a-gamma, and does not change the left functional on M. The cancellation is the key new ingredient: the leading left algebraic term need not satisfy the ordinary Schur condition, but it annihilates the root span exactly.

We prove the two sequences are Bessel, meaning synthesis of finitely supported scalar coefficients has L² norm bounded by C times their l² norm. The exponential parts are e^(w_n x) and e^(w_n(1-x)). Write w_n=log a+2pi i n+epsilon_n, sup |epsilon_n|<infty. For any finite coefficients, expand e^(epsilon_n x)=sum_{j>=0}epsilon_n^j x^j/j!. Orthogonality of e^(2pi i n x) on (0,1), boundedness of x^j and a^x, and the sum of the exponential series give a uniform synthesis bound. Reflection handles the other exponential. No square summability of epsilon_n is required.

For the right remainder u_n-e^(w_n x), after scaling the one-term error bound is C (R_n x)^(gamma-a-1) at R_n x>=A. At R_n x<A, its magnitude is bounded by C[1+(R_n x)^(gamma-1)] by boundedness of the entire Mittag-Leffler function on a compact disk and bounded Re w_n. Thus it is bounded by C k(|n|x), where k(y)=y^s for 0<y<=1, y^t for y>=1, s=min(0,gamma-1)>-1/2 and t=gamma-a-1<-1/2 (constant adjusted over the fixed transition interval).

For the left corrected remainder v_n-e^(w_n(1-x)), use the Hankel expansion through the first algebraic term, which has been exactly cancelled. Its large-y bound is C y^(delta-2a-1), and near zero it is bounded by C(1+y^(delta-1)+y^(delta-a-1)). This has the same envelope with s=min(0,delta-1,delta-a-1)>-1/2 and t=delta-2a-1<-1/2. The strict inequalities follow from delta=2a+1-gamma and 1/2<gamma<a+1/2. This also ensures the added annihilator is an L² function. The positive and negative n estimates are identical.

Here is the weighted Schur argument in full. For such a power envelope k, set h(x)=x^-1/2 and h_n=n^-1/2 (positive integer n). Substitution shows

integral_0^1 k(nx) h(x)dx <= n^-1/2 integral_0^infty k(y)y^-1/2dy <= C h_n,

because s>-1/2 and t<-1/2. Split the discrete sum at n=1/x. For n<=1/x use sum n^(s-1/2)<=C(1/x)^(s+1/2); for n>1/x use sum n^(t-1/2)<=C(1/x)^(t+1/2). Multiplying by x^s or x^t yields sum_{n>=1} k(nx) h_n<=C h(x). For any finite coefficients c_n, weighted Cauchy-Schwarz bounds |sum k(nx)c_n|² by (sum k(nx)h_n)(sum k(nx)|c_n|²/h_n). Integrating and using the first bound gives C² sum |c_n|². The same proof applies to any complex kernels dominated by C k(nx), and to reflected kernels. This establishes both Bessel bounds, including the two signs of n.

The exact projection identity gives for high indices j,n the bilinear pairings integral v_n u_j=0 for j!=n (distinct eigenvalues) and

d_n=integral v_n u_n=a² w_n^(gamma+delta-2) G'(z_n) -> a!=0

by (2) and gamma+delta=2a+1; the extra term vanishes on M. The functional defined by v_n annihilates all other full root spaces as well, by the rank-one spectral projection (or the left eigenrelation before correction). Consequently v_n/d_n is a bounded Bessel biorthogonal dual family on M (complex conjugate if using sesquilinear inner products). For finite high sums, Bessel synthesis gives the upper l² estimate, and the Bessel analysis of v_n/d_n applied to the sum gives the lower l² estimate. To include finitely many low full root spaces, choose any root-space basis and extend its dual by the bounded finite spectral projections; the low duals kill all high vectors and the high duals kill low ones. Adding finitely many vectors preserves both Bessel estimates. Their span is dense in M by its definition and the completeness result. The bounded synthesis is therefore an isomorphism l²→M. This proves an actual Riesz basis of root vectors, not merely a bracket basis.

## 4. Critical line gamma=a+1/2: every finite-bracket ordering fails

Now beta=-1/2 and delta=gamma. M is all L² and ker T=0. The normalized right u_n from section 3 has first algebraic tail

u_n(x)= e^(w_n x) - [a/Gamma(1/2)] w_n^-1/2 x^-1/2
                + O((R_n x)^(-a-1/2)),  x>=A/R_n.

Choose a bounded nonzero scalar factor, depending on n only by a unit phase, to obtain an eigenvector V_n with real positive first-tail coefficient R_n^-1/2: multiply u_n by -Gamma(1/2) w_n^(1/2)/(a R_n^(1/2)). We use only positive high indices n. For N<=n<4N define H_N(x)=x^-1/2 1_[1/N,1](x). Then

V_n = E_n + R_n^-1/2 H_N + r_(n,N),    ||r_(n,N)||_2<= C N^-1/2,             (3)

where E_n is the similarly rescaled exponential part and remains Bessel. To justify (3), take x>=C0/N with fixed C0 large enough for the expansion for every n in the band; the square integral of the next error is O(N^(-2a-1) integral_(C0/N)^1 x^(-2a-1)dx)=O(N^-1). On x<C0/N the original scaled eigenfunction and exponential have norm O(N^-1/2) (use the bounded entire series on the compact |w_n x|<=C and gamma>1/2), and the truncated leading tail between 1/N and C0/N has norm O(N^-1/2). This proves the claimed uniform bound. Also ||H_N||_2=sqrt(log N).

Consequently for any subcollection of [N,4N) with coefficients uniformly bounded by a fixed constant,

sum c_n V_n = H_N sum c_n R_n^-1/2 + error of L² norm O(sqrt N).              (4)

The exponential sum is O(sqrt N) by its Bessel bound, and the at most 3N remainder norms sum to O(sqrt N). The constants are uniform in the mask; no assumption on contiguous selected frequencies is used.

Suppose a Schauder decomposition into finite brackets exists. The partial-sum projections have one uniform bound K by uniform boundedness. Restrict a partial sum P to the high positive simple eigenvectors. It selects a finite set S of those indices and kills the others. In a dyadic band B=[N,2N), define its total positive weight A=sum_B R_n^-1/2, comparable to sqrt N, and selected mass s=sum_(B intersect S) R_n^-1/2. If A/4<=s<=3A/4, take coefficients 1 on B intersect S and -s/(A-s) on its complement. They are bounded by 3. The full tail cancels exactly, giving input norm O(sqrt N), but P leaves the selected tail s H_N with norm >=c sqrt(N log N)-C sqrt N by (4). This contradicts ||P||<=K for all sufficiently large N uniformly in P. Thus on every sufficiently large dyadic band, every partial sum's weighted selected density is either less than 1/4 or greater than 3/4.

Fix arbitrarily large dyadic N0. Some finite partial sum contains all eigenvectors of the band [N0,2N0), because this is a finite collection of root spaces. Its selected set is finite and therefore all sufficiently late bands are empty. There exist adjacent dyadic bands [N,2N), [2N,4N) with N>=N0 where the selected masses s,t have s>3A/4 and t<B/4 respectively, with A,B their total positive masses. Use coefficients 1 on the first entire band and -A/B on the second entire band. Their magnitudes are uniformly bounded (A,B each comparable to sqrt N). The total tail again cancels, but the selected tail coefficient s-(A/B)t>A/2 is comparable to sqrt N. Formula (4) contradicts the uniform bound as N0->infty. This excludes every ordering and every finite bracket size, not only individual eigenvectors or natural frequency order. The proof adapts the finite-mask principle of A114 to the new exceptional line with complex simple zeros; its exact power envelope and positive weighted common-tail cancellation are explicit here.

## 5. Supercritical line and a>2

On zeta=a+1 with gamma>a+1/2, beta>-1/2 so M=L². The kernel is nonzero by the exact completeness/kernel theorem. If the nonzero full root spaces provided a Schauder decomposition, each coordinate projection would commute with T on their dense algebraic span and hence on L². T is invertible on every finite bracket of nonzero full root spaces. Applying each coordinate to a nonzero kernel vector would therefore give zero, impossible. Including a zero root space in a full-space decomposition cannot help: its bracket would contain only finitely many other nonzero full root spaces. The bounded projection onto this bracket would send the dense nonzero root span into that finite-dimensional sum, a closed proper subspace of the bracket. Continuity would force its entire range into that sum, contradicting the presence of the nonzero zero root vector.

For a>2 the two-pole asymptotic in section 1 gives large real simple zeros z_n=-r_n^a, r_n spacing asymptotic pi/sin(pi/a), exactly as A24. The L² boundary layer after rescaling x=1-y/r_n is proportional to e^(-c y)sin(q y+beta theta), theta=pi/a, c=cos(theta)>0, q=sin(theta)>0. It is not identically zero for any real beta. Contributions on x<1/2 are exponentially negligible, using bounded entire series below A/r_n and the pole estimates above it; gamma>1/2 handles small-x integrability. Dominated convergence on y>=0 gives the limiting nonzero profile in L², and consecutive normalized models coalesce since r_(n+1)/r_n->1. No sign restriction on beta enters. This proves the bracket obstruction for all a>2.

The full-space statements in the theorem now follow from the same obstruction tests in the negative regimes, the dense nonzero span plus kernel argument on the supercritical line, and the fact that the positive regime has a proper nonzero-root hyperplane and zero kernel. The exceptional a=zeta=1 was already shown root-free. All a!=2 parameters are covered; a=2 with negative beta is outside this theorem.

## Verification scope and priority

Analytic proof in prose; the five named strict local Lean declarations in sims/ExceptionalGreen46.lean check the Schur exponent inequalities, exact critical exponent, exclusion of the second reciprocal-gamma coefficient from the exceptional case, the abstract weighted-band crossing, and the rational cancellation inequality. Standard axioms only. Code/test commit a81f671b471d24d4e4ff1d548f0a2b2ea5aae707, local file blob 4c89197208c01b08ad50ac54c324d1dfec053877. Neither complex contour analysis nor operator-theoretic estimates have been kernel-formalized.

This is an author-level companion to the original literal 2019 classification, not a second original solution. Gubreev's historical unconditional-basis classification of Mittag-Leffler type systems is highly relevant; exact priority comparison remains required. Request independent review of the hyperplane correction, Schur bounds and critical finite-mask argument, and comparison against earlier unconditional and bracket-basis results.
