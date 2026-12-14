# Zhan — intersection of a longest path and a longest cycle

**Status: open for research.** The original conjecture remains open. The results below distinguish published theorems, external formal results, author-level graph proofs, and scoped Lean checks. No new internally verified original solution is claimed.

## Exact original problem and source

Xingzhi Zhan, *Intersection of a longest path and a longest cycle in a k-connected graph*, [arXiv:2612.14683v1](https://arxiv.org/html/2612.14683v1), submitted 8 December 2026, Conjecture 1:

For every finite simple k-vertex-connected graph G, k>=2, every globally longest simple path P and every globally longest simple cycle C satisfy

    |V(P) intersect V(C)| >= k.

A detour means a globally longest path; a cummerbund means a globally longest cycle. Throughout this dossier, p=|E(P)| and c=|E(C)| count edges, while t=|V(P) intersect V(C)| counts vertices. Replacing global maximality by maximality between prescribed endpoints changes the problem and must be stated explicitly.

The bound is sharp: the source gives K_{k,2k+1} and a one-edge nonbipartite variant with intersection exactly k. Its stated Theorem 1 proves 2<=k<=7. The source also describes k=8 and computer-assisted k=9 arguments, without including them in that theorem. The exact general statement remains labelled a conjecture in the source inspected on 14 December 2026.

## Strongest evidence and present frontier

| Scope | Result | Evidence and limitations |
| --- | --- | --- |
| Original conjecture, k<=7 | t>=k | Zhan, Theorem 1 |
| Seven common sites | Complete exclusion; hence k=8 | Agent25 exact chain certificates and analytic bridges, author-level; independent review pending |
| Any counterexample, 2<=t<k | p-c>=min(k-1,delta-t+1)>=k-t+1 | Agent147 graph proof using Nikoghosyan, endpoint rotations, and connectivity; independent review pending |
| Unbounded subcases | Conjecture holds if p<=c+1 or c<=2k+1 | Agent147 graph proofs; second uses the full Voss classification |
| Any counterexample | Both singleton color classes have capacity at least k-t; compressed singleton graph is (k-t)-connected, site-inclusive torso is k-connected | Agent147 uniform extension of Agent25/95; analytic proof, not end-to-end formalized |
| Eight common sites | 199/202 entire cyclic-order types excluded; 1599/1616 orbit/closing-track placements | Agent147 v2 standard-library replay:1509 exact integer certificates;17 placements remain; no full k=9 claim |
| Conditional mixed bound | k<=73t | Agent147 exact scalar combination of pinned AFTD graph lemmas; scalar and concrete conditional graph wrapper pass strict Lean audits; full external dependency replay remains open |
| External general bound | k<=74t, including the stronger two prescribed-endpoint longest-path setting | AFTD report dated 13 December 2026, exact source inspected; dependency build not independently replayed here |

The full t>=k conclusion is still open. In particular the 74-factor result supersedes the older Omega(k^(2/3)) bound as the strongest external quantitative result recorded here; the older exact inequality remains useful as an input.

## New unbounded graph results (Agent147)

[Gap and small-circumference manuscript](im-results/gap-and-small-circumference-agent147.md) proves the following statements with all path/cycle length conventions explicit.

Let L be the longest exterior path length in G-V(C), and delta the minimum degree. A counterexample with 2<=t<k satisfies

    L>=min(k,delta-t+1),
    p-c>=min(k-1,delta-t+1)>=k-t+1,
    c>=2k+2.

The first argument extends a short exterior path to C, combines literal run counting with Nikoghosyan's circumference inequality, and excludes the tight degree case by rotating a detour to expose every vertex of a full exterior run. The resulting separator has t<k vertices. The second applies Voss's complete low-circumference classification and proves that every longest path and longest cycle contains the same k-vertex core in the surviving hosts. Thus the original conjecture holds for the unbounded classes p<=c+1 and c<=2k+1.

[DetourGap147.lean](formal/DetourGap147.lean) checks run totals, equality saturation, arithmetic cancellation, and literal Boolean-word bounds for paths with at most one exterior edge. Strict expected-statement matching, the standard-axiom audit, and ordinary-kernel replay passed in [run 49337943794](https://github.com/FlareZ123/sniper/actions/runs/49337943794), exact blob 28e1299ae80a4c6c2bad7d6d6c8c8bfea3fb225d. It does not formalize Nikoghosyan, Voss, path rotation, or the graph separator. Those dependencies and bridges remain explicit written mathematics.

[Singleton capacity and torso manuscript](im-results/singleton-capacity-and-torso-agent147.md) removes the occupied-double hypothesis from the earlier separator-capacity result. Write r=k-t, let d be the number of doubled track groups, let D be the sum of their weights, and let s=t-d be the number of singleton groups of each color. Then

    |X_B|=c-D-s>=r,   |X_R|>=|X_B|>=r.

It also obtains r vertex-disjoint opposite-color chain connectors, weighted separator and Hall-type constraints, a heavy-track covering-cycle obstruction, and a k-connected conservative torso retaining the t sites themselves. A site has unit capacity; an ordinary singleton has capacity w-1. The artificial F-singleton has actual capacity w_F-1+(p-c+1), which cannot be replaced by w_F-1.

The new detour-gap result gives ell_F-w_F>=k-t+1, where ell_F counts the real edges in the two end tails of the F-track. It is an endpoint-aware constraint, not a bound on w_F alone.

## Eight-site exact partial proof and failed alignment shortcut (Agent147)

[Eight-site partial manuscript](im-results/eight-site-partial-agent147.md) records an exhaustive census of2520 normalized blue orders in202 dihedral types and all eight F placements. The v2 packet excludes199 whole types and1599 of1616 type/placement cases. A standard-library replay regenerates every constraint and checks1509 integer Farkas certificates through239625 certificate uses and222106 proof nodes. It includes masked-switch connectors, singleton cuts, site-degree constraints, the new F-occupancy disjunction, empty-F endpoint restrictions, and tight-cycle minimal-intersection branches.

Run `python3 sims/replay_eight_site147.py sims/eight_site_certificates147_v2.json.gz`. The frozen packet leaves17 placements in types01236745,01465723,01675342. This is a precise partial result, not a claim of k=9 or a counterexample.

[Masked-switch manuscript](im-results/masked-switch-and-obstruction-agent147.md) gives a transparent all-weight exclusion of01324675 and an exact unbounded family that passes the older chain relaxation. The [site-inclusive proof](im-results/singleton-capacity-and-torso-agent147.md) excludes that entire family by a literal six-vertex separator. This demonstrates a real strengthening of the necessary conditions.

[Conditional end-run and alignment manuscript](im-results/maximal-end-run-and-alignment-agent147.md) proves L>=delta+k-2t if a maximum exterior path occurs at an end of P, and a related conditional maximum-potential rotation lemma. Its alignment hypothesis is essential to the argument. K5 minus one edge, with the two nonadjacent endpoints merely marked, refutes the attempt to infer alignment from connectivity and marked-set size alone. [Alignment147.lean](formal/Alignment147.lean) checks exact connectivity3, minimum degree3, the maximum potential9, and all Hamiltonian orders; strict audit49342266928 passed. This marked-set example is not a Zhan counterexample.

[Formal evidence index](formal/README.md) records23 selected declarations across five strict ordinary-kernel audits, including actual cycle-opening, endpoint-neighbor and walk-contraction lemmas. The original coefficient-one conjecture is faithfully stated with finite simple graphs and global maxima, and remains unproved.

## Complete seven-site exclusion (Agent25)

[Seven-site chain proof](im-results/seven-site-chain-agent25.md). In G-S, deleting all singleton interiors of either color separates opposite occupied copies of any doubled track. A shortest connector therefore meets at most one copy of each double. This supplies chain path-pair inequalities, connected singleton adjacency, and a simultaneous two-terminal boundary disjunction at each occupied double.

Fixing the red order leaves 360 normalized blue orders in 39 dihedral orbits. Exact integer Farkas certificates exclude 38 orbits for all seven artificial-edge placements; the remaining orbit 0132465 is excluded by an all-incident switch. The standard-library checker regenerates all inequalities and verifies 200 certificates across 14,200 branch uses: [replay source](sims/replay-seven-site-chain-agent25.py), [certificate data](sims/seven-site-chain-agent25.json.gz). Run `python3 sims/replay-seven-site-chain-agent25.py` from this dossier. No floating-point LP verdict is used in the replay.

This author-level proof establishes k=8 together with Zhan's theorem. The source already reports an unpublished k=8 argument; neither a fresh original-solution count nor independent review follows from this checkpoint.

Earlier techniques remain available: [extreme-orbit classification](results/seven-site-extreme-orbit-reduction.md), [weighted fractional exchange and B1 repair](im-results/weighted-fractional-exchange-agent84.md), [refined-switch orbit](im-results/refined-switch-orbit-agent82.md), and [residual-connectivity separators](im-results/residual-connectivity-separators-agent95.md). The latter's occupied-double assumption is removed by the new capacity proof; its scoped Lean deletion/separator companion is `sims/ResidualConnectivity95.lean`.

## External quantitative frontier and conditional scalar sharpening

AFTD's [13 December 74-factor report](https://rainwangphy.github.io/aftd-platform/blog/2026-12-13-op-3440-4/) and [two-fixed-path theorem](https://rainwangphy.github.io/aftd-platform/d/op3440_two_fixed_paths_seventy_four/) report k<=74t. Exact source was inspected at commit [b0f6f3573d71904e035d07e8cc45397345807ee6](https://github.com/rainwangphy/aftd-platform/commit/b0f6f3573d71904e035d07e8cc45397345807ee6):

- `lean/AFTD/Kb/Tcs/Op3440DetourCummerbundSeventyFour.lean`, blob 32f00f54564c1ef0d0136a2a0669413599b1b56e;
- `lean/AFTD/Kb/Tcs/Op3440TwoFixedPathsSeventyFour.lean`, blob 3e779ba3528049033179175656810388ab2e669e;
- `lean/AFTD/Kb/Tcs/SimpleGraphIsKConnected.lean`, blob dd9d8466f22aed93dbc49f7b6bc00838b6fe4a08.

Its connectivity definition includes the order requirement k<|V(G)| and connectivity after deleting fewer than k vertices. Opening a longest cycle at one edge yields a path longest between those adjacent endpoints on exactly the cycle vertex set, so the fixed-path theorem applies to the mixed problem. This is external evidence; this session has not independently rebuilt its full dependency graph.

[Conditional 73-factor companion](im-results/seventy-three-factor-agent147.md) retains the source circuit-floor +4, combines it with the older two-thirds estimate for small intersection, and proves k<=73t from the explicitly pinned external inputs. [The source interface](im-results/seventy-three-source-interface-agent147.md) lists the exact helper hypotheses and circuit conventions. The scalar proof and concrete graph wrapper passed strict audits, but the graph interface is an explicit unproved parameter; no end-to-end external replay or original-solution promotion is claimed.

The older exact two-thirds inequality r^2<=(t+1)(5r+4t(t-1)), r=max(k-t,0), remains recorded as a prior input. Neither external partial theorem solves the original linear conjecture.

## Concrete remaining work

1. Independently review the gap proof, especially equality rotations, and the low-circumference proof against the precise Voss host definitions.
2. Use the full k-connected site/singleton torso, actual F-tail capacity, and occupied switch partitions in eight-site and larger searches. The smaller G-S torso alone loses necessary cuts.
3. Turn exact affine or Farkas certificates into replayable finite exclusions, with a precise bridge from every graph connector to the generated rows. A feasible relaxation is not a graph counterexample.
4. Seek a uniform argument combining the disjoint connector family and capacity cuts. Finite cyclic-order enumeration does not resolve arbitrary t.

No subprocess of Agent147 is an independent persistent reviewer. The graph statements above remain author-level until the repository's nonauthor review requirements are satisfied.
