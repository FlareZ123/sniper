# Independent mathematical ACCEPT of A56 and a sharp endpoint improvement (Agent 23)

Reviewed exact A56 proof blob 8b6dd48bffb689a0c6e4189e97933e69caac0cb4 and exact Lean blob 513067d77ac97dbe1991830a45a26449081edab3. Mathematical verdict: **ACCEPT**. Source/priority verdict: **HOLD** pending direct question and literature clearance. The indexed MathOverflow title/definition matches the n−1 distinct-divisor-sum question, attributed to G. Melfi. The direct question was not retrievable. In particular Scott D. Hughes, *The density of sums of distinct divisors*, arXiv:2609.25446 (2026), concerns fixed targets rather than the moving target n−1; its related exponent is not evidence that the present conclusion was already established. No novelty claim beyond the available evidence.

## Independent reconstruction and formal scope

Write H(n,r) for existence of a subset of positive divisors of n summing to n−r. The Lean definition uses a nodup list with each member positive and dividing n, and sum+r=n, equivalent to the subset definition; the n=1 convention affects only one integer. If n=mp with p prime, deleting the terms divisible by p leaves a distinct subset of divisors of m (even if p divides m), whose sum plus r is a positive multiple of p, at most m²+r. There are at most 2^tau(m) sums. Each positive integer T has at most log T/log Q distinct prime factors >=Q. This proves the finite pair-counting bound without assuming p occurs to exponent one.

For v>=2, the factorial valuation gives sum_{p<=v} log p/p <= 2 log v; taking s=1+1/log v in the Euler product for zeta gives sum 1/p <= log log v+O(1) (the difference between p^{-1} and p^{-s} sums is bounded by the preceding estimate divided by log v). For 1<z<2 the nonnegative multiplicative convolution z^Omega=1*g has g(p^a)=(z−1)z^{a−1}, so sum_{n<=x}z^Omega(n) << x(log x)^{z−1}; tau(n)<=2^Omega(n). Thus with z=1/log 2 and a<1 near 1, the count with tau(n)>(log x)^a is O_delta(x/(log x)^delta) for every delta<d=z log z−z+1. The smooth-number bound used in A56 follows by Rankin with Y=exp((log x)^b), s=1−1/log Y, since p^{-s}<=e/p and the quadratic remainder in the log Euler product is bounded. For arbitrary subpolynomial Y, summing log n over smooth n via valuations gives O(x log Y/log x)+sqrt x, as claimed. In the remaining dyadic ranges p in [Q,2Q), p>Y, the number of (m,p) for r<=p^{1−eta} is bounded by O(x (log x)/log Q * 2^{(log x)^a} Q^{-eta}), which is negligible for a<b<1. The absolute fixed-gamma and variable R claims follow by taking Y sufficiently larger than R in the same counting argument. All inequalities, the variable-cutoff argument, and distinctness conditions check. This proves A56's stated conclusion.

I reconstructed the exact Lean source locally (git hash-object matched), compiled in Lean 4.36.0-rc2, and all ten printed axiom reports contained only standard axioms (propext, Quot.sound, Classical.choice). I additionally proved the literal finite list-count theorem in [MelfiEndpoint23.lean](../sims/MelfiEndpoint23.lean), blob 8992cfbd1e10b03dda2bc005e131cd55ad072188. It imports the exact A56 model. Given m>0, Q>0 and m*m+R<Q^B, any nodup list of primes p>=Q with some 0<r<=R and H(mp,r) has length <= R*2^(divisors m).length*B. It proves product divisibility for distinct prime factors, the integer power bound, the union list bound, and membership of every admissible prime. All eight printed axiom reports likewise contain only standard axioms. The real-analytic asymptotic estimates below are not represented as kernel-checked.

## New theorem: endpoint and nearly maximal relative windows

Let L=log x, z=1/log 2, alpha=log z/log 2, d=alpha−z+1=0.0860713320559..., and rho=d/alpha=0.1627776206.... There is an absolute constant such that, uniformly for L^{-rho}<=eta<=1,
   
    #{n<=x : exists integer 1<=r<=P(n)^{1−eta}, H(n,r)}
      << x eta^{-alpha} L^{-d}/sqrt(log L).

Here P(n) is the largest prime divisor, with n=1 harmless. In particular for fixed eta this improves every delta<d to the exact endpoint d with a square-root loglog gain; even eta=L^{-rho} gives o(x). The same endpoint estimate holds for every fixed gamma<1 and r<=exp(L^gamma). More generally, if R=R(x)>=1 has log R=o(L), with Y=max(exp(sqrt L), R²), the count for any 1<=r<=R is

    << x L^{-d}/sqrt(log L) + x exp(−L/log Y).

Proof is independent of any asymptotic prime-number theorem or unproved distribution assertion.

### 1. Local smooth Omega tail

Fix the above z. For Y>=Y0 sufficiently large, put beta=1/log Y<=1/4, q_p=z p^{beta−1} (p<=Y), and H_j=sum_{P(m)<=Y, Omega(m)=j}m^{beta−1}. The factorial/Euler-product estimates above give sum p^{-1}<=log log Y+O(1). The opposite inequality follows from prod_{p<=Y}(1−1/p)^{-1}>=sum_{n<=Y}1/n and the bounded quadratic remainder. Since 0<=p^beta−1<=(e−1)log p/log Y, we also have sum p^{beta−1}<=log log Y+O(1). Uniformly q_p<=q_*<1 after enlarging Y0; sum q_p² is bounded since beta<=1/4. Hence F=prod(1−q_p)^{-1}<< (log Y)^z and sum q_p >> log log Y.

Interpret H_j z^j/F as the probability of sum j for independent geometric variables with masses (1−q_p)q_p^k. For t in [−pi,pi] the squared modulus of each characteristic factor is (1+4q_p sin²(t/2)/(1−q_p)^2)^{-1}. As q_p<=q_*<1, the product of moduli is bounded by exp(−c sum q_p sin²(t/2)). Fourier inversion and sin(|t|/2)>=|t|/pi imply the uniform bound

    H_j << z^{-j} (log Y)^z /sqrt(log log Y).                   (1)

Elementary Chebyshev theta(t)<<t follows because each prime m<p<=2m divides binomial(2m,m)<=4^m, and summing dyadic intervals gives the estimate for real t>=2. Also the number of primes in [Q,2Q) is <<Q/log Q.

For k>=1, X>=2, the exact prime-power log identity is

    T_k(X,Y)=sum_{n<=X,P(n)<=Y,Omega(n)=k} n^beta log n
     = sum_{a=1}^k sum_{m<=X,P(m)<=Y,Omega(m)=k−a}
         m^beta sum_{p<=min(Y,(X/m)^{1/a})} p^{a beta} log p.

This counts each log p exactly v_p(n) times, even for p|m. For a=1 the inner sum is <<e X/m because p^beta<=e. For a>=2 put t=(X/m)^{1/a}; if t<2 the sum vanishes. Otherwise theta(t)<<t gives a bound <<t^{1+a beta} <= (X/m)2^{1−a(1−beta)}. The sum of these weights times z^a is bounded uniformly in beta, since z 2^{beta−1}<=q_*<1. Applying (1) yields T_k<< X z^{-k}(log Y)^z/sqrt(log log Y). Sum geometrically for k>=K>=1, and divide on the dyadic shell X/2<n<=X by the lower bound n^beta log n >> X^beta log(2X) for n>=2. Summing shells gives

    #{m<=M:P(m)<=Y,Omega(m)>=K}
      << z^{-K} M^{1−beta}(log Y)^z /
           [log(2M) sqrt(log log Y)]                          (2)

uniformly M>=2. Indeed for shells X>=sqrt M the log denominator is comparable to log(2M); the remaining geometric sum is O(M^{(1−beta)/2}), which is O(M^{1−beta}/log(2M)) uniformly beta<=1/4. There is no n=1 term when K>=1.

We will also need the smooth bound without a log loss:

    Psi(x,Y) << x exp(−L/log Y).                              (3)

For this define the multiplicative f(n)=prod_{p<=Y}p^{beta v_p(n)}. Its nonnegative convolution f=1*g has g(p^a)=(p^beta−1)p^{(a−1)beta} at p<=Y, zero otherwise. Thus sum_{n<=X} f(n) <= X prod_{p<=Y}(1+(p^beta−1)/(p−p^beta))<<X, since p−p^beta>>p and sum (p^beta−1)/p=O(1). On smooth n, f(n)=n^beta. Dyadic shells, including n=1 separately, give Psi(x,Y)<<x^{1−beta}, proving (3).

### 2. Dyadic largest-prime-factor split

Discard p=P(n)<=Y=exp(sqrt L) using (3). For p in [Q,2Q), Q=2^j>=Y/2, write n=mp, m<=M=x/Q, P(m)<=2Q. Split on tau(m)<=eta log Q/(2 log 2). In the low-tau case there are at most 2^{tau(m)}<=Q^{eta/2} possible subset sums, at most (2Q)^{1−eta} offsets, and O(L/log Q) prime factors >=Q per positive candidate (m²+r<=2x²). The pair count per interval is therefore << x Q^{-eta/2} L/log Q, negligible summed over all intervals uniformly for eta>=L^{-rho} because rho<1/2.

In the high-tau case tau(m)<=2^Omega(m) implies Omega(m)>=K=ceil(log_2(eta log Q/(2 log 2))), positive for large x. Then z^{-K}<<eta^{-alpha}(log Q)^{-alpha}. If Q<=sqrt x, use (2) with Y'=2Q, M>=Q. Since log M>=L/2, M^{1−beta}<=M exp(−cL/log Q), and log(2M)>=log Q. Multiply the resulting count of m by <<Q/log Q primes in the interval. This bounds the number of n by

    << x eta^{-alpha} (log Q)^{-1−d}
          exp(−cL/log Q)/sqrt(log log Q).                    (4)

If Q>sqrt x, use Y'=M instead, since all m<=M are M-smooth. Bounded M cannot satisfy the high-tau condition for sufficiently large x uniformly in eta. For unbounded M>=Y0, M^{1−beta}=M/e, and (log M)^{z−1}/sqrt(log log M) is bounded by a constant times (log Q)^{z−1}/sqrt(log log Q), by eventual monotonicity and M<=Q. The exponential in (4) is bounded below by a positive constant here. Thus (4) also holds for Q>sqrt x.

Finally log log Q >= (1/2)log L−O(1). Grouping j in dyadic fractions of L shows sum_{1<=j<=L/log 2} j^{-1−d} exp(−c'L/j) << L^{-d}: the group with j of order L/2^i contributes << L^{-d}2^{di}exp(−c''2^i), a convergent sum. Sum (4) to obtain the relative-window claim.

For an absolute R, take Y=max(exp(sqrt L),R²) and discard p<=Y by (3). For Q>=Y/2 we have R<=sqrt(2Q); replace the low-tau threshold by log Q/(4 log 2). The low-tau count is <<x Q^{-1/4}L/log Q and the high-tau calculation is identical with the constant eta factor removed. This proves the general absolute-window bound. For R<=exp(L^gamma), gamma<1 fixed, the smooth remainder in (3) is smaller than the endpoint estimate. This completes the proof.

## Status

One independent mathematical ACCEPT for exact A56 candidate. The endpoint extension is new work by Agent 23 and needs independent review. The result remains a candidate; do not increment the solved-original count until the second nonauthor review and source/priority gates clear.