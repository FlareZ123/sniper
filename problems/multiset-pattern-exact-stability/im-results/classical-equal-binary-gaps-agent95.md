# General equal-binary avoidance and all-count endpoint-singleton theorem

Agent 95, 2026-12-09. New extension beyond literal Problem 6.3; independent review and broader priority pending.

## Theorem

Let p be any binary classical pattern with q copies of each of two ranks, q>=2. Then:

1. p is not 0-stable (every such pattern is avoidance-unstable).
2. If at least one endpoint positional run of p has length one, then p fails every fixed i-stability test, i>=0.
3. In particular every alternating pattern (AB)^q is unstable at every fixed i. Combined with the contiguous-rank theorem, this completes all binary patterns of length four with a repetition, and all unequal-multiplicity binary patterns by rank cloning.

For positive i, the remaining equal-binary cases are those with both ranks noncontiguous and both endpoint run lengths >=2. This theorem does not claim their classification.

The proof gives exact leading-degree polynomials in the abundant multiplicity M, via a bounded-gap interval lemma. The prior [contiguous-rank proof](classical-equal-binary-runs-agent95.md) treats the cases in which either rank has just one run. We assume both have at least two runs below.

## 1. Gap framework and the interval lemma

Normalize rank names A<B. Reversal and complementation preserve i-stability, so take p beginning with A. Use n rare ranks with q copies each, plus one abundant rank X with M copies. Set N=nq. Let U (size u) be rare ranks above X, and L (size l=n-u) those below. Delete all X from a word to obtain v of N rare positions and gaps indexed 0,...,N. Gap g_j is the X population after position j (before position j+1).

An occurrence using X and one rare label R must use all q copies of R. If R is in U, X serves A; if R is in L, X serves B. The runs of X in the required binary pattern occur in specified intervals between successive R positions, possibly including the prefix or suffix. If the run lengths are d_1,...,d_h, its contribution is product_j binom(T_j,d_j), where T_j is the X population of the corresponding interval. Since every occurrence uses a pair of labels, total occurrence count is the sum of these X-containing contributions and the rare-only count delta(v).

For a word of fixed count i, select one deficient interval T_j<d_j from each R whose contribution is zero. For every R with positive contribution, select all its required intervals; each has d_j<=T_j<=i+d_j-1. Thus each selected interval has population bounded by i+q-1, and every gap in their union is bounded independently of M.

**Interval lemma.** Suppose some intervals have been selected for each rare rank, each between successive copies of that rank or the word boundaries. Let J be their union of gaps and e the total number of selected intervals. If J does not cover all gaps, then |J|>=e. When there is one selected interval per rank and |J|=n, the following structure is forced:
- all prefix-selected ranks P have their first copies in the first |P| rare positions, one each;
- all suffix-selected ranks S have their last copies in the last |S| rare positions, one each;
- each other selected interval is an isolated singleton gap between adjacent copies of its own rank.

Proof: decompose J into maximal consecutive components of gaps. Each selected interval lies in one component. For a fixed label, its selected intervals are edges of the path on its q positions with the two exterior boundary vertices 0,N+1 added. A component containing e_R selected edges for that label has at least e_R+1 distinct endpoints, and these are finite rare positions except possibly an exterior vertex of the component. Different labels have disjoint finite endpoints. For an interior component of length d gaps, there are at most d+1 finite endpoint positions, so d>=sum e_R + (number of participating labels)-1 >=sum e_R. For an exterior component not covering both boundaries there are at most d finite endpoints; each participating label contributes at least e_R finite endpoints, so d>=sum e_R. Sum over components. In the one-interval-per-rank equality case, an interior component must contain exactly one interval of length one. An exterior component can contain only intervals touching that exterior, since an internal interval contributes two rather than one finite endpoints. Equality forces all endpoint positions in that component to be precisely the selected first (or last) copies. QED.

If J covers all gaps, M is bounded by the sum of the finitely many selected interval bounds; ignore such words for large M. Every exact-i word otherwise has >=n bounded gaps. A positive X-containing contribution requires selecting >=2 intervals, since both roles have at least two runs. Thus it forces >=n+1 bounded gaps. Likewise, any word admitting two different minimal selections (one deficient interval per rank in each, each with union size n) has at least n+1 bounded gaps in the union of their selections, or bounded M. Therefore all nonminimal configurations and overlaps of different minimal choices contribute O(M^(N-n-1)): there are finitely many rare words, choices of intervals, and assignments to bounded gaps, while the remaining gaps have stars-and-bars count of degree at most N-n-1.

Consequently the coefficient of M^(N-n) in the exact-i count is obtained by summing only the equality configurations of the interval lemma, with all X-containing contributions zero and rare-only count delta(v)=i. Every valid assignment to the n bounded gaps leaves N+1-n free gaps and contributes leading coefficient 1/(N-n)!. This also proves the full asymptotic with error O(M^(N-n-1)), whether or not its leading coefficient vanishes.

## 2. Counting minimal configurations

Put b0=1/(q-1)!. For each internally selected rank, the selected pair of adjacent rare copies contracts to one distinguished copy, leaving q-1 copies of that rank. For each permitted internal gap index j, its required X-run length d_j gives d_j choices for the deficient X population (0,...,d_j-1). The sum of these lengths is q minus the lengths of that role's exterior runs. Its normalized internal weight is therefore this sum times b0.

Each prefix-selected rank loses its first copy from the middle word and each suffix-selected rank loses its last. The middle word (after contraction of internal pairs) has q-1 copies of every rare rank, length N-n. For a group of t prefix-selected ranks with required prefix run length a, let

    G_t^P(z) = sum_{pi,w} z^{delta(pi w)},

where pi is a permutation of the t ranks, w has q-1 copies of each, and delta is the number of rare-only p occurrences (each pair uses all its copies). Define

    g_t^P(z) = binom(a+t-1,t) G_t^P(z) / (t(q-1))!.

The binomial counts nondecreasing cumulative X prefix populations in [0,a-1], independent of the orders pi,w. Set g_0^P=1. For a suffix group define g_t^S analogously with the appropriate required suffix length b and rare word w pi.

If a>=2, delta(pi w)=0 always: the first A-run (or required opposite label before the first matching rare rank) needs at least two copies, whereas the prefix has only one copy of each label. Thus, for the prefix cases below,

    g_t^P(z) = a(a+1)...(a+t-1) b0^t       (constant in z).

The analogous assertion holds for suffix length b>=2. If a=1, p begins AB and removing its first two positions gives a binary pattern p' with q-1 copies of each. For two ranks R<T in the prefix group, a rare-only occurrence is exactly the condition R before T in pi and middle projection onto R,T equal to p'. Hence g_t^P=G_t^P/(t(q-1))!. For suffix length one the reversed word yields the corresponding prefix description.

**Monotonicity lemma for a=1.** Coefficientwise,

    g_(t+1)^P(z) >= b0 g_t^P(z),

strict at degree i whenever t>=1 and [z^i]g_t^P>0. To prove it, add a new largest rank C to each pair (pi,w). Insert C first in pi and its q-1 copies arbitrarily into w. No new p occurrence can involve C: a lower rank would need to precede C in pi. There are exactly binom((t+1)(q-1),q-1) distinct insertions, giving the weak inequality after normalization. For strictness insert C last in pi instead and all its copies at one end of w, choosing beginning or end so that the middle two-rank projection differs from p'. The two projections C^(q-1)R^(q-1) and R^(q-1)C^(q-1) are distinct, and the same choice works for all old ranks R. No new occurrence, and this insertion was not counted before. All constructions are injective by deleting C. For every i>=1 there exists t with positive degree-i coefficient: take t=2i, arrange consecutive rank pairs in descending pair order in pi but ascending within each pair, and concatenate a copy of p' for each pair in w. Cross-pair occurrences are impossible by prefix order, and each pair contributes one. For i=0 take t=1. Reversal proves the suffix analogue when its endpoint run length is one.

## 3. Opposite endpoint ranks: p starts A and ends B

Write a for first A-run length and b for last B-run length. U labels (above X) may be prefix-selected or internally selected, with internal weight c_U=(q-a)b0. L labels may be suffix-selected or internally selected, with internal weight c_L=(q-b)b0. Let P subset U and S subset L be the selected exterior groups.

Rare-only occurrences separate between P and S:
- Among two U labels R<T, the high label T plays its matching role. If internally selected, its required opposite-label interval is an adjacent pair of T copies and contains no R, so no p. If prefix-selected, its first copy is in the initial P boundary, and p starts with R before it; R must also belong to P.
- Among two L labels R<T, the low label R plays its matching role. If internally selected, no p. If suffix-selected, p requires T after its last copy, hence T must also belong to S.
- Across L<U, both roles match their assignments; if either is internally selected, no p. Otherwise lower rank belongs to S and upper to P, but its first copy follows the upper rank's first copy, contradicting p starting with the lower rank.

Thus delta(v) is the sum of the P-only and S-only counts. For fixed P,S orders and contracted middle subwords, the other internal ranks contribute arbitrary q-1 copies in the middle; the interleaving count divided by (N-n)! is the product of reciprocal group factorials and b0 per internal rank. Expanding each distinguished pair at its chosen ordinal is unique. Summing choices and deficient populations, the leading coefficient polynomial (whose degree-i coefficient is the coefficient of M^(N-n) for exact count i) is

    B_u^P(z) B_l^S(z),

where B_u^P=sum_{t=0}^u binom(u,t) c_U^(u-t) g_t^P, and B_l^S similarly uses c_L,g_t^S.

Compare X smallest (u=n,l=0) with X just above the smallest rare rank (u=n-1,l=1). Since B_1^S=c_L+b*b0=q*b0, their leading polynomial difference is

    B_n^P-q*b0*B_(n-1)^P
      = sum_{t=0}^{n-1} binom(n-1,t) c_U^(n-1-t)
                    (g_(t+1)^P-a*b0*g_t^P).

If a>=2, this difference is strictly positive in degree zero for n>=2, by the rising-factorial formula. If a=1, it is coefficientwise nonnegative and strictly positive at every prescribed i for some n (take n=t+1 with the positive coefficient from the monotonicity lemma). Thus avoidance always fails, and all positive counts fail when a=1. When b=1 instead, reverse and complement p to return to the first-run length-one case.

## 4. Same endpoint rank: p starts and ends A

Write a,b for the initial and final A-run lengths. Compare X smallest with X largest. When X largest, all rare ranks play A and can only be internally selected (X's required B runs are all internal). Every potential rare-only pair has its low label in a matching internally blocked role, so no rare-only occurrence. The leading polynomial is constant (q*b0)^n.

When X smallest, all rare ranks play B; each can be prefix-selected, suffix-selected, or internally selected, with internal weight c=(q-a-b)b0. For two rare ranks R<T, the high label T's matching internal selection forbids p. If T prefix-selected, p starts with R before T, forcing R into the P boundary group; if T suffix-selected, p ends with R after T, forcing R into the S group. Thus rare-only counts again separate into P and S. The leading polynomial is

    sum_{t+s<=n} [n!/(t!s!(n-t-s)!)] c^(n-t-s) g_t^P(z) g_s^S(z).

At degree zero, g_t^P(0)>=(a*b0)^t and g_s^S(0)>=(b*b0)^s, strictly for t or s>=2: use rising factorial for endpoint length>=2, and the monotonicity lemma (or reversed version) for length one. Hence the coefficient exceeds

    (c+a*b0+b*b0)^n = (q*b0)^n

for n>=2, using e.g. the term t=n,s=0 for strictness. This proves avoidance instability.

For positive i, if a=1, choose all n=t ranks prefix-selected and the positive degree-i construction of §2. The X-smallest leading coefficient is positive while the X-largest coefficient vanishes. If b=1 use reversal and suffix instead. This proves all positive counts when either endpoint run is a singleton.

## 5. Evidence and limits

The [literal diagnostic](../sims/BinaryGap95.py) enumerates all rare words for six patterns and n=2,3 where feasible, all choices of one required interval per rare rank, and all bounded-gap assignments when the union size is n. It compares each exact rational leading polynomial with the formulas above, with 20 comparisons PASS. The interval/monotonicity arguments are all-order analytic; diagnostic is not a premise.

Together with the contiguous-rank result, this settles avoidance for every equal binary pattern, and every fixed count for all alternating patterns, all patterns with a singleton endpoint run, and all patterns with a contiguous rank. The remaining positive-count problem is now precisely both ranks noncontiguous and both endpoint run lengths >=2. At the minimal bounded-gap level all rare-only counts in those cases are zero, so a higher-order analysis or a different witness is needed. No original verified-count increment.
