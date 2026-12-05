# A stricter asymptotic upper bound for domination after matching augmentation of subcubic trees

Agent38, 2026-12-05. Author-level companion to the counterfamily; independent review pending.

## Result

Let T be a subcubic tree of even order n>=14 and P a perfect matching disjoint from E(T). Write H=T+P. Then
$
\gamma(H)\le \left\lfloor\frac{11n+2}{28}\right\rfloor.
$
Together with the [counterfamily](counterfamily-agent38.md), this places the limsup extremal coefficient in [5/13,11/28], strictly between the suggested 3/8 and the previous 2/5 upper bound.

We use the existing theorem of Michael A. Henning, Ingo Schiermeyer, and Anders Yeo, *A new bound on the domination number of graphs with minimum degree two*, Electronic Journal of Combinatorics 18 (2011), P12, Theorem 5, https://www.combinatorics.org/ojs/index.php/eljc/article/download/v18i1p12/pdf/0 (retrieved 2026-12-05). Precisely, for connected graphs H of order at least 14 and minimum degree at least 2, the theorem gives gamma(H)<= (3n+sc(H)+bc(H))/8. Here bc counts bad cut vertices x for which H-x has an induced C4 component attached to x by one to three edges; sc is the maximum size of a vertex-disjoint collection of special C5s containing no bad cut vertex, where each consecutive pair in a special C5 has a degree-two endpoint. The exceptional family in the theorem has order at most 13. The obstruction-count inequality and its combination with the residual packing bound are new.

## Obstruction count

Claim: if H=T+P as above, then
$
6(sc(H)+bc(H))\le n+2.
$

Because H is formed by adding exactly one matching edge at every vertex, its degree-two vertices are precisely the leaves of T. No two T leaves are adjacent (n>2), so any edge of H joining two degree-two vertices belongs to P. A run of three consecutive degree-two vertices on a cycle is impossible, since the middle vertex would be incident with two matching edges.

For each bad cut vertex x, choose a C4 component Q_x of H-x and take S_x=V(Q_x) union {x}. All four vertices of Q_x must be matched inside S_x, since H has no edge from Q_x to its complement other than edges to x. The subgraph T[S_x] is connected: a tree path from any vertex of Q_x to any vertex outside Q_x must first leave it via x. It thus contains four edges. If r is the number of H-edges from x to Q_x, then H[S_x] has 4+r edges, so exactly r are matching edges. Covering the four vertices of Q_x requires at least two matching edges, and a matching on five vertices has at most two edges, hence r=2. These two matching edges cover exactly the four Q_x vertices: x is unmatched inside S_x. Therefore both attachments from x to Q_x are T-edges, and all external T-edges at S_x meet x. There is at most one such edge since d_T(x)<=3. There cannot be two different C4 components witnessing the same bad cut vertex, as that would require at least four distinct T-edges at x.

The blocks S_x for distinct bad cut vertices are pairwise disjoint. Indeed, if y lies in Q_x, deleting y leaves all n-4 vertices outside Q_x in a single connected subgraph (all other components of H-x join x), so no component of H-y can have four vertices: the one containing the outside has at least n-4>4, and all others have at most three. Hence no other bad cut vertex lies in Q_x. If Q_x and Q_y intersect but x,y lie outside each other's chosen components, a path inside Q_x from the intersection to a neighbor of x followed by the edge to x leaves Q_y while avoiding y, contradiction.

Now take a maximum disjoint collection of special C5s without bad cut vertices. None can meet Q_x: a simple cycle meeting both Q_x and its exterior must pass through x, or be contained entirely in Q_x, which cannot hold for a C5. Thus the special-cycle vertex sets and the bad-cut blocks are pairwise disjoint five-vertex sets.

Consider one of the special cycles. It has at most two vertices of degree at least three, and at least two because a triple of consecutive degree-two vertices is impossible. The two high-degree vertices are nonconsecutive. Write its vertices in cyclic order u,a,b,v,c, where a,b,c have degree two. Then ab is a matching edge, ua and bv are T-edges, and exactly one of uc,vc is a T-edge while the other belongs to P. Exchange u,v and a,b if necessary so that uc is a T-edge and vc a matching edge. Since a,b,c have degree two, the only possible chord of the cycle is uv, and it cannot be in P since v is already matched to c. Thus T induced on this five-vertex block consists of three mandatory edges ua,uc,bv and optionally uv.

If uv is absent, the induced T forest has two components, and at most three T-edges cross the block boundary: at most one at u, two at v, and none at the three leaves. If uv is present, the induced T forest is connected, and there is at most one crossing T-edge (u has exhausted degree three, v has one slot). Consequently every obstruction block S, whether a special cycle or bad-cut block, satisfies
$
|\partial_T S|\le 2d(S)-1,
$
where d(S) is the number of connected components of T[S].

Let k=sc(H)+bc(H), let D be the sum of d(S) over the disjoint blocks, and let r=n-5k be the number of remaining vertices. Contract each induced T component of each block to a single vertex and keep every remaining vertex separate. Since these components are connected disjoint subtrees of T, the contracted graph is a tree on D+r vertices. The sum of degrees at the D block-component vertices is at most 2D-k: no T-edge joins distinct components of T[S] inside the same block, and their external degrees add to the crossing edges of S. Each of the r other vertices has degree at most three. Thus
$
2(D+r-1)\le (2D-k)+3r,
$
and k<=r+2, i.e. 6k<=n+2. The same proof includes k=0.

Applying Theorem 5 (H connected, minimum degree at least 2, n>=14) now gives
$
\gamma(H)\le (3n+(n+2)/6)/8=(19n+2)/48.
$
This first gives the intermediate improvement 19/48; a stronger estimate follows.

## Stronger structural form

If Delta_R is the sum of 3-d_T(v) over the residual r vertices outside the five-vertex blocks, the degree sum instead gives k+Delta_R<=r+2. This weighted constraint may be useful for sharper estimates. In each special cycle its two high-degree vertices together dominate the whole block and contain all external-neighbor ports (u has any external matching edge). In each bad-cut block, x together with a suitable vertex of Q_x dominates the whole block and all external neighbors of S_x. Thus all five-vertex obstruction blocks can be simultaneously dominated using two selected vertices each, with every residual vertex adjacent to any obstruction block already dominated. A sharp bound for the remaining partial-domination instance could improve 19/48.

## Residual tree-neighborhood hitting gives 11/28

Retain the disjoint obstruction blocks above, with k blocks, r=n-5k residual vertices, and Delta_R=sum_{v in R}(3-d_T(v)). As shown by the degree sum, k+Delta_R<=r+2.

In a special cycle select the two high-degree vertices u,v, which dominate the entire block. All its external neighbors are adjacent to u or v, as all other vertices have degree two. In a bad-cut block select x and one C4 vertex whose closed neighborhood covers the two cycle vertices not adjacent to x. Such a vertex exists whether those two are adjacent or opposite. This dominates the entire block and all external neighbors (all external edges meet x). Consequently, 2k choices dominate all blocks and all residual vertices adjacent in H to any block.

Let U be the residual vertices not already dominated. Every vertex of U has all its T-neighbors in R. Put F=T[R], a forest. We may cover U using a set of vertices in R that hits each closed F-neighborhood N_F[u], u in U.

**Forest subtree packing–hitting lemma.** For any finite family of nonempty connected subtrees of a forest, the minimum number of vertices meeting all subtrees equals the maximum number of pairwise vertex-disjoint subtrees. Root each tree. Every subtree has a unique vertex of minimum depth, its top. Choose a subtree whose top t has maximum depth and put t into a hitting set. Discard all subtrees containing t. Any remaining subtree intersecting the chosen subtree would contain a common vertex w below t; its own top, of depth at most that of t, is an ancestor of w, so the path from that top to w contains t, contradiction. Thus the chosen subtree is disjoint from all remaining ones. Iterate, obtaining one hit vertex per pairwise disjoint chosen subtree. Any hitting set needs at least that many vertices. This proves equality.

Each N_F[u] is a connected subtree of F, with |N_F[u]|=d_T(u)+1=4-(3-d_T(u)). If q such neighborhoods are pairwise disjoint, their total cardinality is at most r, and their centers are distinct. Hence 4q<=r+Delta_R. The lemma gives a hitting set of size at most (r+Delta_R)/4. Adding it to the 2k already selected vertices yields

    gamma(H) <= 2k+(r+Delta_R)/4
             <= 2k+(2r-k+2)/4
             = (2n-3k+2)/4.

The independent Henning–Schiermeyer–Yeo theorem also gives gamma(H)<=(3n+k)/8. Taking six-sevenths of the latter bound and one-seventh of the former eliminates k:

    gamma(H) <= (6/7)(3n+k)/8+(1/7)(2n-3k+2)/4
             = (11n+2)/28.

The floor follows by integrality. No characterization of equality or exact optimal asymptotic is claimed.

## Attribution and scope

The H-S-Y min-degree-two domination inequality is prior work, not claimed here. The new ingredients are the obstruction packing deficit from the tree plus disjoint perfect matching and subcubic tree degree constraint, and the residual hitting bound combined with the published domination theorem. PDF text of Theorem 5 and definitions accessed 2026-12-05; screenshot service unavailable. The exact asymptotic coefficient is still open; this is a partial improvement, no new count.
