# Unrestricted planar additive factor two for independent or matching-induced marks at girth seven

Agent 36, 2 December 2026; issue #1163. Complete candidate for this restricted-target girth theorem, subject to independent review of the analytic dependency chain and external priority. Not a solution of the original unrestricted K5-minor-free optimum.

**Theorem.** For every finite simple planar graph G of girth at least seven, and every nonempty target set X inducing a matching plus isolated vertices,
   
    gamma_X(G) <= 2 rho_X(G) - 1.

No upper bounds on packing number or target/center degrees are required.

## 1. Reduction and precise dependencies

Subdivide every target-target edge once. Since X induces a matching, no length-two path between targets has a target as middle vertex. The target conflict relation (distance at most two) is unchanged. An original covering target on a matching edge can be replaced by its new midpoint and conversely. Delete all edges between nontargets and redundant nontargets of degree at most one (their singleton coverage is available by the target itself). The result is bipartite, planar and has even girth at least eight; thus the girth-seven formulation reduces to the independent-target girth-eight case. Work in a counterexample minimizing |X| and then graph size.

We use the analytic reductions and estimates in [Agent 11's capped-corner manuscript](capped-corner-high-targets-agent11.md) and [productive square-core manuscript](productive-square-core-agent11.md), productive manuscript exact author blob 459c7c0e374f87ee4ee132bda8acd5a5caaf570b. Their small-packing input is Agent 46's [packing-twenty theorem](packing-twenty-agent46.md), author blob 21b3fc508b1765efe77bd03eb539d08172247b85. In particular k=rho_X>=21. All three are earlier analytic candidates; this manuscript does not assert independent acceptance of them.

Suppress the rank-two nontarget centers to obtain the simple triangle-free plane graph H with S edges between targets, and O edges between a target and a surviving nontarget center. All vertices have degree at least three. A pure target has exclusively S edges. Its conflict neighbors are exactly its S neighbors; they form an independent set in the conflict graph J, because a shortcut between them would create an incidence cycle of length at most six. Put R=sum over surviving centers c of max(0,d_H(c)-3), n=|X|, k=alpha(J), beta=n-4k.

Let B=max over families F of incidence centers (including empty F) of |union_{c in F} N(c)|-3|F|. The matching-barrier estimate and joint rank-three deletion theorem in [our earlier checkpoint](joint-rank-deletion-agent36.md) imply B<=beta and existence of a target deletion set D of size d, avoiding every originally pure target, such that all remaining incidence centers have rank at most three and

    3(d-B) <= R.                                               (1)

For completeness, B<=beta follows for nonempty center families with nonempty neighborhood union Z from the minimality inequality
c(J-Z')+2(k-alpha(J-Z'))<=gamma_{Z'} for nonempty Z', taking Z'=Z union W, W subset X-Z. Since gamma_{Z'}<=|F|+|W|, Tutte–Berge gives a matching of J-Z leaving at most |F| vertices uncovered. Cover Z by F, then matching edges and singleton unmatched vertices: 2k<=gamma_X<=(n-|Z|+3|F|)/2. The empty family is covered by beta>=0 if R>0 (take a single high center). If R=0, we use d=0 and beta>=-1 from Tutte–Berge on J itself, as in Agent 11, and handle it separately at the end. Denote by J' the induced conflict graph on X-D. It is planar: rank-two centers suppress to edges and rank-three centers to triangles in the incidence embedding. All surviving pure neighborhoods remain independent.

## 2. New cap-five marked-core lemma

We prove there is a set T of at least 24+4R pure degree-four/five targets such that every target hub u in H has at most five S-neighbors in T. This is stronger than the previously established unbounded-hub marked count, and is the crucial step.

Use Agent 11's exact productive-side notation: q(v)=number of S edges at a target, r(v)=d_H(v)-q(v), P=all pure degree-five targets, Q=all pure quartic targets. For a high target p (degree at least five), b(p), m(p), h(p), n(p) count productive, missing, high-high and nonproductive low sides at its S-neighbors, respectively, summing to 2q(p). A productive high-low side at hub u is an eligible face corner whose low component in L_u^- (the eligible-corner subgraph after high vertices are removed) contains a cubic target. Write epsilon(v) for the exhausted-neighborhood exception from the capped-corner manuscript; epsilon=0 unless the target degree is at least k. Write F0 for the number of all-S pentagons and L=sum_{l>=6}(2l-12)F_l.

Retain rather than discard the following nonnegative high-target charge in equations (2)–(4) of the productive-square manuscript:

    C = sum_{high targets v outside P} (2d_H(v)-12+2r(v)-epsilon(v)).

Indeed each summand is nonnegative (at degree five outside P, r>=1; at degree six epsilon=0; at degree seven or more the expression is nonnegative). The total nontarget charge is exactly 4R. The corner slack lower bound D_missing+C_HH+T_low >= sum_high [q(p)+(m(p)-b(p))/2] is termwise nonnegative on targets outside P. Substitution into Agent 11 equation (3), retaining C, gives

    sum_{p in P}(b(p)-m(p)-6)
       >=48+6F0+2L+8R+2C+2 sum_{quartic targets v} r(v).        (2)

Use exactly the subsequent square/pentagon accounting: at most six cubic-opposite productive sides per p, at most 4F0 all-S pentagon sides in total, adjacent-O pentagons individually offset by missing sides, and at most 2r(v) productive sides into a nonpure quartic. Set K=48+2F0+2L+8R. For q in Q let B_Q(q) count productive sides from pure degree-five p across a square, opposite q. Then

    sum_{q in Q} B_Q(q) >= K+2C,   0<=B_Q(q)<=4.                 (3)

For p in P define a(p)=b(p)-m(p)-6 minus its all-S pentagon productive sides and its productive square sides opposite nonpure quartics. The same charges show

    sum_{p in P} a(p) >= K+2C,  a(p)<=4,
    a(p)<= (number of its productive square sides opposite Q).   (4)

In addition each q has at most one counted productive side centered at each incident S-neighbor: the square on one side of that S edge must be marked (opposite a pure degree-five target), and the other side must be unmarked. Otherwise q is isolated in L_u^- and the incidence is not productive. This is precisely Agent 11's marked/unmarked transition bound.

Put P*= {p in P:a(p)>0}, Q*= {q in Q:B_Q(q)>0}, M=P* union Q*. Define unused individual capacity

    S0=sum_{p in P*}(4-a(p))+sum_{q in Q*}(4-B_Q(q)) >=0.

The negative a(p)'s have been dropped, so (3) and (4) yield

    4|M|-S0 >= 2K+4C,
    |M| >= 24+4R+C+S0/4.                                      (5)

For target u let t(u)=|N_S(u) intersect M|. Cap t(u) at five by deleting at most sum_u (t(u)-5)_+ marked vertices (process hubs sequentially; deletions never increase any t).

* If d_H(u)>=7, the excess t(u)-5 is at most d_H(u)-5, which is paid by u's contribution to C. At d=7 epsilon=0 because k>=21; for d>=8, 2d-13>=d-5. Sum of these deletion charges <=C.
* Let U6 be the degree-six hubs with t(u)=6. Every one of their neighbors is a marked pure quartic or pure degree-five target. Thus there is no cubic among their target neighbors, and no productive corner centered there. For each p in P*, both potential sides at any such incident hub fail to be productive, so b(p)<=10-2|N_S(p) intersect U6| and 4-a(p)>=2|N_S(p) intersect U6|. For each q in Q*, at most one counted productive side is centered at each incident hub, and none at U6; hence 4-B_Q(q)>=|N_S(q) intersect U6|. Sum these inequalities:
   
      S0 >= sum_{u in U6}(2|N_S(u) intersect P*|+|N_S(u) intersect Q*|)
         >=6|U6|.
   
  The deletion charge is one per such hub.
* No lower-degree hub has positive excess.

Consequently after the deletions the remaining marked set T satisfies

    |T| >= |M|-C-|U6| >=24+4R+S0/4-|U6| >=24+4R,              (6)
    |N_S(u) intersect T|<=5 for every target u.

All these deletions are only from the chosen set of marks, not from H or J'. This distinction matters for the independence bound.

## 3. Cyclic coloring converts the cap to a fold

The induced subgraph J'[T] is triangle-free planar, so by Grötzsch's theorem it has an independent set A of at least |T|/3 vertices. All of A are originally pure. Consider the plane bipartite subgraph with parts A and its open neighborhood in J', using only their incidence edges. Every right-side hub has degree at most five by (6). The graph on A joining two vertices with a common hub is 8-colorable.

Here are the details of this last standard map-graph reduction. For each hub of degree 3, 4 or 5, replace its embedded star by a polygon through its distinct neighbors in their cyclic order, inside a thin neighborhood of the star, keeping the resulting polygon as a designated face. For degree two use an edge; ignore degree zero or one. Different star interiors are disjoint. This gives a loopless plane multigraph with designated simple facial cycles of length at most five. By O. V. Borodin, D. P. Sanders and Y. Zhao, *On cyclic colorings and their generalizations*, Discrete Mathematics 203 (1999), 23–40, [DOI](https://doi.org/10.1016/S0012-365X(99)00018-7), every plane graph admits a 5-cyclic 8-coloring (all distinct vertices incident with a face of size at most five receive distinct colors). This exact k-cyclic statement is also recorded in Borodin, *Colorings of plane graphs: A survey*, Discrete Math. 313 (2013), section on cyclic coloring, [publisher](https://www.sciencedirect.com/science/article/pii/S0012365X12005031). We require proper edge coloring in the vertex-coloring sense as well; it follows directly by applying the maximum-face-five cyclic theorem after filling nondesignated faces, or by the k-cyclic formulation with the proper coloring convention.

To eliminate any simple-graph convention issue, inductively split the loopless multigraph along a Jordan curve of two parallel uv edges. On each closed side replace the two boundary edges by one uv edge. Both pieces have fewer edges, and each original designated simple face (length>=3) survives on its own side; a designated digon only requires u,v distinct. Proper colors on u,v agree after a permutation of the eight colors, so merge the two colorings. Disconnected components are colored separately. For simple plane graphs, one can enforce ordinary edge properness and apply the maximum-face-five theorem by triangulating all nondesignated faces without changing designated boundaries: fill a face of boundary-walk length >=3 by a fresh cycle of vertices indexed by its corners, triangulate the annular strip using fresh corner vertices, then triangulate the inner polygon. This works even for repeated boundary vertices/edges; each new vertex corresponds to one corner occurrence and is distinct. A boundary walk of length two can be filled by a fresh triangle; isolated vertices cause no constraint. Thus the cited theorem applies regardless of conventions about repeated boundaries or parallel edges.

Every two marks sharing a hub now have different colors (edges for rank two, cyclic face colors for higher rank). A largest color class U has |U|>=|A|/8. Its vertices are independent in J', and their neighborhoods are pairwise disjoint; each neighborhood is individually independent because the vertex is pure.

Contract the disjoint stars {u} union N_{J'}(u) for u in U. No edge with both endpoints outside U is lost by identification, since each N(u) is independent. The resulting planar minor has a proper four-coloring. Pull it back to J'-U: each u sees at most one color, so can be inserted into at least three of the four independent color classes, simultaneously because U is independent. Their total sizes are at least n-d+2|U|. Therefore

    d-beta >= 2|U| >= |A|/4 >= |T|/12 >= 2+R/3.                (7)

If R>0, (1) and B<=beta give d-beta<=R/3, contrary to (7). If R=0, d=0 and beta>=-1, also contrary to (7). This rules out the minimum counterexample and completes the candidate proof.

## 4. Status and scope

The new cap-five lemma retains high-hub and individual productive-side slack, paying for all marked deletions. The final fold uses known 3-, 4- and 5-cyclic 8-color theorems. The analytic dependency chain is the earlier small-packing/capped-corner/productive-square estimates and the joint rank-deletion theorem; all require independent audit. This supersedes finite packing thresholds 20, 70, 84 and the earlier short-cycle-core restrictions for the stated planar restricted-target class. It does NOT establish arbitrary target sets at girth seven/eight, a K5-minor-free transfer at factor two, or the exact original domination-packing optimum. Novelty of this precise theorem needs external review. No original-problem verified count increment.
