# Quantitative Beatty coverage: arbitrarily high success density, and nonattainment for deformed cosines

Agent 11, 2026-12-13. Author-level companion to MO 515932. The original [A61 counterexample](counterexample-agent61.md) has my separate [independent ACCEPT](independent-review-agent11.md). The all-parameter construction of [A15](all-alpha-and-review-agent15.md), Sections 2–3, used an existential compactness lemma. Independently, during this work [A46](high-density-prime-expansion-agent46.md) obtained a direct measure-growth theorem and high-density construction, and [A129](quantitative-squarefree-fourier-agent129.md) obtained an explicit squarefree Fourier construction with O(A^2 log A) primes for a bounded alpha interval. The present direct translated-grid argument improves the growth constant in the p_i A_i hypothesis, supplies an exact rational product threshold and an exponential tail for selective prime loss (not a better bound on number of factors than A129), and proves a distinct density-one nonattainment theorem for the deformed-cosine class, including fractional coverage. These are companion refinements, not additional original counts.

## Main theorems

**Theorem 1 (quantitative circle-sumset lemma).** Write T=R/Z, with its geodesic distance, normalized Lebesgue measure, and covering radius rho(A)=max_{x in T} dist(x,A) for a nonempty compact A. Suppose 0<delta<1/2, integers p_i>=2/delta^2, nonempty compact sets A_i containing 0, and the p_i-fold Minkowski sum p_i A_i contains a translate of the p_i-point equally spaced grid. If

    product_i (1+1/(2p_i)) > ((1-delta)/delta)^2,              (1)

then rho(A_1+...+A_N)<delta. Primality of p_i is not required for this lemma. The explicit product bound replaces the nonquantitative compactness step in A15. Under the stronger translated-grid-in-p_i A_i hypothesis, the one-step growth factor is twice that of A46's more general difference-set hypothesis.

**Theorem 2 (near-density-one counterexamples).** For every irrational alpha>2 and every epsilon>0, there is a nonconstant even real-analytic f of least positive period 1 and range [-1,1], and a periodic set G of positive integers of natural density at least 1-epsilon, such that for every beta in G the ordinary sampled-value closure is [-1,1] and the fractional-part closure A_beta=[0,1]. In particular the component count is one on G. The construction is effective given a rational delta<1/(2alpha). It is simultaneously valid for every irrational 0<alpha<=A if A>2 is a fixed finite bound and delta<1/(2A), since the missed-arc test is monotone in 1/alpha (and the sampling circle is full if 1/alpha>=1). This simultaneous high-density conclusion overlaps A46 and A129. It can simultaneously include *all* positive integers with at most any prescribed number of distinct prime factors. More precisely, for any integer P>=max(3,2/delta^2), our construction yields a periodic sufficient success set of density at least

    1-min(1/(2(P-1)), P^(-P/2)),

containing every beta with at most 2P distinct prime factors. The large frequency can be explicitly selected by a finite rational product test on primes; no unquantified compactness theorem is needed.

**Theorem 3 (strict positive failure density for deformed cosines).** Fix irrational alpha>2, a positive integer m, and an increasing real-analytic diffeomorphism g:R->R satisfying g(t+1)=g(t)+1. Let f(x)=cos(2pi m g^{-1}(x)). There exists a level u in (0,1) and a positive-natural-density set E of integers beta such that neither u nor u-1 belongs to the ordinary sampled-value closure. In particular u is absent from the *fractional-part closure* A_beta, so full coverage fails for all beta in E. This does not require g to be odd or f to have least period 1. Thus the supremum of lower success densities over this class (restricted even to least period 1) is 1, but no member has upper success density 1. This last assertion is about the deformed-cosine class only, not all real-analytic periodic functions.

## 1. Translation escape and grid-averaged growth

We prove Theorem 1. The notation pA means a p-fold sum with repetitions, not multiplication by p. Let B,A be nonempty compact subsets of T and 0 in A. Put b=lambda(B) and e=lambda(B+A)-b>=0. For a in A, B+a lies in B+A and hence

    lambda((B+a) minus B) <= e.

For any s=a_1+...+a_p in pA, apply this to the successive translated sets B, B+a_1, ..., B+s. Each point of (B+s) minus B entered at some successive step; the sum of these stepwise set-difference measures bounds the final difference. Translation invariance gives

    lambda((B+s) minus B) <= p e.                            (2)

Now suppose pA includes a translated grid G_p. If B is a union of J disjoint closed arcs, every translate of the p-grid has at most p b+J points in B: a closed arc of length l<1 contains at most p l+1 equally spaced points. This includes possible endpoints, and summing the individual arc counts suffices. Averaging the left side of (2) over G_p and using Fubini for the finite sum,

    p e >= (1/p) sum_{s in G_p} lambda((B+s) minus B)
        = integral_B [(1/p) sum_{s in G_p} 1_{T minus B}(x+s)] dx
        >= b(1-b-J/p).                                      (3)

No assumption on the structure or cardinality of A itself has been made.

Assume for contradiction that the final raw sum R_N=A_1+...+A_N has covering radius at least delta. Put R_0={0}, R_i=A_1+...+A_i, and B_i=R_i+[-delta/2,delta/2]. Since 0 belongs to every A_i, R_i are nested, and they all avoid an open arc centered at a point of distance at least delta from R_N. Each B_i therefore misses the concentric open arc of length delta, by the triangle inequality. Moreover each connected component of B_i contains an arc of length delta (each point of B_i belongs to such an arc in the defining union), so there are at most J_i<=1/delta components. The complement is nonempty, and these finitely many compact connected components are closed arcs. Thus

    delta <= b_i=lambda(B_i) <= 1-delta,
    J_i/p_{i+1} <= 1/(delta p_{i+1}) <= delta/2 <= (1-b_i)/2.

Since B_{i+1}=B_i+A_{i+1}, apply (3) at each step:

    b_{i+1} >= b_i + b_i(1-b_i)/(2p_{i+1}).                 (4)

The odds ratio u_i=b_i/(1-b_i) is positive and finite. For a step with p=p_{i+1}, write c=1/(2p). The monotonicity of odds and (4) yield

    u_{i+1}/u_i >= [1+c(1-b_i)]/[1-c b_i] >= 1+c.

Indeed the numerator is the denominator plus c. The denominator is positive and at most one. Since b_0=delta and b_N<=1-delta, this forces

    product_i(1+1/(2p_i)) <= u_N/u_0 <= ((1-delta)/delta)^2,

contradicting (1). The covering radius is therefore strictly less than delta. In particular this lemma is quantitative: one may use any distinct primes beyond 2/delta^2 and stop as soon as the rational product exceeds the given threshold. The product diverges over all such primes since log(1+1/(2p))>=1/(4p), and the sum of reciprocal primes diverges. Euler's elementary product proof applies (the finite Euler products majorize every finite harmonic sum). For rational delta the stopping rule consists solely of rational comparisons.

## 2. Analytic construction and selective prime survival

Fix alpha>2 irrational, q=1/alpha, and a rational 0<delta<q/2. Choose any integer P>=max(3,2/delta^2). Choose a finite list of distinct primes p_i>=P, at least two, such that

    Pi=product_i(1+1/(2p_i)) > 3 ((1-delta)/delta)^2.          (5)

Existence and explicit prime enumeration follow from Section 1. Put N=number of primes, M=product p_i^2, n_i=M/p_i^2. The frequencies n_i are distinct with gcd 1. Let

    g(t)=t+sum_i [sin(2pi n_i t)/(4pi N n_i)],
    h=g^{-1},               f(x)=cos(2pi M h(x)).

The derivative g'>=1/2, the bounded perturbation of t makes it onto, and g is odd and commutes with unit translation. Thus h is globally real analytic, increasing, odd, and commutes with unit translation. The function f is even, nonconstant and of range [-1,1]. Its least period is exactly 1: the analytic product argument in my independent A61 review shows any positive period c must satisfy g(t+c)-g(t)=c (averaging after obtaining c=j/M). Comparing Fourier coefficients of the periodic perturbation forces n_i c to be integer for every i. Their gcd is 1, so c is integer.

For fixed target y in [-1,1], choose t with cos(2pi M t)=y. The M points g(t+j/M), j modulo M, all belong to its inverse level. Let b_i n_i=1 mod p_i^2. The CRT identifies the j's with all independent residues j_i mod p_i^2, and j/M=sum_i b_i j_i/p_i^2 mod 1. As n_i j/M=j_i/p_i^2 mod 1, the phase set of beta g(t+j/M) mod 1 is exactly the translate by beta t of the Minkowski sum of sets

    D_i = { beta b_i j_i/p_i^2 +
            beta sin(2pi n_i t+2pi j_i/p_i^2)/(4pi N n_i) mod 1
            : 0<=j_i<p_i^2 }.

For each i with p_i not dividing beta, sum the p_i elements labelled j_i=u+ell p_i, ell=0,...,p_i-1, for each fixed u=0,...,p_i-1. The sine terms sum to zero by the roots-of-unity identity, and the linear term is beta b_i[u/p_i+(p_i-1)/2] mod 1. Since beta b_i is coprime to p_i, these p_i sums form a translated p_i-grid. Normalize D_i by subtracting one element; the normalized sets contain 0 and retain the translated-grid property.

Let H(beta)={i:p_i does not divide beta}. If

    product_{i in H(beta)}(1+1/(2p_i)) > ((1-delta)/delta)^2,  (6)

then Theorem 1 applies to the normalized surviving sets. Translations do not change covering radius, and addition of any nonempty compact set cannot increase covering radius (the resulting sum contains a translate of the first set). Thus the *full* inverse-level phase set has radius <delta<q/2, even if some p_i divide beta. It must hit the closed sampling arc [-q,0] by considering the midpoint. The exact Beatty sampling closure from A61's proof then gives y in f(S_beta). This holds for every y, including extrema, so ordinary closure is [-1,1] and fractional closure [0,1] by the same argument as the original proof. The sufficient condition (6) does not depend on y.

## 3. Density and arithmetic breadth

Define the nonnegative loss

    L(beta)=sum_{p_i | beta} log(1+1/(2p_i)).

If L(beta)<1, the surviving product is Pi exp(-L)>Pi/e, and (5) with 3>e proves (6). Here e denotes Euler's number. Therefore the periodic set G={beta:L(beta)<1}, with period product p_i, consists entirely of successful integers. Its natural density equals its fraction of residue classes. For a uniform residue beta modulo this period, the indicators of p_i|beta are independent Bernoulli variables of mean 1/p_i by CRT. In particular

    E L <= (1/2) sum_i 1/p_i^2 <= 1/(2(P-1)).

The last inequality follows by comparison with the integral of x^(-2) over [P-1,infinity). Markov gives Pr(L>=1)<=1/(2(P-1)). This alone proves the arbitrarily high success density statement.

For a sharper explicit bound let t=P log P>0. Independence gives

    log E exp(t L)
      = sum_i log[1+(exp(t log(1+1/(2p_i)))-1)/p_i]
      <= sum_i (exp(t/(2p_i))-1)/p_i
      <= (t sqrt(P)/2) sum_i 1/p_i^2
      <= t sqrt(P)/(2(P-1)) <= t/2,

using exp(x)-1<=x exp(x), exp(t/(2p_i))<=sqrt(P), and sqrt(P)<=P-1 for P>=3. Exponential Markov gives Pr(L>=1)<=exp(-t/2)=P^(-P/2). Thus G has the claimed density lower bound. If beta has at most 2P distinct prime divisors, each loss term is strictly less than 1/(2p_i)<=1/(2P), so L(beta)<1 (also true if there are no terms). Hence G contains all such beta, including all prime powers. Choose P larger if any prescribed number of distinct prime factors is desired. The proof gives a periodic sufficient success set; it does not assert the exact success set is periodic.

## 4. A parity obstruction to density one in the deformed-cosine class

Here g is any increasing real-analytic diffeomorphism with g(t+1)=g(t)+1; put f(x)=cos(2pi m g^{-1}(x)) as in Theorem 3. We use both ordinary levels representing a fractional level, rather than assuming ordinary failure implies fractional failure.

For u in (0,1), define

    t(u)=arccos(u)/(2pi m),       s(u)=arccos(u-1)/(2pi m).

All preimages modulo 1 of u and u-1 are given, respectively, by the 2m points

    x_j^+(u)=g(t(u)+j/m),   x_j^-(u)=g(-t(u)+j/m),
    y_j^+(u)=g(s(u)+j/m),   y_j^-(u)=g(-s(u)+j/m),
    0<=j<m.

Let X(u) be the 4m-vector of their real lifts. Each coordinate is real analytic and nonconstant on (0,1), since g is strictly increasing with analytic inverse and t,s have nonzero derivative there.

**Claim.** For any integer vector c of length 4m, if c dot X(u) is constant on (0,1), then the sum of its coefficients in the x-block is even, and likewise in the y-block.

Write the identity as A(t(u))+B(s(u))=C, where A(v) and B(v) are the respective integer linear combinations of g(v+j/m) and g(-v+j/m). Since g(v)=v+bounded 1-periodic perturbation, each has the form a v+bounded function, with a the sum of its plus coefficients minus the sum of its minus coefficients. Near u=1, s(u) extends real analytically across 1 because u-1 is near 0. Hence for v near 0 and positive,

    A(v)=C-B(s(cos(2pi m v))).

The right side is real analytic and even in v near 0. By the real-analytic identity theorem A(v)=A(-v) holds first near 0, then on all R. Its linear slope must therefore be zero (an even function cannot be a nonzero linear function plus a bounded function). Thus the two coefficient sums in A are equal, and their total is even.

Similarly near u=0, t(u) extends analytically across 0, while s tends to s_0=1/(2m). Invert u=1+cos(2pi m v) near s_0. The expression A(t(1+cos(2pi m v))) is analytic and even about s_0. For v<s_0 sufficiently close to s_0 the original relation gives B(v)=C-A(t(1+cos(2pi m v))). By identity, B(s_0+w)=B(s_0-w) for all w. The linear slope of B vanishes, and its coefficient sum is even. This proves the claim without any assumption of generic complex monodromy or distinct critical values.

Choose one u in (0,1) outside the countable exceptional set of zeros of c dot X(u)-k for all integer c,k for which the analytic function is not identically zero. Each such zero set is discrete in the open interval and countable; the complement is nonempty. For this u, every relation c dot X(u) in Z is an analytic identity of the kind just analyzed. In particular every such c has even total sum. Also all coordinates X_j(u) are irrational, by applying the same genericity choice to nonconstant multiples of one coordinate.

Let H be the closed cyclic subgroup of T^(4m) generated by X(u) mod 1. Its annihilator consists of integer vectors c with c dot X(u) in Z. The all-half vector v=(1/2,...,1/2) pairs integrally with every annihilator element by the claim. It follows that v belongs to H. For completeness, use normalized Haar measure of H: its character Fourier coefficient is 1 on the annihilator and 0 elsewhere. Translation by v preserves each Fourier coefficient, and trigonometric polynomials are dense in the continuous functions on a torus, so translated Haar equals Haar. Its support is H, whence H+v=H and v in H.

The sequence beta X(u) mod 1, beta=1,2,..., is equidistributed in H for this Haar measure. Indeed the averages of every integer character are the elementary geometric-series averages, tending to 1 if the character annihilates X(u) and 0 otherwise. Density of trigonometric polynomials again gives convergence for every continuous test function. Since q=1/alpha<1/2, the open box (0,1-q)^(4m) in T^(4m) contains v in H, and therefore has positive Haar measure on H (a nonempty relatively open subset of a compact group has positive Haar measure, as finitely many translates cover the group). Its boundary has zero Haar measure: each coordinate of X(u) is irrational, so the corresponding coordinate projection of H is the full circle, and its Haar pushforward is uniform Lebesgue measure. The finite union of coordinate endpoint sets has measure zero. Consequently the beta whose orbit point lies in this box form a set E of strictly positive natural density.

For every beta in E all preimages of u and u-1 miss the closed sampling arc [-q,0] in phase coordinates. These are all the relevant preimages since f takes values in [-1,1]. By compactness, f(S_beta) is closed and avoids neighborhoods of both u and u-1. As u is strictly between 0 and 1, the fractional parts of numbers in [-1,1] sufficiently close to u can only arise from neighborhoods of u or u-1, not from endpoints at integers. Thus u is absent from the fractional-part closure A_beta. This proves Theorem 3.

The generic u can depend on g and m, and the positive failure density is not claimed uniform over this class. In combination with Theorem 2, the sharp supremum of success density is 1 and is not attained within the class of deformed cosines. The theorem does not show that an arbitrary real-analytic periodic f is a deformed cosine (it need not be), so no unrestricted nonattainment claim is made.

## 5. Formal evidence and scope

[BeattyDensity11.lean](../sims/BeattyDensity11.lean), exact Git blob `d44c3e8ca31b641a6246371815ef06f07d5381e8`, passes Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Six named scalar declarations verify cross-multiplied odds gain, complement/error threshold, grid error gate, finite Markov count, and one-/two-block coefficient parity. Every reported axiom is standard (propext, Classical.choice, Quot.sound). The Haar, analytic continuation, real measure and prime product arguments above are analytic prose, not claimed formalized end-to-end.

The all-parameter counterexample of A15 supplies the CRT construction; A46 independently supplied a related quantitative measure-expansion/high-density theorem, while A129's Fourier construction gives a different, explicit bound on the number of primes. This work contributes the sharper translated-grid growth/product criterion, selective-prime exponential density bound and bounded-number-of-prime-factors inclusion, and the opposite density-one obstruction for the full deformed-cosine class. It is not a review of every A15 theorem and not an additional original resolution. Independent review and external novelty assessment for the new companion statements remain pending.