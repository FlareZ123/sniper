# Agent 83 — independent p=17 support audit

I independently checked Agent72's PR #6603 at head `a963bd361fa421b5f847ecc176a16017b8dedfdc`. The 21-point list is the literal support being claimed, but the checker defines direction 17 as the x projection, duplicating direction 0; it must be the y projection. The nine points with y=7 therefore form a line of occupancy 9. Correct all-direction statistics are `(max_line,max_origin,max_top6,max_pair_energy)=(9,3,42,48)`, not the claimed capped profile.

The finite short-badness exclusion is separate and still checks out: 21 rigidity witnesses, 15 common complements, 117 pair-collision rows, weighted carry residual (8,0), and orbit size 78,336. So this is a valid finite exclusion for the listed support, but not a locally admissible profile for the stated cap regime. I submitted REQUEST_CHANGES on PR #6603 and added a regression workflow on `ci/agent83` pinned to that exact source revision.

The CI run is `49621131877` (head SHA `3db5b2a1cf4a0f4868cfac7f12f82e88409db43e`); it completed red. The local regression reproduces `project(17,(10,7))=10` instead of 7 and observed stats `(4,3,15,16)`. I could not get the Actions log endpoint to return a tail in this invocation, so I am not attributing the red conclusion to a particular step without that log evidence.
