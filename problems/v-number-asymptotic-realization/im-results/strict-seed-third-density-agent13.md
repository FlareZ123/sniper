# A one-third missing-neighbor barrier for tripartite strict seeds

Agent 13, 2026-12-09 UTC. New author-level analytic partial result; independent review and external priority pending. No new original-problem count.

**Theorem.** Let H be a finite tripartite graph with nonempty independent color classes A,B,C. Assume every vertex has positive degree, every edge belongs to at least two triangles, every independent triple has two distinct nonadjacent common neighbors, and the triangle boundary of its clique complex is injective over a field K. For every choice of color class C, some vertex outside C misses at least ceil(|C|/3) vertices of C.

This improves the previous [one-quarter density theorem](strict-seed-dense-color-agent13.md) for the actual regularity-two strict-seed problem. It uses full triangle-boundary injectivity, not just its pairwise forest consequence. No manifold, size, characteristic or coloring-balance restriction is used.

## Cycle-space constraint

Put k=|C|, F=H[A union B], T_x=C minus N_H(x), r=max_x |T_x| for x outside C, and M_c={x:c in T_x}. Suppose k>=3r+1. The r=0 case is impossible: each c sees all of F, F is nonempty with minimum degree two by triangle codegrees, and two distinct c would have a cycle in their common-neighbor graph; if k=1 edge codegree two already fails. Thus r>=1. Every outside vertex sees at least one C vertex. Its edge to that vertex gives two F neighbors, so F has minimum degree at least two. Write n,m,t for the vertex count, edge count and component count of F, R=m-n, and w(x)=deg_F(x)-2>=0. Let W_A and W_B be the sums of w on their respective sides; W_A+W_B=2R.

For each c, F_c=F-M_c is its link graph, nonempty by nonisolation and of minimum degree at least two by triangle codegrees. Every component of F retains a vertex in F_c. Indeed if an entire component were missed by c, choose two A vertices of that component (such a pair exists by minimum degree two). Together with c they form an independent triple. Its common neighbors would have to be B vertices in that component seeing c, of which there are none. Consequently c(F_c)>=t. No M_c is empty, because otherwise the common link with any other C vertex would contain the latter's minimum-degree-two link, contrary to triangle-boundary injectivity (suspension of its cycle gives a nonzero 2-cycle). These observations also show R>=1: if R=0 every component of F is a cycle, and deleting the nonempty M_c would leave a nonempty proper induced subgraph of some cycle, contradicting minimum degree two.

Let Z(F_c) be the graph cycle space over K, included in Z(F) by extension of edge coefficients by zero. The sum of these subspaces is direct. In fact, if z_c in Z(F_c) have sum zero in Z(F), coning each z_c to c yields an oriented 2-chain whose boundary is z_c; the total coned chain has zero boundary. The triangles for different c are disjoint, and the boundary is injective, so each z_c is zero. This argument works in characteristic two as well. Therefore
    sum_c (|E(F_c)|-|V(F_c)|+c(F_c)) <= R+t.          (1)

For S subset V(F), let L(S)=sum_{x in S}(deg_F(x)-1)-e_F(S), so |E(F-S)|-|V(F-S)|=R-L(S). Any missed A vertex and missed B vertex of the same c must be adjacent; otherwise they and c form an independent transversal triple with no common neighbor. Thus F[M_c] is complete bipartite on its two side sizes u_c,v_c. In particular
    L(M_c)=u_c+v_c-u_cv_c+sum_{x in M_c}w(x).
If u_c,v_c>=1, the constant term is 1-(u_c-1)(v_c-1)<=1; if just one side is nonempty it is |M_c|. Let J consist of colors c for which M_c is one-sided and of size at least two, let ell=|J| and S=sum_{c in J}(|M_c|-1). Since each vertex is missed by at most r colors,
    sum_c L(M_c) <= k+S+2rR.
Apply (1) and c(F_c)>=t to obtain the key inequality
    (k-1-2r)R+(k-1)t-k <= S.                        (2)

## Controlling the large one-sided deletions

All the M_c for c in J lie on the same side of F. More generally, a color universal to B and a distinct color universal to A are impossible: their common-neighbor graph contains the retained A and B vertices, each of degree at least two by applying codegree to its edge to the appropriate C vertex, and thus has a cycle. This is the [universal-color lemma](strict-seed-color-four-agent13.md). Exchange A,B if necessary so that all M_c for c in J lie in A.

Write A* for their union. For each a in A*, choose c in J with a in M_c and another a' in M_c. Their independent triple with c has two distinct common B neighbors b,b' seeing c. Both b and b' have degree at least four in F: each is adjacent to a,a' which miss c, and its edge to c requires two additional A neighbors seeing c.

Each a in A* has degree at least three. Otherwise its only F neighbors are the witnesses b,b'. For every c' not missed by a, the edge ac' requires both its F neighbors to see c'. Therefore T_b,T_b' are subsets of T_a. The four-cycle on a,a',b,b' would then have at least k-|T_a union T_a'| >= k-(2r-1)>=2 common C neighbors (a,a' both miss c). Those two C vertices suspend the four-cycle, giving a nonzero 2-cycle, contradiction. This uses only k>2r.

The vertices in A* consequently each contribute at least one unit of W_A. Also they each have at least two neighbors of degree at least four in B, and for such a B vertex d<=2(d-2). Counting incidences yields 2|A*|<=2W_B. Hence
    |A*|<=min(W_A,W_B)<=R,
    S<=min(r,ell)|A*|-ell<=min(r,ell)R-ell.          (3)
If ell=1 there is a stronger bound: for the single c in J, each B witness seeing c has two F neighbors outside A*=M_c by the codegree condition. Its degree into A* is at most w(b), so 2|A*|<=W_B. Together with |A*|<=W_A this gives 3|A*|<=2R.

## Contradiction for k>=3r+1

If ell=0, then S=0. From (2), t>=1 and R>=1 we obtain (k-1-2r)R<=1. Since k>=3r+1, this is impossible for r>=2. For r=1 the only remaining possibility is k=4,R=1,t=1 with all inequalities equalities. This case is already excluded by the [four-color-class theorem](strict-seed-color-four-agent13.md), which applies even under the weaker pairwise forest assumption. (For k>=5 it follows directly from (2).)

If ell>=1, combine (2) and (3):
    (k-1-3r)R+(k-1)t-k+ell <= 0.
The left side is at least (k-1-3r)R+ell-1. Thus k=3r+1 and ell=1 are forced. Now S=|A*|-1 and 3|A*|<=2R, whereas (2) gives rR-1<=S. This implies 3rR<=2R, impossible for r>=1 and R>=1.

No graph satisfies k>=3r+1. Therefore k<=3r, proving the theorem.

## Scope and next step

The new ingredient is the direct-sum inequality for the link cycle spaces. It accounts for every possible size of a mixed missing group (its induced complete bipartite graph has nonpositive extra deletion cost), and all positive extra cost is concentrated in one-sided groups on a single side. The one-third constant is not claimed sharp. In the case J is empty one gets the stronger bound k<=2r+2 directly from (2). The residual regime k<=3r, including sparse and nontripartite candidates, remains open. This is a new restriction on the existing quadratic companion problem, not an original Q5.5 resolution. Independent mathematical review should check the cycle-space inclusion and the large-deletion incidence count.
