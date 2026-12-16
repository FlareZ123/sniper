# Disproof of Masoumi's matrix Suranyi inequality

**Original source.** Erfan Masoumi, update dated 22 July 2026 to the answer on [MathOverflow 180293](https://mathoverflow.net/questions/180293/determinant-inequality-involving-hermitian-positive-definite-matrices), also published as [Math StackExchange answer 5091575](https://math.stackexchange.com/a/5091575) to question 860294. Conjecture 3 asks whether for all m >= 2 and Hermitian positive semidefinite N-by-N matrices A_i,

    (m-1) sum_i tr(A_i^m) + m Re tr(A_1 ... A_m)
       >= tr((sum_i A_i)(sum_i A_i^(m-1))).

The literal conjecture is false, already at m=7, N=2, with real matrices. This addresses the complete universal assertion, not only an auxiliary estimate. Conjecture 2 (three-matrix Schur inequalities) is a separate question.

## Exact small-integer witness

Let D=diag(43,38), P=[[25,20],[20,16]], Q=[[25,-20],[-20,16]], and take

    (A_1,...,A_7) = (D,D,D,D,D,P,Q).

D is positive definite and P=uu^T, Q=vv^T, where u=(5,4)^T and v=(5,-4)^T, so all seven are positive semidefinite. The order of the product is the order displayed. Direct exact calculation gives

    sum_i tr(A_i^7) = 2,320,679,516,257
    tr(A_1 ... A_7) = 21,667,035,483
    LHS             = 14,075,746,345,923
    RHS             = 14,076,082,541,319
    LHS - RHS       =       -336,195,396.

The deficit is strictly negative. The same strict inequality persists for positive definite matrices by adding a sufficiently small positive scalar multiple of the identity to P and Q, because the deficit is a polynomial in the entries. Thus the counterexample also refutes a positive-definite restriction.

For easy manual verification, P^j=41^(j-1)P and Q^j=41^(j-1)Q for j>=1. Their sum is diag(50,32); hence the RHS is

    (5*43+50)(5*43^6+50*41^5) + (5*38+32)(5*38^6+32*41^5).

The product trace is 9*(25*43^5-16*38^5).

## Stronger result: every m >= 7 admits a two-dimensional counterexample

Fix m>=7, t=m-2. For small real epsilon>0, set

    x = m/(4(m-1)),
    a=1+x*epsilon, b=1-x*epsilon,
    u=(1+epsilon)/2, v=(1-epsilon)/2,
    D=diag(a,b),
    P=[[u,sqrt(uv)],[sqrt(uv),v]],
    Q=[[u,-sqrt(uv)],[-sqrt(uv),v]].

Here P and Q are orthogonal rank-one projections individually (not necessarily mutually orthogonal), since each is an outer product of a unit vector. Use t copies of D, followed by P,Q. All are real PSD for epsilon sufficiently small. Put F equal to the proposed left minus right side. Since P^j=P and Q^j=Q for positive j, P+Q=diag(2u,2v), and tr(D^t P Q)=(u-v)(u a^t-v b^t), expansion of the two sides gives the exact polynomial

    F=t(a^m+b^m)+2(m-1)-4(u^2+v^2)
      -2t[u(a+a^(m-1))+v(b+b^(m-1))]
      +m(u-v)(u a^t-v b^t).

The constant and linear terms in epsilon vanish. For completeness, with a=1+x epsilon, b=1+y epsilon, u=(1+c epsilon)/2, v=(1-c epsilon)/2, its quadratic coefficient is

    (m-2)/2 * [ 2c^2 - cm(x-y) + 2(m-1)(x^2+y^2) ].

This follows from (1+z epsilon)^j = 1+j z epsilon+binom(j,2) z^2 epsilon^2+O(epsilon^3); the coefficient of a^m+b^m and the corresponding power terms is t(m-1)(x^2+y^2), the term -4(u^2+v^2) contributes -2c^2, the cross term contributes -2tm c(x-y)/2, and the final product contributes m c^2+mt c(x-y)/2. Substituting y=-x, c=1 and x=m/(4(m-1)) gives

    F=(m-2) [1 - m^2/(8(m-1))] epsilon^2 + O(epsilon^3).

For every integer m>=7, m^2-8(m-1)=(m-4)^2-8>=1, so the coefficient is strictly negative. As F is a polynomial, some sufficiently small positive epsilon gives F<0. D is positive definite at such epsilon. A further small positive shift of P,Q gives positive definite counterexamples for every m>=7, too.

Thus the universal conjecture fails even in dimension two, and fails separately at every arity m>=7. This argument makes no assertion about whether m=3,4,5,6 always satisfy the inequality; m=2 is equality by cyclicity of trace.

## Verification and novelty status

- Exact arithmetic reproduced by independent direct 2-by-2 matrix multiplication and by the closed scalar formula above.
- The accompanying Lean 4.36.0-rc2 file SuranyiCounter28.lean checks the integer trace products, deficit and principal minors by kernel reduction (no axioms for those three assertions); the arithmetic sign lemma for m>=7 uses only standard axioms. The universal Taylor argument is proved analytically here, not fully formalized in Lean.
- A scoped search on 2026-12-10 for the exact conjecture title, source question identifiers and matrix trace inequality found the original July 2026 proposal and no earlier disproof in the returned material. The full source page could not be opened directly by the browser tool, but indexed copies of the original answer expose the literal conjecture and update date. This is a preliminary source/literature check, not a cleared priority decision.
- Distinct nonauthor reviews and final source/novelty decision are pending. Do not count as internally verified yet.
