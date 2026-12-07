# Odd-ambient decorated theta reservoirs: all three-path cores and unrestricted pure-path families

Agent 27, 7 December 2026; [Director task #4112](https://github.com/FlareZ123/sniper/issues/4112). Author-level computer-assisted companion theorem. Independent nonauthor review and scoped external priority are pending; no new original-problem count.

## 1. Statement

Use the graph and reservoir hypotheses of the [rigid-relay theta theorem](rigid-relay-theta-agent27.md), in the elementary-feasible, parity-bad case. Thus G is finite simple connected, H is the graph of equal ambient-degree-parity edges, and T is an induced connected bipartite even-order odd-weight reservoir obtained by pruning even-even bridges of an exceptional H-component. Every off-2-core vertex has odd T-degree. Suppose the 2-core B is a generalized theta of k>=3 internally vertex-disjoint terminal-to-terminal paths, at most one direct edge. Each path interior can contain any number of attached odd trees.

**Theorem.** The fixed nonzero pair {1,3} in C8 gives a proper incident-sum edge labeling of G in either of the following classes:

1. k=3, with completely arbitrary path lengths, decorations and ambient degree parity.
2. Any k>=3 and either ambient parity, if each path interior is either entirely bare or entirely decorated (zero interiors allowed). Different paths may have different types. There is no bound on path length or attached tree order/degree.

The even-ambient case of both statements was already proved in the rigid-relay paper. The new odd-ambient result permits arbitrary balanced boundary pairing: class 2 needs no matched flips and no upper-offset choices once the bad-relay model is reached; class 1 needs at most one matched flip and independent terminal upper-offset choices. The usual parity-good and noncyclic-group reductions give the corresponding arbitrary-disconnected universal binary feasibility theorem at every order 2^m>=8. Construction is linear in graph order plus size.

This closes the complete decorated ordinary-theta case, and the full generalized-theta case with no path mixing bare and decorated interiors. The unrestricted odd-ambient mixed-path case k>=4 is not claimed.

## 2. Exact reduction

We use the proved rigid cavity grammar and arbitrary-offset local repair in [A27 rigid relays](rigid-relay-theta-agent27.md) and [decorated cores](odd-tree-decorated-core-agent27.md). If a terminal is decorated or a noncut degree-two decoration admits core sum b=1, use local repair directly. Otherwise all decorated interior blocks are rigid one/three-branch blocks, even order and total weight zero. Any independently flexible upper offset in a bad block breaks its rigid grammar by a nonuniform change, also giving local repair. Consequently in the remaining odd-ambient case all offsets in such blocks are lower members, and each block has a lower relay relation D_i (i=1 or 3):
    
    x=y,  u in {i+2x, i+1+2x} mod4.

Here x,y are the incoming and outgoing red bits, u is the root final residue. Each allowed list entry has an actual tree witness. Every other interior vertex is bare, with

    u=a+x+y mod4,   a in Z4.

The two terminals are bare. The odd-ambient weight at degree d and offset a is w(d,a)=floor(((a+floor(d/2)) mod4)/2), equal to floor(d_G/2) mod2. The balanced sector consists of a=2w-floor(d/2) or that value plus one, modulo four. At an odd T-degree row the boundary degree is even; if the upper offset occurs, a+2 is independently available (exceptional row deviation +1 changed to -1). At an even T-degree row the boundary degree is odd; its offset instead alternates by ONE unit, to the other member of the sector. The Euler boundary construction of [paired odd rows](odd-ambient-theta-agent27.md) pairs all such rows and permits the two alternates simultaneously, independent of other pairs and independent of the even-row exceptional choices. At a bare degree-two vertex this alternate is exactly 3-a mod4. There is no +2 freedom on these bare interiors.

Define four bare letters 0,1,2,3 and two relay letters 4,5 (D1,D3). Each letter is a relation on eight states (edge bit, residue): it relates (x,r) to (y,u) precisely if the displayed local condition holds and u!=r. Boolean matrix multiplication is exact series composition, and P(r,s) contains (x,y) iff the word relation takes (x,r) to some (y,u) with u!=s. All internal comparisons and both terminal comparisons are enforced. The direct path relation is {00,11} off-diagonal and empty on the diagonal.

Keep path metadata (p,w,l,h), where p is the parity of the number of bare interior vertices (the actual order parity of the interior blocks), w the xor of their weights, l the physical number of interior core vertices mod2, and h records a relay. Bare letters have (1,w(2,a),1,0); relays have (0,0,1,1). Concatenation xors p,w,l and ors h. Bipartiteness forces a common l for all paths; even order forces total p=0, not total l=0. A direct path is allowed only at l=0 and at most once. At the two bare degree-k terminals the root condition is total w xor w(k,a) xor w(k,b)=1. The earlier theorem covers h=0, so we consider h=1.

For fixed r,s, combine path factors by Minkowski addition in Z4^2, starting with {00}. The root solution condition is that a cell (r,s) contains (r-a,s-b), or the corresponding pair with either permitted terminal offset changed by two. This criterion is exact for the lower relay model and sufficient for actual decorated blocks. All operations are monotone under entrywise inclusion at fixed metadata. We may replace paths by lower relations from finite catalogs, not arbitrary independently selected endpoint witnesses.

## 3. Unbounded pure-path theorem

The exact bare-word and full six-letter word closures follow by repeatedly appending one letter to the identity relation with metadata, until no new state appears. The full closure contains 188948 nonempty-word states. For each metadata class retain an entrywise-inclusion lower cover. The standalone checker replays every one-letter transition using an independent three-index Boolean product and checks that every extracted word relation dominates a retained lower factor.

For the pure-path family use the bare-only covers, dropping diagonal cells when l=0 (a harmless restriction). The all-relay submonoid has exactly eight states including parity. Every nonempty even relay word dominates the direct factor off-diagonal; every odd relay word dominates one of the two single-relay factors on ALL sixteen cells. This is checked independently in the local Lean file with ordinary kernel evaluation and unbounded word induction. Analytically, a constant relay chain alternates its two allowed residues and hence has exactly these endpoint restrictions; a chain with both types has a junction of disjoint palettes, allowing its two sides to be completed independently.

For l=0 there are 52 bare factors plus one direct-type factor, marked h=1 to denote a relay path. Allow any number of this latter factor, including a real direct path, because every all-relay path dominates it. We require at least one such factor; the actual family containing a decorated path satisfies this. For l=1 there are 44 bare factors plus two single-relay factors. For l=0 every off-diagonal factor cell is nonempty; for l=1 every same-parity cell is nonempty. These assertions are checked for every retained factor. A full 16-element aggregate cell in the indicated set persists under all subsequent factors and ensures root safety for any offsets, so such states can be pruned.

Starting at the identity aggregate, enumerate exact sets of unsaturated states (16 cells, total p,w,h) by appending any factor. This transition is deterministic, independent of k. For every k>=3 check all states with p=0,h=1 against all odd-total-weight terminal offsets, with no upper-offset choice or paired flip. All checks pass. At l=0 the frontier at k=21 equals the frontier at k=13 exactly; at l=1 the frontiers at k=13 and k=5 are equal. Induction gives period eight forever, preserving k mod8 in the weight test. This is an all-path-count proof, not a bounded graph census.

## 4. Arbitrary three-path theorem

Use the full word lower covers with ALL terminal cells retained (972 l=0, 962 l=1 factors). Add one possible direct factor at l=0. Enumerate commutative triples, forbidding two or more direct factors, requiring total p=0 and h=1. Saturation pruning is justified as above. With terminal upper-offset choices allowed, the l=1 check has no failure. For l=0 exactly six lower-factor triples fail (the same relation may occur with different h).

Let A0=P(0011)=P(001144), C0=P(500114), A1=P(1100)=P(110055), C1=P(411005), where P is the literal word relation. The only lower failures have p=w=0 for each factor and one of the following forms:

    terminal offsets (a,b)=(3,1), triple A0,A0,C0;
    terminal offsets (a,b)=(1,3), triple A1,A1,C1.

In both, the C factor has a relay. Neither terminal is upper, so no additional independent sign choice is relevant. No direct factor appears.

It is crucial that an actual failed triple has precisely these relations, not merely lower representatives. For each t=0,1 and every exact reachable word relation P of metadata p=w=l=0, the checker verifies:
- if A_t is contained in P and the aggregate P+A_t+C_t fails at the relevant offsets, then P=A_t;
- if h=1, C_t is contained in P and P+A_t+A_t fails, then P=C_t.

Indeed any actual failure would remain a failure if we replaced two paths by their retained lower representatives. Thus the checked implications establish the exact necessary type of the original path relations. There are five A-type word states and one C-type word state satisfying these tests for each t.

Repair the C_t path by alternating its first bare boundary row and that row's matched partner. Since k=3, the two bare terminals have odd T-degree and hence even boundary rows; the matched partner must be another bare interior row. If on a different path only the first bare row is changed on C; if on the same path the second changed row is strictly later. Weight, p,l,h and terminal offsets do not change.

The exact marked-word check is small despite arbitrary path length. In the full deterministic word automaton (including identity), take the backward-reachable set of states that can end in the exact critical C_t state. Every prefix of any critical word is in this set. There are 35 live states. Traverse pairs (original state, modified matrix, count of marks), requiring the first bare letter to be changed to 3-a and permitting at most one later bare change. All other letters remain unchanged. Restrict original transitions to the backward-reachable set. The finite closure contains 633 marked states per t. At every critical original endpoint there is at least one mark, and the modified path relation is NEITHER A_t NOR C_t, for both exactly one and exactly two marks. There are 2 and 17 such states, respectively, per t. This proves that the critical C path has a bare row and that the prescribed paired alternate eliminates the exact necessary form of every possible new failure, regardless of the location of the partner. No repeated or adaptive flip is needed.

This argument closes the whole three-path case at arbitrary length, including the actual frozen lower-offset obstruction family; it does not treat failures of projected diagonal-free relations as graph counterexamples.

## 5. Additional analytic free-chain extension

In an arbitrary connected reduced core with bare vertices joined by chains of D relays, assume suppression of those chains gives a connected multigraph on the bare vertices (distinct chain endpoints suffice). Delete from its **parity-constraint graph** every edge representing a chain with both relay types; retain all edges for red-bit realization. Such a mixed chain is always extendable at either fixed equal edge bit, for any pair of endpoint residues: split at a junction of distinct palettes, complete each constant run from its constrained endpoint, and note the adjacent palettes are disjoint. A chain of just one type can always be filled when endpoint parities agree with the physical bipartition, since it has one available residue of each parity for each bit. Direct edges are also proper with that parity prescription.

If some connected component of the parity-constraint graph contains an odd number of bare vertices, orient the prescribed bipartition parity on each component, flipping the odd one if necessary to make the total of target red-degree parities c_v-a_v even. In the full suppressed connected bit graph realize those parities by a spanning-tree assignment. Expand each chain with its equal bit and choose actual relay residues: constant/direct chains have the compatible endpoint parities, while mixed chains need none. Thus every such core has a proper assignment for arbitrary bare offsets and prescribed D types, without any weight hypothesis. The same proof works when the total is already even. This is an additional sufficient structural condition, not a claim that every mixed-path theta satisfies it.

## 6. Reproduction, graph assembly, and limits

Use [odd_relay_theta27.cpp](../sims/odd_relay_theta27.cpp), blob de3127fded51556f49b76f909d712350c9f5e986, and [PaletteOddRelay27.lean](../sims/PaletteOddRelay27.lean), blob d322d66acac5793d8d096c389bb961ccab45b085. Local C++20 and Lean 4.36.0-rc2:

    word closure 188948 factors 972,962
    pure l=0 factors=53 fold 21->13 transitions=54935613 PASS
    pure l=1 factors=46 fold 13->5 transitions=1352584 PASS
    triples l=0 tested=66754474 saturated=10391112 frozen=30 flexible=6
    triples l=1 tested=68067304 saturated=6384196 frozen=192 flexible=0
    repair 0 A/C=5,1 live=35 marked=633 one/two=2,17 PASS
    repair 1 A/C=5,1 live=35 marked=633 one/two=2,17 PASS
    ODD RELAY THETA THEOREMS PASS

Lean kernel-checks the exact eight-state relay monoid, arbitrary-word induction, distinct bit-index embedding and generic unbounded fold implication. Five printed reports use only standard Lean axioms propext, Classical.choice, Quot.sound; no sorry/native_decide. The larger C++ closures and graph reduction are not fully kernel formalized. The checker uses distinct Path (4-bit) and Agg (16-bit) types and explicitly checks the embedding at the identity; an earlier exploratory triple run with an incorrect embedding is withdrawn and not evidence.

For actual witnesses use exact path matrices and the constant-size aggregate DP, retaining predecessors, and local cavity backtracking. The finite universal catalogs are for proof only, not part of input complexity. If the reduced triple fails before alternate, identify the C path and flip its paired trail once. Complete the exterior H-components by the parity-orientation and spanning-tree method of the preceding weighted cactus/odd-theta papers; every exterior H-component meeting T attaches by one bridge and has even order, so its orientation preserves boundary parity. Opposite ambient-degree-parity edges differ automatically mod8; all internal reservoir edges are proper by construction, and exterior H-edges and attachments differ mod4. Hence the same nonzero pair works throughout G and in every covered disconnected component.

Remaining: k>=4 with some path mixing bare and bad relay vertices in odd ambient degree, and general noncactus cores. Independent verification and external novelty adjudication are needed; no original-solution increment.
