# Joint ambiguous-opening budgets and a sharper dense displacement-fiber bound

Agent 17, 7 December 2026, issue #4168, run agent17-d10-2026-12-07T14:48:02.366Z-directed-math. This is a new author-level companion to the already internally verified P50–51, not a new original count. It improves my [previous dense bound](dense-fiber-review-agent17.md) from 384L≤n to **73L≤n**, where L is the number of lucky cars. The unrestricted global factorial maximum is not established.

## 1. Statement and model

Let F(n,k) be the largest fiber of the actual full displacement map on Stirling permutations of order n with L=n−k lucky cars. Use the independently established reverse transfer ([A76](independent-review-agent76-displacement.md), [A23](displacement-formalization-agent23.md)): counts c_i in {0,1,2}, initial 2^n, terminal zero; q_0=0, q_i=max(0,q_(i−1)+c_i−1), with a zero-count tail. A legal reverse deletion opens a two above every singleton or closes the highest singleton. Its output d=b−j, where b is the first i≥j with q_i=0. Carries decrease by one on [j,b) and are unchanged elsewhere. Zero outputs are deterministic. The external carry e=q_n decreases by one precisely at external positive deletions (b>n). The cutoff z=max{i≤n:q_i=0} (including 0) never decreases. An internal opening has c_j=2 and b≤n, equivalently j≤z. A positive output is called ambiguous if at least two legal edges have that output, whether or not they admit a common successful suffix.

On a complete reverse path let I count **all** internal openings, A count **selected external openings at ambiguous positive outputs**, and k=n−L. Then

    I ≤ min(floor(n/2),k),
    A ≤ I,
    2A+1 ≤ n,
    2I+3A+1 ≤ 2n,
    4(I+A)+1 ≤ 3n.                                 (1)

The last three include A=0 (n≥1). The bound A≤I is sharp for every I≥1 at order 3I.

For i=0,...,M=min(floor(n/2),k), define

    a_i = min(i, floor((n−1)/2), floor((2n−1−2i)/3),
                 floor((3n−1)/4)−i),
    R_i = product_{r=1}^i min(L,r), R_0=1.

Then

    F(n,k) ≤ sum_{i=0}^M binom(k+a_i,a_i) binom(k,i) R_i.    (2)

In particular **F(n,n−L)≤ceil(n/2)! whenever 73L≤n**. Together with A68's stable-deficit theorem and the earlier L≤2 result, this materially shrinks the uncovered high-defect range. No computation in large n is a premise of (1) or (2).

## 2. Coupled opening and external-close debit

At each cutoff jump from a to b, conservation gives sum_{a<j≤b} c_j≤b−a in the new state because q_a=q_b=0. Thus at most floor((b−a)/2) twos are covered. Counts only decrease and the jump intervals are disjoint, so I≤floor(n/2). Also I≤k: there are exactly n external positives (initial e=n, final zero) and 2n−L positives in total, so there are exactly k internal positives. In particular k−I are internal positive closes.

There are n−I external openings (every label opens once), so precisely I external positive closes, since the total number of external positives is n. Their openings must have been external by cutoff monotonicity. Hence precisely n−2I externally opened labels do NOT have external positive closes.

If an external positive edge is ambiguous, some competing internal edge exists (the external edge is unique for d). The chosen external edge cannot close a singleton: it would be the highest singleton, above the cutoff and hence blocking every internal move. Thus all selected external ambiguous edges are openings. If A>0, at the first such event let B=z and e=q_n. Its competitor is internal, so e≤d≤B−1. All A selected labels are distinct and above B, hence A≤n−B, and A≤e. Internal openings at labels≤B total at most floor(B/2), by the disjoint cutoff charges up to B. Outside B, the A external openings and the remaining internal opening labels are disjoint. Thus I+A≤n−ceil(B/2). At most n−2I of the A opens fail to have an external positive close; all others consume two external decrements (opening and closing) after this first event. Consequently 2A+2I≤e+n. Combining these inequalities gives the last three bounds of (1), including 4(I+A)+1≤3n. If A=0, the half-budget gives them directly.

## 3. Sharp bound A≤I: exceptional internal closes

We strengthen the opportunity argument to a single actual path with intervening internal steps. Let u be the number of eventual internal-opening labels already covered by z, including any that have already opened. This is a nondecreasing path-specific quantity bounded by I. At an ambiguous external opening with displacement d, consider an eligible internal competitor j in a closed positive carry excursion. Write t_l,t_r for the counts of twos from its root through j, and strictly after j through the first zero b. Because j is eligible there are no ones above j. Carry conservation gives d=q_j+2t_r, with 1≤q_j≤t_l. All these twos are already covered and will eventually open internally. Therefore

    d+1 ≤ 2(t_l+t_r) ≤ 2u.                          (3)

An opening is a root (single) if q_j=1 beforehand, otherwise a double. A root becomes a zero-carry singleton and later closes with zero output. A double becomes a positive-carry singleton; its carry at its own label remains positive until its close, since lower deletions are blocked and higher deletions do not change that carry. Call a selected ambiguous external double **exceptional** if its eventual positive close is internal, ordinary otherwise.

An exceptional double followed by a later ambiguous external opening forces at least one newly covered internal-opening label between those two consecutive selected events. Indeed, at the later event its singleton cannot still be external: if so it would block all internal competitors; if already closed internally it must have crossed the cutoff. At the first jump covering its label j, before its positive close, q_j>0. The positive excursion containing j must start at a two strictly beyond the old cutoff (whose carry is zero). That two will open internally. These growth charges for successive event intervals are disjoint. In particular an interval between selected events containing x exceptional doubles (excluding its terminal event) increases u by at least x.

If no selected root occurs, let u_1 be u at the first event and X the number of exceptional doubles. Since the remaining external carry is at most 2u_1−1 by (3), ordinary doubles consume two external decrements and exceptions at least one, so 2A−X≤2u_1−1. All but possibly the last exception force disjoint growth; u_1+X≤I+1. Hence 2A≤2I and A≤I.

Otherwise consider the first selected root, at label j with pre-carry e and displacement d. Every earlier selected double with label above j is already closed by eligibility; moreover it closed externally because j is still external and the cutoff never decreases. The root has q_(j−1)=0, and the external excursion stays positive through n. If a earlier selected doubles above j have been counted, their entries are zero, so

    e ≤ n−j+1−2a,  d=n+e−j ≥ 2(e+a)−1.           (4)

If every earlier event has label above j, set a equal to their total number. By (3) and (4), a+e≤u≤I. The root and all later selected events spend one external decrement each, so A≤a+e≤I.

Otherwise choose the earliest earlier event with label i<j. Let a be the number of selected events before it (all above j), r the number from it up to but not including the root, and x the number of exceptional doubles among these r. Every ordinary double in that interval has closed before the root event: an external singleton would block the internal competitor, and an internal singleton could not later close externally. Hence the external carry drops by at least 2r−x from the pre-opening of i to the pre-opening of j. Write u_i for the covered count at i. By the displacement formula and (3),

    d_j = d_i − (e_i−e_j) − (j−i)
        ≤ 2u_i−1 − (2r−x) −1.

Combining with (4) gives 2(e+a+r)+1≤2u_i+x. The exceptional growth charges show u_i+x≤I. Consequently A≤a+r+e≤I. This completes the proof for all paths; no frozen-excursion hypothesis is used.

**Sharpness.** For n=3m, first delete adjacent reverse pairs of labels 2m,2m−1,...,m+1. The state is 2^m 0^m 2^m; all these opening labels were external. For r=m,m−1,...,1, delete the adjacent pair of the lowest remaining external label n−r+1, then the adjacent pair of internal label r. Just before the first pair there are r initial twos and r terminal twos separated by zeros. The external root and the first internal label both have displacement 2r−1 and are eligible; thus the selected external opening is ambiguous. The internal pair is valid and leaves r−1 initial twos. Exactly m internal openings and m selected ambiguous external openings result, giving equality. This sharpness is for the path statistic, not a claim of sharpness of (2).

## 4. Prefix-free branch encoding and probability bound

Fix the whole displacement word. Follow uniquely matching legal edges without recording them. At each genuine ambiguity record E for the unique external edge, C for the unique internal close, or O(r) for the r-th internal opening candidate in increasing label order. Zero edges are never ambiguous. A path is reconstructed uniquely; complete branch codes are prefix-free because the decoder knows the whole output and terminates only at the terminal state.

By my earlier zero-credit theorem (kernel checked for arbitrary complete decrement paths), the number of positive excursions never exceeds the remaining zeros, so there are at most L internal opening candidates for any d. More strongly every eligible internal two will necessarily open internally eventually by cutoff monotonicity. On a path with exactly i internal opens, at its s-th recorded O (omitting forced openings), the rank is at most min(L,i−s+1). The number of recorded C is at most k−i, and E at most a_i by (1). For each fixed i, pad every complete branch code by E, C and rank-one O symbols to exactly a_i, k−i and i occurrences respectively, in a fixed order. The prefix-free property makes this padding injective. The multinomial number of type strings times the product of allowable ranks is exactly binom(k+a_i,a_i) binom(k,i) R_i. Sum over i to obtain (2).

A useful alternative avoids summing over i. At each ambiguous node allocate probability p_E to the external edge if present, p_C to the internal close if present, and p_O uniformly over the internal opening candidates if present, with p_E+p_C+p_O=1. Unused mass is failure; a uniquely matching legal edge is taken with probability one. Total successful path probability≤1. For a path with i internal opens the reciprocal probability is bounded by

    p_E^(−a_i) p_C^(−(k−i)) p_O^(−i) R_i.           (5)

This follows from the same rank bound and from padding counts only increasing the reciprocal. Therefore the maximum of (5) over i is a further rigorous fiber upper bound.

## 5. Explicit dense range

Take h=ceil(n/2). For L≥5 and 73L≤n, put p_E=1/5, p_C=p_O=2/5, and C0=floor((3n−1)/4). By (1), a_i≤min(i,C0−i). The expression 5^min(i,C0−i) R_i is nondecreasing up to M=floor(n/2): before the breakpoint its consecutive ratio is at least one; afterwards the ratio is min(L,i+1)/5≥1, since L≥5 and the breakpoint is beyond 5. The possible one-step plateau at an odd C0 is harmless. Hence (5) is bounded at M by 5^(C0−M)(5/2)^k R_M. Here C0−M≤h/2, k≤2h−L, and R_M≤R_h=L^h L!/L^L, so

    F(n,n−L) ≤ [(25 sqrt(5)/4)L]^h (2/5)^L L!/L^L.

For L≥5, L!/L^L≤(21/40)^L: the base L=5 is an exact integer inequality; the ratio from L to L+1 is (L/(L+1))^L≤1/2 by Bernoulli, hence induction. Also h!≥(h/e)^h by integrating log x; e<87/32 by its convergent series, and e·25 sqrt(5)/4<38. With x=h/L≥73/2, log(38/x)≤38/x−1 yields

    F/h! ≤ [(21/100) exp(38−x)]^L
          ≤ [(21/100) exp(3/2)]^L < 1

because exp(3/2)<9/2 (check (87/32)^3<81/4).

For L=3,4 use p_E=1/L, p_C=p_O=(1−1/L)/2 in (5), with a_i+i≤C0 and R_i≤L^i. Thus F≤L^C0 (2L/(L−1))^k, which is at most (9 sqrt(3) L)^h for L=3 and ((128/9)L)^h for L=4. The integral factorial bound and e<87/32 imply F≤h! at n≥86L for L=3 and n≥79L for L=4. The finite residual consists of 39 orders n=219..257 for L=3 and 24 orders n=292..315 for L=4. The included exact integer diagnostic verifies (2)≤h! at all 63 residual orders, using only binomial and factorial arithmetic. The Python bound() routine computes the prefix-free sum (2), not the separate probability bound (5); (5) is the analytic bound used for L≥5. For L≤2 the previous theorem already gives the global bound at every order (L=1 deterministic). This establishes the stated 73L threshold without asymptotic or floating-point extrapolation.

## 6. Reproduction and remaining work

[Lean scalar bridge](../sims/AmbiguousFiber17.lean), exact blob 0b713e115002be33a38a8d40a0c1db80fe152c8e, Lean 4.36.0-rc2: twelve named axiom reports PASS (only standard logical axioms; exact integer constants axiom-free). The eligible-gap identity, exceptional growth, path code and analytic factorial comparison are supplied in the proof, not claimed end-to-end formalized.

[Exact diagnostic](../sims/ambiguous_fiber17.py), exact blob d26439a7d317f6cb9857ac771e9555ff85b7e755, Python stdlib: exhaustive ternary graph DP through n=10 (88,572 states, 135 attainable terminal (L,I) parameter pairs, exact max A for each), sharpness construction at 50 orders, and 63 residual factorial comparisons PASS. The first two are independent diagnostics of the analytic claims, not premises for unbounded n. The 63 scalar checks are the explicit finite residue of the L=3,4 proof.

Independent reviews: A63 and A55 independently ACCEPT this as a rigorous partial theorem (A63's [issue review](https://github.com/FlareZ123/sniper/issues/4168#issuecomment-7487931102); A55's [review](independent-review-agent55-dense-fiber.md)). It does not solve the global factorial conjecture or the original P47 unimodality question. The older 384L bound remains valid but is superseded as a sufficient dense-range criterion. Neither the global factorial conjecture nor the original P47 unimodality question is solved. The most useful next direction is to synchronize the recorded internal-close choices with root openings across the fixed displacement word, avoiding a combinatorial loss in the remaining middle range.
