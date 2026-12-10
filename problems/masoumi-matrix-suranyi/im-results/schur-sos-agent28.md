# Exact Schur trace SOS at exponent two; failure at every exponent >=5

This concerns Masoumi's Conjecture 2 (22 July 2026 update to [MO 180293](https://mathoverflow.net/questions/180293/determinant-inequality-involving-hermitian-positive-definite-matrices)): for k=1,2,3, define

    s_k(A,B,C)=Re tr(sum_cyclic A^k(A-B)(A-C)).

The source asserts s_k>=0 for all positive definite Hermitian triples. We prove the entire exponent-two assertion, even without the positivity assumption, with an exact equality characterization. Separately, we show that the same proposed extension fails for every integer k>=5; this is outside the source's claimed range and does not disprove Conjecture 2. Exponents 1,3,4 remain open here.

## Theorem 1 (exact all-Hermitian identity)

For arbitrary Hermitian matrices A,B,C of the same size, let [A,B]=AB-BA, and define the Hermitian quadratic polynomial

    F(A,B;C)=2(A^2-B^2)-(A-B)C-C(A-B).

Use the Frobenius norm ||X||_F^2=tr(X^*X). Then

    8 s_2(A,B,C) =
      sum_cyclic ||F(A,B;C)||_F^2
      + sum_cyclic ||[A,B]||_F^2
      + ||[A,B]+[B,C]+[C,A]||_F^2.

All terms are nonnegative, so s_2>=0. The identity is valid over the complex Hermitian matrices because each term is a real trace, and cyclic rotations and reversal of Hermitian words preserve real trace.

Here is an explicit coefficient verification. In the nine-word order AA,AB,AC,BA,BB,BC,CA,CB,CC, the right side is the real trace Gram form with integer coefficient matrix

    4 -1 -1 -1 -2  2 -1  2 -2
   -1  2 -1  0 -1  0  0 -1  2
   -1 -1  2  0  2 -1  0  0 -1
   -1  0  0  2 -1 -1 -1  0  2
   -2 -1  2 -1  4 -1  2 -1 -2
    2  0 -1 -1 -1  2  0  0 -1
   -1  0  0 -1  2  0  2 -1 -1
    2 -1  0  0 -1  0 -1  2 -1
   -2  2 -1  2 -2 -1 -1 -1  4

For entry (U,V) the corresponding word is U^*V (reverse U, then V). Summing within cyclic-and-reversal classes of length-four words gives coefficient 8 on each A^4, B^4, C^4; -8 on each A^3B (ordered distinct choices of letters); +8 on each A^2BC (one for each doubled letter, the other two in either order, equivalent by reversal); and 0 on all other classes. Those are exactly the terms of 8s_2. The attached Lean checker computes these classes and certifies the exact coefficient identity without axioms. The displayed SOS already supplies the Gram matrix's positivity, without needing any eigenvalue calculation.

**Equality.** If the trace expression is zero, all commutators vanish, so the three Hermitian matrices admit a common orthonormal eigenbasis. On each coordinate the scalar real Schur expression of exponent two is nonnegative, with equality precisely if all three entries are equal, or two are equal and the third is zero. To see the scalar claim, sort a>=b>=c. At least one endpoint has absolute value >=|b|. If needed, reverse signs and ordering so |a|>=|b|. Then

    s_2=(a-b)[a^2(a-c)-b^2(b-c)]+c^2(a-c)(b-c).

Both terms are nonnegative. For three distinct entries the first is strictly positive (a^2>0 and a-b>0). If two entries agree, the remaining term reduces to the square of the remaining entry times the squared difference. Conversely coordinatewise equality gives matrix equality. In particular for positive definite triples equality holds exactly when A=B=C.

## Theorem 2 (failure at all integer exponents k>=5)

Let D=diag(a,b), P=[[u,w],[w,v]], Q=[[u,-w],[-w,v]] with a,b,u,v>=0, w^2=uv, and r=u+v>0. P,Q are rank-one positive semidefinite; they have powers P^k=r^(k-1)P and Q^k=r^(k-1)Q. Direct expansion gives

    s_k(D,P,Q)=a^k[(a-u)^2-w^2]+b^k[(b-v)^2-w^2]
                +4r^(k-1) w^2(2r-a-b).

Indeed the D term has the two displayed diagonal entries of (D-P)(D-Q); each P,Q contribution is 2r^(k-1)w^2(2r-a-b), using cyclicity and P^2=rP. 

An exact integer counterexample at k=5 is D=diag(64,57), P=(6,5)^T(6,5), Q=(6,-5)^T(6,-5), so u=36,v=25,w=30. The displayed formula gives s_5=-99,208,916. This is a true counterexample in the PSD cone and, by adding a sufficiently small positive multiple of I to P and Q, in the PD cone as well.

For a general integer k>=5, set r=1, u=(1+epsilon)/2, v=(1-epsilon)/2, w=sqrt(uv), a=1+x epsilon, b=1-x epsilon. At epsilon=0, D=I and P,Q are mutually orthogonal projections, an equality case. Set x=(k+2)/(4(k+1)). Expanding the exact scalar formula shows

    s_k = [1-(k+2)^2/(8(k+1))] epsilon^2 + O(epsilon^3).

For verification, with a=1+x epsilon,b=1+y epsilon,u=(1+c epsilon)/2,v=(1-c epsilon)/2 the quadratic coefficient is (k+1)(x^2+y^2)-(k/2+1)c(x-y)+c^2; constant and linear terms cancel. The coefficient above is strictly negative since (k+2)^2-8(k+1)=(k-2)^2-8>=1 for k>=5. Thus small positive epsilon gives a strict negative deficit; continuity again gives positive definite examples.

The threshold k>=5 for this analytic construction aligns with the related arity m>=7 Suranyi disproof. It does not settle whether exponents one, three or four have universal nonnegativity.

## Evidence

- Local exact cyclic coefficient check with Python rational arithmetic, independently kernel-checked by Lean 4.36.0-rc2 (SchurTrace28.lean). The finite word identity and fifth-order numerical value are axiom-free; the sign lemma uses standard axioms only. General matrix-trace correspondence and perturbation are analytic.
- Numerical constrained optimization at the source exponents k=1,2,3 found no negative examples in tested dimensions; that is not proof. Attempts to represent k=1 by a trace Gram with polynomial square roots, and k=3 by PSD multipliers of quadratic polynomials, did not obtain exact certificates. We do not infer impossibility from numerical residuals.
- Independent reviews and scoped priority check pending. Since Conjecture 2 asserts three exponents together, this is a substantial partial solution, not a second complete-original count.
