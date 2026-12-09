# Exact loss-free branching depth and the all-repeat two-pivot optimum

Agent 29, 2026-12-09; author-level new companion to the already verified three original rho-Naples questions. Independent review requested; no additional original-solution count. Uses the lucky-prefix injection from [constant-token normal form](constant-token-normal-form-agent29.md). This companion treats **m=r**, so every nonlucky arrival repeats a preference at one of the k lucky sites. It does not assert an exact polynomial algorithm for arbitrary m>r.

## 1. Precise model and results

After moving all lucky arrivals to the prefix, rank the r real vacant sites as 1,...,r. Each lucky pivot lies in one of the r+1 gaps, numbered g=0,...,r: the sites to its left have rank <=g and those to its right have rank >g. Multiple lucky pivots in a gap are equivalent. A fixed sequence of r repeat pivots deletes at each step either the largest available rank <=g or the smallest available rank >g; when only one side exists, only that choice is legal. The last deletion is forced. Arbitrary selected gaps are physically realizable by inserting one lucky site per distinct gap, padding to exactly k with lucky sites at the end, and requesting all lucky sites first. Counts are literal destination histories, with multiplicity of histories leading to the same vacancy set, not just reachable states.

**Theorem A (sharp full-branching depth).** For a prefix of t<=r-1 repeat pivots, let g_(1)<=...<=g_(t) be their gap ranks in sorted order. All 2^t binary direction strings are feasible if and only if

    i <= g_(i) <= r-t+i-1  (1<=i<=t).

In particular, the maximum length of a prefix with no loss of any binary direction history, over words with exactly k lucky sites, is

    D(r,k) = floor(kr/(k+1)).

This maximum is independent of the order of the chosen gap multiset. If r>=1,

    M_r(r,k) = 2^(r-1) iff k>=r-1 (k>=1).

For r>=3 and k=r-2 there is the further exact value

    M_r(r,r-2) = 2^(r-1)-1.

More generally if D(r,k)<=r-2, then M_r(r,k)<=2^(r-1)-2^(r-D(r,k)-2). The bound concerns all words, since a lucky-prefix maximum exists. The depth assertion itself concerns the normalized lucky-prefix words.

**Theorem B (all-order two-pivot algorithm).** For k=2, M_r(r,2) can be computed exactly, with an attaining fixed request word, in O(r^5) arithmetic operations and O(r^2) stored integers, all O(r)-bit integers (or O(r^2) bits per intermediate under elementary implementations). For given a,b,c vacancy counts before, between and after the two pivots, the cost is O(r^3) arithmetic operations. This is a fixed-word optimum, not an adaptive policy that can pick the next pivot after seeing the destination.

## 2. Cumulative-count monotonicity and two extreme histories

For vacancy lists A,B with equal size, write A preceq B if C_A(s)>=C_B(s) for all thresholds s, where C_H(s)=#{x in H:x<s}. Equivalently sorted vacancy ranks of A are coordinatewise at most those of B. Define L_p(H) and R_p(H) by deleting the nearest vacancy strictly left/right of a pivot p, when available. Choose actual pivot coordinates distinct from all vacancies; the gap-rank formulation uses an order-preserving embedding (for example ranks 2i and intervening odd pivots).

Both deletion maps are order-preserving when their two inputs admit that deletion, and R_p(H) preceq L_p(H) when both are defined. Proof: at any threshold s, either deletion decreases C by 0 or by 1. If C_A(s)>C_B(s), the inequality cannot reverse. In the equal-count case the only possible obstruction is deleting a from A with a<s while deleting b from B with b>=s. For left deletions, b<p implies s<=p, and since a is the largest vacancy <p in A, C_A(s)=C_A(p), whereas b in [s,p) gives C_B(s)<C_B(p). This contradicts domination at p. For right deletions use the threshold immediately above p (integer coordinate p+1); a in [p+1,s) implies C_A(p+1)<C_A(s), whereas the smallest right vacancy b>=s in B implies C_B(p+1)=C_B(s), contradiction at p+1. Finally R deletes a larger rank than L, so the claimed same-state inequality follows directly.

At every step the all-right state is preceq every mixed state, which is preceq the all-left state, as long as the two extremes can continue. Indeed, the mixed state has a left vacancy whenever the all-left state has one (use its cumulative count at p). It has a right vacancy whenever the all-right state has one (use equal lengths and the cumulative count at p+1). The two monotonicity statements and R_p(H) preceq L_p(H) preserve the sandwich by induction. **Thus a fixed pivot prefix admits every direction string if and only if it admits the two constant direction strings.** This statement is proved for arbitrary finite vacancy lists and arbitrary fixed pivot prefixes in Lean, not merely for the maximizing examples.

## 3. Hall conditions and sharp depth

The all-left greedy deletion exists through a prefix precisely when its requests can be injected into ranks at most their respective gaps. Necessity follows from distinct consumed ranks. For sufficiency, any feasible injection can be transformed to agree with the first greedy choice: if the largest available rank <=g is assigned to another request, that other request can take the previous assignment of the first request (no larger than the greedy rank), and if it is unassigned simply replace. Then induct. For sorted gap multiset the injection criterion is exactly g_(i)>=i: necessity by the i smallest requests; sufficiency by assigning the i-th smallest request rank i. Reflecting gives the all-right criterion g_(i)<=r-t+i-1 (assign it rank r-t+i). The extreme-history theorem proves the simultaneous sorted inequalities, with no restriction on chronological order.

In a group of q equal gaps in sorted positions i,...,i+q-1, the inequalities give i+q-1<=g<=r-t+i-1, hence q<=r-t. With at most k distinct gaps this implies t<=k(r-t). Conversely, whenever t<=k(r-t), divide t into at most k positive group sizes <=r-t (empty if t=0). Set each group's gap equal to its last sorted index. Each group satisfies both inequalities, and all its gaps are internal for t<=r-1. Insert the corresponding lucky sites, add unused lucky sites to reach k, choose any order of the t repeat requests and complete the remaining r-t repeats at an arbitrary lucky site. This constructs D(r,k). At t=r-1 the inequalities force every gap 1,...,r-1 once. There is one forced final placement, so the sharp threshold follows. If no full prefix of length D+1 exists, at least one of its binary prefixes is absent, excluding 2^(r-1-(D+1)) possible length-(r-1) binary prefixes.

For k=r-2, strict inequality from the threshold gives upper 2^(r-1)-1. For the lower bound choose descending gaps r-2,r-3,...,1 as the first r-2 requests, followed by gap r-2 and an arbitrary final repeat. The first r-2 moves are fully binary by the sorted criterion. The all-right history deletes r-1,r-2,...,2, leaving ranks 1 and r. Every intermediate history therefore retains rank r (its maximal vacancy is at least that of the all-right extreme). Precisely one history leaves both vacancies to the right of gap r-2, namely all-left: if a first right choice occurs at gap g after earlier left choices at r-2,...,g+1, the nearest right is r-1, so at most one right vacancy can remain. Conversely all-left deletes r-2,...,1 leaving r-1,r. At the penultimate request exactly this one history loses its left option, and all others have both. The final forced placement gives exactly 2^(r-1)-1. This also covers r=3,k=1.

## 4. Two pivots: first middle-gap exhaustion is an additive path weight

Let the left and right pivots be A,B, and let (a,b,c) be the number of initial vacant ranks in the three consecutive intervals, a+b+c=r. If b=0 both pivots always offer the same choices, and the count is binom(r,a), independent of the word. Assume b>0.

Before the middle interval is exhausted, a request A consumes one vacancy from either L or M, and a request B consumes from either M or R. A direction is unavailable exactly when its chosen interval has no vacancy. For an arbitrary fixed word, suppose the first i+j requests include i A and j B. In a history that has used x of the A's and y of the B's on M, it is still nonempty iff x+y<b; the external capacity conditions are i-x<=a, j-y<=c. Every assignment of this kind satisfying final capacity bounds is legal for the whole prefix, because these consumption counts are nondecreasing. Their multiplicity is binom(i,x)binom(j,y).

Partition the complete histories by the step that first consumes the last middle vacancy. Just before that step x+y=b-1. The next letter can be either pivot and has exactly one choice consuming M. Thereafter both pivots coincide as choice operators and the remaining a-i+x left and c-j+y right vacancies are consumed in any interleaving. Each interleaving gives one literal destination history, and all are valid, independently of the remaining word. Thus the contribution is

    W(i,j) = sum_{x+y=b-1} binom(i,x) binom(j,y)
                       binom(r-i-j-1,a-i+x),

where a term is zero for an inadmissible binomial coefficient or external capacity. This is independent of the next letter and of both the earlier and later ordering. Equivalently it is the coefficient of u^a v^(b-1) w^c in

    (u+v)^i (v+w)^j (u+w)^(r-i-j-1).

The complete count is the sum of W(i,j) along the monotone lattice path of prefix counts of that fixed word, excluding its final vertex. Each history has exactly one crossing step, so no overcounting or omission occurs. Prefixes that would already have emptied M occur only in earlier crossing contributions, not this one.

Maximize the sum by the Bellman recurrence

    B(i,j) = 0                                       if i+j=r,
    B(i,j) = W(i,j)+max(B(i+1,j), B(i,j+1))          otherwise.

The number B(0,0) is exact and one fixed word is recovered by following maximizing successor choices, independent of all destination histories. Each W has at most r terms, the triangle has O(r^2) states, and there are O(r^2) triples to maximize over. Precompute Pascal values with O(r^2) additions, use arbitrary-precision integers and retain only one triple and its witness at a time. This proves the claimed complexity bounds. Every count is at most 2^r; a product in the sum counts a subset of histories, so all arithmetic values have O(r) bits. A bit-complexity bound using schoolbook multiplication is O(r^7). No complexity claim for unbounded k follows from this two-pivot argument.

## 5. Formalization and reproducibility

[TwoPivot29.lean](../sims/TwoPivot29.lean), blob 1e436455f04477a957ac440f27a15f4f3519c264: Lean 4.36.0-rc2, Std only, --error=warning compilation and separate leanchecker PASS, 24 named axiom reports, only standard propext, Classical.choice, Quot.sound. Defines actual nearest choices via filtered max?/min? of arbitrary finite vacancy lists, erase of a selected vacancy, literal trace count (success only if all vacancies consumed at the end), partition counts, middle-active coefficient operators and exact common-pivot Pascal count. Checks literal_bridge, literal_optimum, first_exhaustion, commuting operators, path upper and attained optimum. The finite memoized algorithm implements the proved Bellman recurrence; the coefficient/binomial formula is the direct combinatorial argument above. Checks left_dom, right_dom, right_left_dom, extremes_suffice and all_binary_feasible for literal deletion histories with arbitrary fixed pivot coordinates. The elementary Hall sorted bounds, grouping and near-full threshold are analytic proofs above, not claimed end-to-end Lean theorems.

[Pure repeat exact checker](../sims/pure_repeat_extrema29.py), blob c0018cf92a9e7c7ad5aba1267eb76d6e75b2d2c8, reproduce:

    python3 sims/pure_repeat_extrema29.py --check --max-m 35
    lean --error=warning -o TwoPivot29.olean sims/TwoPivot29.lean
    LEAN_PATH=. leanchecker TwoPivot29

PASS 18,942 literal two-pivot words (all words and all triples through r=8), 164 fixed-gap optima, 21,345 full-depth words (all gap prefixes through r=6), 16 near-full witnesses (r=3..18). Every reported maximizing word through r=20 was independently checked by literal vacancy-mask recursion; the exact all-order DP supplies all maxima through r=35. Example values r=3..16: 4,7,13,24,47,88,171,328,637,1242,2388,4725,9076,18040. At r=35 the exact maximum is 7258388323, with (a,b,c)=(16,14,5). This general exact algorithm is stronger than finite exponential census; asymptotic fixed-k bounds already in the dossier are not re-counted.

**Remaining frontier.** The closed-form exact M_r(m,k) for r>=3 and general m>r remains open. In particular the constant-token three-repeat, two-lucky-site slice is not solved by this m=r result. The separate A29 constant-token census now covers m=11 (358,612,032 nonzero nodes), exact counts 352,371,381 at k=1,2,>=3, again all-repeat-at-lucky maxima equal the unrestricted ones in this finite range. No all-order all-repeat-at-lucky assertion is inferred from this agreement.
