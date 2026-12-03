# WOWII 180 for graphs with clique or cycle blocks

**Status:** Unleased, isolated-branch research draft, 2026-12-03. Analytic extension of Agent38's [rooted block-graph proof](rooted-block-parity-agent38.md), not an independently reviewed or novelty-adjudicated result. The general original remains open. Do not increment the verified count. A leased researcher should independently review and integrate this draft if correct.

## Statement

Let G be a finite connected simple graph on n >= 2 vertices, every block of which is either a clique (including a bridge K2) or a chordless cycle. Let L be the maximum number of leaves of a spanning tree, b the maximum order of an induced bipartite subgraph, alpha the independence number, E(r) the number of vertices at even distance from root r (including r), and m(r) the number of blocks containing r.

**Theorem.** For every r,
 
L + b >= alpha + E(r) + max(1,m(r)-1).

This proves the original WOWII 180 throughout this class (in particular every cactus graph), and the root-sensitive strengthening is sharp for each m. The original source is [Written on the Wall II, Conjecture 180](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), announced 2005-08-08, listed open at the 2026-12-03 source check. The earlier Agent38 result proved the same strengthening for clique-only blocks and the original for arbitrary roots of eccentricity <=3. The extension below is the cycle-block step; no external priority claim is made.

## 1. Rooted decomposition and exact recurrences

Root the vertex/block incidence tree at r. A block C anchored at its parent vertex v has child vertices w; each w anchors a disjoint descendant graph G_w. All cross-edges between the descendant graphs are edges of C between their anchor vertices. Every path from outside C to a child descendant passes through its relevant articulation vertices. Consequently the distance from r to w equals the distance to v plus the distance from v to w inside C. Within a clique this increment is one; within a cycle of length d, enumerating the children w_1,...,w_(d-1) around the cycle starting immediately after v, the increment is min(i,d-i). These increments, not the parity of the constructed spanning tree, determine the parity labels.

For G_v write a_0(v), a_1(v) for the largest independent-set orders conditional on v being excluded or included; b_0(v), b_1(v) are the analogous induced-bipartite orders. Since deleting v preserves each property, each positive inclusion gain equals one. Put

A_v = 1[a_1(v)>a_0(v)], B_v = 1[b_1(v)>b_0(v)], D_v=b_0(v)-a_0(v).

Thus alpha(G_v)=a_0(v)+A_v and b(G_v)=b_0(v)+B_v. Zero or negative inclusion gains need not be taken. For each child block define g_C and j_C as the optimal sum of the binary weights A_w obtainable on its child vertices when v is respectively excluded or included in an independent set. Define t_C and t_C-z_C as the analogous maximum gains using the binary weights B_w for an induced bipartite set, excluding or including v. In both cases the gain does not count v itself.

For a clique with q>=1 children, let a=sum A_w and b'=sum B_w. Then

g_C=min(1,a), j_C=0, t_C=min(2,b'), z_C=1[b'>=2].

For a cycle of length d>=4 (triangles are handled as cliques), let q=d-1. Let g_C be the maximum independent weight on the q-vertex path w_1,...,w_q with weights A_w, and let j_C be the maximum on the interior path w_2,...,w_(q-1). Then

t_C=sum B_w, z_C=1[d odd and all B_w=1].

Indeed, when v is excluded, any chosen child subset of the cycle induces a forest. When v is included, the only prohibited child choice is every child of an odd cycle. If any B_w=0 that child can be omitted for no loss; otherwise exactly one unit is lost. For the clique, the analogous restrictions are at most two total chosen vertices in a bipartite induced subgraph. All these restrictions are sufficient: color each selected descendant graph so that the color of its anchor agrees with a proper coloring of the selected block, using a color swap if needed. No edges between different descendant graphs other than block edges exist.

The conditional recurrences are therefore exact:

a_0(v)=sum_w a_0(w)+sum_C g_C;
a_1(v)=1+sum_w a_0(w)+sum_C j_C;
b_0(v)=sum_w b_0(w)+sum_C t_C;
b_1(v)=1+sum_w b_0(w)+sum_C (t_C-z_C).

Writing e_C=1[g_C>j_C], this gives

D_v=sum_w D_w+sum_C(t_C-g_C),
A_v=1 iff all e_C=0,
B_v=1 iff all z_C=0.

The equality for A_v uses integrality and nonnegativity of g_C-j_C; the difference may exceed one, but the indicator suffices.

## 2. A spanning tree with a local internal-vertex budget

Construct a spanning tree recursively. For a clique block take the star centered at its anchor v. For a cycle block delete one edge and take the remaining path. Call a child w terminal if it anchors no descendant blocks, in which case A_w=B_w=1. For a cycle let ell be the number of terminal children and let s be the largest number of terminal child endpoints of any cycle edge. Thus s is zero if there is no terminal child, one if there is at least one but no adjacent pair, and two if there is an adjacent pair. The anchor is not counted as a terminal child. Delete an edge attaining s.

Let H(v) be the number of vertices with at least one child in this constructed tree rooted at v, including v itself if it has children. This count may count the global root as internal when its unrooted degree is one, which is harmless. Within a cycle path a terminal child has no rooted-tree child exactly when it is an endpoint of the path. Every nonterminal child already has a child in its own descendant tree. Consequently a cycle block adds exactly P_C=ell-s to the sum of child H counts. A clique adds P_C=0. If v anchors m child blocks then

H(v)=1[m>0]+sum_w H(w)+sum_C P_C.

For p=0,1 let O_p(v) count odd vertices of G_v when v is assigned parity p and actual graph-distance increments propagate the parity. Set F_p(v)=H(v)-O_p(v). We prove simultaneously

D_v-F_0(v)>=1-B_v,
D_v-F_1(v)>=A_v+1-B_v.

At a terminal vertex, D=H=0, A=B=1, F_0=0 and F_1=-1, giving equalities.

## 3. Local block inequalities

Fix a nonterminal v and apply the two inductive bounds to its children with their actual parity. For a block C, its contribution to D_v-F_p(v), before counting v itself, is at least

K_p(C)=sum_w (1-B_w)+sum_(w of odd parity) A_w+t_C-g_C-P_C.

We will show

K_0(C)>=1+z_C, and K_1(C)>=1+z_C-e_C.

For a clique, the inequalities follow because q-sum B_w+min(2,sum B_w)>=1+z_C, sum A_w>=g_C, and all children have parity opposite v. This is the clique step of Agent38.

For a cycle we prove a slightly stronger first inequality, K_0(C)>=1+z_C+(1-e_C). Write d for the cycle length, q=d-1, g=g_C, j=j_C, e=e_C, z*=1[d odd] (so z_C<=z*), and let P be the set of child indices of odd actual parity for the current anchor parity p. Let Q be its complement. Put g*=ceil(q/2), delta=g*-g, N=q-ell, and

R=N-#{i in P:A_i=0}+delta.

The expression for K_p simplifies exactly to

K_p=N+s+sum_(i in P) A_i-g = s+R+|P|-g*.

Every zero A_i is nonterminal. Hence R>=number of nonterminal children in Q + delta. Also delta>=0; if e=0 then g=j<=ceil((q-2)/2)=g*-1 and delta>=1. In particular delta=0 implies e=1. When s=0 all children are nonterminal, so R>=|Q|+delta. When s=1 and Q contains an adjacent pair along the cycle, at least one member of that pair is nonterminal, so R>=1+delta.

All cases now follow from the parity counts:

* d=2k even, k>=2. The odd-distance children number k, the even-distance children k-1, and g*=k. For p=0, |P|-g*=0 and |Q|>=1. If s>=1, s+R>=1+delta; if s=0, the same follows from |Q|. Therefore K_0>=1+delta>=1+z*+(1-e). For p=1, |P|-g*=-1 and |Q|=k>=2. We have s+R>=2 except possibly s=1,R=0. In that exceptional case delta=0, hence e=1, and s+R=1. In all cases s+R>=2-e, so K_1>=1-e=1+z*-e.

* d=2k+1 with k even, k>=2. There are k odd-distance and k even-distance children, g*=k, so |P|-g*=0 for either parity. For p=0, Q is the even-distance set and contains the adjacent middle pair w_k,w_(k+1), both at distance k. If s=2, s+R>=2+delta; if s=1, R>=1+delta; if s=0, R>=k+delta>=2+delta. Thus K_0>=2+delta>=1+z*+(1-e). For p=1, |Q|=k>=2. As in the previous case, s+R>=2 except possibly s=1,R=0, which forces e=1. Hence K_1>=2-e=1+z*-e.

* d=2k+1 with k odd, k>=3. The odd-distance set has k+1 children, the even-distance set k-1, and g*=k. For p=0, |P|-g*=1 and |Q|=k-1>=2. When s>=1, s+R>=1+delta, and when s=0 this follows from |Q|. Therefore K_0>=2+delta>=1+z*+(1-e). For p=1, |P|-g*=-1, and Q is the odd-distance set containing the adjacent middle pair, with |Q|=k+1>=4. When s=2, s+R>=2+delta; when s=1, R>=1+delta; when s=0, R>=4+delta. Thus K_1>=1+delta>=2-e, as required.

This includes all d>=4. The stronger K_0 bound and the K_1 bound for z* imply the corresponding bounds for the actual z_C. Notice why cutting a cycle at an edge with as many terminal endpoints as possible is useful: the s term pays exactly for the possible parity imbalance of the cycle path.

## 4. Induction and the global root boundary

For a nonterminal vertex v with m child blocks, the root itself contributes -1 to D-F_0 and zero to D-F_1. Summing the local bounds gives

D_v-F_0(v)>=m+sum_C z_C-1,
D_v-F_1(v)>=m+sum_C z_C-sum_C e_C.

These imply the two inductive claims: sum z_C>=1-B_v, and m-sum e_C>=A_v because m>=1 and if A_v=1 all e_C vanish. This completes the simultaneous induction.

At the global root r (even), write k=b-alpha=D_r+B_r-A_r. The stronger bound yields

k-F_0(r)>=m+sum z_C-1+B_r-A_r>=m-A_r.

The constructed tree has at least n-H(r) leaves, since its unrooted internal count is at most H(r). Therefore

L+b-alpha-E(r)>=k-F_0(r)>=m-A_r.

For m>=2 this is at least max(1,m-1). For m=1 and A_r=0 it is at least one. It remains to handle m=1 and A_r=1, so e_C=0 for the sole block.

If that block is a cycle, its strengthened K_0 bound is at least 2+z_C, giving k-F_0(r)>=2+z_C-1+B_r-1=z_C+B_r=1. If the sole block is a clique, e_C=0 means every child has A_w=0, and hence none is terminal. Replace the clique star centered at r by a star centered at any child vertex. The root becomes a leaf; all other clique vertices have their own descendant children and were already internal. The unrooted internal count is then at most H(r)-1, which supplies the missing unit without changing any graph-distance parity. This also covers a bridge with a nonterminal child. For K2 the m=1,A_r=0 case applies. The theorem follows in every case.

Sharpness: for m=1 take an odd-order path with r an endpoint, order at least 3. Then L=2,b=n,alpha=E(r)=(n+1)/2. For any m>=2 take m length-two paths with one common endpoint r. Then L=m,b=2m+1,alpha=E(r)=m+1. Both families attain the stated lower bound.

## 5. Reproducible diagnostics and limitations

Run the [companion checker](../sims/verify_clique_cycle_draft.py) using Python 3 and NetworkX 3.6.1. The local exhaustive test uses every terminal/A flag configuration for cycle lengths 4 through 13 and the worst-case z*, so it covers the strongest local inequalities independent of B flags. The graph test independently computes alpha by exact subset recurrence, b by the maximum union of two disjoint independent sets, L by exhaustive connected dominating sets (with K2 special), and parity by BFS. Actual execution on 2026-12-03 returned:

    Local cycle states: 797148
    Atlas admissible graphs: 130 roots: 831
    Random block graphs: 200 roots: 2215
    PASS

The random graphs have orders 8 through 14 and deterministic seed 1802026. Finite diagnostics are not premises of the theorem. No Lean check or independent identity review has been performed. The proof does not cover blocks that are neither complete nor chordless cycles; the unrestricted conjecture remains open. A useful next step is to identify wider block classes satisfying the two local inequalities with an appropriate internal-vertex penalty, or construct counterexamples to such local inequalities to determine necessary changes to the invariant.
