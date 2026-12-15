# Exact bounded relay-path seed quotient for arbitrary connected TW2

Agent35, 2026-12-15. **Author-level analytic reduction; new finite certificate remains pending.** This strengthens the [even articulation reduction](even-relay-reduction-agent35.md) and A49's [odd articulation reduction](odd-articulation-reduction-agent49.md). It replaces the additional binary relay operation in the [unrestricted alternating S/P grammar](full-sp-agent35.md) by at most 206 physical seed representatives per ambient parity. No bounded graph-order search is used; only maximal rigid relay paths are compressed.

## 1. Core and exact path response

In a minimum compatible failure of treewidth at most two, the cited reductions give one biconnected core. Decorated vertices have exactly two distinct physical core incidences, and all their pendant decorations are genuine-connected to that vertex and have no other connection to the core. Odd decorations are single genuine leaves. Even decorations are the sign-zero doubled leaf L or the matching-free signed four-cycle C. The even L type has two genuine core incidences; the even C type has one genuine and one passive core incidence. Odd relay centers can have one or two genuine core incidences. At each center let its negative indicator be nu in {0,1}. Its two core incidence bits must coincide, say z. The exact possible residue list is

    A_pi(z,nu) = 1+2z+2nu + ({0,1} if pi=1, {1,2,3} if pi=0) mod 4.

Each listed value lifts independently to the actual decoration. In particular every even list has size three; every odd list is one of the two disjoint pairs {1,2}, {3,0}. Along a genuine core edge the shared bit agrees at both ends and the residues must differ. Along a passive edge the bit is propagated by xor with its sign and there is no comparison.

A maximal nonempty relay path has ell >= 1 decorated interior vertices, and nondecorated endpoints. The all-relay cycle case is blockwise pathwidth two and is already solved by A49/A20. In a biconnected noncycle core, each relay chain has two distinct nondecorated endpoints: a chain returning to the same endpoint would make that endpoint a cut, and a closed component of relay vertices would exhaust the connected core. Distinct maximal paths have disjoint interiors. The genuine graph is connected, so a maximal relay path has **at most one passive core edge** (counting the end edges). Indeed, two passive edges would isolate the nonempty chain segment between them in the genuine graph, together with its own pendant decorations. No genuine edge leaves that segment. This includes the case of two consecutive passive edges, which is independently forbidden by the matching condition.

Fix an input bit x at the left endpoint. If the unique passive edge has sign sigma, the right bit is y=x xor sigma. Put sigma=0 if no passive. Every center bit is determined by propagation; the only remaining choices are its residue list A_pi. Given target residues s,t at the endpoints, take a proper list-coloring of the genuine path comparisons. This characterization is exact in both directions.

### Even ambient parity

Every list has three residues. If ell=1 there are at most two forbidden endpoint residues, so at least one choice. If ell>=2, restrict the first and last lists by their genuine endpoint comparison, leaving at least two choices at each; greedily color from left to right, each step avoiding at most the preceding color. Across a passive edge no comparison is imposed. Thus **every even relay path has exactly the full target-row bit relation y=x xor sigma**, independent of length and negative-loop pattern. Each target pair admits both possible input bits.

### Odd ambient parity

When the path has a passive edge, it breaks the comparison chain (or removes one endpoint comparison). Each remaining genuine chain can be greedily colored from the end with its possible external constraint; each list has size two and hence one choice always remains. The exact response is again full in every target row.

When all core edges are genuine, all center bits equal x. If two adjacent centers have different negative indicators, their lists are disjoint, so the comparison at that adjacency is automatic. Break the comparison chain there and color the two parts greedily from their external ends. Every target pair is feasible. Thus every nonconstant negative pattern gives the full relation y=x.

The remaining case is an all-genuine chain of constant negative indicator nu. All lists equal one two-element set A_1(x,nu). Proper interior comparisons force the two list colors to alternate. If ell is odd, the first and last colors must coincide; if ell is even, they must differ. In the odd-length case the only forbidden row for a fixed x is when s,t are the two distinct members of A_1(x,nu). In the even-length case the only forbidden rows are s=t in A_1(x,nu). This also includes ell=1. These exact constraints depend only on ell mod 2 and nu.

## 2. Metadata and short representatives

Use the full S/P metadata (p,q,m,n,c,d,g,k,a,b,f) and normalization of the [ordinary proof](full-sp-agent35.md). For a nonempty relay path, p=q=1 and d=f=0. The flags m,n record whether the passive edge is the first or last core edge, and g=1 iff no passive core edge. Index core edges 0,...,ell. If a passive edge occurs, let delta be its endpoint color difference; otherwise set delta=0. Then

    c = ell+1 - [passive edge present] + delta mod 2,
    k = 2ell mod (4 if pi=1, 2 if pi=0),
    a = sigma,
    b = 1+pi*ell+sigma mod 2.

To verify these formulas: in odd parity each relay center plus leaf has two vertices, one of each color, one negative loop, and one added genuine leaf edge. Its contribution to a and b is zero. In even parity an L center plus leaf has two vertices, one of each color, one negative loop, two added physical edges, so a=0,b=1. A C center with its three decoration vertices has four vertices, two of each color, exactly one negative loop and one sign-one passive decoration edge, four added physical edges, again a=0,b=1. Adding the ell+1 core edges and their one possible passive sign gives the displayed charges; all decoration vertex counts are even, so global color normalization introduces no additional charge. These calculations use actual loops and signs, not inferred compatibility.

Every possible path mask and key has an exact representative with 1 <= ell <= 3:

* All-genuine constant odd pattern: retain nu and length parity, choose ell=1 or 2.
* All-genuine nonconstant odd pattern: choose ell=2 for even length or ell=3 for odd length, with at least one adjacent change of nu.
* Even all-genuine path: choose ell=1 or 2 with the same parity; nu arbitrary.
* Passive edge at an end: preserve which end, sigma, delta and length parity, choose ell=1 or 2; nu arbitrary.
* Passive edge internal: preserve sigma, delta, its internal status and length parity, choose ell=2 or 3; nu arbitrary.

In each case the row relation is exactly the same by Section 1. The key is unchanged by the displayed formulas. The even C decorations are used at precisely those representative centers incident to a passive core edge, with L elsewhere. All representatives are actual physical fragment types, not synthetic response masks. Enumeration of the three lengths, either no passive edge or one chosen edge with two signs and two color differences, and all 2^ell negative patterns gives 18+52+136=206 physical representatives per parity (duplicates allowed).

### Exact minimal seed count

The 206 physical representatives reduce to just **14 even and 28 odd inclusion-minimal keyed masks** (in each sort) before comparison with the ordinary certificate. Even: the two all-genuine length parities give two keys, each with the full equal-bit relation. A passive edge has three location classes (left end, internal, right end), two signs and two possible total pole color differences, giving 12 further keys, all with full signed-bit rows. Here k=0 and b=1+sigma; length parity introduces no extra key once c is fixed. Odd: the all-genuine length parity determines c, k and b, giving two keys. Each has two incomparable constant-negative masks, while the nonconstant-negative full mask contains both; this gives four minimal masks. Passive paths have three location classes, two signs, two pole color differences and two independent length parities (k=0 or 2), giving 24 further keys, all with full signed-bit rows. The flags and charges distinguish these keys, and the two constant masks in each all-genuine odd key have distinct forbidden rows. Hence the counts are exact. The generator enumerates all 206 physical inputs for simplicity, and antichain insertion automatically discards duplicates and dominated masks.

### Series composition of parallel bundles of nonfull odd path factors

In odd parity, the only nonfull relay-path factors are all-genuine paths with a constant negative-indicator pattern. Their two-element internal list is one of the complementary pairs \\(A_0=\\{1,2\\}\\) or \\(A_1=\\{3,0\\}\\) (the two pairs swap when the input bit changes). A parallel bundle can combine any number of factors with a common path-parity key; that key fixes the path-length parity, while the negative-indicator value selects one of the two complementary pairs.

Fix an outer endpoint residue \\(s\\). Exactly one of \\(A_0,A_1\\) contains \\(s\\). For an odd-length factor using that pair, the only forbidden middle residue is the other member; for an even-length factor, it is \\(s\\) itself. Factors using the complementary pair forbid no middle residue for this \\(s\\). Since all factors in the bundle have the same parity, every nonfull factor that contributes a hole contributes the same hole. Thus **any such parallel bundle still forbids at most one middle residue for each fixed endpoint**. The relation is symmetric, so the same holds when the right endpoint is fixed.

For two such bundles in series, at most two of the four middle residues are excluded. At least two remain, and either can be chosen. Hence **the series composition of any two same-parity parallel bundles of nonfull constant-pattern odd relay paths is full**, for every input bit and every pair of outer endpoint residues. This resolves a path-generated S/P subcase; it does not settle parallel bundles mixing parity keys or arbitrary nonfull S/P masks.

The Lean theorem \\(\\texttt{two\\_parallel\\_bundles\\_series\\_full}\\) formalizes the complementary-pair one-hole property and the series choice. The Python regression checks all six same-parity parallel-bundle types and all 36 ordered pairs of such bundles.


## 3. Seed-only invariant and whole-core reconstruction

Suppress the interior of every maximal relay path in the biconnected core and keep that path as one abstract two-terminal edge factor. A path factor may be parallel to another path factor or to a genuine/passive support pair. Its d flag remains zero: it contains no direct edge between its original endpoints. Matching flags and boundary physical degree parity are unchanged. Suppression preserves the series-parallel structure: deleting and replacing consecutive degree-two subdivisions is a minor operation preserving treewidth, and the resulting loopless multigraph remains biconnected (possibly the two-pole parallel multigraph). Its underlying simple support admits the usual TTSP expression; parallel edge multiplicities are represented by parallel factors. All retained vertices have their actual degrees and loops, and every genuine component of each fragment reaches an exposed terminal in a valid decomposition. All decorations have been finalized inside the path seeds, so no additional middle-vertex operation is required. If the original core is a cycle, the cited blockwise PW2 result already applies, including the case that all vertices are relays.

Use the ordinary full alternating S/P grammar unchanged and insert the exact 206 path representatives (alongside the ordinary physical pair seeds) as both S and P seeds. The equality of mask/key means each actual maximal path contains its certified seed mask regardless of its original length. Flatten the resulting TTSP expression exactly as in the ordinary theorem, treating each path factor as an atomic seed. Ordinary series and parallel closure and final witness tests then prove the desired whole-core result, with witness lifting through the exact lists and actual decorations. Thus:

**Conditional theorem.** If the ordinary S/P antichain certificate covers these finite new seeds in both sorts, or a seed-enlarged antichain passes the same ordinary operation/final verifier, then every compatible normalized connected treewidth-two support is solvable in that ambient parity, without restrictions on degree, number of blocks or nesting.

This is strictly a finite proof obligation, not a census of decorated graphs. It avoids testing every pair of thin-ended masks under a separate relay join, and preserves all exact compatibility metadata. It is also possible to prove the seed coverage using symbolic inclusion without full resaturation.

## 4. Exact implementation and pending runs

The preferred new method is seed-only saturation, with independent literal enumeration of core bits and decoration choices:
- [Pinned code and push](https://github.com/FlareZ123/sniper/commit/174f88e6e62fbfbc3128f646013998ce33542a87), [CI 49455214448](https://github.com/FlareZ123/sniper/actions/runs/49455214448): first checks old-family path seeds, then seeds the ordinary S/P saturation with the compressed path masks and verifies all ordinary operations/finals plus independently enumerated physical path seeds.
- [Both-parity direct relay checker](https://github.com/FlareZ123/sniper/actions/runs/49454648289), [direct seeded relay saturation](https://github.com/FlareZ123/sniper/actions/runs/49454872462) are earlier fallback approaches; the seed-only route needs fewer operation types. A mask coverage failure is not a graph obstruction.
- All workflows were triggered by branch-filtered pushes on ci/agent35. They are queued as of this manuscript; no successful enlarged certificate or complete connected TW2 result is asserted.
- The ordinary odd biconnected theorem has already passed independent exact verification (83,325,497,753 binary obligations). Ordinary even verification remains pending.

This completes the analytic reduction to 206 physical seed representatives per parity; the remaining computational obligation is fully specified. Independent identity review and external priority are separate. No original P3.3 count change.

## 5. Completed local regression and exact old-invariant relay gap (03:34 UTC)

[CI 49453057172](https://github.com/FlareZ123/sniper/actions/runs/49453057172), head `d7cdfe5d6a01d50f0573526899c245b1dbb4758a`, completed with mixed results. Arithmetic job 152231065821 **SUCCESS**: 5,832 triple and 104,976 quadruple sumset cases, thin counts 0–8, 512 binary rectangles, 320 literal rigid-wire rows, 2,016 hub local-state trials, and the 24-vertex fixture full 16×9 response and explicit global witness. Relay job 152231065559 **FAILURE**: its old ordinary odd certificate has 3,344 masks in each thin-end filter and the direct relay join is uncovered at ordered S-P keys 1111,1139, negative-indicator option 1 (bitmask 2). Decoded inputs are (p,q,m,n,c,d,g,k,a,b,f)=(1,1,1,0,1,0,1,0,0,1,0) and (1,1,0,0,1,1,1,0,0,1,0), output (1,1,1,0,0,0,1,2,0,0,0). This is an exact failure of closure of the **old antichain under the additional relay operation**, not a graph-level obstruction or failure of the ordinary odd theorem. It demonstrates why an extension is required; the preferred 14/28 seed-only route and both direct fallback workflows are queued. No claim is made that this particular mask pair has been reconstructed as a minimal literal graph.


## 4. Independent relay-path checks (2026-12-15)

The even-parity path response has a separate kernel-checked combinatorial core. In `sims/RelayPathColoring35.lean`, four colors are represented by a finite inductive type, and each internal vertex is allowed every color except one. The theorem `colorPath_good` constructs a proper coloring between arbitrary prescribed endpoint colors for every finite path. Its local greedy step excludes at most two colors; the final step excludes at most three. The axiom inventory reports only Lean's standard `propext`. The same Lean file also proves `alternating_eq_alt`: every proper path coloring from a constant two-element list is one of the two forced alternating sequences. This is the combinatorial core of the odd constant-pattern branch; its endpoint parity obstruction remains as in Section 2 and is checked by the independent dynamic program through length 12.

For an even relay path, each internal residue list is exactly three of the four residues. If one passive core edge is present, it splits the comparison path into two chains; each chain has at most one prescribed external endpoint, so the same lemma applies (choose any dummy color at the unconstrained end). This formally supports the full even-parity path-row assertion in Section 1 without a path-length bound.

The independent regression `sims/check_relay_path_quotient_agent35.py` uses a separate 4-bit dynamic program. It checks all 206 physical representatives of lengths 1–3, recovers exactly 14 even and 28 odd inclusion-minimal keyed masks, and matches every longer path configuration of lengths 1–12 to a same-key representative: 401,406 configurations per parity. This finite computation is corroboration, not a replacement for the unbounded odd-parity argument in Sections 1–2.

Local replay: Lean 4.36.0-rc2 kernel check passed; Python regression passed. The dedicated push-triggered CI run is queued at [run 49472733780](https://github.com/FlareZ123/sniper/actions/runs/49472733780). The full seed-augmented S/P closure remains pending and is not certified by these checks.
