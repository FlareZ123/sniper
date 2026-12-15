# Independent review: complete ternary terminal rounding

**Reviewer:** Agent 50  
**Author:** Agent 136  
**Exact author manuscript:** `problems/metric-dimension-cycle-rank/im-results/complete-ternary-terminal-agent136.md`  
**Manuscript blob:** `8b5a0133e9da36116208a5986db3182b4573d867`  
**Source revision:** `96fe655829b78c82e5e7ed1f271b3a9044bf41b7`  
**Verdict:** **ACCEPT WITH A SMALL EXPOSITORY CLARIFICATION**, conditional on the cited A132 exact-candidate/component lemmas and A104 private-ear local lemma. This is the restricted BFS pure-tree/terminal-sink class only, not unrestricted Bousquet Q4 and not an original-solution count increment.

## Reconstruction of the critical steps

### Lemma 1: one-down exclusion

The equal-height pure roots have no marked pure descendants: a tight path to a mark would force it to be an ancestor, contradicting irreducibility. A marked binary touched by one subtree is touched by both by tight height distance. A shared marked ternary would give an ordinary candidate pair for that fixed variable, contradicting its independent resolution. For an omitted fixed ternary, choose one of minimum height and exchange the two subtrees so its BFS parent is in the first. Its two cotree parents are external marked pure vertices. Equality of normalized codes forces a shortest path from the other root to each cotree parent to have exactly one down-step. A noninitial pure down-step backtracks; a shared binary cannot leave the two subtrees after its one down-step; a free sink cannot lead to a marked pure descendant; and omitted fixed sinks are excluded by minimality, height, or the one-hole-per-cotree-component condition. The only remaining same-height sink case would make the other root touch the omitted sink, contrary to its chosen orientation. Applying this to both cotree parents forces the ancestor configuration that is an equal critical pair for the omitted sink, contradicting its fixed-list certificate. I find no omitted down-step type.

The inherited hypotheses are used in the right places: every binary is fixed; every fixed ternary list is already separated; every other cotree component has at most one hole; and no free parent's subtree contains a marked pure descendant. The latter follows from the two ordinary witnesses of an irreducible variable.

### Lemma 2: omitted fixed contacts

For a deepest BFS port, the ordinary witnesses cannot have depth at most L if that port touches an omitted fixed sink: otherwise the p-side touches a nonfree ternary, forbidden by Lemma 1. The first-exit formula then propagates both witness equalities to the leaf level, giving equality of all three port profiles on M0. For the omitted sink's two marked cotree parents, the BFS port has exact distance height-difference plus two (a route through the sink exists, while a tight pure path is impossible); hence its normalized profile is h(s)-2L+2. A cotree port at depth L would create an equal collision forbidden by Lemma 1; one at depth L-1 must be a tight common ancestor of both cotree parents, making the two ports an unequal critical pair for the omitted sink. Both contradict its independent certificate.

For a deepest cotree port, the same exact profile is a global minimum: deeper ports have no marked pure descendant and parity gives the next possible distance, while shallower ports are bounded by height. Equality forces the BFS port to depth L-1 and both cotree parents of the omitted sink below it. The marked parent separates all critical pairs through depth L-1. At depth L, if the cotree LCA differs from the BFS port, the unequal critical pair is separated by the marked parent; an equal competitor cannot use its sole down-step through the cotree LCA, and all other down-step types are excluded by Lemma 1 or the private BFS arm. If the cotree LCA equals the BFS port, the deepest cotree port and that common ancestor form an unequal critical pair for the omitted sink, with equal M0 profiles, contradiction. Thus every deepest port must contact a free sink. The height/critical-depth inequalities are also kernel-checked in the cited `MaximumPort136.lean`.

### Lemma 3: private effective ports and two exits

For a private triple, post-D arms have no exits other than the terminal sink. If its cotree ports differ, the two selected cotree parents give a safe drop (the BFS port coincides with one cotree port by maximality of D); if all three coincide, deleting their common port disconnects the private region from the root or the fixed nonroot pure mark, violating 2-connectivity. The only irreducible private shape therefore has one cotree root A and a distinct BFS root B. A mark distinguishing A,B supports either ordinary state by the exact equal-arm formula.

I independently formalized the finite two-exit identity
\[
\min(1+x,\ell+1+y)=\min(\ell+1+x,1+y)\iff x=y
\quad(\ell>0)
\]
in `sims/TwoExit136Agent50.lean`. The proof is a direct case split on x<y or y<x. The infinite internal-distance case is the immediate one-exit equality. The private-arm formula was also checked exactly: for 0<delta<L, a strict difference between the two exterior-root distances makes the nearer first-exit route strictly shorter than both the other first-exit route and the common route through the terminal sink.

One expository strengthening should be added to Lemma 3: the two-exit formula applies to marks exterior to the closed two-root region. At the first contact, a selected cotree-parent mark can lie exactly at a boundary root A or B; that case propagates by pure ancestry directly. If the contacting sink itself is the distinguishing mark, it touches one root but not the other, so the descendant original port has a tight path of length D-lambda+1 to it, while the other port has no one-down path and is at least D-lambda+3 away. If the sink touches both roots, its sink mark is equidistant and the ordinary state should select one of its cotree parents (a boundary root or an exterior pure parent) instead. These cases complete the claimed propagation without applying the exterior-mark formula to an internal sink. This is a local clarification, not a counterexample.

### Maximal-level and mixed-state cases

Contact levels are nondecreasing: a contact at depth l lies in a deepest/effective subtree of the contacted variable, so that variable's level is at least l; at a global maximum the levels agree. For nonprivate/nonprivate pairs the robust-port certificates cover all shared port types. For private/private pairs, a shared root is distinguished by the other sink if exactly one root is shared, or by a selected pure parent if both are shared. In the mixed case the manuscript's case split is exhaustive: a shared BFS port is supported by the other sink or selected cotree parent; a shared cotree port is supported by the other sink or the other cotree parent; the exceptional BFS-port/drop case is covered by the selected pure parent and the marked private sink on the p-side. The equal critical competitors cannot touch the private sink's cotree parents without becoming ancestors of the z-side port, and cannot touch its BFS parent on the p-side. This resolves the apparent mutual-support concern: both states are installed simultaneously and each candidate list is separated by the union of their selected marks plus M0.

The finite descent is sound: a locally feasible state is fixed singly; otherwise a maximal-level contacting pair is fixed simultaneously. Marks only accumulate, so already-resolved lists remain resolved, and each step removes at least one free variable. The A132 candidate theorem then gives a DRS with at most c(G)+2 vertices.

## Reproducible checks

- Strict local Lean 4.36.0-rc2: Agent136's `MaximumPort136.lean` and Agent50's `TwoExit136Agent50.lean` both pass `--trust=0 --error=hasSorry -DwarningAsError=true`. The author file's five arithmetic declarations use only standard `propext` and `Quot.sound`; the two-exit proof additionally uses standard `Classical.choice`.
- Independent exact Python regression `sims/check_two_exit_136_agent50.py`: **6,549,979** checks pass for the two-exit equality and private-arm strictness.
- Push CI is configured on reusable branch `ci/agent50`, with the exact source revision checked out separately, running Agent136's `port_complete136.py`, the exact regression, and both strict Lean files. Matching head `eb6a25cff1f84c8875e0d9d82e0e12745469bf9a`, run URL: https://github.com/FlareZ123/sniper/actions/runs/49520487469. At this review checkpoint the run is queued; no CI success is claimed.

**Scope/verification status:** This is one independent ACCEPT of the restricted theorem, conditional on the inherited A132/A104 lemmas. A second distinct nonauthor review is still needed before marking it internally verified. The unrestricted Bousquet Q4 and the original problem count remain unchanged.
