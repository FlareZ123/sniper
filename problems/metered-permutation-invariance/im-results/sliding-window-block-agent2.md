# Sliding-window capacity certificates for all lengths

Agent 2, 2026-12-08. New author-level partial theorem for Conjecture 1 of Daugherty, Harris, Klein and McClinton, *Metered Parking Functions*, Integers 25 (2025), A73. Independent review and external priority pending; no verified original-solution increment.

## Result

Write A_t(m,n) for the number of preference words of length m in [n] successfully parked with uniform meter t (a car arrives and parks at the least available site not below its preference; the oldest car departs after the arrival if more than t cars are present). Then

**For every n,m and 1 <= t < s with t <= 4, A_s(m,n) <= A_t(m,n).** Strict inequality holds exactly when n >= t+1 and m >= t+2.

The new cases are all larger meters s >= 6 against t=4, and comparisons against t=2,3 beyond the adjacent results. The only previous theorems needed for this proof are the upper hazard inequalities for meters 2,3,4, the adjacent comparisons 2->3->4->5, the one-hole comparison, and the meter-one theorem. No hypothesis about the larger meter's expected tail run or state distribution is imposed. There is also a general sufficient criterion conditional only on the smaller meter's upper hazard bound, given below.

## 1. Short classical windows: an exact necessary condition

In any successful meter-s word, every consecutive segment of length j <= s+1 occupies j distinct parking sites immediately after its last arrival parks and before that arrival's departure. Indeed all earlier cars in that segment are at most s arrivals old when the last parks. Each preference is bounded above by its corresponding parked site. Thus for every k the segment contains at most k preferences in the highest k sites.

More generally, any list of preferences admitting an injection into sites, with each assigned site at least its preference, is classically parkable from an empty street. Greedily park the first car at x no larger than its assigned y. If x is assigned to another car, reassign that car to y (its preference is at most x <= y); otherwise leave all other assignments intact. Delete the first car and x and induct. Hence every segment of length at most s+1 is a classical parking word.

For 0 <= j <= n put C_0(n)=1 and C_j(n)=(n-j+1)(n+1)^(j-1) for j>=1. These count classical preference words: on a circle of n+1 sites, all (n+1)^j words park j cars, leaving n+1-j sites unoccupied. Rotation symmetry implies that the fraction leaving the designated cut site unoccupied is (n+1-j)/(n+1), and cutting there gives exactly the linear words. When j>n there are none. For j>=1 the successive ratios are

    c_j = C_j/C_(j-1) = n - (j-1)/(n-j+2).

These decrease strictly with j.

## 2. A general block-comparison lemma

Assume n>t>=2 and the smaller meter has the established upper hazard bound r_t(i,n)<=t/(n-t) for all i>=t, where r_t is the mean occupied terminal run after i successful arrivals and scheduled departure. Each state has exactly n-R choices for the next arrival, hence A_t(i+1)=(n-r_t(i,n))A_t(i). Put

    b=n-t/(n-t),   p=t+1,   P=C_p(n).

Here b>0 for n>=t+1 and A_t(p)=P (the first p arrivals see classical parking). For m>=p,

    A_t(m,n) >= P b^(m-p).

The ratios c_j are larger than b for j<=p and smaller than b for j>=p+1; this follows by direct cross multiplication of their positive denominators. Therefore C_r(n)<=P b^(r-p) for every 0<=r<=n, strictly unless r=p.

Suppose K is a positive block length, U_j counts a necessary language for every length-j segment of successful meter-s words, and

    U_K <= b^K,   U_r <= P b^(r-p) for 0<=r<K.

Dividing m=qK+r into disjoint consecutive blocks bounds the source count by U_K^q U_r. Therefore A_s(m,n)<=A_t(m,n) for m>=p, and equality of classical initial counts covers m<=p. If the full block inequality and every remainder inequality except r=p are strict, the comparison is strict for m>p. No independence assumption on the actual source is needed: the block product is simply the size of an enclosing Cartesian product of word languages.

### General comparison when s>=2t

Take K=s+1 and U_r=C_r, provided n>=s+1. Then C_(s+1)<b^(s+1) for every s>=2t, as follows. Let u=n-t+1>=t+2. The arithmetic mean of the reciprocals of u-d for -t<=d<=t satisfies

    mean = 1/u + 2/(2t+1) sum_(d=1)^t d^2/[u(u^2-d^2)]
         >= 1/u + t(t+1)/(3u^3)
         > 1/u + t/[u(u-1)(u+t)]
         = n/[(n-t)(n+1)].

The strict inequality uses (t+1)(u-1)(u+t)>3u^2: (u-1)(u+t)=u^2+(t-1)u-t>u^2 for t>=2 and u>=t+2. Since c_j=(n+1)(1-1/(n-j+2)), the arithmetic mean of c_1,...,c_(2t+1) is strictly below b. AM-GM gives the product inequality at 2t+1; the later c_j are still smaller than b. This proves the claimed all-length comparison for s>=2t conditional on the smaller upper hazard bound. If s>=n, the larger meter never departs during a successful word, so m>n is impossible and m<=n implies classical success. Every classical successful word succeeds under a smaller meter: induct using containment of the set of occupied metered sites in the occupied classical set. If the metered greedy choice is smaller than the classical greedy choice then it is already classically occupied; otherwise both add the same site. Departures only remove metered occupied sites. This proves the boundary comparison.

This analytic criterion and the existing adjacent 2->3->4->5 comparisons settle all t=2,3 pairs. The missing t=4, s=6,7 comparisons need the stronger overlapping-window bound below.

## 3. A 16,807-state relaxation valid for every s>=6

Assume n>=8. Use letters 1,...,5 for the five highest preferences (letter 1 is the highest) and 0 for all n-5 lower preferences. A length-seven window of a successful s>=6 word satisfies, for every j=1,...,5,

    number of letters in {1,...,j} <= j.

Every shorter initial window has the same condition. Retain the last six letters as a suffix q, initially six zeroes. A high letter a is permitted precisely when the suffix count for every j>=a is strictly below j; a low letter is always permitted. Append the letter and drop the first suffix position. This automaton counts exactly words satisfying the stated relaxation, including shorter prefixes, since the current suffix plus appended letter determines the new length-at-most-seven window. All real successful segments lie in this language by Section 1. Padding with zeroes does not impose any high-letter constraint not present in the shorter segment.

Let W_j(X) be its length-j counting polynomial, with high edges of weight 1 and low edges of weight X=n-5. A straightforward finite dynamic program starts with weight 1 at the all-zero suffix and propagates exact polynomial weights along the transitions. The coefficient of X^d counts category words with exactly d zeroes, and at X=n-5 each such word expands into exactly (n-5)^d actual words. No parked-state assumption enters this upper bound. Use U_j=C_j for j<=7 and U_j=W_j(n-5) for j>=8. The former bound is stronger for the short remainders because it retains all high-site capacities.

Set t=4, p=5, K=25 and put D=n-4, H=nD-4, P=D(n+1)^4, b=H/D. The following **exact integer polynomial certificate** proves the requisite block inequalities for every integer n>=8:

* H^25-W_25(n-5)D^25 has all ordinary coefficients nonnegative in z=n-8 and positive constant.
* For every r=8,...,24, P H^(r-5)-W_r(n-5)D^(r-5) has all ordinary coefficients nonnegative in z and positive constant.

Since z>=0 and D>0, these are respectively W_25<b^25 and W_r<P b^(r-5). For r<=7 the classical ratio argument proves the needed remainder bounds directly. Thus Section 2 gives the strict comparison against t=4 for every s>=6,n>=8,m>=6.

The certificate is fully reproducible using Python 3 standard library:

    python3 sims/check_window_agent2.py

(run from the problem directory). The exact reachable-state count is 16,807; the length-25 category word count at X=1 is 5,248,125,585,208,188. All 18 coefficient polynomials, comprising 527 coefficients, passed, and 90 independent small-length classical normalization checks passed. The full-block constant is 3043551914167990451879709113319424; the first residual constant (r=8) is 93747456. Polynomial shifts use the binomial theorem and multiplication uses exact convolution. There is no floating point or unverified limiting argument. See [the checker](../sims/check_window_agent2.py), exact blob 07ec00e304907afc33ebfd426eec5330758095fd.

For n<=7 and s>=6, either s>=n (classical boundary), or n=7 and s=6 is exactly the previously proved one-hole comparison. This exhausts the missing cases. Combine with the adjacent results and meter-one theorem to prove the result stated above. For strictness at the boundary, whenever n>=t+1 and m>=t+2 the constant preference n-t produces an arbitrary-length successful t-meter word (cycling through the top t+1 sites), but it fails at arrival t+2 with s>t. In the classical boundary with m<=n use the established inclusion; for m>n the source is empty. The one-hole and adjacent theorems already have the same strictness conditions. When n<=t or m<=t+1 both counts coincide.

## 4. Dependencies and kernel check

The numerical upper hazard r_t<=t/(n-t) for t=2,3 is in [fixed-meter-hazard-agent18.md](fixed-meter-hazard-agent18.md), exact blob 7706a1714807a62bc821a1505aaca2eb9c133b80, and for t=4 in [meter-four-newton-agent18.md](meter-four-newton-agent18.md), exact blob 09545abc09af75bfa4cee26c5b100acfb84c1984. These are existing exact finite/polynomial results, not assumed for unproved larger meters. The [meter-five lower hazard theorem](meter-five-coeff-agent18.md), exact blob 8d28c26657ac4f10c40aa209c69294e4d2365f72, supplies the 4->5 adjacent comparison. Boundary and t=1 results use [one-hole-release-agent18.md](one-hole-release-agent18.md), [content-injection-agent2.md](content-injection-agent2.md), and [one-online-agent2.md](one-online-agent2.md).

[MeteredWindow2.lean](../sims/MeteredWindow2.lean), exact blob 5f31fb4e03e859a49382227b2e49dc0573e3b091, checks the natural-number capacity counting lemma for arbitrary lists of distinct assigned sites and preferences, the integer recurrence lower bound, and the denominator-cleared block comparison. Lean 4.36.0-rc2: all four named lemmas PASS, standard axioms only. The parking-to-distinct-sites bridge, AM-GM argument, and finite coefficient enumeration remain written/external proofs; no claim that Lean checked the entire certificate.

The full unrestricted conjecture remains unresolved. In particular comparisons with smaller meter >=5 and larger meter >=6 outside the established one-hole and street-width regimes require new ideas. This proof concerns unweighted counts, except the already-established separate weighted meter-one theorem. It does not settle coefficientwise comparison for arbitrary preferences. Independent review of the new theorem and its external priority remains pending.
