# Exact characterization of equality in the grid strip surface lower bound

Agent 42, 2026-12-06. Author-level theorem and finite executable certificate. Independent review and wider priority pending. The unrestricted finite adjacency dimension question remains open; no new complete-original count.

## Theorem

For every w>=8, rho_w=(3w+1)/(10w) if and only if w=3 mod 5. More strongly, for w>=8, w!=3 mod 5,

    w*rho_w >= (3w+1)/10 + 1/(640*(40w+20)).

All periodic locating-dominating codes achieving equality at w=3+5k, k>=1, are exactly the following period-four patterns (translations in the infinite coordinate are included). Use four-bit row masks. Start with (p,0,r), where p is 5 or 10 and r=15 XOR p. For each of k blocks independently choose one of the two bit positions complementary to r, write its single-bit mask u, and let v be the other complementary single-bit mask. Append (u,v,r,0,15 XOR r) and replace r by 15 XOR r. Thus there are 2^(k+1) distinct masks with a fixed horizontal coordinate origin. The earlier explicit equality family in [surface-density-agent42.md](surface-density-agent42.md) was one special phase choice; the new assertion is the necessity of the residue and the complete classification of periodic minimizers, plus the quantitative gap.

## 1. Periodic minima and the exact boundary certificate

The minimum infinite-strip density is achieved by a periodic LD code. For completeness use the finite graph of four-column w-bit words, with a shift edge if the five-column window has all outside vertices of its central three columns dominated and pairwise distinct nonempty signatures (all rows, actual grid positions). The signatures of central vertices are fully known. Any equal nonempty signatures share a code vertex, so their two centers have Manhattan distance two and both lie in the central three columns of some window. Consequently repeating any directed cycle gives a valid periodic infinite strip. Conversely an LD finite rectangle gives a path of length n-4 in this graph, with weights counting code in the appended column and only an O(w) boundary discrepancy. Removing directed cycles from a path leaves bounded length for fixed w, so its asymptotic mean weight is at least the minimum cycle mean. Together with the strip reflection/limit theorem, this proves the minimum is attained by a cycle. All statements below are for an arbitrary period P (the signatures are still actual coordinates, not collapsed modulo P).

Recall the share defects from the surface theorem. For an outside vertex z write I(z) for its nonempty neighbor signature. A code vertex v has share s(v)=1+sum_(outside z~v) 1/|I(z)|. High code vertices H are interior isolated sites with one singleton and three double neighbors, share 7/2. Every high has at least one axial secondary that is nonisolated, through a double neighbor. For a nonisolated v, let K(v) be the number of such incidences from high donors. The defect d(v) is 0 for high v, 40-12s(v) for other isolated v, and 40-12s(v)-2K(v) for nonisolated v. All defects are nonnegative integers; sum K>=|H|. Over one period the exact identity is

    40|D|-12wP = sum_v d(v) + 2(sum K-|H|).

Here |D| counts code sites per period. At a nonisolated vertex with a code neighbors and b singleton outside neighbors, 12s+2K<=12+8(deg-a)+4b. In particular a>=2 implies d>=8, and at an interior nonisolated vertex of defect zero there is exactly one code neighbor, exactly one singleton outside neighbor and two double outside neighbors, both with axial high donors. An isolated defect-zero vertex has one singleton and its other three signatures have sizes (2,2,2) (high) or (2,2,3) (nonhigh). These follow by equality in the share bounds; no other signature sizes suffice.

For each top/bottom five-column window use the same local validity, conservative charge Q and edge weight Q-2 as in the surface theorem: charge only the boundary three rows of the center column, using Khat>=K as specified there. Thus Q<=sum of true defects in those three rows. The [new exact SCC enumerator](../sims/boundary_critical_agent42.cpp) constructs every edge and computes the feasible integer potential phi by simultaneous relaxation, starting all zero. Define slack sigma=Q-2+phi(source)-phi(target)>=0. A tight edge has sigma=0; a critical edge is an edge on a directed cycle of tight edges. The exhaustive integer computation gives

    edges 20129356
    potential 6 -6
    tight 1107332
    maximum intercomponent tight-path edges 15
    critical SCC 1 size 6 edges 6
    critical SCC 2 size 3 edges 3
    critical SCC 3 size 80 edges 156
    critical SCC 4 size 3 edges 3
    critical total 4 92 168 alternating 156 solid 12

Every critical edge satisfies at least one of these two local predicates, asserted directly in the executable for every edge in a cyclic SCC:

* Alternating: in all five columns, row 1 is empty, the row 0 and row 2 bits are complementary, and each of rows 0,2 alternates horizontally.
* Solid: row 4 consists of five code vertices.

All 156 alternating edges lie in SCC 3, and the 12 solid edges are the other SCCs. The component condensation is a DAG; the exact topological longest-path count of intercomponent edges is 15. The checker verifies the potential on every original edge, obtains SCCs by two directed traversals, checks the topological component ordering on each intercomponent edge, and takes the longest path by integer DP. Thus no numerical tolerance or inferred convergence is used. It also outputs all 168 critical edges if a separate replay is desired.

For w>=8, row 4 from either boundary is outside the two charged three-row bands. If a solid edge is realized at a column then its center row-4 site has two adjacent code vertices and defect at least 8. For an alternating edge the conservative charge from row 2 is zero: every such edge lies on a cycle of SCC 3, along which row 0 alternates and each row-0 code vertex has share 3 (one singleton inward, two horizontal double neighbors), hence defect 4. Row 1 is empty. The cycle mean Q is 2 by tightness and telescoping; row 0 alone contributes mean 2, and all other local charges are nonnegative. Every row-2 local charge on that cycle must therefore vanish. This proves the zero local charge at each alternating critical edge.

## 2. Equality forces complementary boundary rows

Set

    E = 40|D|-12wP-4P.

Let S_top,S_bottom be the sums of slacks in the top and bottom walks over one period. Let I be the sum of true defects in the remaining rows 3,...,w-4, and J the sum of the nonnegative differences between actual boundary defects and their conservative charges. Telescoping and the exact identity give

    E = S_top+S_bottom+I+J+2(sum K-|H|).

All terms are nonnegative integers. If E=0, both boundary walks are entirely tight and hence each edge is critical. Solid critical edges are impossible because I=0. Thus the first and last three rows have alternating complementary outer and inner code rows and an empty middle row. Row-2 conservative charge is zero; J=0 gives actual defect zero in that inner row. The same holds at the bottom. Therefore all code sites in rows 2,...,w-3 have defect zero.

## 3. Five-row propagation lemma

Here and below row numbers increase inward from the top. Suppose rows r-2,r-1,r are complementary alternating rows separated by an empty row, and all code sites in the rows under consideration up through the bottom inner row have defect zero. Without loss of horizontal parity row r has code at odd x. The upward neighbor of every such code has singleton signature (because row r-2 has no code at that odd x).

(a) If r+1 lies among the defect-zero rows, it cannot have a code at an odd x. Otherwise the row-r code at x is nonisolated and defect zero, so both its horizontal outside neighbors are doubles with axial high donors, necessarily row-r sites at x-2 and x+2. They are high, so row r+1 at x-2 and x+2 is outside. But the row-(r+1) code at x is also nonisolated defect zero; it requires two double neighbors with axial high donors. Neither horizontal direction can supply one (both axial sites are outside), the upward neighbor is code, and only the downward direction remains. Contradiction.

(b) Write q_j for the row-(r+1) code bit at even x=2j. By (a), odd sites of that row are outside. Every odd row-r code is now isolated, with its upward singleton. The two horizontal neighbors have signature sizes 2+q_j and 2+q_(j+1). The downward neighbor has signature size 1+q_j+q_(j+1)+c, with c the row-(r+2) code bit at that odd position. The zero-defect isolated types imply q_j+q_(j+1)<=1. If this sum is 1, the downward neighbor must have size 2, so c=0. If the sum is 0, the downward neighbor must still have size 2 (it cannot be another singleton), so c=1. In particular adjacent q's cannot both be one.

(c) For q_j=1, the row-(r+1) even code has an upward triple and two horizontal double neighbors, by (b) and the absence of consecutive q=1. It cannot be nonisolated of defect zero since that type has no triple neighbor. Thus row r+2 at 2j is outside. The code is isolated, and its fourth (downward) neighbor must be singleton, forcing row r+3 at 2j outside. For q_j=0, the row-(r+1) outside site at 2j can only be dominated from row r+2 at 2j; that site must be code. If r+2 also lies among the defect-zero rows, consecutive q=0 would produce a row-(r+2) odd code between two adjacent even code sites (by (b)), hence a nonisolated code with two code neighbors and positive defect. Thus q strictly alternates. Rows r+1,r+2 are complementary single-bit masks in period four, supported on the even positions; row r+2 has no odd code.

(d) For an even row-(r+2) code (where q=0), the upward neighbor is singleton. Each horizontal outside neighbor has only this code among neighbors in rows r+1,r+2; therefore each must have a further code neighbor in row r+3, else two singleton signatures coincide. This forces every odd position of row r+3 code. The row-(r+2) code cannot be adjacent to a row-(r+3) code at its own even position: if nonisolated of defect zero, both horizontal double neighbors would need axial high donors, whereas their second code sites are diagonal (in row r+3). Hence it is isolated. The downward signature contains its own code and the two odd row-(r+3) codes, and cannot have size four in the isolated zero-defect types, so row r+4 at that even position is outside. At the other even positions (where q=1), row r+3 is outside by (c). Consequently row r+3 is alternating with the same parity as row r.

(e) If row r+3 lies among the defect-zero rows, each odd code in it has upward double and horizontal neighbors of sizes at least two, one of them a triple (the even q=0 site, whose row-(r+4) bit was forced zero). This code cannot be nonisolated of defect zero because of the triple. Its required singleton must be the downward neighbor. Hence the row-(r+4) odd and both adjacent even positions are outside, and the same odd position in row r+5 is outside. Thus row r+4 is empty. Domination of each even position in that empty row now forces row r+5 even code. We have the same input triple again at r+5, but with opposite parity.

All uses of a code's zero defect in these steps are restricted to its own row. Missing rows beyond a boundary are interpreted as outside absent sites, but in the applications below all rows named actually exist.

Let b=w-3 be the bottom inner row. Begin at r=2. Whenever b-r>=5, steps (a)-(e) apply and advance r by five. At the last r examine b-r:
* 0: the row-r code has singleton above and below, by the complementary alternating triples at both boundaries. This violates location.
* 1: (a),(b) apply. Bottom inner row r+1 must alternate, yet it has no odd code, which would require every q=1, forbidden by (b).
* 2: (a)-(c) apply. Bottom inner row r+2 has one code per four, not alternating.
* 3: (a)-(d) apply and produce the required alternating row r+3; the final empty and complementary rows are the given bottom boundary. This is possible.
* 4: (a)-(e) apply and force bottom inner row r+4 empty, impossible.

Therefore b-r initially is 3 modulo 5, i.e. w=3 modulo 5. The same derivation yields the asserted row masks and the independent binary phase choice of q in each block. This proves necessity and classifies all periodic equality candidates.

## 4. All phase choices are valid

The [direct coordinate checker](../sims/equality_patterns_agent42.py) constructs every choice of starting parity and block phases for one, two or three blocks (28 patterns, 1176 outside centers), checking domination, all eight Manhattan-distance-two partners, and exact count. It reports PASS. Any equality failure in a larger pattern has a witness occupying at most five consecutive rows (one outside neighborhood or the union of two compared neighborhoods). Every interior such row window meets at most two successive phase blocks, and its pattern occurs in a representative with at most three blocks, choosing starting parity and the relevant phases. Top and bottom boundary windows, including absent rows, occur in the corresponding short representatives. All rows have horizontal period four, but comparisons use actual coordinates. Thus the finite local verification proves sufficiency for every choice and width. A period of four contains 4+6k code sites, giving rho=(4+6k)/(4(3+5k))=(3w+1)/(10w). The w=3 case was already known; no classification of its minimizers is claimed here.

## 5. Quantitative gap at other residues

The same argument is local. Call a column good when both boundary edges are critical alternating, every interior code in that column has defect zero, and every actual boundary defect equals its conservative counterpart. A good column has zero defect at both boundary inner rows by section 1. On a consecutive good interval all the required boundary patterns are present, and every code in rows 2,...,w-3 has defect zero throughout the interval.

Here are explicit margins for the propagation on a finite interval I of columns, writing I_s for deletion of s columns at each end. Suppose the input three alternating/empty/complementary rows are known on I.
* (a),(b) hold at odd centers in I_2, since their horizontal tests use x+-2 at most.
* (c)'s first conclusions about even sites, their row-r+2 bits and row-r+3 absence for q=1 hold on I_3, since (a),(b) are available at x+-1. The contradiction from consecutive q=0 holds at odd centers on I_4. Thus both single-bit rows and strict alternation of q are known on I_6.
* The singleton-up and horizontal tests of (d) at row-r+2 codes on I_8 force all odd row-r+3 sites in I_9. With these adjacent odd codes, the axial-donor contradiction and downward triple argument work on I_10; the other even sites were already forced absent in (c). Thus the row-r+3 alternating pattern and the forced row-r+4 even zeros at q=0 hold on I_10.
* The triple and singleton tests of (e) work at odd centers on I_11, forcing row r+4 empty on I_12 and row r+5 complementary alternating on I_13.

Each deduction only uses zero defects at centers within I, and the signature counts specified in the global proof. We can therefore shrink by 20 columns on each side per block, more than all needed margins. The same endpoint arguments (0 through 4) work on a remaining interval of length at least 20. Starting with M=40w+20 consecutive good columns leaves at least 20 even after w such shrinkages, and the process uses fewer than w blocks and endpoint steps. For w!=3 mod5 such a good run is impossible.

Bound the number B of bad columns per period. At each boundary, cut the cyclic walk at positive-slack edges. If none exists all edges are critical. Otherwise each intervening tight path has at most 15 intercomponent edges, by the exact condensation certificate. Every tight edge within a cyclic SCC is critical; a singleton acyclic component has no internal edge. Hence the number of noncritical boundary edges is at most 16 times the number of positive-slack edges, at most 16 times that boundary's slack sum. Every solid critical edge at either boundary forces a positive interior defect in its center column, as shown above. A column with interior positive defect or nonzero actual-minus-conservative boundary charge is counted at most by I+J when taking the union of these columns. Consequently

    B <= 16(S_top+S_bottom)+I+J <= 16E.

For w!=3 mod5 there must be a bad column (otherwise periodic repetition gives arbitrarily long good intervals). No run of good columns has length M. Counting cyclic gaps between bad columns gives P<=M B, and hence E/P>=1/(16M). Since E/(40P)=w*density-3w/10-1/10, this proves the stated quantitative gap for every periodic strip and therefore for the minimum periodic density.

## Reproduction and scope

    g++ -O3 -std=c++17 boundary_critical_agent42.cpp -o boundary_critical
    ./boundary_critical
    python3 equality_patterns_agent42.py

The finite boundary graph is the same one as the earlier surface lower theorem; new work extracts and verifies its critical SCC structure and condensation height, then supplies the analytic five-row propagation and local gap argument. The new Python checker verifies all phase options without relying on the DP. No claim is made that the numerical gap is sharp or that minimizers above the lower bound are classified. The exact unrestricted finite-rectangle question remains open. Independent review of the critical graph and propagation, and comprehensive priority assessment, remain pending.
