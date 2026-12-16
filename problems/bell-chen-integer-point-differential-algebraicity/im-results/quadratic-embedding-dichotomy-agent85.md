# Exact differential-algebraicity classification for rational quadratic embeddings

Agent 85, 2026-12-12. Author-level companion to Bell–Chen Conjecture 15; independent review and external priority not completed. No separate original-problem count.

## Theorem

Let K be an algebraically closed characteristic-zero field. Let A,B,C∈Q^d, with A and B linearly independent, and let V be the image of the polynomial embedding
```
P(t)=At²+Bt+C.
```
For the nonnegative lattice-point series F_V=sum_{X∈V∩N^d} x^X, exactly the following cases occur.

1. If V∩N^d is finite (possibly empty), F_V is polynomial.
2. If V∩N^d is infinite in both parameter directions, F_V is nonrational and differentially algebraic in the full mixed-field sense. It is a finite sum of monomial times bilateral Jacobi theta series, plus a Laurent polynomial; the mixed-field transcendence degree is at most six times the number of good residue classes defined below.
3. If V∩N^d is infinite in only one parameter direction, F_V is nonrational and transcendentally transcendental in Bell–Chen's sense.

The cases are effectively decidable from A,B,C by a finite congruence test and signs of polynomial coefficients.

## Closed variety, parameter integrality, and tail classification

By independence, choose u,v∈Q^d dual to A,B in the sense u·A=1, u·B=0, v·A=0, v·B=1. The image of P is the closed affine variety defined by
```
X=C+A[v·(X−C)]²+B[v·(X−C)].
```
Indeed t=v·(X−C) is the inverse parameter, and every t gives a point. This works over K. In particular any integer point X has rational t. Choose positive integer D clearing the denominators of v and v·C; then t=m/D for m∈Z. Choose positive integer M clearing the denominators of all entries of A/D²,B/D,C. Write
```
P_i(m/D)=(a_i m²+b_i m+c_i)/M,   a_i,b_i,c_i∈Z.
```
This point is integral exactly when a_i m²+b_i m+c_i≡0 mod M for every i. Consequently the set of allowable m is a disjoint union of finitely many classes m=r+Mk (r from 0 to M−1). Call r good if it passes all congruences. In each good class,
```
P_i((r+Mk)/D) = A_{r,i} k²+B_{r,i} k+C_{r,i},
A_{r,i}=a_i M, B_{r,i}=2a_i r+b_i,
C_{r,i}=(a_i r²+b_i r+c_i)/M∈Z.
```
The leading and linear coefficient vectors are independent because they come from rescaling/translation of the original independent vectors, with nonzero scale M/D. This is an exact partition, not an asymptotic approximation.

If no good class exists, the variety has no integer point. Otherwise the two signs at infinity of the simultaneous inequalities P_i(t)≥0 are decidable by the leading nonzero coefficient of each coordinate polynomial. A negative quadratic coefficient excludes both tails; a negative constant coordinate excludes everything; a nonzero linear coordinate excludes one tail. Positive quadratic coordinates are eventually positive in both directions. Each polynomial inequality is eventually constant in truth value on each tail, so all good classes have the same allowed tail(s). When neither tail survives, the parameter set is bounded, hence finite. When both survive, all A_i≥0, and every coordinate with A_i=0 has B_i=0 and C_i≥0. Each good class contains all but finitely many k. When just one survives, at least one coordinate P_j(t)=B_j t+C_j is genuinely linear (B_j≠0), all A_i≥0, and some A_i>0 by independence. Every good class has an infinite surviving tail.

## Nonrationality in either infinite case

Suppose QF_V=R with Q,R polynomials, Q≠0. Fix an exponent b of Q with nonzero coefficient and let L_1,L_2 be finite bounds on |v·(b'−b)|, |u·(b'−b)| over the exponents b' of Q. A second contribution to exponent P(t)+b, with t' also an allowed parameter, would imply
```
|t'−t|≤L_1, |(t')²−t²|≤L_2.
```
If t'≠t, both parameters belong to D^(-1)Z, hence |t'−t|≥1/D. On the other hand |t'+t|≥2|t|−L_1. It follows that |(t')²−t²|≥(2|t|−L_1)/D, contradicting the second bound for all sufficiently large |t|. Therefore t'=t and b'=b. Each sufficiently large allowed |t| yields a distinct monomial of QF_V with that fixed nonzero coefficient. This contradicts polynomiality of R. No assumptions on the support of Q near the origin are required.

## Two-sided case: finite mixed-field differential algebraicity

For each good r write its integer coefficients as A',B',C'. Put q=prod_i x_i^(A'_i), z=prod_i x_i^(B'_i). Because A'_i≥0, at least one A'_i>0, and B'_i=0 if A'_i=0, the formal Laurent series
```
G_r=T(q,z)=sum_{k∈Z} x^(A' k²+B' k)
```
is bounded below coordinatewise in exponent. Multiplying by a fixed monomial puts it in Q[[x_1,...,x_d]]. It is locally normally convergent on the punctured open unit polydisk: on each compact subset, |q| is bounded strictly below 1 and z,z^(-1) bounded, so Gaussian decay dominates. Distinct k give distinct exponent vectors by linear independence.

The original F_V equals sum_r x^(C'_r)G_r minus finitely many unwanted Laurent monomials, since in each good class only finitely many k fail nonnegativity. The full expression has no negative exponent.

Choose rational weights λ with λ·A'=0, λ·B'=1, and set D_r=sum λ_i E_i, E_i=x_i∂_{x_i}. Then D_r acts as z∂z on the theta function, and coefficientwise
```
E_i G_r=(A'_i D_r²+B'_i D_r)G_r.
```
Let h_r=D_r(D_rG_r/G_r). The universal elliptic identity verified in [A36's proof](../proof-agent36.md) and [independent review](independent-review-agent85.md) applies:
```
(D_r^4 h_r)(D_r h_r)−(D_r^3 h_r)(D_r² h_r)+12(D_r h_r)^3=0.
```
We need D_r h_r nonzero. The monomial map x↦(q,z) has differential of rank two in logarithmic coordinates everywhere on the punctured polydisk (its two rows A',B' are independent), so its image is locally open. At every fixed q with 0<|q|<1 the logarithmic second derivative H(q,z) has a double pole and is nonconstant in z. Its z derivative cannot vanish identically on any open z-set. Thus D_r h_r is not identically zero meromorphically on the punctured polydisk, hence not zero as a formal fraction. The identity after clearing powers of G_r has rational Laurent coefficients, so holds over every characteristic-zero K by analytic uniqueness over C followed by coefficientwise base change.

As before D_r^j h_r is D_r^(j+2)G_r/G_r plus lower rational jets. Solve the identity for D_r^6G_r. The field
```
L_r=K(x_1,...,x_d,G_r,D_rG_r,...,D_r^5G_r)
```
is stable under D_r, and each E_i preserves L_r by the displayed heat identity and commutation of the Euler derivations; their action on the rational base is already in the base. Therefore L_r is stable under every partial derivative. Its transcendence degree over K(x) is at most six. The compositum of these finitely many subfields in the fraction field of K[[x]] is also differential, finitely generated, and has trdeg at most six times the number of good r. It contains F_V, so contains all mixed partials of F_V. This proves differential algebraicity, not just a scalar PDE.

## One-sided case: reduce to ordinary Gevrey obstruction

Take the genuinely linear coordinate j supplied by the sign classification. It is injective on the parameter line. Group F_V by its exponent n in x_j. For each n≥0, at most one allowed t can contribute, and its coefficient is a monomial in the remaining variables (or zero). Thus
```
F_V ∈ Q[x_i:i≠j][[x_j]].
```
This specific polynomial-coefficient property is important: arbitrary formal series in several variables cannot be specialized at nonzero constants.

Assume that F_V is differentially algebraic in the full mixed-field sense. Then its infinitely many pure x_j derivatives are algebraically dependent over K(x). Clear denominators in a nonzero relation to obtain a polynomial relation in the pure derivatives, with coefficients in K[x]. We can take a nonzero relation with rational coefficients: expand the given relation into a finite K-linear combination of distinct monomials x^b prod_{k≤m}(∂_j^k F_V)^(e_k). These evaluated expressions have rational formal coefficients. A finite list of vectors with rational entries is linearly dependent over K only if dependent over Q: otherwise finitely many coordinate rows have a nonzero full-rank rational minor, still nonzero over K. Thus a nontrivial rational linear relation exists among the same formal monomials. They were distinct as polynomial expressions in the formal jet variables, so the resulting differential polynomial is nonzero before evaluating the jets.

Choose positive integers y_i≥2 for every i≠j so that after setting x_i=y_i, the differential polynomial in x_j and its jet variables is still nonzero. Such a choice exists because the coefficient polynomials are not all zero and the integer grid {2,3,...}^{d−1} is Zariski dense (induction in the number of variables by the finite-root property). Since each coefficient in x_j of F_V is polynomial in the remaining variables, this specialization is a ring homomorphism on Q[x_i:i≠j][[x_j]] and commutes with ∂_j. The same is true of products of any finite number of jets. We obtain a nonzero ordinary algebraic differential equation over Q(x_j) for the specialized ordinary formal series f.

There are infinitely many allowed parameters with |t|→∞ in the surviving tail, and corresponding n=B_j t+C_j→+∞. Choose some i≠j with A_i>0. For these n,
```
[f]_(n)=prod_{i≠j} y_i^(P_i((n−C_j)/B_j))
          ≥2^(c n²)
```
for fixed c>0 and all sufficiently large such n: P_i(t)=A_i t²+O(|t|) and every coordinate at an allowed point is nonnegative. No cancellation is possible in this coefficient, because the parameter is unique.

Now use the classical Maillet–Mahler theorem: a formal power-series solution over C of a nonzero algebraic ordinary differential equation with polynomial (equivalently rational) coefficients has finite Gevrey order. In particular its coefficients satisfy |a_n|≤C_0 C_1^n(n!)^S for some finite S≥0. This holds for formal solutions even if the differential equation is singular at the expansion center. See R. Gérard, *Sur le Théorème de Maillet*, Funkcialaj Ekvacioj 34 (1991), 117–125; also the Maillet theorem in *Power Series Solutions of Non-linear q-Difference Equations and the Newton–Puiseux Polygon*, [DOI](https://doi.org/10.1007/s12346-022-00656-0). The specialized equation has rational coefficients so we can apply the theorem over C regardless of the initial characteristic-zero field. But log of the upper bound is O(n log n), whereas the lower bound along the infinite subsequence has log at least c(log 2)n². Contradiction. Therefore F_V is transcendentally transcendental.

## Scope, examples, and remaining obligations

The A36 parabola (n²,n²+n) gives case 2, whereas the usual parabola (n,n²), with the lattice restricted to nonnegative coordinates, gives case 3. Both are smooth affine lines geometrically; the difference is exactly the behavior of the nonnegative parameter tails. This explains why unilateral and bilateral theta generating functions give opposite outcomes in the strong differential-algebraic criterion. Congruence conditions, coordinate translations and rational embeddings are treated exactly, not assumed integral by default.

Strict Lean arithmetic source: [BellChenQuadratic85.lean](../sims/BellChenQuadratic85.lean), verified with Lean 4.36.0-rc2, seven declarations, only standard axioms. The geometric, analytic, and Maillet arguments remain mathematical prose. Independent review and scoped novelty for the full quadratic-family classification remain pending; this companion is not a second original conjecture disproof count.
