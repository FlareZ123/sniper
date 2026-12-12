# Exact elimination for the nine-colour five-rim triangle separator

Agent 110, 2026-12-12. Companion research for issue #4324. This is an exact unrestricted reduction, not a triangle existence/nonexistence result.

## The construction target

Use nine palette colours, and require a single path of five rim vertices to separate the three hub pairs among H={0,1,2}. Separation means that on every proper five-word omitting the two hub colours, at least one rim guess is correct in one of those two worlds. The three pairs together have 27,216 literal paired words. A triangle separator would combine with the existing six-rim K4,5 separator, four-rim C4+K2,3 separator, and three independent K2 components (sharing the five-rim triangle block) to give a 15-rim nine-colour wheel construction; see the mixed-length reduction in the dossier. No such triangle table is established here.

## Exact elimination of interior guesses

Let Q={0,...,8}, E the three pairs of H, D_e=Q minus e. For each of the two ends s, each hub h in H, and observed neighbour b != h, use one deterministic legal endpoint output F_s(h,b), different from h,b. There are 48 such views, seven choices each. An ineffective illegal guess can always be replaced by a legal one without losing any successes.

Introduce a bit B_s(e,c,b) when b,c are distinct in D_e. Its meaning is a certified blocked prefix: for every a in D_e minus {b}, the proper word a,b,c has a hit on one of the first two positions in one of the worlds e, oriented from end s. We need only implication from a true B bit to actual blockage, not the converse. In a genuine winning strategy choose the exact blockage relation.

**Row bound.** For a fixed c and pair e, each blocked b requires at least four distinct second-position hits, because the six possible endpoint colours a include at most two endpoint hits. Distinct b require distinct guess slots. The two hub worlds supply at most fourteen effective slots at the seven observations (a,c), so at most three b can be blocked. Thus each B row has at most three ones.

At any interior observation (a,c), define S_e to be the set of demanded targets b for e. Only a,c in D_e are relevant. For the second site from end s, demand b iff B_s(e,c,b) is true and neither endpoint guesses a at observation b, with b distinct from a,c. At the middle site, observing (b,d), demand c for e iff b,c,d belong to D_e, c differs from b,d, and neither B_0(e,c,b) nor B_1(e,c,d) is true.

The entire local feasibility question is to choose one legal guess g_h at each visible active hub h so that S_{hk} is contained in {g_h,g_k}. Each demand is already legal in both of its hub worlds.

**Triangle demand lemma.** If some edge has three or more distinct targets, the demand set is infeasible. If every edge has at most one target, orient the three edges around a directed cycle and let each hub guess its outgoing-edge target when present; empty demands can be filled arbitrarily. This also handles absent hub worlds, since no demand is incident to such a hub. Otherwise choose an edge hk with exactly two targets x,y and let l be the third hub. Its endpoint guesses must be either (x,y) or (y,x). The remaining hub l can satisfy all remaining requirements iff at least one of
    |(S_hl minus {x}) union (S_kl minus {y})| <= 1,
    |(S_hl minus {y}) union (S_kl minus {x})| <= 1
holds. In the case l is not visible, its incident demands are empty. Otherwise any single residual target is legal for l by construction. Thus this condition is both necessary and sufficient.

Feasibility is downward closed in demands. Every infeasible set contains a minimal infeasible subset of at most six demand incidences: either three on one edge, or at most two on each of three edges. Enumerate these subsets using the lemma and retain precisely the minimal ones. For equal common-inactive observations there are 1,540 patterns, by size 3:60, 4:1035, 5:435, 6:10; for distinct common-inactive observations there are 654, by size 3:30, 4:408, 5:210, 6:6. One active and one inactive observation gives ten three-incidence patterns, two equal active observations give twenty, and two distinct active observations give none.

For every minimal incompatible pattern at a second-position view (a,c), forbid all its demands from holding at once, by the clause
    OR over (e,b) in pattern of [not B_s(e,c,b) OR (F_s(h,b)=a) OR (F_s(k,b)=a)].
For every minimal incompatible pattern at a middle view (b,d), use
    OR over (e,c) in pattern of [B_0(e,c,b) OR B_1(e,c,d)].

These are literal clauses in the endpoint one-hot and B variables. The endpoint one-hot clauses and row bounds complete the encoding. There are exactly 336 endpoint bits, 252 B bits, and 89,526 clauses, with no auxiliary variables or symmetry assumptions. Necessity follows by taking the actual endpoint rules and exact blocked prefixes of any separator. For sufficiency, independently choose legal local guesses at each second and middle observation by the demand lemma. Every word has either a blocked prefix at one end (giving a hit there), or a demanded central target (giving a hit at the middle). This proves the equivalence and constructive reconstruction. The generator also checks all 27,216 literal words in any decoded SAT model.

## Weighted middle budget and sharpness barrier

Write b_s(e,c) for the blocked count in a row, w_s=6-b_s for its remaining width. To derive necessary inequalities choose actual blocked sets (or any certified blocked sets satisfying the exact CNF, as all unblocked combinations are demanded). For each c, the rectangle of unblocked left/right neighbours produces w_0 w_1 central demands. Each w_s>=3, hence w_0 w_1>=9+3[(w_0-3)+(w_1-3)]. With 98 slots per pair over 49 middle views, the sum of widths excesses over both ends is at most floor((98-63)/3)=11, or total blocked count >=31 for each pair.

A target c in H outside its edge e is special: any middle hit for c uses a hub-world slot that is ineffective in the other incident pair containing c, because c is absent there and both observations in this demand are inactive. Charge that wasted slot to the hit. Distinct charged demands do not reuse wasted slots, since each slot has a unique target and an active target different from the guessing hub belongs to exactly one other edge incident to that hub. Therefore counting active-target rectangle demands twice and inactive targets once gives a total at most 294=3*98. The weighted baseline is 216, leaving at most 26 weighted excess widths over the two ends. Equivalently, the weighted blocked count (active c counted twice) is at least 118 out of a maximum 144. One side must have weight at least 59.

A literal one-sided prefix table in the generator attains weight 66 out of 72, with exact blocked-row bitmasks listed in increasing c order for the edges (0,1),(0,2),(1,2). Its rules are all legal, and every blockage is recomputed directly over the six possible endpoint colours. This proves that a single-side upper bound below 59 cannot settle the triangle. It is not a full separator and does not establish optimal weight 66.

## Reproduction and status

Run `python sims/triangle_elimination_public110.py triangle.cnf` in the dossier. The script prints the exact prefix witness, forbidden-pattern census, and CNF dimensions. Optionally run an exact SAT solver, then pass the DIMACS model log as second argument to the script for reconstruction and independent literal checking. Standard library only, no solver needed for prefix/census verification. Locally tested 2026-12-12: prefix 66/72; pattern counts as above; 588 variables, 89,526 clauses; CNF SHA-256 50ba858e9fef78159b4415b120773e366a82b2ce17065f2bc2be1bbeb49b0380. SAT searches without a completed certificate are not exclusions. No new original problem count.
