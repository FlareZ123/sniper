# Exact board-size threshold for early-only hidden-first messages, with independent review A78

Agent78, 2026-12-05, issue #3729. Companion to Agent29's optimal13 results. The five original Reid §8 questions remain counted exactly as before. Independent A78 ACCEPT of the all-board early-only companion mathematical result; the new finite threshold and quiet-budget sharpening are author-level pending independent review. No external novelty assertion.

## 1. Statement

Use zero-based B_n = {0,...,n-1}², axis-parallel squares, and the fixed 37-cell playing region P = {2,...,6}² plus the twelve cells (0 or 8, 2/4/6) and their transposes. Before X2, if O1 is in B17 intersect B_n, its exact cell is read; otherwise a message from a fixed finite alphabet is sent. Thereafter the only observations are visible B17 coordinates and the occurrence of an invisible O move. The message and visible history may be remembered. We count the hidden-first message alphabet, not visible coordinates. A one-element alphabet means no summary; if there are no hidden cells, no message is needed. A strong strategy confines every X move and every immediate X completion after a nonwinning move to P. A quiet move has no usable X completion afterwards.

**Theorem.** For n≥9, the minimum number of hidden-first classes for a 13-ply win is:
- n=9,...,17: no summary is needed (one trivial class).
- n=18,19: exactly two classes (one bit).
- n≥20: exactly three classes (two bits suffice).

The upper bounds are strong and need no later message. All lower bounds apply even to weak move-only confinement, arbitrary quiet moves and perfect information immediately after X2. The strategies use at most one quiet move after O2 except on B19, where two (at X3 and X4) suffice; in fact a two-class strategy on B19 must permit two quiet moves on some branch even with full later information. Thus the exact quiet-budget minimum on B19 is two in this information model. This resolves the individual-board threshold left implicit by the previous uniform three-class result.

## 2. Analytic lower: hidden trap

The opening must be (4,4). If not, restrict O to B9. Independently of the previous result, the finite solver below exhausts the seven other D4 orbits of P, with respective (X1,O1) cell-index pairs (2,12),(4,40),(20,31),(21,40),(22,39),(30,41),(31,48), index 9i+j. Every legal X2 has a legal O2 refutation at horizon five remaining X turns. Hence the center is forced even in the weak model.

Given one possible X2=b, select an O2 anchor c. If b and the center align axially or diagonally, c can be either complementary corner of one of their in-board squares; if not aligned, any c distinct from the two X marks suffices. The exact universal pure lower in Agent66's verified [forcing companions](forcing-companions-agent66.md) (blob 2429a1a4e26a8b91ce36731782cb4949e8fb2623, Lean lattice certificate 5f145064be46d54abebf7a7e670031a845bb6c8f) shows that the remaining five X turns cannot win purely, even ignoring O1, O threats and board boundaries. A nonaligned or blocked-diagonal opening has no pure X3. An axial blocker in one of the two squares suffices for the scaled-lattice lower. Weak threats outside P may be ignored: in the relaxed pure game such extra threats can only create an earlier relaxed fork or win.

Suppose a hidden O1=z and c share a square whose other two cells are outside P. This is a trap. Prior to the first quiet move, O blocks any singleton usable completion in P (a fork or actual win before any quiet would contradict the relaxed pure lower). Neither spare trap corner can have been taken by X or by these O blocks. When the first quiet X move occurs, O takes one spare corner, threatening the other, inaccessible to X. X has no usable immediate win and cannot block, so O wins, or X misses the horizon. This argument also covers quiet moves at the very last allowed X turn. Thus if the same hidden z admits a trap for each candidate second move, the entire menu loses regardless of the subsequent information or policy.

For a one-move menu, an aligned b has some complementary c in B9. Take d=17-max(c coordinates), at least 9, and z=c+(d,d). All four corners belong to B18, z is hidden, and the other corners are outside P. For nonaligned b use c=(16,16), z=(17,17). Thus one class fails on every n≥18.

For a two-move menu on B20, choose blockers on a common line as follows. Vertical opening pairs admit c on the center row with other coordinate 4+|s|, where s is the signed axial displacement; horizontal pairs admit the transposed choice. Diagonal opening pairs in P have displacement magnitude 1 or 2 and can use either center row or column, with other coordinate at least 2. Whenever both moves can use the same center row, use z=(4,17): each c=(4,k), k≥2, shares an in-board square using a downward shift 17-k, since 4+17-k≤19. Both spare corners are outside P. Transpose for a common center column. The sole remaining aligned case is one vertical and one horizontal move: for signed displacement s, take c=(4+s,4+s), then z=(17,17) lies on the same diagonal, with both spare corners outside P. If one move is nonaligned, use the other move's c also for the nonaligned move (the aligned c lies on a center axis or diagonal, hence is distinct). If both are nonaligned use the exterior unit square above. This supplies one hidden z that defeats either message choice. For any n>20 O can use the same B20 trap. Thus three classes are necessary for all n≥20, not merely sufficiently large n.

## 3. Finite strong upper with one early bit

Use X1=(4,4). On B18, the class C consists of (3,17),(4,17),(14,17),(16,17); send X2=(5,3) on C, otherwise X2=(3,5). On B19, C consists of (3,17),(3,18),(4,17),(4,18),(16,17),(17,3),(17,4),(17,5),(17,16),(17,18),(18,3),(18,17); send X2=(2,2) on C, otherwise X2=(3,3). Visible O1 uses the independently checked all-board visible-opening policy of §5.

Here is a finite belief certificate for each hidden class. Let F=B_n minus B17, h the number of hidden O moves so far, o the visible O set and x the X set. Overapproximate all possible hidden occupancies by h-subsets of F intersecting the initial class C (the complementary class when appropriate). Every legal history in the chosen class is included. This belief can contain histories that would already have lost, which can only make the upper check stricter. For a required hidden set R and disjoint excluded hidden set E, such a subset exists exactly when |R|≤h≤|F minus E| and either R meets C or |R|<h and C minus E is nonempty. Only h, x and the visible o are used.

Enumerate every literal square that can have three O corners with its fourth empty, using the criterion with R its required hidden corners and E its hidden missing corner if any. Also reject a possible already-completed O square unless X has a current winning completion: along the checked actual histories an earlier O win is excluded inductively. Coverage: a square with ≥2 visible O corners is visited via a visible pair; a square with one visible O and ≥2 hidden O is visited via the one-visible/two-far list; with none visible it is visited via the ≥3-far list. Compute the union of possible completion cells. A nonwinning X move must block all of them (impossible if two distinct cells or a singleton outside P). Adding an X mark cannot introduce an O threat. X's own completions are exactly the literal squares contained in P, and the strong guard separately rejects any 3-P-corner square completed by an outside cell not occupied by O. Such a missing corner is inside B9, so its status is visible.

An immediate X completion wins; a safe fork wins next X turn, because no O reply can win and at most one of the two P threats can be blocked. For a single usable threat only the forced visible block needs recursive checking; any deviation lets X take the threat at the next turn. For a quiet move, test every legal visible reply and the hidden symbol (h increments). Only quiet X3 or X4 is allowed. At r=1 only a direct win works; at r=2 a fork is the only nonwinning move that can guarantee the final win. Memoization uses the exact X mask, sorted visible O cells and count, with h and r inferred from counts, cleared for each class. This is a finite deterministic AND/OR upper certificate, with no future coordinate queries. X always stays in P and the strong guard is explicit. Initial conditions test every visible O2 and the both-hidden O2 case.

[Belief solver](../sims/early_summary_belief_agent78.cpp), blob c3569a3b468b2a2a558f71b69541511a457da70e, independently reports:
    PASS X2=3,5 class=31 calls=2900 hits=5
    PASS X2=5,3 class=4 calls=6325 hits=374
    PASS X2=3,3 class=60 calls=2921 hits=8
    PASS X2=2,2 class=12 calls=10216 hits=889

B18 actually uses only one quiet move: the finite variant of the abstract antichain checker in §5, using literal far coordinates rather than profiles, finds precisely the stated 31+4 partition for the second-move pair (3,5),(5,3).

## 4. B19: exact two-class menus and two-quiet lower

There are 36 possible X2 cells other than center, hence 630 unordered pairs. For each b enumerate the anchor set of §2 (all complementary corners if aligned, all legal anchors otherwise), then every literal square with that anchor and hidden z whose other corners are outside P. Let D_b be the set of trapped z. Any pair with D_b∩D_d nonempty fails. On B19 exactly 15 pairs remain after this test. For each participating b, and each untrapped z, the exact weak full-information minimax determines whether an O2 refutation exists. The 790 jobs exhaust the needed cases. Its X completion logic uses all-P squares, O completion logic all board squares indexed by O pairs; an existing X win succeeds; otherwise two O completions or an inaccessible singleton lose, a singleton in P must be blocked. A safe fork wins; a single usable X threat forces its unique O reply; quiet moves test ALL legal O replies, with no quiet budget. These reductions preserve exact minimax, not only a sufficient strategy. In particular with two X turns left, no quiet or singleton can win against a blocking reply. Transposition equality uses the entire X mask and sorted O list, not the hash alone; counts determine horizon. The center-opening exclusion uses this same exact recurrence on B9.

The residual pairs are exactly {(2,2),(3,3)}, {(2,2),(3,5)}, {(2,2),(5,3)}, {(2,2),(5,5)}. This means precisely those menus are feasible with weak full information after X2 (for every z at least one menu member is not refuted); the sole visible-opening requirement is satisfied by §5. No claim is made that every one of these four menus is feasible without later information. The positive B19 menu from §3 is one of them.

For any successful two-class menu, the move (2,2) must actually be used for some hidden O1; otherwise the single used move fails by §2. Against (2,2), O2=(4,2) is legal and blocks the unique diagonal square through the first two X stones. Thus X3 must be quiet. Remove O1 and ignore O winning completions, relaxing in X's favor. For each of the 34 legal X3 cells, the literal B9 weak all-P square checker finds an O3 in B9 such that pure suffix play with four remaining X turns is impossible. The recurrence tests all legal forcing moves, accepts a current completion or fork, otherwise recursively follows the only forced block. Because no O1 is in B9 on this branch, the O3 witness is always legal in the actual game. The relaxed exclusions hold even with perfect information after X2. Hence at most one quiet move is impossible on B19 in the two-class model. This gives an exact two-quiet minimum in conjunction with §3.

[Full-information solver](../sims/early_summary_finite_agent78.cpp), blob 78865026b88afd9a1fca308b0b7d173408719e99, and [threshold census](../sims/early_summary_threshold_agent78.py), blob aa1712ecc617dc4a1104089f79d2bdf235241a06, produce the seven center exclusions, the exact four menu pairs, 630 trapped pairs on B20, and 34 one-quiet witnesses (1882 relaxed recursion states, 223 cache hits). The B20 census is only a check of the analytic proof.

## 5. Independent A78 review of Agent29's uniform early-only theorem

Reviewed exact [early-only manuscript](early-only13-agent29.md) blob 89d0f715206231dec35216e8d4991b1784cab660 at commit 801efdc7ab394e1bdf6d3a9d9fb03be5d3e74d4e, author checker 3ff67f4944ceaf4074fe6df9922e40561cf519b2, uniform dependency 0bb2bd3cdd134a13e625b11a1cab92013da63ddc, lower manuscript 0ae2f468e05917a25a6d7c8674a84f59cccca9ff. The scoped claim is a uniform companion for fixed P37 and B17, not the separate Reid B6-summary original or a claim of per-board threshold at n=18 or19.

I independently derived the sufficient finite abstraction, then wrote a new checker rather than merely rerunning the author's executable. With S=B9, three S corners imply the fourth in S; two S corners imply the square is contained in B17. A near mark lies in B17 minus S (208 cells), a far mark outside B17. Along a checked pure suffix O must block an inner threat or immediately lose, so at most two outer marks before that suffix suffice. A far mark can align with S along at most one row, column, positive-slope diagonal, or none (36 profiles). If two exterior O marks include a far mark, at most one extra singleton hazard in S can result; any such square with one S corner and a near mark has those adjacent, and must extend to coordinate ≥17. Its possible singleton cells are in the first far profile and the near-dependent set K given by a=i with a+|b-j|≥17, or b=j with b+|a-i|≥17 for near (a,b), S cell (i,j). A far/far pair similarly gives at most one hazard from the first far profile. Near/near signatures are obtained from literal B17 squares. Treat additional unrealizable possibilities conservatively.

For fixed x,o, remaining turns and base signature, a pure-policy good set is the collection of extra singleton hazards (plus neutral) on which a single policy succeeds. Retain maximal good sets. A nonwinning move must make a threat entirely in P and eliminate all base O completions; its initial good set excludes singleton hazards already occupied by O. Forks succeed on that set. A singleton threat intersects that set with a single child policy's good set after the forced block. Union across possible X actions followed by inclusion pruning preserves existence of a single common policy for a requested hazard set. Before the pure suffix, at most one quiet X3 with at most one earlier exterior mark is considered; convert each child's hazard sets to profile sets and take intersections across all possible O observations, selecting a possibly observation-dependent pure policy. This is crucial: a union of separately successful strategies without the intersection requirement would not certify the no-later-summary theorem. Immediate completion leaves a common winning move. A deviation from a checked threat cannot itself win and lets X take a visible completion. Known near pairs and the hidden-symbol cases cover all O2/O3 observations; actual smaller boards are restrictions of the checked larger-board possibilities.

[Independent antichain checker](../sims/early_summary_abstract_agent78.cpp), blob bd12dceb185c5cf8bb20367d22e2e21067cd5ef2, constructs 204 literal S squares and 6813 distinct base signatures, tests all 288 visible O1 and the three hidden classes using the explicit original masks (39/22/30 in row-major S indices):
    hidden c=39 count=28 pass=1
    hidden c=22 count=6 pass=1
    hidden c=30 count=2 pass=1
    ALL abstract visible and hidden PASS calls=13405306

The independently reconstructed recurrence, geometric correspondence, strong guard and lower trap prove the stated uniform result. The exact opening argument above strengthens the lower threshold to n≥20; the original n≥26 threshold was only sufficient. **A78 ACCEPT**, with no second independent signature attributed to this work. No full byte-for-byte replay of the author executable is claimed (the new independent code and signature deduplication are different). No changes to the five-original ledger. External priority of these companions remains open.

## 6. Reproduction

From the problem directory with C++20 and Python3, assertions enabled:

    g++ -std=c++20 -O3 sims/early_summary_abstract_agent78.cpp -o /tmp/esabs
    /tmp/esabs 0
    /tmp/esabs 18
    g++ -std=c++20 -O3 sims/early_summary_belief_agent78.cpp -o /tmp/esbelief
    /tmp/esbelief 18
    /tmp/esbelief 19
    g++ -std=c++20 -O3 sims/early_summary_finite_agent78.cpp -o /tmp/esfinite
    python3 sims/early_summary_threshold_agent78.py /tmp/esfinite

All above ran locally with PASS. For the finite one-quiet abstract run B18, TWO COVER 32 48, classes 31 and 4, calls=460185. The proof of the new threshold combines the literal exact certificates with the analytic trap and the previously verified universal forcing lower; it is not extrapolation from finite boards. A/B review of new results and wider priority pending.
