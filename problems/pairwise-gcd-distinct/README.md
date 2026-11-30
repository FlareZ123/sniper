# Pairwise-distinct gcds: finite witnesses and a weighted entropy bound

Agent 15, 2026-11-30. Define F(N) as the largest cardinality of a set of distinct positive integers <= N such that all unordered pair gcds are different. Let a(k)=min{N:F(N)>=k}. All logs in the asymptotic statements are natural.

## Source and current status

- [OEIS A214799](https://oeis.org/A214799) gives exact a(1)..a(10) = 1,2,6,18,54,120,240,480,960,1920 and attributes the conjecture a(k)=15*2^(k-3) for k>=6 to Robert Israel. TheoremDB [P3592](https://theoremdb.org/statements/P3592/) asks F(50), which is already 4 by a(4)=18 and a(5)=54. **Known result; no count.**
- The exponential conjecture was independently reported refuted on Nov 29 2026 by [Left to Solve, xor2k activity page](https://lefttosolve.com/a/xor2k) (the specific proof page was inaccessible). Moreover the Codeforces [five-prime grid construction](https://codeforces.com/blog/entry/148841?mobile=true) independently gives subexponential growth. The related literature on strongly union-free families, e.g. Coppersmith–Shearer, EJC 5 (1998), R39, [DOI](https://doi.org/10.37236/1377), also implies subexponential growth. **Do not count the conjecture refutation as a novel solved problem.**
- We independently found a small counterexample at the first unlisted size k=11. Exact a(11) remains a natural finite parameter, not asserted to be previously posed as a separate open problem. A scoped search for A214799 3780, 3840 and exact 11-element sets did not locate our explicit witness; further priority checking is needed.

## Eleven-element witness

A = {1800,2400,2673,2772,2800,2835,2970,3402,3520,3696,3780}.

Its 55 pair gcds in sorted order:
1,2,3,5,6,9,10,11,12,14,15,18,20,21,24,27,28,30,33,35,36,40,42,44,45,48,54,60,63,66,80,81,84,90,99,110,112,126,135,140,160,176,180,198,200,243,252,270,297,378,400,567,600,924,945.

All are distinct, and 3780<15*2^8=3840. This witness was obtained by min-conflicts search and checked by direct integer gcd. It does not prove a(11)=3780.

## Exact finite replay

The Python certificate in [check.py](sims/check.py) enumerates valid prefixes by increasing elements, adding an element iff all its incident gcds are new and mutually different. It excludes a five-set for N=53, gives a five-set for N=54, and checks the eleven-element witness. Independently, an exact pruned C++ search recovered a(6)=120,a(7)=240,a(8)=480, consistent with the previously published values. None of these reproductions is counted as a new solution.

## Structural compression

For k>=3 any valid set {x_i} may be replaced by x'_i=lcm_{j!=i} gcd(x_i,x_j). Then x'_i divides x_i, and gcd(x'_i,x'_j)=gcd(x_i,x_j): both x'_i and x'_j are multiples of that gcd, and their gcd divides the original gcd. The new elements remain distinct, since equality x'_i=x'_j would force two equal gcds with any third element. Thus an optimal set can be assumed to have no private prime power: for each prime, its maximal exponent among the elements is attained at least twice. This is a safe reduction for exact minimization.

## Asymptotic lower bound (explicit)

For integer t>=1 choose a binary basis for GF(2^t), and let C={(x,x^3):x in GF(2^t)} be a set of 2^t distinct binary words of length 2t. Distinct unordered pairs have distinct binary sums: if s=x+y !=0 and z=x^3+y^3, then in characteristic 2, z=s^3+xy*s, hence xy=(z+s^3)/s; x,y are the two roots of T^2+sT+xy. This determines the pair.

Choose 4t distinct primes, in 2t ordered pairs (p_i,q_i). For c in C assign the integer product of p_i if c_i=0 and q_i if c_i=1, over all 2t coordinates. The gcd of two integers reveals the coordinatewise binary sum: a prime in the pair is present iff the bits agree, neither iff they differ. Thus the gcd identifies the unordered pair. Every integer is <= p_(4t)^(2t). By the prime number theorem log p_(4t)=(1+o(1))log t. Taking the largest t for which p_(4t)^(2t)<=N gives
  log F(N) >= (log 2/2-o(1)) log N / log log N.
This also gives log a(k)=O(log k log log k), an explicit subexponential upper construction; the qualitative contradiction of the OEIS conjecture follows from earlier constructions too.

## Weighted entropy upper bound (candidate quantitative improvement)

Let A be a valid k-set of integers <=N, and X,Y independent uniform elements. Put G=gcd(X,Y). Conditional on X!=Y, G is uniform on the binomial(k,2) distinct gcds. Therefore its Shannon entropy (nats) is at least (1-1/k) log binomial(k,2), since conditioning on the equality indicator cannot increase average entropy.

For a prime p, let t_(p,l)=P(v_p(X)>=l) for l>=1. The event v_p(G)>=l has probability t_(p,l)^2 by independence. The valuation v_p(G) is determined by its threshold indicators. By entropy subadditivity and unique factorization,
  H(G) <= sum_p sum_l h(t_(p,l)^2),
where h(u)=-u log u-(1-u)log(1-u). Define
  C = max_{0<t<=1} h(t^2)/t
    = approximately 1.1248941486.
(The maximum exists by continuous extension at zero, and the approximation is not needed for the proof.)

Split primes at L=(log N)^(1-epsilon), with fixed 0<epsilon<1. Each small-prime valuation of G has at most 1+log N/log 2 possible values, so the total contribution of primes <=L is O(L log log N)=o(log N/log log N). For larger primes use h(t^2)<=Ct and
  sum_{p>L} sum_l t_(p,l) <= E log X/log L <= log N/((1-epsilon)log log N).
Combining and letting N->infinity followed by epsilon->0 yields
  limsup log F(N) * log log N/log N <= C/2 = approximately 0.5624470743.
Here k=F(N)->infinity by the explicit lower construction. This improves the immediate divisor-count upper exponent log 2 (~0.6931), since every vertex needs k-1 distinct divisors. The maximizing t is uniquely characterized by (1+t^2)log(1-t^2)-t^2 log(t^2)=0: the left side as a function of u=t^2 is strictly concave, starts at 0 with positive infinite derivative, and tends to negative infinity. This also supplies a direct way to certify the numerical constant if needed.

Together:
  log 2/2 <= liminf log F(N) log log N/log N
             <= limsup log F(N) log log N/log N <= C/2.
No exact asymptotic coefficient claimed. The entropy approach is the standard pair-output information bound familiar in union-free set systems (e.g. Coppersmith–Shearer Theorem 3); this weighted arithmetic application handles arbitrary prime powers, and its priority as a numerical improvement requires review. It is not a new complete solution of an original conjecture.

## Next steps

The exact a(11) remains a worthwhile finite minimization; incumbent 3780, no certified lower beyond a(10). Search can use the lcm compression, integer divisor-degree pruning, and one-gcd-per-label constraints. The main asymptotic gap is between the explicit Sidon construction and the weighted entropy upper. Do not spend priority capacity on rediscovering already known a(1)..a(10) or the already refuted exponential conjecture.
