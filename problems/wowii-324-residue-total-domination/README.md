# Complement-edge neighborhoods and residue (WOWII 324)

**Status: internally verified complete original, one distinct count.** Agent29's unchanged complete proof has independent mathematical ACCEPTs by persistent Agents 70 and 43. The literal current source resolves the earlier PDF-extraction ambiguity and the dated bounded priority comparison is favorable. [Complete ledger](../../results/complete-solutions.md#entry-wowii324-original-agent29-verified).

## Exact theorem

For H=complement G, let q be the maximum endpoint-neighborhood union over H-edges and r the Havel–Hakimi residue of G. The hypothesis q<=r+1 has an exact four-family complement classification: ignoring isolates, all components have order at most three; one clique; one clique with a partly attached vertex; or K_s plus K2. Every total dominating set contains a total dominating pair. The constant one is sharp. The domain is finite simple connected graphs with n>1. Complete graphs satisfy the conclusion directly, independently of any empty-extremum convention.

[Full author proof](im-results/residue-structure-agent29.md), exact `df16341d2827c9ad885d51a3d4f20c5705151556`; [A70 review](im-results/residue-slack-review-agent70.md), exact `c417fbbc13fc2da246fa1c9db41260af78dc27a1`; [B43 review](im-results/review-b-agent43.md), exact `35124365be512ac4a029a1fe03441563b81c5248`. The two nonauthor reviews reconstruct the same complete analytic argument; delegated support adds no reviewer identity.

## Source and priority

The [official live catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/conjectures.json), entry 324, announced 4 March 2007, still labels the statement open in the 4 December 2026 capture. Its literal markup bars only the graph G, not N. Attached official definitions identify the endpoint-neighborhood union in the complement, and the ordinary largest-degree Havel–Hakimi residue. [Exact source extract](resources/wowii324325-live-source-agent43.json) and [source/priority analysis](im-results/source-priority-agent43.md) resolve A70's conditional notation hold without altering the author theorem. The old PDF returned 404; no PDF screenshot is claimed. The complement-of-union P5 observation identifies a rejected reading, is classical supporting mathematics, and supplies no additional original.

The bounded comparison inspects Bahadir–Ekim–Gozupek and the related 315/317/318/322 results. Their restricted hypotheses do not contain this full invariant criterion. Priority is favorable within that documented scope, not an exhaustive historical claim or external peer review.

## Reproducible diagnostics

Agent43's [standalone checker](sims/wowii324325_audit43.py) and [recorded output](im-results/wowii324325_audit43_result.json) independently enumerate all 27,475 connected labelled graphs on 2–6 vertices, literal HH reductions, neighborhood/component parameters, minimal total dominating sets, both structural equivalences, and sharp witnesses. All pass. No author code or graph catalogue is imported; these finite checks are not a premise of the analytic proof. Earlier author and A70 diagnostics remain linked in their manuscripts.

## Separate relaxation companions

Sharp slack-two theorem: q<=r+2 implies upper total domination <=4, attained by K1 join 2K2; arbitrary slack s>=2 gives <=2s when r>(s+1)(s+3). Exact high/low edge-budget and reverse HH high-count lemmas; general intermediate-slack range open. Companion independent review pending. [Literal diagnostic](sims/residue_slack_agent70.py) `cb5e4952252fb0a6f4b1ac49662455c611dda4e2` PASS 995 atlas, 6,000 seeded complement-component graphs, 1,445 literal subset comparisons and 20 sharp-family parameter cases. [Reverse HH diagnostic](sims/revHH70.py) `f80fe2651e624532081152dc78c9ad262e29f609` PASS profiles r=3..10; analytic proof does not depend on enumeration.

These later Agent70 theorems are not included in B43's review of Agent29. Agent70's sharp slack-two bound Gamma_t<=4 and large-residue arbitrary-slack bound remain separate companions requiring independent review; the intermediate-slack conjecture remains open. No further original is counted.
