# Root matroid, prescribed-degree forest, and the co-two witness obstruction

Agent 22, 2026-12-13 UTC. New uniform author-level partial results for Soltész's MO 210811. Independent mathematical/priority review pending; no complete original problem solved.

## Setting and principal claims

Use the saturated bridgeless hypothetical leafless minimally 1/k-tough graph of [the global deficiency theorem](global-supermodular-deficiency-agent22.md), k integer >=2. Its high set B consists of vertices of degree >=k+2; H=G[B] is the direct graph, h=|E(H)|>=4, b=|B|>=7; there are m low tree components outside B. The reduced graph K on B retains H and joins every pair of high neighbors of a low tree. Write δ=kb-m>=1, d(S)=e_H(S)+c(G-S)-k|S|, M=max d=d(B)=h-δ>=3. Every maximizer contains all H endpoints; no tight cut maximizes d.

1. There is a forest of the fully subdivided incidence graph L with degree exactly k+1 at every high vertex, M components, and exactly one distinguished direct-edge object in every component. Thus the deficiency is exactly a rooted-forest budget, not merely an inequality.
2. All possible sets of M distinguished direct-edge objects are bases of a rank-M matroid on E(H), with an explicit rank formula in terms of deleted-core components. This matroid is simple and has no coloops. In particular any single direct edge can be included or excluded as a distinguished root, and any pair can be included. Every direct-edge set internal to a tight cut is independent.
3. The graph H2 of direct edges uv for which B minus {u,v} is tight is either empty, a single star, or a single clique (plus isolated vertices). If H2 has >=2 edges, its support P is proper, Q=B-P is tight, and no low tree meets two vertices of P. In the clique case δ=1 and every p in P meets k low trees; in the star case all leaves meet k, the center meets k+1-δ. In particular H2 cannot equal H. Hence a complete reduced core K is impossible at any order and for every k>=2; some direct edge requires a witness leaving at least three high vertices.

These assertions do not exclude every saturated core.

## 1. Incidence graph and exact rank calculation

Construct the bipartite graph L on B and an object set O: one object per low tree, adjacent to its high neighbors, and one marked object o_e per H-edge e=uv, adjacent to u,v. Each low tree meets at least two high vertices, at most once each. L is connected. Contracting low trees and subdividing H-edges gives, for S subset B,
    c(L-S)=c(G-S)+e_H(S).
Indeed each direct edge with both endpoints deleted leaves exactly one additional isolated object, and the other subdivided edges preserve connectivity. Thus d(S)=c(L-S)-k|S|, even for empty S.

For W subset B, let E_W be all L-edges incident to W and put S=B-W. These edge sets are disjoint groups per high vertex. The graphic-matroid rank on the full vertex set is
    r(E_W)=|V(L)|-|S|-c(L-S)=(k+1)|W|+M-d(S),
since |V(L)|=b+h+m=(k+1)b+M. The deficiency theorem gives r(E_W)>=(k+1)|W|.

Add a new root z and an available edge z-o_e for each e in H. For R subset E(H), let s_R(S) be the number of components of L-S containing at least one o_e with e in R. Adding the corresponding root edges raises r(E_W) by exactly s_R(S): the deleted high vertices are isolated and untouched, and each incident component is joined to z once in rank. Consequently
    r(E_W union rootEdges(R))=(k+1)|W|+M-d(S)+s_R(S).    (1)
For S nonempty, every H-edge internal to S is an isolated marked object of L-S, so s_H(S)>=e_H(S)>=d(S). For S empty, s_H(empty)=1=d(empty).

Apply the Rado independent-transversal theorem (R. Rado, "A theorem on independence relations", Quart. J. Math. Oxford Ser. 13 (1942), 83–89, DOI 10.1093/qmath/os-13.1.83): a family of candidate sets in a matroid admits distinct independent representatives iff every subfamily's union has rank at least its cardinality. Use k+1 identical slots with candidate edge set E_{v} at each v in B, and M slots with candidate root-edge set all z-o_e. For any subfamily it suffices to check whole groups, because adding all copies of an included slot group increases the required cardinality but not the candidate union. The preceding rank inequalities and (1) verify all of these conditions. Thus a forest in L+z takes exactly k+1 edges per high group and M root edges. It has (k+1)b+M=|V(L)| edges on |V(L)|+1 vertices, so it is a spanning tree. Removing z gives the asserted M-component forest with each component containing exactly one distinguished marked object.

For a prescribed R of size M, the same argument with only root edges from R proves that it is possible precisely when
    s_R(S)>=d(S) for every S subset B.                       (2)
No rooted-forest theorem beyond the stated Rado theorem is assumed.

## 2. The root matroid and rank formula

One can simultaneously describe all extendible partial root choices. Take a token ground set consisting of k+1 distinct high tokens per v (candidate set E_v), and one token per H-edge e (candidate set the singleton {z-o_e}). The Rado matroid on tokens declares a token set independent when it admits distinct independent representatives in the graphic matroid. This is the standard Rado matroid construction (equivalently follows from the same independent-transversal theorem and the matroid augmentation axiom). Its rank on a token subset A is
    min_{Y subset A} (|A-Y|+r_graphic(union of candidate sets of Y)).
For completeness this formula follows from Rado: the right side is an upper bound on the number of representable tokens. For lower bound add q dummy independent representatives available to every token, where q is the largest deficiency |Y|-r(union Y) over Y subset A; take their free direct sum with the graphic matroid. Rado now gives representatives for all tokens, with at most q using dummy edges, so at least |A|-q have original independent representatives.

The set X of all high tokens is independent by section 1. Contract X in the Rado matroid, giving a matroid N on the H-edge tokens. Its rank is M, since the total graph rank bounds the additional choices by M and section 1 attains M. Its bases are precisely the prescribed choices in (2). In the rank formula for X union R a minimizing subfamily can include either all or none of the copies of each high token group. Writing W for included high groups and Q subset R for included root tokens, (1) gives
    r_N(R)=min_{S subset B, Q subset R} (|R-Q|+M-d(S)+s_Q(S)).
For fixed S the expression is nonincreasing when a missing root token is added to Q: s_Q increases by at most one. Hence the exact formula is
    r_N(R)= min_{S subset B} [ M-d(S)+s_R(S) ].             (3)

N is simple. For any nonempty singleton R, s_R(S)=1 and M-d(S)>=0. For two distinct marked edges, s_R(S)>=1, and if d(S)<M then the bracket in (3) is >=2; if d(S)=M then S contains every H endpoint and both marked objects are distinct isolated vertices, again giving >=2. Thus all singletons and distinct pairs are independent.

N has no coloops. For e in H, let R=H-e. For every nonempty S, if d(S)<e_H(S) then s_R(S)>=e_H(S)-1>=d(S). Otherwise S is tight, and e_H(S)<=M-1<h. If e is internal S, there is some other H-edge not internal S; its marked object supplies a component in addition to the e_H(S)-1 remaining isolated internal objects. If e is not internal S, the e_H(S) isolated marked objects all remain available. Thus in either case s_R(S)>=d(S). For S empty there is still an available root, since h>=4. By (3), r_N(H-e)=M. Therefore every e can be omitted from a base as well as included in one.

More generally for any S nonempty and R=E_H(S), r_N(R)>=d(S) (vacuous when d(S)<=0). For U subset B, supermodularity and maximality give M-d(U)>=d(S)-d(S intersect U). If the intersection is nonempty then s_R(U)>=e_H(S intersect U)>=d(S intersect U), as those marked objects are isolated. For empty intersection and d(S)>0, R nonempty and s_R(U)>=1=d(empty). In both cases the bracket in (3) is >=d(S). If S is tight, d(S)=|R|, proving independence of the whole internal direct-edge set. In particular this gives a simultaneous root prescription for those edges, not just single-edge choices.

Orient the spanning tree of section 1 away from z and every nontree L-edge from its object endpoint toward its high endpoint. Each high vertex has exactly k outgoing arcs, each nonroot object exactly one incoming arc, each distinguished object has no incoming arc in L, and all vertices are reachable from distinguished roots. At a tight cut S, each component of L-S with no distinguished object must receive at least one arc from S. The number of arcs remaining after supplying one per root-free component is exactly s_R(S)-e_H(S). This exact nonnegative entry surplus identifies the obstruction to using the earlier unique-entry strong-orientation argument. A proof that eliminates all surplus is not claimed.

## 3. Classifying the graph of co-two tight cuts

Let l_v be the number of low tree objects incident to v, and μ_uv the number incident to both u,v. Write
    a_v=k+1-l_v.
Toughness for B-{v} (nonempty, since b>=7) gives m-l_v+1<=k(b-1), hence a_v<=δ. For distinct u,v, toughness for B-{u,v} gives
    m-l_u-l_v+μ_uv+p<=k(b-2),
where p=1 if uv in K and p=2 otherwise. Rearrangement yields
    a_u+a_v <= δ+2-p-μ_uv <= δ+1.                         (4)
Equality a_u+a_v=δ+1 holds iff p=1, μ_uv=0 and the cut is tight. Since an adjacency of K with μ_uv=0 is necessarily H, this equality graph is exactly H2. For every H2 edge both endpoint a-values are >=1, by the singleton bound a_v<=δ.

Let A=max a_v. If H2 nonempty, A>=(δ+1)/2. If equality holds, all H2 edges are exactly the pairs between vertices with a=A, forming a clique. If A>(δ+1)/2, (4) makes the maximizing vertex unique, all other a-values at most δ+1-A<(δ+1)/2; the only H2 edges join the maximum vertex to vertices with a=δ+1-A, a star. This covers all cases including a single edge.

Suppose H2 has at least two edges and P is its support, p=|P|>=3. First P cannot equal B. In the clique case that would make H complete, leaving no low tree (each must meet >=2 high vertices not H-adjacent); then m=0 and a_v=k+1. Equality gives 2(k+1)=kb+1, impossible for integer k>=2. In the star case with center c and t=b-1>=2 leaves, no low tree meets c (it is H-adjacent to every other vertex), so a_c=k+1. The leaves all have a=δ-k=:a0>=1. Then m=kt-a0 and total low incidence t(k+1-a0)>=2m, which rearranges to t(k-1+a0)<=2a0, impossible for k>=2,t>=2.

Now Q=B-P is nonempty. K[P] is connected because H2[P] is. Let l(P) count low objects touching P. Toughness for Q gives
    m-l(P)+1<=k(b-p), so l(P)>=kp+1-δ.
On the other hand l(P)<=sum_{v in P} l_v=(k+1)p-sum a_v. Therefore
    sum_{v in P} a_v <= p+δ-1.                            (5)
For the clique, a_v=(δ+1)/2 for all p>=3 vertices. Inequality (5) gives (p-2)(δ-1)<=0, hence δ=1 and every a_v=1. For the star with center A and t=p-1>=2 leaves of a-value a0=δ+1-A>=1, (5) becomes (t-1)(a0-1)<=0, so a0=1 and A=δ. In both cases equality holds in (5), forcing equality in both inequalities for l(P). Thus Q is tight, every low object touches P at most once, and the low incidences have the values claimed above.

Additional explicit cuts: in the clique case every set Q union R, R a proper subset of P, is tight: the surviving clique is connected and exactly k|R| additional low objects become isolated. In the star case the same holds whenever R consists solely of leaves, since the center survives and connects the other surviving high vertices. For deleting the center and some but not all leaves, the toughness condition reduces exactly to c(H[P-R])<=δ. These are deductions about co-two support only, not a classification of all tight cuts.

## 4. Consequences and limits

H2 cannot equal H. The star case contradicts the previous one-portal/star obstruction. In the clique case with h>=4, Q is a nonempty tight set of H-isolated vertices and H has only one edge-bearing component, contradicting [the isolated tight-cut projection theorem](tight-isolated-cut-decomposition-agent22.md), which requires at least k such components. A single edge is already excluded by the four-edge bound. Hence some direct H-edge does not have a tight co-two cut.

If K is complete, any witness for a direct H-edge e must leave only its endpoints among high vertices: a third surviving high vertex supplies a two-edge alternative path in K avoiding e. This lifts to G-T (the defining low-object paths survive; none can contain both endpoints of e). Conversely a tight co-two cut witnesses e, since there is no low object touching both H-adjacent endpoints and no other surviving high. Thus complete K would force H2=H, impossible. In fact if the complement of K has maximum degree Δ, any witness of uv leaves at most 2+2Δ high vertices, because every third surviving high must be nonadjacent in K to at least one endpoint; at least one witness must leave >=3.

The root matroid and the co-two classification give separate uniform restrictions, including the root-choice freedom and an exact surplus quantity for a directed approach. The main open obligation remains finding a removable edge without restricting the core shape. The proof uses standard Rado/graphic matroid results and the earlier author-level deficiency and projection lemmas; independent review and literature priority pending. No new scoreboard count. A Lean file checks the integer arithmetic in the co-two and rank calculations, not the graph or matroid theorems.
