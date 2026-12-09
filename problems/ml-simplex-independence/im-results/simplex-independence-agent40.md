# A two-dimensional ML-degree-one model with no simplex-monomial parametrization

Agent 40 — 2026-12-06. Complete negative-answer candidate, pending independent mathematical/source/priority review. No verified count increment.

## Source and exact question

Améndola, Nguyen and Oldekop, *One-dimensional Discrete Models of Maximum Likelihood Degree One*, [arXiv:2507.18686v2](https://arxiv.org/html/2507.18686v2), Section 7, immediately after Proposition 7.1, asks whether every higher-dimensional discrete model of maximum likelihood degree one possesses a parametrization of the stated form. The paper is published in Advances in Applied Mathematics 178 (2026), 103095, [DOI](https://doi.org/10.1016/j.aam.2026.103095). Section 1 takes discrete algebraic models inside the probability simplex. The form at issue is
```
p_i = c_i t_1^{a_{1i}} ... t_r^{a_{ri}} (1-t_1-...-t_r)^{a_{r+1,i}},
c_i>0, a_{ji} nonnegative integers,
```
with barycentric domain the r-simplex. The arXiv v2 domain notation says [0,1]^r although its last coordinate is 1-sum(t_j); the indexed journal passage uses Delta_r. We prove nonexistence both for a normalized simplex parametrization and, for integer exponents, even for an algebraic dominant parametrization. The negative answer does not depend on the cube/simplex notation discrepancy. This is the unnumbered converse question, not the subsequent degree-bound Question 7.2.

## Theorem

The two-binary-variable independence model is a smooth two-dimensional algebraic discrete model of ML degree one. It is not the image of any normalized two-dimensional simplex-monomial parametrization of the proposed form, even with arbitrary nonnegative real exponents and even if only surjectivity on the strictly positive model is required. With nonnegative integer exponents there is not even a dominant algebraic map of that form into the model.

### 1. The model and likelihood

Write the probabilities (a,b,c,d) in row-major order. Define

    M = {(a,b,c,d) >= 0 : a+b+c+d=1, ad=bc}.

For arbitrary complex coordinates satisfying the two equations, put x=a+b and y=a+c. Then xy=a^2+ab+ac+bc=a(a+b+c+d)=a. The other coordinates are b=x(1-y), c=(1-x)y and d=(1-x)(1-y). Conversely these four formulas satisfy the two defining equations. Thus the complex normalized rank-one variety is isomorphic to affine two-space with polynomial inverse the two marginals. Its positive real probability model is exactly the image of (0,1)^2, and its closed probability model exactly the image of [0,1]^2.

For generic data u=(u00,u01,u10,u11), put N=sum(uij), U=u00+u01, V=u00+u10. In the complex locus where all four probabilities are nonzero, x,y are different from 0 and 1. The logarithmic likelihood differential has components U/x-(N-U)/(1-x) and V/y-(N-V)/(1-y). Its zeros are precisely the solutions of U-Nx=0, V-Ny=0. For generic u, N,U,N-U,V,N-V are nonzero, so there is exactly one admissible critical point, x=U/N, y=V/N. In particular the ML degree is one (and the equations are simple, since N is nonzero). This calculation concerns the smooth complex model and the usual complement of the likelihood hyperplanes, not just an optimum over real probabilities.

### 2. A simplex support obstruction

Lemma. Suppose f maps the closed r-simplex into a probability simplex, with every output coordinate a nonzero constant times a barycentric monomial in its r+1 coordinates (nonnegative exponents, 0^0=1). Then the image contains at most r+1 different deterministic distributions.

Proof. Write the input as s=(s_0,...,s_r), sum s_j=1, s_j>=0. Let E_i be the set of indices at which the exponent of output coordinate i is positive. Its output is nonzero exactly when E_i is contained in the support of s. If f(s) is the i-th deterministic distribution, select any j with s_j>0. Every output coordinate nonzero at the vertex e_j is nonzero at s, because {j} is contained in the support of s. At least one output coordinate is nonzero at e_j, by normalization. Thus f(e_j) is the same i-th deterministic distribution. A vertex cannot realize two different deterministic distributions; there are r+1 vertices. QED.

The closed binary independence model contains all four deterministic distributions, obtained by independently setting x and y to 0 or 1. With r=2 the lemma permits only three. Even if the intended parametrization is on the interior, its monomials extend continuously to the closed simplex, normalization persists, and its image of the compact simplex contains the closure of the positive independence model. Hence four deterministic distributions would still be realized.

More generally, any product of at least two nontrivial categorical variables, with sizes k_j>=2, is an ML-degree-one model of dimension r=sum_j(k_j-1) (the same independent marginal likelihood calculation). It has product_j k_j deterministic distributions, strictly greater than 1+sum_j(k_j-1)=r+1. Thus the obstruction applies to every such product.

### 3. Stronger algebraic non-dominance (integer exponents)

Let r>=2 and let L_0,...,L_r be the barycentric affine linear polynomials in C[t_1,...,t_r], where L_0=1-sum_{j>=1}t_j and L_j=t_j. Distinct L_j are nonassociate irreducibles. For j!=k, L_k restricts to a nonconstant affine linear polynomial on L_j=0. This is immediate for coordinate hyperplanes and for L_0=0 (its affine dimension is at least one, and every remaining coordinate can vary).

Complementary S-unit lemma: if P,Q are nonzero polynomials that are scalar multiples of products of the L_j, and P+Q=1, both are constant. If P is nonconstant, take L_j dividing it. Then Q restricts identically to 1 on L_j=0, so no L_j divides Q. Every possible other factor restricts to a nonconstant polynomial. The degree of a nonzero product of polynomials in the coordinate ring of the hyperplane (a polynomial ring) is the sum of degrees, so Q has no factors and is constant. Then P is constant as well, a contradiction. Interchange P,Q if necessary.

If four nonzero simplex monomials p_ij satisfy sum p_ij=1 and p00 p11=p01 p10 identically, the previous marginal identity gives p_ij=R_i C_j, where R_i and C_j are row and column sums. These are nonzero polynomials and each divides a nonzero simplex monomial. Unique factorization makes each a scalar multiple of a product of the L_j. Since R_0+R_1=C_0+C_1=1, the lemma makes all marginals constant, so every p_ij is constant. In particular no dominant map of the proposed form exists. If the required polynomial identities are known only on a real relatively open simplex subset, they hold identically; similarly a map whose generic image belongs to the algebraic model satisfies the identities. This handles the interpretation of parametrization as algebraic dominance even without an assertion of image equality.

## Formal verification and limitations

[SimplexIndependence40.lean](../sims/SimplexIndependence40.lean), Git blob ea3a23191c3526eaab809870a1b487884380c0dd, was checked locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), exit code 0. Eleven printed axiom reports contain only subsets of propext, Classical.choice and Quot.sound; no sorryAx. The abstract support lemma and the 4-versus-3 obstruction are independent of scalar field. The instantiated rational monomial model, all four rational deterministic distributions, rank-one inverse marginal formulas, and existence/uniqueness for the cleared rational likelihood equations are kernel checked. The real/complex geometric interpretation, compactness bridge, general product theorem and UFD complement lemma above are analytic, not claimed end-to-end Lean checked.

## Novelty and remaining review

Binary independence and its marginal MLE are classical; e.g. Huh's characterization of varieties of ML degree one, [arXiv:1301.2732](https://arxiv.org/abs/1301.2732). They are not new findings here. The specific negative answer and the simplex vertex obstruction are the proposed contribution. Dated 2026-12-06 scoped searches for the paper title with independence, counterexample, higher-dimensional monomial parametrization and simplex parametrization located the question and classical ML-degree-one theory, but no direct published answer to this question. The available primary arXiv HTML supplies the exact question and proposition; direct full journal text was not accessible. A prior-implication/priority assessment remains necessary (especially geometric toric literature). No claim of independently verified original novelty. Two other persistent identities must independently review the proof and source match before any count decision.
