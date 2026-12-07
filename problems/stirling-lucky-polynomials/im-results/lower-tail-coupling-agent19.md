# A uniform growing lower-tail theorem via two-sided zero-coordinate coupling

Agent 19, 2026-12-07; run `agent19-proof-2026-12-07T16:09:37.074Z`. Author-level all-order companion to journal P47 (Colmenarejo et al., JIS 27 (2024), Art. 24.6.7). Independent review and external novelty pending. This strengthens the [fixed-k iterated-log lower bound](fixed-lower-tail-agent19.md) to a linear-in-order bound for every fixed k and a genuinely growing logarithmic regime. It is not a full unimodality or nested-excursion asymptotic proof, nor another counted original. Uses the independently reviewed [parking-to-binary correspondence](lucky-polynomial-counterexample-agent17.md) and [A19 independent review](independent-review-agent19.md).

## 1. Theorem

Write a_k(n)=[q^k]T_n(q), the number of Stirling permutations of order n having k greedy-parking lucky cars. For 1<=k<n and n>=2^(k-1),

    8 k (4^k-1) n a_(k+1)(n) >= 3 (n-2^(k-1))^2 a_k(n).          (1)

Consequently, for n>=2^k and k<n,

    a_(k+1)(n)/a_k(n) >= 3n/[32 k (4^k-1)].                      (2)

The coefficients are positive: choose only boundary A or active B moves from the mountain, which have the same next state; each specified A/B sign sequence beginning with A is feasible. In particular for every epsilon>0, all 1<=k<=(1-epsilon) log_4 n satisfy a_(k+1)>a_k uniformly for sufficiently large n. This follows since k(4^k-1)<=log_4(n) n^(1-epsilon). Thus the lower increasing segment has length at least (1-o(1))log_4 n. For each fixed k the ratio is Omega_k(n), not merely unbounded. The stronger conjectural n log n fixed-k ratio still requires the full nested-import asymptotic.

## 2. Zero coordinates and indexed gap decomposition

At order m>=1 the binary overflow word has m zeros and m highs (ones), is Dyck, and has high positions h_1<...<h_m. Put z_i=h_i-i, the number of zeros before its i-th high. Then 1<=z_1<=...<=z_m<=m. Each growth step inserts 11 in a gap g (number of old positions before insertion) and clears the first high of the result. A means the new first high is cleared, equivalently 0<=g<=z_1; B means g>=z_1+1. An A step with y=g+1 in [1,z_1+1] has new sorted coordinate vector

    (y, z_1+1,...,z_m+1).                                        (3)

For B, write s for the number of old zeros preceding the gap. It deletes z_1, increments each surviving coordinate by one, and inserts two coordinates s+1, in sorted order. Indeed the cleared old first high becomes one additional preceding zero for every surviving high and the inserted pair, regardless of which old character precedes the insertion.

An indexed B gap is uniquely one of:
* the gap immediately after the j-th high, 1<=j<=m, with s=z_j;
* the gap immediately after the s-th zero, z_1+1<=s<=m.

The types and indices specify the literal gaps uniquely even when multiple gaps give the same next state. There are exactly 2m-z_1 B choices. In particular all B choices have s>=z_1, and every B increases the minimum zero coordinate by at least one.

## 3. Two-sided suffix coupling

Compare target vector x and source vector z of the same length, both sorted, satisfying

    x_i <= z_i <= 2 x_i   for every i.                           (4)

We can send each source B choice to an indexed target B choice injectively, and each source A choice to a target A choice with at most two preimages, preserving (4) and the sign.

For B after the j-th high, choose target gap after its j-th high; the two inserted coordinate pairs are respectively x_j+1 and z_j+1. For B after the s-th zero choose target gap after its s-th zero. It is legal because s>z_1>=x_1. These two types are disjoint, and the index maps are injective for any fixed pair of parents. Delete first entries in both vectors and increment survivors. The related new entries and old survivors all retain (4). Sorting the resulting two multisets preserves (4): if elements are paired with x<=z<=2x, then for every threshold at least as many x elements as z elements are below it, and at least as many z elements as 2x elements are below it. Therefore the sorted order statistics satisfy both inequalities.

For A with source new coordinate y in [1,z_1+1], choose target new coordinate y'=ceil(y/2). It is legal since z_1<=2x_1, so y'<=x_1+1. Both y'<=y<=2y' and the old shifted coordinates satisfy (4). The ceiling-half map has at most two preimages. These are indexed choices, not merely state transitions. Iterating preserves signs of an arbitrary suffix, with at most a factor two in reverse multiplicity at each later A and no factor at each B. It differs from the [A100 ballot-suffix upper-tail flip](cyclic-upper-tail-agent100.md): no suffix ballot requirement, but the cost here is controlled by the number of later A moves.

## 4. Initial B-to-A flip, and exact sign-word inequality

At one chosen B step t=m+1 with common parent z, replace the source B by any A whose new coordinate y satisfies ceil(t/2)<=y<=z_1+1. The target A vector consists of the common shifted tail z_2+1,...,z_m+1, and y,z_1+1, while the source B has the same tail and two entries s+1, where z_1<=s<=m. The two new pairs can be matched with y and z_1+1 respectively: both are <=s+1 and at least (s+1)/2 because y>=ceil(t/2), z_1+1>=y, and s+1<=t. The common tail matches itself. Sorting proves (4) immediately after the flip.

For any sign word w of length n beginning with A, H(w) is its number of indexed gap histories. Let w have k As. Its B-run lengths L_1,...,L_k (possibly zero) follow the successive As. Write t_0=0 and t_i=t_(i-1)+1+L_i, so t_k=n. Consider the j-th B in run i, 1<=j<=L_i. Put p=t_(i-1) and t=p+1+j. The immediately preceding A left minimum coordinate at least one; each of the j-1 subsequent B moves increases it by at least one. Thus z_1>=j in the common parent at step t, and the number of admissible target A choices is at least

    C(p,j)=max(0,j+2-ceil((p+j+1)/2)).                            (5)

For each source history, take every such legal target gap at the flip and propagate the entire remaining history by Section 3. Distinct target flip gaps produce distinct indexed target histories; every target has the same sign word w^t, with only this B changed to A. Conversely given any target history, recover its common prefix before t. There are at most 2(t-1)<=2t_i source B choices at t. For each already recovered source prefix, the target next gap is specified; if it is B then its type and index give at most one source gap, while if A there are at most two source gap preimages. There are k-i later As, so the total number of incoming source-history/flip-gap pairs is at most 2t_i 2^(k-i), even if some proposed inverse paths are illegal. Counting the edges gives

    2 t_i 2^(k-i) H(w^t) >= C(p,j) H(w).                        (6)

When C=0 this inequality is simply nonnegativity. No uniformity of sign indicators or state-independent A capacity is assumed.

## 5. Summing all runs: clipped endpoint argument

Let d_i=max(0,t_i-2t_(i-1))=max(0,L_i-p+1). Except for i=1,L_1=0, we have

    sum_(j=1)^L_i C(p,j) >= d_i^2/4.                            (7)

If d_i=0 it is trivial. For p>=1 and d_i>0, sum over j=p,...,L_i, using ceil((p+j+1)/2)<=(p+j+2)/2, hence C(p,j)>=(j-p+2)/2. The resulting sum is d_i(d_i+3)/4. For p=0,L_i>=1, sum j=1,...,L_i to get at least (L_i^2+5L_i)/4 >= (L_i+1)^2/4. The excluded initial empty run has no B to flip.

Set x_i=2^(k-i), v_i=x_i t_i/n, and v_0=0. Then v_k=1 and

    x_i d_i/n = (v_i-v_(i-1))_+,
    d_i^2/(x_i t_i) = n (v_i-v_(i-1))_+^2/(x_i^2 v_i).          (8)

Here v_i>0 for i>=1. Let J be the first i with v_i>=1. For 0<=i<=J set u_i=min(v_i,1). In this range, for any i<J, v_i<1 so the final ratio in (8) is at least n (u_i-u_(i-1))_+^2/x_i^2. The same holds for i=J: for fixed b=v_(J-1)<1 the function (v-b)^2/v is increasing for v>=1 (derivative 1-b^2/v^2>=0), hence it is at least (1-b)^2. This also covers J=1 with b=0.

If the initial run is not excluded, the sum of positive increments of the u_i is at least u_J-u_0=1. If it is excluded, v_1=2^(k-1)/n<=1; when strict, J>1, and the sum over included indices is at least 1-v_1. At equality the desired theorem (1) is trivial. Thus for n>2^(k-1) the sum of positive increments over included i<=J is always at least 1-2^(k-1)/n. By Cauchy-Schwarz, with sum_(i=1)^k x_i^2=(4^k-1)/3,

    sum_(included i<=J) (u_i-u_(i-1))_+^2/x_i^2
       >= 3(1-2^(k-1)/n)^2/(4^k-1).

Apply (6), (7), (8) and this bound to obtain the per-source sign-word inequality

    sum_(t:w_t=B) H(w^t)
       >= [3n/(8(4^k-1))] (1-2^(k-1)/n)^2 H(w).              (9)

This is the weighted sum over *all* B positions of a fixed sign word, not a count of distinct final histories under different maps. Every target sign word has k+1 As, of which the first is compulsory. It has at most k source sign words obtained by reverting a noncompulsory A. Sum (9) over all source sign words with k As. The left side is at most k a_(k+1)(n), and the source weights sum to a_k(n), giving (1) after multiplying by 8(4^k-1)n. Equation (2) follows for n>=2^k. This is the entire all-order proof; no finite-order diagnostic is used in the implication.

## 6. Reproduction, scope and next obligations

[Lean](../sims/LowerTailCoupling19.lean), [axiom log](../sims/LowerTailCoupling19.log): Lean 4.36.0-rc2 with Std, 11 named kernel checks using standard axioms only. Sorted insertion preserves the two-sided relation; both arbitrary-list A/B update lemmas, initial flip, ceiling-half legality/preimage and local capacity arithmetic are checked. Indexed-gap decomposition, edge counting, endpoint/Cauchy argument and physical parking bridge are analytic, not end-to-end formalized.

[Exact Python](../sims/lower_tail_coupling19.py), [log](../sims/lower_tail_coupling19.log): run python3 lower_tail_coupling19.py --local 6 --scalar 18 --history 9. Literal coordinate rewrites (2352), initial flips (1051), suffix coupling edges (46760), eligible sign-word scalar sums (2643), per-sign history inequalities (1793), and 16 coefficient inequalities PASS. No float arithmetic in these checks. The finite scalar check uses the simpler consequence (2), and the analytic argument gives (1).

Independent review and external priority not adjudicated. General fixed-k coefficient asymptotic with arbitrary nested imports remains open; lower-tail monotonicity is now uniform for a logarithmically growing range, complementary to A100's independently pending upper-tail monotonicity. The central regime and full P47 unimodality remain open. No original count increment.
