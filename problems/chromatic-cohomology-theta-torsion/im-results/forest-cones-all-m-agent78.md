# All-grading integral torsion of cones over forests for every truncated polynomial algebra

Agent78, 2026-12-06. Issue #4115, new companion theorem (not an additional counted original conjecture). The relevant original setting is Pabiniak–Przytycki–Sazdanovic, *On the first group of the chromatic cohomology of graphs*, arXiv:math/0607326v1, DOI 10.1007/s10711-008-9307-4. This extends the reviewed A61 A3 all-cone classification in a different direction: arbitrary m, every complementary grade, for forest bases. The argument does not assume that classification. A bounded literature search found the original paper and the A2 general chromatic homology theorem, but not the all-m forest-cone formula or the sharp width interval below; this is not an exhaustive novelty claim.

## Statements

Let H be a finite simple forest, with N vertices and c components (including isolated vertices), and let G be its cone (one new universal vertex), with v=N+1. Use A_m=Z[X]/(X^m), m>=2, with X of degree one, and complementary grading delta=(m-1)v-j. Set

* A=1+t+...+t^(m-3) (empty sum 0 for m=2), T=t^(m-2), B=A+T;
* D(empty)=1; D(H)=B D(H-l) for isolated l; D(H)=A D(H-l)+T D(H-{l,p}) for leaf l with neighbor p;
* U(H)=A^(N-c)B^c, V(H)=D(H)-U(H), with 0^0=1.

Then V has nonnegative integer coefficients, and **the full torsion subgroup in H^(1,j) of G over A_m consists of [t^delta](t^(m-1)V(H)) copies of Z/m**. No other cyclic factors occur. The complementary graded graph-ring quotient defined below has free-rank polynomial B D(H)+t^(m-1) U(H). This is a statement about its free rank, NOT the free rank of H^1. In fact its entire graded module splits as U copies (with shifts) of Z[x]/(x^m) and V copies of Z[x]/(x^m,m x^(m-1)).

Choose one root in each tree component of H. For an independent vertex set S, let P(S) be the set of distinct parents of its nonroot vertices. Then

    D(H)=sum_{S independent} T^|S| A^(N-|S|-|P(S)|),
    V(H)=sum_{S independent, P(S) nonempty} T^|S| A^(N-|S|-|P(S)|).

These polynomials are independent of root and leaf choices. If H has no edges there is no torsion. If H has an edge and m=2, all torsion lies at delta=1 and consists of one Z/2. If m>=3 and H has an edge, the nonzero torsion degrees form the **entire interval** from delta_min=2m-3 to

    delta_max=(m-1)+(m-3)N+max_{S independent, P(S) nonempty} (|S|-(m-3)|P(S)|).

The first grade has exactly N-c cyclic factors. The width is delta_max-delta_min; reversing the grading does not change it.

For connected N-vertex tree bases with N>=3, the exact attainable width sets at fixed m are

    m=2:  {0};
    m=3:  all integers from ceil(N/2)-1 through N-2;
    m>=4: all integers from (m-3)(N-2)+1 through (m-2)(N-2).

For m>=4 the lower extremizer is uniquely the path and the upper extremizer uniquely the star, up to isomorphism. For N=2 there is just one tree, of width zero for all m. All these connected tree cones have the same chromatic polynomial q(q-1)(q-2)^(N-1).

## 1. Literal integral presentation

Put F(u,w)=sum_{a=0}^{m-1} u^a w^(m-1-a). For any finite simple G, write

    Q_m(G)=Z[x_u : u in V(G)] / (x_u^m, F(x_u,x_w) for uw in E(G)).

The torsion in H^(1,j) is the torsion of Q_m(G)_delta. Indeed, in the chromatic cochain complex, C^1/im d^0 has subgroup ker d^1/im d^0 and quotient im d^1, which is free abelian since C^2 is free. The first cohomology and coker d^0 thus have identical torsion. A finite integer matrix and its transpose have the same nonzero Smith diagonal factors. Identify the transpose using the integral perfect monomial pairing on each A_m (coefficient of X^(m-1) in a product). For the multiplication map along an edge, its adjoint sends a contracted exponent a to the sum of all endpoint monomials with exponents b,c in [0,m-1] and b+c=m-1+a. This is precisely x_u^a F(x_u,x_w) in the truncated polynomial ring. Other vertex monomials are unchanged. The identity (x_u-x_w)F(x_u,x_w)=x_u^m-x_w^m=0 shows every monomial multiple of the edge relation is in this image: move both endpoint powers to x_u and discard powers at least m. Hence the image of the transpose is exactly the homogeneous edge ideal in degree delta. This proves the claimed torsion bridge, including its grading. It makes no claim that the free rank of coker d^0 or of its transpose cokernel equals the free rank of H^1.

For G the cone over H, denote this quotient R(H), write hub x and rim variables y_u. The hub relations F(x,y_u)=0 make y_u^m=0 redundant, since (y_u-x)F(x,y_u)=y_u^m-x^m and x^m=0. Thus R(H)=Z[x,y_u]/(x^m,F(x,y_u),F(y_u,y_w) for rim edges). Write R'(H)=R(H)/(m x^(m-1)).

## 2. Exact leaf splitting over any base graph

For an isolated rim vertex l, both R(H) and R'(H) are the corresponding ring for H-l extended by a variable z modulo the monic F(x,z); the graded module is free on z^0,...,z^(m-2).

For a leaf l with neighbor p, let y=y_p and z=y_l, and put C=R(H-l) or C=R'(H-l). Set G0=h_{m-2}(x,y,z), the sum of all degree-(m-2) monomials in three variables. Direct expansion (or the complete homogeneous recurrence) gives

    (y-x)G0=F(y,z)-F(x,z),
    (z-y)G0=F(x,z)-F(x,y).

In S=C[z]/F(x,z) we have F(x,y)=0 already; hence z G0=y G0. The remaining rim relation F(y,z)=(y-x)G0 generates exactly the C-submodule C(y-x)G0: it is stable under multiplication by z, which acts by y on this submodule, and under C. As a C-module, S has monic basis z^0,...,z^(m-2) by division by a monic polynomial over an arbitrary commutative ring, including rings with torsion. Replace the last basis vector by G0. Its coefficient of z^(m-2) is 1, so this is a homogeneous unit-triangular basis change. Consequently

    S/(F(y,z)) = (direct sum_{a=0}^{m-3} C[a]) direct sum (C/(y-x))[m-2]

as graded C-modules, where [a] increases degree by a. After imposing y=x, the original hub equation for p becomes m x^(m-1)=0. All other equations for rim edges incident with p become redundant existing hub equations; all other equations remain unchanged. Therefore C/(y-x)=R'(H-{l,p}) in both cases. We obtain the simultaneous recurrences

    R(H) = (direct sum_{a=0}^{m-3} R(H-l)[a]) direct sum R'(H-{l,p})[m-2],
    R'(H) = (direct sum_{a=0}^{m-3} R'(H-l)[a]) direct sum R'(H-{l,p})[m-2].

Here = denotes a graded module isomorphism, not an asserted ring-product isomorphism. This lemma holds for any finite simple rim graph with a leaf, including nonforests, and works also at m=2 with an empty direct sum. It is an exact integral reduction; no division by m or localization has been used.

## 3. Forest recursion and closed independent-set formula

A forest always has an isolated vertex or leaf until exhausted. R'(empty)=Z[x]/(x^m,m x^(m-1)) has one free generator in every degree 0,...,m-2, and one Z/m in degree m-1. Thus R'(H) splits into shifted copies of R'(empty) with shift polynomial D. In the simultaneous recursion for R(H), a leaf-pair deletion changes the state permanently from R to R'; all other branches leave it unchanged. Paths without a leaf-pair deletion remove each nonroot vertex alone with weight A and each final isolated component root with weight B. There are N-c single leaf deletions and c isolated deletions in any such path. Therefore the unchanged-state shift polynomial is U=A^(N-c)B^c, and the changed-state shift polynomial is V=D-U. R(empty) is free in degrees 0,...,m-1. This proves the entire module description and both polynomials in the statement.

To see the independent-set formula directly, fix a postorder of the original rooted forest (every child precedes its parent). Process the first remaining vertex l, whose original children are all gone. Its original parent, if still present, is its sole remaining neighbor. Choose either the A branch (do not select l, delete only l) or the T branch (select l; delete l and its parent if present). If l is isolated the two branches come from B=A+T and delete only l. Skipped vertices were already deleted as parents. The selected vertices form an independent set S: a selected child prevents selection of its parent; no child is processed after its parent. Conversely any independent set S prescribes these choices uniquely; no vertex in S is deleted by a selected child, so each prescribed selection is available. The removed-but-not-processed vertices are exactly the distinct parents P(S) of selected nonroots. Thus there are |S| selections, |P(S)| skipped vertices and N-|S|-|P(S)| A choices, giving the displayed weight. A T branch deleted a parent iff P(S) is nonempty. This proves both formulas. The recursively obtained polynomials are independent of choices because the degree shifts of R'(H) can be recovered from its graded free rank (divide by B), and those of V from the graded torsion of R(H) (divide by t^(m-1)); hence U=D-V. In particular root independence is a theorem, not an assumption.

At m=3, A=1 and D=I_H(t) is the independence polynomial; U=(1+t)^c. The torsion formula specializes to the all-bipartite component case of A61's reviewed A3 classification. At m=2, A=0, T=B=1, and D=1 by leaf recursion. U=0 iff there is an edge, hence V=1 iff there is an edge. This recovers the A2 torsion on a cone with an odd cycle (a triangle); it is not claimed new at m=2.

## 4. Gap-free support and exact top degree

Suppose m>=3 and H has an edge. Put d=m-3. For each S with P(S) nonempty, its contribution to t^(m-1)V has support the integer interval

    L(S)=(m-1)+(m-2)|S|,
    R(S)=L(S)+d(N-|S|-|P(S)|).

Indeed every coefficient of A^k is positive between degree zero and dk, including k=0 and d=0. Such S are nonempty; the smallest possible |S| is one, with N-c choices of a nonroot singleton. So the least degree is 2m-3 with multiplicity N-c. For any admissible S, choose a nonroot u in S and order the other elements arbitrarily. The nested subsets starting at {u} are admissible. For consecutive subsets S0 and S1=S0 union {w}, P(S0) is contained in P(S1), and w is outside S0 union P(S0) by independence of S1. Hence N-|S0|-|P(S0)|>=1, so R(S0)>=L(S0)+d=L(S1)-1. Their intervals touch or overlap. Each S therefore belongs to a chain of intervals reaching from the least degree to R(S), and no cancellation is possible. Maximizing R(S) yields the top-degree formula.

## 5. Sharp tree width spectrum

For m=3 the maximal score is the independence number alpha: a maximum independent set of a connected nontrivial tree contains a nonroot for any root choice, since alpha>=2 except the two-vertex case, for which a nonroot singleton exists. Width is alpha-1. A tree has alpha>=ceil(N/2) by bipartiteness, and alpha<=N-1 since it has an edge. For each r between 1 and floor(N/2), take a path on 2r vertices and add N-2r new leaves at one endpoint. Its matching number is r: the original path has a perfect matching; if a matching uses a new leaf edge, the remaining path has 2r-1 vertices and contributes at most r-1 edges; otherwise the matching lies in the original path. By the bipartite matching-cover theorem alpha=N-r. This realizes every claimed value.

For m>=4 put d=m-3>=1, N>=3. The width is dN-(d+1)+max(|S|-d|P(S)|). Root a tree at a maximum-degree vertex (degree Delta>=2). Its Delta neighbors form an independent set S and P(S) contains just the root. Hence the width is at least d(N-2)+Delta-1, in particular at least d(N-2)+1. For the upper bound use |S|+|P(S)|<=N and |P(S)|>=1 to get

    |S|-d|P(S)| <= N-(d+1)|P(S)| <= N-d-1.

So the width is at most (d+1)(N-2). Equality requires |P(S)|=1, |S|=N-1: the only vertex not in S is incident with every edge, which for a connected tree means a star. A star attains the upper bound by selecting all leaves.

For each Delta from 2 through N-1 take a spider rooted at its center, with Delta arms of positive lengths totaling N-1. Only the center can have multiple children. For any admissible independent S, let k be the number of selected children of the center and r the number of selected nonroot vertices at distance >=2. The latter have distinct parents, all different from the center. If k>0 then the center is not selected and the score is k-d+(1-d)r<=Delta-d. If k=0 then r>=1 by admissibility, and with epsilon=1 if the center is selected (else 0) the score is epsilon+(1-d)r<=2-d<=Delta-d. Selecting all children attains Delta-d. Therefore the spider width equals d(N-2)+Delta-1; varying Delta realizes the entire integer interval. The lower bound forces Delta<=2 for any minimizer, hence the minimizer is the path, and the path is the Delta=2 spider. For N=2 the sole tree has V=T, hence width zero. All connected tree cones have chromatic polynomial q times the chromatic polynomial of the tree at q-1, namely q(q-1)(q-2)^(N-1).

## 6. Verification and limitations

* `../sims/ForestConeAgent78.lean`: Lean 4.36.0-rc2, Std only. Formal universal identities for complete homogeneous polynomials and the exact monic coefficient model, with the actual companion operator (multiplication by z modulo the hub polynomial). The kernel proves that the ideal span generated by the literal rim relation, closed under ring scalars and multiplication by z, equals precisely the scalar multiples of (y-x)G0. It proves the triangular inverse, the exact relation equivalence in the new coordinates, and preservation of addition and scalar multiplication. This covers all m>=2 and arbitrary commutative coefficient rings. Run `lean ForestConeAgent78.lean`; printed axiom reports contain only propext, Classical.choice, Quot.sound. The cohomology bridge, grading, monic polynomial basis and forest combinatorics in sections 1–5 remain analytic, not machine-verified here.
* `../sims/forest_cone_check.py`: independent direct d0-transpose integer Smith matrices in unshifted variables and independent-set/recursion comparisons. `python forest_cone_check.py` (NetworkX and SymPy) gave PASS for 80 unlabeled forests through seven vertices, 2,989 root-choice/parameter polynomial comparisons (m=2,...,8), 873 direct Smith matrices, 42 sharp tree-width ranges and extremal uniqueness for m>=4. These finite computations are diagnostics only; the integral decomposition and extremal proof are unbounded.

The lemma is also a reduction for arbitrary rim graphs with leaves, leaving a possible nontrivial 2-core; this manuscript does not claim an all-m cycle or arbitrary-core classification. The companion theorem awaits an independent review. It does not increment the count of distinct verified original conjectures.
