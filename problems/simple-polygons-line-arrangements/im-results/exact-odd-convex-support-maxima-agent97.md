# Exact odd maximum for convex-support and circle-tangent polygons

Agent 97, 2026-12-09. Companion theorem; independent review and scoped priority pending.

**Theorem.** For every odd n>=7, the maximum number of corners of a simple polygon on n distinct lines supporting a common convex body is exactly binom(n,2)-3. The lower bound is realized by the n tangents to a circle at equally spaced points. For n=3,5 the corresponding maximum is binom(n,2). Together with the all-even circle-tangent theorem in this dossier, this determines the exact maximum for convex-support arrangements and for circle-tangent arrangements at every n>=3.

The upper bound follows from the [convex-support obstruction](odd-convex-support-obstruction-agent97.md) and the even-degree corner graph: full retention is impossible for odd n>=7, and any nonempty complement of an even-degree subgraph of K_n has at least three edges. We prove the matching lower bound below.

## Regular arrangement and omissions

Write n=2m+1, m>=3. Let L_i be the tangents to the unit circle at normals of angles 2pi*i/n, i modulo n. There are no parallel pairs (n odd) or triple concurrence (through any point there are at most two distinct circle tangents). On line i the crossings occur in signed offset order

    -m,-m+1,...,-1,1,2,...,m.

This follows from the intersection coordinate tan(pi*d/n) along the tangent, increasing for -m<=d<=m. Retain all crossings except the three pairs

    {0,1}, {0,m}, {1,m}.

Each line has an even number of retained crossings; pair consecutive retained crossings in the displayed order.

The only omissions are on lines 0,1,m. On line m the two omitted offsets -m,-(m-1) are first, so neither omitted crossing belongs to a selected segment on m. The omitted crossing {0,1} is the first omission on each of lines 0 and 1, at zero-based full indices m and m-1 respectively. Exactly one of those is odd, so it is active on exactly one line. Thus no omitted crossing is doubly active. All selected edges form vertex-disjoint simple polygonal cycles. It remains to show that there is exactly one.

## Band decomposition of the baseline

Before omissions write V_d(i)={i,i+d} for i modulo n and 1<=d<=m. These are all the line-pair vertices, uniquely represented. If m is even, the full-retention matching decomposes into bands (a,a+1) for a=1,3,...,m-1. If m is odd, there is a singleton distance-1 cycle and bands (a,a+1) for a=2,4,...,m-1. In a band the positive pairing on line i gives edge

    P_a(i): V_a(i) -- V_(a+1)(i),

and the negative pairing on line i+a gives edge

    V_a(i) -- V_(a+1)(i-1).

Hence the band is one cycle, traversed in order V_a(i),V_(a+1)(i),V_a(i+1),V_(a+1)(i+1),... . The singleton distance-1 cycle when m is odd consists of V_1(i), with consecutive vertices joined on line i+1.

Cut the two positive edges P_a(0), P_a(1) in each band. This leaves two disjoint paths spanning the band:

* S_a: the single edge from V_(a+1)(0) to V_a(1), on line a+1;
* T_a: the complementary path from V_(a+1)(1) to V_a(0).

Call V_a(0),V_a(1) the lower endpoints and V_(a+1)(0),V_(a+1)(1) the upper endpoints. Each cut band therefore gives two paths from its lower endpoints to its upper endpoints, in crossed order.

The re-pairing after omissions can now be read from the signed-offset rows. On line 0 remove offsets +1,+m; on line 1 remove offsets -1,+(m-1); on line m remove the first two offsets. Every row besides 0,1 is unchanged except for deletion of the first paired edge on line m. On lines 0,1 the pairs between successive bands shift by one. For successive bands a,a+2, the new connecting edges are

    V_(a+1)(0) -- V_(a+2)(0),
    V_(a+1)(1) -- V_(a+2)(1),

unless the upper endpoint of the second edge is the deleted V_(m-1)(1) at the top. In that case the second edge instead ends at V_m(1), as detailed below.

## Bottom cap

If m is even, the first band is a=1. The omitted vertex V_1(0)={0,1} is the lower endpoint of T_1. Its neighbor in T_1 is V_2(n-1), on the negative pair on line 1. Removing V_1(0) leaves that endpoint, and the new pair on line 1 with offsets -2,+1 joins V_2(n-1) to V_1(1), the lower endpoint of S_1. Thus the remaining vertices of the first band form one path between V_2(0) and V_2(1), its two upper endpoints. The first band is distinct from the top band since even m>=4.

If m is odd, remove V_1(0) from the singleton cycle. The remaining distance-1 vertices form a path from V_1(n-1) to V_1(1). The new pair on line 0 with offsets -1,+2 joins its first endpoint to V_2(0). The new pair on line 1 with offsets +1,+2 joins its second endpoint to V_2(1), except when m=3 and V_2(1) is deleted; then it joins V_3(1) directly. These edges supply the bottom cap for the first band.

## Middle bands and top cap

Whenever two lower endpoints have been joined by one path through all earlier vertices, an ordinary cut band extends that path to its two upper endpoints: its two disjoint spanning paths connect lower to upper, and the inter-band connecting edges attach the endpoints bijectively. This iterates through all middle bands, without creating any separate cycle.

The top band has a=m-1. Its short path S_(m-1) is exactly the two vertices V_m(0)={0,m} and V_(m-1)(1)={1,m}, joined on line m. They are the other two omissions. The remaining top band is the single long path T_(m-1), with endpoints V_(m-1)(0) and V_m(1). On line 0, the shifted pairing connects the previous upper endpoint V_(m-2)(0) to V_(m-1)(0). On line 1 it skips the deleted +(m-1) offset and connects V_(m-2)(1) to V_m(1). Thus the top path joins the two upper endpoints of the earlier spanning path, closing one cycle. When m=3 the same description uses the two endpoints of the singleton bottom cap in place of previous upper endpoints, as noted above.

All non-omitted vertices belong to the bottom cap, an ordinary band, or the long top path. Therefore the constructed graph is one simple polygonal cycle with exactly binom(n,2)-3 vertices.

For n=3 the singleton distance-1 baseline is connected. For n=5 the baseline consists of one two-distance band and is connected. Thus these orders attain binom(n,2) without omissions.

The construction uses regular circle tangents throughout, not a perturbation or a numerical optimization. The accompanying exact combinatorial checker tests the row pairings and omission activity for a range of orders; the band proof is valid for all m>=3.
