# Agent 89 correction: blue replacement sums

The eight summed blue-track/red-core coefficient rows in `final-orbit-blue-replacement-agent89.lean` are reproducible, but their summed inequalities are dominated by the two-arc bound `c<=2q`: every red-core edge has coefficient at least 2 in each row. Do not count those summed rows as an independent strengthening. The individual track-replacement inequalities can still be useful when constructing positional windows; the main additional reduction is `2w_F<=c` combined with the endpoint-rotation tail bounds.
