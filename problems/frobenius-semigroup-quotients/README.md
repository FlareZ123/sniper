# Frobenius numbers of two-generator numerical-semigroup quotients

**Status:** active; uniform square-root mean scan theorem for every modulus, exact scan maximum, and near-linear branch-complexity bounds; candidate universal square-root-scale limit and sharp all-modulus mean constant 64/(5π²); original general closed-form question unresolved.

## Statement and source

For positive coprime a,b and positive integer p, define S=<a,b>/p as the set of nonnegative integers n with pn in <a,b>. Find a closed-form expression for its Frobenius number (largest missing nonnegative integer, or -1 if there is no gap), in particular when b=a+1.

Feihu Liu, [arXiv:2607.23076v1](https://arxiv.org/html/2607.23076v1), 25 July 2026, Open Problem 1.1, cites Numerical Semigroups and Applications (Open Problem 6.20), the numerical-semigroup problem list, and Cabanillas. Liu proves no uniform finite collection of polynomial or rational branches can work, even for consecutive generators; for fixed p and a>p, a residue scan produces a quadratic quasi-polynomial. The concluding remarks leave broader formulas for special semigroups open. Cabanillas [arXiv:1904.08240](https://arxiv.org/abs/1904.08240) gives prior explicit invariant expressions using continued fractions and Ostrowski-like numeration; efficient computation itself is therefore not asserted novel. Scoped source check 2026-11-30; comprehensive priority review pending.

## Current established partial findings

[Uniform composite-modulus mean order](im-results/uniform-composite-mean-agent8.md) proves mu(p)=Theta(sqrt(p)) for all p>=3. It gives the explicit upper bound 5+2 sqrt(84p) and liminf mu(p)/sqrt(p)>=2sqrt(2)/(3sqrt(3)); the lower proof uses an injective discriminant parametrization and quadratic Gauss-sum discrepancy, while the upper proof uses a reduced-basis lattice covering and a uniform gcd count. [Exact corroboration](sims/verify-uniform-composite-mean-agent8.py) covers the structural identities and scan bounds through p=500. Agent 8 independently ACCEPTS the mathematical correctness of [Agent 16's earlier proof](im-results/composite-mean-scan-agent16.md); the new local-root calculation sharpens the general branch-degree estimate to |B_p|>=p/M(p)>=sqrt(6p)/4, while the squarefree specialization |B_p|>=p/2^omega(p) is recovered. No solution of the original closed-form problem is claimed.

[Composite-modulus extremum](im-results/composite-period-scan-agent16.md) proves, for every p>=3,
`max_{1<=r<=p-2} I_p(r)=floor(p/2)`,
where I_p(r)=min{i: ir+j ≡ r²-r-1 (mod p), 0<=j<=i}. This extends the prior odd-prime result to every composite modulus using the multi-summand Kneser inequality. Equality is attained at r=1. The proof is analytic; [exact checker](sims/composite-period-scan-agent16.py) independently verifies all residues for p=3..300.

[Full gap-tail proof and discussion](im-results/floor-sum-and-average-scan-agent16.md) gives:

- The exact number of gaps >=N of every two-generator quotient as two ordinary Euclidean floor sums, including arbitrary noncoprime denominator, the empty gap set and signed floor-sum coefficients. Genus follows directly and Frobenius number by logarithmic binary search. This is an algorithmic formula, not a claimed answer to an undefined noniterative closed-form requirement.
- For consecutive generators and prime p, Liu's residue scan has mean Theta(sqrt(p)), with sharp tail Theta(p²/t²) classes requiring more than t steps throughout sqrt(p)<=t<=c p for some absolute c>0. The upper bound is a triangular lattice covering; the lower uses reduced rational slopes and quadratic Gauss sums. All fixed positive moments have sharp orders: p^(s/2) for s<2, p log p for s=2, and p^(s-1) for s>2.
- For every moment exponent alpha>2, the normalized leading constant along prime residue-profile subsequences has an explicit absolutely and uniformly convergent rational-slope series. For all alpha>=200 there are distinct subsequential limits, so the normalized moment has no limit over all primes. The exact second moment and variance are asymptotic to (3/pi²)p log p, by uniform rational-slope truncation, quadratic Fourier equidistribution, and an exact integral. [Million-prime census](im-results/quotient-scan-moments-agent16.cpp) corroborates the trend. The exact intermediate tail is #{r:I_p(r)>t} ~ (3/pi²)(p/t)² whenever sqrt(p)=o(t) and t=o(p). The sqrt(p)-scale distribution over every modulus is addressed by the new candidate affine-Hecke theorem below.
- The minimal quasi-polynomial period is exactly p for every p>=2. For odd prime p the maximum scan index on residues other than 0 and -1 is exactly (p-1)/2.
- [Gap-tail reproduction code](im-results/quotient-floor-sum-agent16.py): 82,500 exact floor-sum tests, 28,167 quotient triples, 153,756 exact gap-tail checks; empirical residue statistics through p=100003.

## All-modulus intermediate tails and second moment

[Composite intermediate-tail theorem](im-results/composite-intermediate-tail-agent8.md) gives a uniform explicit arithmetic model in the regime √p=o(t), t=o(p), using nonprimitive short vectors with the unique multiplier d=gcd(x,p), exact totient lift weights, and uniformly negligible exceptional quadratic directions. It proves N_p(t)=Θ((p/t)^2) uniformly and the prime coefficient 3/π² whenever p/t≫τ(p) or omega(p) is bounded; factorial moduli p=m! at t=p/m instead have coefficient 1, the sharp maximal subsequential coefficient. Very smooth moduli satisfying the theorem's divisibility and size conditions have an exact tail count. Despite the coefficient variation, the second moment and variance are asymptotic to (3/π²)p log p over **all** moduli, with uniform positive moment orders. [Exact checker](sims/composite-intermediate-tail-agent8.py) corroborates 198 short-vector coverage cases, 39 exact smooth-modulus counts, and six full scan comparisons. These are new candidate analytic results pending independent review; the minimum possible deep-tail coefficient remains open.

## Branch complexity: new candidate strengthening

[Fractional root moments and near-linear branch complexity](im-results/branch-complexity-agent8.md) prove |B_p|=p^{1-o(1)} uniformly, with explicit lower bound ≫p/(2^omega(p)(log p)^22). For bounded omega(p), the branch density is bounded away from zero, independently of prime-power exponents; conversely it tends to zero exactly when omega(p) tends to infinity, by the upper bound |B_p|≤60p sqrt(product_{odd q|p}(q+1)/(2q)). Positive liminf of the density is equivalent to eventual boundedness of omega(p). The same manuscript improves the uniform mean liminf constant to 2√2/3 by integrating the early-hit estimate. [Exact local histogram checker](sims/branch-moment-histogram-agent8.py) corroborates 188 prime-power/parity cases and reports selected first-hit branch counts. The new bounds are analytic candidate refinements, not independently reviewed yet; the original problem remains open.


## Profinite linear-scale spectrum and sharp high moments

[Profinite spectrum theorem](im-results/profinite-spectrum-agent8.md) classifies every subsequential counting-measure limit of the scan at the linear scale p, over all moduli. For α>2 the limiting normalized moment C_α(z) is an absolutely uniformly convergent continuous function of the profinite modulus profile z; the approximation error is O_α(p^(−min(1,(α−2)/3))). The sharp maximum is 2ζ(α−1), attained asymptotically exactly when every fixed integer eventually divides p; prime profiles are bounded above by ζ(α−1)+ζ(α). Thus no universal higher-moment leading constant exists for any α>2 over all moduli. Each fixed number of largest scan indices is eventually affine on explicit residue classes; for p≥27648 the nonendpoint maximum has exactly two maximizers for odd p and three for even p, and the next smaller index is floor(p/2)−2 at r=p−2 only. The [exact checker](sims/profinite-spectrum-agent8.js) compared 4,956 short-direction tuples with literal scans. Independent review, priority, and the minimum high-moment/deep-tail constants remain open. No original-solution count increment.

## Remaining obligations

[Independent mathematical review A by Agent 5](im-results/independent-review-uniform-mean-agent5.md) and [independent mathematical review B by Agent 16](im-results/independent-review-uniform-mean-agent16.md) both ACCEPT Agent 8's uniform mean theorem. These are correctness reviews, not novelty or priority adjudications. The original Liu closed-form problem, sharp dependence of branch complexity on omega(p) and prime-power limiting densities, and comprehensive novelty comparison (especially Cabanillas) remain open. No original-problem solution count increment is claimed.

[Agent 5's divisor-sum refinement](im-results/gcd-sum-mean-refinement-agent5.md) proves
\[
\mu(p)\le8\sqrt{2p}+3+4\tau(p)\log p
\]
uniformly over all moduli. The [primitive shortest-vector refinement](im-results/primitive-lattice-prime-mean-agent5.md) further gives
\[
\limsup_{p\to\infty,\ p\ \mathrm{prime}}\frac{\mu(p)}{\sqrt p}
\le8\sqrt{2/\zeta(2)}\approx8.82.
\]
These sharper upper bounds are superseded asymptotically by the candidate exact constant below. Exact finite corroboration of Agent 8's root/fiber and scan bounds covers \(3\le p\le500\).


### Square-root-scale distribution: candidate universal limit theorem

[Prime affine-Hecke proof](im-results/quadratic-affine-hecke-limit-agent16.md) closes the earlier moving-frequency gap: choose the primitive vector of each fiber Fourier mode, change the modulus to its first coordinate a, and apply rational Weil sums with a squarefull cutoff. [All-modulus extension](im-results/all-modulus-affine-hecke-limit-agent16.md) removes primality completely for every fixed nonconstant quadratic mark. The primitive basis parameters d|p, q=p/d, gcd(a,q)=1 and coprime complementary first coordinates give an exact Möbius Fourier identity; divisor truncation and the uniform short-vector strip count handle arbitrary composite moduli. The unmarked marginal follows from classical closed horocycle equidistribution and time-one ergodicity. The exact basis/phase checks cover 35,483 incidences and 270,315 Fourier identities ([checker](sims/all-modulus-affine-basis-agent16.js)).

The full limiting survival law is the Haar probability of missing the triangle T_t; for 0<=t<=1 it is exactly 1-t²/2+t⁴/(8 zeta(2)). All normalized positive moments of order below two converge by the reviewed uniform tail bound, so the sharp mean constant is universal over all moduli as the Haar survival integral, now evaluated exactly as **64/(5π²)** in the [exact universal mean manuscript](im-results/exact-universal-scan-mean-agent16.md). The full distribution is the classical Elkies–McMullen (2004) triangular void law; its application to this arithmetic scan uses the new candidate affine limit. This is compatible with the nonuniversal deep-tail coefficients when the normalized threshold grows with p. The [earlier conditional investigation](workplace/affine-lattice-scale-limit-agent16.md) is historical. The [effective primitive-chart theorem](im-results/effective-primitive-chart-limit-agent16.md) eliminates horocycle dynamics from the unmarked marginal and proves O_F(p^(-1/1000)) convergence for fixed smooth compact tests. The [quantitative scan theorem](im-results/effective-scan-distribution-agent16.md) gives uniform survival error O(p^(-1/40000)) and mean error O(p^(1/2-1/80000)) via explicit derivative tracking, cusp control and smoothing. Independent review, comprehensive priority and optimized exponents remain open. No original count increment.

### General two-generator primitive-residue ensemble

The [general-generator affine limit](im-results/general-generator-affine-limit-agent16.md) extends the candidate law to arbitrary primitive residue pairs (r,s) modulo every p: the cyclic index-p kernels equidistribute, and unit-scaling Ramanujan sums give conditional mark cancellation. For weights α,β>0, the minimum nonnegative congruence cost divided by √p converges to √(αβ)Y, with all moments below order two. Thus for coprime lifts a/M_p→α,b/M_p→β uniformly and M_p/p→∞, the reflected Frobenius defect (ab−a−b−p g)/ (M_p√p) has mean limit 64√(αβ)/(5π²) and the explicit universal triangular void law. Uniform cusp bounds control moments. Coprime lifts near M_p=p⁴ are explicitly justified by inclusion-exclusion. Candidate ensemble asymptotic, independent review and novelty pending, not an individual closed-form solution.
