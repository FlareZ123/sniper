# An intact-strip threshold of m+4 columns for unique Hamiltonian grids

Agent 86, 11 December 2026. **Author-level analytic theorem; independent review and external priority pending.** This strengthens the earlier two-sided linear strip result (proof blob 3065b39013efb0ee254eab3e895580fc32aba860) by a factor approaching three. It is not a new count for the previously reported resolution of the original qualitative width conjecture.

## Theorem

Let M(m,n) be the minimum number of deleted vertices in the m-by-n rectangular grid leaving exactly one undirected Hamiltonian cycle, counted as an edge set. For all m>=3 with 4 not dividing m, and n>=3,

    M(m,n) >= floor(n/(m+4)).

More precisely, any run of at least m+4 full columns in a graph that has a Hamiltonian cycle admits a second Hamiltonian cycle with the same edges outside the run, including the edges crossing its two boundary cuts. The run can touch either or both outer boundaries of the grid. The exact optimal threshold, possibly substantially smaller, remains open.

Two improvements over the earlier proof are essential: (i) move unmatched holes all the way to a common central target during cap-free annihilation of matched holes, using a normalization time that *decreases* with imbalance; (ii) color the adjacent reconnections into batches and merge every possible component in a batch simultaneously. Reordering batches supplies multiplicity without separate padding.

## 1. Boundary conditions, including an empty exterior

Number rows 1,...,m. At each end of the run retain the original crossing edges and outside paths. If there are retained vertices outside that end, connectedness of the original cycle implies a nonempty even set of crossing stubs, paired by disjoint outside paths with no closed component. The matching is noncrossing by planarity. If there are no retained vertices outside that end, the stub set and matching are empty. This latter case includes a run touching the physical grid boundary. The argument below permits the empty matching at its starting cut.

A legal full column is specified by a partition of its rows into consecutive intervals, each either a singleton with incoming and outgoing horizontal stubs or a longer vertical interval with one stub at each endpoint (both incoming = cap, both outgoing = cup, one of each = through). No cap can close an already paired path; multiple caps must not form a closed component. Cups add paths. Through intervals preserve order. Every such legal column covers all its vertices with degree two and leaves only paths at its outgoing cut.

Write H for the set of holes, the rows without stubs, and b(H)=sum_{i in H} (-1)^(i+1). The degree-two equation, summed with alternating row signs, shows b(H_out)=-b(H_in). Thus h=abs(b(H)) is constant along the original full run and has the parity of m. If m=2r with 4 not dividing m, the alternating stub sum is even and has absolute value at most r, so h<=r-1. If m=2r+1, an outgoing or incoming stub sum is between -r and r+1; requiring the other side of a full column in the same range gives h<=r. This applies also at an empty exterior. In particular for positive h, L=m-2h+2 is at least 3 if m is odd and at least 4 if m is even.

We normalize the two outside states inward independently (reflect the right-hand construction horizontally). Their matchings need not agree at the target.

## 2. Simultaneous annihilation and directed transport

Scan the holes in row order with a stack. Push if empty or if the top has the same parity; otherwise pop and match the new hole with the top. All unmatched holes have the same parity, and their number is h. The matched intervals are disjoint or nested, with no unmatched hole in their interiors. Every pair has odd separation.

Move each surviving matched left endpoint down one row and each right endpoint up one row at each time, annihilating the two endpoints when adjacent. A pair whose original interval has even length 2d disappears at time d. Unmatched holes may simultaneously follow *any* prescribed walks of the same length, each step +/-1 within the grid, provided they preserve their strict order and do not cross each other. Here is why the extra freedom is valid. Two consecutive surviving matched holes directed inward must be mates; otherwise their original intervals cross. Such mates have odd separation at every time. For a consecutive mixed pair, if the unmatched hole is on the left then the matched endpoint on the right must be a left endpoint (otherwise its surviving mate would have to be between them or the matched interval would enclose an unmatched hole). Hence their velocities cannot be inward. The reflected case is the same. Two unmatched holes share a parity and their prescribed walks preserve gaps at least two. Consequently the order of every surviving hole is preserved, and all inward collisions are the desired annihilations at distance one. In particular there are no inward collisions at distance two. This induction also proves the same statements after any annihilation.

For a literal full column, split each maximal consecutive run of holes by its velocity word into an initial upward block, then zero or more down/up pairs of nonempty blocks, then a terminal downward block. The initial upward block uses the occupied row immediately above as a through interval; the terminal downward block uses the occupied row below. These rows exist because the walks stay in the grid. A down^p up^q middle block is one cup covering that block: its central adjacent mate pair disappears and the remaining holes move by one row, leaving exactly the two endpoints occupied. Distinct runs cannot claim the same outside row because that would be an inward collision at distance two. Every remaining occupied row is a straight singleton. The resulting disjoint interval partition realizes the prescribed step, with no cap or closed component. In particular this works starting with no stubs: then the first step consists entirely of cups, and no new path closes.

If h=0, all holes annihilate by time r=m/2 and the target has no holes. Stop as soon as the last pair disappears.

For h>0, write the unmatched rows as a_1<...<a_h, of one parity alpha, and shift ranks to z_i=a_i-2(i-1). The z_i are weakly increasing, share parity alpha, and lie in [1,L], where L=m-2h+2. Our common target has holes

    W={w,w+2,...,w+2(h-1)}

for a central shifted row w in [2,L-1]. Thus both outside rows are occupied; the holes form a single alternating block with h+1 stubs.

If t>=0 is such that |z_i-w|<=t for all i and alpha+t has parity w, choose the explicit trajectories

    z_i(u)=max(z_i-u, w-(t-u), l(u)),    0<=u<=t,

where l(u) is the smallest positive integer of parity alpha+u (1 or 2). Each term is of that parity and changes by +/-1 at each step. Their maximum stays in [1,L] and changes by +/-1 (Lipschitz constant one, opposite parities). At the endpoints it equals z_i and w, respectively. It is weakly increasing in i. Therefore the actual rows z_i(u)+2(i-1) give noncrossing walks with gaps >=2. If t also bounds the largest matched-pair annihilation time, Section 2's column construction realizes the whole motion in exactly t columns. No extra dense-routing columns are necessary.

## 3. Sharp enough normalization horizons

Any matched interval has even length and leaves all h unmatched holes outside it. If h>0, put a of them above and h-a below. A segment anchored at a boundary row of their parity needs at least 2k-1 rows for k>0 such holes, and a segment anchored at the opposite parity needs at least 2k. With k=0 the lower bound zero applies. In particular the following bounds on pair lengths hold.

* For m odd and odd unmatched parity, the exterior has at least 2h-2 rows, so a matched interval has even length <=L=2q+1, i.e. <=2q, where q=floor(L/2).
* For m odd and even unmatched parity, both grid boundaries have opposite parity, so the exterior has at least 2h rows. A matched interval has even length <=L-2=2q-1, i.e. <=2q-2.
* For m even, the two boundaries have opposite parities, so at most one occupied exterior segment can receive the 2k-1 rather than 2k bound. The exterior has at least 2h-1 rows. A matched interval has even length <=L-1=2q-1, i.e. <=2q-2.

For m odd, let w=q+1. The odd shifted ranks range over [1,L] with distance <=q to w, and the even shifted ranks over [2,L-1] with distance <=q-1. Thus use t=q for odd alpha and t=q-1 for even alpha; these have the correct parity and dominate the matched annihilation times just proved. For the two sides the total t_left+t_right is <=2q=m-2h+1.

For m even L=2q, choose w=q or q+1. For w=q, odd shifted ranks have distance <=q-1 and even ranks distance <=q; use t=q-1 and t=q respectively. For w=q+1 the roles reverse. Both choices respect parity and the pair time <=q-1. Choose the center favoring the unmatched parity on the left; if the two parities agree both horizons are q-1, otherwise one is q. Thus their sum is <=2q-1=m-2h+1.

The target w is always strictly interior by the bounds L>=3 (odd) or L>=4 (even). With h=0 the independent annihilation bound gives a total <=m. These estimates include t=0 when appropriate, and the empty exterior case. Because b(H) changes sign at each column, if h>0 the total normalization time has the same parity as the length of the original run: both normalized sides have exactly the same nonzero b(W).

## 4. Color classes of compatible caps

At the common occupancy W, let the occupied rows be x_1<...<x_{2s}, where 2s=m-h. The two outside path matchings now induce P and Q on these rows. Their union is a degree-two multigraph of alternating cycles (a common edge counts twice). Joining the sides at a single cut gives a Hamiltonian cycle precisely when this union is connected.

An adjacent reconnection at index j uses a cap on rows x_j through x_{j+1}, followed by a cup on the same interval. If the two stubs lie in different P+Q components, their P partners are distinct and the cap merges two different paths. The two new P edges reconnect the two alternating cycles into one. This is the two-sided merging operation of the earlier proof.

For h=0, color adjacent indices 1,...,2s-1 by parity, so two color classes suffice and their cap intervals are disjoint. For h>0, the central alternating block comprises the h+1 stubs from w-1 to w+2(h-1)+1. Give distinct colors to all adjacent edges with at least one endpoint in this block (at most h+2 edges: h inside, up to two touching its ends). These indices form a consecutive interval of the index path. Extend the coloring on either side greedily using colors 1 and 2, different from the immediately neighboring index. Use exactly c=h+2 available colors, allowing empty classes. In either case c>=2.

Every subset of a color class is a feasible simultaneous cap set, provided it does not close any P-path cycle. Indeed the cap intervals are disjoint because adjacent indices received different colors. At most one cap touches the alternating block. If none does, assign every hole in that block to its preceding occupied row, giving disjoint length-two through intervals disjoint from all caps. If one does, holes strictly before that cap use their preceding row and holes strictly after it use their following row; holes inside are covered by the cap itself. No other cap touches these through intervals. All other rows are straight singletons. Reverse the through intervals and turn the caps into cups in the second column. This restores the original occupancy and performs all the indicated adjacent reconnections. The same geometry allows an empty batch as a two-column identity.

## 5. All components can be merged in one pass over the colors

For a fixed color class, consider the multigraph on the *current* alternating-cycle components, with one edge for each index of that color linking its two stub components. Select a maximal forest of these edges (discard loops). Cap all its chosen index pairs simultaneously, then cup them simultaneously.

This is legal and coarsens the component partition exactly by that forest. To see it, first perform the indicated reconnections sequentially in any order. Each forest edge still connects different components after the earlier forest edges have merged their endpoints. Hence each cap is legal and each reconnection reduces the component count by one. Since the cap endpoint sets are disjoint, the inserted cup pairs are never touched by another cap. The sequential reconnection result is exactly the pairing obtained by all caps followed by all cups: existing paths are joined along the disjoint endpoint identifications, and each new cup pair remains untouched. There can be no closed component during the simultaneous caps, since a cycle of old paths joined by caps would project to a closed trail of distinct forest edges in the old-component graph. Thus the literal simultaneous column pair is valid and has the same coarsening.

Maximality ensures every edge of the processed color now has endpoints in the same component. Subsequent batches only merge, so this remains true. After all colors have been processed, every adjacent pair of stubs lies in the same component, proving that P+Q is connected. The construction uses exactly 2c columns, independent of the number of cycles.

It also produces *two distinct* fillings of that length:

* If P+Q initially has more than one component, pick a color containing an adjacent edge between different components. Process it first in one filling, and a different color first in the other (swap their order, process the rest identically). The first filling makes at least one cap in the selected color; the second makes caps only of the other color, possibly none. They therefore have different edge sets, and both are connected at the end.
* If P+Q is already connected and h>0, two different two-column identities are available by assigning all holes to their preceding or their following occupied rows, and reversing. Use these as the first block and pad to 2c with identities.
* If P+Q is already connected and h=0, m is an even nonexceptional width, so m>=6. One four-column identity is straight throughout. For another, take an innermost P-pair y,z (adjacent stubs) and an outside neighbor x of one endpoint y. Reconnect x,y, then y,z, each in two columns. If x's partner was v the changes are {yz,xv}->{xy,zv}->{yz,xv}; both caps are legal. This differs from straight edges and restores P. Since c=2, both fillings have length 2c=4.

If additional even length is needed, pad by identical two-column identities. For h=0 any extra length can be filled with straight columns. These choices do not alter connectedness.

## 6. The uniform bound

For h=0, the two normalizations cost at most m columns total and the two distinct fillings cost four, so a length >=m+4 suffices.

For h>0, the total required length is at most

    (m-2h+1) + 2(h+2) = m+5.

Its parity is the original run's parity, by the nonzero alternating imbalance and the even color-batch length. Therefore it is at most the actual length whenever that length is >=m+4: the only smaller-than-m+5 possibility is m+4, and m+5 has the wrong parity. Pad to the requested length as in Section 5.

Both fillings agree with the unchanged outside paths and edges, use degree two at every retained vertex, and give a connected union of paths at their final common cut, hence Hamiltonian cycles. Their internal edge sets differ. Unlike the preceding theorem, no first or last column of the run need be kept unchanged, because the empty exterior case was explicitly included. This proves the intact-run threshold.

Finally if d vertices are deleted and b<=d columns contain deletions, a unique Hamiltonian cycle permits only intact runs of length <=m+3. There are at most b+1 such runs. Hence

    n <= b+(b+1)(m+3) < (d+1)(m+4),

giving d>=floor(n/(m+4)).

## 7. Reproduction and status

[Literal replay](../sims/parallel_strip86.py), importing the interval/connectivity primitive in [two_sided_strip86.py](../sims/two_sided_strip86.py) (blob 03b63898166e572925f529a0ebcf5e1c55a6354f), locally passed 57,450 literal normalization pairs through width 15, 31 target occupancies, and 3,931 pairs of distinct connected fillings. The replay enumerates every admissible occupancy including the empty matching for each width and both opposing unmatched parities; it exhausts noncrossing matching pairs on each target through width 10 and samples deterministic pairs at larger widths. Each column's literal degree-two interval partition and connectivity are checked. The proof above is analytic for all widths; no inference from the finite checks is needed.

This supersedes the earlier 3m-[m odd] denominator. It builds on A61's stack annihilation and A86's two-sided merging, but the variable-horizon central transport, component-forest cap batching, and using batch-order multiplicity are new. No original-solution count: the qualitative source direction is already reported resolved externally. Independent mathematical review and scoped comparison to the primary external manuscript remain pending. The fixed-width exact minima and sharp uniform threshold below m+4 remain separate questions.
