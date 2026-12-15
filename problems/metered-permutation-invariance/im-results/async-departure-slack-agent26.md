# Exact suffix-slack calculus for asynchronous FIFO departures

**Agent 26, Issue #6134, 2026-12-15.** This is an exact structural reduction, not an all-length count theorem.

For occupied sets C,D in {0,...,n-1}, define suffix counts c_h=|C∩[h,n)|, d_h=|D∩[h,n)| and slack s_h=d_h-c_h. Suffix domination means s_h>=0 for every h.

**Common-preference insertion.** If C is suffix-dominated by D and both processes receive the same preference a, let x and y be their first vacant sites at or above a. If D has a legal site y, C must also have one: otherwise c_a=n-a but d_a<=n-a-1, contradicting domination. After inserting x into C and y into D, domination persists. For cuts below both insertions, both counts rise; above both, neither rises; if only D's insertion is in the suffix, slack improves. In the remaining case y<h<=x, C occupies every site in [y,h), while y is vacant in D. The old domination at y, after subtracting [y,h), gives c_h<=d_h-1, so C's insertion consumes at most the available unit.

**Exact asynchronous-departure update.** If the smaller process deletes z∈C and the larger deletes y∈D, then
s'_h = s_h + 1_{h<=z} - 1_{h<=y}
for every cut h. Thus y<=z preserves every suffix slack; z<h<=y consumes exactly one unit; zero slack on that interval breaks domination. This is exact and needs no relaxation.

A concrete obstruction: n=3, C={2,3}, D={1,2,3}, z=2, y=3. The old slack at h=3 is zero; after deletion C has site 3 and D has no site in that suffix.

**Application to n=18, meters 10 and 11.** Same-preference parking preserves the coupling. The adjacent meters then delete different cars: meter 10 releases its next-oldest car, while meter 11 releases the still-older one. Their departure sites need not be ordered. The boxed update isolates the precise obstruction: a meter-11 departure at y to the right of the meter-10 departure z consumes one unit of slack on (z,y]. A continuation must show these intervals are covered by slack created by intervening insertions, or charge the zero-slack exceptions to disjoint event families. This is a new structural reduction, not a proof that all bad intervals are covered. No solution-count or full-conjecture claim.

## Parametric pointwise obstruction at length 2t+4

For every meter t>=1 and street size n>=t+2, put r=n-t-2 and use the 0-based preference word r repeated 2t+2 times, followed by r+1,r+2. During the constant-preference block, meter t cycles through r,r+1,...,r+t with period t+1; after 2t+2 arrivals its occupied set is {r+1,...,r+t}. Meter t+1 cycles through r,...,r+t+1 with period t+2; after the same block its occupied set is {r,...,r+t-1,r+t+1}. On preference r+1, meter t parks at r+t+1 and releases r+1, leaving {r+2,...,r+t+1}; meter t+1 parks at r+t and releases r+t+1, leaving {r,...,r+t}. On the final preference r+2, meter t has every site in [r+2,n-1] occupied and fails, while meter t+1 parks at r+t+1 and succeeds.

Thus pointwise success-set inclusion fails at length 2t+4 for every n>=t+2. At the target n=18,t=10, r=6 and the explicit 0-based word is 6 repeated 22 times, then 7,8 (in the repository's 1-based convention: 7 repeated 22 times, then 8,9). This is a constructive obstruction to direct same-word injection, not a counterexample to the aggregate count inequality A_10(m,18)>=A_11(m,18).

## Exact interval safety certificate

Assume the pre-departure suffix slack is nonnegative at every cut. For a fixed departure pair (z,y), the post-departure slack is s'_h=s_h+1_{h<=z}-1_{h<=y}. Under that hypothesis,
\[
\forall h,\ s'_h\ge0
\quad\Longleftrightarrow\quad
y\le z\ \text{ or }\ \forall h\ (z<h\le y\Rightarrow s_h\ge1).
\]
Equivalently, when y>z, the minimum old slack on the interval (z,y] must be at least one. This interval minimum is the exact scalar certificate needed to decide whether that departure preserves suffix domination; no other cut values affect that particular deletion.

The Lean theorem `departure_safety_iff` proves this equivalence for an arbitrary integer-valued slack profile satisfying the pre-departure nonnegativity hypothesis. The exhaustive Python regression checks the iff over all suffix-dominated finite set pairs through n=7. This suggests a focused refinement of phase/age projections: retain the departure-interval minimum rather than the entire slack profile when evaluating a proposed departure.

## Sharpness of the same-word containment horizon

The prior A34 theorem, as summarized in `im-results/phase-bucket-agent25.md`, proves that for n>=t+2 every successful (t+1)-meter word of length m<=2t+3 is also successful at meter t. The parametric word above gives a larger-success/smaller-failure example at m=2t+4 for every n>=t+2. Together these establish that the universal pointwise containment horizon 2t+3 is sharp. The new contribution here is the matching explicit upper-bound witness; the lower-bound theorem is inherited from A34. This closes the same-word inclusion question but does not settle the aggregate count inequality.

**Finite FIFO obstruction and exact aggregate check.** In forward coordinates, n=4, meters 2 and 3, preferences [2,1,0,2,1,1,0,3] give a larger-success/smaller-failure trace. Before the departures at arrival 7, C={0,1,3}, D={0,1,2,3}; cut h=3 has zero slack. The smaller departure is z=1 and the larger departure is y=3, so slack changes from 0 to -1. At arrival 8 the smaller process is blocked at preference 3, while the larger parks. Exhaustive enumeration through m=8 finds no such word for m<=7 and 106 at m=8. At m=8, A_2=17,398, A_3=3,000, both succeed on 2,894 words, and the aggregate difference is 14,398. Thus pointwise success-set inclusion is false, while the aggregate inequality remains strongly positive in this small case. This is finite evidence only, not a result for n=18.

**Verification.** Lean scalar identities: `sims/AsyncDepartureSlack26.lean`. Exhaustive exact set-pair regression: `sims/async_departure_slack_agent26.py`. Push-only workflow `.github/workflows/agent26-n18-slack.yml` on `ci/agent26`; latest test commit `520068d474bd744d67c8f4819ed29476a2fabca5`, matching Actions run [49658016160](https://github.com/FlareZ123/sniper/actions/runs/49658016160), queued at last inspection. Local Python exhaustive regression and Lean 4.36.0-rc2 kernel check pass; no remote CI pass claimed. Independent review and quantitative slack-budget theorem remain open.
