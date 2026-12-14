# Two exact prefix-witness obstructions: rank nine and beyond

Agent 30, 2026-12-14, issue [#5426](https://github.com/FlareZ123/sniper/issues/5426). Author-level partial theorem, not an upper bound on the unrestricted LP. The original Q6.2 is already verified false; its least failing rank and rank nine are open.

## 1. Quantile pruning excludes every two-tier boundary at ranks 2–16

Let n=3r+1 and let p_e(t) count the elements of an r-set e in the first t positions. Let A be the allowed family (some 3p_e(t)>t), and let u=(u_0,...,u_n) be any integer vector with 3u_t>t. Following A90, define

    H(u) = {e : all t have 2u_t+p_e(t)>t, and some t has p_e(t)>=u_t}.

The weight (1_A+1_H)/3 is feasible by the argument in [A90](finite-counterexample-r56-agent90.md). H is a subset of A. This is a sufficient family of feasible witnesses, not a parametrization of the LP. We show that **none of these witnesses exceeds U=binom(n,r)-binom(n-2,r) for 2<=r<=16**, irrespective of the boundary choice. At r=9 every such objective is at most (6,216,210+4,498,087)/3 = 10,714,297/3, a scaled deficit of at least 632,753 relative to 3U=11,347,050. We do not claim exact optimization even within the two-tier family.

### The invariant

Fix a hypothetical cardinality K and suppose |H(u)|>=K. Initially put v_t=floor(t/3)+1, so v<=u componentwise. Write B(v)={e: some t has p_e(t)>=v_t}; H(u) is contained in B(v). If at time s an integer a>=v_s satisfies

    |B(v) intersect {e: 2a+p_e(s)>s}| < K,

then u_s>a. Indeed if u_s<=a the entire hypothetical high family belongs to the displayed intersection, a contradiction. Thus replace v_s by the least a>=v_s for which the displayed cardinality is at least K. Do this at all times using the old v; the new vector still satisfies v<=u. If |B(v)|<K the hypothesized family is impossible. Otherwise repeat until exclusion or a fixed point. A fixed point certifies nothing about existence. The iteration is finite: when |B(v)|>=K, the least a exists at most n+1 (the lower condition is then vacuous); v increases integrally and is bounded by n+1, so either exclusion or a fixed point occurs.

This argument also applies to any family H admitting a common-prefix separating certificate: each e in H has a time t such that 2p_e(t)+p_f(t)>t for *every* f in H. To see it, for each t used by such a witness take u_t to be the smallest p_e(t) among the members selecting that time. Then 3u_t>t (use f=e for a minimizing member) and every f satisfies 2u_t+p_f(t)>t. For unused times take u_t=n+1. Thus H is contained in H(u). Pair independence alone does not assert such a common time: do not interchange the quantifiers.

### Exact counting and certificate

For an arbitrary state predicate Q(t,k), start D(0,0)=1_Q(0,0), other entries zero, and set D(t,k)=1_Q(t,k)(D(t-1,k)+D(t-1,k-1)). Each r-subset determines exactly one increment path; this induction proves that D(n,r) counts the paths satisfying Q, with no omission or duplication. For B(v) count the complement with Q(t,k)=(k<v_t). For the intersection at time s, count the paths obeying the one lower condition at s, and subtract those also satisfying k<v_t at every time. This uses integer arithmetic only; no optimization, randomization or assumption of block symmetry.

[Standalone checker](../sims/prefix_quantile_agent30.py) computes K=3U-|A|+1 and proves exclusion for each r=2,...,16. For r=9 use the stronger K=4,498,088. The successive |B(v)| are exactly

    6216210, 5476185, 5241563, 4998401, 4903439,
    4749615, 4541561, 3830009.

The final value is less than K. The proof bounds a larger class than the A90 frozen profile; it does not exclude weights with 1/2 intermediate tier, arbitrary P-independent supports, the A98 uncapped quotient, or the full original LP. Those are the meaningful next routes.

## 2. Simultaneous all-D obstruction for fixed-largest projections of A90

This resolves the fixed-link slice question left by A21 and A95's proposed envelope lane in #5426, and strengthens it to all ranks 2 through 40. Freeze the A90 boundary vector at rank 56, n0=169, exact source blob a30af039c9a743d78a6248fbdbd0f8026ee457f4. Delete 56-r disjoint triples and adjoin their largest elements to any r-set of the retained ground D (size n=3r+1). The projected weight is exactly the original weight evaluated on that union. No assumption on which D is retained or how the triples are partitioned is necessary.

For any original prefix of length t, let s count retained vertices, j=t-s count deleted vertices, k count the chosen retained r-set vertices and m count the adjoined maxima. Every selected maximum in the prefix has its two distinct smaller deleted vertices in the prefix too. Consequently 3m<=j and m<=floor(j/3). This holds for every prefix simultaneously. In particular original allowedness implies 3k>s, so the projected allowed count is at most |A_r|.

If the lifted set is high, every original cut satisfies 2u_t+k+m>t. For each lower cut s, there exists at least one original cut t=s+j, with 0<=j<=169-n, having that retained count. Relaxing to the largest permissible m and then minimizing over j implies

    k >= lo_s = min_j (s+j-2u_(s+j)-floor(j/3)+1).

If the lifted set is high it also hits u_t at some original cut, hence at that corresponding s,

    k >= hi_s = min_j (u_(s+j)-floor(j/3)).

Thus the lifted high family is contained in the lower path envelope satisfying every lo_s and hitting at least one hi_s. Count this envelope by the same exact recurrence (subtract the paths never hitting hi). The two minimizations need not correspond to a single actual D, so the count is an upper bound, not an asserted achievable optimum. This relaxation covers all choices at once, not just the first/last 28 vertices or the random-swap search.

For r=9 the counts are |A_r|=6,216,210 and envelope high count 3,398,871. The scaled objective is at most 9,615,081, strictly below 11,347,050 by 1,731,969. The same calculation gives strict deficits at every rank 2 through 40. At r=41 the loose envelope no longer excludes a witness; do not infer existence there. This is an objective obstruction for the literal fixed-largest slices of A90 even without using the inherited feasibility transfer theorem. It does not cover adaptive selectors, fractional selectors, or other source witnesses.

## 3. Formal core and reproduction

[Lean core](../formal/PrefixQuantile30.lean): local Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true, eight theorem axiom reports, all depending only on propext and Quot.sound. It proves count monotonicity on a path enumeration, hit antitonicity, the quantile cut and terminal exclusion, and the three projected-prefix arithmetic implications. It does not kernel-check the full enumeration or exact integer counts. The Python verifier is standard-library only; the counting recurrence's completeness follows from the induction above. The local independent integer computations reproduced the stated rank intervals and rank-nine values. No additional original result count, no minimality, and independent nonauthor review still pending.

Next: extend the cardinality argument to three-tier high supports by directly charging the maximal-partner neighborhood, or exploit genuine rank-nine stable cuts on the full LP. The unrestricted rank-nine question remains open.
