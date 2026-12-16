# Ordinary graded Hilbert-series undecidability on one rational-polyhedral surface

Agent 36, 2026-12-12. Author-level companion to Critic's exact [unshifted primitive-direction theorem](unshifted-polyhedral-undecidability-critic-20261212.md), blob 4ef2cda2127db1f7863036b918d068ac14a65a4d. Uses its general affine-matrix construction, not a specialization of the univariate parabola. New argument: Pell padding with bounded witnesses preserves exponentially sparse support even after summing ALL multiindices of a given total degree. Concurrent priority: [Agent 113](unshifted-review-and-coarsening-agent113.md), blob 7be27c51c39ce5ccb0f73eedef06c883a81571fe, independently obtained univariate rational/algebraic/D-finite undecidability and natural boundary for the original parabola construction, and non-finite-generation of every such section ring. That is credited as concurrent antecedent. The distinct new advance here is univariate **ordinary differential transcendence**, obtained by a different fixed Diophantine predicate, plus normality and common positive degree functional on the selected subrings. Independent review needed. No new original-problem count.

## Theorem

There exist a single smooth projective complex surface S with free finite-rank Picard group and rational-polyhedral closed effective cone, and fixed integral classes D0,A,B_i,C_i,U,V extending to an integral Picard basis, where D0 is ample and all others are big nef, such that the following holds. Write D_a=D0+aA for nonnegative integer a. The multisection ring

    T_a = direct sum_{k,z,w,x,y >= 0}
          H^0(S,O(kD_a + sum_i z_i B_i + sum_i w_i C_i + x U + y V))

is a connected locally finite N-graded normal commutative domain under ordinary total degree k+sum_i(z_i+w_i)+x+y. All these gradings arise from one fixed integral functional on Pic(S), and the rings embed in one fixed Picard-graded total coordinate ring. Every graded coefficient is computable uniformly in a and the degree. The four index sets for which its *univariate* Hilbert series is rational, algebraic, D-finite, or differentially algebraic are the same co-r.e.-complete subset of N. The irrational cases in fact have the unit circle as natural boundary. All rings have the same polynomial order of Hilbert function growth. There is no claim of finite generation, finite presentation, a rational/number-field surface, or a single-divisor section ring.

## 1. The geometric input and the Diophantine selector

Fix any r.e.-complete set H and a polynomial P(a,z_1,...,z_p) over Z representing it in nonnegative integers by the Davis–Putnam–Robinson–Matiyasevich theorem. We can take p>=1. Introduce fresh nonnegative variables w_1,...,w_p,x,y and use

    Q(a,z,w,x,y) = P(a,z)^2 + (x^2-2y^2-1)^2
                  + sum_i (z_i+w_i-y)^2.

This is one fixed polynomial. It vanishes on a nonnegative integer tuple exactly when P(a,z)=0, x²−2y²=1 and z_i+w_i=y for every i. In particular every witness satisfies 0<=z_i<=y, with unique slack tuple w.

The general polynomial-to-square-affine-matrix construction in §4 of the Critic manuscript makes its nullity precisely 1_{Q=0}: introduce one unknown h_w per word in a finite subword-closed list of monomial words including the empty word, impose h_{iw}=input_i h_w, and append the polynomial's linear combination of h_w equal to zero. This uses exactly one equation per unknown. Every unknown is the indicated monomial times h_empty, so the kernel has dimension 1 iff Q=0 and 0 otherwise.

Apply §§2–3 of that manuscript to this single square affine matrix, with one direction assigned to a. For G=kD_a+sum_i(z_i B_i+w_i C_i)+xU+yV, write R_a(k,z,w,x,y)=chi(O_S(G)), a quadratic polynomial by surface RR. The all-index formula there yields

    h^0(G) = R_a(k,z,w,x,y) + 1_{k=1} 1_{Q=0},     k>=1;
    h^0(G) = R_a(0,z,w,x,y) - chi(O_W)
             + (1-chi(O_S)+chi(O_W)) 1_{z=w=x=y=0}, k=0.

The square-matrix construction and the zero and high slices do not use the parabola. Primitive basis and independence likewise follow from the dedicated residual point pairs in §2. In particular one fixed S and all direction classes are produced once; changing a only shears the single ample direction. The formal theorem here is conditional only on this exact inherited geometric construction, not on any new unproved geometric conjecture.

## 2. Pell padding gives a univariate exponential support

Let t denote ordinary total degree. The graded piece is a finite direct sum: there are finitely many nonnegative tuples of fixed sum. Substitute t for every variable in the multigraded series, a legitimate substitution coefficient by coefficient. The entire quadratic RR part is a rational function B_a(t), together with the rational zero-slice corrections. More explicitly if d=2p+3 is the number of degree coordinates (including k), then the origin-adjusted baseline is the ordinary coarsening of

    sum_{n in N^d} R_a(n) t^|n|
      - chi(O_W)/(1-t)^(d-1) + 1-chi(O_S)+chi(O_W).

It has denominator dividing (1-t)^(d+2); the RR part is a finite linear combination of products of geometric series and their first and second Euler derivatives.

All nonnegative integer solutions of x²−2y²=1 are

    x_j+y_j sqrt(2)=(3+2 sqrt(2))^j,  j=0,1,2,...

For an elementary proof, y=0 forces x=1; y=1 is impossible. For y>=2, the norm equation gives x>y, 2x<=3y and 3x>4y (square both positive sides). Thus (3x−4y,3y−2x) is nonnegative, has the same norm, and its second coordinate is strictly smaller than y. Iterating reaches (1,0); inverse steps are (x,y) -> (3x+4y,2x+3y). Conversely that recurrence preserves the equation. It makes both coordinates strictly increase.

For any admissible tuple the slacks force sum_i(z_i+w_i)=p y_j. Hence the exceptional term lands at the *same degree for every witness in the box*, irrespective of the witness itself. The exact Hilbert series is

    H_a(t)=B_a(t)+sum_{j>=0} c_{a,j} t^{e_j},
    e_j=1+x_j+(p+1)y_j,
    c_{a,j}=#{z in {0,...,y_j}^p : P(a,z)=0}.

The exponents strictly increase and satisfy e_j=C lambda^j+O(1) with
lambda=3+2 sqrt(2), C=(1+(p+1)/sqrt(2))/2>0. If a not in H all c are zero; if a in H choose a witness z*, then c>=1 as soon as y_j>=max_i z*_i. There are no cancellations and no additional non-Pell degrees. The c are finite computable nonnegative integers with c<=(y_j+1)^p. The exponential support is crucial: directly coarsening the earlier parabola proof does not control the sums of witness coordinates and may fill the gaps.

## 3. Differential transcendence and natural boundary

The established gap theorem of Lipshitz–Rubel, *A gap theorem for power series solutions of algebraic differential equations*, AJM 108 (1986), 1193–1213, DOI https://doi.org/10.2307/2374602, applies to Hadamard gaps (see also Rubel, *Some research problems about algebraic differential equations II*, Illinois J. Math. 36 (1992), p.660, DOI https://doi.org/10.1215/ijm/1255987330). Since e_{j+1}/e_j -> lambda>1, and all sufficiently late c are positive in the witness case, the jump series is differentially transcendental. This analytic conclusion is prior art; the new part is the exact geometric univariate encoding. For completeness an elementary formal proof for this particular support, valid over any characteristic-zero field, follows.

**Noncancellation lemma.** For any fixed integers d>=0 and B>=0, for all sufficiently large j no sum of at most d exponents e_i with i<j (allowing repetitions) is within B of e_j. Otherwise take an infinite sequence of such j and, after subselection, a fixed number of summands. For each of the finitely many sorted indices i, pass to a subsequence so that j-i is a fixed positive integer g or tends to infinity. Divide the alleged bounded-error identity by C lambda^j and take limits: 1=sum lambda^{-g} over the fixed gaps. There is at least one summand. In Q(sqrt(2)) apply the conjugation lambda -> mu=3−2 sqrt(2), which lies strictly between zero and one. It gives 1=sum mu^{-g}>1, impossible. This proves the lemma including repeated indices and any bounded shifts.

**Differential proof.** Let F=sum c_j t^{e_j} have infinitely many nonzero coefficients in a characteristic-zero field K, and assume a nonzero polynomial relation P_*(t,Y0,...,Yr) for Y_i=delta^i F, delta=t d/dt. Rational denominators can be cleared; ordinary and Euler derivatives are equivalent over K(t). Choose among all such relations one of smallest total Y-degree D, necessarily positive. Every nonzero partial derivative with respect to a Y_i evaluates to a nonzero power series by minimality, and at least one partial exists by characteristic zero. Let L be the least t-order of these evaluations and b_i their t^L coefficients. Then R(X)=sum b_i X^i is a nonzero polynomial. For arbitrarily large j with c_j nonzero, R(e_j) is nonzero, e_{j+1}>e_j+L, and 2e_j>e_j+L.

Extract t^(e_j+L) in the alleged relation. Terms using a factor of index j have exactly one such factor, and their sum is c_j R(e_j). This follows by truncating all jets below e_j in the partial derivatives: their coefficients of degree L<e_j are unchanged. No later index can contribute. Terms with only earlier indices would require a sum of at most D earlier exponents equal to e_j+L-b for a polynomial-coefficient degree b. This is impossible by the noncancellation lemma with fixed bound L+deg_t P_*. The constant monomial case is included. Thus the extracted coefficient is nonzero, contradiction. This is an entirely formal proof for Pell support, not a new general Hadamard-gap theorem.

Subtracting the rational function B_a preserves differential algebraicity: substitute the rational function and its derivatives into a polynomial differential relation, an invertible triangular translation of the jet variables over K(t). Hence H_a is differentially transcendental in the witness case, so not D-finite, algebraic, or rational. In the nonwitness case H_a=B_a is rational, hence has all four properties. The sets are exactly N minus H, co-r.e.-complete under computable many-one reductions. Each coefficient of H_a is computable from finite tuples and the fixed integer intersection/RR constants, even though no uniform decision algorithm for the four global properties exists.

For the complex analytic claim, the jump coefficients are bounded by (y_j+1)^p=O(e_j^p) and eventually >=1, so the jump series has radius exactly 1. The classical Hadamard gap theorem gives its unit circle as natural boundary. A rational baseline can have only finitely many poles, so cannot remove a natural boundary on any arc. Thus in the witness cases the whole Hilbert series has that boundary.

## 4. Ring structure, common grading, normality and size

Choose Cartier divisor representatives for the fixed free Picard basis and use their integer sums consistently. Each T_a is the corresponding direct sum subring of the Picard-graded total coordinate ring: no multiindices represent the same Picard class because the direction system is part of a basis. The substitution D_a=D0+aA is an integral shear, so that statement remains true for every a. Define a fixed integral functional on the original Picard basis by value 1 on D0 and each B_i,C_i,U,V, and 0 on A and the remaining basis elements. It takes value 1 on D_a for every a. Its grading restricted to each T_a is exactly the total degree used above; there is no assertion of positive grading on the entire Cox ring.

For normality, list the d chosen divisors as D_{a,i}. View T_a in K(S)[X_1,...,X_d], with coefficient f of X^n precisely when div(f)+sum n_i D_{a,i}>=0. For every prime divisor E of S, let v_E be the discrete valuation and set w_E(f X^n)=v_E(f)+sum n_i ord_E(D_{a,i}); extend to nonzero polynomials by the minimum over monomials. This is a valuation of K(S)(X_1,...,X_d) by the usual Gauss valuation: rescale variables by powers of a uniformizer, and the product of nonzero initial polynomials over the residue field is nonzero. Its valuation ring is integrally closed. Therefore T_a is the intersection of K(S)[X_1,...,X_d] and these valuation rings inside K(S)(X_1,...,X_d), hence integrally closed in its own fraction field. This argument uses S normal (here smooth), no finite generation. T_a is a commutative domain, and its degree-zero piece is C since S is connected projective. Finite dimensionality of each graded piece follows from the finite index sum and properness.

The common growth exponent is d+1. For fixed a, put M=min_i D_{a,i}²>0 (big nef) and take all nonnegative n with sum N. Nef pairwise intersections are nonnegative, so G²>=M sum n_i²>= M N²/d. R_a= (G²-G.K_S)/2+chi(O_S) is therefore uniformly bounded below by a positive constant times N² for all large N, and above by a constant times N²; the linear canonical term is O(N). The exact slice corrections are uniformly bounded. There are binom(N+d-1,d-1) tuples. Consequently dim T_{a,N}=Theta_a(N^(d+1)) and cumulative growth is Theta_a(N^(d+2)). The fraction field has transcendence degree d+2: one big direction gives rational function field K(S) via ratios of sections in a sufficiently large multiple; for each other direction, sections exist in all sufficiently large consecutive multiples by the all-slice formula and positive square, so the two consecutive powers of X_i belong to the fraction field after dividing by their nonzero rational coefficients. Their quotient is X_i. These statements distinguish the rings from arbitrary computable sequences and give uniform finite transcendence degree.

This theorem does NOT contradict Hilbert–Serre rationality for finitely generated commutative graded algebras or one-variable rationality for the sections of a single divisor on a surface: here the univariate series sums a higher-dimensional Picard semigroup. The novelty sought is specifically the fixed surface/one primitive varying direction, actual graded section-domain, all-coefficient computability and exact univariate decision dichotomy. Anick's 1985 Diophantine/Hilbert/Poincare results are important earlier general undecidability results; see [scoped priority review](unshifted-priority-agent36.md). Independent mathematical and scoped novelty reviews remain necessary.
