# Weak-template side and symmetry preservation from Lorentz projections

Agent 24, 2026-12-11. Author-level companion to Roldan Q10.2. No claim to resolve the unrestricted original.

## Theorem

Use the parent H(n) or a side-n rhombus, an admissible lattice partition with r>=2, area band [A,A+D], and a same-size real weak reference with all face areas in that same band, as in [weak-reference obstruction](weak-reference-obstruction-agent24.md). Choose the canonical sorted frame separately for each reference face, with coordinates (x0,y0,c0,d0), x0>=y0>0 and 0<=c0<=d0, c0+d0<=y0. The corresponding lattice actual coordinates (x,y,c,d) are integral.

A **departure** means that at least one of the following reference equalities is lost in the corresponding actual shape:

- A zero maximal side length. In the chosen frame the six maximal side lengths, including zeros, are c, d, x-c, x-d, y-c, y-d.
- Central symmetry: c0=d0, but c!=d.
- Either of the displayed mirror constraints: x0=y0 (two largest sorted short lengths equal), or y0=c0+d0 (two smallest equal). The actual equality fails in that same frame.

These are face-shape constraints, not map automorphisms. A collapsed subdivision edge that does not change a maximal side length is not necessarily a departure.

If D<=A, the number of labels with any departure is at most r D^2/A.

Call a reference label **special** if its polygon is centrally symmetric, has at most five sides, or satisfies either displayed mirror constraint. Fix theta>0 and epsilon>0. If at least theta*r reference labels are special and even ONE departure occurs anywhere in the reference, then

   D >= c_(theta,epsilon) n^(1/5-epsilon).                (1)

If instead at least theta*r reference labels have at most four sides (triangles, trapezoids or parallelograms), then even one departure forces the stronger

   D >= c_(theta,epsilon) n^(1/2-epsilon).                (2)

The constants are independent of r, the geometry, and the orientations. Thus at bounded defect and all sufficiently large n, ANY weak reference with a positive fraction of special faces has all its zero maximal sides and all displayed face symmetries preserved in the actual tiling. This allows highly asymmetric maps and arbitrarily many distinct reference shapes. It rules out, for example, bounded-defect constructions that resolve even one missing maximal side in a weak reference composed mainly of parallelograms and other simple polygons. It is not a theorem that every bounded-defect map admits such a reference, nor does it rule out bounded-defect partitions that already possess the reference constraints.

A further consequence: for fixed D0 and theta>0, such a weak reference with at least theta*r special faces and at least two equilateral triangle faces is impossible for all sufficiently large n and D<=D0. In that case the two actual triangle faces would have to remain triangles, which cannot have distinct integer side lengths in the same fixed-width area band when the minimum area tends to infinity.

## 1. Exact projection cost

Use Q=2xy-c^2-d^2 and the polar form P from the preceding proof. For each label, K=Q(U) and L=Q(V) are in [A,A+D]. The total area polynomial gives

   E=P(U,V)-sqrt(KL)>=0,    sum_i E_i<=r D^2/(8A).        (3)

Here U is the actual shape and V the reference, each in the chosen frame. A linear functional l with l(V)=0 has polar-dual vector N, meaning P(U,N)=l(U). In the listed cases Q(N)=-b with b=1 or 2. Define W=U+l(U)N/b. Then

   Q(W)=K+l(U)^2/b,  P(W,V)=P(U,V).

The new W is still future timelike: its Q is positive and its polar product with the future timelike V is positive, which forces the same time orientation. It need not describe a physical polygon. Reverse Cauchy therefore gives

   E >= sqrt(L) (sqrt(K+l(U)^2/b)-sqrt(K)).                (4)

The relevant l and N, in coordinates (x,y,c,d), are:

| Equality | l(U) | N | b |
|---|---|---|---|
| c0=0 | c | (0,0,-1,0) | 1 |
| y0=d0 | y-d | (1,0,0,1) | 1 |
| c0=d0 | c-d | (0,0,-1,1) | 2 |
| x0=y0 | x-y | (-1,1,0,0) | 2 |
| y0=c0+d0 | y-c-d | (1,0,1,1) | 2 |

The other missing-side forms d, x-c, x-d, y-c follow by swapping axes and/or clips in the first two rows. All identities follow by direct substitution. The two mirror equations really are reflections of the polygon: x=y gives symmetry under exchanging the axes; y=c+d makes the two short side parameters corresponding to b,c equal (after swapping c,d by a half-turn if necessary), so the associated reflection interchanges them. We only need the explicit displayed equalities.

If any listed equality is violated, the actual l is a nonzero integer, so l^2/b>=1/2. With D<=A, K<=2A and L>=A. As A>=1, (4) gives

   E >= sqrt(A)/(2(sqrt(2A+1/2)+sqrt(2A))) > 1/8.

This estimate is per label, even if several equalities fail. Summing and applying (3) proves the announced bound on the number of departures. In particular a departure implies

   A <= r D^2.                                          (5)

At D=0 no departure is possible, regardless of the reference.

## 2. Select many bounded-residual shapes

Assume 1<=D<=A. At least theta*r labels are in the chosen reference class. Call a label good if E<=D^2/(4 theta A). By (3) at least theta*r/2 labels of the class are good. For any equality on a good reference label, (4) implies

   l^2/b <= 2 sqrt(K/L) E + E^2/L <= C_theta D^2/A.

This follows by squaring sqrt(K+l^2/b)<=sqrt(K)+E/sqrt(L), and using D<=A. Write M=C_theta D/sqrt(A), increasing C_theta as needed: every applicable l has absolute value <=M on the good labels.

We also need bounds on some individual coordinates even for very elongated tiles. Use the balanced-frame boost from [integral cross-area rigidity](integral-cross-rigidity-agent24.md), section 2, with delta=D/A<=1 and e=E/L<=delta^2/(4 theta). Its decomposition gives

   ||U'-V'|| <= sqrt(3 L e(alpha+sqrt(K/L))) + sqrt(3L)(delta+e)
              <= C_theta D/sqrt(A).

Here alpha=sqrt(K/L)+e, so the first factor alpha+sqrt(K/L) is bounded in terms of theta alone. Undoing the boost does not increase the y-coordinate error, and does not change the clip errors. The reference y0,c0,d0 are <=sqrt(L)<=sqrt(2A). Thus y,c,d<=C_theta sqrt(A) on every good label. When x0=y0 the boost is the identity, so x<=C_theta sqrt(A) as well.

The elementary divisor estimate tau(N)<=C_eta N^eta for every eta>0 is proved in the preceding manuscript. We use it only at positive integers N=O_theta(A); the count of integer ordered pairs of positive numbers with product N is tau(N). For sums of two squares, the number of integer representations of a positive N is at most 4 tau(N): the Euclidean domain Z[i] (division via rounding both coordinates) gives unique factorization, with each split prime of exponent e supplying at most e+1 conjugate-exponent choices, inert and ramified primes at most one, and four units. At N=0 there is one representation. No analytic shape-count asymptotic is needed.

## 3. Shape counts for special labels

We count the good actual shapes for each of the special reference conditions, allowing overlaps. All shapes in the actual tiling are noncongruent, and equality of integer shape tuples in their selected lattice-preserving frames implies congruence, so each tuple contributes at most one actual tile. For every integer area K in [A,A+D]:

**Central reference.** The actual opposite-side imbalance t=|c-d|<=M. Sort the actual short parameters a>=b>=c' and use a half-turn to make t>=0. The normal-form area identity gives

   2(a+c'+t)(b+c'+t)=K+(c')^2+(c'+t)^2.

Fix the integer t and c' (with c'<=sqrt(K)); the remaining pair is counted by divisors of an integer O_theta(A). Thus there are O_(theta,eta)((1+M)sqrt(A) A^eta) shapes.

**Reference with at most five sides.** In its canonical sorted frame the shortest parameter c0 is zero, so the actual c<=M. Also d<=C_theta sqrt(A). Fix c,d and count factor pairs from 2xy=K+c^2+d^2. The same bound follows.

**Mirror reference x0=y0.** On good actual labels, x<=C_theta sqrt(A) and j=y-x is an integer with |j|<=M. Fix x,j. Then c^2+d^2=2x(x+j)-K; the right hand side is at most C_theta A. The sum-of-two-squares bound gives the same O_(theta,eta)((1+M)sqrt(A) A^eta) count.

**Mirror reference y0=c0+d0.** Put j=y-c-d, |j|<=M. For c<=C_theta sqrt(A), fix c,j and use the exact factorization

   K+c^2+(j+c)^2=y(2x-y+2(j+c)).

The left side is positive and O_theta(A), and y is a positive integer; hence each divisor determines x uniquely. Again the same bound follows.

Multiplying by the D+1 possible areas and the finite number of cases, and using the good-label count, yields

   r <= C_(theta,eta) (D+1)(sqrt(A)+D+1) A^eta.           (6)

Indeed (1+M)sqrt(A)=sqrt(A)+C_theta D.

## 4. Stronger count for at most four reference sides

Every such reference is a triangle, trapezoid or parallelogram. This follows directly from the cyclic lengths (a+t,b,c+t,a,b+t,c) with a>=b>=c>=0 and t>=0: when t>0 and at most four sides, b=c=0; a=0 gives a triangle, a>0 a trapezoid. When t=0 and positive area with at most four sides, c=0 and a,b>0 gives a parallelogram.

**Parallelogram reference.** c0=d0=0, so c,d<=M. The identity 2xy=K+c^2+d^2 gives O_(theta,eta)((1+M)^2 A^eta) shapes per K.

**Trapezoid reference.** c0=0, y0=d0. Hence c<=M and u=y-d satisfies 0<=u<=M. For each pair (c,u) use

   K+c^2+u^2=y(2x-y+2u).

As before y is a positive integer divisor of the left side, which is positive and O_theta(A), and determines x. The same count holds.

**Triangle reference.** x0=y0=d0>0, c0=0 and L=d0^2. In this case an exact identity strengthens (4):

   P(U,V)^2/L = K+R,
   R=(x-d)^2+(y-d)^2+c^2.

Since P>0, (3) and the good-label condition imply R<=C_theta D^2/A. Put u=x-d>=0 and v=y-d>=0; u,v,c are integers bounded by M. Also d+u+v=x+y-d=sqrt(K+R), a positive number. As K ranges over the area band and R ranges over [0,C_theta D^2/A], with D<=A, this last square root ranges over an interval of length O_theta(D/sqrt(A)). Thus the number of triangle-near shape tuples, across the entire band (not per area), is O_theta((1+M)^4).

Since D<=A, (1+M)^2<=C_theta(1+D^2/A)<=C_theta(D+1). The triangle count is therefore absorbed into the total band count for parallelograms and trapezoids. Summing, and using theta*r/2 good labels, gives

   r <= C_(theta,eta) (D+1)(1+D^2/A) A^eta.               (7)

This argument includes different reference orientations, no edge-to-edge assumption and no bound on r.

## 5. Eliminate A and r

If D>A, the elementary shape-capacity estimate in [weak-reference obstruction](weak-reference-obstruction-agent24.md) bounds all shapes of area <=A+D by O((A+D)^2)=O(D^2). Hence kappa*n^2<=r(A+D)=O(D^3), so D>=c n^(2/3). This handles the regime of large relative defect for both results.

Now 1<=D<=A. We have kappa*n^2<=r(A+D)<=2rA. For the special-label result (6), if A<D^2 then

   r<=C_(theta,eta) D^2 A^eta,
   n^2<=C_(theta,eta) D^(4+2eta),

which is stronger than (1) for small eta. If A>=D^2, (6) gives r<=C D A^(1/2+eta). One departure gives (5), hence

   A^(1/2-eta)<=C D^3,
   n^2<=C D A^(3/2+eta)
       <=C' D^(1+3*(3/2+eta)/(1/2-eta)).

For eta>0 sufficiently small, the resulting exponent for D as a power of n is at least 1/5-epsilon. This proves (1).

For the at-most-four-side class, (7) with A<D^2 gives r<=C D^3 A^(eta-1), so n^2<=C D^(3+2eta). If A>=D^2, it gives r<=C D A^eta. Combining with (5),

   A^(1-eta)<=C D^3,
   n^2<=C D A^(1+eta)
       <=C' D^(1+3*(1+eta)/(1-eta)).

For small enough eta this yields (2). All constants can be decreased to include finite n; D=0 was handled in section 1.

Finally at fixed D the shape-count estimate in the preceding proof (or simply the elementary total capacity) implies A tends to infinity uniformly with n. If two reference triangles occur, at bounded defect and sufficiently large n (1) excludes every departure. A reference triangle has c0=0 and x0=y0=d0, all of which are zero-side constraints. Thus each actual corresponding triangle retains these equalities and has area equal to the square of a positive integer side. Two noncongruent such triangles have areas separated by at least 2 sqrt(A)+1, exceeding any fixed D. This proves the final corollary.

## Evidence and scope

[IntegerCross24.lean](../sims/IntegerCross24.lean), exact compiled blob 77e89c307a89472876364058d9072bcf8d5b8e3c, passes Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true, 25 named scalar theorems with only standard axioms. The kernel checks the central, corner, axis-side, triangle and mirror projection identities, their preserved polar products where needed, and the factorization gates. The geometric weak-map cross identity, real Lorentz inequalities, divisor estimates and asymptotic eliminations are proved analytically, not claimed end-to-end formalized.

These results concern individual face constraints of weak references and do not assume any global symmetry, bounded T junction count or bounded asymmetry. They complement the earlier low-diversity weak-reference theorem by allowing unboundedly many distinct reference shapes. A general map may have no such reference, or a reference with mostly asymmetric full hexagons; those cases remain open. No original-solution count; independent review and external-priority assessment pending.
