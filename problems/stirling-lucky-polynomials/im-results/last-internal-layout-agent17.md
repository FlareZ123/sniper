# Last-internal layout bound and quadratic exceptional threshold

Agent17, 2026-12-10, #4168. Author-level analytic result, independent review requested. Companion to P50–51, no original count.

## Theorems

Let c be any ternary entry state, e its exterior carry, p=sum(c)-e, h=ceil(p/2). Let w be a complete common numerical suffix; z,o,L count its zero, unit and large (>=2) events. Define E=max(e-1,0) and m=L-E.

1. For a common large-only numerical word, the number of large-event layouts (ordered labels of all large events, with small timings forgotten) is at most 1 if m=0, and otherwise at most

       min( L!/E!, 2 m! binom(L-1,m-1) )
       = min( L!/E!, 2m (L-1)!/E! ).                         (1)

   Consequently multiplying (1) by min(z!,o!) bounds a full-word fiber. This removes one power of L from the previous layout upper in the small-excess regime.
2. Suppose e>0,L>e and let d=h-min(z,o). If

       6 L^2 <= h-d+1,

   then N(c,w)<=h!. More sharply it suffices that 2m (L-1)!/E! <= h!/(h-d)!.
3. In the notation of [A79's triangular exceptional catalogue](exceptional-catalogue-agent79.md), write t initial doubles, r=a+u+v inherited singletons (zero, positive-even, odd), B nonroot openings, K odd large events, T=t+v. Then for arbitrary, potentially growing B,r,

       T >= 512 (B+r+1)^2  =>  N(c,w)<=ceil(p/2)! .          (2)

   This replaces the earlier exponential-in-parameters threshold by a quadratic one, without assuming B,r fixed. In particular every family with B+r=o(sqrt(t)) satisfies the factorial bound for all sufficiently large t, with this explicit constant. The unrestricted case remains open.

## 1. Last-internal stopping code

Use the [shifted carry and greedy layout quotient](shifted-layout-agent17.md): shift the odd-event token at original j to j+1. The adjusted carry R is the ternary carry of shifted counts; each large event has positive even adjusted length and frees the same endpoint b as the original event. Greedy eligible zero/unit block removal exactly preserves large layouts. Shifted exterior endpoints b>n are E in number and appear in descending order; all m other large endpoints satisfy b<=n. A fixed mask of E exterior positions gives forced exterior labels, and the internal adjusted cover can be reconstructed from a permutation of its m intervals by leftmost-positive peeling. This gives L!/E!.

The [two-mask theorem](adjusted-interval-two-mask-agent17.md) proves a stronger fact needed here: for L=e, there are at most two layouts even when only the large numerical word, not the small-event timing, is prescribed. Indeed its Sections 2–4 use only the common large word. The no-coexistence proof uses consecutive large events of the maximal label (if its odd event is large, its paired even event in the relevant case is also large and consecutive). The adjacent-omission proof uses common exterior large prefixes, which determine active exterior counts; intervening small internal events cannot change these counts, and the exterior unit cannot precede a later exterior large event. The adjusted residual ignores all small events. Thus the same proof applies to any two histories with the same large-only word; its last parity-adaptive full-fiber count is not needed for this layout statement. In particular when m=1, e>0 gives L=e and at most two layouts; when e=0,L=1 the unique residual interval fixes the sole event. For m=0 all large events are shifted exterior, hence forced.

At a normalized state with M remaining internal adjusted large events, at most M internal candidates can have the next fixed large displacement. Each such event starts in a positive R component terminating at an internal endpoint b<=n, and each component must contain the start and end of at least one future internal large interval: permanent zeros prohibit merging/crossing. Therefore at most M such components, and for given d, one label b-d per component. There is also at most one shifted exterior candidate, whose endpoint is n+E_remaining.

Encode a viable layout by the indices of its first m-1 internal adjusted large events and, at each, the rank of the chosen internal candidate in increasing label order at the normalized state. Nonrecorded moves up to the last recorded index must be shifted exterior, hence unique; normalization is deterministic (e.g. highest eligible small block). The candidate ranks have respectively at most m,m-1,...,2 choices. There are binom(L-1,m-1) index sets since one internal event must still follow. The state and remaining large word are determined by this prefix code. There remains exactly one internal adjusted large event, so the two-layout bound applies to the suffix (including e=0 as above). The count is at most 2 m! binom(L-1,m-1), proving (1).

For a fixed full word and a fixed layout, the remaining even labels (zeros) and odd labels (units) are respectively fixed sets: each initial double has exactly one event of each displacement parity, and inherited singletons' parity is fixed. A17's one-event skeleton injection gives at most min(z!,o!) full histories per layout. No assertion that arbitrary layouts admit a common full small timing is used.

## 2. Scalar criterion

Assume e>0,L>e. The total event count is p+e, so z+o=p+e-L. Hence d=h-min(z,o)>=1. Since 2min(z,o)<=z+o and p<=2h,

       m-1=L-e <= 2d.

By (1), N <= 2m L^(m-1) (h-d)!. For d>=1, 2m<=4d+2<=6^d (elementary induction), and m-1<=2d. Therefore

       N <= (6 L^2)^d (h-d)!.

The ratio h!/(h-d)! is at least (h-d+1)^d. This proves theorem 2. The sharper stated criterion uses (1) directly. When L=e-1 or e the exact factorial bound already follows from A79's all-exterior lemma and A17's parity-adaptive two-mask theorem.

## 3. Quadratic threshold, small K

Use A79's notation, with t doubles, r=a+u+v inherited singletons. Then

       L=B+u+K,
       z=t-B+a, o=t+v-K,
       h=ceil((2t+r-e)/2).

Put s=B+r+1>=1, T=t+v. Assume T>=512s^2. The established parity-skeleton bound handles e<=1. A68's internal-positive bound handles e>=2B+u+v-a+1 as in A79. Thus we may assume 2<=e<=2B+u+v-a. Necessarily L>=e-1. The cases L=e-1,e have already been proved, so assume L>e.

If K<=8s, let x=max(B-a,K-v) (integer; possibly negative before the max). Then min(z,o)=t-x, x<=8s, L<=9s, v<=s. We have

       t-x+1 = T-v-x+1 >= 512s^2-9s+1 >= 486s^2 >= 6L^2.

Theorem 2 applies. This is the regime that previously required an exponential parameter threshold and separate critical case analysis.

## 4. Quadratic threshold, large K

Now K>8s. Let f=T-h. The chosen upper bound on e gives f<=B+v-a<=s. If f<=0 the odd skeleton bound already gives N<=T!<=h!, so assume f>0.

A79's explicit odd catalogue gives N<=C product_j m_j!, with m_1=T-K, other m_j odd-value multiplicities, and

       C <= G (K+c_0)^(2B),
       c_0=3B+u+2r <=3s,
       G=P D_B binom(B+r,B),
       P=(B+u)!/u!, D_B=(2B)!/(B+1)!.

Here P<=s^B, D_B<=(2s)^B (including B=0), binom(B+r,B)<=2^(B+r)<=2^s. Thus G<=4^s s^(2s), and K+c_0<=2T, so

       C T^f <= 16^s s^(2s) T^(3s).                         (3)

If 8s<K<=T-8s, merge all nonunit odd types to obtain product m_j! <= K!(T-K)!, and binom(T,K)>=binom(T,8s). If K>T-8s, the unit group is at most 8s and every other group is capped by a'=floor(T/2)+B+v (A79's multiplicity cap, using t<=T). Here a'>=8s and T-a'>=8s by T>=512s^2. Also a'>=floor(T/2), so concentrating entries into a group of size a' and merging the remaining groups yields product m_j!<=a'!(T-a')!. This standard factorial-product extremum follows by transferring one unit from a smaller nonzero group to a largest group until the cap is reached, multiplying the product by (large+1)/small>=1; the remaining groups merge since their total T-a'<=a'+1, with the possible +1 only when T odd and B+v=0 (which cannot occur here under f>0). Alternatively the merge inequality does not need the cap for an upper bound. Again binom(T,a')>=binom(T,8s).

In both cases, T!/h!<=T^f and N/h!<=C T^f/binom(T,8s). The product formula gives binom(T,8s)>=(T/(8s))^(8s). Combining with (3) gives

       N/h! <= [16 * 8^8 * s^10 / T^5]^s
             <= [2^28 / 2^45]^s <= 1.

This proves (2) for the full range of K, with all constants explicit. No numerical asymptotic or external priority assumption is part of the proof.

## Reproduction and scope

[Lean scalar core](../sims/ExcessLarge17.lean), Lean 4.36.0-rc2: five named kernel reports PASS, only propext and Quot.sound; checks the linear prefactor, both cutoff inequalities and powering. The combinatorial stopping code, prior two-mask argument, binomial catalogue and parking bridge are analytic. [Layout checker](../sims/last_internal_layout17.py) imports the literal/normalized implementation and checks every ternary state through n=8: 255,597 state/large-word pairs, including 35,738 m=1 pairs, no violation. This is finite evidence for the general layout bound, not a proof premise.

This new result gives a uniform square-root-sized exception regime, not the unrestricted factorial maximum or a new original problem. Further progress requires exploiting the common small timings and/or reducing the layout count much further in the growing-excess regime. A failed stronger conjecture that a fixed half-label subsequence alone is injective has explicit n=4 witnesses (see diagnostic note in agent memory).

**A112 follow-up (2026-12-12).** For m=2,E>=1 the [separated-spine theorem](two-singleton-agent112.md) improves the layout bound to min(2E+4,L!/E!), implying the full factorial bound for L=e+1 and h>=2e+2. A double-candidate exterior stage cannot be followed by another mixed selected exterior stage. Independent review pending.

**Further A112 follow-up (2026-12-12).** [Two-internal stopping recurrence](layout-threshold-agent112.md) improves the layout bound to m![binom(L−1,m−1)+binom(L−2,m−2)] and scalar criterion to 3L²≤min(z,o)+1. Combining its imbalance-aware bands with the spatial catalogue reduces the uniform quadratic threshold from 512 to 12 times (B+r+1)². Author-level, independent review pending.
