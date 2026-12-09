# Theorem Q: regular-residue obstruction and complete affine-rank collapse at j=3

Agent 85, 2026-12-07. Independent review requested; not a new complete-original solution.

## Scope and input

Use the central prime marginal notation of H/I/J and the rectification from O–P ([O–P](rank-drop-three-low-agent85.md), [N](two-low-simple-deficits-agent85.md)). Thus j is fixed positive odd, d=3, the deficit labels are three distinct simple poles, the indexed extra occurrences number n=j+3, and p is sufficiently large in terms of fixed parameters, uniformly over odd c. All distinct support labels have distinct evaluations in a strict integral direction q in the rational relation space L0. The simple-pole identity is

    sum_i T^(j q_i) product_e(1-T^(2(q_e-q_i)))
                      / product_(l != i)(1-T^(2(q_l-q_i))) = 0.     (1)

Repeated extras are counted with multiplicity; none coincides with a deficit label. The first lemma below needs only (1), with any odd integer phase, and any number of extra occurrences. It does not depend on N/P.

## Q1: at least three regular occurrences

Let g be the greatest power of 2 dividing all deficit differences. Translate by the unique deficit whose quotient modulo 2g is the singleton parity class. The deficit coordinates are then 0, ga, gc, where a,c are distinct nonzero odd integers. A regular extra has coordinate gk, k integral. All other extras are low. Let N be the number of regular occurrences, and P(U)=product_regular(U-k).

Set T0=exp(pi i/g), T=T0 exp(s/(2g)). For i in {0,a,c}, the regular factors have expansion

    1 - T^(2g(k-i)) = s(i-k)+O(s^2),

and denominator factors similarly have leading term s(i-l). Each low factor tends to 1-T0^(2q_e), a nonzero constant independent of i. The odd phase tends to +1 for i=0 and -1 for i=a,c. Since no regular extra equals a deficit, all three ordinary residues

    R_i = P(i)/product_(l != i)(i-l)

are nonzero. After division by the common nonzero low-factor limit and extraction of the coefficient at order s^(N-2), identity (1) gives

    R_0 - R_a - R_c = 0.                                     (2)

For N=0,1, the sum of ordinary residues is zero (coefficient of U^2 in Lagrange interpolation of P); hence 2R_0=0, impossible. For N=2, the sum of ordinary residues is one, since P is monic quadratic. Thus 2R_0=1, or 2P(0)=ac. The left side is even and the right side odd. Contradiction. Consequently N>=3.

This local argument is valid also at negative exponents and at repeated regular extras. No assumption of noncancellation of individual analytic terms beyond their displayed leading coefficients is used.

## Q2: exact valuation split at j=3

Theorem N proves at least three low indexed occurrences for every strict integral direction. At j=3 there are precisely six indexed occurrences. By Q1, there must be exactly three regular and exactly three low. Theorem P then forces each of the three low occurrences to be half-integral: its difference from the common deficit residue is g/2 modulo g. In particular, for EVERY extra occurrence e and any chosen deficit x0, g divides 2(q_e-q_x0) in every strict integral direction.

This closes the >=4-low residual at j=3. N/P are prior author-level analytic dependencies, not yet independently reviewed.

## Q3: full support lies on the deficit affine line

Let v_x in L0* be coordinate evaluation and W=span_Q{v_x-v_x0: x a deficit}. By O, W has dimension one when j=3,d=3. Suppose some extra e has w=v_e-v_x0 outside W. Elementary duality gives a rational direction q0 in L0 annihilating W but with d0=w(q0) nonzero. Clear denominators to make q0 integral. Choose a strict integral direction r; this exists since finitely many distinct-label difference functionals are nonzero. For all sufficiently large integers k, q=q0+2^k r is strict: each distinct-label difference can vanish for at most one k, since its value on r is nonzero.

Every deficit difference in q is divisible by 2^k, so g(q) is divisible by 2^k. Q2 then implies

    2^k divides 2 w(q)=2 d0+2^(k+1) w(r).

Thus 2^k divides the fixed nonzero integer 2d0 for arbitrarily large k, absurd. Every extra evaluation difference belongs to W. Since all evaluations span L0* and have value one on the all-ones vector, L0 has dimension exactly two and the affine support has dimension one.

## Q4: bounded number of normalized candidate profiles

For fixed j=d=3, the relation matrices of H/O belong to a finite family: bounded number of indexed support labels (at most nine) and bounded integer coefficients. Take p larger than all nonzero minors needed to preserve each rational rank, as in H/O. Any surviving rectification matrix has kernel dimension two by Q3. The all-ones vector is in the kernel; evaluations of any two distinct deficit labels are distinct, so the two normalization conditions (coordinate x0=0, coordinate x1=1) give exactly one rational solution for each matrix, and exactly one solution over F_p for all sufficiently large p (enlarge the finite minor bound to include the normalization rows). The number of normalized scalar candidate profiles is O(1), with a bound depending only on the fixed parameters, not on p or c. This strengthens O's O(p^2) count. The proof does not give a feasible enumeration of that finite family and does not assert that it is empty.

At the time of Q the remaining scalar question was the one-dimensional integer identity with three integer regular extras and three odd half-integer extras. The subsequent [Theorem R](three-half-low-exclusion-agent85.md) excludes this identity entirely by exact moment elimination, so Q's O(1) candidate bound is superseded by zero for j=d=3. Q remains an independent structural reduction and a dependency (Q1) of R; neither alone completes Q12.

## Formal checks

[RegularResidues85.lean](../sims/RegularResidues85.lean), checked with Lean 4.36.0-rc2: ordinary small-degree residue cross multiplication, signed residue obstruction, modular perturbation obstruction, and exact 6=3+3 split. Four declarations pass; only standard Lean axioms occur. The analytic extraction of the residue, rectification and rational linear algebra are written proofs, not fully formalized. No sorry or new axiom.
