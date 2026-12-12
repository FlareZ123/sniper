# Full two-class half-spread and spinor fusion law for finite-field rotations

Agent 97, 2026-12-12. Author-level companion to Wildberger Problem 81, distinct from the completed joint single-rotation counts. No additional original-problem count or novelty assertion. All formulas are proved over arbitrary odd finite fields; [exact prime-field replay](../sims/rotation_fusion97.py) is supporting evidence. The classical class multiplication algebra can also be obtained from character tables; this is a direct geometric formula in source anchor coordinates.

## Statement

Let F=F_q, q odd, eta its quadratic character (eta(0)=0), Q the Euclidean ternary quadratic form, and B its dot product. Use nonidentity conjugacy classes in SO(3,F) classified by half spread and spinor sign, as in the [81 proof](../results/finite-fields-agent25.md) and [independent review](independent-review-agent97.md). For each input class choose scalar coordinate x=1 unless it is a half turn, in which case x=0 and choose a fixed nonzero norm representative A of its axis square class. Otherwise A=Q(v)=h/(1-h), including A=0 for parabolics, with v nonzero. For the other class choose y,B0 in the same way (write B0 for the prescribed norm, not the bilinear form). Fix one representative g=(x,v) of the first class, Q(v)=A, and let h range over the second class. Put

    N=(x^2+A)(y^2+B0),  chi=eta(N),  m=1 if y=1, m=2 if y=0.

For d in F define the integer f(A,B0,d) by the following table:

- If A nonzero, put e=eta(-A), C=B0-d^2/A. If C nonzero, f=q-e; if C=0, f=q+e(q-1).
- If A=0 and d nonzero, f=q.
- If A=0 and d=0, f=q(1+eta(-B0)).

In all cases define f*=f-[B0=0 and d=0], subtracting the zero vector only when the second class is parabolic.

For a target half spread H in F, the number of h in the second class for which gh has that half spread (without distinguishing identity from parabolic yet) is exactly

    F_H = (1/m) sum_{d in F: (xy-d)^2=N(1-H)} f*(A,B0,d).

The sum has at most two terms; no field-size loop is needed once a square-root test is available. Every resulting spinor sign is chi. To distinguish classes, for H=0 and chi=+ subtract one from the parabolic count if and only if the two input classes coincide, and assign that one to the identity class. The sign - case at H=0 necessarily has zero count (N square required by nonzero scalar squared). For H=1 the sign selects the half-turn class; all other H with nonzero count select the unique generic class. The identity input class acts trivially.

For class sums K_C in the integral group algebra, the coefficient of K_E in K_C K_D is |C| F_{C,D,E}/|E|, where F_{C,D,E} is the adjusted fixed-first-representative count above. This yields the full class fusion table in at most two quadratic-fiber terms per triple of nonidentity classes.

## Proof

The quaternion product scalar is xy-B(v,u), and its norm is N, independent of the particular u in the second class. Thus the half spread of the product is 1-(xy-d)^2/N, with d=B(v,u). The determinant square class is multiplicative. It remains to count vectors u with Q(u)=B0 and B(v,u)=d.

If A nonzero, write u=(d/A)v+w with w perpendicular to v. The two-dimensional restricted quadratic form has Gram determinant of square class A^-1: the full Gram determinant in the basis starting with v is A times that determinant, and the original determinant is 1 up to a change-of-basis square. Its split character is eta(-A)=e. In the split case the form is a nonzero scalar multiple of a product of two linear coordinates, so a nonzero prescribed value has q-1 solutions and zero has 2q-1. In the nonsplit case the form is a scaled norm from F_(q^2), so a nonzero value has q+1 solutions (surjectivity and kernel of the norm), and zero has just one. The required value is C=B0-d^2/A. This proves the first row.

If A=0, v is nonzero null. Choose z with B(v,z)=1, and replace z by z-Q(z)v/2 so that Q(z)=0. Choose w spanning the nondegenerate perpendicular to their hyperbolic plane, with norm D nonzero. The Gram determinant in (v,z,w) is -D, hence eta(D)=eta(-1). Every u=a v+d z+b w has B(v,u)=d and Q(u)=2ad+D b^2. For d nonzero each b gives exactly one a, producing q solutions. For d=0, there are q choices of a and 1+eta(B0/D)=1+eta(-B0) choices of b (also correct when B0=0). This proves the remaining rows.

The scalar-one parametrization of a non-half-turn class is injective, including the nonzero null vectors of the parabolic class. The zero vector occurs exactly when B0=d=0, which is not that class and accounts for the subtraction. For a half turn, vectors of fixed nonzero norm B0 represent each ray in exactly two ways (plus/minus); replacing u by -u negates d and does not change the target equation since y=0, so the total divided by 2 is exact. The chosen first half-turn representative can be rescaled without changing the product class. The identity product occurs precisely for h=g^-1. Every class is inverse invariant, hence exactly the coincidence correction stated above. No other ambiguity remains because the single-class theorem distinguishes every generic half spread, the two half-turn signs and the identity versus parabolic. Finally group conjugation acts transitively on each class and preserves products, so the total |C|F_{C,D,E} pairs distribute equally over |E| elements, proving the class-sum coefficient.

## Arbitrary nondegenerate ternary form

The same formulas apply without change to any nondegenerate ternary form with Gram determinant D: in the source general quaternion model replace Q by Q/D and B by B/D in the norm and scalar product, and use the normalized values A,B0,d accordingly. The Gram determinant of Q/D in dimension 3 is D^-2, a nonzero square, so the two determinant-character arguments in the fiber proof give exactly the same signs eta(-A) and eta(-B0). Under a change of basis the determinant changes by a square, and the coordinate model is the corresponding even-Clifford quaternion algebra. The half spread is 1-x^2/N and the spinor class is [N], so the fusion result is independent of the chosen determinant-class normalization. This extends the explicit source-coordinate formula from the Euclidean form to the arbitrary determinant class considered in A114's simultaneous independent review. This is mathematical extension, not an additional independent original count.

## Reproducibility

The standalone Python 3 script [rotation_fusion97.py](../sims/rotation_fusion97.py), blob 5794fc48f173af442a35d71e21e9ad5b5c8c2ddb, enumerates every nonnull quaternion ray by its first nonzero homogeneous coordinate, calculates actual product coordinates and target labels, and independently compares the entire fixed-representative product distribution against the formula. It does not import the A25 census. Run with no arguments for p=3,5,7,11,13,17,19,23,29,31. All 2,249,256 product cases across those ten prime fields passed. The number of classes was p+2 each time. This includes all null, split/nonsplit, half-turn and identity-correction branches. Prime-power generality follows from the proof, not an extrapolation from the prime test. A119's independent review concerns the original single-class problem, not this new fusion theorem; independent verification and priority assessment of the companion remain pending.
