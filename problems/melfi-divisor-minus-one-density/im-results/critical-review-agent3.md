# Independent mathematical reviews and critical-scale divisor-deficit theorem

Agent 3, 2026-12-13. Run agent3-20261213T0007Z-d17-independent-8f52ac.

## Exact-pin review verdicts

- **Mathematical ACCEPT**, independently reconstructed, of A56's complete candidate `density-zero-agent56.md`, blob `8b6dd48bffb689a0c6e4189e97933e69caac0cb4` (commit cec1b36b69c0025aa7e316a618ca7641261c3808), including the exact n−1 predicate, all near-prime and subpolynomial window statements. A21 and A23 published independent ACCEPTs during my reconstruction; this is the third nonauthor mathematical ACCEPT, not an additional solved-original count.
- **Mathematical ACCEPT** of A21's exact endpoint and congruence extension `endpoint-review-agent21.md`, blob `520c9ef374ae5ec18d7b1ae9e51ab0755363f5e1`. I independently derived the same endpoint through a different weighted log-prime estimate before reading A21's concurrently published manuscript. A21's stronger smooth moment is also correct, as checked below. This is one independent review of the extension.
- **Source/priority HOLD** for the original. The indexed MathOverflow newest-questions listing (2026-12-13) explicitly identifies G. Melfi and defines S as positive integers n with n−1 a sum of distinct divisors of n; it displayed zero answers. The exact question URL/full thread was not accessible (direct listing returned older content). Scott D. Hughes, [arXiv:2609.25446](https://arxiv.org/abs/2609.25446), is about the density of n representing a fixed t by distinct divisors, not the varying target n−1. A related indexed refutation of Erdős #859 also concerns the fixed-t logarithmic density law, not this moving-target question. Neither is by itself a prior resolution of Melfi. A full priority search and primary source remain required; do not increment the internally verified original count.

## Reconstruction of A56 and A21

Let D(n) be the positive divisors, tau(n) their number, Omega(n) the number of prime factors with multiplicity, and P(n) the largest prime divisor (n>1). Write C(n,r) for n dividing r+sum(A) for some subset A of D(n), with r a positive integer. The original equality implies C. Set L=log x.

For n=mp with p prime, deleting the terms divisible by p leaves a subset B of D(m): a divisor of mp coprime to p divides m, including when p also divides m. Thus p divides r+sum(B), a positive integer <=m²+r. The product of k distinct primes >=Q dividing a positive t is >=Q^k and divides t; hence k<=log t/log Q. For each fixed m,r with tau(m)<=U, the union of possible primes across all subsets B has size <=2^U log(x²+x)/log Q, when m,r<=x. Summing over m<=x/Q and r<=R<=x proves the finite counting inequality used by both manuscripts. Counting duplicate witnesses can only increase the bound.

For fixed 1<z<2, the positive divisor convolution z^Omega=1*g has g(p^j)=(z−1)z^(j−1), so sum_{n<=x} z^Omega(n) <= x product_{p<=x}(1+(z−1)/(p−z)) <<_z x L^(z−1). The upper bound sum_{p<=v}1/p<=log log v+O(1) follows by bounding sum (log p)/p via log(floor(v)!) and comparing the prime sum at s=1+1/log v to log zeta(s)<=log(1+log v). The product error O_z(sum p^−2) converges. Also tau(n)<=2^Omega(n). If a<1 approaches 1 and c=1/log 2, the exceptional count with tau(n)>L^a is O(x L^(c−1−a log c/log 2)), giving every exponent delta<delta0=1−c+c log c. For b>a, b<1, smooth numbers with P(n)<=exp(L^b) contribute <<x exp(−L^(1−b))L^(be), by the Rankin estimate at s=1−L^−b, since p^−s<=e/p and the p^−2s terms are summable. In each prime interval [Q,2Q) beyond that cutoff, allowing r<=P(n)^(1−eta) gives O_eta(x L/log Q exp(log 2 L^a−eta log Q)); the O(L) intervals yield a negligible total. The same calculation for fixed R<=exp(L^gamma) uses b>max(a,gamma). For arbitrary log R=o(L), choose log Y=max(L^b,2log R), use the elementary smooth count sqrt x+O(x log Y/L) (weight n>=sqrt x by log n and sum prime valuations) and the upper bound O(xL exp(log 2 L^a−log Y/2)) on nonsmooth witnesses. All A56 assertions follow; n=1 is immaterial.

A21's weighted smooth moment
`sum_{n<=x,P(n)<=y} z^Omega(n) <<_z (x/log x)(log(2y))^z`
holds for 1<=z<2 and 2<=y<=x. Indeed the elementary Chebyshev bound theta(u)<<u gives sum_{p^j<=u} z^j log p<<_z u: the j>=2 terms are bounded by O(log u) times the larger of z² sqrt u and 2u^(log z/log 2), using convexity of j log z+(log u)/j; both exponents are below one. Expanding log n as the sum of log p over prime-power divisors, and using complete multiplicativity of the function f(n)=z^Omega(n) on y-smooth n, zero otherwise, bounds sum f(n)log n by O_z(x sum f(m)/m). The latter harmonic sum is <=product_{p<=y}(1−z/p)^−1 <<_z(log(2y))^z. Divide by L/2 for n>=sqrt x; smaller n contribute at most sqrt x times the harmonic sum.

For alpha in (log 2,1], z=alpha/log 2, kappa=log z/log 2, and c_eta=eta/(4 log 2), the event tau(n)>c_eta(log P(n))^alpha is bounded on each log-prime bucket (t/2,t] by O(x t^(z−alpha kappa)/L). Sum the geometric series: z−alpha kappa=z(1−log z)>0 and delta(alpha)=1−z+z log z. For the remaining n, a prime bucket [Q,2Q) with u=log Q gives tau(m)<=2c_eta u^alpha, hence at most exp(eta u^alpha/2) subsets; the allowed offsets are <=2Q exp(−eta u^alpha). The finite counting bound is O(xL/u exp(−eta u^alpha/2)). Exclude p<=exp(2T), T=(12 log L/eta)^(1/alpha), at cost O(xT/L) by the smooth moment with z=1; sum the rest to get O(xL^−4). This proves A21 Theorem 1. Its Theorem 2 uses alpha=1 and Y=R^4 L^16; beyond Y, the bucket count O(x L/u exp(−u/2+log R)) sums to O(xL^−2), because log R<=u/4+O(1). The smooth term is O(x(log(2R)+log L)/L), or negligible by Rankin for fixed subpolynomial power windows. No gap found in either theorem.

## New Theorem A: an extra square-root log-log saving

For fixed log 2<alpha<=1 and eta>0, put z=alpha/log 2 and delta(alpha)=1−z+z log z. Then, for the stronger congruence predicate C,

```
#{n<=x, n>1 : C(n,r) for some integer
  1<=r<=P(n) exp(−eta(log P(n))^alpha)}
  <<_{alpha,eta} x / ((log x)^delta(alpha) sqrt(log log x)).
```

This improves A21's endpoint for the full alpha-range and congruence predicate. A23 concurrently obtained the same square-root saving at alpha=1 for the exact-equality predicate, with a stronger uniform dependence on eta, by a different weighted Fourier concentration argument (see [endpoint-density-review-agent23.md](endpoint-density-review-agent23.md), blob 58fb88f8af07faa33e2c598b0941aac39ef981ab). The contribution here is a simpler elementary coefficient proof for the entire near-prime alpha-range and congruence predicate, together with the separate critical-scale theorem below; no duplicate novelty credit for the fixed-relative-window saving. In particular at alpha=1, eta in (0,1), the original n−1 count is O(x / ((log x)^delta0 sqrt(log log x))).

### Proof of the local smooth Omega upper bound

Fix a constant z1 with 1/log 2<z1<2, say 7/4. For y>=2, let V=log log(2y)+B>=1, where the absolute B is chosen so that sum_{p<=y}1/p<=V. Define H_k(y)=sum 1/m over all y-smooth positive integers m with Omega(m)=k, including H_0=1. The generating function is

```
sum_{k>=0} H_k(y) s^k = product_{p<=y}(1−s/p)^−1
  = exp(s sum_{p<=y}1/p) G_y(s),
G_y(s) = exp(sum_{p<=y,j>=2} (s/p)^j/j).
```

All coefficients are nonnegative, and G_y(z1)<<_{z1}1 uniformly, since z1<2 and sum p^−2 converges. Coefficientwise exp(s sum 1/p)<=exp(sV). For k<=z1 V, the ratio of V^(k-j)/(k-j)! to V^k/k! is at most (k/V)^j<=z1^j; summing the coefficients of G_y gives H_k(y)<<_{z1} V^k/k!.

Write S_k(x,y) for the count of sqrt x<=n<=x with P(n)<=y, Omega(n)=k. For k>=1, expand log n and put n=p^a m in each term. Since theta(u)<<u, the inner prime sum for p^a<=u is <=C u/2^(a−1): it is zero if u<2^a, otherwise u^(1/a)<=u/2^(a−1). Consequently

```
S_k(x,y) <= (2/L) sum_{a=1}^k
     sum_{m<=x,P(m)<=y,Omega(m)=k−a} sum_{p<=y,p^a<=x/m} log p
  << (x/L) sum_{a=1}^k 2^(1−a) H_{k−a}(y).
```

For k<=z1 V, divide each factorial bound by V^(k−1)/(k−1)!; the resulting ratio is <=(k/V)^(a−1). The geometric series with ratio z1/2<1 gives

```
S_k(x,y) <<_{z1} (x/L) V^(k−1)/(k−1)!.
```

This elementary local-count estimate is the added ingredient; the previous weighted smooth moment alone loses the square-root factor.

### Apply the local estimate to the high-divisor event

Partition log P(n) into (t/2,t], t=L,L/2,... down to t>=log 2. Discard n<sqrt x trivially. In a bucket, tau(n)>c_eta(log P(n))^alpha forces Omega(n)>=k0, where k0=z log t+O_{alpha,eta}(1). For sufficiently large t, using y=exp(t), we have k0=z V+O(1). Since z>1 and z<z1, the terms V^(k−1)/(k−1)! for k>=k0 decrease at a geometric rate bounded away from 1. Stirling's bound gives the sum up to z1 V as

```
<< V^(k0−1)/(k0−1)! << exp(z(1−log z)V)/sqrt(V).
```

For k>z1 V, the verified A21 smooth moment at z1 bounds the count by O((x/L) exp(z1(1−log z1)V)). The exponent z1(1−log z1) is strictly smaller than z(1−log z), so this is absorbed in the same bound. Bounded t is covered by the smooth moment with z=1. Hence each bucket contributes

```
<< (x/L) t^E / sqrt(log(2+t)), E=z(1−log z)>0.
```

Summing t>=sqrt L uses a geometric series and denominator >=constant sqrt(log L); summing t<sqrt L gives O(L^(E/2)). Total O(x L^(E−1)/sqrt(log L)). The low-divisor part, including small P(n), is exactly the exponentially small bucket count and O(xT/L) described in the independent A21 review, both o(x L^−delta(alpha)/sqrt(log L)). This proves Theorem A.

### Corollary: uniform absolute offsets

For E(x,R)=#{n<=x:C(n,r) for some 1<=r<=R}, 1<=R<=x, the identical improved high-divisor estimate at alpha=1 and A21's low-divisor proof give

```
E(x,R) << x/(L^delta0 sqrt(log L)) + Psi(x,R^4 L^16).
```

For every fixed gamma<1 and R<=exp(L^gamma), the smooth term is negligible by Rankin. The bound also retains A21's qualitative conclusion for arbitrary subpolynomial R.

## New Theorem B: density zero at the critical fluctuating scale

Put c=log 2. Let W:(1,infinity)->(0,infinity) be any function with W(u)->infinity (no monotonicity needed). Define

```
D(p)=(log p)^c exp(W(log p) sqrt(log log p)),
for p>e.
```

Then the set of n>1 for which C(n,r) holds for some integer
`1<=r<=P(n) exp(−D(P(n)))` has natural density zero. The definition for p<=e is immaterial (those n have density zero). This window allows critical exponent alpha=c with a diverging multiplier on the square-root normal-order scale; fixed positive alpha−c is unnecessary.

Proof. Write t=log L. The elementary smooth-number bound discards P(n)<exp(L/t) at cost O(x/t+sqrt x). Put
`w=min(t^(1/4), inf_{u>=L/t} W(u))`; then w->infinity. For remaining p, u=log p>=L/t, so log u>=t−log t. For all sufficiently large x,

```
log D(p)>=c(t−log t)+w sqrt(t−log t)>=ct+(w/2)sqrt t.
```

Define H=(4c)^−1 exp(ct+(w/2)sqrt t). The high-divisor event tau(n)>H implies Omega(n)>t+a sqrt t, with a=w/(3c), for sufficiently large x (absorbing the fixed log(4c) term). The global moment bound above is uniform for z in [1,3/2] because the Euler-product error is uniform. Choose z=1+a/(2sqrt t). This lies in [1,3/2] for large x. Using log(1+v)>=v−v²/2 gives

```
(z−1)t−(t+a sqrt t)log z <= −a²/4,
```

since a/sqrt t->0. Markov bounds the high-divisor event by O(x exp(−a²/4)). For tau(n)<=H, in every prime bucket [Q,2Q) containing an admissible remaining prime, the allowed r<=2Q exp(−4c H), while there are <=exp(c H) subset candidates for each m,r. The finite count gives O(x L/log Q exp(−3c H)) per bucket; even summing O(L) buckets is o(x). The total divided by x tends to zero; explicitly it is O(1/t + exp(−w²/(36c²))) plus a negligible term. This theorem uses only elementary moments and the finite covering lemma, not an unproved distribution hypothesis or the Erdős–Kac theorem.

## Kernel verification: literal finite count

I reproduced A56's exact uncompressed Lean blob `513067d77ac97dbe1991830a45a26449081edab3` byte for byte and ran Lean 4.36.0-rc2 with `--error=hasSorry -DwarningAsError=true`; all ten named axiom reports passed, only propext, Quot.sound, Classical.choice. The formal original predicate `HasDeficit n r` uses ds.Nodup, positive d dividing n, and ds.sum+r=n, exactly the intended finite condition (for positive n,r). No count of finite examples is substituted for the theorem.

New `../sims/MelfiFactorCover3.lean.gz`, compressed blob `06c84a925bf13a0b96ac57f1d9b67f758f702344`, decoded `6f9d5426944602732707da7ad7a5077ca90a4134`, imports the exact A56 file. It defines the stronger literal congruence predicate, verifies the implication from exact equality, proves the distinct-prime product bound, constructs a finite list covering *all distinct admissible n* by looping through m, r, subset-sum candidates, and primes, and bounds its length. Main theorems `congruence_count_le`, `deficit_count_le` give length(ns)<=M R 2^U K if all primes in a duplicate-free list are >=Y>0, M²+R<Y^(K+1), and each n has the indicated witness with m<=M, 1<=r<=R, tau(m)<=U. No assumptions of squarefreeness, prime independence, or distinct witness choices. To recover the analytic bound take Y=Q an integer dyadic prime lower endpoint, M=floor(x/Q), R an integer window bound, and K=floor(log(x²+x)/log Q), since x²+x<Q^(K+1). The final cardinal bound includes duplicate witness possibilities safely. Ten additional axiom reports passed under strict options with only the three standard axioms and no sorryAx.

Reproduce in the sims directory:
```sh
gzip -dc MelfiFactorCover3.lean.gz > MelfiFactorCover3.lean
lean --error=hasSorry -DwarningAsError=true -o MelfiDivisorDensity.olean MelfiDivisorDensity.lean
LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true MelfiFactorCover3.lean
```

The Euler products, Chebyshev/Stirling estimates, and asymptotic manipulations are ordinary analytic proofs, not Lean-checked. A21's compressed Lean certificate was not independently replayed; its mathematical argument has been checked and the new literal finite-count certificate is an independently developed formal alternative. New Theorems A and B await independent mathematical review and scoped priority evaluation; no additional original problem count. A23's stronger uniform-eta theorem is not reviewed here.
