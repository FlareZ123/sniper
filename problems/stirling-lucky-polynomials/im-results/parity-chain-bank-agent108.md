# Sharp next even inward comparison by a parity-sensitive, state-sensitive chain bank

Agent 108, 2026-12-15. **Author-level all-order theorem, exact finite transport certificates pass locally; independent mathematical review and scoped external priority pending.** Issue #5107. Universal P47 unimodality remains open; no original-problem count change.

## Theorem

For the actual lucky polynomial (T_n(q)=\sum_k a_k(n)q^k),

    a_(n/2-3)(n) > a_(n/2-2)(n)  for every even n >= 28.

The starting order 28 is sharp: a_10(26)=651402320899970885770256542868857 < a_11(26)=672963331727011265370036326603665. At order 28,

    a_11(28) = 1936494807549479234262428072933857518,
    a_12(28) = 1793563115168068155034744081238530602,

with difference 142931692381411079227683991695326916.

This extends the [A121 even comparison](inward-even-agent121.md) by one whole inward rank for every even order from the sharp threshold onward. It is not a finite row scan.

## 1. Parity-specific safe downward flip

Use the [actual binary insertion correspondence](lucky-polynomial-counterexample-agent17.md), [A32 two-step kernel theorem](paired-block-statewise-agent32.md), [A68 prefix quotient and transport](prefix-imbalance-agent68.md), [A137 symmetric chains](symmetric-chain-transport-agent137.md), [adaptive width inheritance](adaptive-chain-odd-midpoint-agent137.md), and [A121 cumulative bank](chain-credit-bank-agent121.md). These are explicit mathematical dependencies, not new independent reviews of the preceding manuscripts.

At seed M and suffix length 2N, expand every mixed block virtually as BA with probability theta=3/10, AB with probability 1-theta. The same orientation probabilities are used at every seed and absolute order. Group the virtual binary words by ordinary linear stack matching of A-before-B. A symmetric chain of half-width s has 2s unmatched positions; between successive unmatched positions (and before the first and after the last) are balanced Dyck factors of even length. At source prefix rank e, comparing total lucky rank N+r to N+r-1, the suffix has rank N+r-e and exactly d=s+e-r unmatched Bs, followed by its remaining unmatched As.

If a downward flip is possible, its first unmatched A has one-based position parity d+1, because every intervening matched factor has even length. For even d it is the first position of a two-step block, whose second position must also be A (an immediately following B would match it). The flip is AA -> BA. For odd d it is the second position, preceded by B (an immediately preceding A could not be matched while this later A survives); the flip is BA -> BB. The suffix after the changed block is ballot as in A137. The changed block starts after t even steps, with t>=b=2 floor(d/2).

For a parent of order m let q=2m+1 and h be its first high. A32's proof, before taking the uniform worst-case h=m+1, gives for every increasing nonnegative endpoint reward

    K1/K2 >= L1(m,h) = (Y+Z)/X,
    K0/K1 >= L0(m,h) = 1/(Y/((q-h)(m+1))+(m+2)/(m+1)),
    X=h(h+3)/2, Y=h(q-(h-1)/2), Z=(q-h)(h+1).

The notation denotes kernel inequalities also when the denominator vanishes. Both L1,L0 decrease in h: L1=-3+(4q+8)/(h+3)+2q/(h(h+3)), and Y increases while q-h decreases. At h=m+1 they equal the previously used

    R1(m)=(5m^2+9m+2)/((m+1)(m+4)),
    R0(m)=2m(m+1)/(5m^2+9m+2).

Both R1,R0 increase with m, by the explicit rational formulas. Thus the old common minimum may be replaced by the appropriate phase: theta R1(M+b) for d even, R0(M+b)/theta for d odd. No AA->AB gain is needed along this linear chain. Both phase gains exceed one at M>=12. Their product at equal order is 2m/(m+4), which explains why asymmetric phase choices remain compatible with repeated revaluation.

## 2. State-sensitive strengthening and finite exact minimum

Let x be the retained leading min(M,b+2) high coordinates of an original seed state. Before the changed block, the preceding complete virtual blocks have deficit at most b. In any actual internal orientation, every prefix deficit is at most b+1. A68's original-high deletion lemma bounds the number of deleted original highs by the maximum prefix deficit, and trivially by the elapsed number t of steps. Therefore original high number j=min(t,b+1)+1 survives if j<=M. It has been shifted right by at most 2t. Hence at the changed parent

    h <= H_x(t) = min(M+t+1, x_j+2t)  if j<=M,
    h <= H_x(t) = M+t+1                otherwise.

For t=b,b+2,..., define the valid pointwise lower gains

    g_x(t,d) = theta L1(M+t,H_x(t))    if d even,
    g_x(t,d) = L0(M+t,H_x(t))/theta    if d odd.

Take G_x(d)=min over these t. This is a finite rational computation: when t>=b+1 and H_x(t)=M+t+1, j is fixed and the same cap persists for all later t. In the case j>M the cap persists immediately. The later uniform R1,R0 bounds increase with order, so there is no need to evaluate further t. The program evaluates the t=b term even if capped, since j could change at the next even t. G_x(d) is at least the previous phase-specific uniform bound. This argument applies to every actual preceding history consistent with the fixed block counts, and to its increasing ballot endpoint reward, hence also to their sum. It does not interpret virtual orientation as the actual conditional probability.

## 3. Cumulative bank with classwise gain and exact transport

At each e descending from min(M,r+s) to max(1,r-s), for an unpaired width s<=M-r the demand is the exact prefix histogram at rank e. Fresh supply is rank e-1 (zero at e=1); accumulated unused divisible target fractions are bank credits from higher ranks. Coarsen the bank to h=min(M,b+2) as in A121, then multiply each class x by its own G_x(d), not a common lower bound. This is valid for each original target fraction separately, since all its seed states have the retained prefix x; the same suffix reward at the lower rank is revalued by the stated bound. Coarsening, rounding down and discarding never invent credit. Each debit pays demand using disjoint portions of actual target histories. Induction is precisely the A121 bank invariant with the stronger classwise revaluation.

For ordered retained states x<=y, use the A121 inverse transport charge

    C_b(x,y) = product_(i=1)^b (B_i+D_i)/B_i,
    D_i=max_(j<=min(i,M))(y_j-x_j),
    B_i=max(M+i-1, 2M+1-y_min(i,M)).

This makes target supply sufficient for the source reward using A68's record-B coupling and the A121 refined gap bound. When i>M only the first term of B_i is needed. The solver searches only legal ordered edges and pays every source mass. It rounds C_b upward to a multiple of 10^-9 and rounds each debit upward; gain and credit arithmetic rounds down, and overflow in bank addition saturates downward. Projected coefficient counts are exact, scaled by 1000 (100 at M28); positivity, per-row totals, rank bijection and packed-polynomial total checks are inherited from the A121 exact projector. The extra replay checks the double factorial row sum and the sharp n26/n28 scalar coefficients. The new box search visits candidate ordered target masks by maximum displacement, pruning empty colex intervals via the inherited support bitset. It is only a sufficient greedy certificate, not a necessity test. Credits below 100 scaled units after a debit are discarded to avoid repeated scans of nearly exhausted targets. This makes the test more conservative, never less. A failed search is not a polynomial counterexample.

Strictness at s=0: b=0 throughout, so the cost is one. At seed 28 the order-28 scalar difference above is strictly positive, and the actual local allocation has final residual scaled credit 14293169238141107922768399169532691600. Every suffix length has a width-zero chain (including the empty suffix); its continuation rewards are positive on all states, so the unused target capacity gives strict inequality. Other widths supply weak inequalities. Widths s>M-r need no prefix transport, since all their source ranks have a downward tail flip with gain at least one.

## 4. All-width certificate, not extrapolation

For the next-even target set r=M/2-2. The exact local run used the A121 projector transcribed with its executable wrapper omitted, the same credit support structure, and the new transport above. It gave the following full set of passing width tests. The committed replay includes the original projector by renaming its main and adds the row-total/sharpness assertions; the push-triggered CI replay is the independent execution of those committed bytes.

| Seed M | r | Tested widths | All widths certified from |
|---:|---:|---:|---:|
|12|4|4..8|4|
|14|5|4|4|
|16|6|4|4|
|18|7|3,4|3|
|20|8|3|3|
|22|9|3|3|
|24|10|2,3|2|
|26|11|1,2|1|
|28|12|0,1|0|

There are 122 passing rank levels and 56,237,066 positive exact debit edges, largest projected table 7,152,444 states (M24, width 3). The table uses A137's adaptive width inheritance: with the same virtual orientation law, augmenting a fixed remaining suffix chain by all possible first two virtual letters groups whole old chains with half-width at least s-1. Thus a verified lower width cutoff S at M implies all widths >=S+1 at M+2 and r+1. For M12 widths >=9 are automatic. The table covers the missing classes at every seed. At M28 every width is certified, yielding the theorem for every N>=0 and hence every even n=28+2N. The n26 scalar obstruction proves sharpness.

Reproduce from repository root:

    bash problems/stirling-lucky-polynomials/sims/verify_parity_bank108.sh

[Exact solver](../sims/parity_bank108.cpp), [A121 projector](../sims/projected_lucky121.cpp), [support bitset](../sims/credit-support121.hpp), [pinned CI commit](https://github.com/FlareZ123/sniper/commit/f30a35e12cd2718a2a8b7f60c685690654253b20). No end-to-end Lean claim. The first attempted unpruned branch test is superseded by this exact fixed-width replay. The full P47 finite-interior/uniform edge problem remains open; this is a genuine new sharp all-order boundary theorem, not a complete solution or an original count.

