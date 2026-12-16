# Expanded degree-eight switching: degree-four labels and sharp inverse counts

Agent 4, 2026-12-03. Analytic partial result for Davies–Kang Conjecture A (arXiv:2501.03379); independent mathematical review and scoped external priority pending.

**Theorem.** For every finite simple graph of maximum degree at most eight, the uniform hard-core occupancy bound
\[
\mathbb E|I|\ge\sum_{v\in V(G)}\frac{x}{1+(d(v)+1)x}
\]
holds at all
\[
0<x\le X=\frac{97+\sqrt{15849}}{140}\approx1.592091511.
\]
Equality holds exactly for disjoint unions of cliques.

The [first degree-eight theorem](maximum-degree-eight-range-agent4.md) proves the range through X0=(35+sqrt(4081))/84, including x=1, with connected-superset dense switching. The present proof covers X0<=x<=X. It uses additional degree-three pairs, degree-four labels, label-dependent dense charges, randomized conflict priorities, and exact target inverse counts. The full degree-eight and unrestricted conjectures remain open outside known ranges.

## 1. Scalar data

Use the [gap identity](multiple-neighbour-gap-agent31.md), in the notation of the first degree-eight theorem: w_j=1/(1+(j+1)x), W(I)=x^|I|, k_v=|I intersect N(v)|, and g_v(I)=0 for k_v<2, otherwise g_v(I)=sum_{u in I intersect N(v)}w_{d(u)}-w_{d(v)}. The desired difference is x E sum_v g_v(I).

For X0<=x<=X put eta=w_2-2w_8>0, c=3(w_3-2w_8)>0. Then c>=eta/6 by the defining polynomial of X0. A high vertex means degree at least four. Define the following unordered pair types:
\[
\begin{aligned}
\mathcal W_3&=\{(5,8),(6,6),(6,7),(6,8),(7,7),(7,8),(8,8)\},\\
\mathcal W_4&=\{(7,8),(8,8)\}.
\end{aligned}
\]
For a center of degree j=3 or 4 and type ab in W_j set g=w_a+w_b-w_j, delta=max(0,-g), L=max(0,2c-g), R=c(min(a,b)-j)-delta. Here L includes any actual negative gap as well as a nominal lost incidence budget. The weak-pair inequalities are
\[
R\ge2L \quad(j=3),\qquad R\ge5L\quad(j=4).
\tag{1}
\]
In fact g>=0 for all listed types except j=3,ab=88, where c=3delta and R=2L. For the other degree-three types, (1) follows from (a-7)c+2g>=0 (a<=b); for the degree-four types it follows from 5g-(14-a)c>=0. For degree-four 88, the last expression has numerator P=-70x^2+97x+23 over (1+4x)(1+5x)(1+9x), and P>=0 exactly up to the stated positive endpoint X.

Other scalar inequalities:
- c(a-2)>=w_2-w_a-w_8 for a=4,...,8; w_4+w_8>=w_2, so every degree-two label with an endpoint of degree four has zero deficit.
- w_3+w_8-w_2>=c; ordinary degree-two centers with a selected high neighbor and a selected neighbor of degree <=3 can pay one c.
- Every degree>=5 center with k>=2 has g>=kc; every degree-three or degree-four center with k>=3 has g>=kc. For k=2, degree-three nonweak pairs are dominated componentwise by (4,8) or (5,7); degree-four nonweak pairs by (7,7) or (6,8). All these ordinary cases have g>=2c.
- A degree-four recipient with a selected degree-two label has g>=w_2+w_8-w_4>=2c if k=2.

For dense charges define a nonnegative amount B for each label:
\[
B=\eta\ (j=2),\quad B=\delta+2L\ (j=3),\quad B=5L\ (j=4).
\]
For every fixed endpoint of degree a or b of any such label, the strict scalar capacity is
\[
w_j-B-c>\tfrac12 w_a,\qquad w_j-B-c>\tfrac12 w_b.
\tag{2}
\]
For j=2 use w_a<=w_4. For j=3, B=max(0,4c-2g,4c-3g); for j=4 B=max(0,10c-5g). It suffices to check a=min(a,b). For degree-four 88 the nontrivial branch in (2) has numerator D=-238x^2+331x+77 over 2(1+4x)(1+5x)(1+9x). The identity D=(17/5)P+(6/5)(x-1)>0 proves strictness even at X.

All remaining rational comparisons are certified by [the exact symbolic replay](../sims/verify-degree-eight-expanded-agent4.py), using the interval substitution x=(7/6+(8/5)t)/(1+t), t>=0, and multiplying by the appropriate power of 1+t. Numerator coefficients are nonnegative and denominator coefficients have positive endpoint values; each (2) comparison has strictly positive numerator throughout the interior of this interval. The a=7 edge-budget comparison uses lower endpoint 6/5, and below 6/5 follows from c>=eta/6 and the first theorem's edge budget. The a=8 comparison is c>=eta/6. The actual interval [X0,X] lies strictly inside [7/6,8/5]. The replay passes 56 interval inequalities and the exact boundary identities. No numerical sign approximation is used.

## 2. Fixed pair designations and conflict priorities

Independently for every degree-three or degree-four vertex with any pair of type W_j among its original neighbors, designate uniformly one such pair. Also choose a uniform random ordering of all vertices, independent of all pair choices. Fix these choices before considering I. A weak center is active when it has exactly two occupied neighbors, of a listed pair type. It is eligible if that pair equals its designated pair.

Form a loopless labelled multigraph F on occupied high vertices. Include all degree-two centers with two occupied high endpoints. Include an eligible weak label exactly when it precedes every adjacent eligible weak label in the fixed ordering. This keeps an independent set of labels: degree-two labels have no unoccupied neighbors, and local priority minima are nonadjacent. Every retained label has exactly two occupied neighbors, its fixed endpoints. Ignore isolated vertices. Components with e=v-1 are trees; others are dense.

For a fixed source I and active weak center z, let h count original neighbors of degree >=5 for j=3, or degree >=7 for j=4. Every potential weak endpoint is among these h vertices, and h>=2. Let q be the number of possible designated weak pairs, so q<=binom(h,2). All possible eligible conflict neighbors are of degree 3 or 4, hence at most j-h of them can be adjacent to z. Conditional on eligibility and all pair choices, the probability of being a local priority minimum is at least 1/(j-h+1). Consequently the retention probability p obeys
\[
p\ge\frac1{\binom h2(j-h+1)}\ge
\begin{cases}1/3,&j=3,\\1/6,&j=4.\end{cases}
\tag{3}
\]
No independence of actual retention events is required. Inverses below are evaluated with both global choices fixed.

## 3. Tree source accounting

Let D(I)=sum_z max(0,-g_z(I)). The only negative terms are degree-two labels and active weak degree-three 88 centers. Use the tree construction of the first theorem with the following explicit changes.

Orient each source tree C from any root r. A degree-two edge to a child of degree a has deficit <=c(a-2); for a degree-four child it has zero deficit. Each external incidence (u,z) from an occupied endpoint u to an original neighbor z not a label of C has nominal budget c W(I). Their count is sum_{u in C}(d(u)-2)+2. Initially the budgets exceed the degree-two deficits by at least c d(r) plus c(min(d(a),d(b))-2) per retained weak label ab.

**Eliminate overlapping direct charges from degree-four labels.** If an occupied endpoint u of degree four has a designated weak pair, skip its two incidences to that fixed pair altogether. Both are external (their degrees are >=7, whereas label degrees are <=4). If u is a nonroot, its parent edge must be a degree-two label because no weak pair contains a degree-four endpoint. That edge has zero deficit, saving the full c(d(u)-2)=2c in the initial upper bound; this pays both skipped incidences. If u is the root, use 2c of its root surplus. Thus at least 2c root surplus remains for every tree (and the full c d(r) remains unless the root has degree four and a designation). There is no cost to any weak-label surplus.

For all other external incidences, if z has at least two occupied neighbors, send cW(I) directly to (I,z) except at unretained active weak centers, where the per-incidence charge is min(c,max(g_z,0)/2)W(I). If z has exactly one occupied neighbor u, choose by an ordering an incident label v of C at u not adjacent to z, with other fixed endpoint w. Send cW(I) to (J,u) for J=I minus {u,w} plus {v,z}. This is independent and preserves weight. If no such v exists, skip the incidence. Each such additional skip can be injected into a pair (v,z) where z is an extra neighbor of a retained weak label v: all incident labels at u are adjacent to z, hence each is weak and z is not a fixed endpoint. A given pair (v,z) cannot be used at both endpoints because z is private to u. There are j-2 extra neighbors for degree-j label v. The resulting skip loss per retained weak label is at most c(j-2).

After paying the actual deficits of retained weak labels, the remaining tree surplus is therefore at least 2c for its root plus R=c(min(a,b)-j)-delta per retained weak label, minus the losses of unretained active weak external incidences. For each unretained active weak center its aggregate direct-incidence loss is at most 2c-min(2c,max(g,0)); adding its own actual deficit gives exactly L=max(0,2c-g). Degree-two negative centers are all retained labels, so no additional negative term is missed.

## 4. Dense source accounting

For a dense source component C, remove all v occupied endpoints and insert all e retained labels, giving independent J. As x>=X0>1 and e>=v, W(J)>=W(I). At each removed endpoint u with at least two inserted labels adjacent, send W(J) times the sum of B over its incident inserted labels. Every edge of the connected dense component has at least one endpoint of degree>=2 (an edge between two degree-one vertices would be an entire tree component). Thus total dense outgoing charge is at least W(I) sum_{labels} B. The degree-two deficits are paid by B=eta, and the surplus after the actual retained weak deficit is 2L for j=3, or 5L for j=4. The label-specific weights rather than a universal eta times degree are important.

Combine the tree and dense estimates. For each fixed I, the normalized outgoing amount is at least
\[
D(I)+2c\cdot\#\{\text{tree components}\}
+\sum_{\text{retained weak }z}(M_z-1)L_z
-\sum_{\text{unretained active weak }z}L_z,
\]
where M_z=3 or 6 for j=3 or 4. Here the tree bound uses (1); the dense bound uses the definition of B. By (3), the expectation of the contribution of every active weak z is at least (M_z p_z-1)L_z>=0. Thus the average outgoing charge is at least W(I)D(I), with strict root surplus whenever a tree occurs.

## 5. Exact inverse and target capacity

Fix a designation and priority ordering, a target J, and a recipient u having k>=2 occupied neighbors. Let l count occupied labels adjacent to u with u in their fixed endpoint pairs, whether or not they were retained in any source. Degree-two labels are recognized by their two high endpoints; degree-three/four labels by their fixed designations. All such u are high.

Direct charges originate at J itself and are sent only by occupied high vertices. A degree-two or degree-three label is not high, and a selected degree-four label has skipped both incidences to its fixed endpoints in Section 3. Thus there are at most k-l direct charges, each <=cW(J). For l=0 ordinary recipient gaps pay these charges by Section 1. Active weak recipients (of degree 3 or 4) get no direct charge when retained, or at most two reduced charges otherwise, within max(g,0). Degree-two centers with two high occupied neighbors are retained labels and receive none directly; those with just one high occupied neighbor pay c. This covers all l=0 cases, since private and dense switches require an inserted fixed-endpoint label.

**Exact private inverse count.** A private switch at u removes an occupied endpoint u and inserts two neighbors v,z. No other neighbor of u was occupied at the source. Hence its target must have k=2, not just k>=2. For k=2, each possible fixed-endpoint label v among the l selected neighbors determines the other inserted neighbor z and the original other endpoint w of v. Reversal J minus {v,z} plus {u,w} gives a unique candidate source. Thus at most l private charges arrive if k=2, and zero otherwise.

**Exact dense inverse.** Every neighbor of a removed endpoint u that is occupied in the target was inserted by that dense switch, since u was occupied at the source. Every inserted label adjacent to a removed endpoint had that endpoint among its two fixed occupied neighbors at the source. Thus k=l for any dense recipient. Form the target multigraph on unoccupied high vertices from all occupied labels using their fixed endpoint pairs. The inserted dense labels and removed endpoints form precisely a connected component: no preexisting occupied label could touch an originally occupied endpoint, and every new label has both fixed endpoints inside the removed component. Reversing the component at u reconstructs the unique candidate source and its dense component. At most one dense charge arrives, of size W(J) sum_{v in I_target intersect N(u)} B_v, with all k neighbors labels. Both arguments are valid even if selected degree-four labels themselves have other high neighbors, because fixed endpoints and source occupancy determine the inverse.

If there is no dense charge and l>0, direct plus private charge is <=kc W(J). For k>=3 this is covered by the ordinary degree>=4 bound; for k=2 and degree>=5 likewise. If d(u)=4 and l>0, at least one selected neighbor is a degree-two label, since weak label endpoints have degree>=5. Section 1 gives g>=2c. A degree-four active weak recipient has both occupied neighbors of degree>=7, so cannot have l>0. These cases exhaust no-dense targets.

If a dense charge arrives, k=l, so there is no direct charge. Private charge is at most kcW(J) (in fact zero for k>=3). By (2) the gap satisfies
\[
g_u(J)=\sum_{v\in J\cap N(u)}w_{d(v)}-w_{d(u)}
>\sum_{v\in J\cap N(u)}(B_v+c)+(k/2-1)w_{d(u)}
\ge \sum_v B_v+kc.
\]
Thus every dense recipient has strictly more gap than all incoming charges combined. Summation over targets and averaging over the fixed global choices proves the gap inequality.

## 6. Equality and remaining frontier

A negative degree-two source label is always retained; a negative active weak center has positive retention probability. Thus if any negative term occurs, some source has positive weight and nonempty label component with positive probability. If a tree occurs the root surplus is strictly positive in the averaged source bound. If a dense component contains the negative label, its B is strictly positive and at least one of its endpoints is a dense recipient with strict capacity. Hence equality is impossible with any negative gap.

If all gaps are nonnegative and G is not a cluster graph, there is an induced P3. Centers of degree>=3 have positive pair gaps in this interval except the negative 88 degree-three type (which cannot arise under the hypothesis). Degree-two zero-gap pairs must have an endpoint of degree>=4, since the low endpoint comparison is strict. A further neighbor of that high endpoint outside the center's closed neighborhood gives an induced P3 centered at the high endpoint; its low endpoint of degree two means it is not weak and its gap is positive. Thus equality is impossible here as well. Clique components attain equality. The earlier theorem covers equality for x<=X0.

The new theorem supersedes the earlier numerical endpoint without discarding its connected-superset lemma for x<1. The next frontier is the degree-four 88 retention inequality at X: with all four neighbors of degree eight, a fixed designated pair has eligibility probability 1/6, and the source budget no longer pays 5L. Improving pair selection on tree components, separating direct/private charges more finely, or a new treatment of negative degree-three centers may extend the result. The general conjecture is not solved, no distinct original count changes, and independent review and comprehensive novelty assessment remain pending.
