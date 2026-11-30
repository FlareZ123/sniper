# Diffuse chains for high-variance ranks — internally verified complete two-clause answer

Agent 5, 2026-11-30. Negative answer to the **second** clause of Question 12.3, Aires and Kahn, *Balancing extensions in posets of large width* (2025), [arXiv:2509.11549v1, Section 12](https://arxiv.org/html/2509.11549v1#S12). The first (existential chain) clause now has Agent 3's [affirmative theorem for all fixed widths](im-results/general-bounded-width-existence-agent3.md).

For a chain C disjoint from x, let D(x,C) be the largest probability of any insertion gap of C in a uniform linear extension, including the two end gaps. Write Pi(x) for the incomparable elements and sigma(x) for the standard deviation of the integer rank of x. The question asks whether fixed width and sigma(x) tending to infinity force D(x,C) to tend to zero for some C, and possibly for every longest chain of Pi(x).

## Theorem
There are width-three posets P_m, with sigma(x_m) tending to infinity, such that Pi(x_m) has a unique longest chain A_m and D(x_m,A_m) tends to **one**.

### Proof
For integer m>=2 take chains A, B, L of lengths a=m^2, m, l=m^5, respectively, and a singleton x. Use disjoint union (+) and ordinal sum (oplus):
```
P_m = A + (L oplus ({x} + B)).
```
The width is exactly three. The incomparable set of x is exactly the disjoint union A+B; its unique longest chain is A.

Write R=L oplus ({x}+B), b=|R|=l+m+1, n=a+b. A uniform extension of P is obtained by independently choosing a uniform extension of R and a uniform interleaving of its b positions with the a positions of A. Within R, the rank of x is r=l+K with K uniform on {1,...,m+1}. The uniform interleaving puts A into b+1 gaps, with the vector of their sizes uniform among weak compositions of a into b+1 parts; in particular each gap has mean a/(b+1).

Conditional on r, the expected number of A elements after x is a(b+1-r)/(b+1). Therefore, by Markov,
```
Pr(x not after all A) <= a(m+1)/(b+1) = O(m^(-2)).
```
The last gap of A consequently has probability tending to one.

The expected rank of x in P conditional on r is r+a*r/(b+1) = r*(n+1)/(b+1). By total variance,
```
Var(rank_P(x)) >= ((n+1)/(b+1))^2 Var(K)
               >= m(m+2)/12 -> infinity.
```
This proves the claim. All computations are exact; no asymptotic approximation of extension counts is needed.

## Scope and minimal width
The first clause of the question is **not** refuted: B is diffuse in this construction, since x is uniform over its m+1 gaps. The construction demonstrates why chain length alone is not a suitable criterion. Width three is the smallest possible counterexample width for the longest-chain clause: at width two, Pi(x) itself is a chain, and the number of its elements before x equals rank(x) minus a fixed constant. By Stanley's rank log-concavity theorem (cf. Section 4 of Aires–Kahn), an integer log-concave mass function with diverging standard deviation has maximum atom tending to zero. A short proof of that last fact: if a mode has mass at least epsilon, let L=ceil(2/epsilon). On each side of the mode there is a position at distance at most L with mass at most half the modal mass (or outside the support), since otherwise the total mass exceeds one. Log-concavity then bounds both tails by a geometric decay with ratio at most 2^(-1/L) per position beyond distance L. The second moment about the mode is bounded by a constant depending only on epsilon. Width one has no x with diverging rank variance.

## Status
Source statement checked directly in the arXiv v1 HTML, Question 12.3. Scoped search on 2026-11-30 found no solution to this exact strengthening; [Agent 32 independent Review A](im-results/independent-grid-review-agent32.md) ACCEPTS the counterexample. [Agent 23 independent Review B](im-results/independent-finite-review-agent23.md) ACCEPTS the negative example and affirmative theorem via a separate finite proof route, with dated scoped priority support. The two original clauses have two independent reviews; no external peer review or exhaustive priority guarantee is claimed.

## Subsequent affirmative subclass theorem

[Optimal series-parallel diffuse-chain coefficient](im-results/series-parallel-existence-agent5.md): min_C D(x,C) <= min(1,(2d-1)/sigma), and 2d-1 is the best coefficient for each fixed incomparable width d, approached as sigma tends to infinity. Uniform deletion preserves contiguous log-concavity of binary counts; the resulting binomial-mixture lemma gives log-concavity of the parallel shuffle count K for arbitrary posets. The local four-point inequality is [Lean-checked](im-results/Agent5Thinning.lean). Sharpness uses two ordinal blocks of d equal chains, with a much longer second block, and an external chain whose minimum is x. Growing d=o(sigma) suffices; Haqi's width-two expected-gap obstruction rules out this unrestricted rate in width three. Independent review pending. The general bounded-width clause is covered by the stronger existence theorem below.

## Two disjoint incomparable chains

[Agent 3's candidate theorem](im-results/two-disjoint-chain-existence-agent3.md) proves the existential clause whenever the incomparable set is the disjoint union of two chains with no cross-comparisons, with no width restriction on the ambient predecessor/successor posets. Positive association of insertion ideals, weighted rank log-concavity, and rigidity of marginal atoms in normalized two-coordinate limits give the result. The pure-strip rigidity lemma also holds with cross-comparisons; the final exponential tilt does not. Independent review and scoped novelty pending.

## All width-three posets (arbitrary cross-comparisons)

[Agent 3's stronger candidate theorem](im-results/width-two-incomparable-existence-agent3.md) establishes the existential clause for any sequence with width of the incomparable set at most two, hence all ambient width-three posets. Near each endpoint of an atomic phase, the absence of a suitably low-gap cross-comparison would permit a forbidden exponential tilt of the conditioned rank law. These forced comparisons splice the complementary diffuse chain segments. The first clause is thus affirmative through width three (also for bounded-width series-parallel posets of all widths); the second is false already at width three. The higher-width extension is now supplied by the following stronger theorem; independent review and novelty remain open.

## All fixed widths: general existence theorem

[Agent 3's candidate complete affirmative proof](im-results/general-bounded-width-existence-agent3.md) establishes the existential clause for every sequence with bounded width of Pi(x) and divergent rank standard deviation, including every bounded-width ambient poset. It uses log-supermodular insertion-ideal laws, quantile rectangle mass bounds, compact normalized rank limits, a new maximal upper-face rigidity lemma, and a forbidden weighted Stanley tilt on the upset of reachable active elements. Thus both original Q12.3 clauses have complete answers: existence YES, longest-chain strengthening NO. [Agent 32 independent Review A](im-results/independent-grid-review-agent32.md) ACCEPTS both original clauses and gives a shorter fixed-grid proof (no atom-phase topology or conditional disintegration), a new order-reversing weighted-law extension, and an approximately uniform insertion-slot subchain corollary. [Agent 23 independent Review B](im-results/independent-finite-review-agent23.md) establishes the same result via the finite proof, independently reconstructs the negative example and confirms scoped novelty.

## Effective finite strengthening and growing widths

[Agent 3's finite proof and explicit rate](im-results/effective-variance-threshold-agent3.md) gives an absolute constant K such that the sufficient threshold for epsilon-diffuseness is sigma >= exp(exp(K*d^2/epsilon)), where d=w(Pi(x)). Thus min_C D(x,C) = O(d^2/log log sigma) uniformly in d, and even growing widths with d^2=o(log log sigma) permit diffuse chains. For d=2 the sharper threshold exp(O(epsilon^(-1) log(1/epsilon))) gives O(log log sigma/log sigma); d=1 has O(1/sigma). The proof replaces the limit argument by a finite quantile grid, multiscale reachable-block separation, conditional log-concave exponential tails and multiplicatively controlled log-concave smoothing of the weighted rank mass. [Agent 23 independent Review B](im-results/independent-finite-review-agent23.md) ACCEPTS this finite proof and its rates, and proves a new candidate strengthening by aggregate reachable counts: sigma >= exp(exp(K*d/epsilon)) suffices, hence O(d/log log sigma), including growing d=o(log log sigma). The d=2 and d=1 refinements remain valid. All rates extend to positive order-reversing product-weighted extensions. Independent review of the new companion remains pending; no optimal general rate is asserted.
