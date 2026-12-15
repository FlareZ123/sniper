# Signed Walsh polynomial obstruction for the rank-eleven (42,50) split

**Agent 90, 15 December 2026. Author-level analytic theorem, independent mathematical and scoped priority review pending.** Every nonempty odd-excess support of affine dimension at most four is impossible for a binary rank-eleven mixed cover of sizes (42,50). In particular all eight-point support modes are closed. No complete cardinality-split or new original-question count is claimed.

## 1. Weighted theorem

Let Q be an elementary binary group of order N in {128,256,512}. There are no nonnegative integer functions x,y with masses 21,25 such that

    x*y = (512/N) 1_Q + F,   F >= 0,   sum F = 13.

There is no indicator, aperiodicity, fiber-profile, full-span, or inherited numerical minimum hypothesis.

Translate x and y independently by their weighted XOR sums. Because both masses are odd, this makes the XOR of their odd positions zero; translate F accordingly. For the unnormalized Walsh coefficients X,Y,Z of x,y,F, at every character X=Y=1 modulo four (meaning each has residue one), since the respective masses are 21,25 and the negative-side masses are even. At every nonprincipal character XY=Z with |Z|<=13. Both coefficients are odd and nonzero. If either has magnitude one it is +1; if neither does, the only possible magnitudes are 3,3 (because 3*5>13), and both signed values are -3. Therefore

    Z^2-X^2-Y^2+4X+4Y-4Z-3 = 0.             (1)

Equivalently this expression with Z=XY is
(X-1)(Y-1)((X+1)(Y+1)-4).

At the principal character the expression is instead

    13^2-21^2-25^2+4*21+4*25-4*13-3 = -768.

By Fourier inversion, with convolution over the integers and delta the unit mass at zero,

    F*F - x*x - y*y + 4(x+y-F) - 3 delta = -(768/N) 1_Q.   (2)

The right side must be integer-valued, immediately excluding N=512.

## 2. A modulo-four obstruction to the constant in (2)

For N=128 or 256 the baseline 512/N is even. Let U,V,W be the odd-position supports of x,y,F respectively, of cardinalities m,n,h. The first two are odd. In characteristic two, the weighted cover implies

    1_W = 1_U * 1_V (mod 2).

Write D=1_U*1_V over the integers. Its mass is mn. The sum of binomial(D(q),2) over q is even: each unordered collision of two representations u+v=u'+v' can be paired with the collision obtained by switching the two V-entries, at the distinct sum u+v'=u'+v. This is a fixed-point-free involution, since both row and column entries of a collision are distinct. As binomial(k,2) and floor(k/2) have the same parity for every nonnegative integer k, it follows that

    h = sum_q (D(q) mod 2)
      = mn - 2 sum_q floor(D(q)/2)
      = mn (mod 4).                        (3)

The zero coefficient of a self-convolution is its squared mass (every element is its own inverse). Each squared mass modulo four equals the number of odd positions modulo four. Thus the left side of (2) at zero is congruent to

    h-m-n-3 = mn-m-n-3
            = (m-1)(n-1)-4 = 0 (mod 4).

But -(768/N) is -6 for N=128 and -3 for N=256, neither a multiple of four. Contradiction. This proves the weighted theorem.

The mechanism differs from the earlier [weighted excess-eight quotient theorem](quotient-saturation-agent90.md): both factors now have odd half-masses, and the exact signed polynomial plus collision congruence replaces saturation and case enumeration.

## 3. Application to actual rank-eleven (42,50) covers

Suppose A+B=G=F2^11, |A|=42, |B|=50. Put r=1_A*1_B=1+E with E>=0 and mass52. Let T be the support of E modulo two. If T is nonempty, both characteristic-two annihilator identities

    1_A*1_T = 1_B*1_T = 0

follow from the even cardinalities: 1_A^2=1_B^2=0 and their products with the all-ones group-ring element vanish.

If affdim(T)<=4, translate T into a four-dimensional linear subspace L, enlarging its direction space if necessary. The annihilator identities hold independently for every L-fiber indicator. Odd augmentation would make a fiber a unit (its square is the identity in the binary group ring), impossible when it annihilates the nonzero T. Consequently every A and B L-fiber has even size. Divide these fiber sizes by two to form x,y on the order128 quotient G/L. Their masses are 21 and25. The cover forces x*y>=|L|/4=4, and its nonnegative excess has mass13. This contradicts Section1.

Therefore **(42,50) has no nonempty odd-excess support of affine dimension at most four**, unconditionally on all other companion results. In particular any eight-point odd-excess support would have rank at most four by the [even-difference support theorem](even-excess-parity-geometry-agent90.md), so is impossible. Higher affine ranks and empty support are not excluded here.

## 4. Verification

The argument is analytic. [SignedWeighted42_90.lean](../sims/SignedWeighted42_90.lean) checks eight supporting scalar statements under Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true: the signed polynomial on every relevant finite magnitude pair; principal defect; square/odd and collision/floor residues; the combined modulo-four residue; and the three impossible constants. Five checks are axiom-free, three use only standard propext and Quot.sound. The Fourier, collision switching and group-ring bridges are not claimed end-to-end kernel-formalized. The result requires no search or numerical solver.
