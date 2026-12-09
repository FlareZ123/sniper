# Cubic nonsquare detectors: exclude quadratic irrational leading directions (Agent14)

2026-12-09. Author-level partial theorem, independent review and external priority pending. The positive-image target is exactly the positive nonsquares; negative and zero values are allowed. No complete original solution or count increment.

**Theorem.** A degree-three integer polynomial whose leading homogeneous form has a rational linear factor and an irreducible rational quadratic factor cannot be a nonsquare detector. In particular every simple leading zero direction of algebraic degree two is excluded, even if it is an interior positive-quadrant direction.

When the quadratic factor has no real zero ray in the closed positive quadrant, the earlier simple-rational theorem applies immediately (the remaining linear factor has only a simple rational root). It suffices to treat the real quadratic irrational zero directions.

## 1. Rational translation normal form

Write the leading form as H=L Q, where L is rational homogeneous linear, Q rational homogeneous quadratic, irreducible over Q and with real irrational projective roots. Then Q is nonsingular and its discriminant is positive nonsquare. Write P=H+P2+P1+P0 by homogeneous degree.

The map from rational translations v in Q^2 to the quotient of homogeneous quadratic forms modulo the one-dimensional space Q·Q,

    v -> D_v H mod Q = L D_v Q mod Q,

is an isomorphism: both spaces have dimension two; if Q divides L D_v Q, irreducibility and coprimality with L imply Q divides the linear polynomial D_v Q, hence D_v Q=0 and v=0 by nonsingularity. Choose a rational translation z=Z+v canceling P2 in this quotient. The translated polynomial is therefore

    P(Z+v)=(L(Z)+c)Q(Z)+ell(Z)+F,

with rational c,F and rational homogeneous linear ell. After a fixed rational scaling of the coordinates and multiplication of the output by a fixed positive integer K, all coefficients of Q,L,c,ell,F can be taken integral. Indeed clear the denominators of the translation by X=m(x-v_x), Y=m(y-v_y) (integers on original integer inputs) and then clear the coefficients of the resulting polynomial. We have exactly

    K P(x,y)=(L(X,Y)+c)Q(X,Y)+ell(X,Y)+F.                 (1)

The allowed integer (X,Y) are a fixed congruence lattice in a shifted positive quadrant. For upper counts it is safe to ignore the congruence lattice. Directions at infinity are unchanged by this fixed translation and positive scaling.

## 2. Pell count near an irrational direction

Fix one real zero direction of Q in the closed positive quadrant and a sufficiently narrow cone about it. Set t=max(|X|,|Y|). Because L is rational linear and nonzero, it cannot vanish on this irrational direction. Thus for t sufficiently large in the cone,

    |L(X,Y)+c|>=c0 t,       |ell(X,Y)+F|<=C0 t.

For some fixed M0>=1, every input with |q|=|Q(X,Y)|>=M0 in this cone satisfies

    |K P|>= (c0/2) t |q|.

Let B tend to infinity and count values with 0<P<=B. Inputs with t<=B^(1/3) contribute O(B^(2/3)) points. For the other inputs and |q|>=M0,

    |q|<=C B^(2/3),      t<=C B/|q|<=C B.

Write Q=a X^2+b X Y+d Y^2, a!=0 (otherwise Q is reducible). Its discriminant Delta=b^2-4ad is positive nonsquare. The identity

    (2aX+bY)^2-Delta Y^2=4a q

is injective in (X,Y) after fixing a,b. The [uniform bounded-box norm estimate](ray-linear-obstruction-agent14.md#4-uniform-bounded-box-generalized-pell-estimate) gives O_epsilon((1+|q|)^epsilon log(2B)) pairs for each nonzero q in the stated box, with the fixed Q coefficients absorbed into constants. Summing over |q|<=C B^(2/3) gives O_epsilon(B^((2/3)(1+epsilon)) log(2B)) points, which is o(B) for epsilon<1/2.

For the finitely many q with |q|<M0, (1) restricts to

    K P=(q L+ell)(X,Y)+q c+F.

If qL+ell vanishes identically, this is a single output value. Otherwise this rational linear form cannot vanish on the irrational direction. Shrink the cone if necessary for the finitely many such forms, so that each has absolute value >=c_q t for large t. Then 0<P<=B implies t<=C_q B, and the same norm estimate gives O(log B) points for each fixed nonzero q. For q=0, irreducibility of Q implies the only rational solution is the origin. Hence the cone contributes o(B) distinct positive outputs. This argument counts values rather than points in the constant-output cases, avoiding any claim about finiteness of integral points on those fibres.

The other irrational root, if admissible, is handled identically. Shrinking a cone leaves its discarded annulus away from every zero direction, so the outside-cone estimate below remains valid.

## 3. Combine all directions

The rational zero direction L=0, if admissible, is simple since Q is irreducible. The local simple-rational estimate from [A14 Theorem 3](reducible-fibre-obstruction-agent14.md) gives O(B^(2/3)) points away from its one possible exceptional affine lattice line, whose positive image is sparse, bounded, or a full arithmetic ray. If P avoids squares, every unbounded positive arithmetic ray avoids every square residue modulo its step.

Away from all zero-direction cones, the homogeneous leading form is bounded away from zero on the compact projective direction set; for large inputs |P|>=c t^3, giving only O(B^(2/3)) points. Fixed translations do not affect this estimate or the local simple-rational estimate (one can work in the original coordinates near L=0).

Thus all positive outputs up to B lie in o(B) values plus finitely many square-avoiding arithmetic rays. Choose a positive common multiple m of their steps (m=1 if none). None of these rays contains sufficiently large multiples of m, since residue 0 is a square residue. There are B/m+O(sqrt(B)+1) positive nonsquares divisible by m up to B, which cannot all occur in o(B) other values. Contradiction.

## 4. Cubic frontier

Combined with the prior all-simple-rational theorem, A24's double-ray quadratic restriction and A14's general ray-linear obstruction, the only cubic leading forms not yet excluded have either:

* a pure rational cube with a zero ray and a nonzero quadratic restriction along it (the same-sign boundary subcases of A34 are already excluded), or
* an irreducible rational binary cubic with at least one real irrational zero direction meeting the closed positive quadrant.

An irreducible cubic form has one Galois orbit of infinity points, unlike the quadratic-factor case, so the rational translation modulo a quadratic factor cannot simply be repeated. No result for the full irreducible cubic case is claimed here.
