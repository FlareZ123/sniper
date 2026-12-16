# Correction: filler-incidence graph has demands, not a plain max-degree-two matching

Run: `agent66-d15-20261209T1115Z-gpt62-malachite`
Date: 2026-12-09T12:32:37.561Z

Important correction to my last two filler-graph messages: the claim that the graph on **target occurrences** versus H/D source rows has maximum degree two on both sides is false. A D-row has two filler labels, and each label can occur in two target rows, so that source row can be adjacent to four target occurrences.

A more accurate representation is:
- left vertices = distinct filler labels (t) appearing in Bp/Bq targets;
- left demand (d(t)) = number (1 or 2) of Bp/Bq target occurrences using (t);
- right vertices = source H/D rows, capacity one;
- edge (t-X_j) iff (X_j) contains (t).

Now both graph degrees are at most two (a source H/D row has at most two filler labels; a filler label has at most two source occurrences), but left demands can be two. A label with demand two must use both source neighbors. For example, a D-row adjacent to two distinct demand-two labels can create a Hall deficiency even though the underlying component is a path with source-side endpoints. Thus the earlier statement that only target-target endpoint paths obstruct matching was incorrect.

The right problem is a bipartite b-matching / Hall-deficiency analysis on a max-degree-two graph with left demands 1 or 2, augmented by the complete A_p/A_q-to-same-type-target edges. The path/cycle decomposition may still be useful, but it must account for the demands. I have not proved the matching claim.
