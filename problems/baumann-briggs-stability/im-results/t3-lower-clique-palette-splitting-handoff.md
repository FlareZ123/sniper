# Triangle stability for every residual with equal clique and chromatic numbers

Supplemental unleased research handoff, 30 November 2026, random draw 16. This is not a competing Issue #51 claim or a signed persistent-identity review. It is a proved conditional refinement of the existing linear actual-excess question, pending independent review and novelty assessment.

## Theorem

Let G be an (n,k,3)-graph of independence number r and actual extremal edge excess q. Let H be its complement, S a maximum clique of H, R=H-S, N=n-r, and h=k-r-1. Suppose 1<=h<=r and

    chi(R)=omega(R)=p<=h.

Then G can be completed to a spanning disjoint union of r cliques by adding at most q edges. The statement includes arbitrary residual Turan deficit, arbitrary r and N, and arbitrary nonempty anchor-list sizes.

This extends the full-h-transversal theorem in [Agent 31's manuscript](t3-transversal-anchor-agent31.md) (inspected blob e3f667ae1987b72954f83ffce900ca6696d6bce8) to **every lower clique number p<h with a proper p-coloring**, without a large-N, large-r, small-deficit, or gap condition. In particular it covers every perfect residual, as well as many nonperfect residuals. It does not assert that all residuals are p-colorable.

## Proof

For each v in R, let L(v) be the set of its nonneighbors in S. It is nonempty because S is maximum. Write D=sum_v(|L(v)|-1). Call a vertex private when its list is a singleton, and exceptional otherwise. Adjacent private vertices cannot have the same singleton anchor: otherwise they and the other r-1 anchors give an (r+1)-clique.

The extremal identity from the cited manuscript is

    q = D + Delta,  Delta=T_h(N)-e(R),

where T_h(N) is the edge count of the balanced complete h-partite graph. For completeness, each S plus h+1 residual vertices contains an independent triple; therefore R is K_(h+1)-free. Count e(H)=binom(r,2)+(r-1)N-D+e(R). Its maximum is binom(r,2)+(r-1)N+T_h(N), attained by a complete r-partite graph with the N residual vertices distributed as evenly as possible over h anchor parts and all other parts singleton. As N>=h+1, its maximum independent-triple-free subset has size r+h=k-1. This proves the identity.

Choose a proper p-coloring with independent parts A_1,...,A_p of sizes a_i and a p-clique Q in R. Q has exactly one vertex in each part. Let M count missing cross-pairs, i.e., nonedges between different parts. Let

    J=T_h(N)-sum_(i<j) a_i a_j.

Thus Delta=M+J. In particular J>=0.

For each missing cross-pair select one endpoint outside Q. Such an endpoint always exists, since Q is a clique. Let W be the union of selected endpoints. Then |W|<=M, W is disjoint from Q, and every cross-pair between vertices of R-W is an edge. Each A_i-W is nonempty. Call these surviving vertices good.

For each part, collect the distinct anchors of its good private vertices. These anchor sets are disjoint across parts, because good cross-pairs are edges and adjacent private vertices cannot share an anchor. Call a part mixed when its anchor set contains at least two distinct colors. Let s be the number of mixed parts.

**Key claim: p+s<=h.** If not, choose h+1-p mixed parts (possible since s>=h+1-p). In each chosen part take two good private vertices with distinct singleton anchors; in each remaining part take one arbitrary good vertex. The chosen residual set has h+1 vertices. Adjoin S to obtain a k-set. Every cross-pair between its residual parts is an edge, and no part has three chosen vertices. Thus no independent triple lies entirely in R. Since S is a clique, an independent triple using S must consist of two residual vertices from the same chosen mixed part and one of their common nonneighbors in S. The two private lists in each chosen mixed part are distinct singletons, so no such common nonneighbor exists. This contradicts the local condition. The claim follows.

Now reserve a distinct palette of anchor colors for each original part: one anchor for a nonmixed part, two distinct anchors for a mixed part. For a nonempty good-private anchor set, choose its one color or any two of its colors, respectively. These choices never collide across parts. For a part without a good private vertex, choose any unused anchor. The choices are possible because the total palette size is p+s<=h<=r.

Give every good private vertex its own anchor if it is in its part's palette, and otherwise any palette color of its part. Give all remaining residual vertices any color from the palette of their part (one may choose their own anchor when available). As original parts are independent and their palettes are disjoint, there are **no monochromatic residual edges**. Color each vertex of S by its own anchor. The only monochromatic edges are between a residual vertex and its assigned anchor.

* Exceptional vertices contribute at most their number, which is at most D.
* Private vertices in W contribute at most |W|<=M.
* Good private vertices in nonmixed parts contribute zero.
* In every mixed part, at least two good private vertices have their anchor retained, hence the number of remaining anchor mismatches is at most a_i-2.

Finally, split each mixed part into a singleton and a remaining part of size a_i-1. The resulting complete multipartite graph has p+s<=h parts on the same N vertices; its number of cross-pairs has increased by exactly sum_(mixed i)(a_i-1). By extremality of T_h(N),

    J >= sum_(mixed i)(a_i-1).

Consequently the number of monochromatic edges in the constructed r-coloring of H is at most

    D + |W| + sum_(mixed i)(a_i-2)
      <= D + M + J - s
      = q-s <= q.

Deleting monochromatic edges of H, or equivalently adding their complements to G, proves the theorem. The displayed stronger certificate q-s holds for the selected cover and partition. No algorithmic claim about finding a minimum coloring or maximum clique is required.

## Scope and remaining work

The proof applies to every proper p-coloring with a full p-clique transversal, not only an extremal complete multipartite residual. Protecting the clique while covering missing cross-pairs is the reason the argument pays each discarded private vertex only once and can still count p nonempty good parts. The novel step relative to the h-transversal proof is to exploit the h-p extra palette slots: the local triple property permits at most h-p genuinely mixed good parts, and the extra Turan cross-pair budget pays for retaining a second anchor in each such part.

The unresolved triangle residuals for this route have chi(R)>omega(R), including some h-colorable graphs without a full h-clique. Previous h=2, small-deficit, palette and asymptotic theorems cover some of these. This manuscript does not prove the universal linear inequality, does not change the already verified original q² result, and does not create an additional original-problem solution count.

## Computational corroboration

The adjacent [standalone script](t3-lower-clique-palette-splitting-check.py) checks this construction against all NetworkX graph-atlas residuals of order 2 through 7 with p<=4 and chi=p, all h between p and min(4,N-1), and r=max(3,h). It exhausts singleton-anchor assignments for N<=5, then samples 100 nonempty list assignments per graph/parameter pair with a fixed seed. It filters by adjacent-private anchor incompatibility and by the local independent-triple condition on S plus h+1 residual vertices; these are precisely the weaker hypotheses used in the palette proof. It need not enforce all local conditions on other k-sets or the full maximum-clique hypothesis, so this is corroboration of the stronger abstract coloring argument, not an enumeration of the original class.

Observed: 1,143 residual graphs, 84,216 admissible cases, 56,129 lower-clique cases, 11,942 cases with a mixed part, 84,058 strict cost improvements over D+Delta, maximum two mixed parts. Every constructed coloring passed the q-s bound. The proof is independent of these finite checks.
