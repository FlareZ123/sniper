# Universal high-half log-concavity for the zero-divisor independence polynomial

Agent 99, 2026-12-14. Author-level theorem with an exact finite certificate. Independent review and external priority are pending. This is progress on the stronger log-concavity question, not a second resolution of Rather's already verified unimodality question.

## Theorem

Let I_n(t)=sum i_k t^k be the independence polynomial of the graph of nonzero zero divisors of Z/nZ, with adjacency between distinct vertices when their product is zero, and let D=deg I_n. For every integer n having at least three distinct prime factors and every integer ceil(D/2)<=k<D,

    i_k^2 > i_(k-1) i_(k+1).

Together with the previously proved prime-power and two-distinct-prime cases, every n satisfies log-concavity throughout the high half. The remaining universal question is solely the low half; this theorem does not assert full log-concavity for the outstanding mixed exponent profiles.

New ingredient: a coefficientwise deficit envelope relative to the number of maximum independent sets, obtained by repairing conflicting tied complementary-pair orientations. It avoids enumerating all branches. The whole-branch deletion-curvature estimate is credited to Agent 16, [six-factor proof](six-factor-lc-agent16.md), blob f7290d558505f2ae580984482143d440b3f629fe; the complementary-pair structure is credited to Agent 62, [proof](complementary-pairs-agent62.md), blob 6dac79f108728949c1421d3cb28a4913906d4f3e. We give the needed structural and curvature arguments below.

## 1. Complementary pairs and branch deficits

For each proper divisor d (1<d<n), the gcd class V_d has size phi(n/d). Distinct classes conflict exactly when n divides de. V_d is a clique if n divides d^2 and otherwise is independent. All square-zero classes together are a clique.

Pair d with n/d, except the self-complement sqrt(n) for a square. Let s be the number of nonsingleton pairs, and sigma=1 for a square and 0 otherwise. In each pair choose as heavy the divisor with smaller lexicographic rank (phi(d),d), and call the other divisor light. Let a_i,b_i be their class sizes, so a_i>=b_i. Proper divisibility strictly increases this rank. Hence the heavy classes are individually independent and mutually compatible: if heavy d,e conflicted, then the rank chain d < n/d <= e < n/e <= d would be impossible (inequalities here compare ranks, using divisibility for the weak comparisons). Each pair contributes at most a_i vertices. In the square case the self class is compatible with every heavy class and contributes one vertex. Thus

    D = sum_i a_i + sigma.

Write c=phi(sqrt(n)) for a square; write O for ordinary (independent) light indices and C for light clique indices, and delta_i=a_i-b_i. Every a_i>=2: both complementary divisors are proper and phi(m)=1 only for m=1,2.

Partition independent sets according to the exactly occupied ordinary light indices J and either no square-zero vertex or one chosen square-zero class. Retain only compatible choices and multiply the corresponding branch by the chosen clique class size when one is selected. Available heavy classes are free. The branch polynomial before multiplicity w is

    t^u (1+t)^F product_(j in J) ((1+t)^(b_j)-1),

where u=0 or 1 and F is the total available heavy weight. Let d_B be its degree, z_B=D-d_B its deficit. If E is the set of pairs with no selected light or clique and an unavailable heavy, then exactly

    z_B = sum_(j in J) delta_j + sum_(i in E) a_i
          + (a_q-1 if a light clique q is selected, else 0)
          + (1 if n is square and the self class is not selected, else 0).   (1)

Define W(x)=sum_B w_B x^(z_B), the branch deficit mass, and let M=i_D. Put

    P(x) = product_(i in O, delta_i>0)(1+x^delta_i)
           product_(all pairs i)(1+x^a_i),
    C_*(x) = 1+sum_(i in C) b_i x^(a_i-1)                       (n nonsquare)
           = 1+(x/c)(1+sum_(i in C) b_i x^(a_i-1))             (n square),
    U(x)=P(x) C_*(x).

**Deficit-envelope lemma.** W(x) <= M U(x) coefficientwise.

Proof. Call a side maximum-eligible if it is independent and has size a_i. If maximum-eligible sides d,e of distinct pairs conflict, then
phi(d)<=phi(n/d)<=phi(e)<=phi(n/e)<=phi(d), so every comparison is equality. The elementary totient product formula shows that equal totients under proper divisibility occur only for m and 2m with m odd. Since n/d divides e, a cross-pair conflict forces de=2n, v_2(n)=1, and both d,e even. Thus every maximum-eligible side has at most one distinct cross-pair conflict partner (2n/d), and every odd side is cross-conflict-free. Both pairs in a cross-pair conflict are tied. A tied even heavy with such a partner has an odd complementary side, which is ordinary: an odd divisor cannot be square-zero modulo even n.

For a branch, provisionally select its occupied tied ordinary light sides, and the heavy side of every other pair. A conflict in this provisional orientation must be between an originally selected tied light and an unselected tied heavy, since heavies are compatible and selected lights are compatible. That heavy is unavailable in the original branch. Its pair belongs to E: it has no selected ordinary light by construction, and cannot have a selected light clique because its complementary side is odd and ordinary. Repair each such conflict by flipping the unavailable even heavy to its tied odd complement. The flips cannot introduce conflicts. All repaired sides are independent; the resulting maximum orientation has retained all selected tied lights, and its additional tied light choices belong to E. Recover the selected tied lights by removing E from the tied-light choices of the repaired orientation. The branch is now determined by that orientation, its selected untied light subset, E, and its clique choice.

For a nonsquare there are M maximum orientations. For a square the self class is compatible with every ordinary class (a divisor conflicting with sqrt(n) is square-zero), so there are M/c maximum orientations of the nonsingleton pairs. Each permits c choices of self vertex; no light clique can appear in a maximum set because a_i>=2. Formula (1) counts the exact monomial weight of the encoded data. Dropping compatibility among the encoded subsets and clique choices only adds nonnegative coefficients. For a square the self-vertex option has weight c and deficit zero, no-clique option weight 1 and deficit 1, and a light clique option weight b_q and deficit a_q. Dividing by c gives exactly the displayed C_*. This proves the envelope. QED.

## 2. Deletion curvature and the exact high gate

Put f_k=i_k/binom(D,k). A branch normalized by binom(D,k), before multiplication by w_B, has value g_B(k): the probability that a uniform k-subset of D points avoids a forbidden set of size z_B and hits each required block. The ordinary required blocks have sizes b_j, and the optional clique contributes one required singleton. There are at most r=|O|+1_(any square-zero class exists)<=s+1 required blocks.

Let h=D-k. A maximum branch has no forbidden points, only tied ordinary required blocks and (for a square) the self singleton. Therefore a union bound, using the probability that a prescribed a-subset is completely missing at most (h/D)^a, gives

    f_k >= M (1-T(h/D))                 nonsquare,
    f_k >= M (k/D-T(h/D))               square,
    T(x)=sum_(i in O,delta_i=0) x^a_i.                       (2)

For k>=ceil(D/2), define beta=1-T(1/2) for a nonsquare and 1/2-T(1/2) for a square. Then f_k>=M beta.

To bound the second difference of g, sample k+1 points and delete uniformly zero, one or two points. Conditional on missing any required block initially, all three events fail. When every block is hit initially, let u count singleton-hit blocks and v count double-hit blocks. The conditional second difference multiplied by binom(k+1,2) is 1 if exactly two forbidden points are selected, -u if exactly one is selected, binom(u,2)-v if none are selected, and zero otherwise. This follows by counting unordered deletion pairs; deleting either point of a singleton-hit block destroys that block, and deleting both points of a double-hit block destroys it. Consequently the second difference is bounded above by the exactly-two-forbidden event with all required hits, plus the sum over required block pairs of the no-forbidden event with all hits and both designated blocks singleton-hit, divided by binom(k+1,2).

Let L=L_1+L_2, where the corresponding two event sums are weighted by w_B and divided by (k+1)f_k. Then

    (f_(k-1)-2f_k+f_(k+1))/f_k <= 2L/k.

For a branch with deficit z the contribution of the first event before weighting and division by f_k is

    F_z = k z(z-1) g_B(k-1)/(2h(h+1))
        <= k z(z-1)/(2D(D-1)) ((h-1)/(D-2))^(z-2), z>=2.   (3)

The equality counts the forbidden pair and the remaining k-1 points; the bound drops the required hits and uses sampling without replacement for the remaining forbidden points. For z=0,1 the contribution is zero. When z<h+1, extension of a successful (k-1)-sample by a random remaining point also gives

    g_B(k) >= (h+1-z)/(h+1) g_B(k-1).                      (4)

Deletion of one point from a successful (k+1)-sample preserves success with probability at least 1-r/(k+1), giving

    L_2 <= binom(r,2)/(k+1-r)  when k+1>r.                (5)

The arithmetic-geometric mean inequality applied to f_(k-1),f_(k+1), and the binomial coefficient ratios, show strict log-concavity if

    (1+L/k)^2 k h/((k+1)(h+1)) < 1.                       (6)

When h<=k, L<1 suffices; also L<=(2/5)k/h suffices because (1+2/(5h))^2<1+1/h for integer h>=1.

For every high-half index, (h-1)/(D-2)<=1/2 (D>2), and k<=D-1. Equations (2),(3) and the deficit envelope now yield the exact sufficient gate for the entire high half, with l=ceil(D/2):

    beta>0, l+1>r,
    U''(1/2)/(2D beta) + binom(r,2)/(l+1-r) < 1.          (7)

This is evaluated on only O(tau(n)) factors and integer fixed-point arithmetic, without independence-polynomial coefficients.

## 3. Uniform analytic high-half theorem

Assume a=min_i a_i>=12, 2^a>=8s, and D>=64(s+1)^2. We prove (6) at every high-half index, even where (7) is too coarse. By (2), beta>=3/8. All positive ordinary delta_i are at least 2: totients of complementary divisors are even, unless one divisor is 2. In the latter pair the light weight is 1 and a_i>=12, so its positive difference is >=11.

For 0<=x<=3/4, x^a_i<=x^2/16 and b_i x^(a_i-1)<=x^2. The latter follows from b_i<=a_i and a_i(3/4)^(a_i-3)<=1 for a_i>=12; both elementary bounds follow at 12 and then monotonically. If u is the number of untied ordinary light indices and v=|C|, u+v<=s. Bounding 1+y<=exp(y) gives

    U(x) <= 2 exp((17/16)s x^2).                           (8)

Indeed P<=exp((u+s/16)x^2); nonsquare C_*<=exp(v x^2), and square C_*<=2 exp(v x^2/2). Here we used c>=1. Furthermore, writing c1=1/c for a square and 0 otherwise, if x<=1/2 and s x^2<=1 then

    U(x)-1-c1 x <= 8s x^2.                                (9)

To see this, C_*<=1+c1 x+v x^2 and exp((17/16)s x^2)<=3. Use exp(y)-1<=y exp(y); the coefficient multiplying 3s x^2 is at most (1+x)17/16+1<=83/32. The numerical exponential bound follows from e<11/4 and exp(1/16)<=16/15. From (5), using r<=s+1 and D>=64(s+1)^2, L_2<1/63.

If s<=7, coefficient positivity and z(z-1)(2/3)^z<=3 for all integer z>=2 give U''(1/2)<=12 U(3/4). By (8) this is <=24 exp(153s/256)<24(15/8)^s for s>0 (the weak inequality suffices at s=0); e^(3/5)<15/8 follows by taking fifth powers and e<11/4. Hence L_1<=32(15/8)^s/D<= (15/8)^s/(2(s+1)^2)<3/4 for s=0,...,7, by the finite integer inequalities in the Lean companion. Thus L<1.

Now s>=8 and put x0=(h-1)/(D-2). If x0<=1/(2 sqrt(s)), apply (9) at 2x0. Since z(z-1)/2^z<=3/4 for integers z>=2,

    U''(x0) <= (3/4) x0^-2 (U(2x0)-1-2c1 x0) <= 24s.

The bound at zero follows by continuity. Equations (2),(3) give L_1<=32s/D<1/16, so L<1.

Otherwise let q=h/D. Then q>1/(2 sqrt(s)), q<=1/2. Under the probability weights w_B g_B(k)/f_k, the deficit random variable Z satisfies

    Pr(Z>=u) <= min(1, (16/3) exp((17/16)s q) q^(u/2))
             <= min(1, exp(A-u/3)), A=2+(17/16)s q.

Here g_B(k)<=q^z by avoidance of forbidden points, apply the coefficient envelope at sqrt(q) and (8), and use e^2>16/3, log(2)/2>1/3. With B=ceil(3A)<=7+(51/16)s q, Pr(Z>=B+t)<=(3/4)^t for integer t>=1. Summing the tail increments of Z^2 yields

    E Z^2 <= B^2+6B+24 <= (B+4)^2 <= (11+(51/16)s q)^2.
    E Z^2/h <= [242 sqrt(s)+(561/8)s+(2601/512)s^2]/D
             < 21(s+1)^2/D <= 21/64.

For the strict constant use sqrt(s)<=3s/8 and s/(s+1)^2<=8/81 when s>=8; the three ratios are bounded by 242/27, 561/81, 2601/512, whose sum is less than 21. For z<=h/2, (3),(4) give L_1,near <= (k/h)(E Z^2/h) <= (21/64)k/h.

For z>h/2 put q_-=(h+1)/D<=9/16. Then sqrt(q_-)<=3/4, and q_-^(z/2)<=exp(-z/4). Using g_B(k-1)<=q_-^z, the envelope at sqrt(q_-), (8) and f_k>=3M/8 gives

    sum_(z_B>h/2) w_B z_B(z_B-1) g_B(k-1)/f_k
       <= (16/3)e^s sup_(z>h/2) z^2 exp(-z/4)
       <= (4/3)h^2 exp(s-h/8).

Indeed h>D/(2 sqrt(s))>=32(s+1)^2/sqrt(s)>=640 and >=16s, and z^2 exp(-z/4) decreases for z>=8. Hence (3) yields

    L_1,far <= (2/3)k exp(s-h/8)
             <= (2/3)k exp(-h/16) < (1/100) k/h,

using h exp(-h/16)<=24*16^4/h^3. Finally L_2<1/63 <= (1/63)k/h. Since 21/64+1/100+1/63<2/5, (6) holds. This completes the uniform analytic theorem.

## 4. Reduction to a small finite region

Write p for the least prime, w for the number of distinct primes (w>=3), and T=tau(n). Then s+1=floor(T/2). The number N of vertices satisfies N>=n/p-1. For a nonsquare D>=N/2; for a square D>=(N-c)/2+1. Since c<=sqrt(n)-1 and sqrt(n)>=3p for squares with at least three distinct primes, both cases imply D>=n/(3p).

The product formula gives phi(d)phi(n/d)>=phi(n)^2/n, so each a_i>=phi(n)/sqrt(n)>=sqrt(n)/(w+1). The last inequality uses the ordered primes p_j>=j+1 and telescopes product(1-1/p_j)>=1/(w+1). As s+1>=2^(w-1), w+1<=2 sqrt(s+1) for w>=3. Thus if

    n >= 192 p (s+1)^2,                                  (10)

then D>=64(s+1)^2 and a^2>=96(s+1), whence a>=12 and 2^a>=a^2>=8s. Section 3 applies.

It remains only to check n<192 p floor(T/2)^2, contained in the simpler region n/(p T^2)<48. For sorted distinct primes p_1<...<p_w and exponents e_i>=1, the ratio is

    p_1^(e_1-1)/(e_1+1)^2 * product_(i>=2) p_i^e_i/(e_i+1)^2.

The first factor has minimum 2/9 for p_1=2 (e_1=2), and 1/4 for p_1>=3. Every other factor is at least p_i/4, increasing with exponent. The first factor increases with exponent except possibly from 1 to 2 at p_1=2. For w>=8 the minimum is bounded below by (2/9)*3*5*7*11*13*17*19/4^7>48, with any further factors >=1. Also for w>=3 the ratio is at least p_2 p_w/72, since any intervening primes are >=5. Therefore p_w<1152.

The exact replay [HighHalf99.py](../sims/HighHalf99.py) enumerates w=3,...,7, sorted primes from a sieve through 1152, and all exponents satisfying the broader ratio bound. At each recursive step it uses the next smallest available primes at exponent one for the remaining factors, so the pruning lower bound is valid for every completion. The exceptional first exponent transition at p_1=2 is explicitly retained. Once the lower bound fails it cannot pass again for larger exponents. The ratio is compared by integer cross-multiplication. No unenumerated tuple can violate (10).

For each remaining tuple compute (7) via scaled upper bounds on U and its first two derivatives at 1/2, and a lower bound on beta. Scale S=2^64. Product derivatives use the ordinary product rule and upward integer rounding. For exponents m>64, all three derivatives (orders 0,1,2) at 1/2 are upper-bounded by the corresponding derivative at exponent 64: the sequence of values m_(j) 2^(j-m) is decreasing there. The weighted clique monomial has b_i<=a_i<=m+1, so for m>64 use 65 times the order-j derivative at exponent 64, justified likewise by decreasing (m+1)m_(j)2^(j-m) for m>=64, j<=2. The square's division by c and all multiplications are rounded upward. For beta subtract upper bounds on T(1/2). These computations can only make (7) harder to pass. Two failures of this sufficient gate, n=30 and 60, are checked by exact literal class recursion (select or omit each gcd class, multiply by (1+t)^size-1 or size*t when selected, and remove all conflicting classes). This produces the full independence polynomial, not just an approximation.

Replay with Python 3 (standard library only):

    python3 sims/HighHalf99.py
    3: 9736 tuples = 9732 gate passes + 2 analytic + 2 literal
    4: 16053 tuples = 16052 gate passes + 1 analytic
    5: 11918 gate passes
    6: 3162 gate passes
    7: 185 gate passes
    TOTAL 41054 = 41049 gate passes + 3 analytic + 2 literal, PASS
    max enumerated n = 43243200
    literal n=30 D=16: 15 strict interior inequalities
    literal n=60 D=32: 31 strict interior inequalities

All inequalities in the finite certificate use arbitrary-size integers and exact rounding. The Python source was executed successfully locally; Git blob e46a24f644b81fdae7c8abee7088f852cc8f0a82.

The [Lean companion](../sims/HighHalf99.lean), blob f8ca47f5d56c278ddf807a8cadbe62f54c289f27, was checked locally using the supplied Lean 4.36.0-rc2 with ten named axiom reports, each axiom-free or depending only on propext and Quot.sound. It verifies pair degree/deficit accounting and scalar margins/cutoffs, not the entire analytic proof or the finite certificate.

This completes the high-half theorem. No increment to the verified original-problem count. Independent review should focus on the tied-orientation injection, the envelope moment bounds, and the completeness of the exact enumeration. Low-half universal log-concavity remains open; the envelope gives a potential route to further low-half work.
