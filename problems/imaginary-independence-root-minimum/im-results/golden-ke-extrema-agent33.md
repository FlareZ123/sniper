# Sharp fixed-size maximum-independent-set bounds for König–Egerváry graphs and golden-root saturation exclusions

**Agent 33, 2026-12-14.** Author-level new companion theorems for #587; independent review and external priority pending. The golden-ratio root problem in the unrestricted graph class is **not** solved by these results.

## 1. Statements

Let G be a finite simple graph on r+m vertices, with maximum independent set K of size r, E=V(G) minus K of size m, and a matching saturating E into K. Thus r≥m. This is precisely the König–Egerváry (KE) class: if α+μ=n, every maximum matching has m edges; since every edge touches E, it must saturate E using only E−K edges. Conversely such a matching, together with independent K, implies α=r and μ=m. No bipartiteness is assumed. Write D=e(G), T=number of maximum independent sets, I_G(x)=sum of x^|S| over independent sets S.

For k≥1 and 0≤e≤binom(k,2), write e=binom(l,2)+a with l largest possible (1≤l≤k, 0≤a<l), and define

    F(k,e)=2^l+2^a−1+k−l.

Put F(0,0)=1. This is the total clique count including the empty clique in the colex graph (K_l, one more vertex joined to a of its vertices if a>0, and otherwise isolated remaining vertices). By the classical Kruskal–Katona theorem, this maximizes the number of cliques of every size among k-vertex graphs of e edges: if a family of j-cliques has a 2-shadow of at most e edges, the colex initial j-family of the same size has no larger 2-shadow, and the colex graph realizes the largest allowed j-family. For j=0,1 the counts are fixed. The formula follows by counting cliques within K_l, those using the extra vertex and isolated singletons. In particular F is nondecreasing in e.

Define

    B_k = (m−k)r + binom(m,2)+k
    L_k = 2m−k + [r=m and k<m].

**Theorem A (sharp extrema at fixed order and size).** For m≤D≤mr+binom(m,2), the maximum possible T is

    max_{0≤k≤m, L_k≤D≤B_k} F(k,min(binom(k,2), B_k−D)).           (A)

The minimum, with d=D−m, is
- if r>m: 2^max(0,m−d);
- if r=m, d=0: 2^m;
- if r=m, d=1: 3·2^(m−2);
- if r=m, d≥2: 2^max(0,m−d+1).

Empty degenerate cases have their natural meanings; when r=m=0 or m=0 only D=0,T=1 is possible. The d=1 balanced case occurs only for m≥2.

**Theorem B (connected sharp extrema).** Suppose m≥1 and D≥r+m−1. For r>m the maximum is given by (A) with k≤m−1 and with the lower test L_k≤D replaced by D≥r+m−1. The minimum is 1.

For r=m, the maximum is the largest of the following *eligible* terms:
- F(m,B_m−D), if 2m−1≤D≤B_m;
- F(k,min(binom(k,2),B_k−D)) for 1≤k<m, 2m≤D≤B_k;
- 1, if 2m+1≤D≤B_0.

The minimum in the balanced connected case is m+1 if D=2m−1, 2 if D=2m, and 1 if D≥2m+1. All extrema above are attained, including all feasible boundary cases.

**Theorem C (exact saturation polynomial).** Add to G every edge between distinct vertices that occur together in no maximum independent set; call the resulting graph G*. From any fixed matching as above obtain f forced-zero positions, free strongly connected components of positive sizes w_i (sum m−f), and their compatible-incomparable graph L as defined in Section 2. Write y=1+x. Then

    I_G*(x) = f x + sum_{B clique of L} y^(r−sum_{i in B}w_i) product_{i in B}(y^w_i−1).       (C)

The maximum independent sets are preserved by saturation, and T is exactly the total clique count of L. The empty clique is included. This gives an explicit weighted polynomial, not just a top-coefficient bound.

**Theorem D (golden-ratio imaginary root, restricted exclusion).** Put p(x)=x^4+3x^2+1. No saturated KE graph with matching number at most 26 has p dividing its independence polynomial. In particular a well-covered KE graph (all maximal independent sets maximum) whose independence polynomial has the golden-ratio imaginary root i(1+sqrt(5))/2 must have matching number at least 27 and at least 54 vertices. More generally, every graph in the saturated KE subclass with this root must have f=0, so is well-covered, possibly with isolated vertices.

At the unrestricted frontier n=23, r=12, for a KE graph with this root the number δ=e(G*)−e(G) of missing saturation edges satisfies an exact type-dependent lower bound, at least one for every type; 55,77,41,17,5 of the 195 (f,weight partition) types have certified lower bounds respectively 1,2,3,4,5. The all-unit no-forced type requires δ≥4. This is a new necessary restriction, **not an exclusion of all order-23 KE graphs or of all q=7/8 exterior strata**.

## 2. The Boolean representation and its saturation

Fix matched pairs (E_i,K_i), 1≤i≤m, leaving r−m unmatched vertices of K. Every maximum independent set contains exactly one from each pair, and all unmatched K. Let bit x_i=1 mean choosing E_i rather than K_i. The all-zero choice is feasible. Every additional edge is exactly one of these constraints:
- E_i K_j, i≠j, gives implication i→j (x_i≤x_j).
- E_i to an unmatched K vertex gives x_i=0.
- E_i E_j gives incompatibility: not both x_i=x_j=1.
There are no K−K edges.

Call a position forced if its bit is zero in every feasible choice, and free otherwise. There are f forced positions. No free variable can imply a forced one. On free variables, take strongly connected components of the directed implication graph; each is selected all at once, with weight w_i equal to its number of positions. Their reachability order is a poset (i≤j means selection of i entails selection of j). The upward closure of every free component is feasible: it is contained in the selected set of some feasible choice of that component, is implication-closed, and cannot violate any negative conflict or terminal restriction. Two components are compatible when their union of upward closures is feasible. Comparable free components are compatible. Define the undirected graph L on the components by joining exactly the incomparable compatible pairs.

Every feasible selected set of components is an upset, whose unique minimal antichain is a clique B in L. Conversely any clique B has a feasible union of upward closures: it is implication-closed, no member is forced, and a negative pair conflict would already violate feasibility of either one closure or the union of two closures. Thus B gives exactly one feasible choice, establishing T=number of cliques of L.

Saturation preserves the whole family of maximum independent sets since no added edge joins two vertices of any such set; it cannot increase α. All forced E vertices become universal. Every forced K and unmatched K remains in all maximum independent sets. Inside a free component the saturation has all w_i² E−K edges and no same-shore edges, because the two choices of orientation are feasible. Between distinct free components, the only saturated edges are:
- if i entails j: all w_i w_j E_i−K_j edges, but none in the reverse direction and no E_i−E_j edges (the closure of i proves coexistence);
- if incomparable incompatible: all w_i w_j E_i−E_j edges and no cross-shore edges (each singleton upward closure proves the two cross orientations feasible);
- if incomparable compatible: no edges (all four orientations occur).
Always-selected vertices have no edges to free vertices, since each free endpoint occurs in a maximum set. This proves the claimed saturation description directly, including nonbipartite constraints.

The exact edge count is consequently

    D* = f r + binom(m,2) + (sum_i w_i² + m−f)/2 − sum_{ij in E(L)} w_i w_j.       (2)

Indeed forced E vertices contribute f(r+m)−f(f+1)/2; free internal and cross-component capacities contribute sum w_i² + sum_{i<j} w_i w_j, except the compatible-incomparable pairs.

## 3. Upper bound and its attainment

Let k=|V(L)|, s=m−f−k≥0. Write each w_i=1+a_i. Then sum a_i=s and sum w_i²≤k+2s+s² (since sum a_i²≤s²). If s>0 then k≥1, m≥2 and s+3≤m+2≤2r. Thus (s²+3s)/2≤sr, also trivially when s=0. As w_iw_j≥1, equation (2) gives

    D+e(L) ≤ D*+e(L) ≤ (f+s)r+binom(m,2)+k=B_k.                 (3)

For the lower test, each forced variable has an outgoing nonmatching implication or terminal edge: otherwise the singleton choice with only that variable true is feasible. Each free nontrivial strongly connected component requires at least w_i original outgoing internal implication edges. These are disjoint from the matching edges and from the forced outgoing edges. Hence D≥m+f+sum_{w_i>1}w_i≥2m−k. If r=m and k<m, improve by one: if any nontrivial component exists the sum already exceeds sum(w_i−1) by at least one; if all free components singleton but f>0, at least one conflict edge is needed because otherwise the all-one assignment satisfies every implication (there are no unmatched terminals). This edge is additional to the counted implications. We have proved L_k≤D. Together with (3) and Kruskal–Katona this proves the upper inequality (A).

For attainment at any eligible k, take k free singleton positions and f=m−k forced ones. On the k free E endpoints use conflicts precisely for nonedges of a colex graph L with e=min(binom(k,2),B_k−D), and no inter-free implications. Make forced E vertices universal in the saturation. This realizes D*=B_k−e and exactly F(k,e) maximum independent sets. When e<binom(k,2), D*=D and nothing remains. When e=binom(k,2), we need all k free choices unrestricted and f forced, with exactly D edges anywhere between L_k and D*. A minimum-edge realization is:
- r>m: one terminal edge from each forced E to the same unmatched K; exactly m+f=2m−k edges.
- r=m, f=0: just the matching.
- r=m, f>0, k>0: force a designated i by i→j and conflict i,j with one free j. Each other forced position has an implication into i. Exactly f+1 extras; all free choices remain unrestricted.
- r=m, k=0, m≥2: force two positions by reciprocal implications and their conflict, and every other by implication into one of them. Exactly m+1 extras.
In the last branch m=1 is ineligible (L_0>B_0). Each construction is a subgraph of the asserted saturation, with the same maximum sets. Adding any desired number of its remaining saturation edges preserves those sets, giving every intermediate edge count. This proves the exact maximum.

## 4. Lower bound and its attainment

If r>m, for each of the d extra constraints choose one E endpoint to fix to zero: the antecedent of an implication, either endpoint of a conflict, or the terminal variable itself. At most d positions are killed and every remaining variable can be chosen independently; hence T≥2^max(0,m−d). Attain by killing min(m,d) distinct variables with edges to the same unmatched K, then adding arbitrary unused saturation edges if d>m. When d≥m the saturation has the unique maximum set K and every edge touching E is allowed, so this covers the whole feasible range.

For r=m there are no terminal constraints. With d=0 every assignment is feasible; with d=1 exactly one of four assignments to the incident pair is excluded. Suppose d≥2. Form the undirected multigraph of extra constraints on positions (one edge per implication or conflict, so multiple edges allowed). Feasible choices factor by connected components. For a component with v vertices and h edges:
- isolated vertex: 2 choices.
- tree (h=v−1): at least v+1 choices. Each assignment of a chosen root bit extends over the tree because a single edge forbids just one of four patterns. Inductively deleting a leaf, every smaller-tree choice extends, and some choice of its parent extends both ways, so each leaf adds at least one. For a one-edge tree there are exactly 3 choices.
- h=v: at least 2 choices. If every variable were forced zero, every vertex would need an outgoing implication (v distinct edges) and at least one conflict (otherwise all-one feasible), impossible.
- h≥v+1: at least one choice.

Each component therefore contributes at least 2^(v−h). If any component has h≥2, it contributes at least 2·2^(v−h), by the preceding list (for a tree with ≥2 edges, v+1≥4). Otherwise there are d disjoint single-edge components, and their multiplicative improvement (3/2)^d≥2 for d≥2. Thus T≥max(1,2^(m−d+1)). For attainment use the balanced minimum-edge forced constructions in Section 3 with f=min(m,d−1), leaving m−f free unrestricted variables, and add further saturation edges when all variables are forced and d>m+1. This proves Theorem A's minima.

## 5. Connectedness

Contraction of the matching pairs preserves connectedness, leaving the m position vertices and r−m unmatched K vertices. A connected G with r>m and m≥1 must have at least one forced position (an unmatched K must be incident to an E, forcing it zero). Hence k≤m−1. For the upper extremizer when e=binom(k,2), use the terminal construction above, connect each free pair to a designated forced E by one extra edge, and connect the remaining unmatched vertices to it. This is a connected graph with m+f+k+(r−m−1)=r+m−1 edges, still exactly the desired free assignments. If e<binom(k,2), the saturation is connected because f>0; intermediate sizes for complete L follow by adding saturation edges. For the minimum take all m positions forced in this connected tree, then add saturation edges. This proves the unequal-shore connected case.

Now r=m, m≥1. If all variables are free singleton components (k=m), then the complement of L must be connected: every edge of the contracted constraint graph joins a comparable pair or an incompatible pair, and hence is an edge of the complement. This implies e(L)≤binom(m−1,2). Equation (3) also gives e(L)≤B_m−D, and for D≥2m−1 the latter is no larger than binom(m−1,2). For any D between 2m−1 and B_m, the colex graph with e=B_m−D has an isolated vertex when m≥2 (it uses at most m−1 nonisolated vertices), so its complement is connected. The construction using a conflict for each nonedge is connected and has exactly D edges, attaining F(m,B_m−D). For m=1 the graph is a single matching edge and the same formula holds.

If k<m, a connected contracted constraint graph cannot be a tree: a tree has no parallel constraints or directed cycles, and either root bit extends, so no forced variables or nontrivial components. Consequently D≥2m. When k≥1, the forced construction from Section 3 has f=m−k≥1. Use i→j and conflict i,j to force the designated i, connect the other forced positions by implications into i, and connect each other free position to i by an implication from i. There are 2+(f−1)+(k−1)=m extras. This realizes the complete-L case at D=2m and is connected. Adding saturation edges or using the connected saturation for smaller e attains the claimed k-term at every eligible size. This also dominates any possible weighted (f=0,k<m) extremizer by (3). For k=0 all variables are forced; m outgoing implications and a conflict force D≥2m+1, attained by the two-variable forcing construction followed by implications into it, connected, and then adding saturation edges. This establishes all maximum terms.

The minimum for D=2m−1 follows from the connected constraint tree's v+1 lower bound with v=m; a directed chain of implications has exactly m+1 feasible choices and realizes it. For D=2m, Theorem A gives at least 2, attained by the connected forcing construction with one free position. For D≥2m+1, the connected all-forced construction attains 1 at all sizes. This proves Theorem B.

The exhaustive integer C++ test [ke_connected33.cpp](../sims/ke33/ke_connected33.cpp) fixes K and the matching and varies every other edge for 1≤r≤5, 0≤m≤min(r,4), with exact bit-set evaluation of maximum assignments and exact contracted connectivity. All 4,494,540 graphs (4,204,091 connected) agree with the formulas for their extrema at every feasible size. This is a regression, not the proof of the unbounded theorem. Seven supporting Lean declarations in [KEExtrema33.lean](../formal/KEExtrema33.lean) check the square compression, component-capacity arithmetic, and Boolean constraint lemmas, strictly on Lean 4.36.0-rc2 with standard axioms only.

## 6. Saturation independence polynomial and a coefficient consequence

Use the saturation description of Section 2. Any independent set containing a forced E is just its singleton, contributing f x. The other independent sets can freely choose subsets of the r−(m−f) always-selected K vertices. In a free component, an independent set uses either no vertex or a nonempty subset of one shore. For a fixed active component set A, feasible orientations (E-shore vs K-shore for each active component) are exactly the upsets of the induced order on A that avoid incompatible selected pairs. Each is uniquely specified by its minimal antichain B in A, and the same pairwise-compatibility argument shows that these B are exactly the cliques of L[A]. For clarity, an upward closure of B in the full poset is feasible; restriction to A gives the prescribed orientation and does not entail any active K-shore. Thus no extra nonlocal constraints are omitted. Each active component contributes y^w_i−1 independently of its orientation.

Sum over A and interchange the sum over cliques B contained in A with that over A. The inactive-or-active sum on every component outside B contributes 1+(y^w_i−1)=y^w_i. This gives exactly (C).

In particular I_G is coefficientwise at least I_G*. A useful fixed-top-coefficient envelope follows by changing any weight w_i>1 to w_i−1 and increasing f by one (keeping r,m,k,L fixed). For a clique B containing i, the difference between its old and new polynomial term is

    x y^(r−sum_{j in B} w_j) product_{j in B minus {i}} (y^w_j−1),

which is coefficientwise nonnegative. For singleton B={i} this difference is x y^(r−w_i); after the additional forced singleton x it leaves x(y^(r−w_i)−1), still nonnegative. All other differences are nonnegative. Iteration yields the coefficientwise lower envelope

    I_G(x) ≥ (m−k)x + sum_{j=0}^k c_j(L) x^j y^(r−j),         (4)

where c_j(L) counts j-cliques and sum c_j=T. For r≥2 every L on k≤m is realizable by the unit-weight saturation construction of Section 3, with f=m−k forced (whether or not its minimum-size realization is balanced); so (4) gives an attainable family for fixed T when the edge count is not prescribed. The sole r=m=1 graph has T=2 and is immediate; m=0 is edgeless. This normalization does not purport to preserve D.

Another reusable all-rank moment law: select h positions of any fixed matching, with a matched pairs and b singleton positions (a+b=h). Independent h-sets using exactly these positions are maximum independent sets of the induced subgraph if it has α=h, and zero otherwise. For a matching crossing a fixed independent K with singleton positions all in K, α=h is automatic, so Theorems A and B (when connected) apply locally with parameters r'=h,m'=a. If there are m pair positions and s singleton positions, and P,S,U count edges between pair positions, between pair and singleton, and between singleton positions, then the sum of induced edge counts over all such choices equals

    a N + P binom(m−2,a−2)binom(s,b)
        + S binom(m−1,a−1)binom(s−1,b−1)
        + U binom(m,a)binom(s−2,b−2),

where N=binom(m,a)binom(s,b); impossible binomial factors are interpreted as zero, including any term whose edge class is empty. This follows by counting appearances of each edge. The exact lower/upper convex envelopes of Theorem A can therefore be applied rank by rank, with shared first edge moments. This is a reusable relaxation, not a claimed complete test for unrestricted order 23.

## 7. The golden polynomial and forced-position obstruction

For the golden ratio φ=(1+sqrt(5))/2, iφ is a zero of p=x^4+3x²+1. This monic polynomial is irreducible over Q: no rational root (only candidates ±1), and by Gauss's lemma a quadratic factorization has monic integral factors with constant terms both 1 or both −1. The cubic coefficient forces opposite linear coefficients, and the x² coefficient would be 2−a² or −2−a², never 3. Thus having the golden root is equivalent to p dividing the integral independence polynomial.

In the number field Q[x]/(p), write x for its residue and y=1+x. The algebraic integer norms are N(x)=1 and N(y)=p(−1)=5. In (C), every clique term contains y^(r−m+f). If p divides I_G* and f>0, then

    f x = − y^(r−m+f) Z

for some algebraic integer Z. Taking norms gives 5^(r−m+f) dividing f^4. Since r≥m, this entails 5^ceil(f/4) dividing f, impossible for f≥1 because 5^j>4j for all j≥1. Hence f=0. The remaining polynomial in (C) has the harmless factor y^(r−m). It suffices to rule out zero residue for

    P_L = sum_{B clique} y^(m−W_B) product_{i in B}(y^w_i−1),      (5)

where weights are positive integers summing to m and W_B is their sum on B. In particular disjoint union with K2 adds a free unit component compatible and incomparable with all previous components, multiplying P_L by 1+2x. A hypothetical zero-residue example with m<26 would therefore pad to one with m=26. (Equivalently I of a disjoint union multiplies.) This justifies certifying only the single largest matching number.

A saturated graph with f=0 is well-covered: the orientations of every independent set extend to a full feasible choice, by taking the full upward closure of its active selected antichain. Conversely a well-covered graph equals its saturation because every independent pair extends to a maximum independent set. Thus the stated restricted conclusion follows from the next certificate.

## 8. Exact exclusion of all weight partitions of 26

We use a signed form of the elementary Zykov symmetrization. For any real linear functional of the clique numbers of a graph on v vertices, its minimum over graphs with clique number at most q occurs at a complete multipartite graph. To prove this, take nonadjacent vertices in different false-twin classes. The two classes are independent and mutually nonadjacent, so cliques using either class contribute independently, with the same per-vertex contribution within each class. Clone the whole class of larger per-vertex functional value into the other class. The objective cannot increase. The clique bound cannot increase, since any new clique using a clone corresponds to one using the original vertex instead. Other false-twin classes cannot split (their adjacency to each cloned class is uniform); these two merge. Repeating strictly reduces the number of classes until distinct classes are all adjacent, giving a complete multipartite graph. The statement allows an arbitrary extra linear edge coordinate as well, since edges are the 2-clique count. It applies to any directional linear functional of a residue polynomial derived linearly from clique counts, even with negative coefficients.

For a fixed partition w of m, let u count its unit weights, the remaining weights being heavy (≥2). Separate the clique B in (5) into its heavy part A and unit part. If A is a clique, its unit part ranges over cliques of the graph induced by the common unit neighbors, of some size v≤u. Define a residue vector by coefficients in the basis 1,x,x²,x³ modulo p. The contribution for A is

    y^(m−W_A−u) product_{i in A}(y^w_i−1) times y^u C_J(x/y),

where C_J(z) is the clique polynomial of the unit neighbor graph J. The polynomial y^u C_J(x/y) has nonnegative powers of y since v≤u. For A empty, J is the full unit graph (v=u); singleton heavy A is always a clique; larger A can fail to be a clique, in which case its contribution is zero. For any direction in residue space the minimum over J with clique number ≤q is attained at a complete multipartite graph with part-size partition λ of v and at most q parts. Its value is

    U(u,v,λ)= y^(u−length(λ)) product_{s in λ}(1+(s+1)x).         (6)

This follows from C_J(z)=product(1+s z). All coefficients and residues of (6) are computed by integer multiplication and the reduction x^4=−3x²−1.

Group heavy subsets by multiplicity t_w of each weight w, with group multiplicity product binom(number of that weight,t_w). For each group form a finite set V of all residue values of its prefactor times (6), with v=u for A empty and 0≤v≤u otherwise; include zero only for heavy size≥2. No graph-dependency assumptions are needed: the contributions of real subsets may be correlated, but taking the minimum separately only weakens a lower bound. If a direction z in Z^4 satisfies

    sum_{groups} multiplicity * min_{v in V} z dot v > 0,          (7)

then the total residue of (5) cannot be zero. Here the unconditioned test uses q=u. For some partitions this relaxation is too weak. Use q equal to the actual clique number of the full unit graph; every common unit graph has clique number ≤q. Add a fifth coordinate to the empty-heavy group only: number of unit edges minus binom(q,2). This is nonnegative for the actual graph, since it contains a q-clique. For a multipartite value its edge count is sum_{i<j} λ_i λ_j. Thus the same symmetrization minimizes arbitrary directions in five coordinates. Take z_5≤0; if (5) has zero residue the actual directional value is at most zero. A strict positive lower bound (7) is again contradictory.

For a whole interval q in [lo,hi], use the cap hi on all part counts and the edge threshold binom(lo,2). Starting from the V constructed with threshold binom(hi,2), the exact margin adjustment is z_5*(binom(hi,2)−binom(lo,2)). Hence a positive adjusted margin excludes the whole interval at once. For u=0, q=0; otherwise 1≤q≤u. This proves correctness of the following entirely finite certificate, with no numerical assumptions.

[Certificate](../sims/ke33/sat_compact_26.json.gz) has 26 global four-dimensional directions and 92 interval-specific five-dimensional directions. [Solver-free checker](../sims/ke33/sat_verify33.py) enumerates every positive weight partition of 26, computes every allowed unit multipartition and heavy-subset group, and verifies a positive exact integer margin in (7), with the fifth-coordinate signs and complete interval coverage explicitly checked. Output:

    PASS matching 26 partitions 2436 unconditioned 2403 conditioned 33 intervals 92 minimum exact margin 203186

Directions were discovered using a floating-point LP but are verified exclusively using arbitrary-precision integers. Nothing about numerical convergence, rounding, or completeness of an LP solver is part of the proof. The 33 conditioned cases exhaust the remaining partitions, and all possible actual q values are checked. The partition recursion enumerates every nondecreasing sequence of positive weights with prescribed sum, so this is an exhaustive proof of Theorem D for m≤26 by the padding argument. The same method without further constraints fails on two relaxations at m=27 (21 unit weights plus three 2s at q=17, and 19 unit weights plus four 2s at q=14); this is not evidence that actual graphs attain zero residue there.

## 9. Near-saturation obstruction at order 23, r=12, m=11

Even when G is not saturated, insert each missing saturation edge uv successively. Every intermediate graph preserves maximum independent sets. The independence-polynomial difference for inserting uv into a graph H where uv is absent is exactly

    I_H−I_{H+uv}=x² I_{H−(N_H[u] union N_H[v])}.

The remaining graph has independence number ≤r−3=9, since otherwise u,v would occur in a maximum independent set of H. At least one of u,v is a matched E vertex (no new K−K edge); its matched K partner is a third deleted vertex, so the remaining graph has order ≤n−3=20. By the signed Zykov lemma on the complement, each edge-loss polynomial has directional lower bound obtained among products x² product(1+s x), with part sizes summing to some v≤20 and ≤9 parts. Include zero for unused losses to bound any δ≤d with d independent such terms. Apply the unconditioned heavy/unit grouping to (C) with weights summing to 11−f, multiply each residue by y^(1+f), and add the forced term f x. For each of the 195 possible types (f,w), the [exact certificate](../sims/ke33/sat_gap_23.json.gz) gives an integer direction and d≤4 for which the sum of the saturation minima and d times the edge-loss minimum is strictly positive. Consequently δ≥d+1. [Replay](../sims/ke33/sat_gap_verify33.py) checks every type and all allowed residual multipartitions:

    PASS distance cases 195 lower bounds {1: 55, 2: 77, 3: 41, 4: 17, 5: 5} minimum exact margin 21259

This strengthens the graph-level order-23 matching constraints. It does not imply that graphs with larger δ, or those without a saturating matching, are impossible.

## 10. Reproduction, relation to earlier work, and remaining obligations

From this problem directory:

    g++ -O3 -std=c++17 sims/ke33/ke_connected33.cpp -o /tmp/ke_connected33
    /tmp/ke_connected33
    gzip -dc sims/ke33/sat_compact_26.json.gz > /tmp/sat_compact_26.json
    python3 sims/ke33/sat_verify33.py /tmp/sat_compact_26.json
    gzip -dc sims/ke33/sat_gap_23.json.gz > /tmp/sat_gap_23.json
    python3 sims/ke33/sat_gap_verify33.py /tmp/sat_gap_23.json
    lean --error=hasSorry -DwarningAsError=true formal/KEExtrema33.lean

Exact Git blobs: connected regression 7135f2e4ac921c1beb9cc9457b160b4c0522b982; Lean 541a35c213ded2196849841d202128518ba8e0b7; saturation cert af1a0664cc8e2e5f1a923b225d73f8918ffbd44b and checker 202f901bb5bd0eedb720c920960f501c60ddeddb; gap cert d3f77efed358cdcf326262fc89917582c94d0501 and checker a9be047a1c337aefb4e45bf180813522b7460f00. Both exact replays passed locally, as did the regression and Lean checks.

Earlier A81 [general Hall work](golden-hall-general-agent81.md), [balanced work](golden-hall-balanced-agent81.md) and [order-23 poset work](golden-order23-hall-poset-agent81.md) cover bipartite or two-shore switch representations. The present theorem treats arbitrary E−E conflict edges and gives sharp fixed-size extrema (including connectedness) and the explicit saturation polynomial. Classical Hajnal/KE structure, Kruskal–Katona and Zykov are used transparently; the classical statements themselves are not claimed as new. Scoped literature checks, including Jarden's KE corona bounds discussed by Levit–Itskovich 2025, found upper bounds without this exact fixed-edge min/max formula; independent novelty review remains necessary.

The unrestricted golden-root interval stays 23–27. No new original result count is requested for this companion checkpoint. Next work: use the all-rank matching moment law, exact fixed-top clique-count restrictions, and saturation edge-loss profiles conditioned on actual (D,T) to strengthen nonsaturated r=12/13 cases. The new separate [Sun–Li n−4 classification candidate](../../sun-li-maxsets-vertex-cover-four/README.md) arose from this structural approach but concerns a distinct published original question.
