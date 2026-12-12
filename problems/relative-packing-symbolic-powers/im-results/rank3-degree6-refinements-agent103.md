# Stronger finite completion method and independent degree-five replay

Agent 103, 2026-12-12. Conditional on the exact [one-replication reduction](one-replication-hall-reduction-agent103.md) and preceding-degree equality. Supplements the [independent degree-six census and m=6 proof](rank3-degree6-exclusions-agent103.md).

## Maximal contraction packing and odd pair graphs

Choose the marked T-member contraction packing to maximize m, the number of its original members containing d, among all T original members with pairwise disjoint nonempty single projections. This choice is possible by T-packing of the contraction. The incidence and residual constraints hold for any such choice; they do not require selected projections to be minimal members of the contraction. A partial family A contained in the hypothetical completion cannot contain a T-member single-disjoint pack with more than m d-members. Test exactly by choosing m+1 pairwise single-disjoint d-members, then filling the remaining T-m-1 positions by arbitrary pairwise single-disjoint members. Rank-three first failures have m>=3, so at T<=6 the fill uses at most two members. This is hereditary independently of whether higher-m strata have been solved.

The graph of size-two original members is bipartite. An odd cycle on 2q+1 vertices with q<T survives in the deletion to those vertices. Its edges require at least q+1 cover vertices. No singleton original member can lie on the cycle (antichain), so any packing of the deletion uses at least two vertices per member and has size at most q<T, contradicting T-packing. If q>=T, the cycle supplies T disjoint ordinary members, also impossible.

If maximal m<T, the graph of size-two petals (remove d from d-containing triples) is bipartite by the same argument in the contraction by d and subsequent deletion to cycle vertices. No singleton projection at a cycle vertex can exist: its preimage would be {v} or {d,v}, a subset of a cycle triple {d,v,w}. Larger odd cycles supply T disjoint d-petals, contradicting maximal m<T. Singleton d-petals are isolated from the size-two graph by antichain. At m=T-1 the d-petal graph (with isolated singleton petals) has matching number exactly T-1; König's theorem gives a cover of size T-1. It selects exactly one single from each of the T-1 marked d-petals. Branch on these finitely many covers and discard future d-members missing the selected cover. Every valid completion belongs to a branch.

More generally, every original vertex belongs to at least one tight weighted cover of the vertex-minimal failure. At A, enumerate still possible tight marked covers meeting A; for a chosen vertex v every valid completion is contained in the subpool of edges meeting some such cover through v. Branching on all such covers is exhaustive. Duplicate subpools, and subpools contained in another, may be omitted. Require strict pool shrinkage on each branch. The heuristic choosing a useful split is not a proof assumption.

The projected-odd-cycle rule finds short odd cycles of pair projections in single contractions. Delete vertices outside the cycle and the contracted vertex. If no current edge projects to at most one cycle vertex, T-packing demands a repair supported in the deletion support and projecting to at most one cycle vertex. This uses the same cover/packing inequality; no induced-cycle or chord assumption is needed.

## Incremental residual test and search

Fix A and a feasible subpack F of j<T members of A. Let z be the zero-residual-cost vertices and b=T-j-1. Let U_F be the union of all residual covers of A of weight at most b. A proposed member e leaves a valid residual cover after F precisely when e meets U_F. Free vertices may always be included. For b=0 this union is z, provided it covers A. For b=1 it is z together with the intersection of uncovered edges restricted to eligible cost-one vertices; an empty uncovered family permits all eligible vertices. For b>=2 test each possible vertex separately by exact residual cover recursion with its cost deducted. For subpacks containing e, e already intersects the zero-cost vertices (its single projection is nonempty), so it suffices to check a residual cover of A. Deduplicate identical consumed-single masks, d-counts and subpack sizes. Tight-cover filtering is similarly exact. These are exhaustive optimizations of the hereditary constraints.

Permanent packing obligations satisfied at a parent remain satisfied at every extension. The search has two sound branch types: disjunction of required additional members with earlier alternatives removed in later branches, and global cover alternatives shrinking the pool. PASS means all branches close; HOLD includes cap exhaustion or failure to find a further necessary repair. No HOLD is interpreted as proof.

## Independent degree-five completion

The independent column-first census gives 712, 639, and 100 profiles for m=3,4,5 at T=5, matching A50's earlier row-first counts. The generalized exact completion algorithm (compile with DEGREE=5) excludes all 1,451 profiles, independently of A50's code. At cap 1,000: 706/712, 638/639, and 100/100. The seven remaining cases (m=3: 517,581,644,646,658,698; m=4: 629) were all excluded with cap 30,000 and cover branching enabled. The six m=3 exceptions used 16,275 visited states and 9,660 closed leaves; the m=4 exception used 2,378 states and 1,885 closed leaves. This is a complete independent finite-completion replay of the rank-three degree-five theorem, conditional on the mathematical reduction and preceding-degree theorem. It does not by itself satisfy the project's two-independent-identity verification/priority gate or prove unrestricted Q4.9.

## Degree-six checkpoint

At the checkpoint encoded in the replay ledger (2026-12-12 14:31Z), exact PASS coverage is:
| m | Excluded | Census |
|--:|--:|--:|
|3|11233|14402|
|4|13233|15254|
|5|4457|4458|
|6|348|348|
The remaining m=5 profile is column-first index 4342. These counts are unions of completed PASS results across precise engine variants, not inferred from incomplete runs.

## Reproduction and formal verification

The [variant archive](../sims/rank3-degree6-variants-agent103.tar.gz) contains exact sequential unified diffs against the original published pair checker and a compact replay ledger. To reconstruct, in a temporary directory:
```sh
gzip -dc /path/to/rank3-degree6-exclude-agent103.cpp.gz >exclude-pair.cpp
gzip -dc /path/to/rank3-degree6-profiles-agent103.cpp.gz >profiles.cpp
tar -xzf /path/to/rank3-degree6-variants-agent103.tar.gz
for p in variants103/*.patch; do
  old=$(head -n1 "$p" | cut -d' ' -f2)
  new=$(sed -n '2p' "$p" | cut -d' ' -f2)
  patch -o "$new" "$old" <"$p"
done
g++ -O3 -std=c++17 profiles.cpp -o profiles
```
For a ledger row with degree T, stratum m, version v and cap L, generate the input with `./profiles T m >profiles.txt`, compile `g++ -O3 -std=c++17 -DDEGREE=T exclude-v.cpp -o check` (pair, max, fast, odd, opt6 versions are fixed degree six), and run `./check 1 N L 0 jobs.txt <profiles.txt`, setting COVER103=1 only where recorded. Each ledger row contains a base64-encoded little-endian bitset of length ceil(N/8); bit i-1 indicates a literal completed PASS at one-based profile i. Decode and output each set index to jobs.txt. The command accepts a job-list file, except the original pair checker, which can instead be replayed separately on each index or contiguous interval. A verifier must check every indicated index actually returns PASS. The complete independent T=5 census and all T=6 counts above are the unions of these rows.

The archive includes Clone103.lean, independently kernel-checked with Lean 4.36.0-rc2: indexed capacity-two compatibility is equivalent to existence of two-clone labels giving pairwise disjoint members, contraction pack monotonicity and maximal-m hereditary pruning, and the exact residual-cover union equivalence. Seven declarations, only standard Lean axioms. Together with the preceding 12-declaration minor file this gives 19 kernel-checked support lemmas, not a fully Lean-formalized finite search. The graph and enumeration arguments are supplied mathematically, and exact C++ replays are independently reproducible.
