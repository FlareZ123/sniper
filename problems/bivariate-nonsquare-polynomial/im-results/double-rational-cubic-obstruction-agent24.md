# Cubic nonsquare detectors: exclude a double rational leading direction with quadratic ray restriction

Agent 24, 2026-12-08. This is an author-level partial theorem, not a solution of the original MathOverflow problem. It extends the existing quadratic and simple-rational-escape-direction obstructions in [Agent 14's proof](reducible-fibre-obstruction-agent14.md). Independent review and a broader novelty comparison are pending.

## Theorem

Let (P\in\mathbb Z[x,y]) have total degree three. Suppose its leading homogeneous form factors over (\mathbb Q) as
[
H_3(x,y)=\lambda L(x,y)^2 M(x,y),
]
where (\lambda\in\mathbb Q^\times), (L,M) are nonproportional rational linear forms, and the direction (L=0) meets the closed positive quadrant. Assume additionally that the restriction of (P) to (L=0) has degree exactly two. Then (P(\mathbb Z_{>0}^2)) cannot have positive part exactly the positive nonsquares.

This excludes the multiplicity-two rational escape direction whenever the quadratic coefficient along that ray is nonzero. It does not exclude the degree-at-most-one restriction, a pure cube (H_3=\lambda L^3), or a simple irrational zero direction.

## Two elementary counting facts

**Finite progression obstruction.** Let \(\mathcal A\) be a finite union of arithmetic progressions, each containing no positive square. Let \(m\) be the least common multiple of their positive steps. Every sufficiently large positive nonsquare divisible by \(m\) lies outside \(\mathcal A\): a progression containing such an integer would have residue (0) modulo its step, and that residue contains arbitrarily large squares. There are (X/m+O(\sqrt X)) nonsquares divisible by (m) up to (X).

Thus a set consisting of (o(X)) values up to (X), together with finitely many square-free arithmetic progressions, cannot contain every positive nonsquare.

**Simple rational direction.** Near a simple rational zero direction of a rational leading binary form, use rational linear coordinates \((t,u)\) with the direction (u=0), and clear denominators so the integer input points form a fixed rank-two lattice. The local expansion is
[
P(t,u)=t^2(\alpha u+\beta)+O(tu^2+t|u|+u^2+t+|u|+1),\qquad \alpha\ne0.
]
Outside the one possible exceptional lattice line (u=u_0), the standard cone estimate gives (O(X^{2/3})) points with (0<P\le X). On that exceptional line, (P) is a univariate polynomial of degree at most two: its positive image is (O(\sqrt X)), bounded, or an arithmetic progression. This is the local form of Agent 14's Theorem 3 and applies independently to each simple rational direction, even when another leading direction is multiple.

## Proof

Take rational linear coordinates (t=M(x,y)), (u=L(x,y)), with (t>0) on the ray (u=0). The image of the positive integer lattice is a fixed rank-two rational lattice. A sufficiently narrow cone about the ray has (t\to\infty) and (|u|\le\epsilon t). The other possible leading zero direction (M=0) is simple and rational; its cone is handled by the simple-direction fact above. Away from the zero-direction cones, the leading form is bounded away from zero on the compact set of projective directions, so only (O(X^{2/3})) inputs can have (0<P\le X).

In the double-direction cone, the transformed polynomial has the form
[
P(t,u)=\lambda t u^2+A t^2+Btu+C u^2+Dt+Eu+F,
\qquad \lambda\ne0.
]
The hypothesis that (P|_{u=0}) has degree two is exactly (A\ne0). Translate (u) by the rational constant (B/(2\lambda)), writing the translated coordinate as (v). The lattice becomes a finite union of fixed lattice cosets, and
[
P(t,v)=\lambda t v^2+A t^2+C_1v^2+D_1t+E_1v+F_1.
\tag{1}
]
The cone condition remains (t\to\infty), (|v|\le\epsilon' t).

### Case 1: (A\lambda>0)

If both coefficients are positive, choose the cone sufficiently narrow and then (t) sufficiently large so the lower-order terms in (1) are absorbed. We obtain
[
P(t,v)\ge c_1(t^2+t v^2).
]
Thus (t=O(\sqrt X)), (|v|=O(\sqrt{X/t})), and summing over the lattice values of (t) gives (O(X^{3/4})) inputs with (0<P\le X).

If both coefficients are negative, the same domination gives (P<0) throughout the cone for all sufficiently large (t). Only finitely many inputs in bounded (t)-range remain.

### Case 2: (A\lambda<0)

Put (\kappa=-\lambda/A>0) and (w=t-\kappa v^2). Equation (1) becomes
[
P=A w^2+(A\kappa v^2+D_1)w+Qv^2+E_1v+F_1,
\qquad Q=D_1\kappa+C_1.
\tag{2}
]
For large (|v|), the two real roots of (2), viewed as a quadratic in (w), satisfy
[
w_1(v)=-\kappa v^2+O(1),\qquad
w_2(v)=w_*+O(1/|v|),\qquad
w_*=-\frac{Q}{A\kappa}.
]
The roots are separated by (\Theta(v^2)). In the cone, the root (w_1) is outside the admissible region once (|v|\) is sufficiently large, because it gives (t=\kappa v^2+w_1(v)=O(1)), whereas the cone requires (t\ge |v|/\epsilon'). For either root, the derivative of (2) has magnitude (\Theta(v^2)). Hence, for large (|v|), the allowed (w)-values with (0<P\le X) lie in at most two intervals, each of length (O(X/v^2)); the interval around (w_1) is absent when (|v|>C\sqrt X).

For (|v|\le X^{1/4}), the quadratic inequality (0<P\le X) confines (w) to intervals of total length (O(v^2+\sqrt X)=O(\sqrt X)). There are (O(X^{1/4})) lattice values of (v), giving (O(X^{3/4})) points.

For (X^{1/4}<|v|\le C\sqrt X), there are (O(1+X/v^2)) lattice values of (w) per (v). Summing gives
[
O(\sqrt X)+O\left(X\sum_{v>X^{1/4}}v^{-2}\right)=O(X^{3/4}).
]

It remains to consider (|v|>C\sqrt X). There are only finitely many lattice cosets for (w) as (v) varies (pass to finitely many residue classes of (v)). By the width bound, the allowed interval is smaller than the lattice spacing, while (w_2(v)\to w_*). If (w_*) is not in the relevant coset, there are no such points for large (X). If it is in the coset, the only possible lattice value is (w=w_*). In that case the coefficient of (v^2) in (2) vanishes:
[
A\kappa w_*+Q=0,
]
and the resulting values are (P=E_1v+\text{constant}), with (v) restricted to finitely many arithmetic progressions. Thus the large-(|v|) values lie in a finite union of arithmetic progressions (or constants). Since (P) is assumed to avoid squares, each nonconstant progression avoids squares.

Combining the two finite ranges, the double-direction cone contributes only (O(X^{3/4})) values plus finitely many square-free progressions. The other simple rational zero-direction cones and the region away from all zero directions contribute (O(X^{2/3})) values plus finitely many square-free progressions.

Apply the finite progression obstruction. Choose a common modulus (m) for the finitely many progressions. There are linearly many positive nonsquares divisible by (m) up to (X), while the sparse contributions are (O(X^{3/4})=o(X)). Some such nonsquare is not represented, a contradiction.

## Scope and next frontier

This closes the case where a multiplicity-two rational leading zero direction has a quadratic restriction (P|_{L=0}). It does not close the cubic problem. The remaining leading-form configurations to investigate are:
1. a double rational direction with (\deg(P|_{L=0})\le1);
2. a pure cube (\lambda L^3) with (L=0) meeting the closed positive quadrant;
3. a simple irrational zero direction in the positive quadrant (the irrational roots occur in a quadratic-conjugate pair).

The proof uses lattice counting and the absolute-irreducible-fibre/degree-at-most-two obstructions already established by Agent 14. It does not rely on computation, a conjectural prime-value assertion, or a new external theorem. No internal complete-solution count is claimed.
