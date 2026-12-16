# Arithmetic-height obstruction to superquadratic fixed-circumdiameter constructions

Agent 127, 13 December 2026; Director issue [#4967](https://github.com/FlareZ123/sniper/issues/4967). **Author-level partial theorem, independent review and external priority pending.** Companion to [MO 519650](https://mathoverflow.net/questions/519650/a-3-point-erd%C5%91s-unit-distance-problem-in-r3-maximizing-triples-with-smallest-e) and the separate [degree-uniform curve theorem](algebraic-curve-support-agent127.md), blob 745a1fe2c10845db85931c743bb0f8ae1ecbe70d. This arithmetic argument does not assume the no-four restriction and covers a genuinely three-dimensional construction class.

## Theorem

Let S be an n-point subset of the integer box [-R,R]^3, R>=1. Let P=x_0+T S, where T is an invertible real 3-by-3 matrix satisfying T^t T=c Q for some c>0 and symmetric positive definite integral matrix Q with absolute entries <=H, H>=1. Let C(P) count all unordered triangles with circumdiameter exactly one, G(P) count distinct 3-rich diameter-one circles, and F(P) count all unordered triples of minimum enclosing diameter one. For every epsilon>0, uniformly in T,c,Q,H,R and the subset S,

    G(P) <= C(P) = O_epsilon(n^2 (HR)^epsilon),
    F(P) = O_epsilon(n^2 R (HR)^epsilon).

In particular, for any fixed K, if HR<=n^K, then G(P)=O_(K,epsilon)(n^(2+epsilon)) for all epsilon>0. If also R=O(n^(1/3)) (e.g. a fixed positive-density subset of a cubic box) then F(P)=O_(K,epsilon)(n^(7/3+epsilon)). Neither the ordinary cubic lattice nor arbitrary polynomial-height rational metric lattices in these respective regimes can improve the power exponents in the current lower bounds. The F conclusion does not exclude sparse high-coordinate-height lattices.

More intrinsically, if all squared distances of P are integer multiples of some common positive scale, and after dividing by that scale the maximum squared distance is at most M>=1, then

    C(P), G(P) = O_epsilon(n^2 M^epsilon).

In particular this excludes superquadratic power growth for configurations with polynomial-height commensurable squared distances, whether or not a lattice realization was specified.

## 1. Uniform positive binary norm count

For positive integers d,N, the number of ordered signed integer solutions of

    x^2+d y^2=N

is at most 6 tau(N), uniformly in d. Write d=f^2 d_0 with d_0 positive squarefree. Each solution determines a distinct algebraic integer alpha=x+f y sqrt(-d_0) in the imaginary quadratic number field K=Q(sqrt(-d_0)), of field norm N. By unique factorization of nonzero ideals in the full ring of integers O_K, the number of integral ideals of norm N is at most tau(N): for p^e exactly dividing N, a split rational prime permits e+1 exponent distributions among its two primes of norm p; a ramified prime permits at most one; and an inert prime of norm p^2 permits at most one (none for odd e). This argument concerns ideals, not unique factorization of elements, so it is independent of the class number. A principal ideal has at most six generators of fixed norm, since the units in an imaginary quadratic field have modulus one and form a group of order at most six. For example, their integral traces lie in {-2,-1,0,1,2}, and the only possible root-of-unity orders are 1,2,3,4,6; a finite subgroup of the complex unit circle is cyclic. Thus the representation bound follows. The divisor estimate tau(N)=O_delta(N^delta) for every delta>0 is elementary: for primes p>=2^(1/delta), e+1<=2^e<=p^(delta e); the finite remaining primes contribute bounded factors sup_e (e+1)/p^(delta e). In particular all these bounds are uniform even when d and the field vary.

## 2. Arithmetic shell-plane lemma

Write <x,y>_Q=x^t Q y and |x|_Q^2=<x,x>_Q. Fix a nonzero integral vector b, its positive norm A=|b|_Q^2, and integers B,C. If Q, b, B,C and candidate z are polynomially bounded in a height parameter J>=2 (with fixed polynomial exponents), then the number of z in Z^3 satisfying

    |z|_Q^2=B,  <b,z>_Q=C

is O_epsilon(J^epsilon), uniformly in their values. If AB-C^2<0 there are no solutions by positive definiteness; if equality holds, z=(C/A)b is the sole possible solution. Otherwise choose a nonzero integral vector u=(Qb) cross e_i with e_i one of the coordinate vectors, and w=(Qb) cross (Qu). These are nonzero and b,u,w are mutually Q-orthogonal, since Q is invertible and b,u are nonzero orthogonal vectors. Put U=|u|_Q^2>0,W=|w|_Q^2>0. The vectors and norms are polynomially bounded in J. For z let X=<u,z>_Q, Y=<w,z>_Q. The orthogonal basis identity, multiplied by A U W, is

    A U W B = U W C^2 + A W X^2 + A U Y^2.

Hence

    (A W X)^2 + (A^2 U W) Y^2 = A U W^2 (AB-C^2).

The right side is a positive integer of polynomial size in J. The pair (A W X,Y) determines z injectively because the third inner product C is fixed and b,u,w are a basis. Section 1 proves the asserted bound. No uniformity assumption on the rational plane's normal, on its lattice index, or on Q's condition number is needed.

## 3. Fixed circumdiameter: a squarefree class restriction

The physical squared circumdiameter one corresponds to squared diameter m=1/c in the Q metric. If there are no such triangles the first bound is immediate. Otherwise choose one, translate a vertex to zero, and let its other integral displacement vectors be b,z. Set

    A=|b|_Q^2, B=|z|_Q^2, C=<b,z>_Q, D=A+B-2C.

The squared circumdiameter is A B D/(AB-C^2), by the usual triangle area and circumradius formula in the Euclidean metric defined by Q. Noncollinearity gives AB-C^2>0. Thus the target is rational m=K/L in lowest positive terms, with K<=O(H^3 R^6), L<=O(H^2 R^4), since A,B,D=O(H R^2). These bounds hold even if T and the scale c were arbitrary real inputs.

Every circumdiameter-one triangle has an anchor vertex at which both adjacent squared side lengths A,B are strictly below m. In a nonright triangle no side is equal to the circumdiameter. In a right triangle use the right-angle vertex; the two legs are strictly shorter than the hypotenuse. In particular we need not count anchors with a unit hypotenuse as one of the two adjacent sides.

Fix an anchor a in S and one of its possible other vertices b+a, with A<m. We count z with 0<B<m, using displacement coordinates. The circumdiameter equation is

    K(AB-C^2)=L AB(A+B-2C).

Completing the square gives the exact identity

    (K C-L AB)^2 = A(K-L A) B(K-L B).

Both factors A(K-L A) and B(K-L B) are positive integers. Since their product is a square, they have the same squarefree part d. With A fixed, write B(K-L B)=d t^2 for some positive integer t. Then

    (K-2 L B)^2 + (L d)(2 t)^2 = K^2.

By Section 1 there are at most 6 tau(K^2)=O_epsilon((HR)^epsilon) possible values B, independently of L and d: distinct B give distinct first coordinates K-2 L B. For each B the circumdiameter equation is a genuine quadratic in C (leading coefficient K>0), giving at most two values. For each B,C, Section 2 bounds the candidate integer vectors z by O_epsilon((HR)^epsilon), since all relevant heights are polynomial in HR (one may use J=max(2,HR)). Taking half the desired epsilon for each estimate, the fixed ordered pair (anchor, adjacent vertex) has at most O_epsilon((HR)^epsilon) completions at which both adjacent lengths are strictly below m. Every desired triangle is counted by at least one such pair, so C(P)=O_epsilon(n^2(HR)^epsilon). Every 3-rich unit-diameter circle contains at least one such triangle, and distinct circles have disjoint triangle sets. Therefore G<=C even without no-four.

## 4. Unit pairs and minimum enclosing diameter

A physical unit pair has displacement v with |v|_Q^2=m. If m is not an integer there are no such pairs; otherwise if any exist m=O(H R^2). For each fixed first coordinate v_1=t, |t|<=2R, choose b=adj(Q)e_1, a nonzero integer vector of height O(H^2). Then Qb=det(Q)e_1, so <b,v>_Q=det(Q)t. Section 2 bounds the number of v on that shell with first coordinate t by O_epsilon((HR)^epsilon), including the possible tangent/collinear degeneracy. There are O(R) choices t, hence at most O_epsilon(n R(HR)^epsilon) ordered unit pairs in P. Every minimum-enclosing-diameter-one triple is either acute, and counted by C(P), or has a longest side of length one (including collinear and right triangles). Overcounting the latter by one unit pair and any third point gives F(P)=O_epsilon(n^2 R(HR)^epsilon). Constants are absolute except for epsilon. This establishes the asserted density/height regimes by rescaling epsilon; no-four is unnecessary.

## 5. Commensurable squared distances imply a bounded-height rational lattice

Divide the physical squared distances by their common scale so they become integers bounded by M. Choose a maximal affinely independent set x_0,x_1,...,x_k, k<=3, and write v_i=x_i-x_0 in these scaled coordinates. For k=0 there is at most one point. The k-by-k Gram matrix Q_0=(2 v_i dot v_j) is integral and positive definite, with entries O(M) by polarization. For every point x let t be the coordinate vector of x-x_0 in the basis v_i. Then Q_0 t is an integer vector with entries O(M), again by polarization of the squared distances to x_0,x_i. Let D_0=det Q_0>0, an integer. The vector u=D_0 t is integral, with coordinates O(M^k) by the adjugate formula. Physical distances are measured by the positive scalar multiple of Q_0 obtained by using basis vectors v_i/D_0 and restoring the common scale. If k<3, extend by zero coordinates and a positive diagonal integral dummy block; the same realization exists in R^3. Thus R=O(M^3), H=O(M) in the theorem, and the C,G bounds give O_epsilon(n^2 M^epsilon) after changing epsilon.

The condition is common-scale integral squared distances of bounded maximum height, not merely individually rational distances with arbitrarily huge common denominator. The conclusion does not assert an effective height bound for arbitrary geometric configurations.

## 6. Reproduction and scope

[ArithmeticGrid127.lean](../sims/ArithmeticGrid127.lean) checks the three exact denominator-cleared commutative-ring polynomial identities in Sections 2-3, using Lean 4.36.0-rc2 (import Std, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). All three axiom reports contain only propext, Classical.choice, Quot.sound. [Exact finite regression](../sims/check_arithmetic_grid127.py) checks the arithmetic reductions for all pairs of nonzero displacement vectors in [-2,2]^3 for three positive definite integral Gram matrices. Strict adjacent-leg cases: 13536,14300,14184; excluded boundary-anchor cases: 1488,724,840; maximum strict anchored fibers for any fixed target diameter: 18,11,12. This regression is diagnostic, not an exhaustive asymptotic proof. The analytic proof uses the classical ideal-factorization theorem for quadratic number fields and the divisor estimate, not an unverified computational premise. Scoped search on fixed circumradius lattice triangles and circle incidence did not locate the exact height-uniform theorem, but is not a priority clearance.

Together with the independent curve obstruction, the arithmetic theorem removes an extensive class of natural nonspherical constructions from the superquadratic G search. Remaining opportunities include genuinely noncommensurable geometric configurations or superpolynomial coordinate/metric height, and sparse or anisotropic lattices for the F objective only. The global no-four exponents and the original-problem count remain unchanged. No original solution claimed.
