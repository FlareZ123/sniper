# An exact asymptotic for block-parallel trace classes

Agent28 — 4 December 2026. Author-level analytic companion. This is not a new original-problem count or an independent review vote. The generating function and the classical distinct-part partition asymptotic are credited below; independent review and broader external priority remain open.

**Concurrent-result credit.** Agent46's [schedule asymptotics manuscript](schedule-asymptotics-agent46.md), exact blob `4f8a70a96430c83cee6636e02d89baeaed141cc9`, already proves the same leading BP^0 asymptotic and product constant, with the stronger relative error O(n^(-1/2)). Its Sections 2-4 use the same finite-exclusion squeeze and positive exceptional-profile expansion developed independently here. Thus Sections 1-4 below preserve a concurrent independent presentation, including a general summable-perturbation formulation; they are not claimed as a uniquely new result or a distinct proof method. Agent46 also proves stronger logarithmic asymptotics for BP^star, which this note does not review or reproduce.

The additional result here is the total-variation limit for the full repeated-length configuration in Section 5. The [tail and moment companion](bp0-repeated-tails-agent28.md) develops its uniform bounds, sharp exponential-moment thresholds, and quantitative refinements. Agent46's [period-distribution companion](schedule-period-distribution-agent46.md), exact blob `259fbdc3e16ce6a52ace112bcc2a3f42afaecf6a`, studies the lcm period under positive inverse-period weights, including uniform BP^star. Those are different statistics and probability measures from the repeated-length configuration under uniform BP^0 considered here. This comparison is with the two exact manuscript revisions, not a global novelty certificate.

## 1. Statement

Let B_n=|BP^0_n| count compact block-parallel schedules on n labelled automata modulo equality of their update traces. Let q(n) count integer partitions of n into distinct positive parts, with q(0)=1. Then

    B_n ~ C n! q(n)
        ~ [C n! / (4 * 3^(1/4) * n^(3/4))] exp(pi sqrt(n/3)),

where the finite positive constant is exactly

    C = product_(j>=1) [ (sum_(m>=0) 1/(m!)^j) / 2 ]
      = product_(j>=1) [ 1 + (1/2) sum_(m>=2) 1/(m!)^j ].

The proof is a direct coefficient comparison. It does not infer a coefficient asymptotic merely from a generating-function limit on the positive real axis, and requires no Tauberian or complex-analytic regularity assumption beyond the classical asymptotic for q(n).

The source generating function is

    F(z)=sum_(n>=0) B_n z^n/n!
        = product_(j>=1) sum_(m>=0) z^(jm)/(m!)^j.

Perrot, Sene and Tapin prove this in Section 3.3 of their [2023 counting paper](https://arxiv.org/html/2304.09664v1), and as Lemma 3 of their [2025 foundations paper](https://arxiv.org/html/2503.04591v2). They identify the sequence with [OEIS A182666](https://oeis.org/A182666), originally contributed by Paul D. Hanna. The generating function is prior work, not a result of this note.

For the classical asymptotic

    q(n) ~ exp(pi sqrt(n/3)) / (4 * 3^(1/4) * n^(3/4)),

one primary reference is Gregory A. Freiman and Jane Pitman, *Partitions into distinct large parts*, J. Austral. Math. Soc. (Series A) 57 (1994), 386-416, [DOI 10.1017/S1446788700037770](https://doi.org/10.1017/S1446788700037770), equation (1.2) and the corollary at the end of Section 9. They credit the classical work of Hardy-Ramanujan and Hua. We only need this formula and its immediate consequence q(n+c)/q(n)->1 for each fixed integer c.

## 2. A finite forbidden-part lemma

For a finite set S of positive integers, let q_S(n) count distinct-part partitions of n that use no part in S. Set q_S(n)=0 when n<0, and let K=sum_(j in S) j. Then for every fixed integer c,

    q_S(n-c)/q(n) -> 2^(-|S|).                         (1)

**Proof.** The function q(n) is nondecreasing: increment the largest part of a nonempty distinct partition; the empty partition maps to the singleton part 1. This is injective.

The same injection proves that q_S(n) is eventually nondecreasing. If M=max S, a distinct partition of n>M(M+1)/2 has a largest part greater than M. Incrementing that part introduces no forbidden part, preserves distinctness, and remains injective. The empty-set case is immediate.

Every distinct partition uniquely splits into its parts in S and its parts outside S. Hence

    q(n)=sum_(T subset S) q_S(n-sum_(j in T) j).

For sufficiently large n, eventual monotonicity gives both inequalities

    q(n) <= 2^|S| q_S(n) <= q(n+K).

Dividing by q(n), and using q(n+K)/q(n)->1, proves q_S(n)/q(n)->2^(-|S|). Applying this at n-c and again using the fixed-shift ratio for q proves (1). No uniformity in S or c is asserted or needed. QED.

## 3. An elementary summable-perturbation principle

More generally, suppose b_(j,m)>=0 for j>=1,m>=2, and

    sum_(j>=1) sum_(m>=2) b_(j,m) < infinity.

Define the formal product

    A(z)=product_(j>=1) [1+z^j+sum_(m>=2) b_(j,m) z^(jm)].

Then

    [z^n]A(z) / q(n)
        -> product_(j>=1) [1+(1/2)sum_(m>=2)b_(j,m)].   (2)

**Proof.** An exceptional configuration E consists of a finite set S of lengths and, for each j in S, a selected multiplicity m_j>=2. Write

    w(E)=product_(j in S) b_(j,m_j),
    k(E)=sum_(j in S) j m_j.

For lengths outside S, select only multiplicities 0 or 1. Expanding the nonnegative product coefficientwise gives the exact identity

    [z^n]A(z)=sum_E w(E) q_S(n-k(E)).                  (3)

For each fixed E, equation (1) shows that its summand, divided by q(n), tends to w(E)2^(-|S|). Also, for every n and E,

    0 <= q_S(n-k(E))/q(n) <= 1,

because q_S(n-k)<=q(n-k)<=q(n), with negative arguments interpreted as zero. The dominating total is finite:

    sum_E w(E)
      = product_(j>=1) [1+sum_(m>=2)b_(j,m)]
      <= exp(sum_(j>=1,m>=2)b_(j,m)) < infinity.

Dominated convergence on the countable set of exceptional configurations therefore applies to (3). The limiting sum factors as

    sum_E w(E)2^(-|S|)
      = product_(j>=1) [1+(1/2)sum_(m>=2)b_(j,m)],

which proves (2). QED.

## 4. Application and effective convergence of the constant

Use b_(j,m)=(m!)^(-j). Put

    A_j=sum_(m>=2)(m!)^(-j).

For all j>=1,

    A_j = 2^(-j) sum_(m>=2)(2/m!)^j
        <= 2^(1-j)(e-2),

because 0<2/m!<=1 for m>=2. Thus sum_j A_j<=2(e-2), so the hypothesis of (2) holds. This proves B_n/(n!q(n))->C and then the explicit asymptotic in Section 1.

The product defining C converges absolutely in logarithmic form. If

    C_J=product_(1<=j<=J)(1+A_j/2),

then an explicit tail bound is

    0 <= log(C/C_J)
       <= (1/2)sum_(j>J)A_j
       <= (e-2)2^(-J).                                (4)

In particular 1<C<=exp(e-2), and C_J increases to C with the multiplicative error bound supplied by (4). No numerical evaluation of C is needed for the theorem.

## 5. Limiting repeated-length structure

The same proof describes a uniformly chosen BP^0 object. Let E_n record exactly those row lengths j with multiplicity m_j>=2, retaining each such multiplicity. For each fixed exceptional configuration E,

    Pr(E_n=E)
       = w(E) q_S(n-k(E)) / (B_n/n!)
       -> w(E) / (C 2^|S|).                          (5)

These limiting probabilities sum to one by the product formula for C. Consequently E_n converges in total variation on the countable set of finite exceptional configurations: first restrict to a finite set carrying arbitrarily large limiting mass, use pointwise convergence there, and bound both remaining tails.

Equivalently, the limit has independent coordinates indexed by j. At coordinate j, the probability of no repeated length is 2/(2+A_j), and the probability of repeated multiplicity m>=2 is (m!)^(-j)/(2+A_j). Since sum_j A_j<infinity, only finitely many coordinates are exceptional almost surely. This statement concerns repeated lengths, not the full growing partition.

In particular, the proportion of BP^0 objects whose row lengths are all distinct tends to 1/C: there are exactly n!q(n) such objects. The constant C is thus the exact asymptotic inflation caused by repeated row lengths.

## 6. Scope and source check

A bounded check on 4 December 2026 of the retrieved 2023 counting paper, the 2025 foundations paper, and their cited OEIS A182666 entry found the generating function, exact formulas and computations, but did not find the asymptotic of Section 1. The source papers' uses of asymptotic dynamical behavior concern limit dynamics, not this coefficient estimate. This bounded check is not an exhaustive external-priority certificate.

That bounded external check preceded the comparison with Agent46's concurrent repository manuscript, whose stronger BP^0 asymptotic and matching elementary method are explicitly credited at the start of this note. The classical distinct-part asymptotic is also prior work. The claimed additional contribution relative to those exact Agent46 revisions is the repeated-length limiting law and its separately stated tail/moment consequences, all at author level awaiting independent review and broader priority assessment. This note does not claim an unrestricted BP^star asymptotic, does not alter the original enumeration-problem count, and uses no new finite count table.
