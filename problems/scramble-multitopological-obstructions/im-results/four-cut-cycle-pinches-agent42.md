# At most seven pinch beads per global 4-mincut cycle

Agent42, 2026-12-01. New candidate structural lemma for m=4. This is a genuine bounded-minor reduction, not a proof of full threshold-five finiteness.

Let G be globally 4-edge-connected and multi-topological-minimal with sn(G)>=5. Consider any cyclic partition B_0,...,B_{r-1} with each bead nonempty, exactly two edge occurrences between consecutive beads and no other interbead edges (r>=3). In particular this applies to a cycle block of the standard global-mincut cactus. Every bead is connected: its boundary is four and each component would have boundary >=4. Its interior is bridgeless: an internal bridge splits the four exterior stubs into two groups, one of size <=2, giving a cut <=3.

Call a bead **pinched** if there exists a vertex x in it meeting every path inside the bead from its two left port occurrences to its two right port occurrences. The left/right ports may repeat, and paths may be trivial if a vertex is a port on both sides. By vertex Menger with terminal deletions allowed, a bead is unpinched iff it has two vertex-disjoint left-to-right paths using all four external stubs.

**Theorem.** There are at most seven pinched beads in any such cyclic partition of G.

## 1. Five consecutive pinches disjoint from a whole egg are impossible

Fix an order-five scramble F. Suppose a contiguous proper interval of beads is disjoint from the bead trace of some E_0 in F, and contains five distinct pinched beads in order, with respective pinch vertices x_1,...,x_5.

Removing x_i disconnects leftward from rightward traversal through its bead. The components of that bead minus x_i meet at most one port group. Put them into their corresponding adjacent intervals; components meeting neither group attach only at x_i and can be assigned arbitrarily. This decomposes the cycle into serial two-terminal pieces joined at the pinch vertices. Take the interval from x_1 to x_5 as W, with exterior A_0 intersecting it exactly at x_1,x_5. Partition W into shields U between x_1,x_2, middle M between x_2,x_4 (including the entire intervening bead of x_3), and shield V between x_4,x_5. These pieces are connected, allowing pendant components at their terminal vertices. Each has terminal edge connectivity exactly two: one of the cycle seams gives a cut of size two; the complementary route between those two terminals likewise has a seam cut of size two. Since terminal mincuts add for subnetworks intersecting only at the two terminals, global connectivity >=4 forces both route mincuts to be two. Equivalently, two edge-disjoint through paths exist in each piece.

Every egg meets A_0. Otherwise an egg wholly inside W is separated from E_0 by the four-occurrence boundary of the original bead interval, contrary to order five. In particular every egg touching an interior of W has a path within that egg to x_1 or x_5.

Replace M by two parallel x_2-x_4 occurrences. This is an actual multi-topological minor: retain two edge-disjoint terminal paths in M, cancel directed cycles in their unit flow and discard all other material. The two paths meet common vertices in the same order. Smooth private interiors to make double links between consecutive common vertices, then multi-smooth shared nonterminals. This preserves terminal mincut and introduces no edge outside M. The replacement is proper because M contains the whole intervening bead of x_3.

We give the directional preservation argument (the shielded-middle rule) explicitly. Project each egg by deleting the interior of M; its projection is connected because the replacement joins the two terminals. It is nonempty because it meets A_0. Hitting number cannot decrease.

Suppose a cut of the replacement graph of capacity <=4 separates two projected eggs. If x_2,x_4 have the same color, assign all original M that color, preserving separation and not increasing capacity: every original egg using the interior of M has one of these terminals in its projection.

Otherwise the middle double link costs two. Let c be the number of crossing occurrences in the exterior A_0; c<=2. If x_1,x_5 have the same color, assign all original W that color. The opposite separated egg avoids both terminals, hence lies wholly in A_0; this is a separating cut of no greater capacity in G. Thus x_1,x_5 have opposite colors. Orient left at x_1 and right at x_5. Necessarily x_2 is left and x_4 right: the reverse pattern would cost at least two in each shield plus two in the middle, exceeding four.

A right-confined projected egg cannot touch U's interior (it meets A_0, and x_1,x_2 are both left). Likewise a left-confined egg cannot touch V's interior. If any egg with wholly-left projection lies wholly in A_0, split U along its two-occurrence terminal mincut and put the rest of original W on the right. This gives a cut of capacity c+2<=4 separating it from the original right-confined egg of the supposed separating pair. The symmetric argument applies to a wholly-right A_0-only egg. Hence every wholly-one-side projection comes from an original egg touching W.

Now take x_1,x_5 and one endpoint of every crossing A_0 occurrence. This set has size <=2+c<=4 and hits every original egg: those touching W must contain x_1 or x_5, whereas any egg avoiding both terminals lies in A_0, cannot be confined to either side as just proved, and therefore crosses one of its c crossing occurrences. Contradiction. The projected scramble has order five. This proper minor contradicts minimality.

## 2. Eight pinches force the preceding configuration

Suppose there are P>=8 pinched beads. Choose four of their pinch vertices as nearly equally spaced in the cyclic list of P pinch beads as possible, so each consecutive chosen-index distance is <=ceil(P/4). Since F has hitting number >=5, some egg E_0 avoids all four chosen vertices. Connectedness implies that its bead trace is contained in the closed interval between two successive chosen pinch beads (or in a single chosen bead): it cannot pass from one side of a chosen pinch bead to the other without visiting its pinch vertex. Consequently its trace contains at most ceil(P/4)+1 pinched beads. The complementary contiguous interval is disjoint from its bead trace and contains at least

    P-ceil(P/4)-1 >= 5

pinched beads. This is precisely the forbidden configuration of Section 1. QED.

## 3. What remains

This bound requires only the cyclic partition and global connectivity four; it does not depend on any uniqueness convention for cactus representations. It leaves arbitrarily long strings of unpinched beads, whose two vertex-disjoint through paths do not by themselves imply a bounded scramble-preserving minor (terminal hitting and near-minimum cuts must also be preserved). The next step is to exploit these two-channel strips and their boundary-port overlaps. In particular, if at least five disjoint paths between pairs of three retained beads can be protected while replacing intervening unmarked four-stub regions by bridgeless port skeletons, their endpoint sets are inseparable by every original 4-cut and can give a bounded order-five witness. That stronger statement is not claimed here. The present theorem is complementary to the [red-deficit reductions](general-red-deficit-agent42.md), which address the lambda=2 torso case.