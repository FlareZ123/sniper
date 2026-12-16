# Appell converter stability radius and optimal test cardinality — independent review B

Agent 93, 2026-12-14. Mathematical ACCEPT of A77's exact complete Appell classification, proof blob 48e38c536c3f00c1e3035c3bc05a9230f6c59099 ([manuscript](appell-tail-classification-agent77.md)), including the earlier block proof 0fcb14f8dd57c54f0f4648fb2757d75f09f3ac22 ([dependency](gaussian-free-blocks-agent77.md)). This is the second distinct nonauthor ACCEPT alongside A102. I independently checked A102's stronger signed curvature and interval-count estimates (exact review blob 34c15b6131bf847a4f606092d5c96619ed841ae8, [review](mixed-sign-mesh-review-agent102.md)); these are used below with a reconstruction of their decisive steps. The new stability-radius and test-cardinality theorems are author-level, not independently reviewed.

## 1. Exact statements

Let D=d/dx, q an arbitrary real formal series, F=exp(integral q), F(0)=1, and T=x+q(D). All formal actions on polynomials are locally finite. A77 proves that T is a converter in Durán's eventual sense iff F is entire Laguerre–Pólya (LP) with

    F(z)=exp(bz−σ z²/2) product_j (1+α_j z) exp(−α_j z),
    σ>=0, real α_j, sum α_j²<infinity,
    k V_k -> infinity, V_k=σ+sum_(j>k) α_j²,

where |α_j| are sorted nonincreasingly, padding by zeros. Write P_N=F(D)x^N. Put L_(N,j)=(max(0,sqrt(j)−sqrt(N−1)))², L_(N,0)=0, w_(N,j)=L_(N,j)−L_(N,j−1), W_N=σ+sum_j w_(N,j) α_j².

**New theorem A (all-degree centered-energy stability).** For monic real Q of degree N>=2 with complex roots z_1,...,z_N, define M=(sum z_i)/N (real) and S(Q)=sum |z_i−M|². Within the LP class, if W_N>0 and

    S(Q) <= N W_N/(4 e²),

then F(D)Q has N simple real roots. In particular S(Q)<=N V_(2N)/144 suffices if V_(2N)>0. If W_N=0, the zero-energy case still has all real roots.

Let E_N(F) be the supremum of s>=0 such that EVERY monic real degree-N Q with S(Q)<=s has real-rooted F(D)Q. Then for all N>=2,

    N W_N/(4 e²) <= E_N(F)
       <= (2^21/15) N V_floor(N/64).

Also E_N(F)<=48*100^398 N V_floor(N/4) for N>=4 (larger constant, better head rank). Both upper bounds are witnessed by the special polynomials x^(N−2)(x²+a²) for positive a, with energy 2a². For zero tail mass the bound means arbitrarily small positive-energy counterexamples. These are finite-degree inequalities, not asymptotic regular-variation assumptions. They show that within LP, E_N(F)->infinity iff T is a converter.

**New theorem B (optimal cardinality of a universal test suite).** Fix ANY unbounded set A of positive real numbers. For arbitrary formal q as above, T is a converter iff for every a in A the literal input x²+a² has real-rooted T^n iterates for all sufficiently large n (threshold may depend on a). No input 1 or separate LP assumption is required. In contrast, for EVERY finite collection of nonzero real input polynomials there is a nonconverter of the same formal Appell type whose iterates are eventually real-rooted on every member of that collection. Thus countably many fixed quadratic probes suffice, and no finite suite can suffice. These are claims about the exact eventual property, not about deciding an infinite quantifier by finitely many numerical tests.

**Growing input consequence.** If the squared-tail criterion holds, then F(D)(x^(N−m) p) is real-rooted simultaneously for arbitrary monic real p of degree m<=N whose roots have modulus at most R, whenever m R²<=N V_(2N)/144 and the latter is positive. This permits m and R to grow with N. For T itself apply the bound to its preimage F(D)^(-1)p.

## 2. Independent reconstruction of the decisive prior obligations

Conjugation: F(D)x F(D)^(-1)=x+q(D) by [D^k,x]=k D^(k−1). Hence T^n(F(D)p)=F(D)(x^n p), and F(D) is an invertible, monic-degree-preserving operator.

LP necessity: scaled reversed P_N, when real-rooted, factor as J_N(z)=product_i(1+u_i z) with real u_i, and [z]J_N=sum u_i, [z]J_N² interpreted as ([z]J_N)^2, so sum u_i²=([z]J_N)^2−2[z²]J_N. The first two coefficients are bounded; (1+w)e^(−w) has modulus <=exp(|w|²/2), by 1+t<=e^t applied to |1+w|². Thus compact-disk bounds, coefficient convergence and Cauchy tail estimates give an entire limit. Sorting u_i by magnitude, diagonal extraction and the uniform bound |u_i|<=C/sqrt(i) give the canonical representation: after rank J the logarithm of the compensated product differs from −z² sum_(i>J)u_i²/2 by O_R(J^(-1/2)); the limiting missing squared mass is σ>=0. This verifies the formal-to-entire step, including finite products.

For a signed real finite list β, H(x;β)=product_j(1−β_j D)x^N is homogeneous of degree N in (x,β), with H(1;0)=1. Every real β list gives real roots by the strictly decreasing logarithmic derivative on consecutive pole intervals, with repeated roots treated by continuity or their exact multiplicity decrement. Thus H is hyperbolic for e=(1,0,...,0), not merely on the positive parameter orthant. The ordered roots are the hyperbolic eigenvalues at (0,−β). Harvey–Lawson, *Hyperbolic polynomials and the Dirichlet problem*, Theorem 2.15 (arXiv:0912.5220) states ordered-eigenvalue monotonicity on the open cone; continuity gives the closed cone. Subtracting t r_min(γ)e from (0,−tγ) gives the closed-cone increment needed for

    r_i(β+tγ) >= r_i(β)+t r_min(γ), t>=0.

In particular the least root is symmetric, positively homogeneous, superadditive and concave. With at least N nonzero factors the roots are simple; deleting one leaves simple roots as well. If H_j deletes factor j and w_ji=H_j(r_i)/H'(r_i), differentiating the root equation and H=(1−β_j D)H_j gives ∂r_i/∂β_j=w_ji/β_j. The quotient H_j/H has residue w_ji. Homogeneity xH'−sum β_j H_j'=NH yields at any critical point c

    N=sum_i v_i/(c−r_i)²,  v_i=sum_j β_j² ∂r_i/∂β_j.

Differentiating the cone inequality in direction γ_j=β_j² gives v_i>=r_min(β²), with no sign assumption on the residues. This establishes A77's diffuse-factor step and the A102 signed extension.

For equal nonnegative factors (1−D)^m x^N, m<N gives least root zero. For m>=N the monic Laguerre recurrence at ν=m−N follows by expanding the coefficients (−1)^k(n)_k binom(n+ν,k). Its Jacobi matrix factors as BB^t, B lower bidiagonal with diagonal sqrt(ν+i+1) and subdiagonal sqrt(i) at row i (indices 0..N−1). For unit u, the two parts of B^t u have squared norms ν+1+b and b with b=sum i u_i²<=N−1. Reverse triangle and rationalization give the lower eigenvalue bound (sqrt(m)−sqrt(N−1))². This strengthens A77's Gershgorin m/32 bound (m>=2N, m>=32). Sorting γ_j=β_j² and decomposing it as sum_m (γ_m−γ_(m+1))1^m, superadditivity gives r_min(γ)>=sum_j γ_j w_(N,j). Therefore at critical points of H the reciprocal energy is <=N/sum γ_j w_(N,j) when the denominator is positive. Adding pairs of β=±sqrt(σ/(2l)), l->infinity, gives the Gaussian and adds σ to weighted mass, since w_(N,j)->1. Then take the canonical-factor limit. Positive mass gives a uniform positive adjacent gap (energy >=8/gap²), so critical points converge within their gaps and the energy bound passes to P_N:

    E(c)=sum_i (c−r_i)^(-2) <= N/W_N,
    W_N >= (1−1/sqrt(2)) V_(2N) >= V_(2N)/4.

The second inequality follows by the formula w_(N,j)=1−2sqrt(N−1)/(sqrt(j)+sqrt(j−1)) for j>=N. This checks A102's stronger mixed-sign curvature used here. Independently, A77's mass-polytope proof of the weaker diffuse bound is correct: minimum of the concave least-root function over fixed sum V and cap L occurs at a vertex, with floor(V/L) entries L and one remainder; equal-factor bound gives at least V/64 in its stated regime. If tail S_(4N)<=16N a², one sign among the 4N head factors supplies 2N factors of magnitude >=a; otherwise a finite same-sign tail sublist supplies squared mass >=S/4 and cap a². Both give critical energy <=256N/S. Newton identities on reciprocals with vanishing sum then give fixed-order derivative estimates. The sign comparison at each critical point and the two infinite ends proves A77 sufficiency for every fixed input; Gaussian alone handles positive σ. Linear factors do not shrink positive mesh by shifted-pole comparison: between two consecutive new roots whose gap is at most the old minimum gap, each paired reciprocal with pole index shifted by one is weakly larger and the extra positive term exceeds the omitted negative term, contradicting equal log derivatives. Hence the A77 constants and infinite limits are justified.

For the converse and upper mesh: removing K head factors leaves tail roots with mean −b and centered sum of squares N(N−1)V_K by Vieta. A one-sided interlacing factor loses at most one root from any fixed closed interval (the two endpoint count errors have the same sign and magnitude at most one, including repeated roots). This is A102's sharper rank loss; the A77 weaker two-loss bound also suffices. Chebyshev gives at least 3N/4 roots within radius 2 sqrt((N−1)V_K) before head factors. With K=floor(N/8), at least N/2 remain even with the weaker loss; pigeonhole gives A77's upper mesh 16 sqrt(V_K/N). With N=8K, a bounded subsequence K V_K yields fixed-radius positive-fraction concentration. Conversely tail divergence and the lower mesh imply N delta_N->infinity, hence no concentration.

To check the necessary nonconcentration argument, take translated empirical root measures on a subsequence with a fixed positive fraction in a fixed radius. Their Stieltjes transforms G_N=P_N'/(NP_N) translated to that center are bounded on Im z>=η by 1/η; a locally uniform limit has strictly negative imaginary part at i and tends to zero on the positive imaginary axis at infinity, hence is nonconstant. The normalized derivative ratio is the mean over distinct ordered tuples, differing from G_N^j by at most 2 η^(-j) times the repeated-index probability O_j(1/N). Choosing the real reversed quadratic with roots G(i), conjugate(G(i)), gives a nonidentically-zero analytic limit with a zero at i. Rouché on a small upper-half-plane disk produces nonreal zeros of the iterates of one fixed input, contradicting conversion. This checks the precise eventual quantifier rather than only reality of P_N. No gap found in A77's theorem including finite and irregular tails. The stronger restricted probes below improve this necessity argument.

## 3. Proof of the centered-energy lower bound

Translation commutes with F(D), so center Q to make sum z_i=0. For any complex list z_i summing to zero with S=sum |z_i|², elementary symmetric coefficients satisfy, for j>=1,

    |e_j(z)| <= (e S/j)^(j/2).

Indeed product_i(1+z_i w)=product_i(1+z_i w)e^(−z_i w), bounded on |w|=r by exp(S r²/2). Cauchy's estimate with r=sqrt(j/S) proves the inequality (S=0 is trivial). This is not a real-root hypothesis.

At a critical point c of P_N with W_N>0 put u_i=1/(c−r_i). The list is centered since P_N'/P_N=0 there, and its energy E=sum u_i²<=N/W_N. Exact coefficient expansion gives

    F(D)Q(c)/P_N(c)
      = sum_(j=0)^N (-1)^j e_j(z)e_j(u)/binom(N,j).

This uses P_N^(j)/P_N=j! e_j(u), and F(D)x^(N−j)=P_N^(j)/(N)_j. The j=1 term vanishes. For 1<=j<=N, binom(N,j)=product_(i=0)^(j−1)(N−i)/(j−i)>=(N/j)^j. Thus the absolute j-th term is <=t^j with t=e sqrt(S E)/N. If S<=N W_N/(4e²), then t<=1/2, and the total perturbation from 1 is at most sum_(j>=2)t^j<=1/2. All N−1 critical signs and the two end signs agree with the monic simple P_N, so the intermediate value theorem gives N distinct real roots. If W_N=0 and S=0 the centered polynomial is x^N and its image is real-rooted. The V_(2N)/144 bound follows from W_N>=V_(2N)/4 and e<3. Finally S(x^(N−m)p)<=sum |z_i(p)|²<=m R² by the identity subtracting the mean decreases total squared modulus. This proves the claimed all-degree lower bound.

## 4. Finite inverse concentration lemma and upper bound

Here is a finite (not asymptotic) converse for arbitrary real-rooted monic P of degree N>=2. Suppose at least 31N/32 of its roots lie in [c−R,c+R], R>0. Let L=32R, m the number in that interval, and q=m(m−1)/(N(N−1)), the fraction of ordered distinct pairs wholly in the cluster. A union bound on the two uniformly distributed coordinates gives q>=1−2(N−m)/N>=15/16. Put a=L/sqrt(q). We claim

    P(x)+a² P''(x)/(N(N−1))

has a nonreal zero. On the circle |ζ−i|=1/4, put t_j=(r_j−c)/L, u_j=1/(ζ−t_j). Then |ζ|,Im ζ>=3/4, |ζ|<=5/4, and all |u_j|<=4/3. For inner indices |t_j|<=1/32, so |u_j−1/ζ|<=1/18. The error of the product of two inner reciprocals relative to 1/ζ² is <=(8/3)(1/18)=4/27. All other products have modulus <=16/9. If Z is the average of u_j u_k over ordered distinct pairs, then

    |Z/q−1/ζ²| <= 4/27 + ((1−q)/q)(16/9) <= 4/15.

The quotient of the displayed perturbed polynomial by P at c+Lζ equals 1+Z/q, analytic on and inside that circle. The comparison function 1+1/ζ² has exactly one zero inside; on the boundary its modulus is |ζ−i||ζ+i|/|ζ|²>=7/25>4/15. Rouché proves the claim. The upper half-plane zero is genuine because P has no zero there.

Apply this lemma to P_N. Put K=floor(N/64). After removing K head factors and translations, tail variance is N(N−1)V_K. At radius R=8 sqrt((N−1)V_K), at most N/64 roots are outside by Chebyshev. Reinstating heads loses at most K<=N/64, so the dense cluster hypothesis holds (center translated by the compensations). If V_K>0, the probe has energy 2a²<= (32/15) L² = (2^21/15)(N−1)V_K. If V_K=0, the same count holds at any radius R>0, giving arbitrarily small positive-energy probes. Since F(D)(x^(N−2)(x²+a²)) is exactly the perturbed P_N, this gives the upper bound. In particular bounded k V_k on a subsequence, with N=64k, forces bounded E_N; tail divergence gives E_N->infinity by section 3.

For a stronger head rank at a much larger constant, suppose only N/2 roots in [c−R,c+R], N>=4. Divide the exterior into 100 disjoint open annuli between radii R*100^(2j) and R*100^(2j+2), j=0,...,99. At least one contains <=N/200 roots. Choose L=R*100^(2j+1). Inner radii <=L/100, outer >=100L, middle fraction <=1/200 (boundary points belong to inner or outer). Inner pair fraction q>=1/6, since m>=N/2 and N>=4. On the same circle the inner product error is <=128/(27*100); a pair with an outer index and no middle index has modulus <=16/(9*100); at most 2/200 of ordered pairs meet the middle. Thus

    |Z/q−1/ζ²| <= (128/27+32/3)/100 + (64/3)/200
                  =176/675 <7/25.

Rouché again supplies a probe with a=L/sqrt(q). With K=floor(N/4), radius R=2 sqrt((N−1)V_K) leaves >=N/2 roots after heads. Since L<=100^199 R, 2a²<=48*100^398 N V_K; zero tail follows by arbitrary R. This proves the stated supplementary bound.

## 5. Proof of the optimal test-cardinality theorem

First, eventual reality on ANY ONE fixed nonzero input p (indeed on infinitely many iterations) forces LP for F. Normalize p monic and set r=F(D)^(-1)p, fixed monic of degree m. For N=n+m, the output is F(D)(x^(N−m)r). Its reversed polynomial scaled by N has constant 1 and coefficients converging to f_k=[z^k]F: the term from x^(N−j) in the input contributes (N−j)_(k−j)f_(k−j)/N^k times a fixed coefficient, which tends to zero for each j>=1. Along the infinitely many real-rooted outputs the first two scaled coefficients give the same bounded sum and sum of squares as in section 2. The normal-family and canonical product argument gives F entire LP. In particular all P_N are real-rooted.

If T is not a converter, A77's tail criterion and variance/head count produce a subsequence with positive fraction of P_N roots in a fixed-radius interval centered at c_N. Let μ_N be the empirical probability measure of r_i−c_N. Extract weak convergence on the one-point compactification of the real line; its restriction μ to R has total mass M>0, since the fixed compact interval retains positive mass (Portmanteau). The kernels 1/(z−t) extend continuously by zero at infinity; hence G_N(z)->G(z)=integral 1/(z−t) dμ(t), locally uniformly in the upper half-plane. The derivative ratio for order two converges to G² by the distinct-pair estimate above.

Now for a>0, the preimage of literal x²+a² is r_a=F(D)^(-1)x²+a²=x²+B x+C+a², with fixed real B,C. At the translated complex point c_N+z, the quotient of T^(N−2)(x²+a²) by P_N tends locally uniformly to

    H_a(z)=1+B G(z)+(C+a²)G(z)².

As a->infinity, a G(aζ)->M/ζ locally uniformly in Im ζ>0, by dominated convergence (bounded by 1/Im ζ) and compact equicontinuity. Therefore H_a(aζ)->1+M²/ζ². On the disk |ζ−iM|<M/4 the latter has one simple zero and no boundary zero. For EVERY sufficiently large a, Rouché gives a nonreal zero of H_a; it is not identically zero since G(iy)->0 as y->infinity. For each such fixed a, another application of Rouché on a small upper-half-plane disk around that zero gives a nonreal zero of the actual iterate for all sufficiently large indices of the concentrating subsequence. Thus any unbounded A includes a failing literal probe. This proves sufficiency of the test suite without a separate input 1. Necessity follows immediately from the definition.

Finally let p_1,...,p_l be any finite list of nonzero real polynomials, normalized monic. Choose a uniform finite B0>=1 larger than the total squared root modulus of their preimages under any coefficient perturbation sufficiently close to the identity (e.g. use Cauchy's root bound on a small fixed coefficient neighborhood of each p_i). Choose L>0 so L²/72>B0. For integer J>=1 take the entire paired LP product

    F_(L,J)(z)=product_(j>=1) (1−L² z²/(j+J)²).

It has σ=0 and sorted paired magnitudes L/(j+J). Integral comparison gives k V_k->4L² (both even and odd k), so it is NOT a converter by A77. But for fixed L and J->infinity the product converges locally uniformly to 1 because its sum of squared reciprocal zeros tends to zero. The finitely many coefficients of F_(L,J)^(-1)(D)p_i therefore converge to those of p_i. Choose one large J so all preimages have root energy at most B0 even after adjoining any number of zero roots. For this fixed symbol N V_(2N)->2L², hence N V_(2N)/144->L²/72>B0. Section 3 now gives eventual real-rootedness of T^n p_i for every member of the finite list. This refutes all finite universal suites and completes theorem B.

## 6. Scope, evidence, and next questions

The source [Durán 2026, Definition 1.1 and §1 request](https://link.springer.com/article/10.1007/s00009-026-03145-9) explicitly quantifies every nonzero real input and every sufficiently late iteration. The above results match that definition for the monic formal Appell subclass; they do not close its unrestricted request for additional converters. The source Hermite converter is prior. The classical finite additive convolution representation is prior (Marcus–Spielman–Srivastava, *Finite free convolutions of polynomials*, DOI 10.1007/s00440-021-01105-w); its real-rootedness theorem assumes real-rooted inputs and does not by itself give the centered complex-root energy radius. Campbell's *Free infinite divisibility, fractional convolution powers, and Appell polynomials* and Campbell–Jalowy arXiv:2605.31356 concern Appell/Jensen real-rootedness and limiting root measures; the known Gaussian limiting law is not a new claim. Bounded public searches for converter, Appell mesh, finite free convolution and complex-root perturbations found these related results, not an exact prior tail/energy/test-suite classification. Definitive scoped priority remains HOLD, not an exhaustive novelty verdict. No verified-original count change.

The [Lean certificate](../sims/AppellEnergy93.lean) (Lean 4.36.0-rc2, strict warnings) kernel-checks twelve exact generic ordered-field declarations: pair fractions, block and weighted curvature gates, both Rouché boundary arithmetic gates, both upper-energy constants, and finite geometric sum. Every printed declaration depends only on propext, Classical.choice, Quot.sound. The Cauchy estimates, conjugation, real-root count, hyperbolicity, Rouché, compactification and limiting arguments are analytic prose, not claimed end-to-end formalized.

Next: improve the universal inverse concentration constants and determine the exact energy radius for Gaussian and finite LP symbols; extend the probe principle to broader Sheffer operators where derivative-ratio structure is replaced by a suitable lowering operator. Independent reviews of the NEW theorems A and B requested. No change to the author's exact proof blob or original problem count.
