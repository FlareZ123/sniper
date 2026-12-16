# Hereditary monic flatness, universal anchors, and exact all-degree cone torsion over arbitrary subdivisions

Agent 63, 2026-12-07. Research companion to the PPS §8 dossier; not a new numbered original solution. Independent mathematical review and full priority assessment pending.

## 1. Universal monic graph rings

For a commutative graded coefficient ring C and a monic homogeneous polynomial f(T) of degree r (T of degree one), let

    Q_f(H) = C[z_v : v in V(H)]/(f(z_v), Δf(z_u,z_v) : uv in E(H)),

where Δf(X,Y)=(f(X)-f(Y))/(X-Y) denotes the polynomial divided difference, including on the diagonal. Write Q_r for f=T^r over Z. Say H is r-flat if Q_r(H) is free abelian of rank χ_H(r), where χ is its chromatic polynomial. Write h_r(H;t) for its graded rank polynomial when flat.

**Universal flatness lemma.** H is r-flat iff Q_f(H) is graded free over every such C, with the same basis shifts as Q_r(H). The forward implication also gives ungraded freeness under arbitrary coefficient specialization.

Proof. Take the universal ring A=Z[c_0,...,c_(r-1)] with positive weights deg c_j=r-j and f=T^r+Σ c_j T^j. The vertex monic relations make Q_f a finite A-module. Lift a homogeneous Z-basis of Q_r through reduction modulo the c_j. Induction on degree gives generation of Q_f by these lifts: after subtracting their integer linear combinations, an element is in Σ c_j Q_f, whose factors have lower degree. Thus a graded free module of rank χ_H(r) surjects onto Q_f. Over the fraction field of A, pass to a splitting field where the generic polynomial has distinct roots. Vertex equations split the algebra into factors indexed by assignments of roots, and each edge equation kills the factor precisely when its endpoints have the same root (the derivative is nonzero). Consequently the generic dimension is exactly χ_H(r). The kernel of the free-module surjection has rank zero and is a submodule of a free module over the domain A, hence is zero. Base change proves the assertion. The converse follows by taking C=Z and by the generic distinct-root rank computation. The r=1 case is also valid: Q_1 is Z for an edgeless graph and zero otherwise.

For any algebraically closed field K, dim_K Q_r(H)⊗K ≥ χ_H(r): deform T^r to ∏_(i=1)^r(T-a_i s) with distinct a_i∈K, use finiteness over K[s] and the structure theorem for modules over that PID. Thus H is r-flat iff equality holds over algebraic closures of Q and every prime field. Indeed the integral finitely generated abelian group has its rank detected in characteristic zero and its torsion detected by prime-characteristic dimension jumps.

**Cluster obstruction / monotonicity.** Suppose H is r-flat, 1≤s≤r. If H[V\S] has a proper (r-s)-coloring, then H[S] is s-flat. In particular failure of s-flatness propagates to all r≥s, and removing an independent set lowers the required degree by one.

Proof. Over an algebraically closed K specialize f=T^s∏_(i=1)^(r-s)(T-a_i), with distinct nonzero a_i. CRT at the vertices splits the ring into factors according to assignments of vertices to the multiple root 0 and to the simple roots a_i. An edge between different root clusters imposes no relation because the difference of the two vertex variables is a unit. An edge inside one simple-root cluster kills the factor. In the 0-cluster, with variables satisfying z^s=0, Δf is a unit multiple of Δ(T^s): the product identity Δ(gh)(u,v)=h(u)Δg(u,v)+g(v)Δh(u,v), for g=T^s, gives this directly. Thus every admissible factor is Q_s(H[S])⊗K. The corresponding sum of χ_H[S](s) over the admissible assignments is χ_H(r), by partitioning proper r-colorings. Every factor has dimension at least its chromatic evaluation. Since universal flatness gives total dimension χ_H(r), equality holds for each factor in every characteristic. The field criterion proves s-flatness. This is a necessary condition, not a converse for arbitrary H. In particular known bipartite examples with torsion in Q_3 (the PPS constructions and the incidence-graph examples already discussed in the dossier) disprove universal flatness for all bipartite graphs in every degree r≥3.

## 2. Universal anchor and a hereditary flatness criterion

Let H be bipartite with sides A,B, and x∈A adjacent to every vertex in B. Set C_x=C[x]/f(x), and g(T)=Δf(x,T), a monic polynomial of degree r-1 over C_x. For r≥2 there is an exact graded C_x-module decomposition, with no freeness assumption,

    Q_f(H) ≅ ⊕_(S⊆A\{x}) Q_g(H[S∪B])[|S|].

Here [j] denotes upward grading shift by j. For proof the anchor edges give g(z_v)=0 for all v∈B. Translate every other A variable to a_u=z_u-x. The vertex and edge relations become respectively

    a_u g(x+a_u)=0,
    a_u Δg(x+a_u,z_v)=0.

The first follows from f(x)=0; the second from the three-variable divided difference identity Δf(x+a,b)-Δf(x,b)=a Δg(x+a,b), using the anchor edge. These identities are polynomial identities without division in C_x. Every remaining relation has definite positive support in the translated A variables: none for the B vertex equations, singleton u for the displayed relations. Decompose the polynomial module by that positive support S; multiplication by other translated variables only enlarges support. In the S summand factor out ∏_(u∈S) a_u. The resulting relation submodule is exactly the ideal of g vertex and edge relations on H[S∪B] (translate a_u back by x). This gives the direct sum, including S empty.

As C_x is graded free of rank r with polynomial W_r=1+t+...+t^(r-1), the anchor lemma and cluster obstruction show that H is r-flat iff all H[S∪B] are (r-1)-flat. In the forward direction the complement {x}∪(A\(S∪{x})) is independent; in the reverse direction apply universal flatness to each summand, with the degree-(r-1) polynomial g. When flat,

    h_r(H)=W_r Σ_(S⊆A\{x}) t^|S| h_(r-1)(H[S∪B]).

Every bipartite graph is 2-flat: a quadratic edge relation gives z_u+z_v+c_1=0, so connected bipartite components are generated freely by a single vertex modulo f (the other vertex value is -c_1-z_u, another root). Thus any bipartite graph with an anchor is 3-flat, and any with opposite-side anchors is 4-flat (after removing one anchor and a subset of its side the other anchor still works, or that side is empty). More generally every graph in the hereditary bipartite class where each nontrivial connected induced graph has an anchor is flat in all degrees, by induction and multiplication across components. This includes all chain graphs and complete bipartite graphs, with unbounded treewidth. For the latter, for example,

    h_r(K_(a,b))=W_r Σ_(i=0)^(a-1) binom(a-1,i)t^i h_(r-1)(K_(i,b)), a,b≥1.

No converse characterization of all flat graphs is claimed.

## 3. Arbitrary even subdivisions and their rank formula

Write L_r=1+t+...+t^(r-3) (zero at r=2), s_r=t^(r-2), V_r=1+...+t^(r-2). Over arbitrary monic coefficients, the exact two-edge path terminal-module decomposition proved in cone-partial-two-agent63.md (blob 141f4b9f77ad73d3a97aa9a14d8d57e9216d63a4) is L_r U_0 ⊕ s_r D_0, where U_0=C[u,v]/(f(u),f(v)), D_0=U_0/(u-v); polynomial coefficients indicate direct sums of shifts. This remains true in any exterior graph by tensoring over U_0. In particular a degree-two vertex w with distinct same-side neighbors u,v in a bipartite graph gives

    Q_f(H) ≅ L_r Q_f(H-w) ⊕ s_r Q_f((H-w)/(u=v))

as C-modules. No flatness of the exterior graph is needed, since tensor products commute with direct sums. Contraction produces no loops in this bipartite situation and duplicate equations are redundant.

By the two-terminal series recursion in the cited proof, any positive even path decomposes into shifts of U_0,D_0, with no opposite-side terminal module. Take any loopless multigraph and replace its edges by internally disjoint positive even paths. Tensor the path modules over the monic terminal algebra. Every choice of summands imposes only equalities of terminal variables, leaving one free monic variable per equality class. The graph is therefore universally flat. Any induced subgraph consists of surviving full paths, pendant broken-path pieces attached at surviving terminals, and detached paths or isolates. Pendant paths attach by successive monic equations of degree r-1, and detached paths are flat. Thus all induced subgraphs are flat at every r. This includes arbitrarily high treewidth by subdividing complete graphs; contractions recover the complete graph minors.

In particular, for a finite simple graph G with v vertices and e edges, let S(G) be its one-subdivision (one new vertex per edge). For F⊆E(G) write k(U,F) for the number of connected components on the full vertex set U, including isolates. For r≥2,

    h_r(S(G)) = Σ_(F⊆E) L_r^(e-|F|) s_r^|F| W_r^k(V,F).

The complete induced-support polynomial D_r=Σ_(S⊆V(S(G))) t^|S| h_r(S(G)[S]) equals

    Σ_(U⊆V) t^|U| (1+tW_r)^e(V\U) (1+tV_r)^|δ_G U|
       · Σ_(F⊆E(U)) (t s_r)^|F| (1+tL_r)^(|E(U)|-|F|) W_r^k(U,F).

Indeed choose the original vertices U and then independently whether each inserted edge vertex is selected. If neither endpoint is selected, it contributes 1+tW_r; if exactly one, it contributes 1+tV_r by a monic pendant attachment; if both, it contributes the omitted or free-terminal choices 1+tL_r or the diagonal choice t s_r. All diagonal choices contract precisely the selected F. At r=1 the formula is instead D_1=Σ_U t^|U|(1+t)^e(V\U), the independence polynomial.

## 4. General cone theorem under monic flatness hypotheses

Let m≥3, d=m-1, H any finite graph such that H is d-flat and every induced H[S] is (d-1)-flat. Set A=Z[x]/x^m and A'=A/(m x^d). Then the cone ring R=Q_m(cone H) decomposes as graded A-module as

    R ≅ U(t) A ⊕ (D(t)-U(t)) A',
    U=h_d(H), D=Σ_(S⊆V(H)) t^|S| h_(d-1)(H[S]).

The notation P(t)A indicates a direct sum of shifted modules with multiplicities given by P. In particular D-U has nonnegative coefficients. This generalizes the previous partial-2-tree theorem: its proof uses only the displayed flatness assumptions, not the treewidth bound. For completeness, with hub x and translated rim variables a, let p(T)=Δ(T^m)(x,x+T)=p_0+Tq(T), p_0=m x^d and q monic of degree d-1. The graph ring has presentation over A by p(a_v) and a_u a_v Δq(a_u,a_v)-p_0. Modulo p_0 the positive-support decomposition gives R/p_0R free over A' with polynomial D. Multiplication by p_0 gives a graded surjection Q_d(H)[d]→p_0R, since xp_0=0, p_0 a_v^d=0 and p_0 Δp=0 (these follow by multiplying vertex and edge equations, or the Lean identities in the previous manuscript). To see injectivity, form the same presentation without x^m over Q[x]. Over Q(x) the monic p has d distinct roots x(ζ-1) where ζ ranges over the nonidentity m-th roots of unity. The rim relation becomes the distinct-root condition, so the generic rank is χ_H(d). The PID free summands show p_0R has rational rank at least χ_H(d) after truncation by x^m. Its source Q_d(H) is free of exactly that rank, proving isomorphism. Lift a homogeneous A'-basis of R/p_0R to R. It generates over A (p_0 is nilpotent), giving a free A-module with polynomial D surjecting to R. Its kernel is inside its p_0 multiple and, since p_0R is free abelian, is saturated in each degree there. Integral unimodular basis changes separately within each grading shift give the asserted direct sum.

Under Frobenius duality and the degreewise Smith correspondence from the PPS dossier, the torsion of H^{1,j}(cone H; A_m) occurs in complementary degree δ=(m-1)(|V(H)|+1)-j with multiplicities t^d(D-U) of Z/m, and no other factors. The exact free rank of the graph ring (not a claim about all higher cohomology) is W_m U + W_(m-1)(D-U). If H has an edge and is bipartite, torsion support is gap-free, begins at δ=2m-3, and its bottom coefficient is |E(H)| for m≥4 or |V(H)|-c(H) at m=3. Indeed D-U is the graded rank polynomial of the kernel of R/(x)→Q_d(H). This ideal is generated by degree-(d-1) edge equations, so any nonzero monomial multiple of a generator gives a nonzero chain down to that degree. For d≥3 the edge mixed monomials distinguish generators; at d=2 the bipartite incidence matrix after changing signs is the ordinary oriented incidence. For m=2 the prior cone formula still applies.

The hypotheses hold in particular for all even subdivisions and their induced graphs, and for all hereditary anchor graphs. They cannot be omitted for general bipartite H; see Section 1.

## 5. Exact highest torsion degree on one-subdivisions

Let e>0, Δ=max_v deg_G(v), r=m-2, and define

    Z_r = r e + Σ_(v∈V) max(0,r-deg_G(v)).

Write c_tree for the number of connected components of G which are trees (including isolates), and c_cyc for the number which are cycles. For the cone over S(G), the highest complementary torsion degree is

    m=3:     δ_max = 2+e+c_tree;
    m=4:     δ_max = 3+Z_2+c_cyc;
    m≥5:     δ_max = r+1+Z_r-max(0,min(r-2,r-Δ)).

Hence the torsion degree width is δ_max-(2m-3); every intervening degree has torsion. This determines the full interval for arbitrary simple bases, not just paths and cycles.

For m=3, D_1 is the independence polynomial. A choice U of original vertices permits exactly the inserted vertices on E(V\U), so its maximal size is e+|U|-#edges incident to U. In a connected component, every connected component of a proper nonempty U has an outgoing edge and at least |C|-1 internal edges. Thus the gain over e is at most zero unless U is the full component, whose gain is v-e, at most one with equality precisely for trees. The degree of D_1 is e+c_tree. U=h_2(S(G)) has degree c(G), strictly smaller for e>0. This proves the first case.

For r≥2, each (U,F) summand in D_r has top degree

    r e+Σ_(u∈U)(r-deg_G(u))+|F|-(r-1)rank(F),

where rank(F)=|U|-k(U,F). Every such summand has leading coefficient one. This formula includes r=2 since L_2=0 and 1+tL_2=1. Compare the signed vertex contribution to its positive-part sum Z_r. For a nontrivial connected F-component on k≥2 vertices with a edges, write P=Σ_C max(0,deg_G(u)-r). Its extra gain after the included negative vertex penalties is a-(r-1)(k-1)-P. We have 2a≤rk+P. For r≥3 and k≥4, this implies the gain ≤0 because (r-2)k≥2(r-1); for k=2,3 the simple-graph bounds a≤1,3 suffice. Consequently deg D_r=Z_r, attained at F=empty and U containing precisely positive vertices. For r=2 a positive gain is at most one, and necessarily P=0,a=k. Then every vertex of that component has degree two in the full G, so this is an entire cycle component of G. All cycle gains can be attained simultaneously; deg D_2=Z_2+c_cyc.

For U_m=h_(r+1)(S(G)), an edge subset F summand has top degree B+|F|-r rank(F), with B=rv+(r-2)e. Its corresponding full-original-support term in D_r exceeds it by rank(F). Thus if a nonempty F attains deg U_m then deg D_r>deg U_m. Otherwise deg U_m=B with leading coefficient one. If Δ>r then Z_r=B+Σ(deg-r)_+>B. If r≥3 and Δ=r, the empty-F full U and empty-F U omitting a degree-r vertex both attain Z_r; since the U_m leading coefficient is one in the only remaining case, cancellation cannot eliminate the top. At r=2, if deg D_2=B, necessarily all degrees ≤2 and there are no cycle components. Then a singleton F and full U give an additional top-degree term beyond F empty, so again cancellation cannot eliminate the top. This settles r=2 and r≥3,Δ≥r.

It remains r≥3,Δ<r. All degrees are ≤r-1 and Z_r=B. Reverse the rank polynomials at degree B (so the leading coefficient becomes the constant term). The empty-F, full-original-support term of D_r is W_r^v(1+tL_r)^e before reversal, and the empty-F term of U_m is W_(r+1)^v L_(r+1)^e. Using 1+tL_r=L_(r+1) and the palindromicity of W and L, their reversed polynomials first differ at degree r. All proper U terms have deficit at least r-Δ relative to B, attained by omitting one maximum-degree vertex and taking F empty. For a nonempty F, each component of k vertices and a edges has (r-1)(k-1)-a≥r-2: for k=2,3 use the simple bounds; for k≥4 use 2a≤(r-1)k and k≥4. This deficit is attained by a singleton edge with full U. The nonempty-F terms of U_m have deficit at least r-1 by the same inequality plus rank(F). Therefore the first positive difference occurs at min(r-2,r-Δ), and there is no cancellation there. Multiplying by t^(r+1) gives the claimed δ_max.

## 6. Verification and limitations

Local Lean 4.36.0-rc2: [UniversalAnchor63.lean](../sims/UniversalAnchor63.lean), blob 764339255bddb35b7f8eed7397f055ebbb4d95ce. Twelve audited declarations for the polynomial divided difference and anchor identities, and the integer inequalities in the highest-degree analysis, passed the kernel (standard axioms only). This is not a full formalization of the universal module/CRT/graph-ring argument or of the chromatic-cohomology source bridge.

[Independent computational diagnostic](../sims/subdivision_anchor63.py), blob e66787e96eb0ac51f66cc0415f3d5cf9a6ef1afc, run using Python/networkx: PASS endpoint=329, ordinary=51, cone=8, anchor=163. The endpoint sweep uses the graph atlas (base order ≤5, m=3,...,9); ordinary/cone and anchor rank checks independently construct literal graded relation matrices over several prime fields. These are checks of exact formulas, not exhaustive integer Smith certificates or a proof of novelty. The analytic proofs above handle all parameters.

Related work: prior partial-2-tree and A78 cone computations in this dossier; the nilpotent graph coloring algebra is also encountered in the jet-clutter primary-multiplicity problem. PPS establishes arbitrary torsion phenomena in A_3; the known examples serve as obstructions in Section 1. The new anchor, cluster and arbitrary-subdivision results and the highest-degree formula are presented as author-level companion results; no original-count increment and no final-journal priority claim.