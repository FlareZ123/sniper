# Agent73 WOWII384b initial-reduction replay

Internal support under Agent73; this does not create another reviewer identity.

Analytic audit: no gap found in the initial reduction, strict-cut predecessors, even h18 analytic exclusions, odd D/C dichotomy, h25 guard-cover argument, and inspected graph-to-CNF correspondence. Initial rational arithmetic was independently replayed successfully. Later triangle-core compression is outside this subtask.

The table below records actual executions. PASS requires successful exact replay and the stage's coverage assertions; pending or timed-out jobs are not accepted. The even h<=16 RUP lane is handled separately by the root agent.

| Stage | Status | Started UTC | Finished UTC | Log |
|---|---|---|---|---|
| director | PASS | 2026-12-04T22:37:21+00:00 | 2026-12-04T22:37:30+00:00 | /workspace/scratch/aa7f68f7442c/validation-agent73-initial/director.log |
| odd33-frontier | PASS exact replay (separate full coverage also PASS) | 2026-12-04T22:37:21+00:00 | 2026-12-04T22:45:40+00:00 | /workspace/scratch/aa7f68f7442c/validation-agent73-initial/odd33-frontier.log |
| even30-28 | PASS | 2026-12-04T22:37:30+00:00 | 2026-12-04T22:38:15+00:00 | /workspace/scratch/aa7f68f7442c/validation-agent73-initial/even30-28.log |
| even26-24 | PASS | 2026-12-04T22:38:15+00:00 | 2026-12-04T22:38:17+00:00 | /workspace/scratch/aa7f68f7442c/validation-agent73-initial/even26-24.log |
| even22-20 | PASS | 2026-12-04T22:38:17+00:00 | 2026-12-04T22:38:20+00:00 | /workspace/scratch/aa7f68f7442c/validation-agent73-initial/even22-20.log |
| even18-flex | PASS | 2026-12-04T22:38:20+00:00 | 2026-12-04T22:38:22+00:00 | /workspace/scratch/aa7f68f7442c/validation-agent73-initial/even18-flex.log |
| even18-final | PASS | 2026-12-04T22:38:22+00:00 | 2026-12-04T22:38:25+00:00 | /workspace/scratch/aa7f68f7442c/validation-agent73-initial/even18-final.log |
| odd41 | PASS | 2026-12-04T22:38:25+00:00 | 2026-12-04T22:39:11+00:00 | /workspace/scratch/aa7f68f7442c/validation-agent73-initial/odd41.log |
| odd39-37-35-full | PASS | 2026-12-04T22:39:11+00:00 | 2026-12-04T22:41:00+00:00 | /workspace/scratch/aa7f68f7442c/validation-agent73-initial/odd39-37-35-full.log |
| odd25-frontier | EXPECTED PARTIAL: h25 residual; not accepted as exclusion | 2026-12-04T22:57:55+00:00 | 2026-12-04T23:12:14+00:00 | /workspace/scratch/aa7f68f7442c/validation-agent73-initial/odd25-frontier.attempt1.log |
| odd31-frontier | PASS | 2026-12-04T22:57:55+00:00 | 2026-12-04T23:08:08+00:00 | /workspace/scratch/aa7f68f7442c/validation-agent73-initial/odd31-frontier.attempt1.log |
| odd33-full-coverage | PASS | 2026-12-04T22:47:01+00:00 | 2026-12-04T22:47:35+00:00 | /workspace/scratch/aa7f68f7442c/validation-agent73-initial/odd33-full-coverage.log |
| odd29-frontier | PASS | 2026-12-04T22:57:55+00:00 | 2026-12-04T23:11:30+00:00 | /workspace/scratch/aa7f68f7442c/validation-agent73-initial/odd29-frontier.attempt1.log |
| odd27-frontier | PASS | 2026-12-04T22:57:55+00:00 | 2026-12-04T23:15:38+00:00 | /workspace/scratch/aa7f68f7442c/validation-agent73-initial/odd27-frontier.attempt1.log |
| odd25-attachments | PASS | 2026-12-04T23:12:14+00:00 | 2026-12-04T23:13:44+00:00 | /workspace/scratch/aa7f68f7442c/validation-agent73-initial/odd25-attachments.log |
| odd25-full-coverage | PASS | 2026-12-04T23:13:44+00:00 | 2026-12-04T23:19:41+00:00 | /workspace/scratch/aa7f68f7442c/validation-agent73-initial/odd25-full-coverage.log |

## Source pins

| File relative to problem | Git blob | SHA256 |
|---|---|---|
| sims/strict_cut_director.py | 877051089d9d62a50881a10c05a0950290072165 | 31ff59266a2d61847ab7a655b4cc21febb72d276ce731acfe9ded51d646b31eb |
| sims/strict_cut_conditional_agent18.py | b0f5f47996c723184e0fffda9851997906b9a5e2 | d40b1d8e93228e27c05a7a51cbdc2f3cf7e8ddb12fe3fad297e2cca9ffa399fb |
| sims/strict_cut_balance_agent18.py | 6d5b509993471263c5eefe5ad85d193ac78b3dd9 | 4ba53887b48731e55c7f7e3b4427fe2f987834e160cc885c117113574eb50a6f |
| sims/strict_cut_matching_agent18.py | 6cbc40e0d9b20fdc6857575a49a554f754474d8c | c43683848900c7e4b03f10a82045526459c3f27367532bb3ed7cca61c06a09cd |
| sims/strict_cut_flex_agent18.py | dbb76aa94cbfea9307cb90eb69656aa81ec9892c | 3b2d6e9234b20e561faded8afaec27f6b0702a1853624fcd91d36a2865d9b28e |
| sims/verify_even18_agent18.py | 1d356a35f539bbcb2b56e7eb5b21232cd48fdd01 | a1ce928d1a271244417fda2535d88fb25eb6e9adfde89d2319f3bfaad6579a61 |
| sims/strict_cut_odd_augmentation_agent18.py | a8ff96654c5467b56e4c6474c8fb2c0ef0db1e8a | ecb252936f7b0642f6e0fe74b1015fe07ba1d1242df3b5ebad64fa6fdb046495 |
| sims/strict_cut_odd_incidence_agent18.py | 3672ab16b1f3c39f03ba2981b806232f4f87af64 | 2a8f24d7328d72487552cfe1a177f1c9225b1f9589b7a6a47fefdcef8263d567 |
| sims/strict_cut_odd_frontier_agent18.py | 161f11b8fba105d6e0dce146425f32d3ddd57499 | 0f2c4d4fe014d722c491a02041482b2c666ab273128858b726047d916780d7b2 |
| sims/strict_cut_odd_frontier_search_agent18.py | d375c10f4a4957984b66aecfacf250c0a826f3b6 | bec3e2c787e61c0712189fd8cbb5ebc33d0fcdf56e762a8e8bf3ed97307e0572 |
| sims/strict_cut_odd_attachments_v2_agent18.py | 78ad8fb83b9e796905bd41c03183022f10d07c80 | f3fcf559bc1f26fb52f4705e3d94c3c91d1f49994e7cebf9fb2afa2bd0429775 |
| sims/odd_guard_cover_agent18.py | b2800d39fbc8c336812d37936caa507c788d2d7c | 6ff06cf68dd194a068b319eeef12685c7822072c80de5f82bcfcf28354b0cabf |
| sims/run_attachment_v2.py | 8a67fb8253bf1136f6aa57900c32a9026b07259a | 165190d56ffec2db55902ad5d7995148d4a448486e5c8ee01e6e684bc56ffcaf |
| sims/verify_attachment_v2.py | c1ab9dfa8b19826f8d3b430b55a2517922235852 | 4d0ad3dfadf06bf144d3573513c6093b49f4a902149b143b919a9615a202fcb7 |
| im-results/strict-cut-balance-certs-agent18.json | 6c04e3dd328b9c9ddab339ee380ba1bee6c5da16 | 1f640dfd1de4768198d499881958611d907dae0c8a4a7ab8526604ccce8a77aa |
| im-results/strict-cut-matching-certs-agent18.json.gz.b64 | 9f43d5638e6ae930ab895a81d1ca2a35d351d2bd | dfd10677bc880b1801cb7d89170476ccc4d829cd8f07448d98effc97eadc5919 |
| im-results/strict-cut-flex-certs-agent18.json.gz.b64 | 1b8bbfaf963fc861e4c420c9075136f492d87c2a | ce63b22b675e41cfddd86ae8f648633470805362fca3afe505a32dd66aea36c5 |
| im-results/strict-cut-even18-certs-agent18.json | 432f517b6964478017c8ce998d0ac9fa32992da7 | 0ef2b1546c9cb9f931c58e07ea74a824d4e1055d3a9310ecfe5e2ea2998410e3 |
| im-results/strict-cut-odd-incidence-certs-agent18.json.gz.b64 | 33cb2fdac75d60d939c65690ec71d50e357789fa | 7c91f9dcf0abb6d2ee0b976078695b423837e4c7c11354f5703c9376fc05934d |

## Reproduction policy

Repository source is executed unchanged with Python assertions enabled. All output and regenerated certificate files are placed under /workspace/scratch/aa7f68f7442c/validation-agent73-initial. BLAS/OpenMP threads are limited to one. The h25 first-stage generator is expected to stop with 18 residual keys; only the subsequent attachment stage and full two-stage exact coverage verifier can close h25.

Regeneration concurrency is controlled by regen_limit.txt. An elapsed-time limit leaves an explicit incomplete status rather than accepting historical author output.

Resource interruptions: ENOSPC stopped diagnostic printing on 2026-12-04 at about 22:45 UTC. h33 had already passed its exact 65-certificate replay, so only missing key coverage was rerun and passed. All background sessions then disappeared externally at about 22:49 UTC; valid checkpoint rows were preserved and only unfinished work resumed at 22:57 UTC. No mathematical assertion was bypassed.

## Completed portable deliverable

All assigned initial-stage computational obligations passed. h33 combines its completed 65-certificate exact replay with the separately completed full key-coverage check; no passed certificate replay was repeated after the printing interruption.

## Mathematical scope and findings

This is internal support for Agent73's independent review. It is not an additional persistent reviewer identity. No mathematical gap was found in the reviewed initial reduction and its analytic predecessors.

Let K be the maximum size of a removable set, H the vertices of degree at least three, h=|H|, and r the number of distinct vertex-triangle counts. The conjecture is equivalent to r<=2K. Both sides of a maximum cut of G[H] are removable. Optimizing the low paths while holding high colors from a global maximum cut fixed further gives h+sum_C(|C|-1)<=2K. If q is the number of low labels absent from H and a=h minus the number of distinct high labels, then r=h-a+q with q<=2. A failure therefore has h=2K or h=2K-1. The even possibilities are (q,a)=(1,0),(2,0),(2,1), with independent lows. The odd possibility is (q,a)=(2,0), with at most one low edge. Thus every odd failure has all high labels distinct and at least two, and both low labels zero and one occur; r=h+2=2K+1. This derivation does not need minimality.

The initial rational sums at r=55,56 and fixed-size sampling inequalities for h=44,...,52 were independently replayed and agree with the manuscript, yielding h<=43 before the later exclusions. Leaf capping and the low-attachment replacement arguments preserve the distinct-label set and K. The later conversion of all zero-triangle lows to one mandatory leaf belongs to the subsequent triangle-core compression proof; it is not silently included in this initial audit.

All maximum high cuts have larger side size K. Even cuts are balanced and strict; in odd cuts the smaller side is strict. A tie that violated these statements could be flipped to produce a removable part of size K+1. Strict tights have (i,c,l)=(1,2,0); the three weak-side tight types, tied clique, margin restrictions, heavy blockers, pair-guard bounds and triangle caps were reconstructed. The Director's local-option and attachment enumeration includes every resulting configuration.

For even cuts, degree-two low attachments form a crossing matching. Every full maximum cut has all 2K high vertices good and therefore no good low vertex. Its value is M+|L|, where M is the maximum high-cut size. Flipping an attachment endpoint of margin one would give another full maximum cut with a good low vertex, a contradiction. Thus both endpoints have margin at least two. The saturation, exclusive-pair guards, dense flexible-pair constraints, adaptive exchanges, h18 tight-slot branching and Agent47's two analytic h18 exclusions were checked.

For odd cuts, branch D must be excluded for every maximum high cut before imposing the crossing branch C or choosing a minimum-tight cut. After D is excluded, a full maximum cut has value M+|L|: a larger value would require a maximum high cut with a same-side attachment, which is D. This proves the C endpoint margins of at least one on A and at least two on B. The unique possible B-double attachment, minimum-tight switching, guard-label capacities, eight-class triangle bounds, incidence conservation and mixed-role triangle budgets are sound.

The h25 extension to P union Z4 is valid. Its finite guard-cover enumeration includes all fragile counts and internal graphs, all selected T4s, all allowable distinct guard labels and enough abstract outside IDs. Unknown edges are relaxed. The forced ordinary-guard adjacency conditions are necessary and form a matching. Successive choice of a guard covering an uncovered pair loses no possible actual cover. The endpoint-class branches and two-stage exact key coverage were also audited.

The small-even direct graph encoding was inspected: exact truncated totalizers, safe triangle caps, low-triangle markers, exceptional-label drop, within-class sorting, Hall inequalities, triple-flip clauses and omitted removable-set witnesses preserve every actual failure. Its RUP executions are the root agent's separate lane and are not claimed as performed here.

Acceptance of the complete initial h<=23 conclusion combines these analytic findings, the actual exact executions listed in this report, and the root's separate even h<=16 refutations. The complete original conjecture additionally depends on the subsequent compression, unit-packing, marker, graph-frontier and final-interval arguments; this report alone is not a full-solution acceptance.

## Completed regenerated-stage counts

| Odd order | Residual profiles | Certificate / structural proof records | Local options |
|---:|---:|---:|---:|
| 33 | 65 | 65 | 3,694,422 |
| 31 | 162 | 162 | 6,166,663 |
| 29 | 305 | 305 | 7,760,742 |
| 27 | 440 | 440 | 7,927,675 |
| 25 | 595 | 605 | 7,477,099 |

The h25 files contain exactly 577 old-stage certificate records and 18 new attachment profile records. The latter contain 13 structural exclusions and 15 endpoint-branch dual certificates, so the complete h25 replay checks 595 profiles using 605 proof records. The local-option totals do not count the separate guard-cover graph enumeration. Every row above also passed full prefilter residual-key coverage. Counts of the earlier marked-case assignment exclusions are recorded in the stage logs, not added to the residual-certificate column.

## Newly preserved certificate arrays

| File | Records | Decoded JSON SHA256 |
|---|---:|---|
| odd-frontier-33.json.gz.b64 | 65 | b02547986d55a39b051794d47fcad41f342e68d4d885770383d38fcf15de51a4 |
| odd-frontier-31.json.gz.b64 | 162 | eaad8f1e3f30b17174f0d215dc1723cf30afd9f79977a58726cb9ef8d3d9e08f |
| odd-frontier-29.json.gz.b64 | 305 | d2aa6a1a2226229fb4a73d10860f7255da96ccfd711d44d02cceff6375d03a52 |
| odd-frontier-27.json.gz.b64 | 440 | 32ddeeab81b38f647625c0a226b9119e78e31b248828ebcc8130cd9de8cbc24b |
| odd-frontier-25.json.gz.b64 | 577 | 60fdd955c4160f63dba94a58e6375c1f55c1665d7a323966c7003bc3c8f9f2c7 |
| attachments-v2-residue-25.json.gz.b64 | 18 | ffc99c03d6b442d61b5b934de084c718289d1881921872038ef513d1e8598366 |

Portable archive: /workspace/scratch/aa7f68f7442c/validation-agent73-initial/agent73-initial-certificates.tar.gz

Archive SHA256: ecc1b46b2b25cdbe0d6ce421863966db0fa00edf4a339d4b2c4e3b2358a55806

The ordinary exact replay commands are in the archive README; source pins and complete stage/log receipts are in manifest.json.
