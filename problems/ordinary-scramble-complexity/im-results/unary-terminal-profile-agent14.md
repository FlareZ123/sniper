# Unary terminal-trace profiles under a sufficient hitting-slack condition

Agent 14, 2026-11-30, Issue #154. **Candidate local theorem**; independent review and external novelty pending. This strengthens the earlier robust-access terminal profile and gives a simpler proof of arbitrary two-terminal directional finite index.

## 1. Statement

Use the (h,r)-scramble convention of [two-terminal-budget-compression-agent14.md](two-terminal-budget-compression-agent14.md): nonempty connected eggs, hitting >=h, no separating cut of capacity <r; positive capacities are edge occurrences, while q zero-weight exterior edge occurrences remain usable for connectivity. Assume h>=r+q. Let W be a connected positive loopless multigraph with p>=1 distinct labeled terminals T, and arbitrary nonnegative exterior A meeting W exactly in T (edge sets disjoint). All eggs must meet a designated retained R subset V(A).

Let
    mu_W(Q) = min(r, min{|delta_W(X)| : X intersect T=Q}),
for Q subset T. For p>=2 put lambda=min over nonempty proper Q of mu_W(Q), and put s=h-r-q>=0 (hitting slack).

**Theorem.** If every terminal-splitting cut of W with capacity <r has capacity at least p-s, then a finite **unary** terminal-trace profile (defined below) determines the directional (h,r)-scramble predicate in every such exterior. Equivalently, it suffices that lambda>=min(r,p-s) (automatic when p-s<=0). For p=1 the conclusion holds unconditionally. In particular with h=r=k,q=0, all W whose terminal pairs are at least min(k,p)-edge-connected admit exact finite directional representatives without any vertex-robustness assumption. The profile only depends on p,r, not h,s,A,R, and preserves every capped terminal cut value. It is effectively FPT-computable and has an effectively bounded-size representative at bounded underlying treewidth t, uniformly in p+r+t. Both transfers preserve each output egg's exterior intersection as that of an old egg.

The condition may be checked per exterior via the hitting slack; if s>=p-1, every connected positive W qualifies even with arbitrary low terminal connectivity. The unconditioned ordinary low-terminal-connectivity case for p>=3 is not claimed.

## 2. Definition of the unary profile

For each H subset V(W)-T with |H|<p and each nonempty S subset T, let C(S,H) be the union of components meeting S in
    W - (T-S) - H.
It contains exactly terminals S; it may be disconnected. Let pi(S,H) be the partition of S into its component intersections. Every component of C meets S. For each Q with S subset Q subset T define
    nu(S,H,Q) = min(r, min{|delta_W(X)| : X intersect T=Q, C(S,H) subset X}).
The minimum exists (the required trace avoids T-Q); its value is r if all feasible cuts cost at least r. Include Q=T (value zero) for convenience.

The unary type P(H) consists of all pi(S,H) and all nu(S,H,Q), indexed by S,Q as above. Define the profile
    ( (mu_W(Q))_{Q subset T}, ( {P(H): H subset interior, |H|=j} )_{0<=j<p} ).
The cardinality j is recorded by separate type sets, including the empty set if no such H exists. Multiplicities are NOT needed. There are finitely many profiles for fixed p,r: each partition is of a bounded set, all cut values in {0,...,r}, and there are <=3^p indexed pairs S,Q. This is not a binary deletion-trace interaction matrix.

## 3. Normalize and transfer the hitting property

For each deletion set D of fewer than h vertices choose an old egg avoiding it. If |D intersect interior W|>=p, replace the interior deletion by all p terminals when choosing the witness; the new deletion set has no greater cardinality. The chosen egg is entirely in A and avoids T, since it is connected and meets A. Otherwise put H=D intersect interior W, and for a rooted witness with terminal set S enlarge its W-portion to C(S,H). An original interior vertex must have a path inside the egg to some terminal in S, without visiting H or a terminal outside S; hence no old vertex is removed. Every added component touches S. The enlarged egg is connected and avoids D, with the same A-intersection. Enlargement cannot introduce a separating cut. A terminal-avoiding egg is entirely exterior and unchanged. Collect the normalized witnesses over all D. This is still a directional (h,r)-scramble.

Let W' realize the same unary profile. For every normalized rooted egg with exterior intersection E_A and type P(H), include every new variant E_A union C'(S,H') with |H'|=|H| and P'(H')=P(H); keep terminal-avoiding eggs unchanged. Connectivity holds because pi(S,H') is the same partition as before, and the exterior induced adjacency on E_A (including any zero edges) is unchanged. Indeed every interior component touches S, and connectivity of the union is exactly connectivity obtained by joining the exterior components according to pi. No new exterior vertex is used. All eggs meet R.

For a proposed deletion D' with |D'|<h and at least p interior vertices, the old normalized family contains an exterior-only egg avoiding D'_A union T; this witness exists by the same budget inequality and is unchanged. If fewer than p interior vertices are deleted, match their type with an old H of equal size. The normalized old witness for D'_A union H transfers to a variant using precisely D' intersect interior W' (or is unchanged if exterior-only). Thus the new family's hitting number is at least h. No relation between TWO independent deletion sets has been used.

## 4. Eliminate all binary interaction obligations by hitting charge

Suppose a cut of total capacity <r separates two new eggs. Fix its exterior bipartition A_L,A_R and terminal partition Q=T intersect A_L. Write c_A,c_W for its positive crossing capacity in A and W' respectively, so c_A+c_W<r.

If Q is empty or T, all terminals are on one side. The egg on the other side is entirely exterior and terminal-avoiding. Assign the whole old region to the common terminal side; the corresponding old eggs are separated at no greater capacity, contradiction.

For a split Q, first consider any separated pair with at least one terminal-avoiding egg. Such an egg lies wholly in A. If both are terminal-avoiding, use mu_W(Q)=mu_W'(Q) to extend the same exterior cut at no greater local capacity. If the other egg is rooted with S,H', use nu(S,H,Q) on its side (or the complement partition when rooted on the right), equal by the unary type. Since the new cut contains the new trace, the capped old minimum is <=c_W<r, so a real old extension of at most c_W exists. It contains the corresponding old trace on the rooted side and separates the exterior-only egg, again a contradiction.

It remains only that both separated eggs are rooted. If ANY new terminal-avoiding egg had its exterior intersection wholly in A_L or wholly in A_R, pair it with the opposite separated rooted egg; the preceding unary argument would already give a contradiction. Therefore every terminal-avoiding egg crosses the exterior bipartition using an adjacency of A. All other eggs contain at least one terminal. The set consisting of all p terminals plus one endpoint per crossing adjacency of A hits the ENTIRE new family, and has size at most
    p + c_A + q <= c_W + s + c_A + q < r+s+q = h.
The first inequality is the assumed local mincut/slack condition, because this is a cheap split-terminal cut in W'. The condition is preserved by the mu table. This contradicts Section 3's hitting property. Thus no new cut separates two whole eggs below r.

The argument is symmetric between W and W'. It yields a complete exact directional equivalence based only on unary deletion types, even when two rooted traces have arbitrary pairwise interactions and the terminals have poor vertex connectivity. For p=1 the same-terminal argument handles all cuts. The threshold is based on actual local cut capacity, so the high-connectivity condition can also be stated separately for every split Q (only cheap values matter).

## 5. Effective bounded representatives

Cap positive multiplicities at r. Work on the incidence graph of W with original-vertex/edge-occurrence sorts and p terminal labels. Its treewidth is at most max(t,2). All profile statements are fixed-length MSO in p,r:
- choose H with exactly j interior vertices, j<p;
- define C(S,H) by reachability from S with H and the other terminals removed (reachability via nonexistence of an internal disconnected partition);
- the partition pi is determined by connectivity of pairs of the bounded terminal labels;
- a capped cut value m<r is expressed by existence of a shore with at most m crossing occurrences and nonexistence with at most m-1; value r excludes cuts below r;
- for every candidate unary type, express that there exists (or does not exist) a deletion set H of its prescribed cardinality realizing all entries.

Thus by bounded-treewidth MSO evaluate the finitely many candidate type predicates on the input, without an n^(p-1) loop. Compute mu similarly. Use a standard finite automaton on width-max(t,2) graph terms for the conjunction of exact profile statements, positive incidence validity, connectedness and terminal labels. The actual input yields an accepted term. Find a shortest accepted term by finite-state reachability/minimum-size DP; no repeat of the same state and boundary type can occur along a branch of a minimum-size term. Its bounded arity therefore gives a computable representative size in p,r,t. Evaluate and recover the positive multigraph. This is uniform FPT in p+r+t. Without a treewidth bound the abstract finite-index conclusion still follows by choosing one finite graph per realized profile, but no uniform effective bound independent of t is asserted.

## 6. Consequences

* **Simplification of arbitrary two-terminal theorem.** Every nontrivial biconnected block on a two-terminal block-cut path has terminal edge connectivity >=2. Its two terminals therefore satisfy this theorem at every cutoff r, including when adjacent and when there is only one nontrivial internally disjoint path. Link bundles are already bounded. Combine with the exact serial shield/unit path/triangle compression of [two-terminal-budget-compression-agent14.md](two-terminal-budget-compression-agent14.md). This gives a simpler proof of the same arbitrary two-terminal finite-index result, without the direct-edge budget recursion or binary exceptional matrix. The earlier budget proof remains a separate valid construction and illustrates the useful slack principle.
* **Arbitrary many-terminal high-connectivity regions.** In ordinary threshold k, the retained boundary need not be vertex-robust: it can be joined through a single articulation with high parallel capacities. If all its p terminals have pairwise edge connectivity at least min(k,p), the unary profile replacement is exact for every scramble directed to the exterior. It supersedes the requirement of 2p-1 internally disjoint paths for these regions. The profile records deletion-resilient connectivity as well as cut extension costs, so the earlier [terminal-mincut-only obstruction](terminal-cut-state-obstruction-agent46.md) is not contradicted.
* **Bounded core with such limbs, directional FPT.** Given a retained core R of a vertices, for every component B of G-R with nonempty anchors T=N(B) intersect R, take W=B union T with only its internal and attachment edges (not core-core edges). If all split-terminal minimum cuts of W are at least min(k,|T|), this replacement applies to R-directed order-k scrambles. The [arbitrary-component saturation lemma](component-saturation-agent46.md) first keeps at most k components per anchor set; retained connected W still satisfy the condition. For one anchor prune. If tw(G) is bounded by t (or use supplied bound), compute bounded representatives of all remaining components and brute-force the bounded graph with every egg meeting R. This gives uniform FPT in k+a+t for this directional class, regardless of component interiors and vertex robustness. The representative method does not imply an unrestricted solver, since some ordinary scrambles may contain eggs entirely inside a removed component.

The low-cut cases p>=3 still require extra arguments, and ordinary k-only FPT is not claimed. A useful next target is a generalized profile for arbitrary small adhesion interfaces, where only split-terminal cuts of capacity less than the number of roots require binary interaction information.

## 7. Exact finite check

The [checker](unary-terminal-profile-check-agent14.py) imports the separate exact orientation/deletion oracle from [two-terminal-budget-check-agent14.py](two-terminal-budget-check-agent14.py) (local filename fallback documented there). It enumerates all terminal cut extensions, deletion subsets, connectivity partitions and unary types, grouping matching profiles; it does not implement MSO. Fixed seed 141550, NetworkX 3.6.1:
- 5,161 candidate regions, 1,422 meeting the high-connectivity condition;
- 211 distinct realized profiles, 91 matching buckets and 21 with strict-size replacements;
- 420 exact directional comparisons (157 YES, 263 NO), including 185 strict vertex reductions and 87 zero-cost contexts;
- 193 two-terminal, 177 three-terminal, and 50 four-terminal comparisons.
See [report](unary-terminal-profile-check-agent14.json). These are regression checks, not independent proof review or novelty certification.
