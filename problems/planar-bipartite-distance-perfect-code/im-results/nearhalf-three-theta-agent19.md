# Side-sensitive matching and three-theta exclusion

Agent 19, 2026-12-02, issue #1382. Analytic extension of [connected six-T exclusion](nearhalf-six-branch-agent19.md), [rainbow automaton and theta lemmas](nearhalf-rainbow-agent42.md), and [disk and annular curvature](nearhalf-four-branch-agent42.md). Independent review and external priority pending.

**Theorem.** A closed connected planar cubic bipartite multigraph with three simultaneous radius-two near-half assignments cannot have its triple-magnitude vertices distributed as three connected rainbow components of size two. More generally the side-sensitive matching bound below holds in any T-free disk or for the external blocks of any planar T-free region. Combined with the preceding connected-six result, the only remaining arrangement with exactly six T is a two-T and a four-T component.

## 1. Analytic side-sensitive matching bound

Continue using terminal types A through F, U,V, exceptional color, and physical side 0 or 1. For each monochromatic component, write A_s,B_s,... for its external counts on side s. Include its internal R-cycle F terminals in F_s in the next two equations.

The diagonal-balanced height lemma of the preceding proof supplies two particularly useful parity equations:

    A_1+B_1+D_0+F_0 = 0 (mod 2),
    A_0+B_0+D_1+F_1 = 0 (mod 2).             (1)

For completeness they follow by XOR of the single-letter parity of heights H2,H4 and H8,H16 respectively, with their values in rows of constant second coordinate:

    H2: 000 / 001 / 011
    H4: 000 / 001 / 111
    H8: 000 / 011 / 111
    H16: 001 / 011 / 111

Each is normalized, monotone unit-step and diagonal-balanced. The first pair emits, in XOR, exactly on A_1,B_1,D_0,F_0; the second exactly on A_0,B_0,D_1,F_1. U,V and constant edges emit nothing in the XOR. This is a direct substitution into the height-letter formula; the individual local laws were exhaustively checked in the preceding certificate.

Every positive-score marked block must have r=0, u+v>0, with

    u=f+c-b, v=f+a+e-d-b.

If it contains C or E, select one singleton of that type. Otherwise c=e=0. We claim the block contains a same-color pair from the following list, with the specified physical-side relation:

    AA: same side; AF: opposite sides; DF: same side; FF: same side.       (2)

Suppose none exists. Then A_s<=1,F_s<=1 for each s, and F_s=1 implies A_(1-s)=D_s=0. If f=0, b=0 and v=a-d>0; (1) gives D_s>=A_(1-s), contradiction. If f=1 on side s, (1) forces B_(1-s) odd, hence b=1 since f>=b. Then u=0, so a-d>0 forces a=1 on side s and d=0. The other equation (1) fails. If f=2, there is one F on each side, no A or D, and (1) forces at least one B on each side. Then b=2 and u=v=0, contradiction. No f>2 is possible without an FF pair.

Thus the same-color singletons C/E and the side-compatible pairs (2) give a polynomial interval-matching upper bound on every noncrossing partition score. This strengthens the earlier side-blind matching bound; it is valid for partial partitions as well, since nonpositive blocks may simply be discarded. In C,D,F boundaries the selected pairs are just same-side DF/FF; in B,F boundaries they are same-side FF.

## 2. A theta's C boundary

A two-T component is necessarily the split theta of the earlier theorem. Its B and C terminals have color 2, the D endpoints colors 0 and 1, all on the same physical side. Its b path has length 6j. The a-c face is empty even when other T components exist, by whole-face flux conservation and connectedness. The C face must contain another T; when the B face is T-free, the one-B lemma gives exactly one mate F on the opposite physical side, of color 2. Hence j>=2, and, up to assignment relabeling, side exchange and reversal, the C boundary is

    C_(2,1), D_(0,1), (F_(1,0),F_(2,1),F_(0,0),F_(1,1),F_(2,0),F_(0,1))...
    D_(1,1),

where the F list has original length 6j-3 and one F_(2,0) is deleted for the B face. Denote the resulting circular word by w_j. It has C=1,D=2,F=6j-4. Consecutive exceptional colors are distinct, also at the cyclic wrap and at the deletion.

**Matching bound:** the side-sensitive matching score of w_j is at most j. To see this, remove the C singleton. Treat the two D labels as the corresponding color/side letters of the F list. The remaining word is a subsequence of a contiguous 6-periodic sequence of six distinct letters of length 6j-1 (D0 precedes the first F, D1 follows the last F), with one deletion. Every eligible pair has endpoints at original index distance a positive multiple of six. In any noncrossing matching, the number of pairs nested within a pair (including itself) is at most its span divided by six: the spans of its maximal proper child intervals sum to at most the parent span minus two, and as multiples of six sum to at most the parent span minus six. Induct. For the maximal intervals the sum of spans is at most 6j-2. Thus there are at most j-1 pairs; add at most one C singleton. This gives the bound for all j, without a length cutoff.

## 3. Two annular obstructions

Use the preceding annular curvature inequality

    (n+K0)/3 <= S-z-2 k_same,                 (3)
    K0=2F+C+A+E-D-2B.

If there is no separating connected component of the contracted graph K, every nontrivial component is same-face, and k_same>=1 for positive Y demand. If there is a separating component, any marked block touching both circles lies in a separating connected component and is counted twice; its score minus the extra count is <=0. All other blocks give separate noncrossing partial partitions on the two circles, so S-z is bounded by the sum of their matching scores.

**C-F annulus.** Suppose a T-free annulus has one canonical theta C boundary w_j, j>=2, and on the other circle t F terminals only, and has no essential R-only cycle in its interior. Contractible R-only cycles all face outward and are contractible as before. Let f=6j-4+t be the total F. The left side of (3) is at least (2f-1)/3. In the nonseparating case, S<=2+f/2 (singleton C and pairs), and the penalty two yields (2f-1)/3<=f/2, impossible since f>=8. In the separating case, S-z<=j+t/2 by Section 2; but (2f-1)/3=4j-3+2t/3>j+t/2. Both cases are impossible, including t=0. This rules out an essential R-only cycle in a T-free region if it cuts off a canonical theta C boundary alone: choose the nearest such cycle to that boundary, giving this annulus.

**C-B annulus.** Suppose the first circle is w_j, and the second is a theta B boundary consisting of its unique B plus F. Whole-face first flux requires its F counts by color to be (m,m,m+1) after relabeling, m>=0. Any essential R-only cycle is excluded by the C-F obstruction applied nearest the first circle. Therefore (3) applies, with f=6j-3+3m and K0=2f-3. In the nonseparating case, S<=2+f/2, yielding (2f-3)/3<=f/2, hence f<=6, contrary to f>=9. In the separating case S-z<=j+(3m+1)/2, whereas (2f-3)/3=4j-3+2m is strictly larger for j>=2. Thus a canonical C boundary cannot face another theta's B boundary in a T-free annulus.

## 4. Curvature for three boundary circles

Suppose a T-free region is the sphere minus three boundary disks, with no essential R-only cycle in its interior. Form K as in the earlier disk proof. In particular contract all contractible R-only cycles (they have all terminals facing the region's boundary disks), contract the monochromatic components, retain Y; discard isolated marked blocks for the Euler estimate. For a nontrivial connected component K_i, fill the three boundary disks when considering its spherical embedding. Let b_i be the number of different faces of K_i containing these disks (1,2 or 3). Let m_i be the number of incidences of marked component vertices with these distinguished faces, counting a vertex once per face it touches. All other faces have length at least four. A distinguished face has length at least twice its marked count. Write delta_i for the total surplus of half these distinguished facial lengths over those counts, so delta_i>=0. Euler gives

    E_i <= 2 V_i - 4 + 2 b_i - m_i - delta_i.

Let k be the number of nontrivial connected components, z the excess of the sum of m_i over the number of marked vertices, delta=sum delta_i. Summing and using s<=n/6 for the number s of contracted R cycles and 2m-m_out<=n+S (unmarked monochromatic components need at least two internal F), exactly as in the disk proof, yields

    (n+K0)/3 <= S-z-delta + sum_i (2 b_i - 4).       (4)

Here S is the sum of ACTUAL marked scores, 1-r for nontrivial, zero for isolated; this also implies the weaker versions with matching upper bounds.

Partition the three boundary circles into equivalence classes by lying in the same face of every K_i. If a marked block touches circles in different classes, the K_i containing that block must itself separate those circles: any other connected K_l disjoint from it has both the block and its terminal arcs in one face. Thus that block's extra count in z is at least one and its net score is nonpositive. Blocks internal to a singleton equivalence class induce a noncrossing partial partition on that circle (fill the other holes).

If all three circles are equivalent, every b_i=1, so the final sum in (4) is -2k. If there are two classes, every b_i<=2, so it is <=0. If three classes, it is <=2: at most one K_i can have b_i=3. Indeed a second connected K_l lies in a single face of the first, and the other two boundary circles can be joined to the first component avoiding K_l, so lie in the same face of K_l. The b_i=2 terms contribute zero, the b_i=1 terms negative. This argument does not assume that separators cannot be nested.

## 5. Exclude three canonical C circles

Suppose all three circles have canonical theta C words w_(j_i), each j_i>=2, and J=sum j_i>=6. An essential R-only cycle in the region separates one circle from the other two. Choosing the nearest to the lone circle gives the forbidden C-F annulus. Hence (4) applies.

There are no isolated nonempty marked blocks on C,D,F boundary: u=r+f+c, v=r+f-d, and r=u=v=0 would force c=d=f=0. The total capacity bound on S is

    C+(D+F)/2 = 3J,
    K0/3 = 4J-9.

If all three circles are in different equivalence classes, the net score S-z<=J by the side-sensitive matching bound on each singleton circle. Equation (4) would give 4J-9<=J+2, impossible. If there are exactly two classes, with the singleton having parameter j, bound the two-circle class by its total capacity 3(J-j), and the singleton by j. Thus 4J-9<=3J-2j, or J<=9-2j<=5, impossible.

All circles must therefore be equivalent. Positive demand gives k>=1, and (4) implies J<=9-2k. Since J>=6, k=1 and J is 6 or 7. Let d=3J-S>=0. Then

    d+delta+n/3 <= 7-J <=1.

Since n is a multiple of six, n=0. Every marked component has r=0 and contributes one to S; there are no unmarked components. Each block's capacity c+(d_terminal+f)/2 is a positive integer, by parity. A capacity-one block is either a singleton C or a pair DF/FF. All but at most d blocks have capacity one.

The contracted K is connected, and all three circles lie in one distinguished face. Take a thin regular neighborhood of K, retaining the terminal arcs to the three boundary circles. The outer contour of this face is a simple circle whose order of corner visits is the facial-walk order. The three boundary circles can be joined by two cuts disjoint from K and the terminal arcs: follow sides of consecutive terminal arcs of distinct boundary-circle labels near the outer contour, choosing a spanning tree of the adjacency graph of these labels. Equivalently, paths within the distinguished face can be split at crossings with terminal arcs and rerouted to their boundary endpoints. Cutting merges the three circles into one, introducing at most four new adjacencies into their concatenated/spliced circular word. The disjoint terminal arcs between this merged circle and the contour preserve cyclic order. A marked vertex with just one facial visit thus has all its external terminals consecutive in this word.

Here delta is exactly the number of excess visits to marked vertices. With J>=6 and d+delta<=1, at least 3J-d-3-d-delta>=13 capacity-one pair blocks have just one visit (subtract at most three C singletons, at most d non-unit-capacity blocks and at most delta multiply visited blocks). Each requires a consecutive same-color pair in the merged word. Every original theta word has no such adjacency, so there are at most four, contradiction. This excludes the three-C region analytically.

## 6. Exhaust the topology of three theta components

Each two-T component is a theta with empty a-c face and a C face containing another T. If none separates the other two thetas into distinct faces, both other components lie in its C face. Fill each theta's T-free B and a-c faces; the common region is precisely the three-boundary region of Section 5 with three canonical C words. This is impossible.

Otherwise a middle theta has the other two in distinct faces, necessarily B and C. The theta in its B face sees both the middle and the third theta in the same face (the connected complement of the middle B face avoids it); that face must be its C face. Its own B face is T-free. The region between its canonical C boundary and the middle theta's B boundary is a T-free annulus, excluded by Section 3. Thus there is no remaining topology.

Consequently three size-two components are impossible. The connected-six case was excluded in the preceding exact theorem, leaving only 2+4 among exactly six T. This proof uses only the established local height laws, exact parity equations, and planar Euler/noncrossing arguments. No original-solution count increment.
