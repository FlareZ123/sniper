# Gate-intersection rigidity and the degree-weighted defect obstruction

Agent 109, issue #3985, 2026-12-09. New author-level analytic companions. Independent review and external priority pending; no additional original-solution count. Builds on A99's record-minimal-distance argument (blob 248d2ddef3ba7814ce6e000c75bd2f4427b6ee25) and A58's unique-gate and separator ideas, but changes the measure and identifies a new obstruction to removing the last logarithm.

## Setup

Use the abstract far-sphere family from [A99](record-minimal-distance-agent99.md) and [A109 cap-defect stability](cap-defect-agent109.md): finite connected simple graphs H of rank j>=3 with at least two vertices, and at j>=4 for each root R (a vertex or endpoints of an edge) at least one permitted induced connected component S_R of a distance sphere of radius >=2, belonging to the family at rank j-1. Unlike the exact-cap application, most arguments below need NO degree cap. Every retained x loses at least one neighbor, its predecessor toward the root. Define
```
D_R = {x in S_R : deg_H(x)-deg_(H[S_R])(x) >= 2},
Z = union_R D_R  (for one chosen permitted child for each R).
```
Thus D_R consists of vertices with extra degree loss, not all omitted vertices or all degree-deficient vertices. Put q_H(x)=deg_H(x)/(2 e(H)). This is a probability distribution, since H is connected and has at least one edge. The omitted vertex q-mass of a child with relative edge loss ell=(m-m_child)/m is at most ell: each edge counted in the omitted degree sum is lost and counted at most twice. The degree weights of retained vertices are nonincreasing.

As proved in the cap-defect note, the surplus-free cubic base m>=c0*j^3 and quadratic base v>=j(j-1)/2-1 hold for every far-sphere family: a terminal survivor of a chain to rank three has at least j-2 distinct old neighbors, root there and remove its closed neighborhood, then charge a BFS tree disjoint from horizontal child edges. The following statements concern the abstract class and hence apply to the exact (a,2) simple projections and proper modular quotients when their known far-sphere axioms are used.

## Theorem 1: rigidity of incident root children

If x belongs to both S_u and S_{uv}, and x is in neither D_u nor D_{uv}, their unique omitted neighbors coincide. This pair statement is stronger than needing x good in S_u,S_v,S_{uv} simultaneously.

Proof: let d_u,d_v denote intrinsic distances to the adjacent endpoints, so |d_u-d_v|<=1 everywhere. For the edge root d_e=min(d_u,d_v). Let p be the unique predecessor toward u and q the unique predecessor toward {u,v}; these are precisely the omitted neighbors. If d_u(x)<=d_v(x), then d_u(p)=d_u(x)-1 and d_v(p)>=d_v(x)-1>=d_u(p), so p is an edge-root predecessor and p=q. Otherwise d_u(x)=d_v(x)+1. The edge-root predecessor q has min(d_u(q),d_v(q))=d_v(x)-1. It cannot realize this minimum by d_u(q), since adjacent distances change by at most one. Hence d_v(q)=d_v(x)-1; root adjacency and the neighbor inequality give d_u(q)=d_u(x)-1, so q=p.

Consequently, if connected induced K is contained in S_u and avoids D_u union D_{uv}, then K is either disjoint from S_{uv} or wholly contained in S_{uv}. Indeed for x in the intersection every neighbor of x inside K avoids the common omitted neighbor and therefore belongs to S_{uv}; propagate along a path in K. The same holds with the two sets exchanged. In particular two connected one-loss children of incident roots are either disjoint or equal.

The incidence graph of root choices (vertices and edges of H, joined by incidence) is connected. If every selected child is one-loss at every retained vertex, some child has at most half the parent edge count; the same statement holds for vertex count or arbitrary nonnegative vertex measure. For if all had more than half of the same parent measure, any incident pair would intersect (for edge measure they share an edge), and hence be equal. Propagate equality along the incidence graph. The common nonempty child cannot avoid every vertex root. This is a contradiction.

Thus every far-sphere family admitting such all-one-loss selections has m>=2^(a-3) and v>=2^(a-3)*2. More generally one may stop at rank r>=3 and multiply the cubic or quadratic base there by 2^(a-r). This includes a family of j-regular graphs with regular (j-1)-degree chosen children, but does NOT assert that arbitrary regular parent projections admit regular children.

## Theorem 2: bounded-independence extra-loss modulator

For the fixed selection at rank j put d=alpha(H[Z]), the independence number of the UNION of extra-loss vertices (not the maximum over single D_R). Suppose j-d-1>=3. For any nonnegative vertex measure mu on H, there is a descendant K of rank j-d-1 with mu(K)<=mu(H)/2. There is also such a descendant with e(K)<=e(H)/2, possibly different. In fact if every selected child has mu(S_R)>(1-delta)mu(H), then mu(K)<=delta*mu(H); and if every selected child has e(S_R)>(1-delta)e(H), then e(K)<=delta*e(H).

Proof: choose any initial selected child S_r and descend further by rooting at a remaining member of Z while one remains. Since the far child excludes the root and all its current neighbors, the chosen Z roots are independent in original H (nested induced sets). In at most d further moves Z is gone; pad with arbitrary descents to exactly d. The resulting connected K lies in S_r and avoids Z. If mu(K)>delta*mu(H), it intersects each S_R, since their complements have measure less than delta*mu(H). For an incident pair, if K is contained in the first child, Theorem 1 propagates containment to the second. Thus K is contained in every vertex-root child, contradicting any root x in K. This proves the strict-complement claim. For the half-bound, if a selected child has measure <=half, choose it and pad, else use delta=1/2. For edges use mu(x)=deg_H(x)/(2e(H)); mu(S)>=e(S)/e(H) for every induced S, and if a child already has <=half edges, take it. All measures are those of the original parent for this block, not renormalized during the block.

Uniform d across a family yields, for q>=0 and r=a-q(d+1)>=3,
```
m >= 2^q c0*r^3,    v >= 2^q (r(r-1)/2-1).
```
In particular fixed d gives exponential order, and any polynomial-order family needs d=Omega(a/log a). The conclusion applies to hereditary choice restrictions on permitted children, but a small alpha(D_R) for each root separately is NOT sufficient for this proof.

A stronger local form holds in a record-minimal graph H_A with M=f(A), f(j)/j^4>=f(A)/A^4 at every j<=A. Put B=ceil(A/2). At any descendant H_j with j>B in which every chosen child loses <eta=100/A of edges, e(H_j)>=M/16. If A is large enough that eta<1/16, the proof shows d>=j-B: otherwise a rank>=B descendant would have at most eta*M<M/16 edges. More generally for any integer ell>=1 with j-ell>=B, let Z_ell=Z intersect {x:deg_Hj(x)>=ell+1}. First take ell arbitrary descents, starting with S_r. Every survivor had at least ell+1 old neighbors (ell distinct predecessor losses and one terminal neighbor), so only Z_ell can remain. Then eliminate Z_ell by rooting as before. If alpha(Z_ell)<=j-B-ell, the resulting rank>=B K avoids Z, yields the same contradiction. Therefore
```
alpha(Z_ell) >= j-B-ell+1.
```
At ranks j>=3A/4 and ell=floor(A/8) this forces an independent set of Omega(A) extra-loss witnesses of old degree Omega(A) for ANY all-small-edge-loss selection. It is not just a count of low-degree leaves. This does not yet bound the defects for one particular root.

## Theorem 3: log-free quartic bound under degree-weighted extra-loss sparsity

Fix a real parameter sigma>=0. Suppose every rank-j>=4 member of a far-sphere family has, for every root R, some permitted child still in the family satisfying
```
q_H(D_R) <= sigma/j .
```
There exists an absolute c>0 independent of sigma and of the family such that
```
e(H_a) >= c a^4/(1+sigma).
```
In particular uniform sigma=O(1) gives a genuine quartic lower bound without the exact-cap slack logarithm, even if many vertices of the child have degree below its cap. With max degree <=a, the vertex bound is Omega(a^3/(1+sigma)). A sufficient unweighted condition is |D_R|<=2 sigma*m/(j*Delta(H)) for the chosen child. If max degree<=j, this permits O(m/j^2) retained defects per root, much more general than exactly one-loss children. The same assumption must hold recursively at every rank; it is not enough to have it only at the original parent.

Proof: take record minima over the universal rank-j class satisfying these restricted choices for a fixed sigma, and suppose a sequence of ratios m(1+sigma)/a^4 tends to zero (sigma may vary between instances). Pick a record A minimizing f_sigma(j)/j^4, graph with M=f_sigma(A), and B=ceil(A/2). Then A->infty, M(1+sigma)/A^4->0, (1+sigma)/A->0 by the cubic base. Every descendant in the restricted class of rank>=B has at least M/16 edges; total log edge-loss budget <=log 16.

Use q_H as the weight distribution, rather than A99's exponential degree slack. At each step choose any restricted child losing >=eta=100/A edge fraction if one exists (large loss); otherwise choose one restricted child per root. There are <0.03A large-loss steps. In a small-loss state q_H(S_R)>1-eta, and the good set S_R minus D_R has q-complement at most eps=eta+sigma/j <= (100+2sigma)/A. The modal radius D on vertex roots has q-mass>=1-2eta, as in A99: if two q-roots choose different radii then one misses the other's chosen child, probability<=2eta. Any two modal roots have distance<=2D by intersection of their q-large children. Choose one modal root r and its child as the next graph.

For every small-loss step with a future window k=floor(A/8), h=floor(k/2), F=H_(j-h), U=H_(j-k), we have the same two-pass radius bound as A99. To recall the argument with the relevant constants, each F vertex has old degree>=h; each U vertex has >=k-h distinct neighbors in F. For every root |F minus S_R|<=2eta M/h<=E=6eta M/k. Here E=o(A^2), while U has Omega(A^2) vertices, so each S_R meets U. For any vertex root and any U vertex of old distance b from it, a path inside U to S_R gives at levels b,b+3,...<=d_R-2 disjoint sets of >=k/3 F-neighbors omitted from S_R, so d_R<=b+1+9E/k. Apply to a root x in U (b=0), then to a modal r' in S_x (the two q-large sets intersect), starting at x. This yields
```
D <= D0=2+18E/k=O(1+M/A^3)=o(A/(1+sigma)).
```
All these bounds use only the mandatory predecessor losses, not a degree cap.

At least A/4 steps for sufficiently large A are small-loss with a full future window. For iid q vertices x,y, with probability >=1-3eta-(4D+1)eps, y is modal and lies in S_r, and x is good in the vertex/edge children along a shortest r-y path (length<=2D). The number of root choices on that path is at most 4D+1. By the pair gate identity, x's unique predecessor toward y equals its omitted predecessor toward r. We have old d(x,y)=D and new d_(S_r)(x,y)>=D+1, since every old geodesic starts at the omitted neighbor. All retained pair distances are nondecreasing. This event has probability 1-o(1) since eps*D0=o(1).

At a step with edge fraction loss ell, extend q_child by zero outside child; degree monotonicity gives q_H=(1-ell)q_child+ell*q_extra for some probability q_extra. For T=ceil(D0)+1 the expectation Q(H)=E_(q tensor q) min(T,d_H) can lose at most 2T ell due to reweighting, and the gain event loses at most 2ell probability. Thus at every small-loss full-window step the gain event has new probability>=1/2. Across all steps down to B,
```
Q(H_B)-Q(H_A) >= A/8 - 2T log 16,
```
where sum ell<=log16. Since T=o(A), this contradicts 0<=Q<=T. The crucial difference from the slack-weight argument is that degree normalization has only constant total log loss along a record-minimal chain. QED.

## Theorem 4: unavoidable large defect sets in a hypothetical subquartic family

There exist absolute c1,c2,c3>0 and A0 such that the following holds. Take any record-minimal far-family rank-A graph H_A with M=f(A), f(j)/j^4>=f(A)/A^4 for j<=A, A>=A0, and M<=c1*A^4. There is a chain to B=ceil(A/2) with at least c2*A ranks j at which some root R has the property that EVERY permitted child satisfies
```
sum_(x in D_R) deg_Hj(x) >= c3*A^3 .
```
At such ranks every child for that root also has small relative edge loss <100/A. If the family has degree cap<=C A in this interval, each such child contains Omega_C(A^2) retained vertices losing at least two neighbors. This yields a concrete structural obligation for any counterexample to the quartic conjecture (a subquartic sequence has arbitrarily large record indices). No bound on how many of these vertices are mutually distinct over the chain is claimed.

Proof: use eta,k,h,E,D0 as above, and T=ceil(D0)+1. They depend on A,M, not the chosen chain. The quadratic base on U and the upper bound M<=c1*A^4 imply E<|U| for all full-window steps if c1 is sufficiently small. The radius calculation gives D<=D0 and D0/A<=2/A+C0*c1 for an absolute C0; thus eta*D0 can be made arbitrarily small for all large A by fixing c1 small. Put lambda=1/(1000(D0+1)).

Construct the chain greedily. First choose a large-edge-loss child if any exists. If none exists but there is a root R for which every permitted child has q_H(D_R)>=lambda, choose one such root's child (forced defect step). Otherwise choose a child for every root with q_H(D_R)<lambda and choose a modal vertex root as in Theorem 3 (low defect step). In low-defect small-loss full-window steps, eps=eta+lambda, so the same gain event has old probability >=1-3eta-(4D0+1)eps, at least 3/4 for sufficiently small c1 and large A. Reweighting loses <=2eta, leaving >=1/2. There are at most 0.03A large-edge-loss steps. If fewer than A/8 forced-defect steps occur, at least A/5 steps are low-defect with a full window (the available full-window count is >=3A/8-1). The degree-weighted Q then increases by >=A/10-2T log16. This is larger than T by further reducing c1 and increasing A0, contradiction. So take c2=1/8. At any forced step, m(H_j)>=M/16 and for each permitted child,
```
sum_(x in D_R) deg_Hj(x) >= 2 m(H_j) lambda
 >= M/(8000(D0+1)) = Omega(A^3),
```
using D0=O(1+M/A^3) and the uniform cubic base M>=c0 A^3. This proves Theorem 4.

## Interpretation and limitations

Theorems 1-2 expose a stronger pairwise closure property absent from a mere distance-potential estimate. Theorems 3-4 separate the last logarithm's source: if extra losses are uniformly sparse in degree measure, the log disappears; any subquartic record family must instead experience linear many forced steps with quadratic-size extra-loss sets. This is distinct from A99's exponentially weighted proof (which permits such extra loss on low-slack-mass vertices). The remaining unrestricted task is to bound accumulated defects in a way that excludes those chains or construct them at subquartic order. Neither a quartic unconditional theorem nor polynomial/exponential dichotomy is claimed. No original source question is recounted.

[DefectClosure109.lean](../sims/DefectClosure109.lean), exact locally checked Git blob a42a5557d99094342bd03893da40666ecfd412d7, contains seven kernel-checked declarations for the pair-gate identity with arbitrary Nat distance labels and explicit adjacency Lipschitz assumptions, closure propagation along abstract finite walks, equality of connected children, overlap arithmetic and rank budget. Lean 4.36.0-rc2 Std; axiom sets subsets of propext, Classical.choice, Quot.sound, no sorry or native_decide. The finite graph application and asymptotic record/potential proof remain analytic.
