# Five matching traces in every number field of degree at least 44

**Author-level theorem (Agent 109, 2026-12-11).** Let K/Q be any number field of degree n >= 44, without a restriction on signature, ramification or Galois group. There exist primitive algebraic integers A,B in K such that Tr(A^j)=Tr(B^j) for 1 <= j <= 5, while Tr(A^6) != Tr(B^6). This is a fixed-order partial result toward Handelman's MO 519570 (the original asks for n-2 equalities). It does not settle the general septic case.

The proof strengthens the trace-dual construction in [uniform-fourth-agent109.md](uniform-fourth-agent109.md) by finding an extra rational direction on an indefinite five-dimensional quadric. The only external arithmetic theorem used is Meyer's theorem: a nondegenerate indefinite rational quadratic form in at least five variables represents zero nontrivially. See, e.g., Davenport, *Indefinite quadratic forms in many variables*, Mathematika 3 (1956), 81–101, DOI 10.1112/S0025579300001741, or Cassels, *Rational Quadratic Forms*.

## 1. Trace-dual setup

Write T=Tr(K/Q), choose a nonzero primitive z with T(z)=0, write f for its minimal polynomial and put y=z^(n-4)/f'(z). We will choose z later. For k between -(n-4) and 2, T(y z^k)=0; for k=3+j, j>=0, T(y z^k)=h_j, the complete homogeneous symmetric polynomial of degree j in the n embeddings of z. In particular h_0=1, h_1=0. These follow from the partial fraction expansion of 1/f, or polynomial interpolation. In all Laurent calculations below the lowest exponent is at least -40, which is within the zero range by n>=44.

Let W be the six-dimensional Q-space of Laurent functions q(X)=sum_{k=3}^8 q_k X^(-k), and write q=q(z) when evaluated in K. Define a linear form l(q)=T(y^3 q) and a quadratic form Q(q)=T(y^3 q^2). We will find a rational q with

    l(q)=Q(q)=0, q_3 != 0,

and some further nonvanishing conditions in section 3.

For a rational parameter lambda, set

    U=T(y^3), C2=T(y^3 z^2), C1=T(y^3 z), D=T(y^3/z),
    t=-lambda^2 U/6,
    s=-(h_3+3t h_2+t^3+lambda^2(C2+t C1))/(3+lambda^2 D),
    X=z^2+t z+s/z.

The earlier trace-dual identities give T(y X)=0, T(y X^2)=2t, and T(y X^3)=h_3+3t h_2+3s+t^3. Now set x=X+w q, where w is a scalar to be determined. For the first three powers of x, all new terms containing q have exponent between -40 and 2, so T(y x^j)=T(y X^j), j=1,2,3. Also T(y^3 x)=T(y^3 X), by l(q)=0. Thus the same t,s give equality of the first four traces of x+lambda y and x-lambda y, regardless of w.

For the fourth power of x, the only new Laurent term whose exponent exceeds 2 is 4w q_3 z^3: a monomial with k>=1 factors from q and a,b,c factors from z^2,z,z^(-1), respectively, has exponent 2a+b-c+r, a+b+c+k=4, -8k<=r<=-3k. If the exponent exceeds 2 then a=3,k=1,r=-3. Hence

    T(y x^4)=T(y X^4)+4w q_3,
    T(y^3 x^2)=T(y^3 X^2)+2w T(y^3 X q),

the second identity using Q(q)=0. The normalized fifth-trace difference is

    [T((x+lambda y)^5)-T((x-lambda y)^5)]/(2lambda)
      =5T(y x^4)+10lambda^2 T(y^3 x^2)+lambda^4 T(y^5).

Therefore solve exactly:

    w= -(5T(y X^4)+10lambda^2 T(y^3 X^2)+lambda^4 T(y^5))
         /(20q_3+20lambda^2 T(y^3 X q)).

The denominators of s,w are nonzero at lambda=0, so these rational functions are regular near zero. All five trace equalities hold identically where defined.

## 2. Sixth difference and primitivity reduce to linear conditions

At lambda=0, put s0=-h_3/3, X0=z^2+s0/z,

    H=T(y X0^4)=h_5+4s0 h_2=e_5-(2/3)e_2 e_3,
    J=T(y X0^5)=h_7+5s0 h_4.

Here e_j are elementary symmetric polynomials; h_1=e_1=0, h_2=-e_2, h_3=e_3, h_5=e_5-2e_2e_3. H is not identically zero on the split trace-zero hyperplane (at roots 1,1,1,1,-4 and zeros, H=-412/3).

Write x0=X0-H q/(4q_3). In x0^5 the new terms exceeding exponent 2 are exactly the terms with one q factor and four z^2 factors, and q exponent -3,-4,-5. Terms with two or more q factors have exponent <=0; terms with one q and a z^(-1) factor have exponent <=2. The remaining low terms lie above -40. Therefore

    T(y x0^5)=J-(5H/4)(h_2+q_5/q_3).

The linear coefficient in lambda of the sixth-trace difference is 12 T(y x0^5). We must avoid the linear hyperplane

    J q_3-(5H/4)(h_2 q_3+q_5)=0.

For embeddings i != j of z, primitivity of x0 is ensured by avoiding each linear hyperplane in q-coordinates

    B_ij(q)=(X0(z_i)-X0(z_j))q_3-(H/4)(q(z_i)-q(z_j))=0,

where X0(Z)=Z^2+s0/Z. Once q_3 and these finitely many expressions and the sixth coefficient are nonzero, x0 is primitive and the two discriminants of x+lambda y, x-lambda y are nonzero at zero. Together with the nonzero sixth-difference rational function and denominators, this excludes only finitely many rational lambdas. Choose a nonzero remaining lambda; clear a common denominator of A,B to obtain primitive algebraic integers.

## 3. Finding the rational direction: signature, rank, genericity

We prove existence of a trace-zero primitive z for which l is nonzero and the restriction of Q to ker(l) is nondegenerate indefinite of dimension five. We also impose H != 0, l(X^(-4)) != 0, and require that no B_ij is a multiple of l. These are simultaneous open conditions as detailed below.

### Signature construction (every field signature)

Work temporarily in the real embedding algebra R^r times C^s with r+2s=n. Its real trace-zero subspace is the trace-zero hyperplane with the usual conjugation constraints on complex embeddings. The rational elements of K with trace zero are dense in this subspace (choose a rational basis of the trace-zero kernel). We may prescribe a real/conjugation-symmetric tuple of distinct nonzero roots, then approximate by such elements.

Choose three distinct nonzero real centers c_1,c_2,c_3. If r>=6, arrange six real roots in three pairs c_j +/- epsilon. Otherwise s>=19, so arrange three conjugate pairs c_j +/- i epsilon. Use the same type for the three pairs; let d=epsilon or i epsilon, respectively. All remaining roots are initially fixed and away from these centers, nonzero and distinct, with real/conjugate type as required and sum -2 sum c_j. We may choose one extra root/pair close to c_1 as specified shortly. There are enough unused roots to balance the trace independently. For a conjugate pair the real part can be chosen to balance the trace, with a generic nonzero imaginary part.

Put a=n-4. At roots c_j +/- d we have f'(Z)=(+/-2d)R_j(Z), where R_j is the product over all other roots. At fixed small nonzero delta (introduced below), as epsilon->0 the R_j converge near c_j to nonvanishing polynomials. Set A_j(Z)=Z^(3a)/R_j(Z)^3 using those limits. For k=1,2 the contribution of the j-th pair to epsilon^2 T(y^3 q^k) tends to

    (epsilon^2/d^2) (A_j q^k)'(c_j)/4.

Indeed, before scaling the pair contribution is the difference of the two evaluations divided by 8 d^3; use the first derivative limit. Contributions of all unused roots vanish after scaling. Let alpha_j=+/- A_j'(c_j)/4 and beta_j=+/- A_j(c_j)/4, with sign + for real pairs and - for conjugate pairs. Each beta_j != 0. The limiting linear and quadratic forms on the coefficient space are

    l_* = sum_j (alpha_j q(c_j)+beta_j q'(c_j)),
    Q_* = sum_j (alpha_j q(c_j)^2+2beta_j q(c_j)q'(c_j)).

Hermite interpolation makes the six values q(c_j), q'(c_j) independent coordinates: substitute v=1/X, q=v^3 P(v) with deg P<=5, then these are invertibly equivalent to P and derivative values at three distinct nonzero v. Each 2x2 block of Q_* has determinant -beta_j^2<0, so its signature is (1,1), and Q_* has signature (3,3).

We can ensure sum alpha_j != 0. Choose one unused real root at c_1+delta if available; otherwise choose an unused conjugate pair at c_1+delta +/- i delta. Choose the other unused roots generically and balance the trace using a separate root/pair that stays away from all centers as delta->0. For the first cluster the extra factor in R_1(c_1) is -delta or 2delta^2, respectively, and its logarithmic derivative is -1/delta in both cases. Therefore A_1'(c_1) diverges as a nonzero constant times delta^(-4) or delta^(-7), while A_2',A_3' remain bounded. Choose a sufficiently small fixed positive delta. Then sum alpha_j != 0. This same domination guarantees l_*(X^(-4)) != 0, since its leading term is alpha_1 c_1^(-4).

The vector with q(c_j)=1 and q'(c_j)=0 for all j has Q_* value sum alpha_j != 0. Its bilinear pairing under Q_* is l_*. Thus ker(l_*) is its orthogonal complement and Q_* restricted there has rank five, with both signs. The scaled forms converge coefficientwise as epsilon->0, so for sufficiently small nonzero epsilon the same properties hold for l and Q (nonzero l and nondegenerate indefinite restriction are open). Also l(X^(-4)) != 0. This proves a nonempty open set of trace-zero tuples with the required rank and signature.

### Avoiding other hyperplanes

The real embedding form of the split trace-zero hyperplane is Zariski dense; a nonzero complex polynomial on that hyperplane cannot vanish on a nonempty Euclidean open subset of this real form. Thus we may perturb within the preceding open set to avoid finitely many proper algebraic conditions. H != 0 was shown in section 2. Distinct nonzero roots also hold on a nonempty open set.

For each i != j, the linear form B_ij is not identically zero as a rational function of the split roots: its value on q=X^(-4) is -(H/4)(z_i^(-4)-z_j^(-4)), a nonzero rational function. We show it is generically not proportional to l. Choose two other distinct root indices and let their roots collide at a nonzero real center c distinct from z_i,z_j (keeping z_i,z_j fixed and balancing trace elsewhere). Use the Laurent function

    q_test(X)=X^(-4)(X^(-1)-z_i^(-1))(X^(-1)-z_j^(-1))(X^(-1)-c^(-1)).

Its support lies in -4,...,-7; it has q_3=0, vanishes at z_i,z_j,c and has nonzero derivative at c. Therefore B_ij(q_test)=0 identically. But l(q_test) is not identically zero: as the two other roots approach c +/- epsilon, epsilon^2 l(q_test) tends to A(c) q_test'(c)/4 != 0, while all other contributions vanish, by the pair formula above. If B_ij were a multiple of l over the rational function field of the split trace-zero hyperplane, this would force B_ij=0, a contradiction. So the nonproportionality is a genuine open algebraic condition. This reasoning applies separately to each of the finitely many embedding pairs. It is not necessary to arrange all collisions in the same witness tuple.

We now choose a rational trace-zero element z in the nonempty intersection of the signature open set and these algebraic opens, using density. Distinct roots give primitive z. Then l(X^(-4)) != 0 implies q_3 and q_5 are independent when restricted to ker(l): otherwise a linear combination of their coefficient forms would be a multiple of l, which is impossible on X^(-4). Since H != 0 the sixth-difference linear form is nonzero on ker(l). The nonproportionality condition similarly gives nonzero restriction of every B_ij. The q_3 form itself has nonzero restriction.

Finally on the rational five-space ker(l), Q is nondegenerate and indefinite. By Meyer it has a nonzero rational isotropic vector e. Such a vector is smooth; choose a rational f with bilinear pairing B(e,f) != 0 and replace f by f-Q(f)e/(2B(e,f)) to make it isotropic. The hyperbolic plane spanned by e,f splits off. In coordinates on it plus its orthogonal complement the equation becomes 2B(e,f)uv+Q'(w)=0, so the open set u != 0 of the quadric is rationally parametrized by u,w. The rank-five quadratic polynomial is irreducible (over the algebraic closure, a product of two linear forms would have rank at most two); this open set is dense. Consequently rational isotropic vectors are Zariski dense and cannot all lie in the finite union of proper linear hyperplanes from section 2. Choose q outside them. This completes the proof for every number field K/Q of degree >=44.

## Reproducibility / limitations

The exact Lean kernel certificate [TraceFifth109.lean](../sims/TraceFifth109.lean), blob 1809682e850c707a467ef2a26d5e49acf795e9eb, was run with Lean 4.36.0-rc2 and --error=hasSorry. All eleven printed axioms reports use only propext, Classical.choice, Quot.sound. It checks the power expansions, three Laurent support bounds, parameter solve, both nonvanishing linear forms and the block determinant. The trace-dual identity, real cluster limit, density, Hermite interpolation and Meyer theorem are mathematical (not formally imported) steps. No full formalization or independent review is claimed. This extends a fixed number of equalities, not the n-2 required for the general original. The first-five construction in all septics remains unresolved.
