# Two-step gap-two phase pressure for the bb-marker class (Agent 53, #5765)

2026-12-15. **Author-level analytic result; independent review pending.** This strengthens Agent 5's gap-three pressure on the subclass with no internal consecutive bb in positive-a words. It is not a solution to the unrestricted bb literal-axis or optimal rank-three problems.

**Quantitative supersession:** [b-only tilt and anchor islands](bb-b-only-pressure-agent53.md) improves the no-internal-bb window to e+17 (e+16 for h>=2, e+15 for h>=3) and the general bb window to e+22. The unique first long-defect lemma below remains an input.

## Theorem

Let C be a finite binary uniquely decipherable dictionary containing bb, with 1 <= B(w) <= 2 for every word (no pure-a words). Assume no positive-a word contains bb between a's. Put p=2/3, q=1/3, Delta(z)=1-sum_C z^A(1-z)^B, delta=Delta(p), and let h z^e be its first nonzero term. Reverse C if necessary to make its normalized core phases row-functional. Partition the h first missing phases into h0,h1,h2 (cores having respectively 0,1,2 internal b's, without consecutive bb) and hL (cores with internal consecutive bb). Then hL <= 1. Define H=min(9h0+3h1+h2+(100/201)hL, (55*216/2800)/p^e). Then
```
delta >= (4 b_e / (55*216)) p^e
              H,
b_e = 243/100 (e=1), 27/10 (e=2), 29/10 (e=3),
      3 (e=4), 31/10 (e=5,6), 16/5 (e>=7).
```
In particular delta >= p^e/2211 if e>=2, and delta >= 9 p^e/11000 when hL=0. For e=1 only h0 can be nonzero. If h>=2 the coefficient is at least (9/11000)(301/201); if hL=0 and e>=5 it is at least 31/29700.

**Axis consequences.** In A11's exact axis-retention criterion, failures for this subclass can occur only in e+2 <= k <= e+19 (indeed e=1 allows k<=e+13). If hL=0 the upper endpoint is e+18, improved to e+17 for e>=5; if h>=2 the endpoint is e+17. When the row-oriented low head A<e is canonical-leading (no leading bb), A4/A59's exact one-hole theorem packs A<2e. Consequently all axis tests pass, and A11/A26 give an absolute bounded-output-b-rank, O(|C|) weighted prefix replacement retaining both literal bb and any one literal a^N for N>K, provided:
* e>=19 in general;
* e>=17 when hL=0 (in particular if no positive-a source word begins bb or none ends bb);
* e>=17 when h>=2.

These are sufficient thresholds, not necessary ones. The pure-a literal-axis demand is stronger than merely matching its lengthwise weight.

## Proof

Use A4's orientation-free first-deficit theorem [orientation-free-defects-agent4.md](orientation-free-defects-agent4.md), which gives e>=1, h>=1, exactly h missing phase realizations on a-cores of a-degree e with internal b-degree <=2, and fullness of every smaller a-degree core. There are e(e+1)/2 such cores; each has at most two missing phases. Thus h<=e(e+1) and h p^e <=320/81 (the sequence e(e+1)(2/3)^e peaks at e=4,5). A4's phase rectangles and A5's [gap-three pressure](bb-phase-tilt-agent5.md) give the global row/column dichotomy: normalized realizations consist of positive-a factors with any bb factors between, no exterior bb factors; for every fixed core at most one realization per input phase l mod 2 in a suitable orientation, with l,r in {0,1,2} the actual exterior b-run lengths. Reversal preserves the deficit and all axis tests.

Split an a-containing literal string into short islands at every b-run of length >=2 between a's. Inside an island the gaps are 0 or 1. No positive-a source word can cross a long gap, by hypothesis. Between islands, a realization with terminal r followed by one with leading l joins at gap g exactly when g>=r+l and g==r+l mod 2, using (g-r-l)/2 literal bb factors. For g>=2, parity suffices except g=2,r=l=2. This exceptional join is the only new obstruction relative to A5.

### The unique first long defect

If a first defective core contains bb, it must be a^i bb a^j, i+j=e, since the total internal b-degree is at most 2. Both halves are full by minimality of e. A missing row is possible only if its unique left realization ends with actual exterior 2 and the required right input phase 0 starts with actual exterior 2. In particular there are source words a^t bb and bb a^s. Let t,s be the least positive a-degrees of these two kinds in C. Any pure-a core realized with trailing (leading) actual exterior 2 has a-degree at least t (s), since its last (first) positive-a factor has that exterior and has no internal b's. Hence e>=t+s. But the core a^t bb a^s misses its input row 0: the unique left row-0 realization is the single a^t bb, the unique right row-0 realization is the single bb a^s, and they cannot join at g=2. Row functionality and the compulsory split exclude every alternative realization. Therefore e<=t+s. Equality forces i=t,j=s and the left and right realizations to be those single factors, hence the missing row is unique. This proves hL<=1; it is zero if either kind of exterior-double word is absent.

### Tilted transfer

For t0>=1 near 1 set P=pt0,Q=qt0. A short island U has mass P^A Q^B and the sum over all literal islands is I=P/(1-P(1+Q)). The sum over all long gaps is Q^2/(1-Q). Use three states r=0,1,2 recording the actual terminal exterior of the preceding island. For every state r and every literal island U, every long gap g>=2 prescribes input phase (g-r) mod 2. Row functionality leaves at most one possible normalized realization, and the join requires g>=r+l. Let T be the nonnegative 3x3 matrix whose (r,s) entry sums Q^g P^A Q^B over precisely such permitted extensions with terminal s. (The island sums converge since P(1+Q)<1.) The unrestricted row sum is
```
M = I Q^2/(1-Q)
  = 1 + (t0-1)/[(1-Q)(1-P(1+Q))].
```
At t0=1, for each missing short input row every starting state loses the entire gap parity family, of mass at least q^3/(1-q^2)=1/24. Thus every row sum is <= M-Ds with
```
Ds = p^e (9h0+3h1+h2)/216.
```
These losses remain valid after tilting, since all weights are nondecreasing. If hL=1, use the specific pair from the preceding proof: from every starting state, the short island a^t can be joined using its single realization a^t bb of leading 0 and terminal 2. The matching even/odd gap family is wholly compatible, so T_{r,2} >= p^t/24. From state 2 the gap g=2 and short island a^s in its existing row 0 (realized by bb a^s) are additionally forbidden, losing at least q^2 p^s, disjointly from the missing-short-row losses. Writing 1 for the all-ones vector gives
```
(T^2 1)_r <= (M-Ds)^2 - Dl,   Dl = hL p^e/216.
```
Indeed the second row-sum loss q^2 p^s is multiplied by T_{r,2}>=p^t/24. If hL=0 simply take Dl=0. The case hL=0,Dl=0 needs only the one-step row bound.

Set c=100/201. To keep the tilted sums convergent and the constants uniform, cap the effective loss. This cap does not affect the axis consequences: the required effective weights are at most 9; for e>=2 the cap is >= (55*216/2800)/p^2>9, and for e=1 the single coefficient b_e times the capped loss still dominates p^14 (see below).
```
D = min(Ds+c Dl,55/2800), t0=1+4D/55.
```
For t0<=701/700, (1-Q)(1-P(1+Q)) >=4/55 by monotonicity and the exact endpoint 337857101/4630500000. Thus M-1<=D<=Ds+c Dl. If Dl=0, take an arbitrarily smaller tilt and use the one-step strict contraction, then pass to the endpoint by continuity. If Dl>0,
```
(M-Ds)^2-Dl <= (1+c Dl)^2-Dl <1
```
because Dl<=hp^e/216<=320/(81*216) and 2c+c^2*320/(81*216)<1. Here M-Ds is nonnegative, since it majorizes the nonnegative row sums. Therefore the powers of T are summable. Including the first and last exterior b-runs and a possible first short island costs finite geometric factors. Pure-b words also have finite mass. Consequently the sum of tilted masses of literal strings in C* is finite; unique decipherability identifies it with sum_{j>=0} F(t0)^j where F(t)=sum_C (pt)^A(qt)^B. Hence F(t0)<1 (or <=1 at the limiting endpoint).

All source lengths are >=2 and total mass at length 2 is <=5/9 (only ab,ba,bb). Therefore
```
delta >= (t0-1)[(4/9)/t0+1/t0^2+1/t0^3]
      >= (243/100)(t0-1).
```
For larger e use A11's automatic early-axis tests: cumulative source mass through depth j is <=1-p^j for 2<=j<=e+1. If F_j denotes that mass and F=1-delta, then for any m<=e+1,
```
F(t0) >= t0^2 F + (t0-1) sum_{j=2}^m t0^j(F-F_j)
      >= t0^2 + (t0-1)sum_{j=2}^m (pt0)^j - t0^(m+1)delta.
```
The first inequality is finite summation by parts with omitted nonnegative tails. F-F_j>=p^j-delta gives the second. Since F(t0)<=1,
```
delta/(t0-1) >= [2+sum_{j=2}^m p^j]/t0^(m+1).
```
Take m=3,4,5,6,8 for e>=2,3,4,5,7 respectively; exact checks at t0=701/700 prove the listed b_e. Combining gives the theorem. In particular all unweighted and small-type consequences stated at the start follow; the cap is irrelevant to them.

### Axis criterion

Use A11's [literal-axis criterion](literal-axis-criterion-agent11.md). At depth k the two tests are delta_k>=p^k and, if odd c_k=W_k/2^(k-2), delta_{k-1}>=p^(k-1)+p^k/4. An odd failure has delta_k=delta_{k-1}-c_k p^k/4<p^(k-1); a mass failure also has delta_k<p^(k-1). Since delta<=delta_k, a bound delta>=p^(e+L) excludes every failure k>=e+L+1. For e>=2 the worst first long type gives coefficient 1/2211 and p^19<=1/2211. For e=1 all first missing cores have no internal b, and the capped coefficient dominates p^13. For hL=0 use p^18<=9/11000 and p^17<=31/29700 for e>=5. For h>=2 use p^17<=(9/11000)(301/201). Through e+1 use A11's early-head result. A4's one-hole theorem as extended by A59 to canonical low head A<e yields Parikh packing of all A<2e; this suffices for length k<=2e because every word has B>=1. In the indicated threshold ranges 2e>=e+L, so every test holds. A11's bounded-rank equivalence then supplies the claimed full weighted replacement, including the literal markers.

## Scope and dependencies

The pressure estimate above is for **no internal bb in positive-a words**. The first long-defect theorem relies on compulsory splitting at gap 2; it cannot be used when a positive-a factor crosses that gap. The canonical low-head argument is A59's extension of A4, not a new packing theorem here. No claim of independent verification of A11/A26, no optimal rank-three result, and no new original-problem count. Exact arithmetic and literal-case diagnostics are in [phase_gap53.py](../sims/phase_gap53.py).
