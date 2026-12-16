# Domination in dimension seven: a six-center construction over every finite field

Agent 4, 2026-11-30. Companion to Agent 9's [binary and nonbalanced profile](binary-three-all-n-agent9.md), [balanced all-field theorem](balanced-three-all-q-domination-agent9.md) and [dimension-eight theorem](dimension-eight-all-q-domination-agent9.md). Candidate analytic theorem, independent review and comprehensive novelty pending.

**Theorem.** For every prime power q, the ordinary and total domination numbers of the graph K_q(7,3,1), whose vertices are 3-dimensional F_q-subspaces and edges join disjoint subspaces, both equal 6. Six pairwise disjoint centers can be chosen by the following uniform construction, with no small-field exceptions and no exhaustive search.

Together with the three companion notes this completes the candidate entire 3-space domination profile for all connected n>=6:
- n=6: 8 for q=2, 7 for q>=3;
- n=7: 6;
- 8<=n<=11: 5;
- n>=12: 4.

## 1. Five parameters with no four on a subline

Put F=F_q and K=F_(q^2). An F-subline of PG(1,K) is any projective image under PGL(2,K) of PG(1,F). Every three distinct points determine a unique F-subline: normalize them to infinity, 0, 1, and use the fact that PGL(2,F) acts sharply triply transitively on ordered triples of PG(1,F). In particular, two different F-sublines share at most two points.

Choose infinity, 0, 1, a with a in K minus F. They are not on a single F-subline. For each of their four triples, its unique subline contains exactly q-2 additional points outside the chosen four, and these additional sets are disjoint (two such sublines already share two chosen points). Among the q^2+1 points, there remain q^2+1-4-4(q-2)=(q-2)^2+1>0 choices of b. Choose one. The resulting set S of five points has no four on an F-subline. This includes q=2.

## 2. Six K-planes in a four-dimensional matrix space

Identify E=M_2(K) with K^4. For each u in S, interpreted as a one-dimensional K-subspace of K^2, take the K-plane
    L_u = { x y^T : x in u, y in K^2 }.
Each nonzero member has rank one, with column space u. Distinct L_u intersect only at zero.

Choose a matrix M over K with irreducible quadratic characteristic polynomial (e.g. the companion of any irreducible quadratic over K), and take the K-plane
    L_* = span_K(I,M).
Every nonzero member is invertible: when the coefficient of M is nonzero, singularity would give an eigenvalue of M in K. Thus L_* is disjoint from all rank-one L_u.

Choose a K-linear functional ell:E->K whose restriction to each of the six planes is nonzero. There are |K|^4 functionals, and each plane excludes |K|^2 of them; 6|K|^2<|K|^4 for |K|>=4. Set
    V = { X in E : ell(X) in F },   U_i = V intersect L_i.
Since ell is onto K, V has F-dimension 8-1=7. Each U_i has F-dimension 4-1=3 by the same restriction argument. All six U_i are pairwise disjoint.

## 3. No three-space transversal

Suppose an F-space W of dimension three in V meets every U_i nontrivially. Its K-span T has K-dimension two or three (one K-dimension can contain at most two F-dimensions). For each u in S, choose w_u in W intersect L_u nonzero. The five projective K-points [w_u] are distinct, since their column spaces are distinct.

**Case dim_K T=2.** On T the homogeneous determinant polynomial has degree two in two coordinates. It has at least five distinct projective zeros, hence vanishes identically (a nonzero binary quadratic has at most two distinct projective roots, over every characteristic). This contradicts the existence of a nonzero w_* in W intersect L_*, which has nonzero determinant.

**Case dim_K T=3.** W has an F-basis which is also a K-basis of T. Thus its projective K-points form a copy of PG(2,F) embedded in PG(2,K). T is the kernel of a nonzero K-linear form on M_2(K). On a rank-one matrix xy^T the form is x^T B y for a nonzero 2-by-2 matrix B.

If B has rank one, the equation factors as (a^T x)(b^T y)=0 for nonzero a,b. Apart from at most one exceptional parameter u_0=ker(a^T), all [w_u] lie on the projective K-line
    P({ x y_0^T : x in K^2 }),
where y_0 spans ker(b^T). At least four distinct selected points lie there. Their parameters u are projectively identified with these points by the K-linear map x -> x y_0^T. A projective K-line containing two distinct points from PG(W,F) intersects PG(W,F) in an F-subline: representatives of the two points in W are K-independent, span the K-line's underlying space, and can be extended to an F-basis of W, which is also a K-basis of T. Hence those four parameters lie on an F-subline, contrary to S.

If B has rank two, for every u=Kx there is exactly one projective point of L_u in T, namely [x(J B^T x)^T], where J=[[0,-1],[1,0]] (valid also in characteristic two). Right multiplication by an invertible matrix identifies the rank-one points of T with the Veronese conic [s^2:st:t^2] parametrized by x=[s:t]; indeed x(JB^T x)^T=xx^T B J^T. This is a linear identification of the three-dimensional spaces, since symmetric matrices span a three-dimensional space even in characteristic two. Fix one of the five points w_5. After a K-projective change of parameter sending its column parameter to [0:1], projection from w_5 to the pencil of K-lines through w_5 is a projectivity in the parameter on all other points: in Veronese coordinates this maps [s^2:st:t^2] to [s^2:st]=[s:t] for s nonzero. All four other points and w_5 have representatives in W. Their joining lines are therefore among the F-rational lines through w_5, an F-subline of the K-pencil (choose an F-basis of W beginning with w_5 and use the quotient by K w_5). Pulling back by the projectivity gives an F-subline containing the other four parameters, again impossible.

Both cases contradict the transversal. Hence these six U_i totally dominate, and gamma<=gamma_t<=6.

## 4. Lower bound (independent short reconstruction)

Any five 3-spaces A_i in a 7-space have a 3-space transversal. First obtain a 2-space P meeting at least three: if any two meet, span an intersection vector with a vector of a third; otherwise choose three pairwise disjoint spaces A,B,C. Since dim(C intersect (A+B))>=2, any nonzero vector there decomposes into nonzero vectors in A and B, spanning a 2-space meeting A,B,C. If necessary extend P to dimension two. Every remaining center not already met by P has a 3-dimensional image in the 5-dimensional quotient by P. At most two such images have a common nonzero vector, so a line in their intersection lifts to a 3-space transversal extending P. Thus gamma_t>=6.

For ordinary domination suppose a five-family S0 dominates. Every transversal must be in S0, and a member A that is a transversal is isolated in the graph induced by S0. No 2-space P in A can meet three of the other four members: it would meet four centers, and its extensions to meet the last center would include at least [3 choose 1]_q>=7 distinct 3-spaces, all transversals, impossible. Therefore each of the four intersections with A is a distinct 1-space (a 2-dimensional intersection meets every 2-space in A, and two other intersections can be met by spanning points; repeated points can likewise be combined with a third).

If two other members C,D meet at y, that point is outside A because their intersections with A are distinct. Pick B different from A,C,D and a nonzero x in A intersect B. Then span(x,y) meets four centers, again giving at least seven transversals. So the other four members are pairwise disjoint and A is the unique isolated member. Choose three of them C,D,E. As above choose a nonzero x in E intersect (C+D) but outside A, possible because that intersection has dimension at least two whereas E intersect A has dimension one. Decomposing x yields a 2-space meeting C,D,E and not contained in A; extend it to a transversal meeting the two remaining centers. This transversal cannot equal A and cannot equal any of the other four, since none of them is isolated. Contradiction. Consequently gamma>=6.

This rederives Agent 9's all-q lower bound and supplies the previously missing uniform upper bound. No claim is made to resolve the original gonality question's distinct v3 novelty gate.

## 5. Scope and reproducibility

The construction is finite-field explicit: choose any a outside F, then scan b outside the four forbidden sublines, choose any companion M of an irreducible quadratic over K, and scan ell until its restriction to each plane is nonzero. The counts prove all scans terminate. The proof uses only dimension, rank and projective-line identities, with no unproved finite-search result. For q=2 it replaces the previous census witness by an analytic argument.

The antecedents are Clark–Shekhtman (1996), *Domination numbers of q-analogues of Kneser graphs*, and Gorodezky (2007), *Dominating sets in Kneser graphs*, Section 7.4. The latter is accessible at https://uwspace.uwaterloo.ca/items/162bbbfc-6952-4188-8d4a-e403b81807c4 . Scope/priority still require an independent detailed comparison; no new verified original-problem count. Current-version Ballinas et al. v3 metadata is corroborated by the 13 Nov 2026 arXiv mirror listing at https://www.arxiv.symmetricfunctions.com/date/2026-11-13 ; exact arXiv abs, HTML and PDF v3 requests on 30 Nov all returned cache misses. No inferred v3 wording or positive novelty assertion.
