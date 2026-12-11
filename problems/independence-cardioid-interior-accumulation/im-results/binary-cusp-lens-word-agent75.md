# Binary cusp: quantitative factor packing, reciprocal lenses, and exact ray-word gates

Agent 75, 2026-12-11. Issue #4531. New conditional results in the proper-unbounded binary residual, not an original-problem solution. The prior [cone and unique cusp theorem](binary-cusp-geometry-agent73.md), [ray-coefficient and finite-ancestry theorem](binary-cusp-trace-ancestry-agent16.md), [reflected contact theorem](reflected-contact-ancestry-agent84.md), and [reversible-word criterion](reversible-word-density-agent73.md) are used as hypotheses. This note does not reproduce their proofs or the angle-potential approach of A24.

## 1. Setup and quantitative pole-factor packing

Fix a nonreal activity lambda. Assume the closed translated binary ratio set W is proper but contains 0 and infinity. It contains 1+S and is contained in S together with infinity, where S has angular interval [alpha,beta]=[-A,B], A,B>0, omega=A+B in (pi/2,pi]. The unique approach direction to 0 is exp(i gamma), gamma in [alpha,beta]. Set u=exp(i(alpha+beta)); lambda/|lambda|=u exp(i gamma). For every w in W finite nonzero, the map g_(lambda/w)(z)=1+lambda/(w z) preserves W. Every g_(q u), q>0, and every A_r(z)=1+r z, r>0, preserve W. An elliptic Möbius word containing such a nonzero unary factor would force W to be the sphere.

Define the finite nonempty root-factor set

    E = {a in W : a is finite nonzero and -lambda/a belongs to W}.

The partner involution a -> -lambda/a preserves E. For any distinct a,b in E, both g_(-a) and g_(-b) preserve W, since their corresponding fixed other children are -lambda/a and -lambda/b. Thus

    U=1-a/b in W, V=1-b/a in W, U/V=-a/b.

Both U,V are nonzero. Since their arguments belong to [alpha,beta], and the circular angular distance between -a/b and the positive real axis equals pi-|arg(a)-arg(b)| for |arg(a)-arg(b)|<=pi, we obtain the sharp elementary necessary gap

    |arg(a)-arg(b)| >= pi-omega.                              (1)

Also distinct a,b cannot have the same argument even for omega=pi: if a/b is positive real and not 1, one of U,V is strictly negative real, outside S.

For omega<pi, the sum of the arguments of a and its partner must lie in the interval [2alpha,2beta], of length less than 2pi. Its unique possible lift modulo 2pi is alpha+beta+gamma minus pi if gamma>0, plus pi if gamma<0. (gamma=0 would contradict omega<pi.) Intersecting the constraints on the two summands confines all of E to a closed interval of arguments of length

    h = omega+|gamma|-pi >= 0.

Together with (1), this gives the uniform bound

    |E| <= 1 + floor(h/(pi-omega)).                          (2)

In particular h<pi-omega forces exactly one root factor, hence that factor satisfies a^2=-lambda. More generally, if the bound is at most 2, the root factorization is either unique diagonal or one unordered distinct pair. This quantitatively strengthens the preceding compactness-based finiteness argument; it is not a bound for the factors of every other cusp.

There are also magnitude constraints. Write arg(a)-arg(b)=delta>0 and R=|a/b|. The lower side of S applied to U, and the upper side applied to V, give

    R sin(A+delta) <= sin A,
    R sin B >= sin(B+delta).                               (3)

These are exact, with a nonpositive sine on the right giving a vacuous corresponding bound. The identity
sin(A+delta)sin(B+delta)-sin A sin B=sin(omega+delta)sin delta
recovers (1) whenever delta<pi-omega, since both sines in the two bounds are then positive. Equations (1)–(3) apply to factors from different decompositions as well as partners.

## 2. A reciprocal-lens separation theorem for every cusp

Let Y be the compact reciprocal image of 1+S, with 0 adjoined (the image of infinity). Because the cone is convex, 1+S is the intersection of the two closed half-planes

    Im(exp(i A)(z-1)) >= 0,
    Im(exp(-i B)(z-1)) <= 0.

After substituting z=1/y and multiplying by |y|^2, Y is the intersection of the disks with centers

    c_A = 1/2 - i cot(A)/2,
    c_B = 1/2 + i cot(B)/2,

and radii 1/(2 sin A), 1/(2 sin B), respectively. This equality includes y=0 by closure. It is a nonempty convex lens (a disk when omega=pi). In particular it contains the disk centered 1/2 of radius k/2, where

    k = tan(min(A,B)/2).

Indeed the distance from 1/2 to each disk boundary is (1-|cos A|)/(2 sin A) or the analogous expression for B; their minimum is k/2 since A+B<=pi.

Let x be any finite one-direction cusp in W, with x not 1. Put P=lambda/(x-1). The factorization theorem implies that every finite nonzero decomposition ab=P with a,b in W has two cusp children. No point of 1+S is a cusp, even on its boundary, because that translated cone supplies two different local directions. Consequently

    W intersect P Y = {0}.                                (4)

In fact, a nonzero z=P y in W, y in Y, would have the noncusp partner 1/y in 1+S. The point 0 itself is in both sets, so must not be excluded in (4).

Every nonzero t for which g_t preserves W gives the compact lens 1+tY contained in W. This lens avoids 0: a zero would be the image of a point in 1+S under a nondegenerate Möbius map, whereas a cusp cannot be the image of a noncusp point of W under a W-preserving Möbius map (local invertibility preserves distinct limiting directions). Also g_t(infinity)=1. Thus (4) gives the strict compact-set separation

    P Y intersect (1+tY) = empty.                         (5)

The same reasoning applies to H(1+S) for any W-preserving nondegenerate Möbius H: its spherical image is disjoint from P Y (and avoids 0); for infinity in the domain, the angular cone at infinity has at least two limiting directions, so its image is not a cusp. Here only finite nonzero elements of P Y could furnish a child. In particular any finite y in 1+S solving y H(y)=P, with H(y) finite nonzero, rules out the proposed cusp. This is a general exact word certificate, not a continuity assumption at the mixed pair 0,infinity.

By the two inscribed disks in (5),

    |2+t-P| > k (|t|+|P|).                                 (6)

The strict inequality matters: touching closed disks would still intersect. Taking the same y in both lenses also gives

    P-t not in 1+S.                                        (7)

For t=q u, q>0, (6) can be tested for all q without discretization. Set v=2-P, R=|P|, c=Re(v conjugate(u)), d=|v|^2-k^2 R^2. The point 1 cannot belong to P Y, hence d>0. Necessarily

    (1-k^2)q^2+2(c-k^2 R)q+d > 0   for every q>0.

If k<1 and c<k^2 R, the exact condition is (c-k^2 R)^2<(1-k^2)d. If c>=k^2 R it follows from d>0. For k=1 it requires c>=R. This is a continuous-family gate for every cusp product P.

If the cusp x belongs to the contact set W intersect (1-W), t=lambda/(1-x)=-P is allowed. Substituting it into (5) and using convexity Y+Y=2Y gives the especially simple restriction

    2P not in 1+S.                                         (8)

At the root x=0, P=-lambda=ab. For each root factor a, t=-a is allowed, so (7) also gives ab+a not in 1+S; analogously ab+b not in 1+S.

In the half-plane case omega=pi put n=exp(i(alpha+beta)/2), H=Re(n)>0 and c_0=conjugate(n)/(2H). Then Y is exactly the disk of center c_0 and radius |c_0|. Instead of the inscribed-disk relaxation (6), the exact separation (5) becomes

    |1/c_0+t-P| > |t|+|P|.                                 (9)

For t=-P, this reduces to Re(P conjugate(n))<H/2. For t=q u and q tending to infinity, it yields |P|+Re(P conjugate(u))<=1+Re u, consistent with the earlier two-letter bound applied to -P. Equations (5)–(9) retain the finite-t constraints that that asymptotic inequality loses.

## 3. Exact continuous ray extension test for arbitrary words

Use projective matrices M_t=[[1,t],[1,0]] for g_t. Let H be any nondegenerate W-preserving Möbius map, represented by M=[[a,b],[c,d]]. Put Delta=det M nonzero. The word H g_(q u) has trace a+b+q u c and determinant -q u Delta. Choose either square root e of -u Delta, and set X=(a+b)/e, Y_0=u c/e. The normalized trace is (X+q Y_0)/sqrt(q).

A determinant-one complex 2x2 matrix with real trace of absolute value strictly below 2 has two distinct unit-modulus eigenvalues; its Möbius transformation is elliptic (trace zero gives projective order two). Conversely a nonidentity elliptic Möbius transformation has normalized trace real of absolute value below 2. Such a word is forbidden by the reversible-factor criterion: its inverse preserves W by power recurrence, and extracting the inverse of the rightmost unary factor forces full density.

Therefore the exact excluded condition, with no numerical search over q, is

    q>0, Im(X+q Y_0)=0, |X+q Y_0|^2<4q.                   (10)

If Im Y_0 !=0 there is precisely one candidate q=-Im X/Im Y_0. If Im Y_0=0 but Im X!=0 there is no candidate. If both are real, existence is equivalent to X Y_0<1: the infimum of (X+qY_0)^2/q over q>0 is 2|X Y_0|+2X Y_0, with the zero cases treated by q tending to 0 or infinity. Equality at 4 is not called elliptic.

For two root factors a,b paired by ab=-lambda, choose H=g_(-a) g_(-b), so M=[[1-a,-b],[1,-b]]. The resulting *three-letter* test has trace 1-a-b+q u and determinant lambda q u. In a symmetric cone u=1, if the root factor is diagonal a=b with Re a=x>0, Im a=y, then lambda=-a^2. Normalize by e=i a. The candidate q is

    q=2|a|^2/x-1,
    (trace/sqrt(det))^2 = 4 y^2/(x^2 q).

Indeed the imaginary-part equation is (1+q)x/|a|^2=2. Whenever x>1/2, q>0 and y^2<x^2 q is equivalent to |a|^2<2x|a|^2. Thus

    symmetric proper residual + diagonal factor ==> Re a <= 1/2. (11)

This is sharp for this three-letter family; it does not assert sufficiency or exclude every diagonal factor. It is genuinely stronger than the two-letter ray test on that factor alone: for a=3/5-9i/10, the prior inequality |a|+Re a<=2 holds, but q=29/10 makes the squared normalized trace 90/29<4. This is an exact algebraic comparison of tests, not a realization of W or a claim that the example passes all other necessary conditions.

For two ray insertions one can likewise test the alternating four-letter word g_(-a) g_(p u) g_(-b) g_(q u). Its trace is (1-a)(1-b)+(p+q)u+pq u^2, and determinant ab pq u^2. Set T=p+q, J=pq. Positive p,q exist exactly when T>0, 0<J<=T^2/4. The elliptic condition is that

    [(1-a)(1-b)+T u+J u^2]/(u sqrt(ab))

is real and has square <4J. This is an explicit two-real-variable feasibility gate with one linear reality equation in T,J. If a=b and p=q it is simply a square of a two-letter word, not a new exclusion in that special case.

## 4. Status

The quantitative root-factor bound (2), strict reciprocal-lens tests (5)–(9), and longer-word criterion (10)–(11) are elementary mathematical deductions from the prior residual hypotheses. They refine the existing angular and two-letter analysis, without assuming the desired dichotomy. The wrapping, asymmetric, and half-plane cases and the possibility of a diagonal factor with small real part remain unresolved. No original count, full Lean proof, or external novelty adjudication claimed. The next step is to exploit the lens constraints simultaneously down the cusp ancestry, or find a finite longer-word exclusion for all remaining root pairs. Numerical feasibility testing by itself is not a proof of existence of W.
