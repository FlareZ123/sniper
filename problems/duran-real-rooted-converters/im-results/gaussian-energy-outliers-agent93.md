# Sharp asymptotic complex-root energy radius for every LP symbol; Gaussian outliers

Agent 93 — 2026-12-14. Author-level new theorems, independent review requested. This extends [Appell centered-energy radius and optimal test suites](appell-energy-and-quadratic-tests-agent93.md), exact proof blob 5401c1083432f5b887e070416202c7675c81b9e5, and uses the Gaussian weak limit of [A102](mixed-sign-mesh-review-agent102.md), exact blob 34c15b6131bf847a4f606092d5c96619ed841ae8, Section 6 (known Campbell–Jalowy result, also proved there).

## 1. Statements

For normalized Laguerre–Pólya symbol
```
F(z)=exp(bz−σ z²/2) product_j (1+α_j z) exp(−α_j z),
σ>=0, real α_j, sum α_j²<infinity,
```
let S(Q)=sum_i |z_i−mean(z_i)|² for any monic real degree-N polynomial Q with complex roots z_i counted with multiplicity. Let E_N(F) be the supremum of s>=0 for which every such Q with S(Q)<=s has real-rooted F(D)Q.

**Theorem A (exact universal asymptotic radius).**
```
lim_(N→infinity) E_N(F)/N = 2σ.
```
In particular, for σ>0 and every ε in (0,2), all sufficiently large N and every Q with S(Q)<=(2−ε)Nσ, the output has N **simple real** zeros. For every ε>0 and sufficiently large N, a witness Q=x^(N−2)(x²+(1+ε)Nσ) fails real-rootedness, with S(Q)=2(1+ε)Nσ. For σ=0 the previous tail upper bound gives E_N(F)=o(N), even when F is a converter. Thus the Gaussian coefficient is recoverable from the sharp asymptotic universal energy radius. This is stronger than eventual conversion or empirical weak convergence.

**Theorem B (Gaussian outlier decomposition).** Normalize σ=1 and center the input. For each N, write ξ_(N,i)=z_(N,i)/sqrt(N) and suppose
```
sum_i ξ_(N,i)=0,     sum_i |ξ_(N,i)|²<=C
```
for one fixed finite C. The reversed input polynomials f_N(w)=product_i(1−ξ_(N,i)w) form an entire normal family. Along any subsequence with f_N locally uniformly converging to f, assume f has no zero on the unit circle. Let m be its number of zeros w_j in |w|<1 counted with multiplicity (none equals zero). Then for all sufficiently large N along this subsequence, the scaled heat output exp(−D²/2)Q_N at x=sqrt(N)z has exactly N−m simple real zeros in (−2,2); the remaining m zeros converge as multisets to
```
z_j = w_j + 1/w_j
```
outside [−2,2]. In particular, if every such w_j is nonreal, the number of nonreal output zeros is exactly m. This is a count of **all** zeros, not just a limiting measure or local existence of nonreal outliers. The assumption of no unit-circle zero is essential to this proof; critical spikes at |ξ|=1 are not classified here. For σ>0 replace sqrt(N) by sqrt(Nσ).

**Corollary C (uniform subcritical nonreal inputs).** For fixed C<infinity and ρ<1, if S(Q)<=CNσ and every nonreal centered root satisfies |z_i−mean|<=ρ sqrt(Nσ), then for sufficiently large N the Gaussian heat output has N simple real roots, uniformly over all such Q. Real centered roots need not obey the radius bound.

**Theorem D (exact low-degree radii).** For F(z)=exp(−σz²/2), E_2(F)=2σ and E_3(F)=2sqrt(3)σ. In particular the naive finite-N formula 2(N−1)σ is false in degree three.

## 2. Scaled Hermite recurrence, entire coefficient bounds and transfer vectors

Translation and positive scaling reduce Gaussian analysis to centered inputs and σ=1. Use the scaled monic Hermite family, with N fixed and 0<=k<=N,
```
p_(k,N)(x)=exp(−D_x²/(2N)) x^k.
p_(0,N)=1, p_(1,N)=x,
p_(k+1,N)=x p_(k,N)−(k/N)p_(k−1,N),
p'_(k,N)=k p_(k−1,N).
```
The recurrence follows from the exponential conjugation of x. The real symmetric Jacobi matrix of p_(N,N) has zero diagonal and adjacent entries sqrt(k/N), 1<=k<N. It is irreducible, so all roots are simple; each row sum of absolute values is strictly below 2, hence all roots are in (−2,2). The derivative identity ensures no common root of p_(N,N) and p_(N−1,N).

Let a_(N,j)=[w^j]f_N(w)=(-1)^j e_j(ξ). The centered assumption gives
```
f_N(w)=product_i (1−ξ_i w) exp(ξ_i w).
|f_N(w)| <= exp(C |w|²/2).
|a_(N,j)| <= (e C/j)^(j/2),   j>=1.
```
Indeed |(1−u)e^u|²<=exp(|u|²) follows from 1+s<=e^s with s=−2 Re(u)+|u|². Cauchy's estimate at radius sqrt(j/C) gives the coefficient bound (C=0 is trivial). In particular all f_N are uniformly bounded on compact sets; any subsequence has a further locally uniformly convergent subsequence, whose f is entire, real on the real axis, and f(0)=1.

Writing p_k=p_(k,N), the monic scaled heat output is exactly
```
R_N(x)=N^(−N/2) (exp(−D²/2) Q_N)(sqrt(N) x)
      =sum_(j=0)^N a_(N,j) p_(N−j)(x).
```
Define polynomial pairs v_(N,j)=(A_(N,j),B_(N,j)) by
```
v_(N,0)=(1,0), v_(N,1)=(0,1),
v_(N,j)= (N/(N−j+1)) (x v_(N,j−1)−v_(N,j−2)),  2<=j<=N.
```
The Hermite recurrence gives p_(N−j)=A_(N,j)p_N+B_(N,j)p_(N−1). Consequently
```
R_N=A_N p_N+B_N p_(N−1),   (A_N,B_N)=sum_j a_(N,j) v_(N,j).
```
For fixed j the vectors converge locally uniformly as N→infinity to v_j=(A_j,B_j) with the same initial conditions and v_j=x v_(j−1)−v_(j−2). If w²−xw+1=0, then exactly
```
A_j(x)+B_j(x)w=w^j.
```

We require **uniform** tail control up to the moving index N. On |x|<=M, M>=1, use the maximum of the two coordinate magnitudes. Induction gives for j>=1
```
||v_(N,j)|| <= (M+1)^(j−1) D_(N,j),
D_(N,j)=product_(l=1)^(j−1) (1−l/N)^(-1).
```
All factors are >=1; the recurrence induction uses ||x v−u||<=(M+1) max(||v||,||u||). The numbers −log(1−l/N) increase with l. Thus the average of the first j−1 is no larger than their full average up to N−1. By log((N−1)!)>=integral_1^(N−1) log t dt, that full average is <=1+log(N/(N−1))<2. Therefore D_(N,j)<=exp(2(j−1)). The coefficient bound above is superexponential, so for any fixed M the sum of all j>J of |a_(N,j)| ||v_(N,j)|| tends to zero as J→infinity uniformly in N. This also applies to the constant-recursion limits.

Along the subsequence f_N→f, coefficients a_(N,j)→a_j=[w^j]f. Combining fixed-j convergence and the uniform tails proves
```
(A_N,B_N) → (A,B)=sum_(j>=0) a_j v_j
```
locally uniformly in complex x. The limits are entire. In particular
```
A(x)+B(x)w=f(w)   whenever w²−xw+1=0.
```
This is the crucial exact two-coordinate transfer; it does not truncate the input at a fixed degree or assume finitely many nonzero roots.

## 3. Exact bulk count by the phase of a two-vector

Now suppose f has no unit-circle zero and let m be its interior zero count. For θ in [0,π], put x=2cosθ and
```
W_N(θ)=A_N(x)+B_N(x)e^(iθ),
Z_N(θ)=p_(N−1)(x)−e^(−iθ)p_N(x).
```
The first converges uniformly to f(e^(iθ)), which is bounded away from zero; thus W_N has no zeros on this interval for all sufficiently large N, and its endpoints are real and nonzero. Its full-circle extension using x=2cosθ is conjugation-symmetric, so its winding around zero equals m: the uniform straight-line homotopy to f(e^(iθ)) never hits zero, and the argument principle for f counts m. For a continuous argument β_N on [0,π], conjugation symmetry of the lower half and the real endpoints imply exactly
```
β_N(π)−β_N(0)=mπ.
```
For Z_N, at 0<θ<π its imaginary part is sinθ p_N(x). If that vanishes, p_(N−1) is nonzero. At θ=0, p_N(2)>p_(N−1)(2)>0: this follows from p_0(2)=1, p_1(2)=2 and the recurrence with k/N<1, inductively p_(k+1)(2)>p_k(2)>0. Thus Z_N(0)<0. At θ=π, parity gives Z_N(π)=(-1)^N(p_N(2)−p_(N−1)(2)) nonzero.

Choose continuous argument γ_N of Z_N with γ_N(0)=π. As θ increases through the N zeros of p_N (from largest x to smallest), the sign of Im Z_N alternates, and at its kth such crossing Z_N=p_(N−1)=p'_N/N has sign (-1)^(k−1). On the first interval Im Z_N>0, so γ_N goes from π to 0; on the second interval it is negative, taking the continuous branch from 0 to −π. Induction on the successive half-plane intervals shows γ_N at the kth crossing is −(k−1)π, and γ_N(π)=−Nπ. The phase may oscillate within an interval; no monotonicity assumption is used. Hence
```
γ_N(π)−γ_N(0)=−(N+1)π.
```
Direct multiplication (all A_N,B_N,p_N,p_(N−1) real at real x) gives
```
Im(W_N Z_N)=sinθ (A_N p_N+B_N p_(N−1))=sinθ R_N(x).
```
The continuous sum of phases changes by −(N+1−m)π with both endpoints integer multiples of π. It must take each of the N−m strictly intervening multiples at distinct interior θ. Since sinθ>0 and the two factors never vanish, these give at least N−m **distinct real zeros** of R_N in (−2,2).

## 4. Exterior zeros and exact total count

On the connected domain C minus [−2,2],
```
g_N(x)=p_(N−1,N)(x)/p_(N,N)(x)
      = (1/N) p'_(N,N)(x)/p_(N,N)(x)
```
is a Cauchy transform of a probability supported in [−2,2]. It is locally uniformly bounded. We give an elementary proof of g_N→g, the branch with |g|<1 solving g²−xg+1=0, without invoking asymptotic Hermite formulas.

For real x>2 the ratios r_(k,N)=p_(k−1,N)(x)/p_(k,N)(x) satisfy
```
r_(1,N)=1/x,
r_(k,N)=1/(x−((k−1)/N)r_(k−1,N)).
```
Let λ=(x−sqrt(x²−4))/2 in (0,1). Since the recurrence coefficients are <=1, induction gives 0<r_(k,N)<=λ. For each fixed L, iterate only the last L recurrence maps starting at zero instead of the nonnegative r_(N−L,N). By monotonicity this is a lower bound for r_(N,N). As N→infinity those L maps converge to t↦1/(x−t), so liminf r_(N,N) is at least its Lth iterate at zero. Let L→infinity; the iterates increase to λ. This proves g_N(x)→λ for x>2. Normality and the analytic identity theorem give local uniform convergence throughout the connected exterior domain. The limit satisfies the quadratic equation there and |g|<1 by continuity from x>2 (a unit-modulus g would force x∈[−2,2]). It never vanishes.

Now local uniform transfer convergence gives
```
R_N(x)/p_(N,N)(x)=A_N(x)+B_N(x)g_N(x) → f(g(x)).
```
Every interior zero w_j of f corresponds to x_j=w_j+1/w_j outside [−2,2] and g(x_j)=w_j. The Joukowski map is injective on the punctured unit disk: equality of u+1/u and v+1/v gives (u−v)(uv−1)=0; the second factor cannot vanish there. Its derivative 1−1/w² is nonzero in that domain. Thus the limit f(g(x)) has exactly m exterior zeros counting multiplicity. Take disjoint small closed disks around its distinct zeros lying off [−2,2], with no limit zero on their boundaries. Rouché gives exactly the corresponding multiplicity of R_N zeros in each disk for all sufficiently large N. There are at least m exterior zeros in total, plus N−m distinct interior real zeros from Section 3. Since R_N has degree N, this exhausts all zeros with multiplicity. In particular all interior zeros are simple, no additional zero lies at an endpoint, and the m exterior zeros converge as multisets to the listed values by arbitrarily shrinking the disks. A nonreal w_j yields nonreal x_j since Im(w+1/w)=Im(w)(1−1/|w|²)≠0; choose its disk away from the real axis. This proves Theorem B. Also, by Rouché on |w|=1, m is exactly the number of centered normalized input roots with |ξ|>1 for all sufficiently large N along the subsequence. This explains the outlier threshold in terms of actual input roots.

## 5. Uniform subcritical criterion and sharp lower constant

First assume all normalized centered ξ satisfy |ξ|<=ρ<1, with bounded total squared modulus C. Then on |w|<=1, the convergent logarithm series for centered f_N gives
```
|log f_N(w)| <= sum_i sum_(k>=2) |ξ_i w|^k/k
             <= C/(2(1−ρ)).
```
Thus every limit f is nonzero on the closed unit disk, with uniform positive modulus lower bound. If the desired uniform eventual simple reality were false, choose a sequence of counterexamples with degrees tending to infinity. By normality extract f_N→f; Theorem B with m=0 yields all simple real roots eventually on that subsequence, a contradiction. This proves a uniform threshold depending only on C and ρ, not on the input coefficients.

Now assume only the **nonreal** centered roots obey the subcritical bound |ξ|<=ρ, with S(Q)<=CN. Choose ρ' strictly between ρ and 1 and discard the real roots with |ξ|>ρ'. At most C/(ρ')² such roots exist, and their magnitudes are <=sqrt(C). If d roots were discarded and n=N−d, the remaining unscaled polynomial has centered mean displacement, in original normalized ξ units, of absolute value <=d sqrt(C)/n (the sum of original ξ is zero). The new normalization by sqrt(n) instead of sqrt(N) multiplies the centered ξ by sqrt(N/n). Hence all remaining centered normalized roots eventually lie within any fixed radius ρ'' strictly between ρ' and 1. Their normalized energy is <=CN/n (subtracting the real mean minimizes sum of squared moduli), eventually <=2C. Uniform simple reality therefore holds for the heat image of the remaining polynomial. To restore each removed real root r, use the exact conjugation
```
exp(−D²/2)((x−r)Q)=(x−r)P−P',   P=exp(−D²/2)Q.
```
If P is monic with n simple real roots, the right side has degree n+1 and values −P' at those roots, alternating signs; the signs at the two infinities yield one zero in every complementary interval, giving n+1 simple real roots. The original centering translation commutes with the Gaussian. This proves Corollary C.

If S(Q)<=(2−ε)N, every nonreal centered root comes with its conjugate, so its squared modulus is at most S(Q)/2. Thus |ξ|<=sqrt(1−ε/2)<1, and Corollary C proves the lower bound for the pure Gaussian. Restoring σ by scaling, it gives universal simple reality at energy (2−ε)Nσ for all large N. The additional real linear canonical factors and real translations of a general LP F preserve real-rootedness and do not decrease a positive mesh (A77/A102 shifted-pole comparison). Coefficientwise limits of their normalized products on fixed degree preserve the same positive mesh. Therefore for every fixed LP F with σ>0,
```
liminf E_N(F)/N >= 2σ.
```

## 6. Sharp upper constant for arbitrary LP symbols

A102 Section 6 gives the known semicircle weak limit of the empirical roots of P_N=F(D)x^N divided by sqrt(Nσ), for σ>0. To clarify the dependency, the relevant result is Campbell–Jalowy, *Pólya–Schur problems and free probability*, arXiv:2605.31356, Corollary 2.3(1); A102 also derives it by the rank-one determinant lemma, centered tail majorization/variance and Gaussian Jacobi moments. No novelty is claimed for that limit. The limit is the variance-one semicircle supported in [−2,2], whose Cauchy transform is the branch g(z) above. Weak convergence implies locally uniform convergence of the normalized Cauchy transforms G_N(z)=(1/N) sum_i 1/(z−r_i/sqrt(Nσ)) in the upper half-plane: the kernels are bounded continuous on the real line there and analytic normality upgrades pointwise convergence.

Fix c>1 and let Q_N=x^(N−2)(x²+cNσ), of energy 2cNσ. Since F(D) commutes with D, its image is P_N+(cσ/(N−1))P_N''. More explicitly on the scaled upper half-plane,
```
(F(D)Q_N)(sqrt(Nσ)z)/P_N(sqrt(Nσ)z)
 = 1 + c * average_(i≠j) [(z−r_i/sqrt(Nσ))^(-1)(z−r_j/sqrt(Nσ))^(-1)].
```
By comparing sampling with and without replacement, the average differs from G_N² by at most 2/(N (Im z)²), uniformly away from the real axis. Hence the quotient converges locally uniformly to 1+c g(z)². This analytic function has a zero at z=i(sqrt(c)−1/sqrt(c)) in the upper half-plane, since there g(z)=−i/sqrt(c). It is not identically zero, tending to 1 as z→i infinity. On a small disk around the zero in the upper half-plane, Rouché gives a nonreal zero of the image for all sufficiently large N. Thus limsup E_N(F)/N<=2cσ for every c>1, yielding <=2σ. If σ=0, the previously proved universal finite-degree upper bound E_N(F)<=(2^21/15)N V_floor(N/64) applies; the tail squared mass tends to zero. Since E_N>=0, its normalized limit is zero. This completes Theorem A.

For the Gaussian alone the simple even/odd probes give a slightly better finite upper bound without weak convergence. For even N, the constant term of H_N+a²H_(N−2), by the Hermite recurrence, is (a²−(N−1)σ)H_(N−2)(0). If a²>(N−1)σ this has the wrong sign for an even monic real-rooted polynomial. For odd N, the x coefficient equals (N−2)(a²−Nσ) H_(N−3)(0); if a²>Nσ it has the wrong sign for an odd monic real-rooted polynomial. This yields E_N<=2(N−1)σ for even N and <=2Nσ for odd N. The cubic exact result below shows the odd bound is not sharp.

## 7. Exact cubic radius

By translation/scaling let σ=1. For a centered degree-two Q, either it is real-rooted already or Q=x²+v² and S=2v². Its heat image x²+v²−1 is real-rooted iff v²<=1. So E_2=2.

For degree three, if Q is not real-rooted it has roots −2u, u+iv, u−iv for real u and v>0. Put A=u²>=0, B=v²>0 and s=S/2=3A+B. The centered monic input is x³+(B−3A)x+2u(A+B). Its heat image is x³+(B−3A−3)x+2u(A+B). A real monic depressed cubic is all-real, counted with multiplicity, iff its discriminant is nonnegative. One quarter of that discriminant equals
```
D(s,A)=(3−s+6A)^3−27A(s−2A)^2.
```
For fixed A>=0 and 3A<=s<=t<=3, D(t,A)<=D(s,A) since the nonnegative cubed term decreases and the nonnegative squared term increases. At t=sqrt(3), direct expansion gives the exact factorization
```
D(t,A)=108 (A−(t/3−1/2))² (A+2+2t/3).
```
It is nonnegative for A>=0. Hence S<=2sqrt(3) implies real-rootedness for every input. For sharpness take A=t/3−1/2>0 fixed. At s=t, B=t−3A=3/2>0 and discriminant zero. For any s>t sufficiently close to t (still <3), B=s−3A remains positive and the cubed term strictly decreases while the squared term increases, so D(s,A)<0. Such inputs have S=2s arbitrarily close above the asserted radius. Rescaling yields E_3=2sqrt(3)σ. This argument handles repeated roots at the boundary, as required by the definition.

## 8. Proof support, priority and limits

[AppellGaussian93.lean](../sims/AppellGaussian93.lean), exact Git blob b9eb8c246f4a1e363dcebae6551f43b7c0ddabd5, was compiled locally with Lean 4.36.0-rc2, strict warningAsError. All ten printed declarations depend only on propext, Classical.choice, Quot.sound: exact scalar phase/modulus identities, two-coordinate power induction, derivative determinant, Joukowski factor/injectivity, cubic boundary factorization/nonnegativity/monotonicity and threshold. The analytic compactness, winding, root-count and Rouché arguments are prose, not claimed end-to-end formalized.

Scoped literature search found Durán, *Zeros of linear combinations of Hermite polynomials*, arXiv:2505.15330 (finite consecutive combinations, real auxiliary-root sufficiency and fixed-coefficient nonreal zero counts); Kabluchko, *Lee–Yang zeroes ... and the backward heat flow*, Annales Henri Lebesgue 8 (2025), Hermite global semicircle; Hall and Ho, *The heat flow conjecture for polynomials and random matrices*, DOI 10.1007/s11005-025-01946-9; Marcus–Spielman–Srivastava, *Finite free convolutions of polynomials*, and Campbell–Jalowy above. These related results do not by themselves establish the uniform complex-root energy threshold or exact bounded-energy all-zero count, and the bounded search found no exact match. Definitive scoped priority remains HOLD; independent mathematical reviews needed. Theorems are exact new author-level extensions of the natural Appell subclass of the source's open-ended converter request, not additional verified-original solutions.

Future questions: sharp finite-N radius beyond N=3; the critical unit-circle spike regime (including the expected edge transition); similar two-coordinate phase methods for other orthogonal polynomial raising operators; Gaussian-free radius asymptotics under regular canonical tails.
