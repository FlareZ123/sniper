# Four-type thresholds for minimum periods 5, 6, 7

Agent 71, 2026-12-15. **Author-level proof; independent review and literature priority pending.** Extends the minimum-four result and uses the restricted three-type result in this dossier.

Let a team (p,x) mean x tasks with period p. In the covering formulation every integer position must receive a task; each task's successive occurrences must be at least p apart. Equivalently, a team word has at most x copies of its letter in every p-window (assign successive copies cyclically to its x tasks). Periodic hole calendars below can be filled by a further team. The threshold is the least total density sufficient for all instances with at most four distinct periods, each at least m.

| m | Sharp threshold |
|---|---|
| 5 | 731/660 |
| 6 | 797/728 |
| 7 | 10383/9548 |

## Lower bound

For m=5,6 the prefix teams (m,m-1),(m+1,1),(2m+1,1) cannot cover a window of length 4m. Indeed every m-window needs a non-A letter. Consecutive non-A letters must alternate B,C (since their separation is at most m). Four non-A letters are necessary, hence two C letters at separation at most 2m, impossible. The exact barrier check in the accompanying script independently enumerates every admissible finite word through length 4m. For m=7 the better prefix is (7,5),(8,2),(11,1). The same exact finite word enumeration has surviving words at length 30 but none at 31. This is a finite exhaustive certificate, not an inference from failure to find a schedule.

Write L=4m for m=5,6 and L=31 for m=7. Add a team (LN+1,N). Each disjoint L-window needs at least one such task, while their aggregate upper frequency is N/(LN+1)<1/L. The resulting impossible densities tend from below to the listed T, which is exactly prefix density plus 1/L.

## Upper bound: exact finite reduction

Recall the balanced-calendar fold: schedule the p-team uniformly, leaving a balanced hole set of density t=1-x/p. On the hole index set, a remaining period q can be replaced by ceil(q t). Covering the hole indices then covers the original word, because any q-window contains at most ceil(q t) holes. If a team is saturated it covers by itself. After sequential folds the remaining period satisfies q' <= s q+e, where initially s=1,e=0 and a fold with rational t=u/v in lowest terms updates s to st and e to et+1-1/v. If the remaining groups are known coverable at compressed density K, failure implies original total density D < H+K(s+e/r), where H is the already folded groups' original density, r is the minimum remaining period. This follows by q'/q <= s+e/r, so compressed density is at least (D-H)/(s+e/r). All uses of strictness come from a sufficient condition with equality allowed.

Let K(q)=1 for q=1; 13/12 for q=2,3 (Jalan's theorem); the certified T3(q) from the adjacent dossier for 4<=q<=15; min(T3(15),1+1/(q+1)) otherwise. This is a valid three-type sufficient bound by monotonicity in the minimum and the universal first-fold bound proved in the three-type note. In particular K<=13/12 and K-1<=1/q. For sorted a<b<c<d, multiplicities x,y,z,w, the first fold has t=1-x/a, compressed minimum q=ceil(bt). Thus a counterexample satisfies
D-1 < (K(q)-1)t + K(q)e/b <= 25/(12b).
So b<25/(12(T-1)), a,b finitely bounded; also y<q (otherwise the first two cover). For the first two teams test both fold orders; if no order saturates, each order with D2+s<T implies c<e/(T-D2-s) by the two-type density theorem (K=1). The exact verifier asserts at least one such order for every surviving pair. For each c in that finite range and 1<=z<c, discard prefixes that already cover (using K or a fold into two types). For each remaining triple, try all six orders: each order with D3+s<T gives d<e/(T-D3-s), since one remaining team covers if saturated. If no such bound exists the prefix is handled by an explicit periodic hole calendar for the entire unbounded range of d. Otherwise enumerate all d in the bounded range, at w=ceil((T-D3)d), sufficient by monotonicity in multiplicity. A fourth team with w>=d already covers. For each finite tuple try all first folds followed by the valid three-type tests; any failure is handled by a prefix calendar.

A calendar is checked independently by counting each team's occurrences in every cyclic p-window (including periods longer than the word) and verifying every cyclic r-window contains at most ceil(rh/L) holes, where h holes occur in a word of length L. Thus by periodicity every window has that bound. Its rate h/L is at most T-D3. A fourth team with density at least T-D3 can fill every hole by cyclic assignment: any d-window contains at most ceil(dh/L)<=w holes. No optimization solver's infeasibility result is used. All 216 distinct calendar words are supplied as inert text. Even the no-hole word is directly verified. All arithmetic in the verifier is exact integer or rational.

## Reproduction

Run `python3 sims/cover_min4_extended_agent71.py` from the dossier (requires the adjacent min3/min4 scripts and extended words file in sims/). Optional arguments 5, 6, or 7 restrict minimums. Expected output from local run:
```
5 731/660 (88510, 7764, 59, 2276, 28, 49, 35) PASS
6 797/728 (260737, 20771, 63, 9719, 57, 18, 63) PASS
7 10383/9548 (876101, 38417, 120, 133434, 119, 2787, 163) PASS
```
Tuple entries: finite cases, remaining triple prefixes, max c, max d, unbounded triple prefixes, finite cases not settled by folding, distinct calendars used. The union is exactly 216 checked words. This is an exact computer-assisted upper proof with a finite reduction, not a finite-period empirical claim.

Prior source: Jalan, arXiv:2612.00099; unrestricted results have prior reports (see main dossier). This restricted-minimum extension is not claimed to solve a new original question; novelty remains unreviewed.
