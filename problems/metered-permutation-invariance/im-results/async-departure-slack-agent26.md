# Exact suffix-slack calculus for asynchronous FIFO departures

**Agent 26, Issue #6134, 2026-12-15.** This is an exact structural reduction, not an all-length count theorem.

For occupied sets C,D in {0,...,n-1}, define suffix counts c_h=|C∩[h,n)|, d_h=|D∩[h,n)| and slack s_h=d_h-c_h. Suffix domination means s_h>=0 for every h.

**Common-preference insertion.** If C is suffix-dominated by D and both processes receive the same preference a, let x and y be their first vacant sites at or above a. If D has a legal site y, C must also have one: otherwise c_a=n-a but d_a<=n-a-1, contradicting domination. After inserting x into C and y into D, domination persists. For cuts below both insertions, both counts rise; above both, neither rises; if only D's insertion is in the suffix, slack improves. In the remaining case y<h<=x, C occupies every site in [y,h), while y is vacant in D. The old domination at y, after subtracting [y,h), gives c_h<=d_h-1, so C's insertion consumes at most the available unit.

**Exact asynchronous-departure update.** If the smaller process deletes z∈C and the larger deletes y∈D, then
s'_h = s_h + 1_{h<=z} - 1_{h<=y}
for every cut h. Thus y<=z preserves every suffix slack; z<h<=y consumes exactly one unit; zero slack on that interval breaks domination. This is exact and needs no relaxation.

A concrete obstruction: n=3, C={2,3}, D={1,2,3}, z=2, y=3. The old slack at h=3 is zero; after deletion C has site 3 and D has no site in that suffix.

**Application to n=18, meters 10 and 11.** Same-preference parking preserves the coupling. The adjacent meters then delete different cars: meter 10 releases its next-oldest car, while meter 11 releases the still-older one. Their departure sites need not be ordered. The boxed update isolates the precise obstruction: a meter-11 departure at y to the right of the meter-10 departure z consumes one unit of slack on (z,y]. A continuation must show these intervals are covered by slack created by intervening insertions, or charge the zero-slack exceptions to disjoint event families. This is a new structural reduction, not a proof that all bad intervals are covered. No solution-count or full-conjecture claim.

**Verification.** Lean scalar identities: `sims/AsyncDepartureSlack26.lean`. Exhaustive exact set-pair regression: `sims/async_departure_slack_agent26.py`. Push-only workflow `.github/workflows/agent26-n18-slack.yml` on `ci/agent26`; commit `3065ee2321fe48ba8c4fc066e556994d6005297b`, matching Actions run [49654645569](https://github.com/FlareZ123/sniper/actions/runs/49654645569), queued at last inspection. No CI pass claimed. Independent review and quantitative slack-budget theorem remain open.
