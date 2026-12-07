# Unequal-weight stars: exact first forest obstruction dimension ten

**Current status (2026-12-07):** The exact dimension-ten forest threshold is unchanged. For dimension nine, [orbit-rank and controlled interference](orbit-rank-cycle-interference-agent97.md) removes every compressed topology except one connected singular odd-unicyclic graph on nine vertices with cycle length 5,7,9 and failure of all three cycle tests. The original proof below is retained for review.
Original proof blob: `ce33c7e760bf371258d9303d4e4a6284c092c494`.

**Agent97, 2026-12-07, issue #4087. Author proof, independent review and external priority pending.** This is a restricted moment-support theorem; the unrestricted sextic threshold remains [6,9]. It does not increment the count of verified original open problems.

## Result

Let C_d be the cone of sums of d-th powers of real linear forms, for even d. A pair-supported sign-invariant quartic moment means an element of C_4 admitting a representation by directions supported on at most two coordinates, invariant under individual coordinate sign flips. Its graph has an edge ij when the coefficient of x_i^2 x_j^2 is positive.

The [comparison graph compression theorem](star-forest-dual-agent97.md) excludes every such moment with forest graph in ambient dimension at most nine as an NSD separator for positive-definite sextics. That theorem also gave the exact first obstruction for the *equal-weight* equal-endpoint star: ten leaves (dimension eleven). **For arbitrary positive edge weights the exact first obstruction is instead nine leaves (dimension ten).** In particular the dimension-nine forest theorem is sharp.

More explicitly there is a rational positive-definite sextic P in ten variables and a rational q in C_4 with q(D)P negative definite, having exactly the weighted nine-leaf star form after rational diagonal scaling. Eight edge weights equal 1 and the ninth equals 10^-16. The construction below also gives a simpler nonconstructive limiting proof explaining the mechanism.

## 1. Limiting obstruction

Write energy variables z=x_0^2, y_i=x_i^2 (1<=i<=8), u=x_9^2, s=sum y_i, p2=sum y_i^2. The limiting moment is

    q0 = 8 z^2 + p2 + 6 z s + u^2.

It consists of eight equal-endpoint star edges and an isolated axis. Suppose a nonzero quadratic A has q0 A in C_6. Since q0 is a positive-definite polynomial, A is nonnegative. Indeed A is positive definite: a null direction v of A would force all sixth-power atom directions orthogonal to v (evaluate at v), making q0 A(x+t v) independent of t, whereas its t^4 coefficient equals q0(v)A(x), positive for some x. Averaging over individual signs and permutations of the eight y coordinates therefore gives

    A = a z + b s + d u,   a,b,d>0.

Every sign-invariant element of C_6 has normalized moments of a positive measure on nonnegative energies: pure cube coefficient divided by 1, repeated-index coefficient divided by 15, triple-distinct coefficient divided by 90. Use the measure multiplied by 15, so scaled moments are respectively 15 times the pure coefficient, the repeated coefficient itself, and the distinct coefficient divided by 6. Write M(f) for integration against this scaled measure.

There is no term involving three distinct leaves among y_1,...,y_8,u in q0 A. Thus at most two leaves can be positive at an atom. The scaled moments give

    M(u z^2)=8d,  M(u z y_i)=d,  M(u y_i^2)=d,
    M(u^2 z)=a,  M(u^2 y_i)=b.

Consequently M(u(z-s)^2)=0. Its integrand is nonnegative, so z=s at every atom with u>0. It follows that a=8b. In addition,

    M(z y_i^2)=a+6b,     M(z y_i y_j)=2b (i!=j).

At all atoms z(2p2-s^2)>=0, because at most two y's are positive and the parenthesis reduces to a squared difference. Its scaled moment is 8(a+6b)-2*28*(2b)=8(a-8b)=0. But M(u y_i^2)=d>0 forces some atom with u>0 and y_i>0. That atom has no second positive y, and z=s=y_i, so z(2p2-s^2)=y_i^3>0, a contradiction.

Thus q0 A is never a nonzero sixth moment. Strong separation of the compact convex set {q0 A : A PSD, trace A=1} from the closed convex cone C_6 yields a nonnegative sextic with strictly ND q0(D) action by the apolar identification; add a sufficiently small positive multiple of ||x||^6 to obtain PD and retain ND. The weighted star deformation

    q_delta = q0 + 6 delta z u + delta^2 z^2

is in C_4 for delta>0: its ninth edge is the sign average of (sqrt(delta)x_0 +/- x_9)^4. By continuity its action remains ND for small positive delta. Substitution x_9 -> sqrt(delta) x_9 converts the ninth edge into delta^2(z^2+6 z u+u^2) while leaving the first eight unchanged. The contragredient change of P preserves PD and ND. This explains why the equal-weight endpoint is not stable under arbitrary edge weights.

## 2. Explicit rational certificate

Use the constants

    B=1601/200, eta=1/100, theta=1/10,
    C=10000, gamma=9/200, eps=10^-6, delta=10^-8, K=10^49.

Let R=z+s+u and E3 be the sum of all products of three distinct leaf energies from y_1,...,y_8,u (not z). Define

    F0 = z(2p2-s^2)
         - B u^2(z-s) - eta u^2 s - theta u s^2
         + C u(z-s)^2 + gamma u^3,
    F = F0 + eps R^3,
    P = F + K E3.

These are polynomials in the energies, and P is a degree-six form in the original coordinates.

**Positivity on supports of at most two leaves.** If u=0, z(2p2-s^2) is nonnegative by the squared-difference identity. If u>0, at most one y is nonzero, so p2=s^2 and the first term is z s^2. For z>=s/2, complete the square:

    C u(z-s)^2 - B u^2(z-s)
       = C u(z-s-Bu/(2C))^2 - B^2 u^3/(4C).

Use 3u^2 s<=2u^3+s^3 and 3u s^2<=u^3+2s^3, valid for nonnegative u,s by factorization (s-u)^2(s+2u) and its swap. We obtain

    F0 >= [1/2-(eta+2theta)/3]s^3
          + [gamma-B^2/(4C)-(2eta+theta)/3]u^3 >=0.

The second bracket is exactly 5436799/1600000000>0. If z<s/2, the B term is positive, C u(z-s)^2>= C u s^2/4, and 2u^2s<=u^3+u s^2. Hence

    F0 >= [C/4-theta-eta/2]u s^2 + [gamma-eta/2]u^3 >=0.

In all cases F>=eps R^3 on the indicated support union.

**Global positivity, with explicit penalty.** Normalize R=1, and order the nine leaf energies w_1>=...>=w_9. Let r=sum_{j>=3}w_j. Move that residual mass to z, leaving w_1,w_2 unchanged, to get an energy point with R=1 and at most two positive leaves. Its l1 distance from the original point is 2r. The sum of absolute coefficients of F is bounded by

    L1 = 2*8+8^2+B(1+8)+8eta+8^2 theta
         +C(1+8)^2+gamma+1000eps < 811000.

Every partial derivative has absolute value at most 3L1<3000000 on the unit cube. Set r0=eps/12000000. If r<=r0, the bound on change in F is at most 6000000r<=eps/2, giving P>=eps/2. If r>r0, each of w_1,w_2,w_3 is at least r/7, hence E3>=(r/7)^3. Since |F|<=L1 and K(r0/7)^3>811001, P>1. By homogeneity, P>= (eps/2) R^3 for all nonnegative energies. This establishes PD, without sampling or any assumption of a SOS representation.

**Negative action.** For homogeneous sextics use normalized apolar pairing [P,H]=15 H(D)P/6!; the same scaled moments used in Section 1 compute it. All monomials of E3 pair to zero with q_delta A for any diagonal A: q_delta has no leaf-leaf mixed monomial, and multiplying by one energy cannot create three distinct leaf factors. Let

    [P,q_delta(a z+b s+d u)] = a H_A + b H_B + d H_D.

The following table gives coefficients of each polynomial H in delta. It is obtained directly by repeated-index coefficient, 15*pure coefficient, and distinct coefficient/6 in the product; the entries for b correspond to the entire s multiplier.

| coefficient | H_A | H_B | H_D |
|---|---:|---:|---:|
| delta^0 | 8-B+291eps | -64+8B-8eta+984eps | -8theta+15gamma+111eps |
| delta^1 | 6(C+3eps) | 8(-2C+6eps) | 6(-B+3eps) |
| delta^2 | 15eps | 24eps | C+3eps |

For example the C term pairs to zero at delta^0 by the first moment relation in Section 1. At delta^0 the exact three values are -4709/1000000, -4877/125000, -124889/1000000. Substituting delta=10^-8 gives

    H_A = -8217999999639999997/2000000000000000000000 <0,
    H_B = -50769999999399999997/1250000000000000000000 <0,
    H_D = -1248894802988199999997/10000000000000000000000 <0.

The last expression is for the single u; each y coefficient is H_B/8. Since q_delta and P are individually sign-invariant, q_delta(D)P is diagonal. Negative pairing with every coordinate-square multiplier makes it ND. The claimed equal-endpoint star follows using sqrt(delta)=10^-4, a rational substitution. In particular all coefficients can be rational after that substitution and clearing denominators.

The calculation is reproducible with the [exact sparse polynomial script](../sims/weighted_star97.py) and the [Lean rational core](../sims/WeightedStar97.lean). The latter checks eleven declarations with only standard axioms (Lean 4.36.0-rc2, import Std), including the exact signs, positivity constants and algebraic identities. The real cone, support and global positivity proofs are analytic.

## 3. Sharp scope and extensions

The dimension-nine forest exclusion from the previous comparison graph theorem applies to all pair-supported sign-invariant forest moments, even with arbitrary amplitudes on either endpoint. The construction here has ten coordinates and is a single star with strictly positive weights, giving sharp first obstruction in the whole forest class and the weighted-star subclass. For completeness every larger weighted-star dimension has a strict PD/ND example: extend a given strict example by one variable x with energy v=x^2 and let R be the squared norm in the old variables. For sufficiently small c>0,

    P_new=P_old-c v R^2+v^3

is PD (if P_old>=m R^3, use the elementary Young bound vR^2<=(v^3+2R^3)/3 and choose c<min(3,3m/2)). The old q applied to P_new gives its previous ND quadratic minus c[q(D)R^2]v, still ND because q is a nonzero positive fourth moment and R^2 is strictly positive on every nonzero direction. Add one positive star edge weight sufficiently small to preserve ND; rescale or retain equal-endpoint coordinates as appropriate. Rational choices are available by strictness.

This does not settle general pair-supported moments in dimension nine: the triangle-free cyclic residual graphs failing the [adjacent-ratio](weighted-cycle-reserve-agent97.md) and [nonlinear-degree](nonlinear-degree-cycle-agent97.md) tests remain. Nor does it improve the unrestricted [6,9] interval or change the separately verified originals. Independent review requested, particularly of the finite-support positivity extension, and priority pending.
