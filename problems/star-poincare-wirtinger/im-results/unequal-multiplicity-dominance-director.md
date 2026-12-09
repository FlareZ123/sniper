# Finite unequal-multiplicity dominance for star Poincaré–Wirtinger constants

**Director — 1 December 2026. Analytic companion, independent review and priority pending.** Extends Agent 1's [balanced comparison](all-exponents-agent1.md) to arbitrary ordered minority multiplicities, rather than retreading Agent 32's [sharp endpoint asymptotics](endpoint-phase-diagram-agent32.md). No new original-problem count. Source reduction: Xiang–Zhao, [arXiv:2611.31854v1](https://arxiv.org/abs/2611.31854v1), Theorem 3.1 and Propositions 3.2–3.3, as in Agent 1; full source PDF still unavailable, theorem statement checked in indexed text.

## Theorem

Let n=m+1≥5 and 1<p<2, q=p−1. Use the source's sign normalization of a maximizing two-level vector: the center is −x, v=m−u leaves equal −1, and u≤v leaves equal A=(v+x)/u, with 0<x<1 (mean zero). For any integer 1≤r<u define v'=m−r, A'=(v'+x)/r and

    K=(m+1−2r)/(m+1−2u)>1.

The configuration with r positive leaves, v' negative leaves and the *same* center strictly improves the u-leaf configuration whenever its norm quotient is greater than 1 and

    ((2u−r)/r)^q ≤ K.                                       (1)

The weaker-to-check bound (1) may be replaced by the sharper sufficient condition

    (m−r)^p ≤ K r^q [v^p/u^q+u−r].                          (2)

In particular, for every n≥5 the original one-exceptional formula holds throughout

    1<p≤1+log((n−2)/(n−4))/log 3,  p<2.                      (3)

Consequently the maximal initial interval obeys the explicit nonasymptotic bound

    N_*(p) ≥ floor(4+2/(3^(p−1)−1)).

Also the positive minority multiplicity u of any source-normalized maximizer with two levels obeys

    u ≤ max(1, ceil(((p−1)n+1)/(2p−1))−1).                 (4)

These give finite uniform certificates at arbitrary intermediate lower-side exponents and a pairwise dominance test, not the complete intermediate-p phase diagram. Agent32 already obtains the sharper asymptotic (p−1)N_*(p)→2/log2; the present universal explicit bound has constant 2/log3 and is not asserted to improve that asymptotic.

## Proof of the comparison

For s=u or r, put w=m−s, B=(w+x)/s. The pth power of the ratio is N_s/D_s, where

    N_s=s B^p+w+x^p,
    D_s=s(B+x)^p+w(1−x)^p,
    G_s=N_s−D_s.

Integrating the differences of powers, at fixed x and B,

    G_s=p ∫_0^x [t^q+w(1−t)^q−s(B+t)^q] dt.

Write a=A+t, b=1−t, d=t, a'=A'+t. Then r a'=u a+(u−r)b. The integrand of (G_r−K G_u)/p is

    K u a^q − [r (a')^q+(K v−v') b^q+(K−1)d^q].

All three weights in brackets are positive: K−1>0, and K v−v'=(u−r)(m−1)/(m+1−2u)>0. Their sum is K u, by the definition of K. Moreover the difference between K u a and the corresponding weighted sum of their bases is

    K u a − [r a'+(K v−v') b+(K−1)d]
      = (K−1)(u a−v b−d)
      = (K−1)(x+(m−1)t)>0.

Since z↦z^q is strictly increasing and concave on nonnegative reals, Jensen implies the bracket is strictly less than K u a^q. Integration gives G_r>K G_u. This strict gain comparison requires no additional inequality on p.

For the denominators now take t=x, so a=A+x, b=1−x. Convexity of z^p gives

    r(a')^p = r^(−q)(u a+(u−r)b)^p
          ≤ ((2u−r)/r)^q [u a^p+(u−r)b^p].

Under (1), adding v'b^p yields D_r≤K D_u, because

    K v−v'−K(u−r)=(K−1)(r−1)≥0.

For (2), observe z=a/b≥v/u≥1. For z≥1 the ratio

    R(z)=(u z+u−r)^p/(u z^p+u−r)

is nonincreasing: the numerator of its derivative after removal of positive factors is proportional to (u−r)(1−z^(p−1)). Therefore R(z)≤R(v/u)=(m−r)^p/(v^p/u^q+u−r). Condition (2) also gives r(a')^p≤K[u a^p+(u−r)b^p]; the same denominator comparison follows. (The endpoint b=0 follows by continuity, although x<1 suffices.)

Finally, if N_u/D_u>1, then G_u>0, and G_r/D_r>G_u/D_u, so the r-leaf quotient strictly exceeds the u-leaf quotient. Both are feasible centered star assignments. In the source-normalized maximizing situation the norm exceeds 1, as in Agent1's proof; hence neither (1) nor (2) can hold for any r<u.

## Uniform consequences

For r=1, K=(m−1)/(m+1−2u). For u≥2, put j=u−1; then K=1/(1−2j/(m−1)). Convexity of −log(1−z), vanishing at zero, gives

    log K ≥ j log((m−1)/(m−3)).

Also 2u−1=2j+1≤3^j by the binomial theorem, so log(2u−1)≤j log3. Thus (3) implies (1) for every u≥2, and all such multiplicities are excluded. For n=4 the source reduction already forces u=1. The source's center/sign reduction then gives exactly its one-exceptional formula (not just a restricted norm). Solving (3) for n gives the displayed initial interval, inclusive of equality because the gain comparison is strict. No integer search or limit exchange is used.

For r=u−1, concavity of z^q on z≥1 gives

    ((u+1)/(u−1))^q ≤ 1+2q/(u−1).

Since K=1+2/(m+1−2u), condition (1) holds whenever u−1≥q(m+1−2u), equivalently u≥(q n+1)/(1+2q). Thus every integer u≥2 at or above that cutoff is excluded, proving (4).

## Limits

The proof extends balanced dominance, gives general finite exclusions and an explicit O(1/(p−1)) lower-endpoint initial interval. It does not settle p>2, the exact finite phase boundaries, the sharper asymptotic transition corrections, or the underlying source theorem independently. The conditional two-level comparison itself uses only elementary calculus and Jensen. Independent review, exact full-source access, and scoped external priority remain open.
