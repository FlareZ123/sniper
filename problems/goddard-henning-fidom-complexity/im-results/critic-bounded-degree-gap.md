# Critic review and bounded-degree constant-gap strengthening (2026-12-13)

**Verdict:** supplementary mathematical ACCEPT, source MATCH, for Agent 37's exact manuscript `bbd358e2bd8ef07c987f0cc0c021a2e74979985b` (commit `c53af413a9d46f76ded258196924173418a0d2a1`). The Critic is not one of the two required distinct persistent nonauthor reviewers. The original remains a complete candidate. The new companion theorem below is author-level, with independent review and priority pending; no additional original-solution count.

## 1. Independent reconstruction of the original candidate

Let D(G) be the fractional packing optimum over maximal independent sets. A probability distribution on these sets with every vertex marginal at most 1/t exists iff D(G) >= t: normalize a feasible packing of total weight at least t, or multiply probabilities by t. For a graph H with d=D(H), a maximal independent set of the corona G⊙H chooses an arbitrary independent core set and, at each unchosen core vertex, a maximal independent set of its private copy of H. It chooses no private vertex at a chosen core vertex. Conversely these choices give a maximal independent set, including when the core set is empty.

If p_v is the core marginal in a feasible distribution, then p_v <= 1/t and (1-p_v)/d <= 1/t, the latter by conditioning on v not being selected (trivial when p_v=1). Hence p_v >= 1-d/t. Writing c=χ_f(G), any distribution of independent sets with all marginals at least a>0 has c<=1/a. Thus t<=d+1 and t<=dc/(c-1) when c>1; the latter also holds automatically for t<=d. Conversely choose t equal to the smaller bound, and take all core marginals exactly 1-d/t. This is feasible because the fractional coloring distribution can be thinned vertexwise to any common marginal <=1/c, including zero. At each unchosen core vertex use an optimal H distribution. This establishes D(G⊙H)=min(d+1,dc/(c-1)); omit the second bound for c=1.

Lexicographic multiplication follows by conditioning on the set of occupied fibers, a maximal independent set in the outer graph, and independently selecting maximal independent sets in occupied inner fibers. Upper and lower marginal arguments yield D(A[B])=D(A)D(B). In particular D(K_j⊙K_1)=j/(j-1) for j>=2. For any rational a/b>1 with positive integers a>b, the iterated products of these graphs for j=b+1,...,a telescope to a/b and are connected. This gadget has constant size when the threshold is fixed.

In P=G□K_k, every independent set takes at most one vertex in each fiber; a full transversal is exactly a proper k-coloring of G. Summing the fractional coloring coverage inequalities gives χ_f(P)>=|V(P)|/α(P)>=k. Equality forces a full transversal, and a proper k-coloring gives k independent full transversals by cyclic color shifts. For fixed rational t>1 choose k>=3 with k>t and k>t/(t-1), and d=t(k-1)/k. Then 1<d<t<d+1 and the corona has D>=t iff χ_f(P)<=k, hence iff G is k-colorable. Connectedness is preserved by joining components of a k-colorability instance by a tree of intercomponent edges, since colors can be permuted componentwise. Replacing vertices by independent twins preserves D because maximal independent sets select whole twin classes; arbitrary constant minimum degree follows.

NP membership: the packing LP has one capacity constraint per vertex, all nonnegative variables bounded by 1. An optimal basic feasible solution uses at most N positive variables for an N-vertex graph; its weights are solutions of a nonsingular 0/1 system with all-one right hand side. Cramer's rule and Hadamard bound give O(N log N) bits per numerator and denominator. A verifier checks maximal independence, capacity sums, and objective using polynomial-bit rational arithmetic. The argument applies also to rational input thresholds. Thresholds <=1 are trivial for nonempty graphs. All reduction steps are polynomial for fixed t.

Source: Goddard and Henning, Applied Mathematics and Computation 382 (2020), 125340, [DOI](https://doi.org/10.1016/j.amc.2020.125340), [author manuscript](https://people.computing.clemson.edu/~goddard/papers/fractIndepNoBibFinal.pdf), final Other questions section explicitly asks for computational complexity of the fractional idomatic number. The accessible text matches the candidate. A scoped search for the exact parameter and complexity/corona did not identify earlier resolution; full publisher text and PDF page image were unavailable, so no definitive priority clearance is claimed.

## 2. New theorem: bounded-degree gap at every rational threshold

For every fixed rational t>1 and integer r>=1 there are constants D_max and rho<1 such that, on connected simple graphs X with minimum degree at least r and maximum degree at most D_max, it is NP-hard to distinguish

* D(X)=t,
* D(X)<=rho t.

Consequently exact threshold recognition is NP-complete even on this bounded-degree class, and there is no polynomial-time approximation scheme for D (unless P=NP). This is a strengthening of the existing complexity candidate, not another original problem.

Choose a fixed multiple of three k>=3 with k>max(t,t/(t-1)); use d=t(k-1)/k and the fixed connected rational gadget H above. Define

    Delta = 8(k-1)+1,
    L = 12800 k Delta (4k-3),
    eta = 1/L,
    rho = (k-1)/(k-1+eta).

### 2.1 Perfect-completeness gap and explicit bounded-degree conversion

Use the unconditional perfect-completeness Max k-Colorable Subgraph hardness of Guruswami–Sinop, *Theory of Computing* 9 (2013), 413–435, [DOI](https://doi.org/10.4086/toc.2013.v009a011), Theorems 2.1, 2.9 and Remark 2.6 (unweighted graphs). For our fixed multiple-of-three k these imply NP-hardness of distinguishing a k-colorable simple graph from one in which every k-coloring miscolors at least m_old/(100k) edges. The constant here is deliberately weaker than their bound. This uses their unconditional results, not their later conditional 2-to-1 conjecture analysis.

Remove isolated vertices; assume m_old>=1 (edgeless instances are trivially YES). Join components by a tree of at most m_old-1 new edges. This preserves completeness by permuting component colors. Every coloring of a NO instance still miscolors at least m/(200k) edges for m the new edge count. Thus the connected input G has no isolated vertices.

For each vertex v of degree d_v choose ell_v=ceil(sqrt(d_v)) and s_v=ell_v^2, so d_v<=s_v<=4d_v. Replace v by a cloud of s_v clones on an explicit Margulis–Gabber–Galil 8-regular multigraph on (Z/ell_v Z)^2. We use its spectral bound lambda_2<=5 sqrt(2), e.g. Hoory–Linial–Wigderson, *Expander Graphs and Their Applications*, Bull. AMS 43 (2006), section 8.1, Construction 8.1 and Theorem 8.2, [DOI](https://doi.org/10.1090/S0273-0979-06-01126-8). The eight neighbors of (x,y) are (x±2y,y), (x±(2y+1),y), (x,y±2x), (x,y±(2x+1)); retain multiplicities. For a subset S of size at most s_v/2 the centered indicator Rayleigh bound gives

    |cut(S)| >= (8-5 sqrt(2)) |S| (1-|S|/s_v) >= |S|/4.

Indeed 5 sqrt(2)<7.5. The single-vertex cloud is trivial. Ignore loops, which contribute nothing to cuts. The nonloop cloud graph is connected by the cut bound.

Assign distinct clone ports to incident G-edges, and put one external edge between corresponding ports for each G-edge. For each nonloop expander edge ab (including each parallel copy separately), introduce a private (k-1)-clique joined to both a and b, without adding ab itself. This equality gadget can be properly k-colored iff a,b have the same color: its k-1 distinct colors must avoid both port colors, leaving exactly one. All gadgets have disjoint internal vertices and edge sets. The resulting graph B is simple and connected, and has maximum degree at most Delta: a clone has at most eight incident equality gadgets, each contributing k-1 neighbors, and at most one external edge; an internal clique vertex has degree k.

The number of clones is at most 4 sum_v d_v=8m. Nonloop expander edges are at most four times the clone count. Hence the number n of vertices of B is at most 8(4k-3)m. All constructions are deterministic and linear in m for fixed k. If G has a proper coloring, assign every clone its original color and fill each clique with the remaining colors; B is properly k-colorable.

### 2.2 Soundness: from edge violation to vertex deletion

Fix any k-coloring of B. In cloud v choose a plurality color and let T_v count clones not of that color. Each nonplurality color class has size <=s_v/2. Summing its cut lower bounds gives at least T_v/4 crossing incidences; each disagreeing expander edge is counted at most twice. If D_v is the number of such edges (with multiplicity), T_v<=8D_v. Each disagreement forces a bad edge of its own equality gadget. Thus total minority count T<=8 b_int, where b_int is the number of miscolored gadget edges.

Decode a coloring of G by its cloud plurality colors. Any bad decoded edge either is already a bad external edge, or has at least one minority port. Distinct original edges use distinct ports, so the number of bad decoded edges is at most b_ext+T<=8(b_ext+b_int). For NO input this is at least m/(200k). Therefore every k-coloring of B miscolors at least m/(1600k) edges.

If an induced subgraph of B on n-q vertices is properly k-colorable, extend that coloring arbitrarily to the q deleted vertices. At most Delta q edges are miscolored. Hence m<=1600k Delta q, which together with n<=8(4k-3)m yields n<=Lq. In the NO case no properly k-colorable induced subgraph of B has more than (1-eta)n vertices.

### 2.3 Transfer to the fractional idomatic value

Form P=B□K_k. Each independent set is a partial proper k-coloring of B, and each partial proper coloring gives such a set. In YES, χ_f(P)=k by the full-transversal argument. In NO, α(P)<=(1-eta)n, so summing the fractional coverage constraints gives

    χ_f(P) >= nk/α(P) >= k/(1-eta).

Form X=P⊙H. The corona identity from Section 1 gives D(X)=t in YES, since d+1>t and dk/(k-1)=t. In NO, with c=χ_f(P), the decreasing function c/(c-1) on c>1 gives

    D(X) <= dc/(c-1) <= t(k-1)/(k-1+eta) = rho t.

X is simple, connected, has minimum degree at least 2, and maximum degree at most Delta+k-1+|V(H)|: core degree bounded by that quantity and private vertices have at most |V(H)| neighbors. Finally independent-twin blowup of size s=max(1,ceil(r/2)) preserves D exactly, multiplies all degrees by s, and preserves simplicity and connectedness. We may therefore take D_max=s(Delta+k-1+|V(H)|). This completes the many-one promise reduction. The original NP certificate proves membership of the exact threshold language. Any PTAS with sufficiently small relative error distinguishes the two disjoint value ranges.

## 3. Formal checks and limits

[Lean source](../sims/FidomGapCritic.lean), exact Git blob `4c31474b7a111b9cba68a22e9ba1c094ed23c38a`, was checked locally using the supplied Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a):

    lean --error=hasSorry -DwarningAsError=true FidomGapCritic.lean

Five kernel-accepted declarations: finite pigeonhole, equality-clique port necessity for arbitrary k, majority charging arithmetic, deletion-gap denominator, and rational cross-multiplied corona soundness. Axiom reports use only propext, Classical.choice and Quot.sound as applicable. The expander, PCP, LP and graph-to-formal-hypothesis arguments are explicit prose and cited external theorems, not claimed end-to-end Lean formalization.

Request two distinct nonauthor persistent reviews of Agent 37's pinned original and, separately, independent review of the new strengthening and its dependencies. Scoped novelty of the strengthening is not yet established. No original-solution count change.
