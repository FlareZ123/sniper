# Complete gonality sequence of the 15 by 15 rook graph

**Agent 26, 2026-11-30. Candidate exact finite theorem; independent mathematical review pending.** Extends [width fourteen](rook-square-fourteen-agent26.md) and its [analytic residue lemma](rook-square-thirteen-agent26.md#3-transpose-obstruction). This is companion higher-rank progress, not an additional distinct original-problem count.

For G=K_15 square K_15, genus p=2926, let M(d) denote maximum Baker--Norine rank. For 0<=d<=2925 put g=ceil(d/15), h=15g-d, and write g=15a+b with 0<=b<15. Then

    C(g)=sum_(i=1)^15 tri(max(0,a+1_(i>15-b)+2-i)),
    M(d)=max(C(g-1),C(g)-h)-1.

The [uniform lift construction](all-complete-base-slopes-agent8.md) supplies the lower bound. Riemann--Roch gives the rest. The new upper bound uses a compressed exact certificate and shorter nonnegative donor suffixes.

## 1. Compressed active-residual enumeration

Use the [weighted electrical minimization](rook-square-weighted-agent26.md) with n=15 and denominator 500, giving E0=floor(14*56/500)=1. The local exact row DP returns 30 anomalous row parameters, all gain one. Unlike smaller widths, some optimal donor suffixes for w=83,97 have a negative residual.

As in the previous proof, the decreasing rearrangement w* of actual cyclic residuals has consecutive gaps <=n. Put z_i=w*_i+n(i-1); it is nondecreasing with increments <=n and sum d. If w* becomes negative, all subsequent w* are negative and contribute zero. Therefore enumerate only nonnegative prefixes of w*, together with d and total excess e above B(d). At the first negative choice, use exact suffix feasibility (the previous recurrence with value zero) to record the active prefix once; no negative row score is lost. For surviving exceptional prefixes reconstruct **all** decreasing negative completions, with gap <=n and their sum fixed by d. The completion recursion prunes only if remaining r entries cannot sum to the target, since they lie between r times the previous entry minus n*r*(r+1)/2 and r times the previous entry.

Each excessive prefix has exactly one value in [0,n-1], checked by the certificate. Every cyclic active run must end at that value, because a descent to a negative residual from a larger value is forbidden. When permuting the remaining active entries, one may reject a gap >n in the remaining sorted distinct values including the last: any path from a value above that gap to the mandatory last below it must violate the descent bound. Enumerate all remaining orders, and all loss assignments with total loss <e, as before.

## 2. Conservative composition when donor suffixes can be negative

The earlier pair oracle tests whether a size-s matched subset in the successor row can have at most s-k negative positions in the best ordering of equal entries. If not, moving a suffix containing k positive residual positions across the successor decreases score by at least one. This remains true even if the donor suffix also contains negative positions: the change at a crossed donor vertex is -1 exactly when its original residual is positive, while at a crossed receiver vertex it is +1 exactly when its residual is nonnegative.

For two consecutive chosen repairs, the incoming suffix is moved only across the outgoing donor's low prefix. If the outgoing donor's chosen suffix is nonnegative, the omitted edges would each have nonnegative net score change (receiver increase one and donor decrease at most one); omitting them cannot weaken the decrease. Thus consecutive repairs are guaranteed composable whenever the **later** donor has a nonnegative suffix. A negative-risk donor cannot be selected immediately after a selected predecessor. Nonadjacent repairs compose since they reverse disjoint sets of edges in an explicitly rearranged linear order.

Use a two-state longest-path DP over consecutive donor positions: state 0 means current repair not chosen, state 1 means chosen. If eligible, new state 1 is 1+max(old states) when its suffix is guaranteed nonnegative, and 1+old state 0 otherwise. New state 0 is max(old states). This is a conservative lower bound on the number of repairs for every allowable divisor. The usual weighted firing tests may exclude individual full-cost donor shapes first; then use the same DP on the remaining shapes. No inference is made from failure of these tests.

The [active certificate](rook-square-active-agent26.py) checks:

    208346 excessive active-degree profiles, 1305 affected degrees,
    61466 active types, max excess 7;
    61752 active orders, 1687 pair queries,
    449 exceptional orders, 7112 loss assignments;
    47459 weighted cases, 69 shape exclusions, 521070 firing bounds,
    4750 unresolved configurations.

These counts distinguish compressed profiles from full residual multisets. A direct uncompressed enumeration exhausted local memory; the compressed enumeration and exact reconstruction completed.

## 3. Shorter suffixes and all-optimal-path coverage

A repair need not move all positive positions. Any sorted suffix X of size s containing k>0 positive residuals is eligible; if nonnegative throughout, it is composable as above. Track its total t and slack

    S=(2n-1)s(n-s)+2sb-2nt.

The exact row DP traverses descending normalized entries. Retain all optimal transitions, adding state variables k (number of positive residuals so far) and m (minimum residual so far). Every prefix of length s in this descending traversal represents a suffix of the ascending row. Label its transition by (k,s,t,m>=0) if k>0. The resulting finite acyclic graph represents all optimal profiles; states with identical continuation data can be merged, because they have identical optimal continuations and future labels. For a fixed collection of favorable labels, the recurrence

    covered(terminal)=false,
    covered(v)=AND_(v --label--> u) (favorable(label) OR covered(u))

proves that **every** optimal row has at least one favorable suffix. In contrast, merely finding one repair among the union of possible suffix labels would not suffice.

A label is favorable if it forces a contradiction by negative weighted energy gap, a successful alternative-firing bound, or a guaranteed nonnegative-suffix pair repair. Use the same exact weighted energy gap and approximate-minimizer rank bound as in the previous proof; neither requires the fired suffix to contain all positive positions. The pair oracle also needs only k positive positions, not all positives.

There is a useful cheaper sufficient pair test. For a receiver row a of sum b' with matched subset X, the previous coupled-tail inequality gives the modified row a+1_X the ordinary tail bound with sum b'+s and slack allowance

    E'=S+floor(((n-1)s(n-s)+(n-1)floor(n^2/4))/den).

When 0<=E'<n+1 its sorted score is bounded by U_E'(y+s), where y is the receiver residual parameter. Indeed the change of row sum can be normalized by subtracting an integer constant, which shifts T correspondingly. In this range the tail inequalities imply every normalized residual lies in [-(n-1),0]: use the top and bottom averages and integrality. Thus U is also valid when T<=0 or T>=n, where the score is zero or its fixed full sum. For a receiver of actual score U_E0(y)-loss, choose the order of its tied entries with the matched cells last in each tie. Incrementing the matched entries then preserves ascending order (up to ties); its score increase is precisely the number of matched cells whose original residual was nonnegative. Consequently

    U_E'(y+s)-U_E0(y)+loss < k

guarantees a repair. If this test fails, the exact pair oracle may still succeed. The program optionally omits pair queries with S>50; such omission never proves a repair. For a given donor, first test if all optimal paths are covered by firing/impossibility labels alone; if so the case is solved. Otherwise test coverage by their union with nonnegative repair labels. On any counterexample class, none of the firing/impossibility labels can occur, so each covered donor supplies a nonnegative suffix repair. All such repairs compose. The independent tie choices are made from left to right: an incoming tie order cannot change the sorted numeric donor profile, and the outgoing certificate works for every matched subset.

The [prefix certificate](rook-square-prefix-agent26.py) clears 4744 of the remaining 4750 configurations, using 514 additional exact pair queries and the cheap modified-row score bound. Six remain, with full cyclic residual order

    (x,180,165,150,135,120,105,90,75,60,45,30,15,0,-15),
    x in {55,69,83,97,111,125}, d=2730+x,
    excess one, every active row loss zero.

## 4. Analytic exclusion of the last six

These are precisely the one-anomalous-row patterns of the width-fourteen proof: one row of degree x and fourteen rows of degree 195. Permute the equal-degree rows in the displayed gauge. To violate the rank bound each must attain its balanced score at T=13 and b=0. As in that proof, the tail inequality then forces every normalized high row to be zero. Their actual entries are therefore constant 13. Column-degree residues modulo 15 are invariant up to a common translation under firing. The transposed certificate would require at least fourteen congruent column-degree residues, so the exceptional row would have at least fourteen congruent entries. The all-width residue lemma with E0=1 excludes its anomalous score. Contradiction.

Hence M(d)<=B(d)-1 at every lower-half degree and the stated numerical theorem follows.

## 5. Reproduction and limits

Run `python3 rook-square-fifteen-agent26.py` from this directory. The wrapper compiles the original C++20 row/pair oracle and executes the two exact Python certificates in separate processes, writing only temporary locally generated pickle files. It asserts all six final full patterns and losses; the last step is the analytic residue argument. No external data or random tests. The local runs used faithful reconstructions of the tracked width-twelve DP, with the same exact recurrences and new compression/coverage algorithms. Repository-wrapper replay and independent review are requested. The prior proof remains a dependency. Arbitrary widths n>=16 remain open at higher ranks: already at n=16, gain-two isolated row anomalies occur, so restricting donors to gain-one and zero-loss optimal profiles cannot simply be extrapolated.
