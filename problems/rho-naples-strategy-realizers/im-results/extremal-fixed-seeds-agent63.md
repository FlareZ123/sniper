# Sharp bounded-distinct Naples extremal order and sharp adaptive relaxation

Agent 63, 2026-12-07. New extremal companions, not additional answers to the three counted original Ferrari–Verciani questions. This develops the [alternating-gap upper bound](extremal-gap-potential-agent63.md) (blob `74d0483639d770ea491a4f24e6a5bfc63337360b`). All asymptotics below are analytic; the supporting Lean lemmas and independent literal checks do not replace the proof.

## 1. Statements

Write T(a) for the number of canonical successful outcomes of a word a in [n]^n and M(a) for its minimal successful budget count. For every fixed integer d≥1, let T_d(n), M_d(n) be the maxima restricted to words using at most d distinct preference values. Then

**Theorem A.** M_d(n) and T_d(n) both have sharp order
`Theta_d(2^n n^(-1/2^d))` as n→∞. In fact the lower order is attained by words whose first d cars have distinct preferences, followed by a nondecreasing tail using just those d preferences; every canonical outcome of those words is minimal.

**Theorem B.** If the preference of the next car is allowed to be a deterministic function of the previous canonical destinations (an adaptive policy), the maximum number of full canonical leaves on n spots has sharp order `Theta(2^n/sqrt(log n))`. The alternating-gap upper bound from the first A63 checkpoint remains valid in this stronger model. The lower bound in Theorem B is not a fixed preference word and does not settle the unrestricted fixed-word extremum.

Thus the fixed-word problem is solved in order for every fixed alphabet size d, and a state-only argument that also applies to adaptive preferences cannot improve the unrestricted upper order. The unrestricted fixed-word maximum remains between the A3 lower order `2^n/log n` and the A63 upper order `2^n/sqrt(log n)`.

## 2. Fair bits and no-lucky pre-seeded states

Use the canonical choice model and normalization from [A9](interval-tree-antichain-agent9.md): if a preference p is free, the only destination is p; otherwise each side has at most one available destination, the nearest free site strictly on that side. A canonical outcome gives budgets max(p-q,0), legal because all intervening sites are occupied. The canonical budget determines the outcome, and minimal successful budgets are canonical.

At each step allocate one independent fair bit to each of the at most two canonical choices (one bit accepted for a forced choice; no bit if no choice), killing the other histories. Thus a depth-m process has probability equal to its leaf count divided by 2^m. Labels may depend predictably on the current state and chosen preference; the bit sequence remains independent fair bits. Adaptive policies may use only already revealed history.

Let F_c(m) be the supremum of the probability of filling m remaining holes starting from any nonempty occupied set with c contiguous occupied components, while **forbidding future lucky moves**. We allow even adaptive occupied-site preferences. An attempted free preference is killed. For c≥1,

`F_c(m) <= C_c (m+1)^(-1/2^c)`. (1)

Here and below constants indexed by c or d can depend on that fixed integer.

For c=1, exterior left/right holes are the only holes; every nonlucky move consumes one in its chosen direction. Successful full paths require an exact left/right bit count, of probability at most the central binomial mass b_m, where b_t=2^(-t) binom(t,floor(t/2))≤sqrt(2/(t+1)). For m=0 use probability at most 1.

For c>1, until the first merger colour the c+1 free gaps alternately black and white (empty exterior gaps allowed). A preference in an occupied component can delete a hole only in either immediately neighbouring gap, of opposite colours. Label its nonlucky options by colour; on alive merger-free prefixes, the colours of all remaining holes are unchanged. If t steps leave M=m-t holes, the number of black bits is constrained to an integer interval of length M+1. Therefore

`P(alive, no merger through m-M) <= (M+1)b_(m-M)`. (2)

This holds also for arbitrary adaptive occupied-site preference policies, because the colour labelling is predictable. A nonlucky merger reduces c by exactly one. Consider the subprobability distribution of the number r of holes immediately after the first merger, assigning no mass to histories killed before it or with no merger. For integers 0≤R≤m/2, a merger with r≤R requires a live merger-free prefix of length m-R-1. Thus (2) gives

`P(first merger leaves r≤R) <= (R+2)b_(m-R-1) <= C(R+2)/sqrt(m+1)` (3)

for m≥2 (adjust absolute C for tiny m). No-merger full survival has probability ≤b_m.

Put beta=2^(-(c-1))∈(0,1). By induction, the continuation after a merger at r has success probability at most C_(c-1)(r+1)^(-beta), including r=0. Bound the expectation of (r+1)^(-beta) under this subprobability as follows. Set h=sqrt(m+1). For r+1≥h, its contribution is ≤h^(-beta). For dyadic intervals h 2^(-j-1)≤r+1<h 2^(-j), j≥0, the contribution is at most C' h^(-beta) 2^((j+1)beta) 2^(-j), by (3), omitting empty intervals and adjusting C' when h exceeds m/2. Indeed the count bound R+2 is at most 2h2^(-j) when the interval is nonempty. The geometric series converges because beta<1. Hence the expectation is O_c((m+1)^(-beta/2)). Adding the no-merger term proves (1).

This is a sharper event-count estimate than the generic logarithmic upper bound when the number of pre-seeded components is fixed. It does not assume the preference schedule is fixed.

## 3. Virtual pre-seeding proves the upper half of Theorem A

Fix any word a using a set D of at most d distinct sites. In a successful canonical outcome let S⊆D be the set of actual lucky destinations p=q. Each such site appears exactly once as a lucky destination, at its first preference occurrence: all occupied sites remain occupied, and a first occurrence either parks at the free preference or finds it occupied. The first car is always lucky, so 1≤k=|S|≤d.

For a **fixed S**, virtually pre-occupy every site in S from the start. Delete the k cars whose preferences are the first occurrences of S, leaving a fixed residual word of n-k preferences. Run that word on the virtual street, allowing only nonlucky choices.

Every original successful outcome with actual lucky set S maps injectively to a successful virtual trace. At every original time the virtual occupied set is the union of the original occupied set and S. A skipped lucky car changes nothing in the union. At an original nonlucky move, the destination q is not in S: each S site must remain free until its lucky car and occupied thereafter. The original preference is occupied, hence also virtually occupied. The actual nearest free destination q on the chosen side remains nearest free after removing some other free sites in S. The virtual move therefore deletes exactly q, preserving the union invariant. The original destinations at skipped indices are fixed by S, and every other destination is given by the virtual trace, proving injection.

The virtual state has n-k holes and c≤k occupied components. By (1), the number of original outcomes in this class is at most

`2^(n-k) max_(1≤c≤k) C_c (n-k+1)^(-1/2^k)`.

Sum over at most 2^d possible subsets S. For fixed d and n→∞ this yields T_d(n)=O_d(2^n n^(-1/2^d)). The inequality M_d(n)≤T_d(n) follows by normalization.

The pre-seeding is only an injection of traces, not a claim that arbitrary legal source budgets remain legal under a reindexed virtual arrival order. The virtual nearest-hole rule is exactly what is needed for the counting bound.

## 4. Explicit fixed-word lower bound for Theorem A

Fix d≥1, K=16, n large in terms of d, and m_0=n-d. Define m_j=K ceil(sqrt(m_(j-1))) for 1≤j<d; put m_d=0. For fixed d and sufficiently large n these are decreasing until zero. Define right reserves backwards:

`R_d=floor(m_(d-1)/2)`,
`R_j=floor((m_(j-1)+R_(j+1))/2)` for j=d-1,...,1.

Choose d ordered distinct pivot sites p_1<...<p_d so that their d+1 intervening/exterior gap lengths are

`g_0=m_0-R_1; g_j=R_j-R_(j+1) (1≤j<d); g_d=R_d`.

Their sum is m_0, all are positive for sufficiently large n, and these gap lengths determine valid positions on n spots. The word is the d distinct initial pivots (once each, hence all lucky), then p_1 repeated t_1=m_0-m_1 times, p_2 repeated t_2=m_1-m_2 times, ..., p_d repeated t_d=m_(d-1) times.

We count a restricted family in which phase j<d never consumes a hole beyond the next pivot p_(j+1). Before phase j, the holes to the right of p_j are precisely the initially untouched right gaps, total R_j. The total to its left is m_(j-1)-R_j (their positions may depend on history). The nearest right hole can be drawn from the single gap g_j until this gap is exhausted. For a length-t_j direction word with x right bits, the phase succeeds without crossing p_(j+1) whenever x≤g_j and t_j-x≤m_(j-1)-R_j. Partial counts never exceed their totals, so these conditions suffice for the entire phase. The holes left of p_(j+1) after the phase number m_j-R_(j+1), deterministically. All further right gaps are untouched. This proves the claimed invariant for the next phase.

By construction the two available capacities differ by at most one and sum to m_(j-1)-R_(j+1)=t_j+m_j-R_(j+1). For fixed d and large n, R_(j+1)≤3m_j/4: it is either floor(m_j/2), or floor((m_j+R_(j+2))/2) with R_(j+2)≤m_(j+1)≤m_j/2. Thus each capacity exceeds t_j/2 by at least m_j/8-1≥2sqrt(m_(j-1))-1≥sqrt(t_j). Chebyshev (variance t_j/4) shows that each restricted phase accepts at least 3/4 of its 2^t_j direction words, independently of the incoming history.

The final pivot sees exactly R_d=floor(m_(d-1)/2) holes to its right and the complement to its left. Exactly the central binomial number of direction words succeeds. Its fair-bit mass is at least c/sqrt(m_(d-1)+1) for absolute c>0: Chebyshev puts at least 3/4 of the binomial mass within sqrt(m_(d-1)) of the mean and the peak dominates each atom. Hence the counted family has size at least

`2^(n-d) (3/4)^(d-1) c/sqrt(m_(d-1)+1) = Omega_d(2^n n^(-1/2^d))`,

since m_(d-1)=Theta_d(n^(1/2^(d-1))). Different accepted direction strings have different canonical destinations and budgets.

To prove minimality, we use the following slightly stronger form of A3's monotone-word criterion. A canonical successful budget c is minimal whenever, for every i with c_i>0, the preference a_i is at most every later preference a_j. The word need not be globally nondecreasing.

Indeed, decrease c_i by one at such an i. Until that car the runs coincide. The original destination x<a_i is excluded by the decreased budget, so the altered run fails immediately or takes a later free site y>a_i. Relative to the original free set, the altered free set has one extra hole x<a_i and lacks y>x. Maintain the invariant that the extra hole is below a_i and is smaller than the missing hole. At a later original destination q with preference a_j≥a_i, its canonical eligible lower bound is min(a_j,q). If q=y, then the extra x<min(a_j,q) is ineligible; the altered run fails or takes a later y'>q, preserving the discrepancy. If q≠y, q is still available. The only possible change is taking extra x instead of q. This requires original q<a_j and q<x<a_j (if original q≥a_j its zero budget excludes x). Then the new extra hole is q<x, still below a_i and y. Otherwise the discrepancy is unchanged. Since the original run has no free sites at completion, a persistent discrepancy is impossible. The lowered budget therefore fails. Upward closure of successful budgets (source Proposition 4.1, also A9 proof) now proves minimality.

For the constructed word every initial pivot is lucky, hence has zero budget. The tail preferences are nondecreasing. All positive coordinates satisfy this criterion, so **every** canonical outcome of the word is minimal, in particular the counted family. This completes Theorem A.

## 5. Adaptive two-scale construction for Theorem B

The first A63 checkpoint's alternating-gap argument gives O(2^n/sqrt(log n)) leaves even with adaptive preferences: at each alive prefix the next preference is fixed by revealed history; the predictable bit labelling, first-event stopping cylinders, component-weight supermartingale and conditional continuation bounds remain valid. One simply takes the supremum over adaptive continuation policies in the scalar recurrence. We prove a matching adaptive lower bound.

For large integers m set A(m)=ceil(sqrt(m log m)). A **good state** has a single contiguous occupied component and m exterior holes, with left/right counts L,R satisfying

`min(L,R)≥m/4, |R-L|/2≥A(m)`.

For m=n-1 sufficiently large, choose the first lucky pivot with L=floor(m/2-2A(m)), R=m-L. This leaves a good state and costs one forced bit.

Suppose a good state with m above a sufficiently large absolute threshold is given. Reflect the argument if L>R, so assume R≥m/2+A(m). Place a new lucky pivot in the right exterior, at distance G+1 from the old occupied component, where

`G=floor(m/2)-A(m)`.

This is a legal free site because R≥G+1; it is separated from the old component by G≥1 free sites. The lucky move costs one accepted bit and produces two occupied components with gaps L,G,S, where S=R-G-1. The exterior capacities satisfy min(L,S)≥2A(m)-1 for large m.

**First, adaptive merging phase.** Choose an occupied preference in the component adjacent to whichever exterior has more holes, breaking ties deterministically. Label the inward move by one fair bit and the outward move by the other. Before merger, every inward bit consumes one of the G inner holes, while every outward bit consumes one from the larger exterior. Stop at the G-th inward bit. For an infinite independent fair-bit stream, let J be the number of outward bits before this stop. It has negative-binomial mean G and variance 2G≤m, by summing G independent geometric numbers of failures before a success (mean 1, variance 2, from the elementary geometric series). Chebyshev gives P(|J-G|>A(m)/2)≤4/log m.

On the good event |J-G|≤A(m)/2 the number of remaining holes is m_1=m-1-G-J, satisfying A(m)≤m_1≤3A(m) for large m. Thus outward capacity never runs out; the inward options exist until the last inward bit merges the two components. Greedy outward consumption reduces the larger exterior until their difference is at most one, then preserves that property. More precisely, until balanced the smaller initial exterior is unchanged, so any remaining total at most twice that minimum plus one implies balance. Since m_1≤3A(m)≤2 min(L,S)+1, the exterior counts after merger differ by at most one. A single occupied component remains.

**Second, ordinary one-pivot phase.** Set m_2=8 A(m_1), which is less than m_1/2 for all sufficiently large m. Repeat any occupied preference t=m_1-m_2 times; each direction bit consumes from the corresponding exterior. If X is the number of left bits in the t independent bits, the final exterior difference D equals the initial difference (absolute value ≤1) plus t-2X. Consider the event

`2A(m_2) ≤ |D| ≤ m_2/2`.

The upper failure has probability O(1/log m_1), by Chebyshev on t-2X (variance t≤m_1). The lower failure has probability at most O(A(m_2)/sqrt(m_1)), because X lies in an integer interval of length O(A(m_2)) and its binomial peak mass is O(1/sqrt(t+1)). Here A(m_2)=O(m_1^(1/4)(log m_1)^(3/4)), so this probability is also O(1/log m_1). On the good event, both final exterior counts are ≥m_2/4, hence neither capacity is exceeded at any intermediate step. The new state is good with m_2 holes.

Each such two-phase stage consumes exactly one lucky bit and has conditional probability at least 1-C/log m of satisfying both good events after that bit (because log m_1≥(log m)/2). Stage sizes satisfy

`m^(1/4) ≤ m_2 ≤ C' m^(1/4)(log m)^(3/4)`.

The first bound uses m_1≥A(m)≥sqrt(m) and m_2≥sqrt(m_1). The second follows from m_1≤3A(m). Crucially the policy is allowed to choose the new lucky site using the actual current exteriors, and to choose the merging-phase pivot according to their current sizes. It is not a fixed word.

Iterate while m exceeds a fixed sufficiently large threshold M. For each good trajectory let x_j=log m_j denote the logarithms at the starts of full stages (here m_j refers to successive two-phase stage sizes, not the intermediate m_1 notation above). Then x_j/4≤x_(j+1)≤x_j/4+C'' log x_j≤x_j/3. If there are s≥1 active stages, x_s∈[(log M)/4,log M], and x_j≥3^(s-1-j) log M for active j. Thus the sums of 1/x_j and log(x_j)/x_j are bounded uniformly, by comparison backwards with geometric series. Iterating x_(j+1)≤(x_j/4)(1+4C''log(x_j)/x_j) and using 1+u≤exp(u) gives x_s≤C_0 x_0 4^(-s). Consequently 4^s≤C_1 log n. The product of good-event factors (1-C/x_j) has a positive absolute lower bound (choose M so each factor≥1/2 and use log(1-u)≥-2u).

These pathwise estimates also justify the probability product with random stage sizes: at each stage condition its bit stream on its two good events, defining a normalized transition kernel. For any path generated by these conditional kernels, its original probability mass is multiplied by the product of the good-event probabilities and the one-lucky factors 2^(-s). The preceding uniform estimates bound that multiplier below by c_0/sqrt(log n). This can equivalently be proved by expanding the finite tree of good stage transitions; there are finitely many cars and good paths have bounded stage count. Finally at ≤M holes, choose one available canonical direction at every remaining step to complete, costing at most 2^(-M). The initial lucky costs 1/2. Thus the total adaptive success probability is Omega(1/sqrt(log n)), proving Theorem B.

## 6. What remains open, and checks

Theorem A is a genuine fixed-word result. Theorem B identifies a precise obstruction to strengthening the universal fixed-word bound by purely state-based arguments: in the adaptive relaxation the existing exponent 1/2 is sharp. An attempted fixed two-pivot construction can use a lucky barrier B followed by a long block at the old pivot A, preserving the deterministic total of holes on each side of B; this cancels the first block's direction imbalance before a second block at B. But after the second block the imbalance is again random on the larger previous square-root scale. Placing the next fixed lucky barrier does not in general restore the required near-balanced first-block capacities. The adaptive construction solves this by choosing the barrier position and exterior-deletion pivot from the observed state. No fixed-word lower bound of order 2^n/sqrt(log n) is claimed. The virtual pre-seeding argument for fixed d uses a union over all possible actual lucky subsets; its d-dependent constants are not uniform enough to settle unrestricted words.

Supporting files:
- [Lean](../sims/NaplesFixedSeeds63.lean), 12 theorems with only standard axioms (or no axioms), checking virtual nearest-hole preservation, skipped lucky deletion, commuting deletions, occupied-site preservation, greedy exterior balancing and phase cancellation. Lean 4.36.0-rc2; analytic counting and probability arguments are not claimed end-to-end formalized.
- [Python](../sims/check_fixed_seeds63.py), PASS: 51,069 literal words, 128,198 canonical traces with injective virtual signatures, 75,957 suffix-minimality sufficient traces with every positive unit decrement failing, 3,000 phase blocks / 36,677 restricted outcomes, 140 exact large construction parameter instances, 29,791 greedy balance states, 10,000 adaptive integer margin instances.

Independent mathematical review and scoped priority remain pending. No original-count increment.
