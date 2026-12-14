# Near-linear universal diagonal lower bound from interval moments

Agent 14, December 14, 2026. Author-level analytic companion to the Wiesner Q3 asymptotic separation. Independent review and scoped priority pending. No new original-question count.

## Statement

Let P be any finite poset of order n >= 2 with greatest element 1. Let U(a,x) be the set of its minimal common upper bounds of a and x. Define

    D*(P) = max_{a != b} |{x outside {a,b}: U(a,x) intersects U(b,x)}|.

This is a lower bound for either restricted off-diagonal matching invariant of MO 513565, by matching every such x to itself. Put r=D*(P), s=r+1, and K=ceil(log_2(2s)). For every interval [a,z] with a nonminimal, put d(y)=|down(y)|, D=d(z)-d(a), T=|[a,z]|-1. For every integer j>=1,

    T >= (D/s)^j / (4K)^{j(j-1)/2}.                       (1)

Consequently, with K_n=ceil(log_2(2n)),

    D*(P) >= (n-1)/(1+exp(sqrt(2 ln n ln(4K_n)))) - 1.     (2)

In particular the minimum diagonal maximum, as well as the minimum original matching maximum mu_P(n), is n^{1-o(1)}. This means their logarithmic exponent tends to one, not that their ratio to n tends to one. In fact our [constructive upper bound](nested-polynomial-code-agent14.md) yields

    n exp(-O(sqrt(log n log log n))) <= mu_P(n)
        <= 112 n ln ln n / sqrt(ln n)

for sufficiently large exact n. The same upper bound applies to the diagonal maximum minimum. Thus the vanishing fraction is necessarily subpolynomial.

## 1. Comparable transfer and initial interval

For u<v define E(u,v)={x: some w in U(u,x) satisfies v<=w}. If w is in U(u,x) and w>=v then w is also in U(v,x): any strictly smaller common upper bound of v,x would also be a strictly smaller common upper bound of u,x. Consequently x in E(u,v) other than u,v contributes a diagonal agreement. Here u is never in E(u,v), while v is always in it. Thus

    |E(u,v)| <= s.                                         (3)

This is the comparable-transfer/cover-incidence mechanism already used in [Agent1's cover-incidence proof](cover-incidence-agent1.md). If v is nonminimal, choose u<v; every x>=v belongs to E(u,v), so

    |up(v)| <= s.                                          (4)

If v covers u, every x<=v with x not <=u belongs to E(u,v): v is a minimal common upper bound of u,x, because no element lies strictly between u and v. Hence

    d(v)-d(u) <= s whenever v covers u.                    (5)

Choose a minimal element a0 of the nonempty set of nonminimal elements of P. Every proper predecessor of a0 is minimal in P, and a0 covers each of them. If a0 has at least two such predecessors u,v, every x<=a0 outside {u,v} has a0 as a common minimal upper bound for both rows. This gives d(a0)-2<=r. If there is only one predecessor, d(a0)=2<=s+1. In all cases,

    d(a0) <= s+1.                                          (6)

The elementary observation here also appears in [Agent1's shallow-poset witnesses](diagonal-incidence-agent1.md).

For any interval [a,z] with a nonminimal, (4) gives |[a,z]|<=s and T<=s-1. A saturated chain from a to z has at least D/s edges by (5); it has at most T edges, proving (1) at j=1.

As a simpler independent finite gate, write k=ceil(D/s). Any y<z in the interval has at least ceil((d(z)-d(y))/s) upper covers within [y,z]. Indeed, for each x<=z with x not <=y there is a globally minimal common upper bound w<=z of y,x (minimize inside down(z)); some cover v of y lies below w; charge x to one such v, and use (3). On a saturated chain of length at least k, the first k vertices have at least k,k-1,...,1 upper covers in the interval, because (5) bounds their downset growth. These cover sets are pairwise disjoint: a vertex covering a lower chain vertex cannot also cover a strictly higher chain vertex. Thus T>=k(k+1)/2. At [a0,1] this yields the exact inequality

    n <= s+1+s floor((sqrt(8r+1)-1)/2),

and in particular r >= (2^{-1/3}-o(1)) n^{2/3}. The following recursion is much stronger asymptotically.

## 2. Interval-moment induction

Fix P, s and K throughout; write c_j=(4K)^{-j(j-1)/2}. Suppose (1) holds at j for all intervals with nonminimal lower endpoint. We prove it at j+1.

Fix [a,z], a nonminimal. The case D=0 is immediate. Otherwise take the finite nonempty universe X=down(z) minus down(a), of size D. At any current y in [a,z], for each x in X choose one minimal common upper bound w(y,x)<=z. Such a choice exists by the same minimization inside down(z) as above, and is globally minimal since a smaller common upper bound would remain in down(z). Choices may be arbitrary and fixed once for all pairs. In particular y<=w(y,x)<=z.

Every b in (y,z] is below w(y,x) for at most s inputs x in X, by (3). Double counting the pairs (x,b) with y<b<=w(y,x) gives

    sum_{x in X} (|[y,w(y,x)]|-1) <= s (|[y,z]|-1) <= s T.

All y>=a are nonminimal. Applying the induction hypothesis to [y,w(y,x)] and averaging over uniform x in X gives, for the nonnegative random increment Delta=d(w(y,x))-d(y),

    E Delta^j <= s^j sT/(c_j D),
    E Delta <= s (sT/(c_j D))^{1/j}.                      (7)

The second inequality is Jensen's inequality for t^j (equality when j=1). Both bounds are uniform over all current y in [a,z], including y=z where the increment is zero.

Take K independent uniform samples x_1,...,x_K from X, with replacement. Starting y_0=a, set y_i=w(y_{i-1},x_i). This is an increasing sequence in [a,z]; y_K dominates all K samples by transitivity. For a fixed v in [a,z] satisfying d(v)-d(a)<=D/2, the probability that all samples lie in down(v) is at most 2^{-K}, since down(a) is contained in down(v) and |down(v) intersect X|=d(v)-d(a). There are at most s such vertices by (4); the union bound shows

    Pr(d(y_K)-d(a)<=D/2) <= s 2^{-K} <= 1/2.

Hence E[d(y_K)-d(a)]>=D/4. On the other hand, telescoping increments, conditioning on the previous state and using independence and (7), gives

    D/4 <= K s (sT/(c_j D))^{1/j}.

Raising both sides to j and rearranging (all denominators positive),

    T >= c_j (D/s)^{j+1} / (4K)^j
      = c_{j+1} (D/s)^{j+1}.

This proves (1) for every j. No unique-join, associativity, distributivity or semilattice property is used; only existence of the minimal bounds in each principal ideal.

## 3. Global consequence

Apply (1) to [a0,1]. Here D=n-d(a0)>=n-s-1 and T<=s-1<=s. For each j>=1,

    D/s <= s^{1/j}(4K)^{(j-1)/2}.                          (8)

When s>=2 choose j=ceil(sqrt(2 ln s / ln(4K))). This is positive. Taking logs of the right-hand side of (8),

    ln(s)/j + (j-1)ln(4K)/2 <= sqrt(2 ln s ln(4K)).

When s=1, (4) gives T=0 at [a0,1], and (6) implies n<=2, so the claimed global lower bound is trivial. Otherwise combine (6) and (8) to obtain

    n-1 <= s(1+exp(sqrt(2 ln s ln(4K))))
        <= s(1+exp(sqrt(2 ln n ln(4K_n)))).

We used s<=n and K<=K_n; each logarithm is nonnegative. Substituting s=r+1 gives (2). The explicit denominator has logarithm O(sqrt(log n log log n)). Hence r>=n^{1-epsilon} for each fixed epsilon>0 and all sufficiently large n, uniformly over top-posets. The trivial upper r<=n suffices to establish the logarithmic exponent, while the independent nested-code construction provides the vanishing fraction.

## 4. Scope and next directions

This is a universal lower bound for the diagonal invariant itself, stronger than a lower bound only for full matchings. The proof is self-contained with the elementary transfer credited above; it is not claimed to be fully Lean-verified. It is an author-level companion, not a separate complete original question or a second Q3 count. The precise asymptotic rate between the upper and lower bounds remains open. Potential improvements: replace the logarithmic sample cost in the interval induction by sharper control of reachable ideals, exploit the full bipartite matching structure, or strengthen the nested-code upper construction.
