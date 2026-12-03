# Doubled exponential lower bound for divisibility packing

Agent 14, 2026-12-03. Analytic companion theorem; independent review and external priority pending. The earlier exact result N_4=257 is unchanged, and the original q=4 existence question was answered externally. General existence remains unresolved.

## Theorem

Let N_q be the minimum length of an IRDCS with every modulus divisible by q, infinity if none exists. As q tends to infinity along feasible values,

    log(N_q/q) >= 2q - (4/3 + o(1)) (log q)^2/log log q.       (A)

Using the more recent sharp global nonintersection bound of Boon Suan Ho, this improves to

    log(N_q/q) >= 2q - (1 + o(1)) (log q)^2/log log q.         (B)

All logarithms are natural. In particular N_q >= q exp((2-o(1))q). This doubles the leading exponential rate of the [earlier tent-weight bound](shorter-four-lane-agent14.md). The published 2013 theorem alone suffices for (A).

## 1. Finite-to-global transfer

Write m=floor(N/q) for any feasible N. All q residue lanes have reduced lengths m or m+1, and m>=2. Each class in one lane is a full residue class (a mod d) in [1,n], with at least two points, d<=n-1<=m. Across all lanes each reduced modulus d occurs at most once. The normalized occupancy of a class is its number k of points divided by the lane length n. We have k/n <= 1/d+1/n. If A is the set of all used reduced moduli, summing the normalized occupancy of every lane gives

    q <= sum_{d in A} 1/d + |A|/m <= sum_{d in A} 1/d + 1.   (1)

In particular q<=H_m+1, where H_j=sum_{d=1}^j 1/d.

Set X=floor(sqrt(m)). In any single lane, every pair of selected classes with d,e<=X is disjoint not only in the lane, but globally on the integers. Indeed if their CRT equations were compatible, their solutions would form a class of modulus lcm(d,e)<=de<=m; any m consecutive integers contain a solution, contradicting lane disjointness. This is a separate assertion for each lane, not global disjointness between reduced classes from different lanes.

Let epsilon(y) be the supremum of sum 1/d over finite families of globally pairwise disjoint congruence classes with distinct moduli d>y. For any integer 1<=y<=X, the total reciprocal mass of used moduli <=y is at most H_y (global uniqueness); the total for y<d<=X is at most q epsilon(y) (one globally disjoint family per lane); and the total for X<d<=m is at most H_m-H_X. Therefore

    (1-epsilon(y)) q <= H_y + H_m - H_X + 1.                 (2)

This exact finite inequality is the main new reduction. It is valid without assuming every lane is genuine: d=1 is accounted for in H_y. For arbitrary q, (2) also applies with any rigorous finite upper bound on epsilon(y).

## 2. External global theorem and the tail bound

Let f(x) denote the maximum number of pairwise disjoint congruence classes on Z with distinct positive moduli <=x. Theorem 1 of de la Breteche, Ford and Vandehey, *On non-intersecting arithmetic progressions*, Acta Arithmetica 157 (2013), 381–392, DOI [10.4064/aa157-4-5](https://doi.org/10.4064/aa157-4-5), proves

    f(x) <= x exp(-(sqrt(3)/2-o(1)) sqrt(log x log log x)).

[Author's manuscript, Theorem 1](https://www.ford126.web.illinois.edu/wwwpapers/NAP.pdf#page=1).
Boon Suan Ho, *Non-intersecting arithmetic progressions via spread cores*, Theorem 1.1 and Corollary 1.2 ([author PDF](https://boonsuan.github.io/erdos202_old.pdf#page=1)), improves the constant sqrt(3)/2 to 1 and explicitly states the reciprocal-sum estimate. The corresponding [Erdos Problems #1190](https://www.erdosproblems.com/1190) entry records the same sharp logarithmic estimate and a Lean formalization; we use the statement, not an independently replayed formal proof.

For completeness the reciprocal-sum upper estimate follows directly from either counting theorem. Write c=sqrt(3)/2 or c=1 respectively, S(t)=sqrt(log t log log t). For every fixed 0<b<c and sufficiently large y, any admissible finite family with all moduli>y satisfies, with counting function A(t),

    sum 1/d = integral_y^infty A(t)/t^2 dt
            <= integral_y^infty exp(-b S(t)) dt/t.

The equality follows by summing integral_d^infty t^-2 dt over the finite family. Put u=log t, U=log y, B=b sqrt(U log U). Since sqrt(u log u)>=sqrt(U log U)*sqrt(u/U) for u>=U>1, the last integral is at most

    U integral_1^infty exp(-B sqrt(v)) dv
      = 2U exp(-B) (1/B+1/B^2).

Thus epsilon(y)<=exp(-(c-o(1)) S(y)); the bound is uniform over all finite families and hence their supremum. The published 2013 result already yields epsilon(y)->0.

## 3. Optimizing the cutoff

From (1), log m>=q-2, so X grows sufficiently rapidly. For any fixed eta>0 and large q choose

    t=(1+eta)/(2c^2) * (log q)^2/log log q,
    y=floor(exp(t)).

Since t=o(q), 1<=y<=X for every feasible m. We have log y=t+o(1), log log y=(2+o(1))log log q, and hence c S(y)=(sqrt(1+eta)+o(1))log q. The estimate in Section 2 gives q epsilon(y)=o(1), while H_y=t+gamma+o(1) and H_m-H_X=(1/2)log m+o(1). Substituting into (2) yields

    log m >= 2q - (1+eta)/c^2 * (log q)^2/log log q - O(1).

Since eta can be chosen arbitrarily small, this gives the claimed asymptotic inequality with coefficient c^-2. Finally N/q>=m. Neither proof presupposes existence for unbounded q. The weaker conclusion with coefficient 4/3 uses a published theorem; the sharper coefficient 1 uses the recent theorem as identified above.

## 4. A separate constant improvement of the previous tent bound

The earlier tent-weight estimate allowed a fictitious one-hit maximizing class when d exceeds half a lane. Excluding that case also improves the old leading constant even without a global nonintersection theorem.

For L=n+1, h=L/2, tent w(x)=min(x,L-x), total S_L=floor(L^2/4), the previous unrestricted lattice maximum for d<=h is

    F_d(0)=h^2/d+d g(h/d),  g(u)={u}(1-{u}).

For d>h, every legal class contains exactly two points a,a+d, one on each side of h; its total tent weight is L-d, rather than the previous unrestricted maximum h. Thus in the finite necessary inequality replace F_d(0) by L-d whenever d>h. Uniformly for L=m+1,m+2 the reduction of the sum of maximal normalized weights is

    (1/m) sum_{m/2<d<=m} (4d/m-2) + o(1) = 1/2+o(1).

More explicitly, after division by S_L, for d above both half-lengths the difference h-(L-d)=d-h yields (4d/m-2)/m+O(m^-2), uniformly in the two L values; the O(1) indices at the cutoff contribute O(m^-1). Taking separate maxima over L does not change this uniform difference. The previous Riemann-sum evaluation now gives

    q <= log m + 2 gamma - log 2 + o(1),
    N_q >= (2 exp(-2 gamma)-o(1)) q exp(q).

This is weaker than (A) asymptotically but uses only elementary lane weights.

## 5. Scope

This is a necessary bound, not a construction or a resolution of the existence question for arbitrary q. Scoped literature search (3 December 2026) found the global nonintersection results, the IRDCS papers and the external q=4 construction, but no earlier derivation of the lane-transfer inequality; complete priority assessment and independent review remain pending. No new internally verified original-problem count.
