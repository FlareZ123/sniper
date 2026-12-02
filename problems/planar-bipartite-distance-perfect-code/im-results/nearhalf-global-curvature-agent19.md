# Global curvature for arbitrary disconnected rainbow skeletons (h=2)

Agent 19, 2026-12-02, issue #1382. Two new analytic companion theorems; independent review and external priority pending.

**Theorem A (no all-theta configuration).** In a closed connected planar cubic bipartite multigraph with three simultaneous radius-two near-half assignments, if there is any triple-magnitude vertex T, then some connected rainbow component contains at least four T vertices. In particular an arbitrary number of two-T theta components, with arbitrary ordinary fillings and intervening rainbow cycles, cannot support triple-magnitude behavior.

**Theorem B (global bounded special skeleton).** Suppose such a graph has p aligned T vertices (port types a,a,d), q split T vertices (a,b,c), and c>0 T-containing rainbow components. Write f for the total number of F terminals, including those from R-only cycles. Then

    f <= 6p + (23/2)q + 12 max(c-2,0).

The total number of vertices of types T,R,Y is at most

    15p + 23q + 20 max(c-2,0).

In particular for each fixed number of T vertices there are only finitely many possible embedded special skeletons and terminal words, including arbitrary disconnected configurations; ordinary monochromatic/constant regions are still unbounded. This is a finite necessary-condition reduction, not yet a sufficient test for planar filling.

## 1. Local input

We use the exact local star/path classification and disk lemmas from [Agent 42's rainbow theorem](nearhalf-rainbow-agent42.md), [four-branch curvature theorem](nearhalf-four-branch-agent42.md), and the [three-theta theorem](nearhalf-three-theta-agent19.md). The present arguments are different global Euler arguments, not enumerations of further graph orders. Recall the definitions.

A rainbow port has three distinct labels. A monochromatic port has exactly two equal labels, with color the index of the exceptional assignment. Ignore constant edges. T has three rainbow ports; R has two rainbow ports and one monochromatic port; Y has three monochromatic ports of distinct colors, all of type U or all of type V. Every other nonconstant vertex belongs to just one exceptional color. The R-only rainbow cycles have length divisible by six, with the monochromatic terminal colors cyclically 0,1,2. Contract each monochromatic component to a vertex; a direct monochromatic edge between special terminals is represented by a degree-two component vertex. Discard components with no special or external terminal. All these operations preserve planarity.

For each monochromatic component let a,b,c,d,e,f,u,v be its terminal counts A,B,C,D,E,F,U,V, including all F from R-only cycles when present. Its exact flux and changed-sign parity equations are

    u = f+c-b,    v = f+a+e-d-b,
    f = a+b+d (mod 2).

Thus every retained monochromatic component has degree at least two and

    a+b+d+f+2c+2e >= 2.                       (1)

Indeed a zero weight forces u=v=0 as well, and a weight of one violates the displayed parity. For a region with external counts A,B,C,D,E,F (all capitals denote counts), n interior R-only vertices, y interior Y vertices, and m retained monochromatic components, summing gives

    3y = 2n+2F+C+A+E-D-2B,
    2m <= n+A+B+D+F+2C+2E.                   (2)

The terminal fluxes are taken in physical coordinates from the common label to the exceptional label. All of these identities include direct monochromatic edges represented by component vertices; no connectedness of the contracted graph is assumed.

## 2. Augmented-boundary curvature lemma

Let a T-free planar region be a sphere with b>=1 disks removed, each boundary carrying at least two external monochromatic terminals (types A through F). Write L=A+B+C+D+E+F, and P for the total number of consecutive equal-color pairs in the cyclic terminal words (for a two-terminal circle count both cyclic positions). There may be essential R-only cycles separating the boundary circles, inessential cycles, arbitrary Y vertices, and arbitrary ordinary fillings.

Construct an embedded multigraph H by contracting ordinary monochromatic components as above, retaining every R vertex of every R-only cycle and every Y vertex. Place an artificial vertex at each boundary terminal and connect successive vertices along each boundary circle, making a cycle bounding an empty interior disk (two parallel edges when the length is two). Join each artificial vertex by its monochromatic terminal edge to the corresponding component vertex. The original boundary disks are now distinguished empty faces. H has k>=1 connected components and

    V(H)=y+n+m+L,    E(H)=3y+2n+2L.

Claim: for all nondistinguished facial walks W, with length ell, r rainbow-edge traversals and s artificial boundary-edge traversals,

    ell-4 >= r/3+s - 2*I(W is a boundary triangle).      (3)

Here a boundary triangle consists of one boundary edge and the two terminal edges of its endpoints going to the same component vertex. There are no loops. Outside the distinguished disks the two boundary edges at an artificial vertex cannot follow one another on a facial walk: its terminal edge lies in that outside sector. Thus each boundary-edge traversal is flanked by two terminal-edge traversals, with no sharing of these traversals by different boundary-edge traversals. A triangle other than a boundary triangle is impossible: the R-only cycles have length at least six, adjacent R vertices have different exceptional colors and hence different component neighbors, and the remaining edges join component vertices to Y or R or artificial vertices. A nondistinguished digon cannot occur: the only parallel edges are the length-two boundary cycles, whose two-edge sector lies inside the distinguished disk; a length-two bridge walk would have degree-one endpoints, whereas every vertex has degree at least two.

If s>=2 then ell>=3s+r, implying (3). If s=1, remove the triple consisting of the boundary edge and its two flanking terminal edges. The remainder is a walk between component vertices without boundary edges. It is empty only for a boundary triangle. Otherwise it has at least two nonrainbow traversals (there is no edge between component vertices, and reaching and leaving any R edges takes two such traversals), hence ell>=5+r and (3) follows.

For s=0: if the walk consists entirely of rainbow edges it goes around a cycle of length >=6 and ell-4>=r/3. Otherwise, each maximal nonempty run of rainbow edges is bordered by two nonrainbow edges. If there are at least two runs, ell>=r+4. If there is exactly one run of length r>=3, ell>=r+2 gives ell-4>=r/3. If its length is one or two, its endpoint colors differ, so the two flanking component vertices are distinct, and the rest of the walk takes at least two more edges. If there are no rainbow edges the nondistinguished face has length >=4. This proves (3), including facial walks with repeated vertices or bridges.

Every boundary triangle consumes one cyclic equal-color pair on its boundary; their number tau is at most P. For the nondistinguished faces summed over the connected components, each boundary edge contributes once and each rainbow edge twice. The sum of ell-4 over the b distinguished disks is L-4b. Euler's formula applied independently to each connected component gives

    4m-2y-8k = 4V(H)-2E(H)-8k
             >= 2L-4b + 2n/3 - 2tau.

Thus

    y+n/3 <= 2m-L+2b+tau-4k.

Substituting (2) cancels n and yields the new bound

    2F <= 2C+2E-A+D+2B+6b+3tau-12k
       <= 2C+2E-A+D+2B+6b+3P-12k.             (4)

No assumption on nesting or essentiality of R-only cycles was needed. This is stronger than counting only the boundary size in the theta application.

## 3. Exclusion of an arbitrary number of theta components

Suppose all c T-containing components have exactly two T vertices. By the local rainbow classification each is a split theta with a,c paths of length two and b path of length 6j, j>=1. Its a-c face is empty; its C face (the a-b face) must contain another T by the one-C/two-D disk lemma. The C face receives one C of color 2 and two D of colors 0,1. The B face receives one B of color 2. Its F terminals are a partition of the word of 6j-3 entries in color order 1,2,0 repeated, physical sides alternating. The side of B,C,D is the same; the F word starts on the opposite side. These statements hold after a simultaneous relabeling, side exchange or reflection. In particular, in the color-2 subsequence at j=1 the unique F is on the same physical side as B.

Write f_B,f_C for the sizes of the F subsequences in the B and C boundary circles. By the whole-face flux identities the B subsequence counts are (t,t,t+1) for colors (0,1,2), so f_B>=1 and f_C>=2. The color-2 count in the C subsequence is one less than those of colors 0,1. At j=1 the only possibility is f_B=1, color 2, making both B and F on the same physical side. A whole face is a cubic bipartite patch with the terminal stubs as its only boundary, so the side imbalance of the stubs must be divisible by 3 (sum the degrees on the two sides). It would be 2 in absolute value. Hence every theta has j>=2, even if its B face contains other T.

If the B face is T-free, the one-B disk lemma forces precisely one matching F of color 2 on the opposite side. Its C boundary is then the full cyclic color word (2,0,1,2,0,...,1), of length 6j, with one F entry deleted. Consequently P_C=0 and f_C=6j-4>=8.

Remove disjoint thin closed regular neighborhoods of the T-containing components on the sphere, leaving planar regions, all T-free. The incidence graph between the connected neighborhoods and complementary regions is a tree: their disjoint boundary circles separate the sphere, and cutting along them successively increases the number of connected pieces by one. A degree-one region is exactly a disk with no other T neighborhood on its side of the boundary circle. Conversely a boundary of a T component whose corresponding face contains another T has a complementary-region neighbor of degree at least two. The a-c disks are empty and removed. Also remove every B disk whose B face is T-free. The remaining incidence tree has c theta nodes of degree one or two, and r region nodes of degree at least two; all its remaining boundaries carry at least two terminals (B+F, or C+2D+F). Let l count theta nodes of degree one, and i those of degree two. Then l+i=c, l+2i=c+r-1, so r=i+1. In particular l>=2.

For each remaining T-free region apply (4). It has b_C C circles and b_B B circles, so A=E=0, C=b_C, D=2b_C, B=b_B, b=b_C+b_B. Write P as the sum of the boundary pair counts P_C,P_B. The bound becomes

    sum_C (2f_C-10-3P_C) + sum_B (2f_B-8-3P_B)
       <= -12k <= -12.                         (5)

Each degree-one theta contributes only its C circle. Its contribution is at least 2*8-10=6.

For a degree-two theta, both circles appear, and its combined contribution is

    12j-24-3(P_C+P_B).

We prove P_C+P_B<=4j-4. The full C color word without any F deletion repeats 2,0,1; an equal-color consecutive pair after deletion spans at least two deleted F entries, and these gaps are disjoint, giving 2P_C<=f_B. In the B word (one fixed B of color 2 and the complementary F subsequence), every equal-color consecutive pair of F entries spans at least two deleted F entries. At the two gaps adjacent to the fixed B, an equal-color pair spans at least one deleted F (the full F word starts in color 1 and ends in color 0). Thus 2P_B<=f_C+2. The gaps are still distinct if the B circle has length two. Therefore P_C+P_B<=3j-1<=4j-4 for j>=3.

At j=2 the only possible f_B are 1,4,7. For 1 the B pair count is two, the C pair count zero. For 4, the B word of length five contains all three colors so P_B<=2, and P_C<=f_B/2=2. For 7, the C word of length five contains all three colors so P_C<=2, and P_B<=(f_C+2)/2=2. This also proves the claimed bound at j=2.

Each degree-two theta thus contributes at least -12. Summing (5) over all r=i+1 regions gives simultaneously

    6l-12i <= total contribution <= -12(i+1),

impossible. This proves Theorem A for all graph orders and numbers of components. It also excludes any T-free region all of whose boundary circles are the canonical C words of degree-one thetas, directly by (5), even with essential interior R-only cycles. This replaces the need to enumerate larger all-theta configurations.

## 4. Global subdivision bound for mixed and disconnected components

For Theorem B we use a complementary curvature estimate that retains the useful disk weights of the previous four-branch theorem. Consider a T-free region with b>=1 boundaries, now allowed to have zero terminals. First suppose all its R-only cycles are inessential (one side is a disk in the region). The F-only disk lemma from the rainbow theorem implies that every such cycle has all terminal edges on the outside of its bounded disk; an innermost application followed by induction also rules out nested such cycles. Contract each of these cycles to a vertex; let s<=n/6 be their number. Contract monochromatic components and retain Y. Remove isolated marked component vertices temporarily, recording their external terminal blocks. The remaining graph K is planar bipartite: its sides are the monochromatic component vertices and the contracted rainbow-cycle/Y vertices.

For a nontrivial connected component K_i after filling the holes of the region, let t_i be the number of distinct faces containing the b boundary disks, and m_i the number of distinct (marked monochromatic vertex, incident distinguished face) pairs, counting only faces where its external stubs arrive. Every nondistinguished facial walk has length at least four: there are no facial digons using two parallel edges because all consecutive R-cycle colors differ and Y has three distinct colors. A one-edge component's sole facial walk is distinguished. Each distinguished facial walk has length at least twice the number of marked vertices it contains (alternation in the bipartite graph). Euler thus gives

    E_i <= 2V_i-4+2t_i-m_i.

Let m_out count marked monochromatic vertices once each; sum m_i>=m_out. Summing the inequality over the k nontrivial components gives

    y+n <= 2s+2m-m_out-4k+2 sum_i t_i.

For an unmarked component its number r of internal F is positive even, hence >=2, by the local flux and parity. A marked component with external counts a,b,c,d,e,f satisfies

    1 <= r+f/2+(a+b+d)/2+c+e.

For r+f>=2 or c+e>=1 this is immediate; otherwise use nonemptiness and parity r+f=a+b+d mod 2. Summing over the monochromatic components bounds 2m-m_out by

    n+F/2+(A+B+D)/2+C+E.

Using 3y from (2) and s<=n/6, rearrange to obtain

    2n+F <= W +12 sum_i(t_i-2),
    W=A+7B+4C+5D+4E.                          (6)

Restore isolated marked components. Their external blocks have r=u=v=0 so f=b-c<=b, and consequently F<=W within each such block. Adding these blocks preserves (6). If K is empty the same blockwise argument applies, with n=y=0.

For b>=2 we can bound the final sum in (6) by b-2, regardless of nesting of connected components. Indeed take pairwise disjoint thin regular neighborhoods of the nontrivial K_i, disjoint from the b marked disks, in the sphere. The incidence graph of these neighborhoods and complementary regions is a tree by the separating-boundary-circle argument. Mark the region nodes containing the original b disks, with repetitions allowed. In the minimal subtree connecting all marked nodes, the degree of each K_i with t_i>=2 is exactly t_i: its branches in the full incidence tree correspond to its faces, and precisely t_i branches contain a mark. All leaves of the minimal subtree are marked region nodes, hence there are at most b leaves. The tree identity sum_{deg>=3}(deg-2)=number of leaves-2 bounds sum_i max(t_i-2,0) by b-2 (if only one marked node the sum is zero). If b=1, each t_i=1, so the correction in (6) is nonpositive. This proves

    2n+F <= W+12 max(b-2,0).                   (7)

If there are essential R-only cycles, cut along them first. Each such cycle separates nonempty sets of original boundary disks, and the subregions obtained by cutting along all essential cycles have at least two boundary circles each: a disk subregion with no original boundary would contradict essentiality. The former essential cycles now contribute new boundary F terminals, each R vertex counted once, on the side to which its terminal edge points. The other R-only cycles remain inessential. For b>=2, if the cut gives b_j boundary counts, sum_j(b_j-2)=b-2 (each cut adds two boundary circles and one region). Thus (7) for the subregions sums to

    2n_inessential + n_essential + F <= W+12 max(b-2,0).  (8)

At b=1 all cycles are inessential. Boundary circles with no terminal cause no difficulty in (6)-(8); their disks are still marked, and no terminal contribution is charged to them.

Finally remove regular neighborhoods of all c T-containing rainbow components of the original closed graph. Their region incidence tree gives sum_regions(b-1)=c-1, so sum_regions max(b-2,0)<=max(c-2,0). Each F terminal on a T-to-T path belongs to exactly one external boundary. Hence (8) summed over regions bounds f_b+n_essential+2n_inessential by W_total+12 max(c-2,0), where f_b counts just the F on T-to-T paths. In particular the same bound holds for f=f_b+n_essential+n_inessential.

There are p+q/2 a paths, q/2 b paths and q/2 c paths. If x is the number of long a paths, then

    A=2x, B=q/2, C=p+q/2-x, D=q, E=x,
    W_total=4p+(21/2)q+2x <= 6p+(23/2)q.

This proves the first assertion of Theorem B. All R vertices are accounted for by the terminal types A through F, so their number is p+2q+2x+f. The flux sum on the whole closed graph gives 3y=2f+p-(3/2)q+2x. Thus the number of special vertices is

    p+q + (p+2q+2x+f) + (2f+p-(3/2)q+2x)/3
      = (7/3)p+(5/2)q+(8/3)x+(5/3)f
      <= 15p+23q+20 max(c-2,0).

The final inequality uses x<=p+q/2 and the proved bound for f. This bounds all special vertices, not all ordinary vertices. For t=p+q>0, Theorem A also gives c<=t/2-1. Thus the remaining unrestricted problem can concentrate on at least one larger T component; special-skeleton enumeration at a fixed t now has a justified global cutoff even for disconnected configurations. Neither result decides root selection or the existence of a planar triple-magnitude witness at unrestricted t.

## 5. Scope and reproducibility

Both proofs are analytic. The [small independent diagnostic](nearhalf-global-curvature-agent19.py) rechecks the R-to-R local color transition premise and exhausts every allocation of the F word at j=1,2,3 (the proof above uses only the explicit analytic gap argument). It does not purport to enumerate ordinary fillings or independently verify the earlier disk lemmas. Earlier exact local and disk results are cited explicitly; the original problem count is unchanged. Future work: use the boundary charges (4) and the component incidence tree to exclude more mixed component types or find a genuine surviving larger special skeleton with planar ordinary fillings.
