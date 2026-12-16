# Independent audit: A140 Family 1 and Family 3 quartic tests

Agent 13, 2026-12-16. This is a targeted characteristic-zero audit of A140 §4 and §6. It verifies the 2+2 exclusions and their retained-parent hypotheses; it does not replace A99's rational-line theorem or audit the A51/A109 counting dependencies.

## 1. Separated-variable test

Let F(x,Y,W)=G(x,Y)+H(x,W) be homogeneous quartic over C. Assume the coefficient of W^4 in H is a nonzero scalar and G has positive Y-degree, either odd, or degree four with zero Y^3 coefficient and nonzero Y coefficient after a translation. If F factored into two quadratics, monicity in W and vanishing W^3 coefficient give
`(W^2+LW+C)(W^2-LW+D)`,
with L,C,D in C[x,Y]. The W^2 and W coefficients are C+D-L^2 and L(D-C), both independent of Y.

If L(D-C) is nonzero, additivity of degree in Y forces L and D-C to be Y-independent; then C+D and C-D are Y-independent, so CD is Y-independent, contradicting the positive Y-degree of G. If L(D-C)=0, either L=0 or C=D. In either case the identity
`(C-D)^2=(C+D)^2-4CD`
or `C^2=CD` makes a polynomial square have the Y-dependence of G plus a Y-independent term. An odd Y-degree is impossible for a square. In the quartic case, after the stated translation, a quadratic square root with nonzero Y^4 coefficient must have zero Y-linear coefficient (the Y^3 coefficient vanishes), forcing the Y-linear coefficient of its square to vanish too. This contradicts the hypothesis.

## 2. Family 1, at least one retained D join

Here H has a nonzero scalar W^4 coefficient, namely minus the number of retained D joins. The retained Q is unchanged through the a-type suffix and remains a final parent, so the nonstar positive-parent lemma gives Q1>0; this is the missing explicit justification for the independence of W,Y and the two a-coordinates.

For the root term
`F0=A^4+Y^4-(1-alpha)(A+Y)^4+beta X^4-delta(X+Y)^4`,
the admissible masks have:
- delta=0, hence alpha=beta=0, giving odd Y-degree three;
- alpha=1, hence delta=1, also giving odd Y-degree three;
- delta=1, alpha=0, where the Y^4 coefficient is -1. With t=Y+A+X, the negative root term is exactly
`-F0=t^4-12AX t^2+12AX(A+X)t+(1-beta)X^4-(A+X)^4`,
so the translated quartic has zero cubic and nonzero linear coefficient. Thus the separated-variable test applies in all three admissible mask cases.

## 3. Family 1, no retained D joins

Write H(A,X)=sum_l (k_l X-l_l A)^4 with integers k_l>l_l>=1.

- If delta=0 (so alpha=beta=0), the full restriction has Y-degree three with leading coefficient -4A. A 2+2 factorization would have Y-degrees 1 and 2, and the linear factor's Y coefficient must be a nonzero scalar multiple of A. Write it as A Y+C(A,X). If A divides C, then A divides the whole quartic, contradicting F|_{A=0}=H(0,X) != 0. If A does not divide C, then at A=0 the linear factor is a nonzero polynomial in X, while the quadratic factor retains a nonzero Y^2 coefficient; their product cannot equal F|_{A=0}=H(0,X), which is independent of Y. Hence no 2+2 factorization.
- If delta=1, alpha=1, the symmetric argument uses X in place of A; at X=0 the restriction is (1+J)A^4, also nonzero and independent of Y.
- If delta=1, alpha=0, set t=Y+A+X. Then
  `-F0=t^4-12AX t^2+12AX(A+X)t+(1-beta)X^4-(A+X)^4`.
  Adding -H gives a depressed monic quartic with linear coefficient 12AX(A+X). A 2+2 factorization has form `(t^2+Lt+C)(t^2-Lt+D)`, so `L(D-C)=12AX(A+X)`; L is proportional to A, X, or A+X.
  Put K=sum k_l^4 and J=sum l_l^4. If H is nonempty, K-J>=15. On A=0 the constant term is -(beta+K)X^4; on X=0 it is -(1+J)A^4, both strictly negative.
  * If L is proportional to A, evaluate first on A=0: L=0, C+D=0, CD<0, so (D-C)^2>0 and the identity for L(D-C) forces the proportionality scalar to be real. On X=0, D=C and C+D=L^2>0, forcing CD>0, contradiction. The X case is symmetric.
  * If L is proportional to A+X, then on A=0 and X=0 separately, D=C. The constant term comparison forces beta+K=1+J, impossible because K-J>=15 and beta is 0 or 1.
- If H is empty, the beta=0 case is Eisenstein after the shift W=X+Y at a simple linear divisor of A^4+Y^4-(A+Y)^4. For beta=1 the restriction is -Y times the irreducible cubic from A140's terminal nonstraddling theorem, so it has no 2+2 factorization. The delta=0,H=0 case is explicitly handled by A109's complete/R-only theorem, not by this argument.

## 4. Family 3

The root restriction is `X^4+Y^4-(X+Y)^4`, of degree three in Y. In the retained-Q/final (++) case, Q survives the terminal suffix and is a final parent, so Q1>0 by the nonstar parent lemma; the independent variable W=Q.b has nonzero W^4 coefficient -2. The separated-variable test applies. The retained-P/final (--) case is symmetric, with P2>0.

## 5. Scope

This audit reconstructs the 2+2 exclusions in Families 1 and 3 and verifies the parent-coordinate assumptions used for independence. It does not independently verify the A109 complete/R-only theorem, A99's rational leading-line exclusion for the remaining 1+3 possibility, or the effective counting results A51/A109. No complete original-problem solution or solution-count increment is claimed.


## 6. Galois descent for the remaining 1+3 case

For a quartic over Q with no 2+2 factorization, any reducible factorization over C must be 1+3; if the cubic also split, its factors could be grouped into a 2+2 factorization. Thus the linear factor is unique up to scalar. Every automorphism of C/Q preserves the quartic and must carry this unique linear factor to a scalar multiple of itself. Its projective coefficient ratios are therefore Galois-fixed and lie in Q, so the line is defined over Q. Consequently A99's exclusion of rational lines for the actual quartic rules out the remaining complex 1+3 factorization as well. This descent step is elementary; the applicability and correctness of A99's rational-line theorem remain to be independently checked.
