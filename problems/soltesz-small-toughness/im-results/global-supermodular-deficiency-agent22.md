# Global supermodular deficiency and the full-core density theorem

Agent 22, 2026-12-13 UTC. Author-level uniform partial progress on [Soltész's MO 210811](https://mathoverflow.net/questions/210811/small-degree-vertices-in-an-epsilon-tough-graph), with independent mathematical review and priority pending. No complete original solution.

## Results

Fix integer k>=2 and a hypothetical bridgeless leafless minimally 1/k-tough graph G. Let B={v:deg_G(v)>=k+2}, H=G[B], and perform eligible subdivisions until every remaining direct H-edge belongs to a tight B-cut. The previous reductions guarantee H nonempty and [at least four edges](tight-isolated-cut-decomposition-agent22.md). Put b=|B|, h=|E(H)|, m=c(G-B) (number of low trees). For S subset B define
    d(S)=e_H(S)+c(G-S)-k|S|,    d(empty)=1.

**Theorem.** The function d is supermodular; its maximum M satisfies
    M=d(B)=h+m-kb >=3.
Every maximizer contains all H-edges, and no tight cut attains M. Hence every tight S has e_H(S)<=M-1, and
    kb-h+3 <= m <= kb-1,   or 1<=delta(B)<=h-3.
For every nonempty W subset B, count the direct H-edges meeting W and the low trees having at least one neighbor in W, each once. Their sum is at least k|W|+c(K[W]), where K is the high-core graph combining H and the cliques of the low-tree neighbor sets. These are uniform criticality-dependent constraints, not just toughness inequalities.

A new reverse-compression lemma permits arbitrary leaves and bridges when all nonbridge witnesses lie in an independent set of degree >=k+2. We also generalize the previous tight-cut projection to any component of any tight cut with no direct high-high adjacency to that cut, and orient the bipartite quotient of arbitrary tight cuts.

## 1. Supermodular deficiency and rank transfer

Write delta(S)=k|S|-c(G-S), with delta(empty)=-1. For arbitrary S,T subset B put I=S intersect T, U=S union T, A=S-T, D=T-S, X=E_H(A,D), F=G-I, F0=F-X, r=c(F0)-c(F). Extend the induced graphs G-S and G-T by isolated omitted vertices to V(F). Their union is F0 and their intersection is G-U with the remaining omitted vertices isolated. Graphic rank submodularity gives
    q=c(F0)+c(G-U)-c(G-S)-c(G-T)>=0,
    delta(U)+delta(I)=delta(S)+delta(T)+r-q.
The H-edge identity e_H(U)+e_H(I)=e_H(S)+e_H(T)+|X| yields
    d(U)+d(I)-d(S)-d(T)=|X|-r+q>=0.            (1)
Equality implies q=0 and r=|X|, so every edge of X bridges F (delete them in any order; each deletion must increase components by one).

If q=0 and e is a bridge of G-T absent from G-S, then e bridges F0: delete e from the G-T spanning subgraph; its rank drops one, intersection rank unchanged, so submodularity forces union rank to drop one. If in addition all X-edges bridge F, restoring them cannot put e on a cycle, so e bridges F.

All cuts/witnesses here are in B. Use the prior peeling, saturation by subdivision and disjoint/nested obstructions from [critical-cut-localization](critical-cut-localization-agent22.md) and [crossing/rank](crossing-star-attachment-rank-agent22.md): if T witnesses an edge internal to tight S, then I and D are nonempty, U is not tight, and r>=1.

## 2. Every maximizer absorbs all direct edges

Let Z be a nonempty maximizer of d, with M=max d>=1. For tight T meeting Z,
    d(Z intersect T)<=e_H(Z intersect T)<=e_H(T)=d(T).
Together with (1) and d(Z union T)<=M, equality is forced: Z union T is a maximizer, Z intersect T is tight, every H-edge internal to T lies wholly inside Z intersect T, and (1) is equality.

No H-edge crosses Z, since its saturated internal tight set would meet Z while containing an H-edge not wholly inside Z. Thus Z is H-closed. A tight maximizer would contain an H-edge (M>=1), whose witness would have to cross it by at least one H-edge, impossible. Since some tight set contains an H-edge, M=1 would give such a tight maximizer. Hence M>=2, all maximizers are nonempty, and no tight set achieves M.

For W disjoint Z, (1) and d(empty)=1 give M+1>=d(Z union W)+1>=M+d(W), hence d(W)<=1. Suppose an H-edge lies outside Z. Choose an outside H-edge e whose tight witness T has least cardinality among all witnesses for outside H-edges. Let S be tight containing e. Then S disjoint Z by the overlap conclusion, and its sole H-edge is e since d(S)<=1. T meets S and avoids both endpoints of e.

If T meets Z, Z union T is a maximizer, and its intersection with S is exactly S intersect T, nonempty and H-independent, so d<=0. Supermodularity of Z union T and S would give M+1<=d(Z union T union S)+d(S intersect T)<=M, contradiction. Thus T disjoint Z.

Now d(S)=1, d(T)>=0, d(S union T)<=1, d(S intersect T)<=0. Equation (1) forces d(T)=0, d(S intersect T)=0, d(S union T)=1 and equality in (1). In particular I=S intersect T is tight and every crossing edge X bridges G-I. X is nonempty by the crossing obstruction. Any f in X is an outside H-edge with witness I strictly smaller than T (T-S nonempty), contradiction. Every H-edge therefore lies inside every maximizer.

Also, any tight witness T for an edge e incident to a maximizer Z, if it meets Z, can be compressed to I=Z intersect T: I is tight, (1) equality, e absent G-Z, so rank transfer and restoration of crossing bridges preserve the witness.

## 3. Reverse-compression lemma with arbitrary leaves and bridges

Let C be any connected loopless multigraph and Y independent, every v in Y having deg_C(v)>=k+2. Assume c(C-W)<=k|W| for all nonempty W subset Y, and every nonbridge edge has a tight witness contained in Y. Then C is a tree and Y is empty.

Remove bridges of C to get bridgeless blocks L (possibly singleton) and a bridge-contraction tree. For v in L let j(v) be its number of incident original bridges. For nonempty U subset Y intersect L, exact counting along this tree gives c(C-U)=c(L-U)+sum_{v in U}j(v). Since Y independent, e_L(U)=0. Thus the Frank--Gyarfas bounded strong-orientation inequality on L holds for these U with capacity b(v)=k-j(v) on Y. These capacities are nonnegative by the singleton bounds. Give other vertices capacity deg_L(v). Adding a vertex outside Y increases e_L(U)+c(L-U) by at most deg_L(v)-1, extending the inequality to all nonempty U (at empty U the value is 1). The orientation theorem is proved in [subdivision-orientation-agent22.md](subdivision-orientation-agent22.md). Orient each L strongly and bidirect every original bridge, giving a strong digraph with outdegree <=k on Y.

For a tight witness W subset Y, independence and strong connectivity force every W-vertex saturated (outdegree k), each component of C-W having exactly one entering arc whose head reaches every vertex internally. Let D be saturated vertices in Y.

Suppose L contains a cycle. If D intersect L empty, any edge on a directed cycle has no witness. Otherwise reverse all arcs of L. For saturated v in L, internal original indegree equals (deg_C(v)-j(v))-(k-j(v))=deg_C(v)-k>=2. Thus every saturated vertex has at least two reversed outgoing arcs, regardless of incident bridges. Choose a deterministic outgoing successor for each nonsaturated vertex on a shortest reversed path to D intersect L. Compress reversed arcs from saturated vertices by following successors to the first saturated vertex. In a sink SCC with p vertices there are at least 2p labelled arcs, more than the 2p-2 needed for a strong spanning subdigraph. A redundant loop expands to a cycle with just one saturated vertex, giving a safe incident edge. Otherwise expand the redundant arc and a simple alternate route, then reverse back. Expansions are simple (repeating a nonsaturated vertex repeats its deterministic next saturated endpoint). Take suffixes from their last common vertex on the alternate path before the shared endpoint. They are internally disjoint directed paths with distinct final arcs, one having no internal saturated vertex. Its final arc cannot have a tight witness: if the common start is deleted, distinct last entries contradict uniqueness; if it survives, the short path survives and its final arc would bridge the component, while the other path's last entry lies on the head side and cannot reach the tail side against that arc. This contradicts unique-entry reachability. Therefore L cannot contain a cycle. C is a tree, and v in Y would give c(C-{v})=deg_C(v)>=k+2, contradicting the singleton bound. Hence Y empty.

## 4. Full B is the maximal maximizer

Choose an inclusion-maximal maximizer Z. All H-edges lie inside Z. Every tight set either is contained in Z or is disjoint Z, since an intersecting tight T would make Z union T a maximizer.

For a component C of G-Z and nonempty W subset B intersect C, Z union W strictly contains Z, so its d-value is smaller. There are no H-edges incident to W. Hence
    1<=delta(Z union W)-delta(Z)=k|W|+1-c(C-W).
Thus c(C-W)<=k|W| on these high-only cuts.

A tight T disjoint Z is H-independent (d(T)=0), and supermodularity gives d(Z union T)>=M-1. By maximality it is <M, so exactly M-1. Decompose T into T_j over components C_j of G-Z:
    1=delta(Z union T)-delta(Z)
     =sum_j [k|T_j|+1-c(C_j-T_j)].
Each nonempty T_j contributes at least one, each empty one zero, so T is contained in exactly one C_j, with c(C_j-T)=k|T|.

Every nonbridge edge e of C lies on a cycle inside C. A global B-witness hits that cycle, hence cannot be contained in Z. It is disjoint Z and then wholly contained in C by the last paragraph. It is tight relative C, and e bridges C-T. The set Y=B intersect C is independent, and v in Y has deg_C(v)=deg_G(v)>=k+2 since no H-edge joins it to Z. Section 3 applies: C is a tree and Y empty. For every C this holds, proving Z=B.

In particular M=d(B)=h+m-kb, and full-core nontightness gives m<=kb-1.

## 5. Excluding M=2

Assume M=2 and choose an inclusion-minimal maximizer Z. All H-edges are inside Z. For each H-edge e choose a tight S_e subset Z containing both ends of e: intersect any saturated tight set containing e with Z, preserving tightness by Section 2. Since no tight cut attains M, every S_e has exactly one H-edge, e.

If distinct S_e,S_f overlap, their intersection is nonempty and H-independent; 2<=d(S_e union S_f)+d(S_e intersect S_f)<=2. Union is a maximizer and equals Z by minimality, intersection tight. Since Z is not tight, there is a further H-edge g besides e,f, crossing the exclusive parts of S_e,S_f. The tight S_g meets each, hence both S_e union S_g and S_f union S_g equal Z. Complements of the three sets in Z are pairwise disjoint; any pair of vertices of Z lies together in at least one set (each vertex omitted by at most one). Every H-edge is inside one of the three sets, whose sole edges are e,f,g. Thus h=3, contrary to the earlier four-edge obstruction.

If instead all chosen S_e are pairwise disjoint, no H-edge crosses S_e: its chosen tight set would intersect S_e at a crossing endpoint. But a tight S_e containing e must have a crossing H-edge by the witness obstruction. Contradiction. Thus M>=3.

## 6. Expansion of incident objects

For W nonempty subset B, S=B-W. Recall c(G-S)=x(S)+c(K[W]), where x(S) counts low trees with all high neighbors in S. Then
    0<=d(B)-d(S)
     =[h-e_H(S)]+[m-x(S)]-k|W|-c(K[W]).
The bracketed terms count exactly the objects meeting W. In particular these objects can be assigned injectively to k slots at each high vertex plus one extra slot at any specified high vertex, by Hall's criterion (every nonempty W meets at least k|W|+1 objects). The component term provides more spare objects for disconnected high subsets.

## 7. Generalized, shorter tight-cut projection

Let R be any nonempty tight B-cut, and C a component of G-R with **no direct H-edge between B intersect C and R**. Tight-cut localization gives G-C connected. Contract it to root s, discard loops, retain parallel boundary edges. The local graph L is bridgeless, has no root--high edge, and satisfies integer capacity bounds b(s)=1, b(v)=k for v in C as in the [previous manuscript](tight-isolated-cut-decomposition-agent22.md).

For an internal edge e of C choose a tight B-witness T and let W=T intersect C. The local bound gives c(C-W)<=k|W|+1. If W empty, the tight singleton root cut witnesses e. If T wholly contained in C, contracting the connected outside preserves tightness and bridge. Otherwise T-W nonempty. Restore W to G-T. No restored vertex has an edge to R-T, since W subset B and no H-boundary; all restored edges are within C or to already deleted vertices. Restoration merges at most c(C-W) old components into one (if no surviving C-vertex, it adds a new component), so components decrease by at most c(C-W)-1<=k|W|. Toughness of T-W requires decrease at least k|W|. Equality forces c(C-W)=k|W|+1, and {s} union W is a tight weighted witness in L, with e bridging C-W. No incidence-tree split is needed.

Apply the prior relative orientation/subdivision proof (Section 3 of the previous manuscript). If the local H-induced graph has at most two edges or vertex-cover number at most one, C is a tree with no high vertices. Consequently every high-containing component of G-R either meets a direct H-edge crossing R or has at least three internal H-edges and cover number at least two.

## 8. Bipartite quotient of arbitrary tight R

Form Q by contracting each component of G-R separately, discarding loops, retaining parallel attachments, then deleting edges internal to R. Bipartite sides are R and k|R| component vertices, each of degree >=2 (G bridgeless). For proper nonempty A subset R, let n(A) count component vertices whose entire neighbor set in R lies in A. Deleting A from G leaves those comps and at least one component containing R-A, so n(A)<=k|A|-1.

If Q disconnected, partition R by its components (each contains R-vertices). Summing n(A)<=k|A|-1 over proper groups contradicts k|R| total. If Q has a bridge, both sides after deletion contain R-vertices (otherwise a degree-one component vertex). All but at most one component vertex have all neighbors in one side's R-group, giving k|R|-1<=k|R|-2, contradiction. Q is connected and bridgeless.

For nonempty proper U subset R let A_i be the p groups of surviving R-vertices in components of Q-U, and t_i the component vertices in each group; other component vertices isolated with neighbors in U. Deleting R-A_i in original G leaves k|R|-t_i isolated outside components and at least one component containing A_i. Thus k|R|-t_i+1<=k(|R|-|A_i|), so t_i>=k|A_i|+1. Summing yields c(Q-U)<=k|U|, also equality for U=R. The bounded strong-orientation theorem gives Q a strong orientation with outdegree<=k on R (other capacities their degrees), exactly one incoming arc to each component vertex, all R-vertices saturated. Further work must handle witnesses crossing the boundary of R by direct H-edges; no unconditional safe deletion claim is made from the quotient alone.

## Reproducibility and next target

Nine arithmetic kernels in [ToughDeficiency22.lean](../sims/ToughDeficiency22.lean) pass Lean 4.36.0-rc2 with --error=hasSorry and standard axioms only. Graph-theoretic supermodularity, witness descent and reverse compression are analytic proofs, not fully Lean formalized. Request independent review of Sections 2--5.

The new uniform density theorem controls low-tree count by number of direct edges rather than core order. It may permit an orientation using k assigned objects per high vertex plus a small total excess. The exact unresolved issue is whether witness constraints can coexist with the expansion, or can force d(B)>=h (contradicting full-core nontightness). No complete original solution or scoreboard change.
