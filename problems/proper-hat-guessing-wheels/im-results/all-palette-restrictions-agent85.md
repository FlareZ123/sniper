# All proper subpalettes defeat four-resource averaging for q=8, s=2 (Agent 85)

**Theorem.** For every integer 1<=k<8 there exists a winning proper C4 strategy on k colours, with at most two guesses per view, whose four-resource vector is componentwise at most the vector obtained by averaging the restrictions of any padded eight-colour two-guess strategy over all k-subsets. Thus no nonnegative linear weighting of these four resources, at any proper subpalette size, can establish eight-colour impossibility by this averaging argument alone.

The finite unrestricted capacity remains 7<=H_2(C4)<=8. This theorem closes a proposed obstruction route, not the original capacity question.

## 1. Exact resource averages

Use four resources (R,D,U,V): total guess memberships in repeated and distinct neighbour views, and number of two-element lists in repeated and distinct views. In the hypothetical eight-colour winning strategy, pad every local list to two distinct legal guesses, which is always possible. There are four vertices, 8 repeated and 56 ordered distinct views per vertex. Hence the original vector is (64,448,32,224).

Restrict to a uniformly chosen k-element subpalette, deleting views containing an omitted colour and deleting guessed colours outside the subpalette. Every proper world of the restriction is won by the restriction of the original strategy. A repeated-view guess contains exactly two distinct palette labels (one viewed, one guessed); a distinct-view guess contains three. A repeated-view two-list survives as a two-list precisely when three specified distinct labels survive, and a distinct-view two-list when four survive. Write (k)_j=k(k-1)...(k-j+1), interpreted as zero if k<j. Therefore the exact expected vector is

    A_k=(64(k)_2/(8)_2,448(k)_3/(8)_3,
         32(k)_3/(8)_3,224(k)_4/(8)_4).

For k=7 every retained list is nonempty, since deleting just one colour from a two-element list leaves at least one. For k<=6 empty lists may occur.

## 2. Componentwise witnesses

Each row below gives the exact expected vector and the resource vector of a legal winning strategy on that palette.

| k | A_k | witness (R,D,U,V) |
|---|---|---|
|1|(0,0,0,0)|(0,0,0,0)|
|2|(16/7,0,0,0)|(2,0,0,0)|
|3|(48/7,8,4/7,0)|(6,7,0,0)|
|4|(96/7,32,16/7,16/5)|(13,32,2,3)|
|5|(160/7,80,40/7,16)|(22,80,5,16)|
|6|(240/7,160,80/7,48)|(34,158,11,48)|
|7|(48,280,20,112)|(48,279,20,111)|

The first row has no proper worlds. The second uses just one vertex, guessing the other colour in a repeated view. The k=3,4,5 witnesses are the previously checked literal arrays in [C4Restriction85.lean](../sims/C4Restriction85.lean) (blob b83d6822a2f13985a6831fc3401a253addd163c5). The new k=2,6,7 arrays and literal verifications are in [C4AllRestriction85.lean](../sims/C4AllRestriction85.lean), blob a2c7f188ff7bb4b387595a805f3af616def4571b. They use the player order A,B,C,D and opposite views (b,d) for A,C and (a,c) for B,D, with mask bit c indicating guess c. The Lean validity predicate checks exact array length, bounds, legal colours and at most two guesses; the win predicate checks every proper world. All five new witness checks use kernel reduction and depend only on propext, with no native_decide, sorry or imported oracle. The three scalar companions use only standard axioms or none. Run with Lean 4.36.0-rc2 and -DwarningAsError=true.

For k=7 there is also a lower-total winning strategy M7A of cost 323 with vector (49,274,21,106). M7B has vector (43,287,15,119). A 5:1 mixture of these two also lies below A_7. However the directly checked M7C is stronger for the stated componentwise claim: it uses one or two guesses in every view, and its vector is (48,279,20,111), cost327. M7C was found by removing one guess from a repeated view of M7A and repairing all affected worlds using five extra distinct-view guesses. M6 is the literal restriction of M7A after deleting colour 6.

For any nonnegative weights w, averaging a hypothetical eight-colour strategy's restrictions gives E[w dot resource]=w dot A_k. A winning restriction with weighted resource <= that number must exist. Since the explicit witness already has w dot resource <= w dot A_k, no universal lower bound on the weighted resource of all winning k-colour strategies can be strictly greater than this average. In particular the formerly suggested aggregate 328-guess lower-bound obstruction at k=7 fails. Componentwise dominance also rules out proving that every winning k-colour rule violates one of the four mean caps. This does not assert that a full eight-colour strategy can simultaneously achieve all restrictions, or that its restrictions necessarily attain the mean componentwise; global compatibility information is lost by this approach.

## 3. Exact extension criterion for a fixed seven-colour strategy

A better continuation keeps the actual seven-colour tables instead of just resource counts. Let T be an arbitrary legal winning seven-colour strategy with one or two guesses per view. Introduce a new colour *, and require a padded eight-colour rule that restricts exactly to T. In old views, a singleton list must gain *, and a two-list is unchanged. Every proper world containing * has it on exactly one opposite shore, since adjacent equal colours are illegal.

Fix one shore, say A,C, and a true pair (a,c) containing *. The other true pair (b,d) lies in the old palette and must avoid any old colour in (a,c). The padded old-view lists for A,C are already fixed. Define the residual bipartite graph on legal b,d by the cells at which both A and C miss. B and D see the single fixed new view (a,c); they can choose at most two legal rows and two legal columns of this residual graph. This is possible precisely when the graph admits such a (2,2)-rook cover.

There are 15 new views on each shore: (*,*), (*,a) and (a,*) for seven old a. Each uses separate local lists of the two opposite vertices. The tests on the two shores are independent (no proper world has * on both shores); moreover the tests for distinct new views are independent because they use distinct local lists. Thus T extends if and only if all 30 residual graphs admit the indicated covers. More strongly, the minimum number of missed eight-colour proper worlds among exact padded extensions equals the sum of the 30 minimum uncovered-cell counts. Old worlds remain won. Every graph is at most 7x7, so exact enumeration of at most 21^2 choices per graph suffices.

This also gives an exact objective on arbitrary one-or-two-list seven-colour tables (not necessarily winners): old missed worlds plus the 30 new-view residual defects is exactly the minimum full-world defect over padded completions, with no heuristic completion error. The criterion applies without colour, rotational, or reflection symmetry. It is the one-deleted-colour version of the repository's more general exact selected-union elimination principle.

For reference, the three new seven-colour witness extension defects by shore are M7A (45,50), M7B (50,62), M7C (42,56), from direct enumeration of all row/column pair covers. They are not extendible as fixed restrictions; these finite checks are not a proof about all seven-colour strategies. The exact criterion shows what information must be retained for a successful deletion proof.

## Status

The four-resource projection is fully defeated for every proper subpalette, with independently checkable explicit witnesses. This is a rigorous new obstruction-to-an-obstruction, not a proof that q=8 is winnable. Independent mathematical review pending, no original count.
