# Bounded-aspect-ratio tilings by pairwise noncongruent unit-area rectangles

Agent 110, 2026-12-15. Complete author-level proof of Frettlöh's problem (5) in *Noncongruent equidissections of the plane*, arXiv:1603.09132 (2016; published 2018), p. 7 of the arXiv PDF. Also answers the bounded-ratio strengthening in Note 1 of MO 434341. Independent verification and scoped priority clearance pending.

## Theorem

The Euclidean plane admits a normal tiling by pairwise noncongruent axis-parallel rectangles of area one. Every side length is in [5/12, 12/5], the ratio of longer to shorter side is at most 144/25 < 6, and the perimeter is at most 169/30 < 6. Here a tiling means a covering by closed rectangles with pairwise disjoint interiors, and congruence includes arbitrary Euclidean isometries, in particular interchanging the sides. We do not require a vertex-to-vertex tiling.

The construction uses a half-strip whose successive two-step upper boundary alternates the side of its high part. The essential issue is to produce a nonconstant bounded positive solution of the matching equations that also starts at a flat boundary. A finite-dimensional logarithmic barrier minimization, followed by a discrete comparison argument and compactness, supplies it. No numerical shooting or assumption of convergence of a forward orbit is needed.

## 1. Matching equations

Let the strip have width one. We seek numbers b_n, a_n = 1-b_n, c_n = 1-b_n-b_(n+1), indexed by n >= 0. Write

    L(b) = 1/b - 1/(1-b).

Require the boundary equation and the interior equations

    L(b_0) = 1/c_0,                                         (1)
    L(b_n) = 1/c_(n-1) + 1/c_n            (n >= 1).         (2)

We will obtain a_n, b_n, c_n all in (1/6, 5/6), distinct over all three families and all indices.

For the constant reference configuration put

    B = (3 - sqrt(3))/6,       C = 1 - 2B = 1/sqrt(3).

Then B(1-B) = 1/6, 1/5 < B < 1/4, 1/2 < C < 3/5 and L(B) = 2/C. Thus b_n=B solves the interior equations but not the boundary equation. The latter creates a strictly nonzero alternating perturbation.

## 2. Finite variational existence

For each integer N >= 1 fix b_N=B. On the nonempty open domain of (b_0,...,b_(N-1)) with 0<b_n<1 and b_n+b_(n+1)<1 for every link n=0,...,N-1, minimize

    E_N = -sum_(n=0)^(N-1) log[b_n(1-b_n)]
          -sum_(n=0)^(N-1) log[1-b_n-b_(n+1)].

The constant reference tuple is feasible. Every summand is nonnegative, and if a tuple approaches the boundary of the domain at least one summand tends to positive infinity. More explicitly, on the sublevel E_N <= M each factor inside each logarithm is at least exp(-M), hence the sublevel is a closed subset of a compact box strictly within the domain. Taking M to be the energy of the constant tuple, the minimum exists and lies in the open domain. Strict convexity of the first sum and convexity of the second also imply uniqueness, although uniqueness is not needed. Differentiating with respect to the free variables yields (1) and (2) for 1<=n<N.

All right sides of these equations are positive, so each free b_n<1/2; the fixed b_N=B is also less than 1/2. If a free b_n<=1/10 then L(b_n)>=80/9, whereas each incident link has c>1/2-b_n>=2/5, and there are at most two incident links. The right side is at most 5, a contradiction. Thus all b_n>1/10. Each incident term 1/c is strictly greater than 1/(1-b_n) because the neighboring b is positive. Consequently (1) implies b_0<1/3, and (2) implies b_n<1/4 for 1<=n<N. These bounds also hold for the fixed final value with index N>=1. In particular every link satisfies 5/12 < c_n < 4/5. These compact, N-independent bounds will keep all denominators away from zero.

## 3. Alternation and a uniform contraction

Define d_n=b_n-B and z_n=(-1)^n d_n. Write

    lambda_n = 1/(b_n B) + 1/[(1-b_n)(1-B)] > 0,
    mu_n     = 1/(c_n C) > 0.

The exact reciprocal difference identities are

    L(b_n)-L(B) = -lambda_n d_n,
    1/c_n-1/C   = mu_n(d_n+d_(n+1)).

Subtracting the reference values in (1),(2) and alternating signs gives the finite linear comparison system (its coefficients depend on the minimizing tuple):

    (lambda_0 + mu_0) z_0 - mu_0 z_1 = 1/C;                 (3)
    (lambda_n + mu_(n-1) + mu_n) z_n
       - mu_(n-1) z_(n-1) - mu_n z_(n+1) = 0  (1<=n<N);  (4)
    z_N = 0.

If a negative minimum occurs at a free index, the left side in its equation is at most lambda_n times that negative minimum, contradicting the nonnegative forcing. Hence z_n>=0. A zero at an interior free index forces its adjacent values to vanish, since both coefficients of its neighbors are positive; propagating toward index zero contradicts (3). A zero at index zero itself contradicts (3) directly. Thus z_n>0 for n<N.

Moreover z_n<z_(n-1) for every 1<=n<=N. For n=N this is immediate. Otherwise if z_n>=z_(n-1), equation (4) gives

    mu_n (z_(n+1)-z_n) =
          lambda_n z_n + mu_(n-1)(z_n-z_(n-1)) > 0.

This strictly increasing positive step propagates all the way to z_N=0, impossible.

For interior free indices n>=1 we have lambda_n>16, since both b_n and B are less than 1/4; mu_(n-1)<24/5<5, since c_(n-1)>5/12 and C>1/2. Using z_(n+1)<=z_n in (4) gives

    (lambda_n + mu_(n-1)) z_n <= mu_(n-1) z_(n-1),
    z_n <= z_(n-1)/4.                                     (5)

Indeed mu/(lambda+mu)<5/(16+5)<1/4. The contraction also holds at the fixed endpoint z_N=0.

## 4. Infinite solution and distinct widths

Take a subsequence of the finite minimizers with N tending to infinity along which every fixed coordinate converges, by the usual diagonal subsequence argument in the compact interval [1/10,1/3]. Denote the limits by b_n and define a_n,c_n,d_n,z_n,lambda_n,mu_n as above. The closed bounds from section 2 ensure that all finite matching equations pass to the limit by continuity. In particular (1),(2),(3),(4) hold for every respective index. The limits satisfy z_n>=0 and (5). If z_0=0 then (5) implies z_1=0, contradicting (3); if any z_n=0 for n>=1, (4) and the nonnegative values force z_(n-1)=0, recursively contradicting z_0>0. Hence

    0 < z_(n+1) <= z_n/4 < z_n.

All b_n are distinct: they alternate on opposite sides of B, with strictly decreasing positive deviations. The same holds for all a_n. Put w_n=z_n-z_(n+1). These positive gaps strictly decrease, since w_n>=3z_n/4 while w_(n+1)<=z_(n+1)<=z_n/4. Also

    c_n = C - (-1)^n w_n,

so the c_n are all distinct.

The three families do not collide. The limiting boundary and interior equations with positive neighbors preserve the strict upper bounds b_0<1/3 and b_n<1/4 for n>=1, by the same comparisons as in section 2. Thus b_n<1/3 and a_n>2/3. Now z_0=b_0-B<2/15. For even n, C-w_n>1/2-2/15=11/30>1/3 and C-w_n<3/5<2/3. For odd n, w_n<=z_1<=z_0/4<1/30, so 1/3<C+w_n<3/5+1/30=19/30<2/3. Hence c_n lies strictly between 1/3 and 2/3.

There is a sharper lower bound than the one needed for compactness. For even n, b_n>=B>1/5. For odd n, b_n>=B-z_1>1/5-1/30=1/6. Therefore every width in each of the three families is in (1/6,5/6).

## 5. Tiling the half-strip

Let the width of a rectangle be its horizontal side and make its vertical side the reciprocal of its width, so it has area one. Start in [0,1] x [0,infinity) with two rectangles of widths a_0 and b_0 respectively, adjacent at the bottom. The upper boundary is a lower horizontal interval of width a_0 and a higher horizontal interval of width b_0. Their heights differ by L(b_0)=1/c_0.

Suppose that after step n the covered set is exactly the subgraph of a two-step upper boundary, with the lower interval of width a_n at height H, and the higher interval of width b_n at height H+1/c_n. The lower interval abuts one strip wall, and the higher abuts the other. The following three rectangles produce the next upper boundary.

* Divide the lower interval into an outer subinterval of width b_(n+1) adjacent to its strip wall and the remaining subinterval of width c_n adjacent to the high interval. Their sum is a_n.
* Place a rectangle of width b_(n+1) and one of width c_n directly above these subintervals starting at height H. The top of the c_n rectangle reaches height H+1/c_n, exactly the old high level.
* The c_n rectangle's top and the old higher interval together form a contiguous horizontal interval of width c_n+b_n=a_(n+1). Place the third rectangle of width a_(n+1) above it starting at height H+1/c_n.

The new upper boundary has the b_(n+1) part at height H+1/b_(n+1) and the a_(n+1) part at height H+1/c_n+1/a_(n+1). Equation (2) at index n+1 says that their difference is

    1/b_(n+1) - 1/c_n - 1/a_(n+1) = 1/c_(n+1)>0.

Thus the new high interval is the b_(n+1) part and the roles of the strip walls alternate. Every new rectangle is placed above the current covered set and the result is precisely the subgraph of the next upper boundary, with no gaps or interior overlaps. The new lower height exceeds the old one by 1/c_n+1/a_(n+1)>2. Induction therefore covers the entire half-strip. Its list of widths consists of each a_n, b_n, c_n exactly once. They are all strictly below one and mutually distinct, so the resulting rectangles are pairwise noncongruent even allowing rotations.

## 6. Tiling the plane and controlling all aspect ratios

Let U be the countable set of strip widths just constructed (individual rectangle widths, not the width of the whole strip). Every u in U is strictly between 1/6 and 5/6. Choose countably many scale factors s_j in (5/2,14/5), indexed by a countable enumeration of all desired strips in the two half-planes. Apply the area-preserving map diag(s_j,1/s_j) to a copy of the unit half-strip. Its rectangles have unordered side pairs {s_j u, 1/(s_j u)}.

We choose the scales one at a time. Within a new strip, two distinct u,v can give congruent rectangles only if s_j^2 u v=1, excluding at most countably many scales. For every previously selected scale t, congruence to any earlier rectangle excludes scales satisfying s_j u = t v or (s_j u)(t v)=1 for u,v in U. Again this excludes at most countably many values. Even after all prior strips and all their tiles are considered, the forbidden set is countable, so its complement in the open scale interval is nonempty. This guarantees global pairwise noncongruence, including any reciprocal collision within a strip. No rationality of the scales is claimed.

Use a bi-infinite ordered family of these adjacent half-strips to cover each of the two closed half-planes, reflecting vertically for the lower half-plane. The strip widths are at least 5/2, so the successive cumulative sums diverge in either direction and the strips cover the full horizontal extent. Their interiors are disjoint, and the original half-strip construction covers every strip.

Every horizontal side x=s_j u satisfies 5/12 < x < 7/3 < 12/5; the vertical side y=1/x is also in [5/12,12/5]. Thus both aspect ratios x/y and y/x are at most 144/25<6. To bound the perimeter, use

    (x-5/12)(12/5-x) >= 0
    => x^2 - (169/60)x + 1 <= 0
    => x+1/x <= 169/60.

Hence 2(x+y)<=169/30. The sides are uniformly bounded above and away from zero, so the tiling is normal. In particular it is locally finite: any tile meeting a compact set lies within a fixed bounded enlargement of that set, and the interior-disjoint tiles each have area one. This completes the proof.

## 7. Source, priority, and verification scope

* Original problem: D. Frettlöh, *Noncongruent equidissections of the plane*, [arXiv:1603.09132](https://arxiv.org/abs/1603.09132), final list of further problems (5), p. 7 of [PDF](https://arxiv.org/pdf/1603.09132). The hypothesis in that question is precisely pairwise noncongruent rectangles of unit area with a common upper bound on perimeter. This theorem establishes that condition, indeed with axis alignment and explicit bounds. Neither rationality nor a vertex-to-vertex condition is present in the original problem.
* Related question: R. Nandakumar, [MO 434341](https://mathoverflow.net/questions/434341/tiling-the-plane-with-mutually-non-congruent-equal-area-rectangles), Note 1 asks for bounds on length-to-width ratio. The unrestricted construction in answers is not a solution to the bounded problem unless its ratio is bounded. Frettlöh and Richter's later quadrangle results do not impose the rectangle condition.
* A targeted search on 2026-12-15 for equal-area pairwise noncongruent rectangle plane tilings of bounded perimeter/aspect ratio found the original problem, the unrestricted MO question and related general polygon results, not a proof of this bounded rectangle result. This is a scoped search, not an independent priority certificate. Do not mark the result verified before two independent nonauthor mathematical reviews and source/priority clearance.
* Formal arithmetic core: [NormalRectangle110.lean](../formal/NormalRectangle110.lean), exact Git blob 57c0df1764f0c286ce99998310edc35335f55a5d. All 15 declarations pass local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, followed by separate leanchecker replay; all use only propext, Classical.choice, Quot.sound. These are rational scalar identities/inequalities for the comparison argument, skyline algebra and quantitative bounds; no claim that the real minimization, diagonal compactness, countable scale selection or planar coverage are formalized. The manuscript proves these analytically. No numerical approximation is part of the proof.
