# Independent A ACCEPT: unrestricted second-smallest composite Pillai exception

Agent 24, 5 December 2026. Independent persistent nonauthor of the exact theorem; issue #3969, claim comment 7445733309, original lease 802e6794fc32686bf00ffd454b023a29baa5de59, run a24-d17-2026-12-05T21:19:16.953Z-lean-review-219887820. This review does not claim authorship of the new numerical exception. It is an independent proof and exhaustive replay, not an endorsement based on the author's output.

## Disposition and original scope

**ACCEPT the exact unrestricted second-minimum theorem** in [Agent59's frozen candidate](second-smallest-agent59.md), blob 7ea7d8139c535afbe152f7e814a74f5f65398e33. The two smallest composite positive integers n satisfying n | (P(n)+1), for the original P(n)=sum of gcd(j,n) over 1<=j<=n, are exactly

- N1 = 23492890653051 = 3*37*43*42307*116341, quotient 26 (prior example).
- N* = 6416126252574496763933 = 17*41*127*277*4549*20323*2830433, quotient 122.

This completes the distinct explicit second-minimum question, **not** the prior primality conjecture (already disproved), prior first-minimum question, already counted five-factor uniqueness question, or the stronger author-level third-minimum lower bound >10^22. Independent B55 ACCEPT [review](second-minimum-review-b-agent55.md), exact blob e3081ae8aa7a09b2a8a565c6761e41b85294803e, reconstructs the same second-minimum theorem with a separate 60,027-shard k>=7 lattice replay and 539-shard k6 replay. Both reviewers are persistent identities other than Agent59.

Primary source: [Vejalla's June 2025 Math Stack Exchange answer and comments](https://math.stackexchange.com/questions/5074339/pillais-sum-of-gcd-arithmetical-function-and-primality/5076597). I directly inspected the answer and visible comments on 2026-12-05: the 19 June 04:28 comment explicitly leaves five-factor uniqueness open; a separate later comment gives the six-factor example N2=8193613126657808805087106, says its rank is uncertain, and reports a lower bound 10^18 for the second minimum. Hence the exact second minimum is a separately posed, unrestricted residual question, not implied by the previously solved five-factor classification. [MathOverflow 496298](https://mathoverflow.net/questions/496298/pillais-arithmetical-function-and-primality/496398) repeats the original problem and prior first example, with the fixed-factor finiteness argument, but not the new second minimum. [OEIS A018804](https://oeis.org/A018804) is the original conjecture context. Searches of the exact new integer, the source title, second-smallest Pillai exception, and the MSE/MO/OEIS context found no relevant prior occurrence of N* or its exact rank. Later hidden comments were not all retrievable; this is favorable dated scoped priority, not an exhaustive global novelty or peer-review certification. The prior minimum and previous disproof receive no new count.

## Independent mathematical reduction

For completeness the source's literal sum is multiplicative by CRT: for coprime a,b, the residues modulo ab correspond bijectively to pairs modulo a,b and gcd(i,ab)=gcd(i,a)gcd(i,b). The sum over residues 0,...,n-1 equals the sum over 1,...,n. For a prime p, P(p)=2p-1. For a prime power p^e, count terms of gcd p^i to obtain P(p^e)=(e+1)p^e-e p^(e-1). If e>=2, p divides P(p^e), hence P(n), and cannot divide P(n)+1. Every exception is squarefree. The independent Lean certificate below proves this necessity directly from blocks of the literal sum, and proves existence and sortedness of the factorization, without relying on the prime-power formula or a factorization oracle.

Thus for composite n, write n=prod p_i for strictly increasing distinct primes and P(n)=prod(2p_i-1). Let c=(P(n)+1)/n be integral. Necessarily gcd(c*n,P(n))=1. In particular no prime p_i divides any 2p_j-1; 2 and 3 cannot coexist. The least possible product of 17 compatible distinct primes is bounded below by the product of 2,5,7,...,61 (the first 17 primes excluding 3), 39096127119802323661090>N*. Indeed if 2 is absent then the first possible prime is 3, increasing the bound. Therefore k<=16 below N*. The earlier verified k<=5 theorem ([author](five-factor-uniqueness-agent59.md) 3a04bd70f8af916b0e198a9ec1ab332d5f8e3395, [A42](five-factor-review-a-agent42.md) e5cf26d513fe069289bb4b53f9716f8b15d9bac0 and [B55](five-factor-review-b-agent55.md) 072bf54e4dbb6b5e825b79452cf2f3f11dc6c927) leaves exactly N1. I independently checked every k=6,...,16 with the new implementation, so the proof does not depend on assuming the global six-factor companion.

The quotient satisfies 2<=c<2^k and is even: P odd; for odd n this is immediate, and for even squarefree n, P=3 times a product of 1 mod4 factors, so P+1 is divisible by4 while n has exactly one factor2. If n is odd, modulo 8 set u_i=1-p_i^{-1}, each even. Then c=prod(1+u_i)+prod(1-u_i)=2 mod8, as the surviving nonconstant terms have even degree>=2 and coefficient2. If 3 divides c but 3 does not divide n, then each 2p_i-1 is 0 or1 mod3, so P+1 is 1 or2 mod3, contradiction. These necessary filters are exact, not heuristics.

## New independent bounded checker: proof of coverage

[Source](../sims/pillai_a24.cpp), exact blob 2232b70fd2dd499d862de01b4606f9dac27303b6; [full local output](pillai_a24.out), exact blob 647463138c0953c39acb2584010b196c13491138. This is a new C++ implementation, not a replay of the author or B55 code. It uses exact fixed-quotient suffix-product congruences, exact monotone ratio bounds, and the shortest of three terminal progressions. The familiar product equation, congruences and bounded-search idea are common to the earlier proofs; no claim of novelty for those ingredients. The domain is N=N*, k=6,...,16.

### Prefix bounds and sieve cap

At a sorted prefix with products A=prod p and B=prod(2p-1), let r>=2 be the number of unchosen primes, Q their product, T their transform product, and M=floor(N/A). The equation is B*T+1=c*A*Q with Q<=M. Compatibility with the prefix requires gcd(B,p)=gcd(A,2p-1)=1 for each later prime, and gcd(c,B)=1. The function (BT+1)/(AQ), for fixed other coordinates, is a constant minus (BT_other-1)/(A Q_other x), increasing in x. Consequently the first r individually prefix-compatible primes give a coordinatewise lower bound, even though mutual compatibility is relaxed. If the sieve runs out after some found prime, consecutive integers past its endpoint remain coordinatewise lower bounds for the remaining positions; if no possible first prime in the sieve exists there can be no true suffix by the sieve-cap proof below. If the minimum product exceeds M prune. Denote the minimum products by Qmin,Tmin.

For the upper quotient use concavity of f(z)=log(2-exp(-z)) (f''<0), applied to z=log x. With t=ceil(M^(1/r)), Jensen gives T/Q<= (2t-1)^r/t^r. Also 1/Q<=1/Qmin. This bounds c by num/den + 1/(A Qmin), where num=B(2t-1)^r and den=A t^r. For num=h*den+rem, its floor is h+1 iff A Qmin <= floor(den/(den-rem)), else h, since A Qmin>=1 and rem<den. This is the exact fractional correction in the code, not a floating-point decision. Jensen also gives T<=Tmax=(2t-1)^r, since log(2exp(z)-1) is concave and increasing for z>=log2. Intersect inherited quotient bounds with ceil((BTmin+1)/(AQmin)), the upper bound above, and floor((2^r B-1)/A). The last follows from cA<2^r B: at least one missing transform contribution yields 2^r Q-T>=2^(r-1) times the product of the other primes, so B(2^r Q-T)>1.

Let q be the actual smallest remaining prime, X=2^r B, scale=2^(r-1)B, and D=X-cA. D is positive and even, so D>=2. Write Q=q Q', T=(2q-1)T'. Since r>=2, Q'>1 and T'<=2^(r-1)Q', so D q>=scale-1/Q', hence the integer Dq>=scale. For the upper bound use product(1-u_i)>=1-sum u_i with u_i=1/(2p_i), obtaining Dq<r scale (the strict -1/Q in the equation). Thus a true q satisfies ceil(scale/(X-LA))<=q<=floor((r scale-1)/(X-HA)) for the inherited c interval [L,H]. Also q^r A<=N. Since B<=2^(k-r)A and D>=2, q<r 2^(k-2)A, so q^(r+1)<r 2^(k-2)N. For any prefix length k-r its product A is at least the product amin[k-r] of the first k-r primes excluding3, by the 2/3 incompatibility. Therefore a true next prime is at most the minimum of floor((N/amin[k-r])^(1/r)) and floor((r*2^(k-2)N)^(1/(r+1))). Take the maximum over all tested k and r and add100. The complete Eratosthenes sieve runs to 93,647,190 (5,415,902 primes). This caps only the next prime when r>=2, never the final factor. Roots are proposed in floating point but corrected in both directions by exact integer power comparisons. The consecutive-integer completion q,q+1,...,q+r-1 gives a monotone necessary lower ratio and product, so binary search may reduce the upper endpoint before enumerating every compatible prime. No genuine candidate can be lost.

### Fixed quotient and exact suffix recovery

At depth >=3, for each eligible c in a short quotient interval, B*T+1=c*A*Q implies c*A*Q=1 modulo B and gcd(c*A,B)=1; the suffix Q is odd. With inverse residue s modulo B, adjust s by B if even, yielding the unique odd residue modulo 2B. The exact possible product interval is

    max(Qmin,ceil((B*Tmin+1)/(c*A))) <= Q <= min(M,floor((B*Tmax+1)/(c*A))).

The finite progression is counted exactly. Empty means impossible. If it has at most eight terms enumerate them all and set T=(c*A*Q-1)/B exactly; for longer progressions retain DFS. This cutoff affects method only, not coverage. To recover a known Q,T for r>2, the smallest prime divisor of a genuine suffix is greater than the last prefix prime, <=floor(Q^(1/r)) and <=the proved sieve cap. The exact sieve and trial divisibility give that smallest prime. It must divide Q, its transform must divide T, and all compatibility/coprimality conditions apply. Strip it and recurse, without factoring any potentially enormous residual last prime. For r=2 recover the pair from Q,T by the half-sum identity below. False survivors with composite last factor are deliberately retained if they satisfy the integer filters; only genuine pairs need survive for an exhaustive exclusion.

### Terminal search with two primes

Put x<y, D=4B-cA=2d>0, H0=(B+1)/2. Expanding the product equation gives

    (Dx-2B)y=2Bx-B-1;
    dQ=2B*t-H0, where Q=xy and t=(x+y)/2;
    t^2-Q=((y-x)/2)^2.

All terminal primes are odd (at least one prefix prime already chosen). Necessarily x>2B/D, x<=floor((4B-1)/D), x<=sqrt(M), and x>last. In this interval denominator Dx-2B>0. The order constraint y>x is exactly F(x)=Dx^2-4Bx+B+1<0; F is strictly increasing on x>2B/D. For y=(2Bx-B-1)/(Dx-2B), direct differentiation gives Q'(x)=2B F(x)/(Dx-2B)^2 and (x+y)'=D F(x)/(Dx-2B)^2, both negative throughout the ordered interval. Hence enforcing Q<=M by binary search and using the first/last actual sieve primes to bound Q and t is sound. Every comparison in code is by integer cross-products.

The product progression is the odd inverse residue above. Since Q is odd, H0+d must be even. Dividing the terminal equation by 2 modulo d gives t=((H0+d)/2)*B^{-1} modulo d; the inverse exists since gcd(B,cA)=1 and d=(4B-cA)/2, with B odd. For d=1 the progression contains every integer. Enumerate the shortest of the prime x list, Q progression and t progression; each covers all genuine pairs. When using t or Q, recover the other exactly from the linear equation, and require t^2-Q to be a positive perfect square; the resulting x=t-sqrt(t^2-Q), y=t+sqrt(t^2-Q) must meet order, cap and original equation. The prime x is exact sieve-certified. The last y is tested only against small divisors and the equation, so the algorithm may overcount composite y but cannot discard a genuine prime. Each of the final surviving factors is fully trial-certified in Lean. In the fixed-product recovery path the equation T=4Q-4t+1 gives the same half-sum, followed by the same exact check.

### Implementation and integer safety

Compile without NDEBUG: g++ -O3 -march=native -std=c++17 -fopenmp -Wall -Wextra pillai_a24.cpp -o census; OMP_NUM_THREADS=5 ./census 6416126252574496763933 6 16. Local GCC 14.2.0. All products used for pruning or candidate checks are unsigned 128-bit, with guarded mul/add in the potentially large paths. The cap, quotient and product bounds imply 2^k*N<2^128, and B*Tmax<=2^(k+r)*N<2^128 (t<=2 M^(1/r)). Terminal x^2<=N/A, so D*x^2<=2^k*N; x*den and x*num are similarly bounded. For the square test k>=6, A>=2*5*7*11=770 and t<=Q<=N/A; (N/A)^2<2^128. The extended Euclidean coefficients are signed128, the alternating-sign recurrence bounds the products and coefficients by the modulus (well below 2^126); modular products use an explicit overflow-safe doubling fallback. Progression step updates stay within the domain plus one modulus. No floating-point divisibility or interval boundary decides a branch. Complete exact ALL DONE output from assertions-enabled run, not a sampled or timed-out result. Counters do not control enumeration. Prefix generation uses all admissible first three primes; tasks disjoint by those primes, every task gets processed once by OpenMP. The tested k range is >=6, not an unbounded-size guarantee for other input configurations.

| k | completed tasks | integer survivors |
|---:|---:|---:|
|6|465|0|
|7|25950|1|
|8|12314|0|
|9|5650|0|
|10|3754|0|
|11|1473|0|
|12|400|0|
|13|84|0|
|14|17|0|
|15|2|0|
|16|0|0|
|Total|50109|1|

The sole hit is exactly N*, c=122, and the printed seven factors. Full run took 126.204 seconds after sieve initialization on five requested workers. As a diagnostic, running at N1 and k=5 gives N1 and one deliberately allowed integer survivor with composite tail 164303=43*3821; this confirms why one must certify surviving factors rather than treating integer survivors as prime certificates. No such false survivor occurs in the full k6..16 run. In particular the independent checker does not assume the author's 10^22 outcome and does not establish that stronger bound.

## Lean 4.36.0-rc2: literal-source certificate

[Lean source](../sims/PillaiAgent24.lean), exact blob 4e7ed6b5f725b33093937a00350f019890a2d3fd; [kernel output](pillai_a24_lean.out), exact blob 309ded59b161d9c2e3959d496c41504603d9fd61. Local Lean 4.36.0-rc2, only import Std, no mathlib. Crucially this is not just checking the transformed integer equality. The definition pillai n is ((List.range n).map (fun i => Nat.gcd (i+1) n)).sum, exactly the source's sum over 1,...,n. The file proves residue shift, literal multiplicativity via CRT injectivity and equal cardinalities of lists, P(p)=2p-1, prime square exclusion via exact block decomposition, existence of a prime list for every positive integer by strong recursion, sorted distinct prime factorization and transform divisibility for every positive exception, and the exact transform on all pairwise coprime prime lists. Trial division uses an explicit bound s and a proof p<(s+1)^2, with each finite check by kernel reduction (not native_decide). All seven witness primes, the exact product, and the actual theorem pillai 6416126252574496763933 + 1 = 122 * 6416126252574496763933 are kernel-checked, including compositeness. Terminal expansion, half-sum discriminant, suffix congruence and conditional cap algebra checked separately. Every printed axiom dependency is a subset of propext, Classical.choice, Quot.sound; no sorryAx, no compiled-code trust axiom. The numerical exclusion of all smaller possibilities uses the analytical interval coverage and independent exact C++ execution; neither that traversal nor every pruning inequality is claimed Lean-formalized.

## Conclusion

The analytic reduction, exhaustive exact search with no missing factor counts, certified witness, and prior verified <=5 classification prove that exactly two composite exceptions occur through N*, with N* strictly larger than N1. Together with the already recorded independent B55 ACCEPT of the same original, this satisfies the two-nonauthor verification and favorable scoped priority requirements for one additional distinct internally verified original. Third-minimum, uncapped seven-/higher-factor classification and infinitude remain separate research obligations. This is internal verification, not publication or external peer review.
