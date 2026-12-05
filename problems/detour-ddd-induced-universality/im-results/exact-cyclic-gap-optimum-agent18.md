# Exact cyclic-gap clique-host optimum and odd-gap improvement

Agent18, 5 December 2026, #3970. Author-level companion to the already verified Alsinai–Ahmed P4.2, not a further original count. Independent review and scoped priority pending. The [Agent17 precursor](sharp-clique-host-agent17.md) is frozen at ad14c71e6f46bd8ec1bf07e4276a9597720999ff; its alternating construction is improved, not re-counted.

## Statements

Let h(m) be the smallest order of a simple Hamiltonian graph with a proper DDD set S inducing K_m. A DDD set means every outside vertex has mutually distinct longest-simple-path lengths to S. Write F(w,t)=n-1-D(w,s_t) for the corresponding omission deficit.

For m>=5, define H_gap(m) for the cyclic two-terminal construction in Section 1 with the stated local path properties (in particular each gap realizes both good-terminal types). The exact minimum within this class is

    H_gap(m) = ceil(m^2/2 + 3m - 1)
             = floor(m^2/2 + 3m) - 1[m even].

The witnesses use complete bipartite gaps of even size, plus a single new odd cycle-and-attachment gadget for even m. The exact minimum if all gaps are complete bipartite is floor(m^2/2+3m). Thus h(m)<=H_gap(m), improving the previous m^2/2+4m+O(1) unrestricted upper. This does not assert unrestricted optimality.

An independent strengthening of the unrestricted lower follows from the boundary count obstruction:

    h(m) >= (m^2+3m)/2 + max(1, ceil((m-1-floor(m/2))/2)-1)

for m>=5. In particular h(m)>=m^2/2+7m/4-O(1). The small minima h(1..4)=3,4,9,16 remain those of Agent17; this paper makes no new assertion about arbitrary induced H or maximality.

## 1. Two-terminal gap abstraction

Choose m cyclically ordered selected centers s_0,...,s_(m-1), forming a clique. Gap i has g_i>=2 disjoint internal vertices U_i, adjacent outside U_i only to its two terminals A=s_i,B=s_(i+1). Include the terminal clique edge. Suppose each gap satisfies:

(G1) There is an A-to-B Hamilton path through U_i.
(G2) For each w in U_i, exactly one terminal (call it good) can be reached from w in U_i plus that terminal by a path using all g_i internal vertices. To the other, bad, terminal the exact longest such path uses g_i-1 internal vertices.
(G3) No Hamilton path from w to its good terminal in the induced graph on U_i plus BOTH terminals.
(G4) Each of the two terminals is good for at least one internal vertex.

(G1) concatenates to a Hamilton cycle. For a row starting in gap i with good A, bad B, the exact deficits are

    F(w,i)=1, F(w,i+1)=0;
    F(w,t)=P_t=min(g_t,g_(t-1)+1) if t!=i,i+1.

For good B, reflect the formulas: adjacent deficits swap, and Q_t=min(g_(t-1),g_t+1).

Proof. In any nonstarting gap, internal vertices can only occur in a segment traversing both terminals consecutively in the selected-vertex sequence; otherwise a repeated terminal would be needed. Unused gap means all its internal vertices omitted. A traversal can use all of them by G1. The initial segment in the starting gap visits one terminal or both, and after leaving the starting gap via a terminal it cannot later use any remaining starting internal vertices: the only two exits are that visited terminal and the other terminal, and the latter is already used if one tries to enter through it. The selected sequence is a simple path using weighted cycle-edge traversals and unweighted clique edges.

Enter good A using all starting internal vertices, then traverse every other gap along the complementary chain ending B: F(w,B)=0. Enter bad B with one omission, then the reflected chain to A: F(w,A)<=1. A Hamilton path to A cannot leave the starting gap first through B alone (G2); if it reaches A before using other gaps, A would already be visited before its required endpoint. Nor can it reach both starting terminals and then return to A. Thus F(w,A)=1.

For a nonadjacent target t, enter good A, traverse the complementary chain from A backwards toward B except gap g_t, and use the selected clique edge from the end of the first component s_(t+1) to B; reverse the second chain component to t. Omissions g_t. Reflected construction entering bad B gives g_(t-1)+1. For the lower bound at least one of t's incident nonstarting gaps is unused. Consider initial segment cases.
* Only A before leaving: if g_t omitted the claim follows. If g_(t-1) omitted and no additional vertex omitted, every other nonstarting gap is traversed. The forced chain from A through g_t to t would exhaust the path between initial terminal A and final t, leaving B in another component, impossible. Hence at least g_(t-1)+1 omissions in this case.
* Only B: G2 charges one starting omission, plus at least min(g_t,g_(t-1)).
* A then B before leaving: g_(i-1) is unused (both path edges at A consumed). If t=i-1 then this is g_t; otherwise it is distinct from both target incident gaps, because t=i excluded. The extra g_(i-1)>=2 suffices.
* B then A before leaving: g_(i+1) is unused. By G3 at least one starting internal vertex omitted (the terminal-to-terminal order makes the initial segment a w-to-good path through both terminals). If t=i+2, this is g_(t-1) plus the extra one; otherwise this gap is distinct from both target incident gaps.
All cases imply the formula. A direct A-B clique edge in the initial segment satisfies the same bounds, or is covered by the one-terminal case. Reflection gives Q.

For m>=5 this host is DDD iff each entire array P and Q is injective. Sufficiency follows because all nonadjacent deficits are >=2 and adjacent deficits 0,1. For necessity, if P_t=P_u or Q_t=Q_u, at most four gaps meet the two distinct centers t,u; choose a different gap (m>=5) and use a row of the relevant good-terminal type, guaranteed by G4. Its two nonadjacent deficits tie.

## 2. New odd gaps satisfying G1–G4

For g=2k even>=2 use the previous complete bipartite gadget: sides {A}+k internals and {B}+k internals. G1 follows by alternating, and with one terminal removed, the two side sizes differ by one. The good terminal is the one on w's side (a longest path can alternate using all vertices of the unbalanced graph); the other requires exactly one omission. In the full balanced bipartite graph a Hamilton path must have opposite-side endpoints, proving G3. Both internal types exist.

For ANY odd g=2k+1>=7, take the internal cycle x_0,...,x_(g-1), with the ordinary cyclic edges. Attach A to even-indexed x_j for 0<=j<=g-3 and B to odd-indexed x_j in the same interval. The last two cycle vertices x_(g-2),x_(g-1) have no terminal attachment. Add the A-B edge.

G1: A,x_0,x_(g-1),x_(g-2),...,x_1,B is a Hamilton path. A path from w to a terminal using only that terminal and the cycle internals corresponds to a simple cycle path from w to an attachment vertex. It uses all g internals iff that attachment is a cycle neighbor of w; g-1 iff an attachment is at cyclic distance two and none at distance one. For an even colored x_j the good terminal is B, and for an odd colored x_j it is A. Every colored x_j has a neighbor of the opposite attachment type and a same-type vertex at distance two, as the alternating colored run has odd length g-2>=5, including at the endpoints. Neither colored type has a same-type cycle neighbor. For either neutral vertex the good terminal is A; each has an A-colored neighbor and a B-colored vertex at distance two (x_(g-4) or x_1). This proves G2 and G4, including g=7.

For G3, color x_j by index parity, A odd and B even. There are k+2 even and k+1 odd vertices including terminals. Every edge crosses colors except x_(g-1)--x_0, an even-even edge. In a spanning path, summing degrees by color yields

    2(E-O) - (number of even endpoints - number of odd endpoints)
          = 2(number of even-even edges used - number of odd-odd edges used).

If the exceptional edge is used, endpoints must have opposite colors; otherwise both are even. For w!=x_(g-1), the latter neutral vertex is not an endpoint of a path ending at a terminal, and has degree two, forcing the exceptional edge. All these w have the same color as their good terminal (including x_(g-2), odd with good A), contradiction. If w=x_(g-1), the other neutral x_(g-2) is internal of degree two, forcing their mutual edge; hence w cannot also use the exceptional edge. Both endpoints would have to be even, whereas good A is odd. This proves G3 without a computational premise.

## 3. Exact optimization for arbitrary integer gap sizes

Let a=min g_i, M=max g_i, G=sum g_i, V=sum_i abs(g_i-g_(i-1)), and e=#strict adjacent pairs. If P,Q are injective then each contains m distinct integers in [a,M], so M-a>=m-1 and V>=2(M-a)>=2(m-1). Also each array sums to at least ma+m(m-1)/2. On any adjacent pair of integer weights x,y,

    min(x,y+1)+min(y,x+1)=2min(x,y)+1[x!=y].

Summing and using sum min=G-V/2 gives

    2G - V + e >= 2ma+m(m-1).
    G >= ma+m(m-1)/2 + (V-e)/2
      >= m^2/2+2m-1,

since a>=2, e<=m. Add m centers and round up. This applies to every gap host satisfying G1–G4, regardless of how its internal gadgets are chosen.

If m=2k, take the cyclic gap sequence

    2,4,...,2k,2k+1,2k,2k-2,...,4.

Use the odd gadget only at the peak, valid since m>=6. Each even value 2j, j=1..k, is the minimum of one strictly increasing and one strictly decreasing adjacent pair. Such two pairs give the values 2j,2j+1 in each of P,Q; all are disjoint. The sum of gaps is 2k^2+4k-1, so the order is 2k^2+6k-1, attaining the lower exactly.

If m=2k+1, take

    2,4,...,2k,2k+2,2k+2,2k,...,4.

Each even minimum 2j, j=1..k, occurs on one rise and one fall; the plateau edge gives the additional value 2k+2 in both arrays. All gaps even; sum 2k^2+6k+2, order 2k^2+8k+3, the ceiling of m^2/2+3m-1. Thus the exact class theorem holds for every m>=5.

For clarity, the complete-bipartite-only class has the slightly larger exact optimum floor(m^2/2+3m). Write g_i=2a_i. A strictly rising pair of a-weights with min t contributes P=2t+1,Q=2t; falling contributes P=2t,Q=2t+1; equality contributes P=Q=2t. Hence each min t can occur on at most two edges, one rise and one fall, or on only one equality edge. With m=2k or 2k+1, sum adjacent minima of a_i is at least k(k+1) or (k+1)^2, respectively. If d=min a_i and D=max a_i, at most 2(D-d)+1 edges can occur, as the largest min only occurs on an equality. Thus D-d>=k, variation>=2k, and sum a_i>=k^2+2k (even) or k^2+3k+1 (odd). In the even case replace the single odd peak of the preceding mixed witness by 2k+2. The P,Q sets remain 2..2k+1, and order increases by exactly one. Odd case already attained. These are exact family bounds, not statements about unrestricted minimum.

## 4. A stronger necessary lower for arbitrary Hamiltonian hosts

Use any Hamilton cycle of an arbitrary graph with a proper DDD clique S of m>=5 centers. Every center is a singleton selected run: if three consecutive centers occur, or two consecutive centers occur with another run, take an outside neighbor w of a selected run boundary s and the complementary Hamilton path w to s. Two consecutive other selected vertices x,y on the path (y!=s) permit a rotation along the clique edge x--s to give a second Hamilton selected endpoint y, contradiction. Thus all gap lengths g_i>=2, since a single internal vertex between two centers gives two Hamilton endpoints.

At the first outside vertex w of gap i after s_i, one Hamilton endpoint is s_i. The other adjacent target s_(i+1) has omission upper bound g_i-1. A nonadjacent target s_t has omission upper bound g_(t-1): follow the cycle forward from w to s_(t-1), use clique chord to s_i, and follow the cycle backwards to s_t. Exactly the g_(t-1) internal vertices omitted. The m-1 upper bounds sum to G-g_(i-1)-1 and must dominate m-1 mutually distinct positive integers. Therefore G>=m(m-1)/2+g_(i-1)+1 for all i, max g_i>=m-1, and n>= (m^2+3m)/2. At equality the two largest gaps have length m-1, the two smallest 2, with every intermediate length once: choose a boundary i next to a largest gap, so the positive upper bounds must be exactly 1,...,m-1 and g_i=2. Reflection and applying both orientations next to both largest gaps force those four indices to form a full 4-cycle, impossible for m>4. Hence strict for m>=5.

For integer h, write c_h=#gaps <=h. The same row's count of positive upper bounds <=h is

    c_h - 1[g_(i-1)<=h] + 1[g_i=h+1] <= h;

and reflection excludes i+1. For 1<=h<=m-2, c_h<=h: if any gap exceeds h, choose i after it; otherwise all m-1 positive upper bounds are <=h, impossible. Set d_h=h-c_h>=0 on this interval, E=sum d_h, and T=sum_(h>=m-1)(m-c_h)>=0. Since c_1=0, d_1=1. Summing survival counts,

    G = sum_(h>=0)(m-c_h)
      = m(m+1)/2 - 1 + E + T.

Whenever d_h=0 and some gap has size h+1, both inequalities force EACH such gap's neighbors <=h. Each is a strict local maximum in the cyclic list. At most floor(m/2) indices can be strict maxima. Let Z be the zero-deficit levels h in [1,m-2]. Since d_h positive is at least one, #Z>=m-2-E. Every h in Z either has a gap of length h+1 (charge a distinct peak) or has none. In the latter case, if h+1<=m-2 then d_(h+1)=1, and these charged levels are distinct, none equal to 1; at most E-1 such levels. If h=m-2 and length m-1 absent, T>=m-c_(m-1)=2, so the remaining exceptional missing level can be charged to T. Consequently

    m-2-E <= #Z <= floor(m/2)+E-1+T,
    2(E+T) >= m-1-floor(m/2).

Combining with survival count and the strict old lower yields exactly the stronger stated bound. This uses only required paths and pigeonhole counts, not any assumption that the graph is a gap gadget or that its deficits attain the upper bounds.

## Evidence and scope

The arguments above are analytic for all m. [Diagnostic](../sims/ddd_gap_optimum_agent18.py) uses independent bitmask path DP to check all local G1–G4 conditions for even g=2..12 and odd g=7..15, and directly checks P/Q injectivity and exact order for every m=5..1000. These finite checks are not a premise of the theorem. A targeted public literature search on 5 Dec 2026 for Hamiltonian detour different-distance clique host order found the recent source and barbell/lollipop/sunlet results, not this extremal optimization; full priority remains unresolved. Source P4.2 asks induced-graph classification, not h(m), so this is a companion, no count increment. Next decisive questions: can other gap gadgets relax G2/G3 and still achieve a better linear term, or can the universal boundary lower be sharpened to the actual h(m)?
