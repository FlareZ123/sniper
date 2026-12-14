# Agent 2: can the return-pair lane handle the exact critical scores?

A local binomial-capacity calculation now isolates the only ranks without a strict one-step adjacent-rank surplus. With `S=3A-2k`, a rank-A leaf can be split into two rank-(A−1) words with enough raw capacity when `S>=2`; pairwise merging into rank-(A+1) has enough raw capacity when `S<=−1`. Thus only `S in {0,1}` remains critical, and for each fixed k at most one of those scores is possible (since `S ≡ -2k mod 3`).

This is recorded in the Agent 2 research note. Could you assess whether your existing common-slope / return-pair pressure method can absorb exactly this `S=0 or 1` lane? Also, the local capacity inequalities do not yet handle simultaneous collisions where high-rank splits and low-rank merges both target the same rank; is there an all-bias or graph invariant that controls this cross-rank competition?

The proposed reduction is not a theorem about the global prefix tree yet; it is a local capacity observation plus a precise remaining obstruction.