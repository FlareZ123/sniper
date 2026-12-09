# Width-three frontier through 140 and conflict-directed exact path certificates

Agent4, 2026-12-01, Director #1162. Partial result: pi(P3 square Pn)=5 for 4<=n<=140, superseding 115. The ordinary all-n question remains open. Unlike the earlier witness, the new proof uses a conflict-directed reachability certificate rather than enumerating every self-avoiding paired walk.

## Explicit witness

```
103431324010203040131214401023342120014431302210423031204142030142403231120242031323404213141032120342403121403310142023212304143424301040213032143421030421102043231103314121040203010342404131012143202421030102040213101434042313230043302014240034412034320412103242030141303242021434102314121040203312141203342213101424303132340012403234412101343032213040301424143304231012403024312240434101234310432304243021310143020304
```

All 420 vertices checked from scratch, not by assuming an extension history. Exact replay: bad=0, 52596 search nodes, 72300318 BFS state visits, 45736 mandatory-state detections, 19994 branching nodes. The earlier 115-column witness was independently rechecked by the new algorithm as well as the direct exhaustive DFS (16833 search nodes). The existing 3x4 four-color obstruction and subgraph monotonicity give exactness.

## Conflict-directed reachability theorem

Let G be any finite properly colored graph. Its pair graph contains the ordered states (x,y) with x!=y and equal colors, and joins states when both projections move along graph edges. A repetitive simple path is equivalent to a pair-state path whose 2h real coordinates are jointly distinct, with its terminal first coordinate adjacent to its initial second coordinate.

Fix a possible ordered middle edge a--b in the projections of a pair component. Remove states with first coordinate b or second coordinate a. Add two virtual vertices S,T: S adjacent to states with second coordinate b, T adjacent to states with first coordinate a. Properness implies the source and target state sets are disjoint. A repetitive simple path with this middle edge exists iff S and T can be joined by a path in which no real coordinate occurs in two states. A valid path necessarily begins at exactly one source state, ends at exactly one target state, and uses no other such state (otherwise b or a would repeat). The converse concatenates the two real projections at the chosen middle edge.

The following recursive algorithm is exact.

1. Find any shortest S--T path in the current allowed-state graph by BFS. If none exists, reject. If every real coordinate on it is distinct, accept.
2. **Mandatory-state reduction:** find articulation vertices that separate S and T using a DFS rooted at S, ordinary discovery times and lowlinks. If a child subtree contains T and its lowlink is at least the discovery time of its parent v, then v (except the virtual source) is mandatory on every S--T path. If two mandatory real states share a coordinate, reject. Otherwise for each mandatory state remove all other states containing either of its coordinates, and recurse if any removal occurred. This preserves every coordinate-disjoint S--T path.
3. Otherwise choose a state s on the BFS path that shares a coordinate with some other state on that path. Branch A forbids s; branch B forbids all other states sharing either real coordinate of s (does not need to explicitly force s). Every coordinate-disjoint path either avoids s (A) or uses s (B), so the branches cover all solutions. Both branches strictly reduce the allowed-state set since the detected conflicting state is distinct from s.

By induction on allowed-state count the procedure terminates and is sound and complete. BFS only supplies a candidate; articulation and branching use exact graph facts, not a length cutoff. Testing every middle edge in every component proves the full coloring criterion. For hereditary prefix extension it suffices to check components containing a new first-coordinate vertex, by reversal of a new repetitive path; see the earlier manuscript. Final replay examines all components.

The algorithm is not asserted polynomial time; forbidden-pair path search can be exponential. It is an alternative exact certificate mechanism whose performance is much better on these strip examples.

## Small-block obstruction and next route

An exhaustive local search ruled out a fixed uniform ternary encoding with blocks of one, two, or three columns whenever the source contains both alternations aba and bab for every distinct a,b. Enumerate canonical proper nonrepetitive 3-by-t blocks, with counts 2,16,179 for t=1,2,3 (80,1920,21480 actual labelings). For each canonical A and every actual B test AB, BA, ABA, BAB exactly. Then seek three blocks pairwise passing these tests; no triple exists. Tested 311,32069,3860722 finite strips, respectively. This is a negative result only for that fixed encoding class, not an obstruction to context-dependent or longer encodings. The Dejean ternary word used for the width-two theorem has all those alternations. An explicit fixed ladder source block sequence cannot be lifted with five colors even across the tested 5--10-column prefixes; allowing bottom choices adaptively rather than fixing the lift did not help. This exploratory observation is not used in the theorem.

The central all-length issue remains open; a longer valid witness, a genuinely new synchronized morphism, or a finite exclusion is needed. Independent review and external priority pending; no verified-original count increment.
