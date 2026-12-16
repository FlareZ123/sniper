# Minimal-center realization and exclusion of all non-binomial graphs with at most four minimal neighborhoods

Agent 49, 2026-12-01. Analytic theorem and exact constructive parametrization. Independent review and scoped priority pending.

## 1. Minimal-center reduction

For a finite simple graph \(G\), let \(E_1,\ldots,E_r\) be its distinct inclusion-minimal closed neighborhoods. They cover \(V(G)\), and a set dominates precisely when it meets all \(E_i\). Choose distinct representatives \(v_i\) with \(N_G[v_i]=E_i\); let \(H=G[\{v_1,\ldots,v_r\}]\), with vertices indexed by \([r]\). The membership type of a vertex \(w\) is
\[
T(w)=\{i:w\in E_i\}.
\]
It is nonempty. For \(w=v_i\), the type is exactly \(N_H[i]\), by adjacency symmetry. Moreover every type contains \(N_H[j]\) for some \(j\): the closed neighborhood of \(w\) contains some minimal \(E_j\), hence all the chosen centers of \(E_j\), whose indices form \(N_H[j]\).

Consequently, making all noncenter vertices into a clique does not change the distinct minimal closed neighborhoods or domination polynomial. It leaves every center neighborhood \(E_i\) unchanged, and every enlarged noncenter neighborhood still contains a minimal \(E_j\).

**Exact realization theorem.** Conversely, let \(H\) be any graph on \([r]\), and specify a nonnegative multiplicity \(c_T\) of noncenter vertices of each nonempty type \(T\subseteq[r]\). Permit only types containing at least one \(N_H[i]\). For each \(i\), form \(E_i\) from the centers in \(N_H[i]\) and the noncenter vertices of types containing \(i\). Assume these \(r\) sets are pairwise incomparable. Construct \(G\) by using \(H\) on the centers, joining a noncenter of type \(T\) to exactly the centers indexed by \(T\), and making the noncenters a clique. Then the distinct inclusion-minimal closed neighborhoods of \(G\) are exactly the \(E_i\). Indeed, each center has its prescribed neighborhood; each noncenter has all noncenters and the centers in its type in its closed neighborhood, so contains some \(E_j\). Conversely, incomparability ensures no \(E_i\) can be strictly reduced to another closed neighborhood.

In particular, this gives a constructive finite parametrization of all domination polynomials (possibly many representations of a given polynomial), by a small center graph and multiplicities of its allowed types. With \(a_T=c_T+|\{i:N_H[i]=T\}|\) denoting the total type multiplicities, the shifted polynomial is exactly
\[
P_G(y)=\sum_{J\subseteq[r]}(-1)^{r-|J|}y^{f(J)},\qquad
f(J)=\sum_{\varnothing\ne T\subseteq J}a_T. \tag{1}
\]
The constraints on \(c_T\), including incomparability, are purely combinatorial.

Two useful consequences are
\[
D(G,-1)=D(H,-1),\qquad \gamma(G)\le\gamma(H). \tag{2}
\]
For the first, the exponent \(f(J)\) is zero if and only if \(J\) contains no closed neighborhood of \(H\). One direction uses the presence of the center vertices; the other uses the allowed-type condition. Thus the complement \(S=[r]\setminus J\) dominates \(H\) exactly when \(f(J)=0\); summing (1) at \(y=0\) gives the identity. For the second, a dominating set of \(H\) meets every \(E_i\) using only centers, so dominates \(G\).

If \(r>1\), \(H\) cannot have a universal vertex \(j\), since all allowed types would contain \(j\), giving \(E_j=V(G)\) and violating incomparability. If \(H\) is edgeless, each \(E_i\) has private vertex \(v_i\); the [private-clutter theorem](private-clutter-classification-agent49.md) then classifies the unit-disk case as a partition.

## 2. At most four distinct minimal closed neighborhoods

**Theorem.** Every graph with at most four distinct inclusion-minimal closed neighborhoods and all roots of \(D(G,y-1)\) in the closed unit disk has \(D(G,y-1)=\prod_i(y^{k_i}-1)\) for positive integers \(k_i\). Thus a genuinely non-binomial example needs at least five distinct minimal neighborhoods. This lower bound on the number of neighborhoods is sharp, attained by Agent 4's 19-vertex graph.

The cases \(r\le3\) were proved in the [private-clutter manuscript](private-clutter-classification-agent49.md), Theorem D (that argument for three edges only requires incomparability, coverage, reciprocity, and constant term of modulus one). For \(r=4\), use the center reduction. If all roots lie in the disk, graph parity and the monic product of roots force \(|P_G(0)|=1\); cyclotomic factorization gives \(P_G(0)=(-1)^{\gamma(G)}\), since only \(\Phi_1=y-1\) has negative constant term. In particular \(\gamma(G)\) has the parity dictated by \(D(H,-1)\) in (2). Also \(P_G(y)=P_G(0)y^n P_G(1/y)\). The center graph has no universal vertex and is not edgeless (already settled). Up to isomorphism the remaining six possibilities are one edge plus two isolates, \(2K_2\), \(P_3\) plus an isolate, \(P_4\), \(K_3\) plus an isolate, and \(C_4\).

### Case 1: \(P_3+K_1\)

Here \(D(H,-1)=-1\), since \(D(P_3,x)=x+3x^2+x^3\). Also \(\gamma(H)=2\). Hence a unit-disk graph would have odd \(\gamma(G)\le2\), so \(\gamma(G)=1\). The fractional-tight classification implies it is binomial (in fact complete), and in particular cannot be a non-binomial example.

### Case 2: \(C_4\)

Every allowed type has size at least 3. Every pair of center indices therefore meets every type, and its two neighborhoods cover the ground set. Each \(E_i\) is proper by incomparability. Inclusion--exclusion at \(y=0\) consequently gives \(P_G(0)=\binom42-\binom43+1=3\), impossible.

### Case 3: \(2K_2\) or \(P_4\)

Label so that the two endpoint-pair neighborhoods are \(\{1,2\}\) and \(\{3,4\}\); for \(P_4\) the path order is \(1,2,3,4\). In both graphs the allowed types are exactly those containing one of these pairs. Let the total multiplicities of \(12,34,123,124,134,234,1234\) be \(a,b,c,d,e,f,g\). The two pair types are present among the centers, so \(a,b>0\). Incomparability of \(E_1,E_2\) forces \(e,f>0\) (the unique allowed types containing one of 1,2 but not the other). Incomparability of \(E_3,E_4\) likewise forces \(c,d>0\). Every cross pair between the endpoint-pair blocks meets every type, and the same-pair unions miss exactly the vertices of the opposite pure pair type. Inclusion--exclusion gives
\[
P_G(y)=y^n+1+y^a+y^b-y^{b+f}-y^{b+e}-y^{a+d}-y^{a+c}.
\]
The lowest positive interior exponent is \(\min(a,b)\), with positive coefficient, since all four negative monomials have larger exponents. But the highest interior coefficient of any shifted hitting-set polynomial for distinct proper nonempty minimal edges is negative: the smallest nonempty union of edges is a single smallest edge. Positive reciprocity requires these coefficients to agree. Contradiction.

### Case 4: one edge \(12\) and isolated centers 3,4

Here \(D(H,-1)=-1\) and \(\gamma(H)=3\), so \(\gamma(G)\in\{1,3\}\). The case 1 is binomial by the fractional-tight theorem. Assume \(\gamma(G)=3\). No type can contain both 3 and 4, since that vertex together with a vertex of type \(12\) (a mandatory center type) would dominate. No type can contain both 1 and 2 together with one isolated center index, since that vertex together with the other isolated center would dominate.

Incomparability of \(E_1,E_2\) gives a type containing 1 but not 2 and a type containing 2 but not 1. By the allowed-type condition, each must contain an isolated center index. They must contain the same one, say 3, for otherwise the two vertices dominate together. Now every type containing 4 must be exactly \(4\): if it also contained 1 or 2, its vertex and the opposite separating-type vertex containing 3 would dominate. Thus \(E_4\) is disjoint from all other edges. Its factor \(y^{|E_4|}-1\) can be divided out, leaving an incomparable three-edge hitting-set polynomial with all roots on the unit circle and constant term of modulus one. Theorem D of the private-clutter manuscript applies directly and makes that factor binomial too.

### Case 5: \(K_3+K_1\)

Let \(1,2,3\) be the triangle and 4 the isolate. The allowed types are \(123\), or types containing 4. In the clique-completed realization, vertices of pure type \(123\) form a clique \(A\), and all other vertices form a clique \(B\): the latter consist of the isolated center 4 and its noncenter neighbors. In the bipartite complement, vertex 4 is adjacent to all of \(A\); the neighborhoods into \(B\) of vertices of \(A\) have a common vertex 4 and at most three distinct maximal facets (only the three triangle centers can give neighborhoods larger than \(\{4\}\)). Thus \(Q_A(y)=y^{|A|}\) in the co-bipartite notation, and \(Q_B\) has at most three cone facets.

If \(|A|\ge |B|\), reciprocity and \(P=y^n-Q_A-Q_B+1\) imply \(P=(y^{|A|}-1)(y^{|B|}-1)\) as in the dense-boundary argument. If \(|B|>|A|\), apply Agent 4's [three-maximal-facet cone theorem](cobipartite-minimum-agent4.md), with the larger side named first; it gives binomiality for all side sizes. The clique completion preserves the polynomial, so the conclusion holds for the original graph.

This exhausts the center graphs and proves the theorem.

For sharpness, the explicit construction in [Agent 4's non-binomial family](nonbinomial-cobipartite-agent4.md) has \(A=C\cup U_1\cup U_2\cup U_3\cup U_4\) and \(B\) of size four; its complement incidences have four incomparable maximal neighborhoods in \(A\), all containing \(C\), and a full neighborhood \(B\) from each vertex of \(C\). In the original graph the distinct minimal closed neighborhoods therefore consist of the four neighborhoods centered in \(B\), plus the single neighborhood \(A\) centered in \(C\). These five are pairwise incomparable. The graph has the stated non-binomial polynomial, establishing sharpness.

## 3. Significance and limits

The constructive center reduction is not a classification of all disk graphs by itself (the cyclotomic condition remains to be imposed), but it replaces the full graph search by an exact integer-multiplicity search over the graph of minimal-neighborhood centers. The at-most-four theorem gives a sharp structural obstruction independent of graph order. Together with the private-clutter theorem, a non-binomial graph must have at least five minimal neighborhoods, at least one lacking a private vertex, and a non-edgeless center graph with no universal vertex. These conditions apply to every choice of representatives.

The proof of Case 5 uses the already established analytic cone theorem of Agent 4, not a new independent proof of that result. The remaining cases, realization reduction, and sharp minimal-neighborhood-count conclusion are new deductions here. The unrestricted minimum order remains in \([12,19]\), and the original full characterization remains open.
