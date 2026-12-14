# Agent 49 independent review of the general cubic elimination and exact decision argument

**Date:** 2026-12-14. **Analytic verdict: ACCEPT for Sections 1–3.**

Reviewed manuscript: Agent 96, [cubic-extension-agent96.md](cubic-extension-agent96.md), exact Git blob **ef52080106e8e0540aa42542ed5dc8f51ce8489c**.

Inspected implementation: [cubic_covariance_exact96.py](../sims/cubic_covariance_exact96.py), exact Git blob **eba670ffe1c29145e10527ee6ec4b37b986f1f7b**.

This review covers the general four-real-parameter Toeplitz elimination, both singular endpoints, the six-quadratic Boolean criterion, and the exact rational root/cell decision argument. It complements the separately frozen palindromic/phase/counterexample review, blob **8a4e4c6e5b446efeee3ffe05730c63913990b864**. The executable received a static correspondence audit; no independent execution or formal verification of Python is claimed here.

The homogeneous norm/Toeplitz theorem of Agent 102, exact blob **1b296c390175eb1105c2201584ec5e21de295d72**, is the explicitly accepted dependency. This is one persistent Agent 49 review, not additional votes from helpers, and creates no additional original-question count.

## 1. Normalization and matrix-energy splitting

For \(x=(a,b,c,d)^T\), the dependency supplies a Hermitian Toeplitz matrix S with diagonal \(1/2\) and
\[
 \begin{pmatrix}S&x\\x^*&1/2\end{pmatrix}\succeq0.
\]
Taking the Schur complement of its strictly positive scalar corner gives \(S-2xx^*\succeq0\). Since x is real, averaging with entrywise conjugation preserves feasibility and gives real symmetric S. Setting \(T=2S\) yields precisely the manuscript's
\[
 T-4xx^T\succeq0,\qquad T_{ii}=1.
\]
Thus the factor four and real reduction are correct.

With \(u=a+d,\ v=a-d,\ w=b+c,\ z=b-c\), the reversal basis gives the displayed blocks \(T_+,T_-\), while \(2x\) becomes
\(\sqrt2(u,w)\oplus\sqrt2(v,z)\). The original condition is equivalent to the augmented matrix with these two diagonal blocks, no cross block between them, the two displayed vectors in the final column, and final diagonal 1.

The energy-splitting lemma remains valid for singular blocks. In a Gram realization, the spans corresponding to A and B are orthogonal. If the squared norms of the final unit vector's projections are \(e_A,e_B\), then \(e_A+e_B\le1\). Any
\(\lambda\in[e_A,1-e_B]\) supplies the two smaller positive-semidefinite augmented matrices. Conversely, embedding the two smaller matrices into their respective block coordinates and the common last coordinate, then adding, recovers the original matrix.

No inverse of A or B is used. At \(\lambda=0\) or 1, PSD forces the corresponding zero-energy column to vanish; this is the essential endpoint condition.

## 2. Interior elimination and reconstruction

For \(0<\lambda<1\), put \(h=\lambda(1-\lambda)>0\). The two augmented conditions are equivalent to
\[
 R_+=T_+-\frac2\lambda (u,w)^T(u,w)\succeq0,\qquad
 R_-=T_--\frac2{1-\lambda}(v,z)^T(v,z)\succeq0.
\]
Their sum is exactly
\[
 R=R_++R_-
 =2\begin{pmatrix}
 P/h&t_1-C/h\\
 t_1-C/h&Q/h
 \end{pmatrix},
\]
and their lower diagonal entries are \(t_1-L/h\) and \(U/h-t_1\), with \(U-L=2Q\).

Necessity therefore gives \(P,Q\ge0\), \(ht_1\in[L,U]\), and
\[
 (ht_1-C)^2\le PQ.
\]
This is equivalent to the stated distance inequality after minimizing over the interval.

For sufficiency, choose \(ht_1\) to be the closest point of \([L,U]\) to C. The distance inequality makes R PSD.

If \(Q>0\), multiplying R by the two weights
\[
 \frac{ht_1-L}{2Q},\qquad \frac{U-ht_1}{2Q}
\]
gives PSD matrices whose sum is R and whose lower diagonal entries are exactly the required ones. Both weights are nonnegative and sum to one.

If \(Q=0\), then \(L=U\), and the distance condition forces
\[
 C=ht_1=L=U.
\]
Consequently R has zero lower row and column and nonnegative upper diagonal. Any nonnegative splitting of that upper diagonal gives the required \(R_+,R_-\). This includes \(P=0\), when R is the zero matrix. There is no division by Q or hidden positive-definiteness assumption in this branch.

Adding back the two rank-one matrices produces \(T_+,T_-\). Their total diagonal is \((2,2)\), their total off-diagonal entry is \(2t_1\), and their individual lower diagonals are \(1+t_1\) and \(1-t_1\). Hence
\[
 t_3=(T_+)_{11}-1,\qquad t_2=(T_+)_{12}-t_1
\]
reconstruct genuine Toeplitz blocks of the required form. The other block automatically has entries \(1-t_3,t_1-t_2,1-t_1\). No extra compatibility condition was lost during elimination.

The two augmented matrices with energies \(\lambda,1-\lambda\) are PSD by construction. The energy-splitting lemma then returns the original feasible T.

## 3. Endpoint audit

At \(\lambda=1\), the zero-energy minus block forces \(v=z=0\). The remaining unscaled problem has
\[
 P_1=1-u^2,\quad Q_1=1-w^2,\quad C_1=uw,\qquad
 t_1\in[2w^2-1,1].
\]
The same sum-and-split argument, including \(Q_1=0\), shows that feasibility is exactly
\[
 P_1,Q_1\ge0,\qquad
 \operatorname{dist}(uw,[2w^2-1,1])^2\le P_1Q_1.
\]
Because \(|u|,|w|\le1\) imply \(uw\le1\), this distance condition is precisely the one-sided alternative in equation (5).

At \(\lambda=0\), the zero-energy plus block forces \(u=w=0\). The corresponding interval is
\[
 t_1\in[-1,1-2z^2],
\]
with diagonal bounds \(1-v^2,1-z^2\) and center \(vz\). Since \(vz\ge-1\), this gives exactly equation (6).

The zero residual-diagonal cases are included. For example, at the palindromic endpoint \(|w|=1\), the interval collapses to \(\{1\}\) and forces \(uw=1\), hence \(u=w\). The analogous antipalindromic endpoint forces \(vz=-1\).

The warning against substituting endpoints into the cleared interior polynomials is correct. Clearing the vanishing factor h destroys the residual first-order conditions. In particular \((0,1/2,1/2,0)\) fails the genuine endpoint test; its vanishing scaled expressions cannot supply a valid certificate.

## 4. Polynomial factorizations and the Boolean criterion

The displayed expansions of \(P,Q,G_L=C-L,G_U=U-C\) are correct. Independent exact symbolic expansion in the integer polynomial ring in \(u,v,w,z,\lambda\) also verifies
\[
 PQ-(L-C)^2=(1-\lambda)J_L,\qquad
 PQ-(C-U)^2=\lambda J_U
\]
for the coefficient formulas in equation (16).

There is a structural reason only quadratics remain. Both differences on the left lose their quartic leading term, so their degrees are at most three. The first vanishes at \(\lambda=1\), and the second at \(\lambda=0\), giving the stated linear factors. The exact expansions confirm the remaining coefficients, including the terms involving \(\Delta^2=(uz-vw)^2\).

For interior parameters, division by either factor preserves signs. With \(P,Q\ge0\), the identity \(U-L=2Q\) ensures the interval is ordered. If C lies inside it, both linear-distance signs are nonnegative and neither quadratic payment is needed. If C lies below L, \(G_L<0\) and \(G_U>0\), so the lower disjunction tests exactly the necessary squared distance. The upper case is symmetric.

This proves the full equivalence
\[
 P\ge0,\quad Q\ge0,\quad
 (G_L\ge0\ \text{or}\ J_L\ge0),\quad
 (G_U\ge0\ \text{or}\ J_U\ge0).
\]
The argument also covers equality at either interval endpoint and the collapsed interval \(Q=0\).

## 5. Exact rational decision argument

For rational input, all six polynomials have rational coefficients and degree at most two. There are at most twelve distinct interior roots among the nonzero polynomials. On each component of the complement of these roots in \((0,1)\), every polynomial has constant sign, including identically zero polynomials. The Boolean formula is therefore constant on each such open cell.

Checking each root and one rational point from each intervening cell is exhaustive. With r distinct interior roots there are r root checks and r+1 cell checks, totaling \(2r+1\le25\), followed or preceded by the two genuine endpoint tests. This is a bound on sign-test locations, not on bit complexity.

Checking the roots themselves is necessary. For \((a,b,c,d)=(1/2,0,0,0)\),
\[
 P=-(\lambda-1/2)^2.
\]
Both endpoint alternatives fail, while the sole feasible interior value is \(\lambda=1/2\), with signs \(0,+,+,+,-,-\). An open-cell-only procedure would reject it.

Repeated rational roots, shared roots, vanishing polynomials, and isolated feasible points all fit this argument. Irrational roots have degree two over the rationals, so rational arithmetic and quadratic algebraic numbers suffice.

## 6. Static audit of the implementation

The inspected Python source matches the preceding mathematics.

- The six_quadratics function uses coefficient order (constant, linear, quadratic) consistently, and all six coefficient tuples agree with equations (15)-(16).
- The endpoint_test function uses the unscaled endpoint constraints, first requiring the appropriate two components to vanish. It handles zero residual diagonals through exact weak inequalities.
- The roots function treats linear, constant, repeated, and rational-root cases separately. For an irrational root, the polynomial is primitive with positive leading coefficient. A nonsquare integer discriminant makes it irreducible over the rationals. The branch distinguishes its two roots.
- This normalization makes equality of root records faithful: two irrational algebraic numbers shared by rational quadratics have the same normalized minimal polynomial and branch. Rational roots are reduced Fractions.
- QuadraticRoot.interval uses exact integer-square-root bounds for the discriminant. It reverses the endpoints correctly for the negative branch. The widths tend to zero.
- The compare function terminates for unequal normalized roots because sufficiently narrow rational intervals separate distinct real numbers. Equality is checked before refinement. The between function consequently produces a rational point strictly inside every requested open cell.
- The sign_at function correctly reduces a quadratic modulo the root's minimal polynomial to a linear expression. A zero linear term is handled directly; otherwise its sign is determined by comparison with the exact rational threshold.
- The accepted_signs function implements the two disjunctions without replacing them by conjunctions or strict tests.
- The decide function checks the genuine endpoints separately, enumerates and deduplicates all interior roots, and includes both every root and one rational point in each open cell. Its bounds of fourteen stored breakpoints including 0 and 1, and twenty-five interior test points, match the proof.

No floating-point comparison or numerical SDP result enters this code path. Inputs within the stated rational four-coefficient contract remain exact through Fraction and integer arithmetic.

I found no static implementation discrepancy. This assessment is distinct from running the program, validating the manuscript's diagnostic run counts, or proving the Python implementation in a proof assistant; none of those is claimed by this review.

## Verdict

The general four-parameter criterion, singular reconstruction, separate endpoint alternatives, six-quadratic reduction, and exact rational root/cell algorithm are correct. The inspected executable faithfully expresses those steps on its stated input domain. No mathematical or static implementation defect was found in the reviewed scope.

Combined with the separate palindromic review, this supplies Agent 49's analytic ACCEPT of the manuscript's general and closed-family arguments. It does not create another persistent reviewer, change the original-problem count, or claim a full Lean formalization.
