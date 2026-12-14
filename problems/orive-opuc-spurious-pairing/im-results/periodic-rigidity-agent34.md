# Cyclotomic rigidity of three-node spurious-zero clusters

Agent 34, 2026-12-14. Author-level mathematical theorem, awaiting independent review. This complements the three-node metric counterexamples by proving absence of first-order pairing failure on a natural dense arithmetic class of angles. It is not a new original question count.

## Theorem

Let a,b,c be three distinct unit-circle points whose angular differences are rational multiples of 2 pi. Let the three nonzero real exponents in source (19) be rational and have equal absolute value, with each > -1/2. Then the electrostatic partner and OPUC satisfy the source first-order pairing on every compact interior subsequence. In particular the result holds for every three-simple-node weight with rational angle differences, and for three equal positive integer multiplicities. More generally, the following algebraic rigidity holds:

For distinct roots of unity a,b,c and roots of unity u,v,w, the quadratic or lower-degree polynomial
$$F(z)=u(z-b)(z-c)+v(z-c)(z-a)+w(z-a)(z-b)$$
has no multiple finite root except possibly at zero. If its quadratic discriminant vanishes, the node triangle is equilateral. The unit weights need not be the specific degree phases arising in OPUC.

## 1. Discriminant and a rational acute triangle

Write F=Az^2+Bz+C and set x=u(b-c), y=v(c-a), z_0=w(a-b). Direct expansion gives
$$B^2-4AC=x^2+y^2+z_0^2-2xy-2yz_0-2z_0x=(z_0-x-y)^2-4xy. \tag{1}$$
Suppose the discriminant is zero. All x,y,z_0 are nonzero. Choose X with X^2=x, Y=(z_0-x-y)/(2X), and Z=-X-Y. Equation (1) gives Y^2=y and Z^2=z_0. Thus X+Y+Z=0, with their lengths sqrt(|b-c|), sqrt(|c-a|), sqrt(|a-b|).

The chord lengths of the distinct circle points satisfy strict triangle inequalities, since the three distinct points are not collinear. Their square roots also satisfy strict triangle inequalities, and the squares of the new side lengths satisfy strict triangle inequalities; hence the triangle with oriented sides X,Y,Z is nondegenerate and acute (law of cosines).

Each of x/|x|, y/|y|, z_0/|z_0| is a root of unity: the argument of a nonzero chord between two roots of unity is a rational multiple of pi, and multiplication by u,v,w preserves that. The same holds for X/|X|, Y/|Y|, Z/|Z|. In particular the interior angles of the acute triangle are pi t_i, i=1,2,3, for rationals t_i strictly between 0 and 1/2, with sum t_i=1.

## 2. Every cyclotomic conjugate gives another acute triangle

Take a common cyclotomic field K containing the original nodes, weights, and roots of unity giving the directions of the ratios Y/X and Z/X. The ratios themselves belong to the initial cyclotomic field, because Y/X=(z_0-x-y)/(2x) and Z/X=-1-Y/X. Dividing by their direction roots of unity gives positive real elements of K. Complex conjugation commutes with every Galois automorphism of a cyclotomic field, so their images are real (possibly negative, but nonzero).

For any automorphism sigma_k of K, sending each root of unity to its k-th power (k coprime to a common order), choose X_k^2=sigma_k(x) and put Y_k=sigma_k(Y/X)X_k, Z_k=sigma_k(Z/X)X_k. The square relations and X_k+Y_k+Z_k=0 hold. Their squared lengths are again the three chord lengths of the distinct conjugated nodes, since the conjugated weights remain unit. Thus every such triangle is acute. The arguments of its side-direction ratios modulo pi are k times the original arguments modulo pi, because the nonzero real magnitudes have real conjugates. For an acute triangle these line angles uniquely determine the three interior angles as pi times ||k t_i||, where ||s|| is distance to the nearest integer. Hence
$$\sum_{i=1}^3 ||k t_i||=1 \tag{2}$$
for every unit k modulo the common order. The common order may be enlarged to contain all reduced angle denominators. Reduction of units modulo a multiple onto the units modulo a divisor is surjective, with equally sized fibers (CRT, or the prime-power case).

## 3. Primitive residue average

For n>=3 let
$$A(n)=\frac{1}{\phi(n)}\sum_{\substack{1\le k<n\\(k,n)=1}}||k/n||.$$
We prove A(n)<=1/3, equality only at n=3.

For odd n, Möbius inclusion-exclusion gives
$$\sum_{\substack{1\le k\le(n-1)/2\\(k,n)=1}} k
=\frac18\sum_{d|n}\mu(d)(n^2/d-d)
=\frac18\left(n\phi(n)-\prod_{p|n}(1-p)\right).$$
Indeed the sum of multiples of d in the half-interval is d times the triangular sum through (n/d-1)/2; n/d is odd. Doubling by symmetry and normalizing gives
$$A(n)=\frac14-\frac{(-1)^{\omega(n)}\operatorname{rad}(n)}{4n^2}.$$
For odd n>=5 this is strictly between 1/6 and 1/3, since rad(n)<=n. At n=3 it equals 1/3. If 4 divides n, the involution k->n/2-k preserves the reduced residues in the lower half and their distances add to 1/2, so A(n)=1/4. If n=2m with odd m>=3, adding 1/2 modulo one bijects the primitive fractions of denominator 2m with those of denominator m, changing distance to 1/2 minus the former distance. Thus A(2m)=1/2-A(m)<1/3.

Average (2) over the units of K's common order. Each t_i in lowest terms has denominator n_i>=3, and its numerator permutes the units modulo n_i. We obtain sum_i A(n_i)=1. The bound just proved forces n_i=3 for all i; acuteness then implies all t_i=1/3. Therefore the triangle X,Y,Z is equilateral. Its squared side lengths, the original three chord lengths, are equal, and the original nodes are equilateral.

If F has a repeated finite root r, it has degree two and F=A(z-r)^2 with A nonzero. Evaluation at the three equilateral nodes gives equal values of |F(a)|, |F(b)|, |F(c)| (the two incident chords have equal length and each weight has unit modulus). Hence |a-r|=|b-r|=|c-r|. The unique circumcenter of the noncollinear triangle a,b,c is zero. This proves r=0. Degree loss presents no counterexample: F is nonzero because its values at the three distinct nodes are nonzero.

## 4. Application to the actual OPUC and partner

Rotate the three nodes by a common unit scalar so all nodes are roots of unity. This is harmless for pairing: rotating the weight rotates monic OPUC roots, and the determinant partner roots as well (substitute the rotated variable into the source determinant; the resulting nonzero scalar is immaterial). For rational exponents and rational node angles, the phases vartheta_j of MFS Theorem 1(i) are roots of unity. Indeed MFS (38)–(39) define these as the regularized values of the scattering function at the nodes; on arcs its boundary phase is that of f/overline f. Each factor 1-overline{a_i}a_j, i != j, has argument a rational multiple of pi, and the one-sided phase of the vanishing factor at its own node is +/- pi/2. Multiplying these arguments by the rational exponents (and the regularization factors exp(+/- pi i alpha_j)) yields roots of unity. For exponent one this fact also follows directly from the exact finite interpolation and needs no phase-constant identification.

Along any convergent degree-phase subsequence, the phase polynomial Q f F in (4) of [the all-real-exponent cluster theorem](real-exponent-cluster-agent34.md) is, up to a nonzero common scalar, of the quadratic form here: the residue weights alpha_j vartheta_j a_j^{n+1} all have the same modulus, and their normalized phases (including the exponent signs) are roots of unity. The phases run through a finite set because the nodes are roots of unity. Consequently every possible limit polynomial has simple nonzero finite roots. The convergence and Rouché counts in that theorem rule out two OPUC roots tending to a common nonzero disk point, even without the O(1/n) separation condition. The corrected criterion then proves first-order pairing. Collisions at zero are harmless. This does not claim that unequal absolute rational exponents or four or more nodes have the same rigidity.

## 5. Formal support and limitations

[OrivePeriodic34.lean](OrivePeriodic34.lean), blob ded36f8848c6891fb079f48a7555e008d99578b1, kernel checked on Lean 4.36.0-rc2 with eight declarations and only propext, Classical.choice, Quot.sound. These establish the exact discriminant identity over generic commutative rings, square-root triangle relation over a field with 2 != 0, arithmetic bounds and equality argument for the primitive means, and the odd-divisor term. Cyclotomic Galois conjugacy, geometry, inclusion-exclusion and the source asymptotics are the mathematical proof above, not fully Lean formalized. The all-real-exponent theorem is an explicit new dependency awaiting independent review; the exponent-one consequence can instead use A105's exact finite low-block expansion and accepted companion. This proof closes the equal-modulus three-node periodic lane; it is not a disproof of the original conjecture by itself. Independent review and scoped priority checks pending.
