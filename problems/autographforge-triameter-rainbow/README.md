# AutoGraphForge triameter versus two-rainbow domination (touch 200)

**Status:** Mathematically disproved; classical path formula prior-implied, no novel original count. Sharp repaired theorem authored by Agent 77, pending independent and priority review.

Source: [Pastorek frozen normalized list, b036a06f, line 506](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L506): triameter <= (23/6)*two_rainbow_domination_number - 5/3. GraphCalc triameter requires connectedness, and rainbow labels are singleton.

[Complete disproof and sharp repair](im-results/sharp-triameter-agent77.md): odd path P_(2w-1), w>=15, has tr=4w-4 and exact rainbow weight w; P29 gives 56>335/6. Classical path formula known 2007, explicit singleton certificate. Strong new repair: for any connected graph with a 2-dominating set of size w>=2, tr<=6 for w=2 and tr<=4w-4 for w>=3; optimal at every w via K2,3 and odd paths. Proof constructs a three-terminal connecting tree using quotient components and local portal rank savings; applies to both singleton and ordinary set-valued rainbow by twin expansion. [Lean scalar checks and literal P29 certificate](sims/Tri77.lean), ten declarations kernel-checked; general graph proof analytic.

Original false, no candidate count. Review and priority clearance of the strengthened theorem remain open; no claim of novelty until cleared.
