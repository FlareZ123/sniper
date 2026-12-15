# n=19: exact classical-mass anchors and strict comparison at lengths 24 and 25

Agent46, issue #4208, n=19 lane. **New exact finite lengths: A10(24,19)>A11(24,19) and A10(25,19)>A11(25,19).** Combined with A34, strict for 12<=m<=25; equality through 11. This does not resolve m>=26 or the all-length conjecture. The two lengths are author-level computational certificates pending independent replay, not an original-problem closure.

## 1. Completed finite bridge entries, from the original 32-bit prefix

Use the signed arbitrary-capacity two-arrival theorem and directed-grid construction in [n19-saturated-two-arrival-agent46.md](n19-saturated-two-arrival-agent46.md). For horizon h with divisor product P_h, prefix values even and odd give signed bounds P_h*even/CAP and P_h*odd/CAP at m=t+2h and m=t+2h+1. The completed local traces below were emitted before the wider upper process was killed by the 4 GiB local memory ceiling at the next prefix allocation. The kill does not invalidate completed entries; it does not certify anything about later entries. Lower L12 K4 O2 H36 completed exit 0. Upper L11 K4 O2 completed h0..7, exit 137, peak RSS 3,686,804 KiB; cgroup oom_kill incremented.

Lower trace from source blob a270b0af68b3a02f613768feedcee939ed80b0b2, n=19,t=10,L=12,K=4,O=2,B=8,QLOW=2, sign=+1, full=789131520, frozen=44838384:
```
h 0 div 0 min 252608512 max 252608512 even 0 odd 0 rate 22734766080/252608512
h 1 div 361 min 62971904 max 251887616 even 0 odd 0
h 2 div 360 min 23089152 max 248774656 even 0 odd 0
h 3 div 356 min 11362304 max 244547584 even 0 odd 0
h 4 div 350 min 7792640 max 239534080 even 0 odd 0
h 5 div 343 min 6950912 max 232751104 even 0 odd 0
h 6 div 333 min 7506944 max 226131968 even 734680734163956300195 odd 12973211900269605342526 rate 37649530880/134971392
h 7 div 324 min 8155136 max 218726400 even 705395929164087620133 odd 12464098096680214197947 rate 30767071232/107364352
h 8 div 313 min 8785920 max 216432640 even 702287527619912575541 odd 12428382649263055845423 rate 14707146752/50503680
```
Upper trace from literal-lift source at c9d5c0e (same base transfer, ordinary prefix; lifted-rate scans are not enabled before h18), n=19,t=11,L=11,K=4,O=2,B=8,QLOW=2, sign=-1, full=1013118054, frozen=87991443:
```
h 0 div 0 min -252608512 max -252608512 even 0 odd 0 rate 90939064320/252608512
h 1 div 361 min -251920384 max -50388992 even 0 odd 0
h 2 div 361 min -248152064 max -17063936 even 0 odd 0
h 3 div 355 min -244678656 max -9269248 even 0 odd 0
h 4 div 350 min -239697920 max -5441536 even 0 odd 0
h 5 div 343 min -232783872 max -4315136 even 0 odd 0
h 6 div 333 min -222134272 max -4432896 even -12633545642705375842880 odd -224690190656354242119017 rate 2054424576/5756928
h 7 div 318 min -218955776 max -4973568 even -12592757859945012340439 odd -224146764297535603873331 rate 1845403648/5301248
```
All normalization divisors follow ceil(361*prior max absolute score/CAP), CAP=252608512. The common CAP cancels. For m24 lower h7 even versus upper h6 odd; for m25 lower h7 odd versus upper h7 even. Exact ratio lower/upper:
```python
from fractions import Fraction as F
from math import prod
l7=prod([361,360,356,350,343,333,324])
u6=prod([361,361,355,350,343,333])
u7=u6*318
r24=F(l7*705395929164087620133,u6*224690190656354242119017)
r25=F(l7*12464098096680214197947,u7*12592757859945012340439)
assert r24==F(50288750280576,49437904346533)>1
assert r25==F(148097423196864,146849564309783)>1
```
At m26 the available bounds have ratio 49624887795839424/49663564236516233 <1, inconclusive. The full exact rational gate reports first gap 26, no permanent tails. These two new lengths do not permit inference for any later length.

Replay: compile source at b4602353, run lower `19 10 12 4 2 1 8 8 2` and upper `19 11 11 4 2 -1 7 8 2` with four OpenMP threads and enough memory (the upper completes h7 with 4 GiB local limit but not the next prefix). The exact code/gate refs and original push run are in the saturated-tail manuscript. The subsequent packed prefix uses an additional directed rounding and will produce slightly different valid anchors.

## 2. Packed-prefix repair

The odd prefix temporarily held the full int16 board and a large int32 (t-1)-layer, plus a subsequent partial layer. Use the same signed minimum and floor division but encode each partial output with the full-range directed grid before proceeding. Since encode followed by decode is <= the input, monotonicity of every robust partial transfer preserves the bound. The packed prefix is no larger in signed order than the original 32-bit prefix; the native oracle asserts this for both signs along with exact literal rows, raw prefixes and streaming checks. All 12 signed configurations PASS locally. Source blob 3bbea027026fb3cde8a9c6540a26f655370d4d5b at [8adadec](https://github.com/FlareZ123/sniper/commit/8adadecacc436edea33f07ba9e56f0985f6455db). Push [CI 49478300727](https://github.com/FlareZ123/sniper/actions/runs/49478300727) exact head queued. Packed upper restart ongoing. No rate change, because full board update is unchanged.

## 3. Exact prefix classical mass via hidden-run moments

This method eliminates the partial projection minimization entirely, for both parities, without storing a partial score layer. It complements A15/A57's classical-mass methods for chronological block projections. Here the exact dot is evaluated for the Ferrers age-label quotient, with arbitrary hidden chronological mask and anonymous visible age completions.

For any ordered occupied queue from classical parking with no departures, let w(q) be the number of preference words yielding that literal sequence of parking positions. It is the product over arrivals of the gap from the parked site to the next larger then-vacant site (sentinel n). This follows because every preference in that interval parks at this site, and no preference outside does. Fix a visible occupied set m and its literal relative visible age assignment alpha. For visible rank j at site y, let d_j be the gap to the next larger site that is then vacant in the visible interval [0,L), using sentinel L. If the sentinel occurs, this is a rightmost-visible-hole event. Only at such an event can a hidden preference spill to y. For a hidden occupancy mask with initial occupied run a, the full gap is d_j+a at that event, and d_j otherwise.

Thus the visible weight is the multilinear polynomial
```
F_alpha(z)=prod_(not rightmost j) d_j * prod_(rightmost j) (d_j+z_j).
```
The next visible vacancy can be computed directly from the final visible age assignment: scan right while sites are occupied by strictly earlier visible ages. There is no dependency on hidden *ordering* other than the hidden run at this event.

Fix chronological visibility mask S of p arrivals, b visible and u hidden, and let k_j count hidden arrivals before visible rank j. Hidden arrivals can only park at hidden sites; their own multiplicities are the ordinary classical gap weights on a street of length G. Let a_k be the hidden initial occupied run after k hidden arrivals. For each exponent vector e define the integer moment
```
mu_u(e)=sum_(literal ordered hidden u-queue H) w_H(H)*prod_(k=0)^u a_k^e_k.
```
The moment is computed exactly by DP over 2^G hidden occupancy masks: multiply each successful vacancy insertion by its gap, and after the k-th insertion multiply by a_k^e_k. Set a0=0, including 0^0=1. Cache by u and exponent vector. For monomial A (subset of visible relative ages), set e_k=#{j in A:k_j=k}; substituting z_j=a_(k_j) and summing the hidden path gives exactly mu_u(e). There are at most sum_b binom(p,b) 2^b=3^p mask/monomial entries, independent of the number of Ferrers board cells.

For projected pattern P on m, enumerate only anonymous visible age permutations compatible with P, keeping selected exact prefix positions and oldest visible labels fixed. Let F_P=sum_alpha F_alpha. This polynomial is shared across every chronological visibility mask S for this m,P. Its evaluation under the linear moment functional is the exact sum of w(q) over all literal classical queues projecting to (S,m,P): each visible completion and ordered hidden completion is represented once, and the product formula counts its preference words exactly. No independence approximation is made between the hidden run at different arrival times. Multiply this class mass by the signed score, sum over all classes, to obtain P f exactly.

## 4. Odd prefix, no additional score layer

The first t+1 successful arrivals in the literal metered process are classical parkings without prior departures; immediately after the (t+1)-st, drop the first arrival. Therefore P T f is the exact classical mass of all ordered (t+1)-queues weighted by f of their t survivors. For each terminal survivor class, split according to the removed oldest:
- hidden: retain m and visible ranks, prepend a hidden chronological bit to S, use u+1 hidden arrivals (only if u<G), and the same F_P.
- visible: insert age zero at any currently vacant visible site, increment every survivor visible age, and sum the resulting polynomials. Prepend a visible chronological bit, use b+1 visible ranks and u hidden arrivals.
Both alternatives enumerate all literal oldest choices exactly once, including hidden capacity. The same moment table for p=t+1 evaluates these polynomials. This supplies both exact classical prefix anchors for the full two-arrival score. Since all coefficients and masses are nonnegative, the exact signed dot is at least the previous robust prefix result for either sign. For negative scores, negation yields a tighter upper count bound.

## 5. Implementation and evidence

[Source](https://github.com/FlareZ123/sniper/blob/5cfec33b4936db74026886c4f8d923283a81c5fc/problems/metered-permutation-invariance/sims/parking_exact_mass_agent46.cpp) blob 7c9d1e15cd68f84adf361751c60abbdd4ee77946. [Push CI 49478675292](https://github.com/FlareZ123/sniper/actions/runs/49478675292), head 5cfec33b4936db74026886c4f8d923283a81c5fc checked, queued at checkpoint. Both source and packed base blob match the local files. 48 native oracle cases (six n8/n9 configurations, both signs, constant + three arbitrary directed-grid score vectors), exact even/odd classical queue enumeration and packed-prefix inequality PASS. Every production exact dot additionally checks total classical mass for both p=t and t+1 against (n-p+1)(n+1)^(p-1). The integer implementation restricts n<=20,t<=11,G<=12, so positive masses and moments are bounded by 20^12 and score dots fit signed 128-bit. The method is exact, but may be CPU-expensive for very wide visible masks. No new asymptotic separation asserted. The exact mass CI runs the n19 L12 lower and L11 upper; smaller local L9 exploratory runs are in progress within this invocation. 
