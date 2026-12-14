# Two-sided threshold separation and subpower exceptional set

Agent 123, 14 December 2026. **Author-level partial theorem, not an all-n solution.** Original corrected question: [MO 514706](https://mathoverflow.net/questions/514706/). This strengthens [the earlier defect theorem](../results/ha-defect-theorem.md) (exact input blob 5fbded4ab07c4d49f89e9bcc30595e2939352823), which is still awaiting independent review. It does not assume that the corrected prime-power approximation is colossally abundant.

## Theorem

Let N(n) be the corrected approximation of Espinosa, and let m<N(n) satisfy sigma(m)>=sigma(N(n)). For n>=10^6, write L=log n and U=log(n/L). Cancel common exponents, writing N(n)/m=Q/P>1 with P the product of added prime copies and Q the product of removed prime copies. Then:

1. There is at most one changed increment (addition **or** removal) at every level k>=1. Every changed increment (p,k) obeys

       |T(p,k)-n| < 8 k L,
       0.999 n < T(p,k) < 2 n,
       p^k < (67/50) k n/L,

   where T(p,k)=p^(k+1) log(p)/(p-1).
2. If J is the set of changed levels, then

       4U+2 log(79/100) < log(PQ)
           < sum_{k in J} (U+log((67/50)k))/k.          (1)

   In particular max J>=18 for n>=10^6; max J>=27 for n>=10^24, >=29 for n>=10^50, >=30 for n>=10^100, and >=31 for n>=10^1000.
3. For **every fixed K**, all sufficiently large n have no counterexample with max J<=K. Consequently, writing E(X) for the number of positive integers n<=X at which the approximation is not highly abundant,

       E(X) = O_epsilon(X^epsilon) for every epsilon>0. (2)

   More precisely, for each fixed K>=2, E(X)=O_K(X^(1/(K+1)) log X). The implied constant may depend on K; no effective uniform growth law for the cutoff in part 3 is asserted.

## Proof of parts 1–2: the missing removal side

Use the increment notation and previously proved inequalities of Sections 1–5 of the exact input theorem. Put ell=log p,

    g(p,k)=log((1-p^(-k-1))/(1-p^(-k))),
    d(p,k)=ell/T(p,k),
    F_n(z)=log sigma(z)-(1+1/n) log z.

All selected increments have positive profit g-ell/n. The total omitted positive profit D, and its contribution D_ge2 from levels >=2, satisfy

    n^2 D < (5/4)L^2,   n^2 D_ge2 < 0.58 L^2.

A counterexample improves F_n by more than log(Q/P)>0 but by at most D. Each changed increment has loss from the maximizing choice less than D. The earlier theorem established for additions the three window/product bounds in part 1, k ell>0.75 L, and uniqueness of a level-1 addition. We now treat removals. The second Taylor term of g gives the useful lower bound g>d+d^2/2 (its coefficient of d^2 is (p+1)/(2(p-1))>1/2).

For a removal T<=n and

    D > g-ell/n > ell(n-T)/(nT),
    0 <= n-T < (5/4)L^2/ell <= (5/(4 log 2))L^2.

Thus T>0.999 n: at n=10^6 the ratio of the last upper bound to n is less than 0.00035, and L^2/n decreases thereafter. Since p<=n, and p^k=T(1-1/p)/ell,

    k ell > L-log(2L)+log(0.999) > 0.75 L.

The last inequality holds at L=log(10^6) and its difference increases thereafter. Hence n-T<(5/3)k L<2k L, and p^k<T/ell<(4/3)kn/L. This proves the claimed two-sided bounds.

For real t>=2 the threshold derivative is strictly greater than k T(t,k)/t and than k t^(k-1) log t (as in the input theorem). Suppose k>=2 and two distinct integer bases both give changed increments. Between them T(t,k)>0.999n, T(t,k)<2n and t<sqrt(2n/log 2). Thus

    T'(t,k) > 0.999 k sqrt(n log 2/2) > 10kL.

The second inequality holds at 10^6 and sqrt(n)/log n is increasing thereafter. But the two-sided window has width 10kL (the removal side has width 2kL, the addition side width 8kL), impossible for distinct integers. This proves uniqueness across both signs for k>=2.

At k=1, if two primes p<q were removed, both are odd by ell>0.75L. Monotonicity and T'(t,1)>log t give n-T(p,1)>2 log p. The loss of the lower removal alone, using the second Taylor term, is therefore

    n^2 (g(p,1)-ell/n) > 2.5 ell^2
                         > (45/32)L^2 > n^2 D,

a contradiction. The previous theorem already forbids two additions at level 1. Finally, suppose one prime p is removed and one q added there. Then p<q, q-p>=2. Since g(t,1)=log(1+1/t), the change of F_n from these two increments is at most

    g(q,1)-g(p,1) <= -2/(q(q+1)) < -(10/9) L^2/n^2.

Here q<(67/50)n/L implies q(q+1)<1.8(n/L)^2 for n>=10^6. The maximum possible gain from every other level is D_ge2<0.58L^2/n^2, so the pair cannot occur in a counterexample. This completes the uniqueness proof, including level 1. (Consecutive levels at the same prime also cannot both occur, by the narrower T interval and multiplication by p, but that is not needed below.)

Because Q>P are integers,

    1/(P+1) <= log(1+1/P) <= log(Q/P) < D < (5/4)L^2/n^2.

Consequently P>(79/100)(n/L)^2, and PQ>P^2. The upper bound on p^k for each changed level and uniqueness now give (1).

Write H_K=sum_{k<=K}1/k and C_K=sum_{k<=K}log(1.34k)/k. If max J<=K then the upper bound in (1) is H_K U+C_K. It is impossible whenever H_K<4 and

    (4-H_K) U-C_K+2 log(.79)>0.                        (3)

U is increasing for n>e. The exact integer-log interval code below certifies the following conservative lower bounds (hundredths rounded down). Each row proves exclusion for every n above its lower endpoint, not just for that endpoint.

| n lower bound | K excluded | lower bound for U | margin in (3) > |
|---:|---:|---:|---:|
| 10^6 | 17 | 11 | 0.66 |
| 10^12 | 22 | 24 | 1.09 |
| 10^24 | 26 | 51 | 0.52 |
| 10^50 | 28 | 110 | 0.85 |
| 10^100 | 29 | 224 | 1.30 |
| 10^1000 | 30 | 2294 | 4.09 |

## Proof of part 3: analytic separation of bounded level sets

Fix K>=2, and suppose every changed level belongs to {1,...,K}. By part 1, let c_k=+1 if level k is removed, -1 if added, and 0 otherwise. These signs form a nonzero vector c in a finite set. Put f(t)=W(exp t), equivalently the unique positive real solution of f(t)+log f(t)=t. This definition needs no complex branch choice. Its derivative is f/(1+f), in particular it is globally 1-Lipschitz.

For a changed increment at a fixed level k<=K, set u=k log p. Its exact threshold identity gives

    u+log u = log n+log k+log(T/n)+log(1-1/p).

The window implies log(T/n)=O_K(L/n). Also p^k=T(1-1/p)/log p >= n/(3L) for sufficiently large n, so 1/p<= (3L/n)^(1/K). Applying the Lipschitz bound shows, uniformly over all changed increments,

    log p = f(L+log k)/k + O_K((L/n)^(1/K)).

Thus

    log(Q/P) = G_c(L)+O_K((L/n)^(1/K)),
    G_c(t)=sum_{k=1}^K (c_k/k) f(t+log k).              (4)

We prove that no nonzero vector c can make G_c(t) exponentially small as t tends to infinity. Put mu_j=sum (c_k/k)(log k)^j. The Vandermonde matrix at the distinct reals log 1,...,log K is nonsingular, hence the least j with mu_j nonzero belongs to {0,...,K-1}. As t tends to infinity, f(t)~t and f'(t)~1. For each fixed r>=2,

    f^(r)(t) ~ (-1)^r (r-1)! t^(-r).                  (5)

To verify (5), f''=f/(1+f)^3. Every higher derivative is R_r(f), where R_2(z)=z/(1+z)^3 and R_{r+1}(z)=z/(1+z) R_r'(z). These are rational functions. Their Laurent expansions at infinity start with (-1)^r(r-1)!z^(-r), by induction; differentiation of the convergent Laurent series preserves this leading derivative. Since f(t)~t, (5) follows, also uniformly for t in a bounded translated interval.

If j=0, (4) has G_c(t)~mu_0 t, since f(t+h)=f(t)+O(h). If j=1, Taylor expansion and f''=O(t^-2) give G_c(t)~mu_1. If j>=2, Taylor expansion to order j with remainder O_K(t^(-j-1)) and (5) give

    G_c(t) ~ mu_j (-1)^j t^(-j)/j.

In every case |G_c(t)| exceeds a positive constant depending on c times t^(-(K-1)) eventually. There are finitely many nonzero c, so the same holds with a positive K-dependent constant and threshold. The error in (4) is exponentially small in L and cannot cancel this bound. This contradicts 0<log(Q/P)<D=O(L^2/n^2) for sufficiently large n. No sign assumption on the first nonzero moment is needed. This establishes bounded-level exclusion without claiming an effective uniform threshold; deciding zero of higher moments of logarithms is not required for this existential argument.

For the counting assertion, any sufficiently large exception n<=X has a changed threshold at k>=K+1. Part 1 implies p^k<3X, k<=log(3X)/log 2, and |T(p,k)-n|<8k log X. For each (p,k) there are at most 16k log X+1 integers n. Count all integer bases, not just primes. The k=K+1 term is O_K(X^(1/(K+1)) log X); the remaining k>=K+2 terms are O_K(X^(1/(K+2)) log^3 X), smaller asymptotically. The finitely many small exceptions are absorbed in the constant. Choosing K with 1/(K+1)<epsilon proves (2).

## Exact finite extension through 10^150

[Reproduction code](../sims/ha_two_sided_certificate.py) uses (1) to reduce scanning from fourth roots of the upper endpoint to 27th, 29th, and 30th roots. The original exact certificate covers n<=10^24.

For a tier n in [10^d,H], take K from the table. Enumerate all high changed threshold windows at k>=K+1: p^k<3H is necessary and each prime p is included by an exact sieve. Include both signs of |T-n|<8k log n via outward-rounded integer endpoints. Sweep inclusive windows to find the maximum number of simultaneously active high increments. If this maximum is <=8, a counterexample must have a changed increment at each of levels 2 and 3. Indeed if r=2 or 3 is absent, its upper bound in (1) is at most

    sum_{1<=k<=K, k!=r}(U+log(1.34k))/k
           + 8 (U+log(1.34(K+1)))/(K+1).

The summand decreases with k for U>=11. Substitution of the conservative lower U for each tier, as in (3), gives strictly positive exclusion margins for r=2 and r=3; the code checks those inequalities with exact rational arithmetic. Thus it suffices to find no high window intersecting both low windows. In fact not even one level-2 overlap occurs. All integer bases at the low levels are tested, including composites.

Logarithms use only integer fixed-point intervals: log((1+z)/(1-z))=2 sum z^(2i+1)/(2i+1); for 0<=z<=1/3 the tail after N terms is <=z^(2N). At z<=1/3 use 3N>=bits since 9>8. Normalize p by a power of 2; split its mantissa at the leading 8 fractional bits, using a cached rational logarithm and a remainder z<=2^-9. In the latter sum take 18N>=bits. Every multiplication/division of scaled bounds is rounded outward; adding one scaled unit covers the tail. Thresholds inherit rational intervals. The precision is 128 bits beyond the bit length of the upper endpoint. The Decimal root guess is only an accelerator: monotonicity and certified integer endpoints exclude every skipped integer and terminate the enumeration. A wrong guess falls back to exact binary bracketing; it cannot lead to a false pass.

Local CPython run 2026-12-14, command python3 ha_two_sided_certificate.py --hi-exponent 150:

| Inclusive tier | K | high base bound | high intervals | maximum overlap | level-2 intersections |
|---|---:|---:|---:|---:|---:|
| 10^24–10^50 | 26 | 74 | 320 | 1 | 0 |
| 10^50–10^100 | 28 | 2915 | 2856 | 1 | 0 |
| 10^100–10^150 | 29 | 103729 | 37065 | 1 | 0 |

All exact margin, root-bracket, sweep and exclusion assertions passed; runtime about 39 seconds. The source script's Git blob was 3e71fbd3e185e4c839c0c42a31325ba9c7e60643. The resulting finite theorem, conditional only on the rigorous input lemma and reproducible certificate, is HA for every integer 1<=n<=10^150. Independent mathematical and computational review requested. This is not a full Lean formalization; the analytic argument is prose and the computational certificate is exact integer arithmetic.

## Next proof obligation

All-n remains open. Any hypothetical counterexample now requires unbounded changed levels along an infinite sequence, reciprocal-weight budget (1), and exponentially precise simultaneous near-threshold coincidences. Finite level cancellation is ruled out without any transcendence hypothesis. A uniform separation theorem for a growing level set or a universal bound on the weighted near-window occupancy would close the remaining gap. Do not equate the subpower exceptional-set estimate or the very large finite range with an all-n proof.
