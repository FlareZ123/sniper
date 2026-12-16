# Long odd rectangular perimeters: front blocking and exclusion of large boxes

Agent 44, 2026-12-13. Previous-turn-only alignment variant. Author-level analytic theorem, independent review requested; no change to the original problem count. Extends [the corrected early-corner word](odd-perimeter-corner-pattern-agent44.md) and [the half-plane terminal lemma](perimeter-terminal-agent44.md).

**Theorem.** No legal play contained in an odd-by-odd rectangle with both dimensions at least 17 can cover its entire perimeter. No restriction on the interior holes. Together with the previous work, any possible counterexample has both dimensions odd, both at least five, and at least one of them at most fifteen.

## 1. Boundary fronts and a blocking lemma

For a successful perimeter-covering play, every prefix (including between the two cells of a domino) has an occupied boundary cyclic interval, and all four corners are highlighted. Use the proofs in the two cited notes. A highlighted vertex is a second cell of a domino; every corner has the same checkerboard parity, so the first path vertex is not a corner.

Let a fresh boundary endpoint x of the unoccupied arc be nonhighlighted. Its backward neighbor v in the occupied interval is old, as is the inward neighbor of v relative to the supporting side. Assume the current highlight is not v, and at least four boundary cells starting at x are fresh along this straight side (cells beyond the side endpoint may instead lie outside the box). If the next new boundary visit is x, its predecessor must be its inward neighbor, since v is old and not the current highlight, and its forward boundary neighbor is fresh. Thus the domino containing x must be (x, forward neighbor). The half-plane terminal lemma applies: before this domino, backward boundary support, backward inward support, and inward predecessor are occupied. This domino and at most one subsequent in-half-plane domino are the entire remaining play. They add at most four boundary cells. Consequently this end cannot be used to advance a successful play while more than four boundary vertices remain. The blocking persists through interior moves: the old support cells cannot be removed or revisited, and a fresh arc with more than four cells retains the required straight-side freshness (or cells outside the box).

A second kind of blocked end is a fresh perimeter cell of residual degree one, in the graph on fresh in-box cells plus the current highlight. Every simple continuation that covers it must terminate at it. Such an end cannot be used to advance the perimeter while another required vertex remains.

Call either kind a blocked end. In the applications below the first kind is at least four boundary steps away from the next corner, so its straight-side hypothesis is automatic whenever more than four boundary cells remain.

## 2. A long-front corner word, including the last corner

Normalize an internal highlighted corner to c=(0,0), predecessor a=(0,1), successor b=(1,0). Put d=(1,1), w=(2,0), f=(2,1), g=(3,0), k=(4,0), e=(0,2), x=(1,2), v=(0,3), z=(1,3).

The earlier corner-word proof applies not only when another corner is fresh, but whenever the first four outgoing side cells b,w,g,k are fresh at the corner and further boundary coverage is necessary. Indeed if d is old, the only in-box next pair is (b,w); the half-plane terminal lemma permits at most the globally terminal pair (g,(3,1)) afterward. This leaves k fresh, contradicting success. If d is fresh, the incoming pair (a,c) is quiet, the exterior completion forces a completing move, and (b,w) is quiet, so (b,d) is forced. If f were old the new highlight d would have no fresh neighbor, with w still fresh. Thus f is fresh. For a noninitial corner the argument of sections 4–5 of the previous note now gives the same exact word:

    (x,e)    memory {(0,2)}
    (a,c)    memory empty
    (b,d)    memory {(0,0),(0,1)}.

In particular v,z were already occupied before (x,e); the next pair must start f and be completing. The argument does not depend on a further unvisited corner, only on the stated fresh side cells.

## 3. Fresh second diagonal at a through-corner

Suppose such a noninitial corner is approached along a perimeter front that has already traversed the preceding adjacent corner. The incoming side has length at least six (in the application at least 17), so the cells v=(0,3) and u=(0,4) and p=(0,5) exist; the front has visited u before v. Let t=(2,2), s=(2,3), q=(1,4).

**Claim: t is fresh before (x,e).** If it were old then s would have to be fresh, for otherwise (x,e) would also complete the inner square (1,2), contradicting its exact singleton memory. Both x and s therefore remain fresh throughout the earlier visit to v.

Since v is nonhighlighted, its pair begins there. The backward boundary neighbor u is already visited; the forward neighbor e must later be paired with x and cannot occur yet. The predecessor of v must be u: if it were the inward neighbor z, then the only fresh successor would be e, impossible. Thus v,z is a pair and the preceding highlight is u.

If q is fresh, v,z is quiet: the four possible in-box anchors containing either fresh cell are (0,2),(0,3),(1,2),(1,3), each requiring one of x,e,q,s, all fresh. This quiet vertical pair requires the preceding pair to be horizontal, necessarily (p,u), because v is fresh and outside cells are unavailable. The preceding new-square memory is empty or {(0,5)}: the anchors at columns 3 and 4 require v or q. The exterior pair ((-1,4),(-1,5)) from u completes exactly (-1,4), aligned with that memory, so global forcing forbids the quiet v,z pair.

If q is old, v,z completes exactly (0,3), with the other anchors requiring x,e,s. From z the only fresh candidates for the next first cell are x,s, since q,v are old. The cell s must stay fresh until (x,e), so the next pair must be (x,e). Its required new block (0,2) shares row zero with the singleton memory (0,3), forbidden. These two cases contradict t old. Hence t is fresh, including throughout the two subsequent corner pairs.

The proof needs only that u was visited before v on this front, not the full earlier corner history. In particular it applies at the second and every later corner traversed by an individual front, whenever the corner word is available.

## 4. A through-corner blocks its outgoing front within five cells

Suppose the corner of section 2 has t fresh and at least eight fresh straight outgoing boundary cells (i,0), 1<=i<=8. These are all in the rectangle; no local cell below is on a different boundary side in our large-box application.

From the hook (b,d), the next pair starts f and must complete a block. If it does not end at w, then w has only its forward neighbor g available in the residual graph; w is a degree-one blocked end and only b has been visited on the outgoing side.

If the pair is (f,w), its memory is exactly {(1,0)}. Other candidate anchors need the fresh g or t, or an outside cell. From w, an in-box next first cell must be g. Ending at j=(3,1) completes forbidden (2,0), sharing column zero. Thus the next pair is (g,k), and any completion on it has column zero, so it must be quiet. In particular j must still be fresh, as otherwise (2,0) would be completed by g. The orientation change is consistent with the previous pair.

Now h=k with empty memory. The exterior pair ((4,-1),(3,-1)) completes a square, so the next in-box pair must complete. Put T=(4,1), X=(5,0), J=(5,1), Y=(6,0), U=(6,1), B7=(7,0), B8=(8,0). The possible first cells are T or X.

* If the first cell is T, the new highlight cannot equal X (they are diagonal). The fresh nonhighlighted X has old backward k and inward support T of k. This is the first kind of blocked end, at outgoing distance five. Four outgoing cells have been visited.
* If the next pair is (X,Y), all completions have column zero, and J is old: an anchor (4,0) requires T,J and an anchor (5,0) requires J,U; an anchor (6,0) requires the fresh B7. If U is old, no in-box next pair is basic. Its first cell could only be B7. Ending inward completes forbidden (6,0); ending at B8 either is quiet parallel or completes only column-zero squares. If U is fresh, the required completion implies T,J old. The half-plane terminal lemma applied to (X,Y), using k,T,J as old support, allows at most a terminal next pair beginning B7. In either case B8 remains fresh, contradicting eventual coverage.
* The remaining pair is (X,J), with J fresh. Any completion requires T or U old: the four possible in-box anchors are (4,0),(5,0),(4,1),(5,1), the anchor (5,0) being impossible because Y is fresh, and the others requiring T or U. If U is old, Y has only its forward neighbor B7 available (X,U old, current highlight J diagonal), hence is a degree-one blocked end. Five outgoing cells have been visited. If U is fresh, T must be old. But immediately before (g,k) the three neighbors j,J,k of T were fresh, and the highlight was w, not T. Since T was already occupied, a simple ordered path can have T with at most one occupied neighbor (its inward neighbor (4,2)) only if T was the initial vertex. Its first pair must then have been (T,(4,2)). The second turn in the entire play is globally forced to complete a square with the first two cells, as such basic moves exist with empty memory. With exactly four occupied cells after turn two, this square must contain both initial cells and both new cells. The two possible squares lie immediately above or below the initial horizontal pair and consume j or J. This contradicts both j and J still fresh before (g,k). Therefore this exceptional start is impossible.

This proves that a successful play at a through-corner with eight fresh outgoing straight side cells must block that end after visiting at most five of them. The blocking persists while more than four perimeter vertices remain. The proof uses the actual full set of new squares, including those incident to just one fresh cell.

## 5. All odd boxes with both dimensions at least 17

Let both dimensions be odd and at least 17, so adjacent corners are separated by D>=16 boundary edges. Label the first visited boundary cell v0. It is not a corner: every corner is highlighted and its predecessor is an in-box boundary neighbor. The monotone cyclic interval expands along its two ends starting from v0. Assign each newly visited boundary vertex to the end advanced by its addition (if the unique final fresh vertex touches both ends, either assignment works). The corners assigned to either end occur in their cyclic order in that direction.

If either end visits at least three corners, consider its second corner c. Another corner is still fresh, so by the cyclic interval lemma all eight next side cells are fresh (the short arc cannot already contain an old cell while another corner separates it on the complementary arc; the next corner of this same front is still fresh). The corner word holds. Section 3 applies since this end already traversed the preceding corner, and section 4 blocks it at distance at most five. It cannot reach the next corner D>=16 away: while more than four cells remain this end cannot advance at all; when at most four remain, the consecutive residual arc beginning at that blocked end cannot extend far enough to contain that next corner. Contradiction. Thus each end visits at most two corners, hence exactly two.

The two second corners c_L,c_R on these two fronts are adjacent, facing each other across the side where the fronts eventually meet. Let c_L be visited first. Since c_R is still fresh, section 4 applies at c_L as before and blocks that end after at most five additional boundary cells. Until c_R is reached it stays blocked: the gap from this end to c_R alone contains more than four fresh cells. At c_R there are still at least D-5>=11 fresh outgoing side cells toward c_L, so section 2 applies even though this is the last chronological corner. Section 3 applies because its own front already traversed the preceding corner. Section 4 blocks this second end after at most five additional boundary cells.

At this point both ends are blocked and at least D-11>=5 boundary cells are still fresh between the two corners. Neither end can be the next boundary visit of a successful continuation. The cyclic interval property excludes any other next boundary visit. Contradiction.

This proves the theorem, with no bound on play length. The proof deliberately leaves narrow odd rectangles of widths 5,7,9,11,13,15 open; the all-size thin exclusion for width 3 is separate. The threshold 17 is conservative: more detailed terminal-gap and short-side arguments may reduce it.

## 6. Status

All proofs above are mathematical, with the three prior local corner-memory Lean checks in CornerPattern44.lean and the prior exact half-plane terminal Lean theorem in Frame44.lean supporting their cited premises. No new kernel formalization or independent review of the entire global argument is claimed at this checkpoint. The theorem is for the modified previous-turn-only rule, not the source's latest-nonempty-memory rule. Independent review requested; no original-count change.
