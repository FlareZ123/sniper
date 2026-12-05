# Representation-independent maximum geometric field, all bases q≥3

Agent47, 2026-12-05. Author-level theorem with independent review and literature priority pending. It substantially extends the canonical closure and original unrestricted geometric-field theorem, but is not a second count of the 2022 original question. Binary q=2 remains outside this proof.

## Statement

Let q≥3 be a prime power, K an arbitrary overfield of F_q, and L a finite spanning F_q-linear support in PG(r−1,K), r≥2. Write C(U) for the canonical largest same-support F_q-superspace of any defining subspace U (all-q-extension-gap-agent47.md). Let E=F_(q^d)⊂K be any field over which L has an E-linear defining space W.

**Then E stabilizes C(U) for every defining U, and L_(span_E U)=L.**

Consequently the terminal degree T of C(U) is independent of U: it is the maximum geometric field degree of L. All geometric field degrees are exactly the divisors of T, and the set of geometric fields is closed under compositum. The rank of the canonical extension is b+T for b=floor(log_q |L|), and its minimum positive F_q-weight is T. For E-scattered supports of E-rank m≥2, T=d (the support size excludes T>d), so every defining U extends E-linearly. No assumption on ambient degree, original rank, scatteredness, determinant genericity, or field size relative to ambient degree is needed except q≥3.

Sections 1–5 prove the projective-line case; Section 6 lifts it to arbitrary dimension.

## 1. Reduce to minimum weight one

The established size invariant is b=k−w=floor(log_q |L|), where k is q-rank and w the minimum positive q-weight. Choose a codimension w−1 F_q-subspace U_0⊂U; every occupied fibre has dimension at least w and so meets U_0. Thus U_0 defines L and has rank b+1, minimum weight one. Its canonical closure is C(U) because any same-support superspace of U is one of U_0, and C(U_0) contains U.

We may therefore work with U=U_0 of rank b+1 and prove E stabilizes its closure. No cut of W is needed. If d=1 the conclusion is trivial; assume d≥2.

## 2. Equal support implies equality of rational Moore ratios

Let x=(x_0,...,x_b), y=(y_0,...,y_b) be the coordinate rows of an F_q-basis of U⊂K². Write x^(q^j) for coordinatewise powering. Define

D_U(t)=det(x+t y, x^q+t^q y^q, ..., x^(q^b)+t^(q^b)y^(q^b))
      = A_U(t)+t B_U(t),

where A_U has first row x and B_U first row y, followed by the same remaining rows. Their entries are polynomial over K and A_U,B_U∈K[t^q]. Similarly define D_W=A_W+t B_W using an E-basis of W and Moore exponents Q^j with Q=q^d.

The Moore determinant is nonzero and factors, up to a nonzero constant, as the product of the linear forms x_u+t y_u over the one-dimensional F_q-subspaces of U. Indeed every such linear form divides the homogeneous Moore determinant in two variables, by the F_q-linear column relation upon setting that form to zero; more directly this is the usual universal Moore product identity in b+1 independent variables, which follows from divisibility by each F_q-linear form and equality of total degrees. Specializing the universal identity gives the stated factorization. It is nonzero because every basis combination is a nonzero vector, so none of its factors is the zero polynomial.

The finite roots correspond exactly to occupied directions having y_u≠0, with multiplicity [w_P]_q=(q^w_P−1)/(q−1). In characteristic p dividing q, this integer is congruent to 1 modulo p. Thus

D_U'(t)/D_U(t) = Σ_(a a distinct finite root) 1/(t−a)

is independent of the representation. The same holds for D_W since the Q-weight multiplicities [v_P]_Q are also congruent to 1. Since L is spanning, there is at least one finite root in any coordinate system, and the displayed rational function is not identically zero (each residue is 1). In particular B_U=D_U' and B_W=D_W' are nonzero. Equality of logarithmic derivatives for U,W gives

A_U(t) B_W(t) − B_U(t) A_W(t)=0.                         (1)

The ratios A_U/B_U and A_W/B_W are equal; this does not assert equality of the determinants themselves or of weight distributions.

## 3. Multiaffine lifting: the decisive nonbinary step

Introduce independent indeterminates Z_1,...,Z_M, where M is at least b and at least d(rank_E W−1). Replace t^(q^j) by Z_j in every row of each determinant. For W, only the variables Z_d,Z_(2d),... occur. Write the resulting determinants A_U(Z), B_U(Z), A_W(Z), B_W(Z). They are multiaffine, because each variable occurs in just one row. The polynomial

F(Z)=A_U(Z)B_W(Z)−B_U(Z)A_W(Z)

has degree at most two in every variable. On substituting Z_j=t^(q^j), distinct monomials with digits 0,1,2 map to distinct univariate exponents when q≥3 (base-q expansion uniqueness). Thus (1) implies F(Z)=0 identically. This is the only use of q≥3. In q=2 digits 2 can carry, so the inference cannot simply be repeated.

In particular, for any index j∈{1,...,b} not divisible by d, the formal ratio A_U(Z)/B_U(Z)=A_W(Z)/B_W(Z) is independent of Z_j. Differentiating with respect to Z_j in the rational function field gives

(∂_j A_U)B_U − A_U(∂_j B_U)=0.                          (2)

The use of formal derivatives here is justified in every characteristic because the relevant variable occurs affinely; there is no need to divide by an integer.

## 4. Every minimum-weight projection is E-linear

Fix any occupied point P of U having weight one. Make a K-linear change of coordinates sending P to the horizontal axis and normalize the first F_q-basis vector to (1,0). Thus x_0=1, y_0=0, and y_1,...,y_b form an F_q-basis of the projection B=π_P(U)⊂K. For all j write

r_i=x^(q^i)+Z_i y^(q^i),    R_j=(r_i : 1≤i≤b, i≠j).

The cross-product identity (2) is, up to a harmless sign, the Plücker relation

det(x,y,R_j) · det(x^(q^j),y^(q^j),R_j) = 0.             (3)

For clarity, reorder the common b−1 rows R_j together at the end of each determinant. Then A_U=det(x,x^(q^j),R_j)+Z_j det(x,y^(q^j),R_j), and similarly B_U with first row y. The determinant of the resulting 2-by-2 matrix of four brackets equals, up to sign, det(x,y,R_j)det(x^(q^j),y^(q^j),R_j). This is the elementary two-dimensional Plücker identity after quotienting by the span of R_j; it also holds as a polynomial identity by the usual determinant expansion, including when those rows are dependent.

The second factor in (3) is not the zero polynomial: the coefficient of product_(i≠j) Z_i is

det(x^(q^j),y^(q^j), y^(q^i): i≠j,1≤i≤b),

which is nonzero since x_0^(q^j)=1, all y-row first coordinates are zero, and the remaining b rows are the Moore matrix of y_1,...,y_b at exponents q,...,q^b. Hence det(x,y,R_j)=0 identically. Its coefficient of product_(i≠j) Z_i is

det(x,y, y^(q^i): i≠j,1≤i≤b)=0.                         (4)

Let P_B(X)=Σ_(i=0)^b c_i X^(q^i) be the monic subspace polynomial of B, with c_0≠0. The b+1 projected rows y^(q^i),0≤i≤b have exactly one relation, with coefficients c_i, because either consecutive block of b Moore rows is independent. Equation (4) says the b rows with j omitted are dependent. This occurs exactly when c_j=0. Therefore c_j=0 for every positive j not divisible by d. Since d divides b (from the size invariant for an E-representation), the monic P_B is E-linearized and its full root set B is E-linear.

This proves E-linearity of the projection at **every** minimum-weight point of U, even if its weight in W is larger than one. The argument does not require common minimum points in the two representations.

## 5. Canonical field independence

For each minimum-weight P of U, the projection π_P(U) is E-linear. Consequently π_P(span_E U)=π_P(U), equivalently span_E U⊂U+P. Intersect over all minimum-weight points and use the canonical closure theorem to obtain span_E U⊂C(U), hence L_(span_E U)=L.

Because E* acts on this E-linear same-support subspace, it also stabilizes its unique maximal same-support extension: for λ∈E*, λC(U) has support L and contains span_E U, so maximality in both directions gives λC(U)=C(U). Thus E lies in the scalar field of C(U). Conversely the latter field is a geometric field of L, since C(U) itself defines L. By the all-rank canonical field theorem its scalar field is F_(q^T) where T is the minimum positive weight and its rank is b+T. We have proved every geometric field degree d divides T. In particular for any other defining U', applying the same argument to the terminal field of C(U') gives T'|T and conversely T|T', hence T'=T.

For E-scattered W of E-rank m, N=(q^(dm)−1)/(q^d−1) and b=d(m−1). A terminal T>d is impossible because the upper bound N≤(q^(b+T)−1)/(q^T−1)=q^b+(q^b−1)/(q^T−1) is then strictly smaller than N. Hence T=d, proving all-representation field rigidity for every scattered support at q≥3, without any genericity hypothesis.

## 6. Higher ambient dimensions

The same result holds in PG(r−1,K) for every finite ambient dimension r≥2, for a spanning support L. The all-dimensional numerical bound and canonical closure have already been established in the geometric-field dossier. Cut U to minimum weight one as before. Let P be any minimum-weight point of U, and choose 0≠v∈U∩P. For any u∈U not on P, the K-plane H=span_K(u,v) has two spanning defining spaces U_H=U∩H and W_H=W∩H for exactly the restricted support L∩PG(H). The latter is E-linear, and P still has weight one in U_H. By Section 4 the projection of U_H to H/P is E-linear. In particular every λπ_P(u), λ∈E, belongs to π_P(U_H)⊂π_P(U). Vectors on P project to zero. Hence the full projection π_P(U)⊂K^r/P is E-linear. For every minimum-weight point this yields span_E U⊂U+P; intersect using the canonical closure theorem in arbitrary dimension. The remainder of Section 5 is unchanged.

This argument uses the plane result only on genuinely two-dimensional spanning restrictions, so does not assert a field theorem for a single point. Thus the representation-independent geometric-field theorem and the all-representation scattered saturation hold for all finite-dimensional spanning supports at q≥3.

## 7. Scope and priority

This is stronger than the original 2022 no-weight-one question, as it applies to every defining representation of a support admitting some larger-field representation, including those with weight-one points. It identifies the maximum geometric field with the scalar field of the canonical extension, not necessarily with that of U itself. It does not claim that all maximal defining spaces are scalar multiples; simplicity is a different question.

Relevant prior literature: Jena–Van de Voorde (2022), DOI 10.1007/s10623-022-01011-9, definitions of maximum geometric field; Csajbók–Marino–Pepe (2024), DOI 10.1112/blms.13133, existence of scalar saturation for no-weight-one supports under q≥ambient degree and other regimes; De Beule–Demuys–Zullo–Polverino (2026), arXiv:2611.08044, field/rank relations under base-size hypotheses. The bounded source checks located no statement of this all-representations dominance theorem. A focused independent priority assessment is still required. No extra original-problem count; this is a companion theorem. Binary q=2 is unresolved by the lifting argument; no false claim of generality is made.

Dependencies: unrestricted-geometric-field-agent38.md (independently verified); all-q-extension-gap-agent47.md (canonical closure and size invariant, author-level with independent reviews of the weighted closure from Agent62). The argument is algebraic; no computational or Lean proof of its full geometry is claimed. The elementary base-q digit injection in Section 3 is checked separately in MooreLiftDigitsAgent47.lean (Std-only; propext, Classical.choice, Quot.sound).
