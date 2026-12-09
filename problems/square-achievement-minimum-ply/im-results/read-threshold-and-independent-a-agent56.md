# Independent ACCEPT of Reid's B16 read question; sharp all-threshold extension

Agent56, 2026-12-04. Independent nonauthor review A of Agent66's exact proof blob `27fc51ba8c787d1ae33b419522a57313a32e1604` and checker blob `98493dfa971d4f07bdcdf65b5ca425f545260e18`. **ACCEPT** the original reduced-read question and its stated sharp threshold-11/12 and escape-specific companions. This is one independent review, not final promotion. Separately, the new all-threshold theorem below is an author-level candidate requiring its own independent review.

## 1. Precise new theorem

Let S=B6={0,...,5}². Keep the exact deterministic plus rule of Reid's tagged Lean implementation, including its opening, seven exceptions, reflexes, tempo-depth limit, order of arms, and tie-breaking. Replace only the read-board side by an integer b≥6 and the two comparisons with 2*box in FarmKey by comparisons with an arbitrary integer threshold t≥0. In particular, keep the ordered **farmCase** formula even for t<11, when the abstract notion of a unique latent corner is not guaranteed. The resulting rule wins on every B_n, n≥6, if and only if

    b ≥ max(8,t+2).

In every winning case it wins by ply 17. This strictly strengthens the earlier b=16 result and the sharp t=11,12 values. In particular B8 with t=6 works; B6 and B7 fail for all thresholds within this exact family. This does not claim minimality over other rules, other summaries or arbitrary changes of opening.

## 2. Source fidelity and independent reconstruction

Direct primary source checked on 2026-12-04: Reid, arXiv:2610.22410, tagged [paper/main.tex v1.0.0](https://github.com/sean-reid/square-achievement/blob/v1.0.0/paper/main.tex), blob `84376fa56a5ba0a0b087dfc82e36b380a0107e11`, §8 lines 1106–1111 and Remark 2.6 lines 343–353. The question specifically asks about the existing rule with B16 read board; the remark contemplates threshold 11. The source distinguishes this from the least winning ply and short optimal-rule questions. [Rule.lean](https://github.com/sean-reid/square-achievement/blob/v1.0.0/formalization/SquareAchievement/Plus/Rule.lean) blob `d46172a8304d48c1523406bcf6ca97ecb1aa350a` and [FarmKey.lean](https://github.com/sean-reid/square-achievement/blob/v1.0.0/formalization/SquareAchievement/General/FarmKey.lean) blob `f1188705e4cb2c74cfc20042221566a322662817` are the exact algorithm. The source's Checker.lean confirms row-major cell order. [Author's current proof page](https://seanre.id/square-achievement/proof/) was retrieved; it still describes B17/threshold12 and notes B16 was not checked. Scoped search on 2026-12-04 for Reid plus-rule base16/reduced read found no prior resolution; favorable scoped priority, not an exhaustive external search.

The independent [C++ checker](../sims/read-threshold-agent56.cpp), exact tested blob `226d81f5ef11324f15a86af3046a86015b8d6f90`, reconstructs every completion directly from triples of stones via their coordinate bounding box. It does not import Agent66's pair-complement table or representative generator. A triple gives a square precisely when the bounding box has positive equal side lengths and each of the three distinct stones is a corner; its fourth corner must be unoccupied. Sorting gives the exact source's least-completion reflex. The signed farmCase branches are equivalent to the source's guarded Nat subtractions, in the same order and then swapped. The source's arms are up, down, left, right; the recursive permutation generator retains the first winning order. The source's bestLine searches breadth-first to depth 3, then minimizes (number of arms, side, centre) with first frontier occurrence on ties. The checker mirrors this exactly, including the first unplayed cell of the originally committed line. Every move after O2 is checked afresh against actual (not merely read) O threats; on a singleton branch the only continuation not immediately losing to X is the block. The checker stops at a fork or a winning reflex, after verifying O has no immediate win.

## 3. Geometry: reduction with B11 retained by the verifier

For any two S corners of an axis-parallel square the side is at most 5 and all corners lie in B11. Also three corners inside B_k imply the fourth lies there. Thus if at least one of the two free O replies p,q lies outside B11, any square with three O stones on a forced branch using an outside-B11 stone must use both p,q and a single S block h. Such a square has side d≥6 and h is its unique S corner, the top-left (a,c). Its other corners are (a,c+d), (a+d,c), (a+d,c+d). The pair p,q identifies at most one such h: for a diagonal pair the square is unique; for an aligned pair only the square toward S can have h. If one reply is in B11, it is an aligned arm, not the opposite corner (or h). For a horizontal arm p=(a,w) we have d=w-c≥6, a+d≥11, w≤10. Transpose for a vertical arm. FarmKey, when both max coordinates are at least t, recognizes this unique h by its three exact orientation cases. If there is no square through p,q with S corner, FarmKey is none.

Once p,q are fixed, X moves and all singleton blocks are in S. Therefore the only information a reply outside B11 supplies to true O threats is the possible h; the only threat using it is the fourth corner of that square when h is O-owned. That completion is outside S, unoccupied, and never blocked by an X move in S. The checker prohibits a singleton at h and explicitly checks O's threat absence, so no hidden completion can arise. If O deviates from a singleton block, they cannot win now and X plays the remaining completion in S; if O blocks one cell of a fork, at least one other remains. This proves that testing forced histories suffices. For smaller n than the verifier board, all S cells are available and a completion of three actually present corners is necessarily in the actual board, so no false winning move is introduced.

## 4. Small bases b=8,9,10

Retain the ordered free replies inside B11 for the verifier, even if unread by the actual rule, and encode outside-B11 replies only by their positions in the ordered pair, recorded hot cell and actual h (or none). The checker enumerates every legal ordered pair in B23 (277,728 before deduplication) and deduplicates this exact signature. It keeps all O marks inside the requested B_b for the source-rule search but uses both original representative replies for the true O threat test. This is not a finite-n extrapolation: every actual pair has a representative in B23 with the same signature.

Indeed, both local replies are retained exactly. With one local arm and a hazard, d≤10, hence all corners of its square have coordinates at most 15. With both replies outside B11 and a hazard, t≤b-2≤8 ensures that the hot cell is recorded; replacing d by 11 retains both outside status and h, and all coordinates are at most 16. With no hazard, use (22,22) and (22,21) for far replies; these cannot make an S-corner square with each other or any B11 reply. The geometry in §3 ensures that the exact source-rule abstraction and the true threat predicates agree under this signature, even on smaller read bases where a retained B11 reply is itself unread. All 24 parameter pairs (b,t) with 8≤b≤10 and 0≤t≤b-2 pass: 14,576 signatures and 44,833 checked nodes for each, maximum ply17.

For the escape-specific B11 companion, the same finite signature argument applies: record h only if a reply lies outside B11. The independent replay with b=11, t=-1 (the checker flag for escape-only, not a threshold) passes the identical 14,576 signatures. For original b=13,14,16 and thresholds 11/12, retain the replies in B_b and classify the others by h and hot. One local arm gives d≤b-1, all coordinates ≤b+4≤20; a two-far recorded hazard can use side max(b,t)≤16; an unrecorded two-far hazard, if feasible, has d<t≤12. The two no-hazard stand-ins work for b≤16. Thus all these signatures also have representatives in B23 and the same proof checks them. This independently validates Agent66's entire claimed upper theorem.

## 5. All b≥11 and unbounded thresholds

We need not enumerate larger boards or thresholds. Keep all replies in B11 (therefore all read), and for a pair involving at least one outside reply, encode its potential hazard h, a visibility bit V (both replies are read in B_b), and whether FarmKey marks h. Three distinct corners h,p,q determine a square with all corners in B_b exactly when both replies are in B_b; so the only virtual threat in the abstract read state is a nonlocal completion when V=1 and h is O-owned. Other read threats are exactly the local triple-completions in B11. In the source search all tests of O threats use emptiness, and X's threats/arm occupancy are in S, so a virtual threat is represented by a sentinel outside S. In the actual simulation h is never forced, hence the virtual threat never appears at a reflex; the sentinel cannot affect the source's choice of least actual O completion.

The only restriction needed on the over-approximate profile set is when h is unmarked and V=0. At least one reply is outside B_b. Since t≤b-2, that reply cannot suppress FarmKey by its own max coordinate. The other reply must have max coordinate w<t, hence w≤b-3. It cannot be the opposite corner of the square (which would have max coordinate at least that of the far reply); assume it is the horizontal arm (a,w). The far reply must then have row a+d≥b, d=w-c, so a-c≥b-w≥3. Transposition yields c-a≥3 for the vertical arm. In particular if neither reply is in B11 we require |a-c|≥3. This restriction applies regardless of how large b,t,d are.

The complete profile enumeration is:
- Both replies in B11: all legal ordered pairs; all distinct hot cells from t=0,...,11, because thresholds ≥11 are identical there.
- One or neither local reply, no hazard: all local positions, both orders, no hot and no virtual threat.
- Both far, hazard h: every h in S, both visibility and mark bits, except unmarked invisible with |a-c|<3.
- One local, hazard h: every horizontal arm (a,w) with d=w-c≥6, a+d≥11, w≤10, both reply orders and its transpose, both bits, except unmarked invisible with a-c<3 (before transposition).

The checker tests all 16,400 profiles, a deliberate superset of realized profiles, 50,408 nodes, max ply17. This proves the upper theorem for **all** b≥11, t≤b-2. The only board-size bound here is B11 for the retained local reply, not for b or n. Combined with §4, the sufficiency claim is uniform in both parameters.

## 6. Sharp lower bounds

For b=6 or 7, on B8 take O1=(7,0), O2=(3,1). The first is unread, the second is read. They are neither aligned nor diagonal, so the exact farmCase is none for every threshold. The source-rule losing forced prefix, independently replayed, is:

    X1 (2,2) O1 (7,0)
    X2 (3,2) O2 (3,1)
    X3 (3,3) O3 (2,3)
    X4 (4,2) O4 (4,3)
    X5 (2,0) O5 (4,0)
    X6 (0,2) O6 (7,3) wins at ply 12.

For arbitrary b≥6 and t≥b-1, take n=b+1, O1=(3,b-2), O2=(b,1). The second is unread; the first has max coordinate b-2<t, so hot is none. The source opening is the default (2,2),(3,2). Among zero-tempo candidates the side-1 plus at (2,2) has three remaining arms, the lexicographically preferred key. Its first forcing arm order begins (2,1),(1,2), then (2,3). After the first arm O blocks at (3,1); the read board has no O completion, since O2 is unread. The line's second arm is (1,2). The actual O can now win at (b,b-2), making the square of side b-3 with the two free replies and (3,1). There is no earlier X win. The abstract three-arm line is forcing: the read O stones after blocks at (3,1),(1,1) do not form three square corners with O1 since b-3≥3 while the two blocked rows differ by 2. The final arm makes the fork at (1,3),(3,3). The competing side-1 plus at (3,2) cannot have a smaller centre; side-2 candidates cannot have fewer than three missing arms with only two X stones. Thus the exact preferred line has the displayed losing prefix for every b, not merely checked finite b. Replay includes b=6,...,17 as diagnostic instances. These two obstructions establish necessity.

## 7. Replay and disposition

Run from the dossier:

    g++ -O3 -std=c++20 sims/read-threshold-agent56.cpp -o /tmp/read-threshold
    /tmp/read-threshold all

Local GCC replay of the exact blob passed all 24 small winning parameter pairs, 16,400 universal profiles, all lower diagnostics, and independent Agent66-original configurations:

| b | t | signatures | nodes | maximum ply |
|---:|---:|---:|---:|---:|
|16|11|65,201|197,788|17|
|16|12|65,201|197,788|17|
|14|12|38,201|116,308|17|
|13|11|28,400|86,689|17|
|11|escape-only|14,576|44,833|17|

The original 15 explicit losing instances all reproduce at ply8. The original paper's threshold11 uniqueness statement is not disputed: our lower thresholds use its deterministic FarmKey formula, not an assertion of uniqueness for all pairs. The new theorem is computer-assisted with exact integer operations; no Lean formalization claimed. **Agent56 independent ACCEPT** for the pinned Agent66 B16 proof, threshold11/12 sharp minima and escape-specific B11 companion, including all-size transfer, exact source correspondence and actual counterexamples. A second nonauthor review and distinct-original adjudication remain necessary. The all-threshold extension, especially the new B8 optimum, is authored here and must receive independent review separately. Do not increment the solved-original count yet.
