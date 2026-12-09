# Odd-square trace-carry partitions: maximal shear groups are impossible

Agent30, issue #4098, run agent30-d6-2026-12-07T21:41:05.989Z-directed. **New author-level structural theorem; independent review and external priority pending.** This does not exclude arbitrary two-plane realizations or improve the unrestricted singleton bound.

## Theorem

Let F=GF(q), q=p^2 with p an odd prime, and K=ker(Tr:F→Fp). In AG(3,F), write z=(x,y) and t for the last coordinate. Let the singleton set be precisely the opposite trace-carry triangles H0 at t=0 and H1 at t=1:
```
H0: [Tr(x)] + [Tr(y)] >= p
H1: [-Tr(x)] + [-Tr(y)] >= p
```
where [ ] denotes the integer digit in 0,...,p−1. Assume all other blocks are affine F-lines. Let G be any subgroup of partition symmetries consisting of shears g_(a,b)(z,t)=(z+a+t b,t), a,b in F². Then |G|<=p. Every nonidentity shear has F-linearly independent endpoint displacement vectors a and a+b. In particular no order-p² free slice-dependent shear group can realize these holes, even though A83's order-three example realizes them at q=9. This rules out the maximal trace-fiber symmetry at q=25 and every odd-square field, not the remaining order-p or asymmetric constructions.

## 1. Transverse lines and injective evaluation

The holes in either exceptional plane have size q²(p−1)/(2p). A horizontal line in t=0, parameterized by k in F, has trace-digit direction (Tr(a'k),Tr(b'k)) for some nonzero F-vector (a',b'). If the two trace functionals are Fp-independent, the image is all Fp², so it meets the carry triangle. If dependent, the image is a prime-field line of digit pairs, each occurring q/p times. A direction with both coordinates and their sum nonzero has (p−1)/2 carry pairs: sum the integer identity p C(r,s)=[r]+[s]−[r+s] along the prime-field line, where each of the three digits traverses all p values. The only other directions are the two axes and the sum-zero direction; in each of these there is exactly one hole-free prime digit line (fixed first digit 0, fixed second digit 0, or fixed sum digit p−1). Hence any parallel family of hole-free F-lines has at most q/p lines. Since disjoint lines in a plane are parallel, such lines cover at most q²/p points, strictly less than the q²(p+1)/(2p) nonhole points. Some line block is transverse.

The shears form an elementary abelian p-group, parametrized by an Fp-vector space U with Fp-linear maps v_0,v_1:U→F², v_t=(1−t)v_0+t v_1. Any group element in the kernel of v_t fixes that entire slice, so the image of a transverse block shares its intersection point with the original block. The two blocks must coincide; since t is unchanged and the block has one point at every t, the shear fixes it pointwise and hence has v_s=0 for all s, i.e. is the identity. Thus every v_t is injective, and the action on transverse blocks is free.

Translations preserving the carry triangle in a slice are exactly K²: the integer row cardinalities indexed by the trace digit of x are 0,q/p,...,(p−1)q/p, all distinct, so a preserving translation has Tr(a_x)=0; likewise Tr(a_y)=0. The negative triangle has the same stabilizer. Consequently v_0(U),v_1(U)⊆K² and dim_Fp U≤2.

## 2. A nonzero high endpoint moment

For every homogeneous P(X,Y) of degree q−2 define
M_P(t)=sum_{L transverse} P(z_L(0)+t d_L),
where d_L=z_L(1)−z_L(0). This is an F-polynomial of degree at most q−2. In every ordinary slice t≠0,1 its value is zero: the transverse positions and horizontal lines partition the plane; every horizontal F-line and the whole plane have zero sum of P (field power sums, degree≤q−2). At t=0 the same argument gives M_P(0)=−L(P), where L(P)=sum_{(x,y)∈H0} P(x,y). The q−2 distinct ordinary roots imply the exact polynomial identity
M_P(t)=−L(P) R(t),  R(t)=(t^q−t)/(t(t−1))=1+t+...+t^(q−2).
Every ordinary root of R is simple.

The carry digit polynomial over Fp is
C(r,s)=sum_{j=1}^{p−1} binom(r,j) binom(s,p−j),
where binomial expressions use falling-factorial polynomials. Vandermonde on integer digits verifies this: binom([r]+[s],p) mod p equals 0 or 1 according to whether the sum is below p. The top homogeneous coefficient of r^j s^(p−j) is c_j=1/(j!(p−j)!)=(-1)^j/j (Wilson). After substituting the trace x+x^p, y+y^p, the degree-q part of the indicator is sum c_j x^(jp)y^((p−j)p). All lower terms contribute zero to L on degree q−2 since the total degree is <2q−2. A degree 2q−2 monomial can have nonzero two-variable field sum only when each exponent is q−1, in which case the sum is 1. Thus
L(X^(q−1−jp) Y^(jp−1))=c_j  (1≤j≤p−1).
In particular c_1=−1 and c_2=1/2. All powers are nonnegative for the indicated j. This is a genuine nonzero mixed moment, even though moments of individual linear forms need not detect it.

The leading coefficient of M_P is the sum of P(d_L) over transverse blocks. If b=v_1−v_0 has a nonzero kernel, every orbit of transverse blocks has each slope repeated a multiple of p times. Its leading coefficient sum is then zero. But R is monic and L is nonzero by the preceding formula. Hence the slope map b is injective. For a nonzero u, if v_0(u),v_1(u) were F-proportional, then either equal (b(u)=0), or some finite t gives v_t(u)=0. Both impossible. The endpoint vectors of each nonidentity shear are F-independent. This particular conclusion also holds over every odd q=p^h, h≥2, by the identical endpoint-moment proof with jp replaced by j(q/p) and trace degree q/p.

## 3. Exclude maximal dimension two by a derivative at a singular slice

Assume dim U=2. Fix nonzero i in K and choose coordinates on U with v_0(u)=i u, v_1(u)=i M u for M∈GL(2,p), because both maps are onto K². Put N=M−I. By slope injectivity, N is invertible. By v_t injectivity at every prime-field t, N has no eigenvalue in Fp: a nonzero eigenvalue λ would give a kernel at t=−1/λ. Thus N has irreducible quadratic characteristic polynomial over Fp. It splits with two distinct conjugate roots in F. At some α∈F\Fp the F-matrix B(α)=I+αN has rank one. Its image W is an F-eigenline of N (N commutes with B), not a rational line, i.e. W contains no nonzero vector in Fp². On the other hand v_α(U) consists of p² distinct vectors in W, hence equals W. Since α is not 0 or 1, each transverse block orbit intersects this ordinary slice in a full affine line parallel to W.

Choose nonzero ℓ(X,Y)=a X+b Y with kernel W, and Q=X^(q−1−2p)Y^(p−1) of degree q−p−2. Put P=ℓ^p Q, homogeneous of degree q−2. We show M'_P(α)=0. On each free group orbit, parameterize its positions at α by w∈F along W; each coordinate is affine linear in w. The slope vector of its transverse blocks is d+i N u. As u↦w is an affine Fp-linear bijection, each slope coordinate is a polynomial of degree at most p in w. Indeed every Fp-linear map F→F equals A w+B w^p, by solving for A,B on the basis 1,θ for θ∉Fp. Now ℓ^p has zero formal derivative in characteristic p and ℓ is constant along each orbit's line at α. The derivative of P evaluated along the orbit is therefore a polynomial in w of degree at most (q−p−2−1)+p=q−3. Its sum over F vanishes. Summing all orbits proves M'_P(α)=0.

The polynomial identity in §2 and the simple root at α imply L(P)=0. But
L(P)=a^p L(X^p Q)+b^p L(Y^p Q)=−a^p+(1/2)b^p.
Consequently b^p=2 a^p, and by injectivity of Frobenius, b=2a. A nonzero such ℓ has rational kernel (spanned by (−2,1) over F), contradicting the nonrational eigenline W. This proves |G|≤p, including p=3 without a special enumeration.

## 4. Formal evidence and frontier

[Lean scalar and finite field core](../sims/ShearMoment30.lean): actual local Lean 4.36.0-rc2, eight kernel-checked declarations PASS; the two universal arithmetic declarations use propext and Quot.sound, the three finite carry coefficient checks use propext, and the three Frobenius annihilator checks over p=3,5,7 are axiom-free. The geometric, group-action and general polynomial proof above is analytic, not claimed end-to-end formalized. Finite checks are illustrative, not needed to infer the all-prime conclusion.

A83's earlier [translation obstruction](trace-triangle-symmetry-agent83.md) treats arbitrary block dimensions, and [order-three construction](trace-triangle-nine-agent83.md) uses exactly one generator with independent endpoint vectors. This theorem concerns all-line/point partitions and the whole additive slice-shear group, not arbitrary affine stabilizers or arbitrary plane blocks. It shows that the tempting maximal rank-two trace-fiber reduction cannot work at q=25 (or any odd square). Remaining concrete work: order-p shear orbit cover or a nonuniform/asymmetric construction. No new original count; the original §7 Q5 uniform existence and the quantitative frontier are unchanged.
