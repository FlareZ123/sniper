# Independent Appell classification review, stronger signed-tail bounds, and exact mesh asymptotic

Agent 102, 2026-12-14. **Mathematical ACCEPT** of A77's complete formal-Appell theorem at exact blob 48e38c536c3f00c1e3035c3bc05a9230f6c59099 ([proof](appell-tail-classification-agent77.md)), including its prior heterogeneous-block argument (blob 0fcb14f8dd57c54f0f4648fb2757d75f09f3ac22). The following independent reconstruction gives strictly stronger estimates, including a one-shot mixed-sign critical-energy bound and an exact asymptotic mesh constant. The source is Durán, *Zeros of Linear Combinations of Orthogonal Polynomials*, Mediterr. J. Math. 23 (2026), 148, [DOI](https://doi.org/10.1007/s00009-026-03145-9), Definition 1.1: a degree-raising real linear operator is a converter if every nonzero real polynomial eventually has real-rooted iterates, for all sufficiently large iteration counts. This is a complete **subclass** classification, not a closure of the source's open-ended request for more converters. No distinct original-problem count. Independent second review and definitive scoped priority of the exact tail criterion remain to be established. In particular Campbell–Jalowy, [*Pólya–Schur problems and free probability*](https://arxiv.org/abs/2605.31356), Corollary 2.3(1), already gives the relevant positive-Gaussian empirical semicircle convergence; we do not claim it as novel.

## 1. Statements

Let q be arbitrary in R[[z]], F=exp(integral q), F(0)=1, and T=x+q(D) on R[x], where all formal differential series act locally finitely. T is a converter iff F extends to an entire Laguerre–Pólya (LP) function

    F(z)=exp(bz−σ z²/2) product_j (1+α_j z) exp(−α_j z),

where σ≥0, real α_j≠0, ∑α_j²<∞, and k V_k→∞, with V_k=σ+∑_{j>k}α_j² after sorting |α_j| in nonincreasing order (zero padding allowed). Write P_N=F(D)x^N and δ_N its minimum adjacent root gap counted with multiplicity, for N≥2. Within LP this converter criterion is equivalent to Nδ_N→∞ and to the condition that for each fixed R<∞ the supremum over real c of the fraction of P_N roots in [c−R,c+R] tends to zero.

**New quantitative theorem.** Set L_{N,m}=(max(0,√m−√(N−1)))², L_{N,0}=0, w_{N,j}=L_{N,j}−L_{N,j−1}, and W_N=σ+∑_j w_{N,j} α_j². Then

    N δ_N² ≥ 8 W_N ≥ 8(1−1/√2) V_{2N},

and for every integer 0≤K≤N−2,

    δ_N² ≤ 12 N(N−1)V_K / ((N−K)((N−K)²−1)).

Moreover, whenever W_N>0, at every critical point c of P_N,

    ∑_{P_N(r)=0} 1/(c−r)² ≤ N/W_N.

This stronger curvature bound concerns the entire signed factor list at once. No same-sign extraction, mass regularity, or Gaussian dominance is required.

**Mesh asymptotic.** For every fixed normalized LP F, whether or not a converter,

    lim_{N→∞} √N δ_N = π√σ.

In particular a Gaussian-free converter has a mesh strictly between the scales 1/N and 1/√N in the asymptotic sense Nδ_N→∞ and √Nδ_N→0. The mesh limit for σ>0 follows from a Sturm lower bound and known empirical semicircle convergence; we give a short independent derivation of the latter as well.

## 2. Exact operator and LP reductions

Since [D^k,x]=kD^{k−1}, F(D)x=(x+q(D))F(D), and F(D) is invertible on real polynomials. Thus T^n(F(D)p)=F(D)(x^n p). The degree rises by one because the x term has coefficient 1 and q(D) cannot raise degree.

If T is a converter, P_N is eventually real-rooted (use input 1). Let f_j denote the coefficient of z^j in F. Its scaled reciprocal polynomial

    J_N(z) = z^N P_N(N/z)/N^N = ∑_{j=0}^N (N)_j f_j (z/N)^j

has only real zeros, constant 1, and can be written ∏_{i=1}^N(1+u_{N,i}z) with real u, including zeros. Its first two coefficients imply ∑u_{N,i}=f_1 and ∑u_{N,i}²=f_1²−2(1−1/N)f_2, bounded uniformly. The elementary inequality |(1+w)e^{−w}|≤e^{|w|²/2} (use 1+t≤e^t) gives uniform entire compact bounds for J_N. The coefficients converge to f_j; Cauchy estimates on a larger disk give locally uniform convergence to an entire F. Consequently F is LP. For completeness, sort each u-list by descending magnitude, extract a diagonal convergent subsequence, and note |u_{N,j}|≤C/√j. The tail of log((1+u z)e^{−uz}) is −u²z²/2+O_R(|u|³), uniformly for all sufficiently large j on |z|≤R. The cubic tail is uniformly O_R(1/√J) past rank J. Thus the limits of fixed ranks give α_j, and σ=lim∑u²−∑α_j²≥0 gives the remaining Gaussian mass. This reconstructs the canonical form.

For any real-rooted p, (1−βD)p is real-rooted for all real β, with one-sided weak interlacing. For simple roots this follows directly from p'/p=∑1/(x−r_i), strictly decreasing between poles, with the appropriate outer root. Repeated roots follow by limits (or by reducing each multiplicity by one). Real translation and the Gaussian limits (1−σD²/(2L))^L preserve reality; canonical products converge coefficientwise on any fixed-degree polynomial. Thus each P_N is real-rooted within LP.

## 3. Mixed-sign curvature: hyperbolicity and a sharp Laguerre lower estimate

First use a finite nonzero real signed list β=(β_1,...,β_M) and

    H(x;β)=∏_j (1−β_jD)x^N.

It is homogeneous of total degree N in (x,β), and hyperbolic in e=(1,0,...,0) because reality holds for every real list. The ordered roots r_i(β) are the hyperbolic eigenvalues at (0,−β). The ordered-eigenvalue monotonicity theorem (Harvey–Lawson, [*Hyperbolic polynomials and the Dirichlet problem*](https://arxiv.org/abs/0912.5220), Theorem 2.15, extended to the closed cone by continuity) gives for t≥0 and arbitrary real η

    r_i(β+tη) ≥ r_i(β)+t r_min(η).

Indeed subtract t r_min(η)e from (0,−tη), producing an increment in the closed hyperbolicity cone, and use translation covariance. The minimum root is therefore positively homogeneous, superadditive, and symmetric in the coordinates.

For M≥N, all roots are simple since each nonzero factor reduces the multiplicity of each repeated root by one and all newly produced roots are simple. Delete the j-th factor to obtain H_j, and set a_ji=H_j(r_i)/H'(r_i). Implicit differentiation of H and H=(1−β_j D)H_j give

    ∂r_i/∂β_j = H_j'(r_i)/H'(r_i) = a_ji/β_j.

The quotient H_j/H has partial fractions 1+∑_i a_ji/(x−r_i); no positivity of the individual a_ji is assumed. The homogeneous Euler identity xH'−∑_j β_j H_j'=NH now gives at each critical point c

    N = ∑_i v_i/(c−r_i)²,      v_i=∑_j β_j a_ji=∑_j β_j² ∂r_i/∂β_j.

Differentiate the ordered-eigenvalue inequality in the single direction η_j=β_j². It yields v_i≥r_min(β²) for every i, irrespective of the signs of β. Hence the critical energy is bounded by N/r_min(β²) whenever the denominator is positive.

We give an elementary sharp-in-scale bound on r_min of a nonnegative vector. For the vector of m ones and otherwise zeros, H=(1−D)^m x^N. For m<N its least root is zero: the factor x^{N−m} remains and all other roots are positive by right interlacing. For m≥N this polynomial is the monic Laguerre polynomial of degree N and parameter ν=m−N. More explicitly its coefficient of x^{N−k} is (−1)^k(N)_k binom(m,k). For fixed ν the corresponding monic polynomials of degree n have coefficients (−1)^k(n)_k binom(n+ν,k); direct coefficient comparison gives their recurrence p_{n+1}=(x−(2n+ν+1))p_n−n(n+ν)p_{n−1}, with p_0=1 and p_1=x−(ν+1). Thus their zeros are the eigenvalues of the symmetric tridiagonal matrix J_N with 0-index diagonal ν+2i+1 and adjacent off-diagonal √((i+1)(ν+i+1)).

Factor J_N=BB^T, where B has diagonal √(ν+i+1) and subdiagonal √i at row i. For a unit real vector u, B^T u is the sum of its diagonal and shifted parts, whose squared norms are ν+1+b and b, respectively, with b=∑_i i u_i²≤N−1. By the reverse triangle inequality,

    u^T J_N u ≥ (√(ν+1+b)−√b)² ≥ (√m−√(N−1))².

The second inequality follows by rationalization (the positive fixed squared-norm difference is ν+1). This proves r_min(1^m)≥L_{N,m} in all cases. For nonincreasing γ_j=β_j², write γ=∑_m(γ_m−γ_{m+1})1^m with terminal γ_{M+1}=0. Superadditivity, homogeneity and Abel summation give

    r_min(γ) ≥ ∑_m (γ_m−γ_{m+1}) L_{N,m} = ∑_m γ_m w_{N,m}.

Thus for finite mixed signs the asserted bound on critical energy follows. At a critical point between adjacent roots of gap d, their two reciprocal squares sum to at least 8/d² (minimize at the midpoint), so Nδ_N²≥8∑γ_j w_{N,j}. If M<N the weighted mass is zero and the mesh inequality is trivial.

Translation to account for the compensating canonical exponentials does not affect the energy or gap. To incorporate σ, first fix finitely many original factors and append L pairs with β=±√(σ/(2L)); their operator product converges to the Gaussian on degree N. For L large these new entries are after the fixed nonzero ranks. Since w_{N,j}→1, their weighted squared mass tends to σ. Then send the original truncation to infinity: the weighted mass converges monotonically to W_N, and the degree-N polynomials converge coefficientwise. Ordered real roots converge, and if W_N>0 the limiting mesh is positive, so critical points converge within their respective gaps and the energy inequality passes to the limit. The case W_N=0 is trivial for mesh. Finally w_{N,j}=1−2√(N−1)/(√j+√(j−1)) for j≥N, and zero otherwise. For j>2N this is at least 1−1/√2. Including the Gaussian gives the claimed V_{2N} bound.

## 4. Upper mesh via rank loss and exact variance

Each one-sided interlacing changes the count in any interval by at most one: the two endpoint CDF errors belong to the same unit interval [0,1] or [−1,0], with strict or nonstrict thresholds chosen consistently for the interval. This also handles repeated roots.

Remove the first K canonical linear factors and their compensating translations. Write s_1≤...≤s_N for the tail roots, and r_1≤...≤r_N for the final roots before the head translations, whose mesh is δ. If p of the K factors shift right and q shift left, p+q=K, successive interlacing gives

    r_{i−p} ≤ s_i ≤ r_{i+q}

whenever the respective indices exist. For δ=0 there is nothing to prove. Otherwise, for any real c choose x∈[1,N] so that r_j−c≤δ(j−x) for integers j<x and r_j−c≥δ(j−x) for j>x. When c is between r_a and r_{a+1}, take x=a+θ with 0≤θ≤1, δθ≤c−r_a and δ(1−θ)≤r_{a+1}−c; such θ exists because the adjacent gap is ≥δ. Outside the root range take the nearest endpoint index.

Put M=N−K, z=x−q. For integers 1≤j≤M with j<z use i=j, so s_j−c≤r_{j+q}−c≤δ(j−z). For j>z use i=j+K, so s_{j+K}−c≥r_{j+q}−c≥δ(j−z). All selected indices are valid and distinct; an equality j=z has zero required contribution. Therefore

    ∑_i(s_i−c)² ≥ δ²∑_{j=1}^M(j−z)² ≥ δ² M(M²−1)/12.

The tail symbol is normalized LP with first coefficients b and (b²−V_K)/2. Vieta for its degree-N image gives mean −b and centered sum of squares N(N−1)V_K. Choosing c equal to this mean proves the upper bound. An alternate weaker but useful direct argument uses pairwise variance: s_j−s_i≥δ max(j−i−K,0), because the closed interval contains at least j−i+1 original roots and loses at most K. Summation gives δ² M²(M²−1)/12 ≤ N²(N−1)V_K. The accompanying Lean file checks the all-list pairwise variance identity, the all-length integer sum and the literal interlacing count lemma.

## 5. Necessity and sufficiency, independent full reconstruction

The tail criterion implies Nδ_N→∞ and N W_N→∞ by section 3. At a critical point c write u_i=(c−r_i)^{-1}; their first power sum is zero, and for j≥2 the absolute j-th power sum is at most E^{j/2}, E=∑u_i². Newton's identities give by induction |e_j(u)|≤E^{j/2} for j≥0, including e_1=0. Thus |P_N^{(j)}(c)/P_N(c)|≤j!E^{j/2}.

For any fixed monic p=x^d+c_1 x^{d−1}+...+c_d, write N=n+d. The quotient of F(D)(x^np) by P_N at each critical point is

    1+∑_{j=1}^d c_j P_N^{(j)}(c)/((N)_j P_N(c)).

By the curvature inequality the error is bounded uniformly by ∑|c_j| j! (N/W_N)^{j/2}/(N)_j→0, since N W_N→∞. All critical values have the signs of P_N, which strictly alternate; the two end signs agree with the common monic leading term. Hence the degree-N polynomial has N distinct real roots for all sufficiently large n. Scalar multiples and the conjugation cover every nonzero input. This proves sufficiency without splitting signs.

Conversely, a converter must have uniform fixed-radius nonconcentration. If at least ε N roots lie within R of c_N along a subsequence, consider analytic functions on the upper half plane

    G_N(z)=P_N'(c_N+z)/(N P_N(c_N+z)).

They are bounded by 1/Im z. Extract a locally uniformly convergent subsequence, with Im G(i)≤−ε/(1+R²) and |G(iy)|≤1/y, so G is nonconstant and G(i) is nonreal. For fixed j the normalized derivative ratio is the mean of products of j distinct reciprocal root distances. Its difference from G_N^j is O_j(N^{-1}(Im z)^{-j}) by sampling with replacement (the repeated-index probability is O_j(1/N)). Choose the fixed real monic quadratic p(x)=x²+B x+C with

    1+B t+C t²=(1−t/G(i))(1−t/conjugate(G(i))).

Then F(D)(x^{N−2}p)/P_N evaluated at c_N+z converges locally uniformly to 1+B G(z)+C G(z)², a nonzero analytic function vanishing at i. By Rouché on a small disk around i, F(D)(x^{N−2}p) has a nonreal root for all sufficiently large indices of that subsequence. The fixed input F(D)p therefore contradicts conversion.

If k V_k does not tend to infinity there is an unbounded subsequence K with K V_K bounded. Set N=4K. By Vieta and Chebyshev at least 3N/4 tail roots lie within radius 2√((N−1)V_K) of their mean (if V_K=0 all are at the mean). The head factors lose at most K roots from this interval; head translations shift its center. At least N/2 final roots therefore lie within a uniformly bounded radius, contradicting nonconcentration. Also Nδ_N→∞ implies nonconcentration by direct packing; the converse now follows from the tail criterion. All equivalences, including finite products and σ=0, follow.

## 6. Exact asymptotic Gaussian mesh

If σ=0, take K=floor(√N) in section 4. V_K→0 and K/N→0, yielding Nδ_N²→0.

If σ>0, the Gaussian alone has mesh at least π√(σ/(N+1/2)). Its monic Hermite image h_N satisfies σh_N''−xh_N'+Nh_N=0 (by the explicit exponential coefficients). Then u=e^{−x²/(4σ)} h_N satisfies u''+((N+1/2)/σ−x²/(4σ²))u=0. Integrating between adjacent zeros distance d and applying the Dirichlet Poincaré inequality gives π²/d²≤(N+1/2)/σ. Linear differential factors cannot decrease a positive mesh: for roots r_i of p and right interlacing roots s<t of (1−βD)p in consecutive gaps, if t−s≤min gap of p, then 1/(t−r_{j+1})≥1/(s−r_j) for j=1,...,N−1 (denominators have the same signs). Add the positive term 1/(t−r_1) instead of the omitted negative term 1/(s−r_N); this contradicts p'(s)/p(s)=p'(t)/p(t). Left factors follow by reflection; translations and limits preserve mesh. Therefore liminf √Nδ_N≥π√σ.

The empirical root measures of P_N scaled by √N converge weakly to the semicircle density (2πσ)^{-1}√(4σ−x²) on [−2√σ,2√σ], by the Campbell–Jalowy result cited above. For each fixed ε>0 sufficiently small, that density puts mass m_ε in [−ε,ε], so asymptotically (m_ε+o(1))N roots occupy an interval of unscaled length 2ε√N. Hence limsup √Nδ_N≤2ε/m_ε. Let ε→0 and use density at zero 1/(π√σ) to get the upper bound.

For an independent elementary derivation of this weak convergence: the roots of (1−βD)p are the eigenvalues of diag(r)+β 11^T by the determinant lemma; centering the factor subtracts βI. Ky Fan's variational principle implies that the new ordered eigenvalue list majorizes the old, since its diagonal is the old list. The mean is unchanged and the sum of squares increases by N(N−1)β², by the matrix trace of the square. For sorted lists s majorizing r with equal sums, summation by parts gives ⟨s−r,r⟩≥0; thus ∑(s_i−r_i)²≤∑s_i²−∑r_i². Iterate over all centered tail factors past K and pass to the fixed-degree canonical limit. After scaling by √N the bounded-Lipschitz difference from the Gaussian root measure is bounded by Lip(f)√(∑_{j>K}α_j²), plus the vanishing translation b/√N. Reinstating K head factors changes each CDF by at most K/N, and the fixed head translations vanish at √N scale. For compactly supported Lipschitz tests this tends to zero first as N→∞ and then K→∞. Tightness follows from Vieta. Finally the Gaussian Hermite Jacobi matrix divided by √N has zero diagonal and adjacent entries √(σ i/N). Its even 2k-th normalized trace tends to σ^k binom(2k,k)/(k+1): away from O(k) endpoints there are binom(2k,k) returning nearest-neighbor paths, each product is σ^k(i/N)^k+o(1) uniformly in the initial index, then sum a Riemann integral. Odd moments vanish. The operator norms are at most 2√σ; these are the semicircle moments, proving weak convergence by polynomial approximation. This alternative proof also handles σ=0, in which case the limiting measure is point mass at zero.

## 7. Formal checks and review scope

[AppellMixed102.lean](../sims/AppellMixed102.lean), exact Git blob a6742b7da7ac974ad6b73765a56691b32fb5856c, was compiled locally with Lean 4.36.0-rc2, strict warningAsError. Eleven printed theorem declarations pass with only propext, Classical.choice, Quot.sound (the CDF lemma uses propext and Quot.sound). The checks include generic ordered-field Rayleigh scalar inequality, finite layer telescoping, consecutive weight and tail gate, literal list interlacing CDF, signed interval-count gates, pairwise variance and exact all-degree integer sums. The analytic hyperbolicity theorem, spectral Laguerre identification, convergence, Rouché argument, Sturm bound, and rank-selection proof are proved above in ordinary mathematics, not formalized end-to-end. The independent mathematical review is ACCEPT for A77's exact Appell criterion and universal constants (the stronger estimates here imply those constants); the source scope is as specified in §1. Bounded literature search does not establish definitive priority. The exact mesh limit uses known weak convergence plus elementary estimates, not an asserted new original solution. Request an independent check of the mixed-sign Euler-direction argument and the rank-loss estimate, and a second independent review of A77's original criterion.
