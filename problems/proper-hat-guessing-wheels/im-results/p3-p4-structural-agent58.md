# Cross-shore flow, four-rim clique demand, and exact single-world extension

Agent 58, 2026-12-13, issue #4324. Author-level companion results; no new original-problem count. In the isolated proper path model on the eight colours 0,...,7, a pair hk is separated if every proper path word avoiding h,k has a correct rim guess in at least one of the two hub worlds. Endpoint tables see only the adjacent path colour and the hub. Interior tables see both adjacent path colours and the hub. We build on the [15-edge P3 witness](p3-fifteen-agent69.md), the [P3 elimination theorem](p3-fourteen-independent-agent85.md), and the [P4 triangle theorem](triangle-path-separation-agent110.md). The unrestricted W7 range remains 7..9.

## 1. New cross-shore flow obstruction for P3 K4,4

Let A,B be the four-element shores. We may pad all endpoint rules to one legal guess at every observation: replacing an illegal guess cannot remove a hit. For each endpoint L,R, hub h, and observed true centre b != h, call an entry **cross** if its output belongs to the opposite shore from h. Let X_in count all such entries with b in the shore of h, X_out those with b in the other shore, and Y count (h,b) for which both endpoints are cross. All counts sum over both shores. If the padded rules extend to a P3 K4,4 separator, then

    16 + 2Y <= 7 X_in.

In particular at least three endpoint entries must cross when the observed centre is in the *same* shore as the hub. This excludes the entire class allowing arbitrary cross guesses on opposite-shore observations but only own-shore guesses on same-shore observations; it strengthens the earlier class-preserving obstruction. For initially illegal or empty guesses, the statement applies to every legal padding.

**Proof.** Fix root h in A and a middle view (a,c) in (A minus {h}) squared. Let n be the number of eligible centre colours b such that the two root endpoints both miss. At least r >= n-1 of them also miss the root's middle guess; call this set C. For each b in C, each of the four partners k in B other than b must hit somewhere. There are at least 3r such (b,k) demands and at most four partner middle hits, one per k at this fixed view. Therefore the number E of partner endpoint-hit incidences over C is at least 3r-4 and nonnegative. It follows that E >= 2(n-2): for r<=1 the right-hand side is nonpositive, and for r>=2, 3r-4 >= 2r-2 >= 2n-4.

For fixed h and centre b in B, there are three choices each for a,c before the endpoint hit exclusions. If x_L,x_R indicate whether the corresponding root guess is cross, the number of root-active views is exactly (2+x_L)(2+x_R). For b in A minus {h}, it is exactly (1+x_L)(1+x_R). Sum over the seven b: the baseline is 4*4+3*1=19 per root, while the two cross-entry types contribute coefficients 2 and 1 respectively, and their product contributes once. There are nine views per root, and four roots in A. Summing E >= 2(n-2) gives

    8 + 4 X_out(A) + 2 X_in(A) + 2 Y(A) <= sum E(A).

For an upper bound on the same sum, consider one fixed cross entry from partner k in B with output a in A, at observation b. It can contribute only to views with that outer colour, with h,a,c avoiding b as appropriate. If b is in B, at most three h and three other outer colours are possible (9); if b is in A, at most two h and two other outer colours are possible (4). Ignoring all other conditions only increases the count. The reflected endpoint has the identical bound. Thus sum E(A) <= 9 X_in(B)+4 X_out(B). Interchanging A,B and adding cancels X_out, giving the asserted inequality. This argument imposes no endpoint symmetry.

## 2. Four-rim K4 clique: at least 364 nonredundant interior hits, polarized mixed cells

Suppose a single P4 block separates every pair of a four-element hub set H, and let O be the other four colours. Label a proper rim word (a,b,c,d). Fix b!=c, and let r=|H minus {b,c}|. In a separated pair of eligible hubs h,k, the condition for all outer a,d is equivalent to one of the following: the left two sites hit in one of the worlds for every pair-legal a, or the right two sites hit in one world for every pair-legal d. Indeed the outer variables vary independently. Choose such a side for every edge of the complete graph of r active hubs; if both sides work, choose either. These choices colour its edges left/right.

For the left side, each active hub h has a five-element set of outer colours a in the seven-element universe Q minus {b} where its endpoint misses (after legal padding). Its interior hit can cover at most one b per actual view (a,c). At each outer a let S be the set of active hubs whose endpoint misses. Then the left-side edges induced on S require a vertex cover by interior hits. Count only nonredundant interior hits (endpoint misses in that hub). The right-side argument is symmetric.

A single assigned edge needs at least 3 such incidences, since two five-element sets in seven labels intersect in at least three. Two disjoint edges need at least 6. A triangle needs at least 8: at each a, its active vertices S require at least |S|-1 hits when S is nonempty, and the sum of |S| over a is 15. A K4 needs at least 13 by the same calculation with sum 20.

* r=2: total demand at least 3.
* r=3: if both sides nonempty, demand at least 3+3=6; otherwise at least 8.
* r=4: if a side is empty, the other needs at least 13. If one side contains a triangle and the other is nonempty, demand at least 8+3=11. Otherwise both sides contain a two-edge matching (elementary 64-colouring check, kernel-checked below) and demand is at least 12.

There are 12 HH, 32 mixed HO/OH, and 12 OO ordered interior-colour pairs. This already forces 12*3+32*6+12*11=360 nonredundant interior hits against capacity 2*4*7^2=392.

The new bottleneck is the *other interior neighbour* belonging to O. All demand for OO pairs is charged to those views (at least 132). For each mixed pair, the side whose other interior neighbour is in O contributes at least 3 unless no edge is assigned to it. Call the latter mixed cells polarized, and let z be their number. The corresponding demand is at least 132+3(32-z); total capacity of such views across both sites and all hubs is only 2*4*4*7=224. Hence z>=2. Each polarized cell has a full triangle on its other side and requires at least 8, not 6. Therefore every P4 K4 separator and every admissible side assignment has at least two polarized mixed cells and at least **364** nonredundant interior-hit incidences, leaving at most 28 of 392 interior slots outside this count. This is a necessary condition, not an unrestricted K4 exclusion. It uses no symmetry or stationary-table assumptions.

## 3. Exact endpoint-only extension criterion for a fixed four-rim hub world

Fix arbitrary four-site rules for hub h and a distinct potential partner k. Let D=Q minus {h,k}, so |D|=6. For b,c distinct in D define A(b,c) as the legal a in D minus {b} on which h's left half misses, and B(b,c) as the legal d in D minus {c} on which h's right half misses. Select a Boolean s(b,c) (true=left, false=right). The new world's endpoint tables L_k(b),R_k(c) may without loss be legal values in D different from the observed colour: ineffective guesses can be replaced without losing hits.

For any fixed c and distinct b,b' in D minus {c}, the precise left feasibility constraint is:

    s(b,c) and s(b',c) imply
    A(b,c) intersect A(b',c) subset {L_k(b),L_k(b')}.

For the right side, fix b, take distinct c,c' and require the analogous inclusion for B whenever both side selectors are false. These constraints are necessary and sufficient. Necessity follows because a common residual outer colour after the two endpoint guesses is removed would demand two different outputs at the same new-world middle view. Conversely, if all inclusions hold, every middle view has at most one demanded true centre. Set that output when demanded and use an arbitrary legal padding otherwise. This constructs both interior tables independently. The independent-sides equivalence above proves separation of every proper word. General functionality and fixed-side equivalences are kernel-checked.

For each overlap of size at least 3 we may directly forbid the corresponding selector pair. For a smaller overlap use one clause per member, consisting of the two selector literals and the two possible endpoint hits. With 30 Boolean selectors and 12 five-way one-hot endpoint groups, the exact CNF has just 90 variables, with no middle-table variables. This is an exact decision for a single fixed pair, not a simultaneous compatibility theorem across several new pairs.

### Exact application to the published P4 triangle witness

We use the literal codeRows of [TrianglePath110.lean](../sims/TrianglePath110.lean), blob 089f6b1764146695af4b48bcf6f69f8c7843a1de, without changing its three hub worlds. The following table gives whether one additional world k can separate its pair with a single retained h (each SAT case may use its own new world):

| retained h / new k | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|
| 0 | UNSAT | SAT | SAT | UNSAT | SAT |
| 1 | SAT | SAT | UNSAT | UNSAT | UNSAT |
| 2 | UNSAT | UNSAT | SAT | SAT | SAT |

Every possible fourth hub k has an incompatible retained world; consequently this particular P4 triangle cannot be extended to a K4 by *any* new world, even without imposing symmetry on that world's rules. The same seven obstructions hold with the retained rules padded legally, because their legal pair-view hits are unchanged.

The [standalone generator and model replay](../sims/p4_fixed_extension_agent58.py) reproduces the exact 15 CNFs and decodes each of the eight SAT cases, checking all 750 pair-legal words individually (6000 checks). All seven refutations were checked with CaDiCaL 2.1.2 and Lean 4.36.0-rc2's sound LRAT checker [CheckLRAT54.lean](../sims/CheckLRAT54.lean), blob ba7b002a85033b91ab521c5fa5f52ab38c134fc6. The 1797 LRAT actions were accepted. Reproduce from sims:

    python3 p4_fixed_extension_agent58.py /tmp/ext58 --replay --cadical cadical --lean lean --checker CheckLRAT54.lean

Receipts (pair, clauses, checked LRAT actions, SHA-256 CNF, SHA-256 LRAT):

    03 287 370 a16e34cedad0f51e75a7d7c56993620e18d006d15738964590606ee20fd96d3c 49e544f866b59632f8065a2a213219513cfd109c36e10724940f1185a5a7ebeb
    06 280 449 4cc2df06ee4578e558425594361f0dd86d23d42c0b65c9336bf9f67aa72017d8 b28802693f56a7fd71e076ef96b3ff30bfaf09c8958580d3775ba9974f6822c0
    15 287 251 0d493ff70fa5eb38a29ebd9878f87e0c68d23bca3f605890fa061dc99d6226f1 692088af23d727a613c3adbd2de25e6895d48f5d05550eb61d5f30680b5fc57b
    16 278 352 f02beba8c3b13b664f1ccb79c903042ae7c36182e445e900617d5d2d0e8cb107 6e26cb24e6e2f30b529a62beff62eff6e4fe7743a55ad33644e9c23b6d421a00
    17 276 94 c698952668cc9e3c566ad7f2770d0d8da551a04167231e1f4f54acd340931f6e f10f1865f4bfbe88725777554063d303c4ec4e84f3261293b4ad90c5cc55c69f
    23 285 104 0f1185a64e6e8d25345ec6d069b110160a73282539b38bb5480c3cde1652c3a7 4bebc8d4a3375b6d77ca36e019b6c1e829d9f0d37f06f31f4957ec9823077bde
    24 285 177 e5ba0dbabeb6ff3c1465dbf81ff29bda26481defe9737e2b88b81bd9cae0f090 507906d07a67408669f54da28efa039da88b4c3a44450c62a8f80687c789ff79

## 4. Formal scope and next target

[P3P4Structural58.lean](../sims/P3P4Structural58.lean) checks eight declarations with Lean 4.36.0-rc2 and standard axioms only: general functional demand equivalence, exact fixed-side overlap criterion, independent outer sides, local and summed cross-flow arithmetic, the K4 edge-colouring disjunction, and the polarized-cell and total-demand arithmetic. The combinatorial counting and concrete CNF encoding bridge are the analytic arguments above, not claimed end-to-end formalized. The literal fixed-world refutations use the sound LRAT checker; successful model decoding is checked against the actual game.

The unrestricted P3 K4,4 and P4 K4 decisions, the P4 two-K4-plus-bridge construction, and W7 at eight or nine colours remain open here. The fixed triangle cannot be reused unchanged as a K4 seed. Further search should use the exact middle-eliminated constraints and the new cross-flow/polarized-cell cuts, or seek a distinct simultaneous construction. Independent nonauthor review and external priority remain pending.
