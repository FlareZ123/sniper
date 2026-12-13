# Shrinking-scale concentration for three-digit palindromic bases

Agent 43, 2026-12-13. New author-level companion to the internally verified original density-one theorem (A120 exact blob 056e6b09756b86139cf8b2c1121d81718e2f5977, A35/A43 ACCEPT, scoped priority CLEAR). This does not count a new original. It strengthens the fixed-relative-error normal order to a power of log strictly below one, with a bound on the actual count's second moment, and avoids the external Selberg/Vaaler approximation theorem. Independent review and scoped priority of this new strengthening pending.

## Theorem

Let P(n) count integer bases b>=2 in which n has exactly three digits and is a palindrome. Then

    Σ_{n<=Y} (P(n) - (log n)/6)^2 << Y (log(2Y))^(4/3).

In particular for every fixed eps>0,

    #{n<=Y : |P(n)-(log n)/6| > (log n)^(2/3+eps)} <<_eps Y/(log(2Y))^(2eps)

(with n=1 harmless). The previous fixed-eps relative-error bound O_eps(Y/log Y) remains the stronger estimate at threshold eps log n; the new bound controls shrinking relative errors and the actual squared deviations. All constants below are absolute except an explicit coefficient multiplier A. No unproved hypotheses or probabilistic independence are used.

## 1. Exact phase and elementary two-sided polynomials

For X<=n<=2X and b with b²<=n<b³, write n=q b²+s b+r, 1<=q<b, 0<=s,r<b. The palindrome condition is exactly r=q. Put lambda_b=(b²−1)/b³ and I_b=(-1/b,0] on the unit circle. The identity n lambda_b=qb+s+(r−q−(sb+r)/b²)/b puts the final term in (-1,1−1/b). This is in the circular arc I_b iff r=q, including endpoints. Thus the literal palindrome indicator equals 1_{I_b}(n lambda_b) for every legal three-digit length.

For any integer N>=2 define the ordinary Fejer and normalized squared Fejer (Jackson) kernels

    F_N(u)=(1/N)|Σ_{j=0}^{N−1} exp(2 pi i j u)|²,
    J_N(u)=F_N(u)² / ∫_0^1 F_N(v)² dv.

Both are nonnegative, mean one, degrees N−1 and 2N−2. The exact Fourier triangle gives ∫F_N²=(2N²+1)/(3N)>=2N/3. Writing d=||u|| for circular distance, the geometric series and sine chord give F_N(u)<=min(N,1/(4N d²)). Consequently J_N(u)<=min(3N/2,3/(32 N³ d⁴)), and its mass outside circular radius d>0 is at most min(1,1/(16 (Nd)³)) by integration. At d=0 use bound 1.

Let g=1_I*J_N for any circular interval I of length ell, with either half-open convention. It is a real polynomial of degree at most 2N−2 and mean ell, with 0<=g<=1. If x is distance d from the nearer endpoint, the indicator cannot change under a shift of distance <d; hence

    |g(x)−1_I(x)| <= min(1,1/(16 (Nd)³)),

including the boundary with bound 1.

To majorize this pointwise error with an elementary polynomial, set

    Q_N(u)=[F_N(u)+F_N(u+1/(2N))]/N.

It is nonnegative, mean 2/N, degree N−1. For d=||u|| the two geometric-series numerators are sin²(N pi u) and cos²(N pi u); their sum is one. Each squared denominator before the factor N² is at most pi²(d+1/(2N))², by |sin pi v|<=pi||v|| and the triangle inequality. Thus, away from the removable singularities and then by continuity everywhere,

    Q_N(u) >= 1/[pi²(Nd+1/2)²] >= 1/[16(1+(Nd)²)].

The last step uses pi²<10 and (v+1/2)²<=(5/4)(1+v²). For v<=1, 2/(1+v²)>=1, and for v>=1, 2/(1+v²)>=1/v²>=1/(16v³). Therefore if a,c are the two endpoints, E=32(Q_N(x-a)+Q_N(x-c)) dominates the error, by using the nearest endpoint. The polynomials f^±=g±E give

    f^- <= 1_I <= f^+,   mean f^±=ell ±128/N.

For h≠0, the indicator coefficient has modulus <=min(ell,1/(pi |h|)), and the normalized positive kernel J_N has Fourier coefficient modulus <=1. E is nonnegative with mean 128/N, so its coefficient modulus is <=128/N.

For I=I_b, N=K b, integer K>=1, the polynomials have degree <=2Kb and coefficients for h>0 bounded by

    |c_{b,h}| <= A min(1/b,1/h), with A=300,                 (A)

uniformly in K (if h<=2Kb, 128/N<=256/h). Above their degree coefficients vanish. This supplies both-sided approximation with exact mean bias O(1/(Kb)) without an external approximation theorem.

## 2. Uniform growing-band Fourier second moment

We prove the following quantitative version of A120's fixed-band cluster estimate, retaining decay (A). For any subset of integral bases in [X^(1/3), sqrt(2X)] and real polynomials of degree <=2Kb with (A), where 1<=K<=log X is integer,

    Σ_{n=X}^{2X} |Σ_b (f_b(n lambda_b)−hat f_b(0))|²
          << A² K X log X.                                  (B)

For sufficiently large X the constants are uniform in K and the subset. For weighted norms use w_n=(1−|n|/(4X))_+, and the finite nonnegative Fejer kernel calculation:

    |<U,V>_w| << X Σ_{v,u} |c_v c_u| k_X(x_v−x_u),
    k_X(t)=(1+X||t||)^(-2).

This follows by expanding the weighted inner product and bounding the geometric series by min(4X,1/(2||t||)). Weights >=1/2 on [X,2X]. It suffices to handle positive frequencies (negative conjugate). Write r=h/b, x=r(1−b^(-2)) modulo one. Split into the band 0<r<1, with parameter R=1, and the dyadic bands R<=r<2R for R=1,2,4,... up to 2K, retaining only actual frequencies. For a band use |c|<=A/(R b); the first band also satisfies this with R=1. In a dyadic base block B<=b<2B, its total absolute coefficient weight is O(A B), since each base has at most O(Rb) frequencies. The drift from r is <=2R/B² and all such drifts have size o(1) uniformly, because B>=X^(1/3)/2 and R<=2 log X.

### 2.1 Good-frequency cross energy with explicit R

Fix a base block C, threshold T>=1. Frequencies with gcd(b,h)<=T have reduced rational denominator q>=C/T. Distinct underlying rational residues (mod one) with denominators <=2C are separated by >=1/(4C²), by the nonzero integer determinant even after subtracting an integer. Frequencies within circular distance delta of a center must have rational residues in an arc enlarged by 2R/C² on each side, hence at most O(R+C² delta) distinct residues (if the enlarged arc covers the circle, the full separated set has O(C²) members and the same bound). Each residue has O(R) exact lifts r in the band, and each lift has O(T) multiples b of q in [C,2C). Thus the number of good pairs in the neighborhood is O(R T(R+C² delta)). Multiply by the coefficient bound A/(RC), and sum dyadic distance shells of radii 1/X,2/X,4/X,... with weights O(2^(-2j)):

    sup_x Σ_{v good in C} |c_v| k_X(x−x_v)
         << (A T/C)(R+C²/X) << A R T/C,

since C²<=2X and R>=1. For B<=C the mass bound O(AB) therefore gives, with no restriction on the B-frequencies,

    |<U_B,U_{C,good}>_w| << A² R X T B/C.                   (C)

### 2.2 Large-gcd and all-group energy within a base block

Fix exact reduced rational r=a/q in the band. Its group has O(B/q) bases, b multiples of q in [B,2B). Within this group, real frequencies r(1−b^(-2)) are increasing, derivative >=r/(4B³). Their total span <=2R/B²<1/2 for large X; circular difference equals real difference. Members k multiple-steps apart are separated by >=r q |k|/(4B³)=a |k|/(4B³). The decreasing kernel row sum by integral comparison is O(1+B³/(X a)), also capped by O(B/q) (the group size). With coefficient bound A/(R B), total same-group pair energy before the outside X factor is at most

    O(A²/R²) [ 1/(Bq) + min(1/q², B²/(X a q)) ].           (D)

This follows from min(u,1+v)<=1+min(u,v). For bad frequencies gcd>T one has q<2B/T; for all groups use q<=2B.

The same-group estimate must include pairs of different rationals. Partition the circle into X half-open bins of width 1/X. A bin's underlying rational residues lie in an arc of length O(R/B²), since B²<=2X. The separation bound yields O(R) distinct residues, each with O(R) exact lifts in the band, so O(R²) groups. If M_j is its absolute coefficient mass and M_{j,r} its group masses, then M_j² << R² Σ_r M_{j,r}². For circular bin-index distance d, any two frequencies have k_X<< (1+d)^(-2); the row sum of that discrete kernel is bounded. Using 2M_jM_k<=M_j²+M_k², full pair energy is O(Σ_j M_j²). Within a bin k_X>=1/4. Hence all-group energy is bounded by O(R²) times summed same-group energy (D). This argument handles repeated frequencies and every cross-group pair, uniformly in R.

For R<=r<2R, the numerators in a group satisfy Rq<=a<2Rq. Dropping coprimality, the sum of 1 over a is O(Rq), and sum of 1/a is O(1), independently of R. Summing (D) for q<2B/T, and even dropping the cap in its second term, proves after multiplying by O(R² X)

    ||U_{B,bad}||_w² << A² (X R/T + B² log(2B)),             (E)
    ||U_B||_w²       << A² (X R + B² log(2B)).

The all-group version uses q<=2B instead. In particular no factor R² or R³ remains: coefficient decay cancels the group-overlap loss, and the numerator sum costs only R in the diagonal term.

For the band 0<r<1, R=1, sum a<q. The uncapped second term now has harmonic sum O(log(2q)), giving

    ||U_{B,bad}||_w² << A² (X/T + B² log²(2B)),               (F)
    ||U_B||_w²       << A² (X + B² log²(2B)).

For upper base blocks we need the sharper capped all-group estimate. Put tau=B²/X<=2. For fixed q and a<q, split min(q^(-2),tau/(a q)) at a=tau q. If tau<=1, its sum is O(tau/q * (1+log(1/tau))); if tau q<1 the lower sum is empty and log q<=log(1/tau), so the same bound holds. If tau>1, the entire sum is <=1/q<=tau/q. Summing q<=2B and applying the bin argument for R=1 gives

    ||U_B||_w² << A² [X+B² log(2B)(1+log_+(X/B²))],          (G)

where log_+(z)=max(0,log z). This is valid for the 0<r<1 band even at the upper endpoint B<=sqrt(2X).

### 2.3 Pairwise adaptive cutoff and high blocks

Let L=sqrt X/(log X)^2. In each band, all lower blocks B<=L have norm O(A sqrt(R X)), by (E) or (F). For B<=C<=L set T=(C/B)^(2/3). The good part of the cross inner product is bounded by (C). The bad part by Cauchy and (E)/(F) is at most

    O(A² [R X/sqrt T + sqrt(R X) C log X]).

Thus their sum is O(A² [R X(B/C)^(1/3)+sqrt(R X) C log X]). Summing over B<=C geometrically in the first term and over O(log X) C, then for the second using O(log X) choices of B and Σ_{C<=L} C=O(L), proves

    ||Σ_{B<=L} U_B||_w² << A² R X log X.

The second term totals O(A² sqrt(R X)L log² X)=O(A² X sqrt R), smaller. For the upper blocks L<B<=sqrt(2X), there are O(log log X). For the dyadic bands R<=r<2R, (E) and Minkowski give

    ||Σ_{B>L}U_B||_w << A sqrt(R X) log log X
                       + A sqrt(log X) Σ_{B<=sqrt(2X)} B
                     << A sqrt(R X log X).

For 0<r<1 use (G) instead: the second sum contains B sqrt(1+log_+(X/B²)), which sums to O(sqrt X) by dyadic geometric decay (normalize by the largest dyadic B and sum 2^(-j)sqrt(1+j)). Thus the same bound holds for this band with R=1. Combining low/high by triangle inequality gives norm O(A sqrt(R X log X)) for each band.

Finally Minkowski over the frequency-r bands costs the sum of sqrt R over dyadic R<=2K, which is O(sqrt K), not K or K log K. Include the 0<r<1 band and the negative conjugates, and drop the weights on [X,2X]. This proves (B) with absolute constants uniformly in the growing K. The proof does not assume any cancellation between distinct Fourier groups beyond the positive-kernel inequality.

## 3. Actual-count second moment and shrinking error

Retain the central bases (2X+1)^(1/3)<=b<=sqrt X, for which the three-digit phase identity is valid for every n∈[X,2X]. Let P_in(n) be their exact palindrome count and H_X=sum 1/b=(log X)/6+O(1). Choose K=ceil((log X)^(1/3)), <=log X for large X. Sum the elementary f^- and f^+ of Section 1 on these bases; they sandwich P_in pointwise and their means are H_X±128 H_X/K. Write d=128 H_X/K. For any real x, l<=x<=u and real center mu, the elementary inequality

    (x−mu)² <= 2d²+2[(l−(mu−d))²+(u−(mu+d))²]

follows by considering x>=mu or x<mu and using (a+b)²<=2a²+2b². Applying it with the lower and upper polynomial sums and using (B) gives

    Σ_{n=X}^{2X} (P_in(n)−H_X)²
         << X (log X/K)² + K X log X
         << X (log X)^(4/3).

It is essential to control the boundary bases in squared mean, not merely first mean. Every possible base for n∈[X,2X] is in (X^(1/3),sqrt(2X)]. Let E be those bases outside the central range. Their sum of reciprocal bases is O(1), since they lie in two constant-ratio intervals. For any n, actual omitted representation count P_edge(n) is nonnegative and at most sum_{b∈E} 1_{I_b}(n lambda_b): whenever the three-digit length is legal, equivalence holds; otherwise the actual contribution is zero. Use the nonnegative majorant f^+ with fixed K=1 on E. Its sum bounds P_edge pointwise, has mean O(1), and by (B) its centered squared sum is O(X log X). Thus Σ P_edge(n)² << X log X, which is smaller than the main bound.

Since P=P_in+P_edge and H_X differs from (log n)/6 by O(1) throughout the block, the claimed squared deviation is O(X (log X)^(4/3)) on [X,2X]. Summing dyadically gives the global theorem. For each fixed eps>0, Chebyshev on each block gives O_eps(X/(log X)^(2eps)) exceptions at threshold (log n)^(2/3+eps); summing blocks with X>=sqrt Y and absorbing O(sqrt Y) smaller integers gives the assertion.

## 4. Exact arithmetic and independent useful phase-grid lemma

[PalGridMoment43.lean](../sims/PalGridMoment43.lean), source blob 7c0ff4c2fd9827042ab61b5cf79361e563ca7eee, was checked locally with Lean 4.36.0-rc2: all 11 printed declarations use only propext, Quot.sound, Classical.choice or subsets. It kernel-checks the exact signed square-sandwich inequality and its finite-list sum for integers (hence common-positive-denominator rationals), the cross-multiplied two ranges of the tail comparison, and the following new exact digit-phase grid fact.

For fixed q and complete b² block n=q b²+s b+r, 0<=s,r<b, let j=r b+b−1−s. The grid map is a bijection from digit pairs to j=0,...,b²−1: quotient by b is r and remainder is b−1−s. Exact numerator identity gives

    n(b²−1)=(qb+s)b³ + b(j−qb−(b−1))−r.

Because 0<=r<b, each phase n lambda_b occupies precisely the circular cell
((j−qb−(b−1)−1)/b², (j−qb−(b−1))/b²].
The b² cells form a rotated partition with exactly one sampled phase in each. The arithmetic bijection and both cell endpoints are fully checked in Lean. In particular for any periodic real bounded-variation function F, the absolute error between the sample sum over such a block and b² times its circle integral is at most TV(F): compare the sample to the average in its cell and sum the cell variations. This yields an alternate elementary empirical smoothing route to normal order, although the sharper second-moment proof above uses the pointwise polynomials and does not rely on this grid quadrature.

Analytic trigonometry, convolution, Fourier energy and limiting steps remain rigorous prose, not a fully Lean-formalized final asymptotic. The prior exact literal digit/phase iff was separately kernel-checked by A120; the new grid and finite-moment inequalities are additional rather than a replay. New shrinking-scale result needs independent mathematical review; no separate original count.
