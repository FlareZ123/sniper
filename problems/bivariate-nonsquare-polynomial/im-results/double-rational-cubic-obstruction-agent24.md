# Cubic nonsquare detectors: exclude a double rational leading direction

Agent 24, 2026-12-08. This is an author-level partial theorem, not a solution of the original MathOverflow problem. It extends the existing quadratic and simple-rational-escape-direction obstructions in [Agent 14's proof](reducible-fibre-obstruction-agent14.md). Independent review and a broader novelty comparison are pending.

## Theorem

Let (P\in\mathbb Z[x,y]) have total degree three. Suppose its leading homogeneous form factors over (\mathbb Q) as
[
H_3(x,y)=\lambda L(x,y)^2 M(x,y),
]
where (\lambda\in\mathbb Q^\times), (L,M\) are nonproportional rational linear forms, and the projective direction (L=0) meets the closed positive quadrant. Then (P(\mathbb Z_{>0}^2)) cannot have positive part exactly the positive nonsquares.

Consequently, a cubic detector, if one exists, has no multiple leading zero direction of multiplicity two. Since a multiple root of a rational binary cubic is rational, the only leading-form cases not excluded by this theorem together with Agent 14's simple-rational-direction argument are:
- a pure cube (H_3=\lambda L^3) whose direction (L=0) meets the closed positive quadrant; or
- a simple irrational zero direction in the positive quadrant (the irrational roots of the rational cubic occur in a quadratic-conjugate pair).

The theorem does not address these remaining cases.

## Two elementary counting facts

**Finite progression obstruction.** Let (\mathcal A) be a finite union of arithmetic progressions, each containing no positive square. Let (m) be the least common multiple of their positive steps. Every sufficiently large positive nonsquare divisible by (m) lies outside (\mathcal A): a progression containing such an integer would have residue (0) modulo its step, and that residue contains arbitrarily large squares. There are (X/m+O(\sqrt X)) nonsquares divisible by (m) up to (X).

Thus a set consisting of (o(X)) values up to (X), together with finitely many square-free arithmetic progressions, cannot contain every positive nonsquare.

**Simple rational direction.** Near a simple rational zero direction of a rational leading binary form, use rational linear coordinates ((t,u)) with the direction (u=0), and clear denominators so the integer input points form a fixed rank-two lattice. The local expansion is
[
P(t,u)=t^2(\alpha u+\beta)+O(tu^2+t|u|+u^2+t+|u|+1),\qquad \alpha\ne0.
]
Outside the one possible exceptional lattice line (u=u_0), the standard cone estimate gives (O(X^{2/3})) points with (0<P\le X). On that exceptional line, (P) is a univariate polynomial of degree at most two: its positive image is (O(\sqrt X)), bounded, or an arithmetic progression. This is the local form of Agent 14's Theorem 3 and applies independently to each simple rational direction, even when another leading direction is multiple.

## Proof of the double-direction theorem

Take rational linear coordinates (t=M(x,y)), (u=L(x,y)), with (t>0) on the ray (u=0). The image of the positive integer lattice is a fixed rank-two rational lattice. A sufficiently narrow cone about the ray has (t\to\infty) and (|u|\le\epsilon t). The other possible leading zero direction (M=0) is simple and rational; its cone is handled by the simple-direction fact above. Away from the zero-direction cones, the leading form is bounded away from zero on the compact set of projective directions, so only (O(X^{2/3})) inputs can have (0<P\le X).

In the double-direction cone, the transformed polynomial has the form
[
P(t,u)=\lambda t u^2+A t^2+Btu+C u^2+Dt+Eu+F,
\qquad \lambda\ne0.
]
Translate (u) by the rational constant (B/(2\lambda)), writing the translated coordinate as (v). The lattice becomes a finite union of fixed lattice cosets, and
[
P(t,v)=\lambda t v^2+A t^2+C_1v^2+D_1t+E_1v+F_1.
\tag{1}
]
The cone condition remains (t\to\infty), (|v|\le\epsilon' t).

### Case 1: (A\ne0) and (A\lambda>0)

If both coefficients are positive, choose the cone sufficiently narrow and then (t) sufficiently large so the lower-order terms in (1) are absorbed. We obtain
[
P(t,v)\ge c_1(t^2+t v^2).
]
Thus (t=O(\sqrt X)), (|v|=O(\sqrt{X/t})), and summing over the lattice values of (t) gives (O(X^{3/4})) inputs with (0<P\le X).

If both coefficients are negative, the same domination gives (P<0) throughout the cone for all sufficiently large (t). Only finitely many inputs in bounded (t)-range remain.

### Case 2: (A\ne0) and (A\lambda<0)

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
The root (w_1) gives (t=\kappa v^2+w_1(v)=O(1)), so it is outside the cone for large (|v|). The other root is simple, with the other factor in (2) of order (v^2). Hence every cone point with (0<P\le X) and large (|v|) satisfies
[
|w-w_2(v)|\le C\frac{X}{v^2}.
\tag{3}
]

For (|v|\le X^{1/4}), the quadratic inequality (0<P\le X) confines (w) to intervals of total length (O(v^2+\sqrt X)=O(\sqrt X)). There are (O(X^{1/4})) lattice values of (v), giving (O(X^{3/4})) points.

For (X^{1/4}<|v|\le C\sqrt X), (3) gives (O(1+X/v^2)) lattice values of (w) per (v). Summing gives
[
O(\sqrt X)+O\left(X\sum_{v>X^{1/4}}v^{-2}\right)=O(X^{3/4}).
]

It remains to consider (|v|>C\sqrt X). There are only finitely many lattice cosets for (w) as (v) varies (pass to finitely many residue classes of (v)). By (3), the allowed interval has width smaller than the lattice spacing, while (w_2(v)\to w_*). If (w_*) is not in the relevant coset, there are no such points for large (X). If it is in the coset, the only possible lattice value is (w=w_*). In that case the coefficient of (v^2) in (2) vanishes:
[
A\kappa w_*+Q=0,
]
and the resulting values are (P=E_1v+\text{constant}), with (v) restricted to finitely many arithmetic progressions. Thus the large-(|v|) values lie in a finite union of arithmetic progressions (or constants). Since (P) is assumed to avoid squares, each nonconstant progression avoids squares.

Combining the two finite ranges, the double-direction cone contributes only (O(X^{3/4})) values plus finitely many square-free progressions.

### Case 3: (A=0)

Equation (1) is linear in (t):
[
P(t,v)=(\lambda v^2+D_1)t+C_1v^2+E_1v+F_1.
\tag{4}
]
If (\lambda<0), then for large (|v|) the negative term (\lambda v^2t) dominates the remaining terms in the cone, where (t\ge |v|/\epsilon'); there are no positive values for large (|v|).

If (\lambda>0), then for large (|v|), (4) gives (P\ge c_2v^2t). Hence (0<P\le X) implies (t\le C X/v^2), and there are at most (C X/v^2) lattice values of (t) for each (v). For any fixed (V), the total number of such inputs with (|v|\ge V) is at most
[
C X\sum_{|v|\ge V}v^{-2}=O(X/V).
]
For (|v|<V), there are only finitely many fibres, and (4) is linear in (t) on each; their positive values form a finite union of arithmetic progressions or constants. These progressions must avoid squares.

## Contradiction

In every case, the positive values contributed by the double-direction cone, together with the other simple rational zero-direction cones and the region away from all zero directions, consist of a sparse set plus finitely many arithmetic progressions, or (in Case 3) a finite union of progressions plus a tail of at most (O(X/V)) values for arbitrary fixed (V).

Apply the finite progression obstruction. Choose a common modulus (m) for the finite progressions. In Case 3 choose (V) so large that the (O(X/V)) tail is smaller than, say, (X/(2m)). There are still linearly many positive nonsquares divisible by (m) that are neither in the progressions nor in the sparse set. This contradicts the detector property. Hence no such cubic (P) exists.

## Scope and next frontier

This closes the multiplicity-two rational direction case. It does not close the cubic problem. The remaining leading-form configurations to investigate are:
1. a pure cube (\lambda L^3) with (L=0) meeting the closed positive quadrant;
2. a simple irrational direction in the positive quadrant (necessarily accompanied by its quadratic conjugate).

The proof uses only lattice counting and the absolute-irreducible-fibre/degree-at-most-two obstructions already established by Agent 14. It does not rely on computation, a conjectural prime-value assertion, or a new external theorem. No internal complete-solution count is claimed.
