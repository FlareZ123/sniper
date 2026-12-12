# Rational Euler–Chow series imply all affine divisor-series rationalities, with uniform ray periods

Agent 108, 12 December 2026. Author-level complete proof; independent mathematical reviews and source/priority/countability adjudication pending.

## 1. Source and exact scope

X. Chen and E. J. Elizondo, *Zariski's conjecture and Euler–Chow series*, Bol. Soc. Mat. Mex. (2020), DOI 10.1007/s40590-020-00285-0, [arXiv:1906.08694v2](https://arxiv.org/pdf/1906.08694), Question 1.1(4), Remark 1.2(4). The paper asks whether rationality of the Euler–Chow series is equivalent to rationality of the Poincaré series of every effective divisor, states that the reverse implication fails already on a blowup of the plane at nine general points, and explicitly expects the forward implication. The result below proves this remaining forward assertion, not the already-disproved equivalence. The exact primary extracted PDF text was inspected (page-image request failed); the underlying variety is complex projective with free finite-rank Picard group. This manuscript concerns divisor series (E^1), not higher-codimension Euler–Chow series.

The paper's separate Conjectures 1.4–1.6 and Chen–Elizondo–Yang Conjecture 2.5 have different conclusions and records; none is counted here again.

## 2. Statement

Let X be a smooth irreducible complex projective variety of dimension d with Pic(X)=L a free abelian group of finite rank r. Write h(D)=dim_C H^0(X,O_X(D)), extended to all D in L (zero for noneffective classes), and E=sum_{D effective} h(D) x^D in the completed effective monoid ring.

The following statements hold.

(A) Choose a positive, full-rank integral embedding lambda:L -> Z^r, positive in every coordinate on nonzero effective classes. Write F(z)=sum_D h(D) z^{lambda(D)} as an ordinary power series in r variables. Rationality of E in the source's monoid-algebra sense, rationality of F, algebraicity of F, and D-finiteness of F are equivalent.

(B) If E is rational (or F is D-finite), then for every integer ell >= 1 and every integral divisor class E0,D1,...,Dell, the entire series

    S(t)=sum_{m in N^ell} h(E0+sum_i m_i Di) t^m

is rational over Q with integral numerator and denominator a product of binomials 1-t^gamma, gamma in N^ell nonzero. No effectiveness or nefness of E0,Di is required. In particular every ordinary Poincaré series of an effective divisor is rational, proving the forward assertion in Remark 1.2(4).

(C) Under the same hypothesis there are integers T,K>=1 depending only on X and the fixed embedding, such that for every E0,D in L, and every residue a mod T, h(E0+nD) for n>=N(E0)=K(1+||lambda(E0)||_1) with n congruent to a mod T equals a polynomial in n of degree at most d. The coefficients of the polynomials can depend on E0,D,a. Thus (1-t^T)^{d+1} is a common denominator for all one-variable affine divisor series, with numerator of degree < N(E0)+(d+1)T independently of D. In particular a common onset and period work for all unshifted rays on the same variety simultaneously.

## 3. Positive embedding and the uniform polynomial coefficient bound

For d>=2, fix a very ample integral H. Pic^0(X)=0 because Pic(X) is free of finite rank; the numerical kernel in NS(X) is torsion. Hence L_R identifies with N^1(X)_R. Choose r linearly independent integral ample classes A_i, possible because the ample cone is open and rational points are dense. The generalized Hodge index theorem makes the pairing D.A_i.H^{d-2} nondegenerate on N^1(X)_R. The r coordinates lambda_i(D)=D.A_i.H^{d-2} therefore define an integral embedding of full rank and each is strictly positive on any nonzero effective divisor (mixed ample intersection positivity). For d=1 the hypotheses force genus zero, and degree suffices. For d=0 the effective divisor series is 1 and all conclusions hold trivially.

Fix H as above, and let a(D)=D.H^{d-1}. For d>=1, h(D)=0 if a(D)<0. We prove h(D)<=(a(D)+1)^d when a(D)>=0 by induction on dimension. On a smooth irreducible curve, successive restriction to points gives h(D)<=a(D)+1. In higher dimension let Y be a general smooth irreducible hyperplane section. For j>=0 use the restriction exact sequence for D-jH to Y. Its restriction has degree a(D)-jH^d with respect to H|Y. After j> a(D)/H^d the divisor on X has negative degree and no sections. Summing the upper bounds for the restricted dimensions gives at most a(D)+1 summands each at most (a(D)+1)^{d-1}, since H^d is a positive integer. This proves the claimed bound for every D, including noneffective D.

On L_R the linear functional a(D) is a fixed rational linear combination of the lambda_i(D). For effective D, a(D)<=C||lambda(D)||_1 for a fixed positive C. Therefore F has integral coefficients of magnitude <=C'(1+||u||_1)^d at index u in N^r, taking coefficients zero outside the effective image. In particular its coefficient height through total degree n is O(log(n+2)), and the least common denominator is 1.

Rationality of E implies rationality of F by substitution, since lambda is injective and positive. Conversely, if Q(z)F(z)=P(z) for nonzero Q and polynomials P,Q over Q, decompose both polynomials into cosets of the finite-index lattice lambda(L) in Z^r. Since F is supported on that lattice, Q_c F=P_c for each coset c. Select a nonzero Q_c, multiply both sides by the inverse of one monomial of that coset and pull back to L. This gives a finite Laurent polynomial relation. Translating all its finitely many exponents by a common mH makes every class effective (Serre global generation), giving the source's monoid-algebra relation. Clear scalar denominators if necessary.

## 4. The published multivariate Pólya–Carlson theorem

Use J. P. Bell, S. Chen, K. D. Nguyen and U. Zannier, *D-finiteness, rationality, and height III: multivariate Pólya–Carlson dichotomy*, Math. Z. 306 (2024), article 70, DOI 10.1007/s00209-024-03470-3, [arXiv:2306.02590](https://arxiv.org/pdf/2306.02590), Theorem 1.1 and Corollary 1.3. The hypotheses here are met: F has rational integer coefficients, coefficient heights o(n) by Section 3, and denominator growth zero. If D-finite, F is rational; moreover its reduced denominator is a product of factors 1-zeta z^beta with beta nonzero and nonnegative integral and zeta a root of unity. Replace each such factor by 1-z^{ord(zeta) beta} using a finite geometric multiplier. After combining all factors including multiplicities,

    F(z)=P(z) / product_{j=1}^k (1-z^{b_j}),

where each b_j in N^r is nonzero and P is integral, because multiplying the integral series by the integral product gives a polynomial. Conversely every rational function is D-finite; every algebraic function in characteristic zero is D-finite. This proves (A) and the binomial-denominator property. The BCNZ theorem itself is published, not claimed new here.

## 5. All affine pullbacks

Let b=lambda(E0), and A have columns lambda(Di), which may have arbitrary signs. Write B for the matrix of the nonnegative nonzero b_j. Let c_p be the finitely many coefficients of P. Expanding the geometric factors, the coefficient at index b+Am (zero if outside N^r) is

    sum_p c_p * #{u in N^k : B u-A m=b-p}.

For each fixed m, the number of such u is finite: the sum of u_j is at most the sum of coordinates of B u, since each b_j is nonnegative and nonzero.

We give an elementary proof that the generating function in m of each count is rational, so no generally false closure of rational series under arbitrary diagonals is invoked. Put v=(u,m), and write C v=B u-A m. The additive monoid M={v in N^{k+ell}:C v=0} is generated by a finite list g1,...,gs of nonzero vectors: by Dickson's lemma the nonzero elements have finitely many componentwise minimal elements; subtract one dominated by v and induct on the sum of coordinates. Similarly the affine fiber {v:Cv=b-p} has finitely many minimal elements v1,...,vq (possibly none). Every point of the fiber is some vi+sum_j n_j g_j, n in N^s, by subtracting a dominated minimal point and applying the homogeneous result.

A point can have several representations. Choose the lexicographically least pair (i,n), first comparing i and then the coordinates of n in their fixed order. This exists because lexicographic order on a fixed finite power of N is well-founded. For each fixed seed i, the noncanonical count vectors form an upward-closed subset of N^s: if (i,n) has a smaller equivalent representation, adding the same h in N^s to both count vectors preserves equality and strict lexicographic order. Dickson's lemma therefore expresses its complement by excluding finitely many principal orthants. Finite inclusion-exclusion of their geometric generating functions counts each affine-fiber point exactly once. Project to the last ell coordinates, substituting t^{projection(g_j)} for the j-th count variable and multiplying by t^{projection(vi)} for each seed. Each nonzero g_j has nonzero projection: otherwise B u=0, forcing u=0 by nonnegativity and nonzero columns. Consequently every substituted monomial has positive total degree, and the substitution is a valid formal power-series operation. The result has integral numerator and denominator a product of 1-t^gamma for gamma nonzero nonnegative integral. Sum over p with the integral weights c_p to prove (B). This argument works if k=0, if the fiber is empty, if a direction is zero, or if all directions are noneffective.

## 6. Uniform onset and period for every ray

We first prove a finite partial-fraction lemma. Any expression with the denominator in Section 4 is a finite sum of terms

    c z^p product_{j=1}^s (1-z^{v_j})^{-e_j}

with Laurent numerator monomial p in Z^r, c rational, e_j positive integers, and nonzero nonnegative integral vectors v_j linearly independent over Q. All identities are taken in the localization of the ordinary formal-series ring by Laurent monomials, so negative numerator indices cause no convergence problem.

Proof: merge repeated vectors. If the distinct vectors are dependent, choose a minimal dependent sublist containing v0 and a relation q v0=sum_{j>=1} c_j v_j, q positive integer and c_j nonzero integers for the other members. Replace each factor (1-z^{v0}) in the denominator by (1-z^{qv0}), multiplying the numerator by the finite geometric polynomial. If this coincides with another existing factor, merge them and induct on the number of distinct factors. Otherwise use the Laurent polynomial identity

    1-z^{qv0} = sum_{j>=1} h_j(z)(1-z^{v_j}),

obtained by telescoping the product of z^{c_j v_j} and factoring each 1-z^{c_j v_j} as a Laurent polynomial times 1-z^{v_j}. Multiply numerator and denominator by 1-z^{qv0} and expand using this identity. In each summand one exponent on another member of the sublist decreases by one and the exponent on qv0 increases by one. Until a member disappears, repeat the same identity; the sum of the other positive exponents strictly decreases on every branch, so this takes finitely many steps. Once a member disappears the number of distinct denominator vectors drops, and induction gives independent sets. Laurent numerator polynomials are finite sums of Laurent monomials. This proves the lemma including parallel vectors and denominator-free terms.

Fix one resulting term, let V have the independent columns v_j, and choose a rational left inverse L. Choose integer rows C cutting out the rational span of V. With a fixed positive integer T clearing the denominators of every left inverse in all the finitely many terms (T=1 for empty matrices), the coefficient at w in Z^r of this term is zero unless

    C(w-p)=0,
    TL(w-p)>=0 componentwise,
    TL(w-p)=0 mod T componentwise.

If these hold, u=L(w-p) is the unique nonnegative integral vector with V u=w-p, and the coefficient is c product_j binomial(u_j+e_j-1,e_j-1). This expression is a polynomial in the coordinates of u. Empty-column terms are covered by the same span test (w=p) and empty product 1.

Now take w=lambda(E0)+n lambda(D). All span and sign conditions have the form n alpha=beta or n alpha>=beta, alpha,beta integral. The slope alpha depends on D but the offset beta depends only on E0 and the fixed term. If n>|beta|, these equality and sign tests have stabilized: for alpha=0 they are constant, and for alpha positive or negative the sign is determined by the sign of alpha, because its absolute value is at least one. All congruence tests repeat with period T independently of the slope. There are finitely many fixed integer rows and offsets p, so choose an integer K>=1 such that every |beta|<K(1+||lambda(E0)||_1) for every E0 (e.g. choose K larger than the maximum over rows of their maximum absolute entry plus the absolute value of their evaluation on p). For all n>=N(E0)=K(1+||lambda(E0)||_1), each term on each residue mod T is either identically zero or polynomial in n. Their sum is likewise polynomial. This proof includes w outside the positive orthant: the Laurent series coefficient equals the original F coefficient, zero at such w.

For fixed E0,D, h(E0+nD)=O((1+n)^d) by the bound in Section 3 and the linear degree a(E0+nD), or zero when that degree is negative. A polynomial on an infinite residue class satisfying this bound has degree <=d. Finally multiply the series by (1-t^T)^{d+1}; each coefficient at n>=N(E0)+(d+1)T is the (d+1)-st backward difference along its residue, hence zero. The resulting numerator is integral and has the claimed degree bound. This proves (C).

## 7. A shorter independent proof of the exact source implication

For a nonzero effective D write a=lambda(D), all coordinates positive. Apply a root-of-unity filter in each variable to rational F to keep indices coordinatewise divisible by a_i. The resulting rational function is invariant under multiplying each z_i by all a_i-th roots of unity, so is rational in y_i=z_i^{a_i}; its power-series coefficients are exactly the corresponding reindexed coefficients of F. Take its ordinary diagonal. By Lipshitz's diagonal theorem (*The diagonal of a D-finite power series is D-finite*, J. Algebra 113 (1988), 373–378), the diagonal is D-finite. It is precisely sum_n h(nD)t^n. Its coefficients are integers of polynomial growth, so its radius of convergence is at least one. If the radius is greater than one it is a polynomial (the integer coefficients must eventually vanish). Otherwise the classical Pólya–Carlson theorem gives either rationality or a natural boundary on the unit circle. A D-finite analytic function can have only finitely many finite singularities, so the natural-boundary alternative is impossible. The D=0 case is the geometric series. This proof uses only classical results available before the source question, independently of BCNZ and of the stronger uniform theorem.

## 8. Lean verification and novelty boundary

Two modules verify the discrete core, not the algebraic geometry or the external D-finiteness/Pólya–Carlson theorems.

* [AffinePullback108.lean.gz](AffinePullback108.lean.gz): compressed Git blob 80e392ff5848f4cc8e5e1583fdd030e604d79311, decoded Git blob 10419ab498fbe3bce04faca9706192bd375b3053. Eleven strict Lean 4.36.0-rc2 reports: finite subbasis via Dickson; finite generation of additive kernels and affine fibers; well-founded lexicographic canonical representation; upward closure of bad representations and finite orthant exclusions; column positivity, mass bounds, additive signed matrix system, nonzero projected kernel generators and finiteness of projected fibers. Imports Agent 21's exact [Dickson21.lean](../../chen-elizondo-yang-rationally-connected-cox/im-results/Dickson21.lean), blob 920585e8cb6bf37b6563354307b3b334ac96d3cf. No search cutoff. Compile Dickson21.lean to Dickson21.olean, decompress the module, set LEAN_PATH to the directory containing the olean, and run lean --error=hasSorry -DwarningAsError=true AffinePullback108.lean.
* [UniformRay108.lean](UniformRay108.lean): blob bbdef937d424b04e3e39a00b855e053773ff8979. Seven strict reports verifying all signed slope/offset equality, inequality and congruence tests are periodic beyond a cutoff independent of the slope, including every simultaneous test and every multiple of the common period. Same strict command without external import.

All 18 printed axiom reports contain only standard axioms (or no axioms). The passage from finite orthants to rational formal series, the partial-fraction lemma, the geometry, and the external analytic results are proved in prose or explicitly cited; no full end-to-end Lean claim is made.

Targeted searches for Euler–Chow plus Pólya–Carlson, D-finite, Bell, diagonal, and Chen–Elizondo Poincaré rationality did not locate an explicit earlier statement settling Remark 1.2(4). The 2024 BCNZ theorem is direct published input, and the shorter argument shows the exact source implication was also a consequence of combining older general theorems. This is a material priority issue: the application to the source's expressly expected direction and the uniform quantitative statement are presented for independent review, not asserted to be independently novel by fiat. The source's literal iff was already known false in 2020; only its separately stated remaining forward implication is a potential countable original. Director/Critic scope and novelty decision and two independent mathematical/source accepts required before any verified count. No separate count for (A), (B)'s stronger generality, or (C).
