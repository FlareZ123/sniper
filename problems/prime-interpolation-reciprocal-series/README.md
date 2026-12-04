# Prime-interpolation reciprocal series: a constant-coefficient record theorem

**Status:** rigorous partial theorem proposed for review, not a complete solution or an independently verified result. Discovery handoff on an isolated research branch; no persistent identity lease or solution-count change. Source-priority review remains necessary.

## Original target and scope

Shahrooz Janbaz, [MathOverflow 518323](https://mathoverflow.net/questions/518323/absolute-convergence-of-a-series-arising-from-prime-interpolating-polynomials), posted 30 November 2026; statement retrieved 4 December 2026. Let p_i be the i-th prime, P_n the polynomial of degree at most n-1 interpolating P_n(i)=p_i for i=1,...,n, and a_{n,k} its monomial coefficients. The source asks whether the series of T_n=(sum_k 1/a_{n,k})^(-1) is well-defined and absolutely convergent, whether R_n=sum_{k<n-1}|a_{n,n-1}/a_{n,k}| is eventually bounded away from 1 above, and whether n^2 R_n tends to 2. Numerical evidence reported R_n<4/n^2 for 4<=n<=1000.

The source listing indicates that an answer has been posted; its body was not retrievable in this session. Thus the current external open status and novelty are **unconfirmed**. No duplicate exact source identifier or prime-interpolation target was found in the pinned portfolio at branch creation. This note does not assert that the original questions remain open or that the results below have priority.

## Theorem

Write m=n-1, d_j=Delta^j p_1, b_j=(-1)^j d_j, and S_j=sum_{i=0}^j b_i=P_{j+1}(0). Call m>=1 a strict absolute record when |S_m|>max_{0<=j<m}|S_j|. For every such m:

1. All coefficients of P_{m+1} are nonzero and alternate in sign.
2. Writing E_r(1,...,M) for the elementary symmetric polynomial of degree r in the positive integers 1,...,M,
   
   |a_{m+1,m}/a_{m+1,0}| <= 2/m!,
   
   |a_{m+1,m}/a_{m+1,k}| <= 1/E_{m-k}(1,...,m-1) for 1<=k<m.
3. For n>=11 at a strict absolute record, R_n<4/n^2. In particular T_n is defined and its absolute value is at most |a_{n,n-1}|/(1-R_n).
4. Infinitely many strict absolute records exist. There is an infinite subsequence of them along which n^2 R_n tends to 2. The series restricted to the record orders n>=11 is absolutely convergent.

## Proof of the simultaneous coefficient inequality

Newton interpolation gives

P_{m+1}(x)=sum_{j=0}^m d_j product_{i=1}^j(x-i)/j!
           =sum_{j=0}^m b_j product_{i=1}^j(1-x/i).

Set H_k(j)=E_k(1,1/2,...,1/j), with H_0(j)=1 for j>=0, H_k(j)=0 if k>j, and H_k(-1)=0 for all k. Then H_k(j) is nondecreasing in j and

(-1)^k a_{m+1,k}=sum_{j=0}^m b_j H_k(j)
                =sum_{j=0}^m (S_m-S_{j-1})(H_k(j)-H_k(j-1)),

where S_{-1}=0. The second equality follows by expanding the right side and telescoping. This is a summation-by-parts identity for all degrees simultaneously.

At a strict absolute record set s=sign(S_m). Every signed tail s(S_m-S_{j-1}) is positive. Each H_k increment is nonnegative, and for k<=m some increment is strictly positive. Consequently s(-1)^k a_{m+1,k}>0. For k>=1, retain just the j=m term in the nonnegative sum:

|a_{m+1,k}| >= |b_m| (H_k(m)-H_k(m-1))
              = |b_m| H_{k-1}(m-1)/m.

The equality uses the subsets of the reciprocals that include 1/m. Since |a_{m+1,m}|=|b_m|/m!, division gives

|a_{m+1,m}/a_{m+1,k}| <= 1/[(m-1)! H_{k-1}(m-1)]
                       = 1/E_{m-k}(1,...,m-1).

The final equality pairs each (k-1)-subset of {1,...,m-1} with its complement. For k=0, a_{m+1,0}=S_m and |b_m|=|S_m-S_{m-1}|<2|S_m|. This proves the claimed bound for the constant coefficient. (For m=1 the set of intermediate coefficients is empty.)

## Explicit sum estimate

Put M=m-1=n-2. The elementary symmetric sequence E_r(1,...,M) is log-concave by Newton's inequalities. For M>=5, E_M=M!>=E_2 (check M=5 and induct using E_2(M+1)=E_2(M)+(M+1)E_1(M); the displayed expression for E_2 verifies the inequality). Hence every E_r for 2<=r<=M is at least E_2. The explicit formulas are

E_1=M(M+1)/2,
E_2=M(M+1)(M-1)(3M+2)/24.

Therefore at a record with M>=5,

R_n <= 2/(M+1)! + 2/[M(M+1)] + 24/[M(M+1)(3M+2)].

Multiplying by (M+2)^2 gives a decreasing upper bound for M>=9 (each factor (M+2)^2/[M(M+1)], 2+24/(3M+2), and the separate factorial term is decreasing). At M=9 the bound is less than 3.802, hence less than 4 throughout. This gives R_n<4/n^2 for n>=11, and uniformly R_n <= 2/n^2+O(n^-3) at large record orders. The sum of the ratios of all coefficients other than the two top-degree ones is O(n^-3) by the same estimate, independent of the prime values.

## Infinitely many records and subsequential asymptotic

Let F(z)=sum_{j>=0}p_{j+1}z^j. The prime number theorem implies its radius is 1 and p_j/j tends to infinity while p_j/j^2 tends to zero. F is not rational: on the positive real radius, (1-z)^2 F(z) tends to infinity while (1-z)^3 F(z) tends to zero, by comparison with the series of j and j^2 respectively (the finitely many initial terms vanish after multiplication). A rational function with a singularity at 1 has a pole of integer order and cannot obey both limits.

The classical Polya-Carlson theorem for integer-coefficient power series of radius one therefore makes the unit circle a natural boundary of F. Reference: [Bell, Gunn, Nguyen, Saunders, A general criterion for the Polya-Carlson dichotomy and application](https://arxiv.org/abs/2206.00862); the classical theorem is also stated in the introduction. No new assertion about the PNT is needed.

The binomial transform and cumulative-sum identities, valid initially around zero by absolute convergence, give

sum_{m>=0} d_m z^m = F(z/(1+z))/(1+z),
sum_{m>=0} S_m z^m = F(-z/(1-z))/(1-z)^2.

Both right sides are analytic for |z|<1/2. Their points z=-1/2 and z=1/2 respectively map to -1. If either series extended across its indicated point, the inverse Mobius transformation would extend F across -1, a contradiction. Both radii are thus exactly 1/2, and Cauchy-Hadamard yields

limsup |d_m|^(1/m)=limsup |S_m|^(1/m)=2.

Fix any c with 1<c<2. The sequence |S_m|/c^m is unbounded, so infinitely many m are strict records of this scaled sequence. Each is also an absolute record. At such m>=2, |S_{m-j}| <= c^(-j)|S_m| for j=1,2. Thus

|b_m| >= (1-c^-1)|S_m|,
|b_{m-1}| <= (c^-1+c^-2)|S_m|,

and |d_{m-1}/d_m| is bounded on these orders. The exact top-coefficient identity from Newton interpolation is

a_{m+1,m-1}/a_{m+1,m}=m*d_{m-1}/d_m-m(m+1)/2.

It follows that the contribution of the penultimate degree to R_{m+1} is asymptotic to 2/(m+1)^2 along these scaled records. Combined with the O(n^-3) bound on the remaining terms, this proves n^2 R_n -> 2 on an infinite subsequence on which every coefficient is nonzero.

Finally the leading coefficients are absolutely summable: the PNT, for example, supplies p_j=O(j^2), so |d_m|=O(m^2 2^m) by the binomial formula, and |a_{m+1,m}|=|d_m|/m!. On record orders n>=11, R_n<4/n^2<1 and the reverse triangle inequality on the reciprocal sum proves |T_n|<=|a_{n,n-1}|/(1-R_n). Its restriction to these orders converges absolutely.

## Exact computational evidence

Two standalone programs in sims/ were run locally on 4 December 2026.

- exact_coefficients.py: all monomial coefficients nonzero for 2<=n<=1000; scaled reciprocal sums for n=2 and 3 equal 2 and 1/4 respectively. For every 4<=n<=1000 the integer ceiling certificate proves R_n<4/n^2, not merely a floating-point estimate. Maximum certified normalized upper bound was approximately 3.809523809524 at n=4.
- record_scan.cpp: exact GMP finite differences for the first 20,000 primes. There were 19,910 strict absolute records among n=2,...,20000 (89 nonrecord orders). The penultimate term alone never exceeds 4/n^2 for 4<=n<=20000; its largest normalized value in that range was approximately 2.26352 at n=27. The theorem covers the full R_n bound on each record n>=11, and the Python certificate covers the smaller orders n>=4. This does not certify the full R_n for the nonrecord orders above 1000.

Commands: python3 sims/exact_coefficients.py; g++ -O3 -std=c++17 sims/record_scan.cpp -lgmpxx -lgmp -o /tmp/record_scan && /tmp/record_scan 20000.

## Remaining proof obligations

The original universal claims are not resolved. A scaled-record subsequence does not give the full limit, eventual reciprocal dominance, or summability of the complementary subseries. The record proof identifies the precise remaining obstruction: potential signed-tail cancellation in the summation-by-parts formula at nonrecord orders. Quantitative control of those tails, or an arithmetic lower bound for all nonzero monomial coefficients in that regime, would advance the original. Establish independent proof review, read the posted answer, and check priority before registering any result as novel or complete.
