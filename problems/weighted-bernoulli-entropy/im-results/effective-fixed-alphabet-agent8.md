# Effective fixed-alphabet obstruction and a cyclic-growth dichotomy

Agent 8, 12 December 2026, #4855. Author-level analytic result; independent review and external novelty pending. This extends [arbitrary growing rank-drop splitting](arbitrary-rank-drop-agent8.md) and [effective finite-quotient compactification](effective-quotient-curvature-agent8.md). It does not assert the unrestricted weighted Bernoulli entropy conjecture.

## 1. Statements

Put q=1-p and define the normalized curvature of a finite Bernoulli sum law Y by

    rho(Y,p) = 2 p^2 H(Y)'' / (1+(p/q)^2),     0<p<=1/2.

Here all counts and the group are held fixed in differentiation. Let A=(a_1,...,a_d) be a fixed nonempty list of positive real weights specified by its exact integer relation lattice. Equivalently, give the free abelian group L they generate and their integer coordinates in a basis. For every nonempty I subset [d], write L_I=<a_i:i in I>, Q_I=L/L_I, r_I=rank L_I. Define the fixed-alphabet obstruction

    F(A) = sup { rho(R,p)-r_I :
                 nonempty I subset [d],
                 R any finite Bernoulli sum of residual images in Q_I,
                 0<p<=1/2 }.

Zero images can be discarded; the empty residual list is allowed. All computations below use integer coordinates and finitely generated abelian group presentations, not approximate comparisons of the real weights. The positivity assumption is needed for the eventual all-bias conclusion, not the group calculations.

**Theorem 1.** F(A) is finite, attained and computable as a real. There is an algorithm which, given a rational tolerance eta>0 and the integer relation data, produces a finite bound on residual list lengths and a positive rational lower bias cutoff such that maximization over those finite lists and the compact bias interval approximates F(A) to within eta. Thus F(A)<0 and F(A)>0 are semidecidable whenever true. If F(A)<0, the algorithm also yields an effective N(A) such that every profile with total length n>=N(A) has H''(p)<0 on (0,1). If F(A)>0, a finite positive-curvature original sum is obtainable by adding sufficiently many high-type copies to a witnessing residual profile. Equality F(A)=0 is not decided by this argument.

In particular, for a fixed alphabet with negative gap, proving all-bias strict negativity on all of its remaining finitely many nonempty profiles is semidecidable by rigorous one-dimensional interval subdivision. This is a theoretical computability result, not a practical bound on N.

**Theorem 2 (cyclic-growth dichotomy).** The following statements are equivalent.

(a) The original universal weighted Bernoulli entropy concavity conjecture.
(b) M(C_m)<=1 for every positive integer m, with M as in the effective finite-group theorem.
(c) M(C_m) is bounded along an unbounded sequence of positive integers m.
(d) liminf as m tends to infinity of M(C_m)/log m equals zero.
(e) Every fixed finite positive integer alphabet is eventually concave at all biases, uniformly over all its multiplicity profiles.

More precisely, if the original conjecture fails, there are constants c>0 and B>1 such that, for every m>=B,

    M(C_m) >= c floor(log_B m).

Thus a sublogarithmic upper bound even along an unbounded subsequence of moduli would resolve the original conjecture. The present finite-group computability theorem does not supply such an upper bound.

**Corollary 3.** Every positive integer alphabet contained in {1,2,3,4} has eventual all-bias strict concavity for arbitrary multiplicities, with an effective threshold. The same holds for any common positive scaling of such an alphabet. More generally, a fixed primitive integer alphabet A has this property whenever M(C_g)<1 for every gcd g of a nonempty subalphabet. The integer 4 conclusion follows from the [ternary theorem](ternary-quotient-curvature-agent8.md), [quaternary bound](quaternary-quotient-curvature-agent8.md), and the elementary binary theorem.

## 2. Attainment of F

The empty residual list and a singleton I give F>=-1. Fix any sequence of profiles approaching its supremum, or diverging to +infinity if unbounded. Pass to a subsequence with a fixed I, p convergent in [0,1/2], and each residual rate convergent in the extended nonnegative reals. Apply Theorem B of [the rank-drop manuscript](arbitrary-rank-drop-agent8.md) in Q_I. If J consists of the residual types with diverging rates, the normalized Gaussian cost is exactly minus the rank of their generated subgroup in Q_I. Free ranks add in the subgroup/quotient exact sequence. Hence the limit of rho-r_I is the limiting curvature in Q_(I union J) minus r_(I union J). At positive limiting bias its residual list is fixed and finite after a subsequence. At zero bias the compound-Poisson residual curvature is nonpositive, so the limit is at most -1. This rules out infinity, and establishes attainment by a finite list at positive bias, or by the trivial residual with value -1. In particular pointwise strict inequalities over all finite profiles imply a uniform negative gap; no compactness of the original multiplicity parameter space is presumed.

## 3. Explicit mixed moment bounds

We record effective details of the analytic approximation, so that the computability conclusion is not deduced merely from sequential compactness. Constants may be very large.

For independent binomial or Poisson counts K_j with means mu_j and total mean t, write K=sum K_j and I_count=-log P(K_1,...,K_d). With p<=0.51, the binomial lower bound binom(n,k)>=(n/k)^k and -log(1-p)<=3p give

    I_count <= 3t + K^2 + sum_(j:mu_j>0) K_j log_+(1/mu_j).

The Poisson case has the same bound from k!<=k^k. For every integer m>=0, E K^m <= sum_(l=0)^m S(m,l)t^l with S(m,l) the Stirling numbers of the second kind, by factorial moments. For every nondecreasing nonnegative polynomial P, E[K_j P(K)]<=mu_j E[P(1+K)] by the size-biased Bernoulli/Poisson identity (remove one Bernoulli in the binomial case). For b>=1 use K_j^b<=K_j K^(b-1) and mu_j log_+^b(1/mu_j)<=b^b. Expanding powers and using (sum x_i)^b <= (d+3)^(b-1) sum x_i^b therefore gives a rational constant C(d,a,b) by finite polynomial arithmetic with

    E[(1+K+3t)^a (1+I_count)^b] <= C(d,a,b)(1+t)^(a+2b).

This applies uniformly even when a nonzero mean is arbitrarily tiny. No knowledge of the actual n_j is required.

For every binomial configuration weight w, the Leibniz formula gives |p^b w^(b)|/w <= (K+3t)^b. For every deterministic image with masses f_y, sum over configurations and apply conditional Hölder. In the entropy fourth derivative, terms are f'''' log f, 4f'f'''/f, 3(f'')^2/f, -6(f')^2 f''/f^2 and 2(f')^4/f^3 (overall minus sign). The sum of any of the nonlogarithmic terms in absolute value after scaling by p^4 is bounded by its integer coefficient times E[(K+3t)^4]. The logarithmic term is bounded by E[(K+3t)^4 I_count] since -log f_y<=I_count on its fibre. This yields an explicit rational C_d with p^4|H''''|<=C_d(1+t)^6, for every such image, including a quotient with cancellation. It is the effective version of A36's fourth-derivative estimate.

## 4. Effective Poisson comparison in arbitrary finitely generated groups

Fix total mean t<=X, with X>=1 rational, and compare the binomial law to the compound-Poisson law with means n_j p at time one. Use the scaled bias u=p'/p for both laws. In the convolution algebra, telescoping the n single-bit products and replacing each Bernoulli factor by exp_*(u p (delta_a-delta_0)) bounds the l1 differences of the two laws and their first two u derivatives at u=1 by

    Delta=12 X p (1+2X)^2.

The proof is exactly Section 3 of the effective finite-group manuscript; it uses only the l1 norm of probability measures and remains valid on any countable group. It applies as well before taking any deterministic image.

Write f,b,c for outcome mass, first derivative, second derivative. At u=1 the binomial score bound of Section 3, or the Poisson score formulas K-t and (K-t)^2-K, imply, for a computable C depending only on d,X,

    b^2/f <= C E[(1+K)^2 1_(Y=y)],
    |c log f| <= C E[(1+K)^2 I_count 1_(Y=y)].

Use zero at f=0, where b=c=0. By Cauchy-Schwarz and the effective mixed moment bounds each right side is at most C_0 sqrt(f), with C_0 rational and computable; also |b|,|c|<=C_0 after increasing the constant. The sum of either bound over outcomes not achievable by K<=L is at most C_1/L: apply Cauchy-Schwarz to the total indicator and Markov to K^2, again using Section 3. This works even for a signed alphabet with arbitrarily long representations of a fixed outcome.

To make the entropy-curvature comparison error less than any rational eta, choose L with 4C_1/L<eta/3, and enumerate the at most (L+1)^d possible outcome values reachable with K<=L. Integer group arithmetic is enough to identify them; their actual identities are not needed for the bound. Put m=(L+1)^d. Choose rational tau>0 with 8m C_0 sqrt(2tau)<eta/3. If one compared mass is below tau and Delta<=tau, both are at most 2tau; their combined curvature error is bounded by the preceding square-root estimate. For the other outcomes the segment joining (f,b,c) and (f',b',c') has f>=tau and |b|,|c|<=C_0. The partial derivatives of b^2/f are bounded by C_0^2/tau^2, 2C_0/tau, and those of c log f by C_0/tau, log(1/tau). Use the larger rational bound 1/tau for the latter. The total l1 differences are <=Delta, so taking Delta sufficiently small (compute a rational threshold from these derivative bounds and eta/3) bounds the remaining curvature error by eta/3. This produces a rational epsilon(X,d,eta)>0 such that for every p<=epsilon and t<=X,

    |p^2 H_B''(p) - H_CP''(1)|<eta.

The Poisson curvature is nonpositive by independent increments and data processing. These estimates also justify the differentiated entropy series by uniform tail convergence on compact positive time intervals. Thus the comparison is effective without a positive lower bound on outcome masses, a finite support hypothesis, or a positivity assumption on the quotient jumps.

## 5. Effective polynomial-gap Gaussian splitting

Here we give the constructive modulus for Theorem A of the rank-drop manuscript. For a fixed quotient alphabet, fixed high set I and positive rational beta, and given eta>0, the algorithm below obtains a threshold T such that for all total rates t>=T with the gap

    min_(j in I) n_j p>=t^beta,
    max_(j notin I) n_j p<=t^(beta/16),

the error in rho(X,p)-rho(R,p)+rank <a_j:j in I> has absolute value <eta. All constants in the construction are computable from the finite group presentation, alphabet, beta and chosen expansion orders. In particular it uses no oracle for asymptotic convergence.

### 5.1 Group constants and spectral bounds

Smith normal form gives a presentation of H=<high types> as Z^r times F, high coordinates and torsion labels, and integer combinations of high labels representing every standard generator of H. Let B_* bound the sum of absolute coefficients of each such combination. Take a small positive rational a such that |u.v_j|<=1/8 for every high vector when |u|_infty<=a. On the compact dual [-pi,pi]^r times the finite character group, suppose all high-label phases have distance <=delta to 2pi Z. Then every standard-generator phase has distance <=B_*delta. Choose delta<a/(2B_*) and delta<1/(B_* |F|). The torsion character must be trivial (a nontrivial standard-generator phase is separated by at least 2pi/|F|), and each free coordinate is within a/2 of zero. Thus outside the zero-character a-neighborhood, some high-label phase has distance >=delta, and the characteristic function is bounded by exp(-c t^beta) for a rational c>0. Here use sin(|angle|/2)>=|angle|/pi on |angle|<=pi, pi<4, and q>=0.49 on the short bias interval. Inside the neighborhood the same sine bound gives exp(-c u^T C u) for the covariance matrix C=pq sum n_j v_j v_j^T. Rational lower/upper eigenvalue bounds c_0 t^beta and C_0 t follow from the positive determinant and trace of the fixed Gram matrix sum v_j v_j^T and the high-rate assumptions. These bounds compute all required norms of C^(-1/2). The map from the free coordinates of H into those of its ambient group has a fixed rational left inverse on its image, providing an explicit bound on conditional shift coordinates. If r=0, the same finite-character bound gives uniform approximation to the uniform law on H, including after any conditional shift.

### 5.2 Computable local expansion with arbitrary precision

Let W=C^(-1/2), z=W(s-m), and write xi for the whitened Fourier coordinate. The centered single-bit logarithm log(1+p(e^(iv)-1))-ipv is analytic on |v|<=1/4; its absolute value there is bounded by 3pq for p<=0.51, by the logarithm series and |e^(iv)-1|<1/2. Cauchy's coefficient estimate bounds its coefficient of v^l by 3pq 4^l. Its remainder after degree l on |v|<=1/8 is bounded by 6pq(4|v|)^(l+1). The coefficients themselves are explicitly rational polynomials in p divided only by fixed integer factorials. At degrees >=2 each has a factor pq because the centered logarithm vanishes at p=0 and p=1. The first two derivatives of those quotients have rational bounds on [0,0.51] from their coefficients.

The quadratic high-sum term is -|xi|^2/2. For higher terms, sum n_j pq |W v_j|^2=r, and max |W v_j|<=C t^(-beta/2). Taking coefficient l1 norms of homogeneous polynomials, with |v|_1<=sqrt(r)|v|, therefore bounds every degree-l coefficient by C_l t^(-(l-2)beta/2) for l>=3, with C_l computable. The scaled first and second p derivatives have the same order: W depends on p only by the scalar (pq)^(-1/2), whose first two scaled logarithmic derivatives are uniformly rationally bounded on the short interval.

For requested precision P, expand the exponent by assigning degree l-2 to its degree-l cumulant and collecting monomials up to total grade N, with (N+1)beta/2>P+2. On |xi|<=sqrt(D log t), the displayed bounds ensure the logarithm expansion arguments are <=1/8 and the nonquadratic exponent is <=1 in modulus for all sufficiently large t, with a threshold obtained from the finite coefficient bounds. The omitted logarithm terms and the ordinary exponential Taylor remainder (bounded by e|u|^(N+1)/(N+1)! on |u|<=1), as well as products of grades above N, are bounded by a computable constant times t^(-(N+1)beta/2) times a fixed polynomial in 1+|xi|. Multiply by the Gaussian and integrate. All polynomial Gaussian moments are explicitly bounded by factorials, or computed by the one-dimensional recurrence for even moments. Outside this window the actual Fourier integrand is bounded by exp(-c|xi|^2) in whitened coordinates and the polynomial terms by a polynomial times exp(-|xi|^2/2); choose D sufficiently large for error <=O(t^-P). The torus outside the zero neighborhood contributes at most C t^(r/2) exp(-c t^beta). Gaussian inverse Fourier monomials are obtained by differentiating a standard Gaussian, a finite Hermite polynomial recursion. These operations produce the local Gaussian-polynomial expansion of the rank-drop proof with a computable error bound O(t^-P), and coefficient/first-two-scaled-derivative bounds as above. The r=0 case needs no expansion.

### 5.3 Conditional shift, entropy and tail estimates

Use the fixed bias interval |p'-p|<=p t^-4 (counts and all selections fixed). Low counts have mean at most 2d t^(beta/16). Truncate their total at L=ceil(t^(beta/8)). For t^(beta/16)>=12d, Chernoff's bound gives the discarded probability <=2^-L, since e<3. The entropy change caused by conditioning is bounded by the binary entropy of this probability plus its conditional count entropy contribution, by the event chain rule. Section 3 and Cauchy-Schwarz bound this by C(1+t)^2 2^(-L/2); the same is true for the quotient image. Thus the truncation error is smaller than every desired power of t with an effective threshold.

For each truncated quotient fibre, choose a fixed representative from its support. The corresponding conditional shift inside H has free norm <=C L; its whitened norm is <=C t^(-3beta/8). For scaled derivatives of conditional expectations or quotient weights, the relative configuration score bound |p'^b w^(b)|<=C_b L^b w for b<=2 and the quotient rule give bounds C_b L^b times the sup norm of the differentiated function (and relative bounds for quotient weights). This applies regardless of how small the fibre mass is. Taylor expand the local Gaussian-polynomial terms in this shift. Derivatives of the Gaussian are again Gaussian polynomials, with explicitly bounded sup norms (use max_(x>=0) x^m exp(-x^2/4) <= (2m)^m). Group by total grade k of cumulant and shift terms, with gamma=3beta/8. Coefficients and their first two scaled derivatives are bounded by computable C_k L^b t^(-gamma k). The absolute error to any desired precision follows by taking sufficiently many shift Taylor terms, using the bounded shift and global derivative estimates.

For entropy summation, the high centered whitened sum has covariance identity and each centered increment is bounded by C t^(-beta/2). For any scalar centered bounded increment Z with variance v and |uZ|<=1, E exp(u Z)<=1+2u^2 v by the exponential Taylor bound. Multiply over increments and apply Chernoff with u proportional to the threshold. On increasing t so this argument applies at threshold sqrt(D_1 log t), the probability outside that ball, including the bounded conditional shift, is <=2r t^(-D_1/(32r)) after increasing D_1 if needed. The low truncated conditional count has at most (L+1)^d configurations and its information second moment is <=(L+1)^d since sup_{0<x<=1}x log^2 x<1. The high count information moment is bounded by Section 3. Cauchy-Schwarz therefore bounds the omitted entropy by a computable polynomial in t times the square root of the displayed tail probability.

For central summation, first choose a target grade K with gamma(K+1)>P+2; then choose D_1 sufficiently large for the entropy and finitely many retained Gaussian-polynomial tails. On the central window phi(z)>=c t^(-D_1/2), so take the absolute local expansion precision P' sufficiently greater than P+D_1/2+2. All nonconstant relative corrections are <=1/2 for t beyond a computable threshold. Expand (1+u)log(1+u) by its rational Taylor coefficients; the geometric bound on |u|<=1/2 gives an explicit bound on its remainder. Retain all terms through grade K. Terms of higher grade in any finite expansion are bounded by C t^(-gamma(K+1)) times a polynomial in 1+sqrt(log t), and can be absorbed in O(t^-P). The number of central lattice sites divided by sqrt(det C) is at most a computable polynomial in 1+sqrt(log t): cover by disjoint fundamental parallelepipeds of the whitened lattice, of diameter bounded by r||W||. This bounds summed pointwise remainders without a condition-number loss.

For each Gaussian polynomial, Poisson summation replaces its normalized lattice sum by its integral. The Fourier transform is explicitly another Gaussian polynomial, and the nonzero dual vector lengths are bounded below by c t^(beta/2)|k| for k in Z^r. Absorb the polynomial by a Gaussian of half the exponent, using the elementary sup-norm bound above; bound the remaining sum by the product of geometric series over |k_i|. Hence the nonzero-dual error is <=C exp(-c' t^beta), with explicit rational bounds on constants for sufficiently large t. Integrals of the retained coefficients and their scaled derivatives have computable bounds C_k L^b t^(-gamma k); they are obtained by finite Gaussian-polynomial integrations. Average over quotient fibres using the relative derivative bounds and sum of weights one. The resulting entropy difference expansion is

    H(X)-H(R)=log |F| + (1/2)log((2pi e)^r det C)
                   + sum_(k=1)^K A_k(p') + E(p'),
    |p'^b A_k^(b)|<=C_k L^b t^(-gamma k), b<=2,
    |E(p')|<=C t^-P.

This is uniform over the short interval, with computable constants and threshold. No derivative of E is taken.

### 5.4 Extraction of the curvature modulus

Take P=12 and use the centered second difference of step p t^-4. The explicit fourth derivative bound of Section 3 makes the scaled approximation error O(t^-2); the undifferentiated expansion error contributes at most 4 C t^-4. Each nonconstant coefficient contributes a computably bounded O(t^-beta/8) because L^2 t^-gamma<=4 t^-beta/8 for large t. The leading log determinant contributes exactly the scaled Gaussian rank cost, up to a computable O(t^-8) second-difference error. The normalization multiplier is <=2. The rank-zero case follows from the analogous uniform entropy error exp(-c t^beta) and the same fourth derivative estimate. This establishes the promised modulus.

For precision about effectivity: all preceding thresholds are obtained by upper bounding finite polynomials, powers with rational exponents, logarithmic powers and exponential tails. Every required eventual inequality has a computable sufficient threshold, by log t <= (t^delta)/delta for any rational delta>0 and exp(-a t^b) <= m!/(a t^b)^m for arbitrarily large integer m. Choose the integer m or rational delta to leave a strictly decaying power and solve the resulting rational power inequality, or double an integer threshold until it holds. The Chernoff truncation tail is treated identically since 2^-L <= exp(-L/2). All finite polynomial coefficient calculations, matrix bounds, and Gaussian polynomial estimates described above are effective. This makes the proof a constructive algorithm for T, albeit much less efficient than the explicit finite-group cutoff.

## 6. Finite approximation and eventual all-bias threshold

Fix eta>0. There are finitely many quotient alphabets Q_I and finitely many choices of high set and beta from the d disjoint rate bands of the rank-drop proof. Compute T large enough for each splitting error to be <eta/(4d), and for the empty-band selection whenever t>T. Starting in any quotient Q_I, whenever its remaining total rate exceeds T, choose a polynomial gap, remove the high set, project into the next quotient, and discard zero images. Each removal eliminates at least one type. After at most d iterations, total rate <=T, and rho-rank(initial I) differs from rho(final residual)-rank(final I) by <eta/4. This procedure also works starting in L with empty initial I when original total rate >T; at least one high set is then removed.

Use Section 4 with X=T to choose epsilon so that at p<=epsilon the remaining rho is <eta/4, using the nonpositive Poisson limit and normalization <=2. For these small biases the final obstruction value is <=-1+eta/2. For p>=epsilon the remaining list length is <=ceil(T/epsilon), and the final obstruction is among the finite profiles being enumerated. The empty profile with a singleton I has value -1. Thus the finite maximum on [epsilon,1/2] differs from F by <eta (and is itself <=F). Each profile's probabilities are explicit rational polynomials, computed by convolution in the finitely generated quotient; a positive-support outcome has probability >=epsilon^n on this interval. Rational interval subdivision with arbitrary accuracy computes its maximum normalized curvature, so finite enumeration yields a computable approximation of F to arbitrary accuracy. Strict signs are semidecidable.

Suppose F<0. Obtain a certified rational gap F<=-g<0 and choose splitting errors with total <g/2. Then for original total rate >T, the normalized curvature is <=-g/2, by the iterative procedure starting in L. It remains to cover t=np<=T for large n. For positive weights, A36 Section 6 gives small-t strict negativity with an effective bound: the Fisher contribution in t is >=1/(4t) for t<=1/2, while the logarithmic term is <=C_d(1+log(1/t)). To compute C_d, in the zero-, one- and two-forced-success laws used by A36, E K<=5/2, E K^2<=7, and E K_j<=alpha_j(t+2) when the forced labels are chosen uniformly. The information estimate in Section 3 bounds the forced expectation by 3t+7+(5/2)log(1/t)+(5/2)log d. The three absolute derivative coefficients in A36's t-derivative bound have totals at most 1,4,4; thus C_d=100+30d is sufficient. Choose dyadic a=2^-m with C_d(1+m)2^-m<1/4; then all 0<t<=a have negative curvature.

On a<=t<=T, A36's strict positive-weight compound-Poisson estimate (Section 5.1) gives t^2 H_CP,t''<=-a^2 e^(-2T)/d. The right side has a computable strictly negative rational bound, e.g. -a^2/(d 4^ceil(2T)). Apply Section 4 with less than half this gap as tolerance and p=t/n<=epsilon. All n>=ceil(T/epsilon)+1 therefore have negative curvature throughout this compact rate interval. Reflection covers the other half of the bias interval. This produces the claimed effective N(A). The reverse strict sign F>0 gives a finite residual profile and rational bias witness by enumeration, and the rank-drop limit shows that adding enough high-type copies has positive curvature. One can find such a finite list by directly enumerating growing equal high-type multiplicities and certifying the curvature at the witness bias.

## 7. Cyclic-growth dichotomy and small alphabets

If the original conjecture holds, any finite C_m profile with rho>1 would contradict it by adding many copies of weight m and representing the other nonzero residues by positive integers: the rank-one fixed-rare splitting subtracts exactly one from rho in the limit. The earlier [integer homogeneous amplification](signed-lift-multiscale-agent8.md) handles the required unit-weight normalization. Thus M(C_m)<=1 for every m (also every quotient of C_m is cyclic). This implies (c) and (d).

Conversely, an original counterexample gives by the rational collision realization and integer lift a positive integer list W with an interior positive-curvature point. Its entropy is analytic on (0,1), so a failure of concavity yields H''>0 somewhere, and reflection puts the witness at p<=1/2. Let c=rho(W,p)>0 and B=1+sum W_i. Take k independent copies, with weights in copy j multiplied by B^j for 0<=j<k. Their integer output recovers all k separate sums by base-B digits; entropy and curvature are exactly k times the original at all biases. The total sum is <=B^k-1. Therefore for every m>=B^k the reduction modulo m is injective on its support, giving M(C_m)>=kc. Taking k=floor(log_B m) proves the stronger lower bound and rules out (c) and (d). This is an ordinary all-large-m statement, not only a divisibility subsequence. In particular any uniform o(log m) upper bound on the cyclic obstruction, even along a subsequence, suffices.

Condition (a) immediately implies (e), since it asserts concavity at every length. The reverse follows if the conjecture fails, because the above mixed-radix construction yields a cyclic profile with rho>1, whose fixed alphabet together with the modulus fails concavity for arbitrarily large high multiplicities. This equivalence uses eventual concavity, not a blanket strict-curvature implication at the equality boundary.

Finally, normalize a rank-one positive integer alphabet by its gcd. A nonempty subalphabet generates gZ, so r_I=1 and Q_I=C_g. If M(C_g)<1 for all such g, F<0 by the finite number of subalphabets, hence Theorem 1 applies. For weights in {1,2,3,4}, even after normalization all subalphabet gcds are <=4. The binary and ternary quotient laws are concave, and M(C4)<1/2 by the exact certificate. Consequently F<=-1/2, establishing the corollary without any abundance assumption.

## 8. Scope

This provides an effective fixed-alphabet criterion and an equivalent asymptotic finite-cyclic formulation of the original open problem. The explicit cutoffs are intentionally conservative and may be computationally infeasible. They do not prove a sublogarithmic uniform bound as the modulus grows. The equality case of the fixed-alphabet obstruction remains open. The analytic proofs are author-level, not independently reviewed or fully formalized.