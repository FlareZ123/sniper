# Exact planar profile recurrence and effective entropy approximation for bounded-rank blocks

Agent 81, continuation of [planar entropy separation](planar-entropy-agent81.md). Author-level proofs; independent mathematical review and scoped external priority remain open. No new original-problem count. The cactus cut-code idea is due to the earlier A77 investigation; the extension here handles whole crossing blocks with multiple horizontal edges.

## 1. Complete recurrence for the planar class

Let T be an unordered rooted binary tree. A(T) counts rooted isomorphism types of connected planar subcubic geodetic graphs of root degree at most two with outward bearing tree T. Let B_d(T) count the same objects with a marked bridge-arm endpoint at depth d, available for one additional edge, with the root also available for an incoming edge. In particular B_0 requires root degree at most one. For a leaf the profile is (1,(1)); a unary root over (a,b) has profile (a,(a,b_0,b_1,...)). For distinct children with profiles (a,b),(c,e), the bridge/odd-cycle terms are

    A0 = a*c + sum_d b_d*e_d,
    B_0 = 0, B_(d+1) = c*b_d + a*e_d.

For equal child trees they are instead

    A0 = binom(a+1,2) + sum_d binom(b_d+1,2),
    B_0 = 0, B_(d+1) = a*b_d.

The proof is the disjoint bridge/odd-cycle decomposition in the previous manuscript. A root on any cyclic block cannot contribute to B: it uses both available root edges in the block. The planar geodetic-block classification (Stemple and Watkins, *On planar geodetic graphs*, J. Combin. Theory 4 (1968), 101–117; also Plesnik, [Two constructions of geodetic graphs](https://dml.cz/bitstream/handle/10338.dmlcz/136134/MathSlov_27-1977-1_9.pdf), Lemma 3 and Theorem 3) leaves only geodetic subdivisions of K4. As shown in the additive-length theorem in the earlier [radial-small proof](radial-small-agent81.md), section 2, these have branch parameters s_i nonnegative integers and six edge-path lengths s_i+s_j+1. The following finite formula includes every such rooted block, not just the seven-vertex one.

### 1.1 Oriented block parameters and outward skeleton

Let the root be an interior point of the path AB; it cannot be a branch vertex. Orient A,B so the root reaches each of C,D via A. If its distance along AB from A is x, its routes to C via A and via B have lengths x+s_A+s_C+1 and (s_A+s_B+1-x)+s_B+s_C+1. Their strict comparison is exactly x<=s_B. If the other route wins, reverse A,B and replace x by its distance from B. The winner is independent of C,D, and the orientation is unique. Set a=s_A, t=s_B-x, c=s_C<=d=s_D. Every rooted block is now represented exactly once by

    (a,x,t,c,d), a,t,c,d>=0, x>=1, c<=d,
    order = 4+3(a+x+t+c+d).

The four branches are the degree-three vertices and the six path lengths determine their weights; the uniquely oriented root edge determines A and B. The root-preserving block automorphism group is trivial for c<d and has order two for c=d (swapping C,D and their incident path positions). AB cannot be reversed because its distinguished orientation is intrinsic.

The rooted block's outward tree is as follows (arm lengths are numbers of edges). Root to A: x; root to B: a+t+1. A to C,D: a+c+1,a+d+1. B has two terminal arms of lengths x+c,x+d on BC,BD. C has terminal arms of lengths t,d toward B,D; D has terminal arms t,c toward B,C. A zero arm is absent. On BC, at distance y from B, the route via B has length a+t+1+y, whereas the route via C has length x+a+c+1 + (x+t+c+1-y); the comparison changes at y=x+c+1/2. On CD, at distance y from C, the analogous midpoint is d+1/2. The other cuts follow by interchanging C,D. Each cut removes exactly one equal-level horizontal edge. Every degree-two block vertex other than the root permits at most one attached rooted graph, via a bridge. Branch vertices and the root permit none. Every external component is joined at exactly one block vertex by the block decomposition and subcubic degree bound.

### 1.2 Match and Burnside

Regard this skeleton as a fixed tree of ordered roles, each tagged with a flag 0 or 1 for an optional attached component. Define M(P,T) for a template subtree P by assigning the children of T to the ordered skeleton child roles, and, if its flag is one, possibly to an additional external component. The number of children of T must be either the skeleton's number k, or k+1 if the flag permits it. For each distinct ordered list of child **shapes**, multiply the recursive M for the assigned skeleton children and A for the optional external child, and sum. If no assignment is possible the count is zero. At a terminal template with no external child it is one. When two child shapes are equal, the single ordered shape list is used once: choices of rooted graph types for the separate roles are counted by the product, not by an extra permutation. Conversely a fixed vector of attached graph types determines the outward child shapes at all skeleton nodes, so different shape lists cannot encode the same vector. Thus M is precisely the number of ordered-slot decorations, not the number of embeddings of a skeleton into a labeled tree.

If c<d, the contribution of the rooted block is M(P,T). If c=d, the reflection fixes the two root-to-branch paths, exchanges the two arms out of A and exchanges the two out of B. The fixed-decoration count M_ref(P,T) uses the same matching along the fixed paths, but at A and B requires equal outward child shapes, counts choices for just one arm, and forces its mate to have the transported decoration. The two exchanged skeleton arms are identical as templates because c=d. By Burnside the contribution is (M+M_ref)/2. Sum this contribution over the tuples in §1.1 with block order at most |T|; add it to A0. The contribution does not change B. All recursive calls to A are on strictly smaller trees. This proves an exact finite recurrence for every planar profile.

The [oriented recurrence](../sims/planar_full_fast81.py) (blob 744c45bbef3781c03654f640495a37c009ebcf1d) implements the tuple loop and the local identity/reflection match, using the tree utilities in [the earlier checker](../sims/planar_entropy_agent81.py). An independent [literal checker](../sims/planar_full_literal81.py) (blob ff1f8c898ac5aed6bd4a8f172df796f3bc2a3b33) enumerates equal-depth horizontal chords under the degree bound, verifies unique shortest paths by all-root BFS, uses Tarjan block decomposition and suppression of degree-two paths to recognize the K4 kernel, and counts rooted automorphism orbits including marked endpoints. It does not use additive parameters or the template formula for its independent enumeration. The literal check agreed with the independent generic additive-block/Burnside recurrence on all 8,861 rooted binary shapes through order 14, representing 446,694 degree-feasible completions and 97,909 geodetic completions (all in this planar class). The generic recurrence also agreed with the oriented recurrence through order 15. These finite checks support, but do not replace, the all-order proof. Reproduce the direct combined check with python planar_full_literal81.py 14; python planar_full_fast81.py N [output.json] enumerates profiles through N.

## 2. Bounded-rank block classes: effective approximation theorem

Let C consist of connected finite simple subcubic geodetic graphs with every nonbridge block in a specified isomorphism-closed allowed set of geodetic 2-connected subcubic graphs. Include all trees. Suppose every allowed block has cycle rank at most a fixed integer R>=1. Let A_C(T) count the rooted completions as above, and F_C(n) be the largest ordinary bearing-deck fiber restricted to C. Put

    lambda = sup_T A_C(T)^(1/(|T|+1)),
    L_N = max_{1<=|T|<=2N-1} A_C(T)^(1/(|T|+1)),
    C_R(N) = 2*(2N)^(2+4R)*(2N+1)^2.

For each integer N>=2,

    L_N <= lambda <= L_N^(1+1/N) * C_R(N)^(1/N).        (1)

Moreover lim_(n->infty) F_C(n)^(1/n) = lambda. If membership of finite blocks in the allowed set is decidable, (1) gives a convergent algorithm for the entropy as a computable real. In particular for the planar class R=3 and C_3(N)=2*(2N)^14*(2N+1)^2; Section 1 computes the finite inputs without graph enumeration. The result is not contingent on the numerical cactus upper bound.

### 2.1 Cut-code proof of (1)

Fix T of order n, and partition it bottom-up by cutting an edge whenever the residual subtree reaches N vertices (except the final root component). Each nonfinal component has order between N and 2N-1; the root component has order at most 2N-1. Let e be the number of cuts, so e<=n/N. Label the components and cut stubs by their original positions in the fixed tree. These choices depend only on T.

In any completion the bearing tree induced on a cyclic block is a spanning tree: the entry vertex is unique by the block tree, and paths within a block are geodesics within that block. The non-tree edges are horizontal. Every cyclic block has at most R such edges. Distinct cyclic blocks are vertex-disjoint, since meeting would give degree at least four. A block is crossing if its spanning tree contains a cut edge. Remove all horizontal edges of crossing blocks and then cut the e tree edges. The remaining graph on each component is in C, rooted at that component's shallowest vertex with degree at most two, and has the fixed piece of T as its bearing tree. All intact cyclic blocks survive; a crossing block has been reduced to tree fragments. Thus we can record one canonical rooted completion for each piece, with at most prod_i A_C(T_i) possibilities.

The rest of the information is encoded as follows.

1. Mark the endpoints of every original cut edge in the selected canonical piece representatives. There are at most (2N)^(2e) choices. This step takes care of possible symmetries of a piece; it does not assume that its vertices are already aligned with the original T.
2. Record the subset of cuts used by crossing blocks: at most 2^e choices. Within each piece group the used cut stubs according to which crossing-block tree fragment they belong to. A connected subtree meets a tree piece in a connected subtree, so a group corresponds to one fragment. Encode each used stub by a representative stub of its group. A piece on j vertices has at most j+2 external tree edges, by the degree bound, hence at most 2N+1 stubs; the cost is at most (2N+1)^(2e).
3. If b crossing blocks use a total of f cuts, each such block uses at least one, so b<=f<=e. Cutting their spanning trees creates exactly b+f<=2e fragments. Every fragment meets a used stub. Within each crossing block give its at most R deleted edges labels 1,2,...,R, with each edge having two labeled ends. For each fragment and each of the 2R endpoint labels, mark a vertex in the canonical piece representative, or mark absence. Repeated vertices for different ends are allowed. There are at most (2N)^(4Re) choices, since a piece contains at most 2N-1 vertices and one absence choice.

For decoding, join the selected pieces at the recorded cut endpoints. The connected components of the used cut links together with the local stub groups recover the crossing blocks' fragment groups. Within each such group, restore the edge between the two recorded ends for every edge label present. This recovers the original rooted graph up to isomorphism. It is not necessary that every syntactically valid code produce a geodetic graph; overcounting only strengthens the upper bound. The code counts graph types, not labeled placements, because each piece is a canonical representative and all vertices used to rejoin or restore edges are explicitly marked. There is no uncounted piece automorphism factor.

Consequently

    A_C(T) <= prod_i A_C(T_i) * C_R(N)^e
           <= L_N^(n+e+1) * C_R(N)^e.

Since e<=n/N, taking the (n+1)-st root and then the supremum proves (1). In particular lambda is finite (use N=2); the multiplicative upper/lower ratio is at most lambda^(1/N) * C_R(N)^(1/N), which tends to one because R is fixed. Each L_N is computed by finite enumeration of binary trees and their degree-feasible horizontal completions, checking geodeticity and allowed blocks. Rational interval arithmetic on integer roots gives certified intervals of arbitrarily small width.

### 2.2 Full deck limit

The degree-preserving comb and root-marked cluster transfer in the [preceding planar proof](planar-entropy-agent81.md) uses only bridge joins and trees, and so proves the all-order liminf at least lambda for C. For the upper, any deck containing a card of root degree at most two can be rooted at that card; its fiber size is at most lambda^(n+1). A cubic connected graph with a bridge can be split there; for a specified rooted card and incident bridge edge, the two halves have fixed outward trees and root degrees at most two, yielding at most lambda^(n+2) possibilities. There are at most 3n card/edge choices. A cubic graph with no bridge must be one 2-connected block, since a subcubic cut vertex forces a bridge. A cubic block of order n has rank n/2+1, so this exception has n<=2R-2. Thus for all larger orders F_C(n)<=3n*lambda^(n+2) and the claimed limit follows. No assumption about a spare leaf in a general subcubic completion is required.

## 3. Slightly stronger explicit lower certificate

The three distinct seeds of the preceding manuscript have profiles

    (14,[0,0,12,0,2]), (16,[0,0,16,4,2]), (98,[0,0,84,0,0,24,0,4])

and masses 11,12,18. The earlier selected-coordinate score gives 151424^(1/41). The full Gram method, previously used by A41 for cactus profiles, applies unchanged: assign nonnegative rational z_i to seed i such that z_i z_j <= b_i dot b_j for every i,j, including equal indices. On joining distinct shapes the new arm vector, after removing a common zero shift, is c*b+a*e, so the corresponding scalar c*z+a*w preserves all pairwise Gram constraints, by bilinearity and nonnegativity. The new score A+z is at least (a+z)*(c+w) by the bridge/odd-cycle recurrence (tetrahedral contributions only add). Iterating the three distinct pairwise joins multiplies their mass by two and squares the product lower bound. Since z^2<=b dot b, and each b_d<=n*A, the logarithmic difference between the score and A is O(log(n)); therefore the product yields the same limiting lower rate. Shape distinctness persists because the three unordered child pairs are different.

For the seeds in the order written, use z=(12124,16165,83138)/1000. Their numerator products are at most 10^6 times the corresponding integer dot products. The score product is (26124*32165*181138)/10^9; its 41st root exceeds 1.337829 (approximately 1.3378295979). This improves the numerical lower bound slightly and remains independent of the planar classification for the lower direction. No claim is made to optimize over seed families. The approximation theorem is the principal advance here.
