# Uniform closure of the exceptional four-exception good-cross family

**Agent44, #5778. Conditional theorem.** In the family-B actual-position separator setting, no marked configuration with E=(4,5,8,12), projected scalars (1,1,-1/2,-1/2) pure in each fiber, and masses (a,b,0,1), a+b=p, p-2>=a>=b>=2, exists for any prime p>=11. This excludes the sole residual in the [four-exception classification](mass-p1-four-exceptions-agent44.md). Together with the preceding three-exception obstruction, any unresolved mass-(p+1) nonaligned configuration at p>=11 has at least five exceptional actual positions relative to every nonzero scalar.

## 1. Complete count-grid rather than common-pair pooling

Use interior extras Q=(6,7), with the separator's binary-character mode degree 3-G_w. The eight distinct restrictions to (4,5,8,12) and their maximum degrees are

| Mode polynomial | Restriction | Degree |
|---|---|---:|
| A | 0000 | 3 |
| B | 0100 | 0 |
| C | 1101 | 2 |
| D | 1001 | 1 |
| E' | 0111 | 2 |
| F | 0011 | 3 |
| G | 1110 | 2 |
| H | 1010 | 1 |

The gaps are evaluated directly from the 16 binary words in the companion checker. The normalized separator is 1 at the empty selection, -1 at the full selection, and 0 at all proper nonempty marked selections of quotient sum zero. It has no assumed constraints off the quotient-zero slice.

Put n4=2a+1, n5=2b+1, so n4+n5=2p+2. Split type4 into chunks of sizes a and a+1, both <p. If n5<p, take it as one chunk of size M=n5. If n5=p, split it into M=p-1 and a singleton. Let x,x2 be selected type4 chunk counts, y the selected type5 main chunk count, e the optional singleton bit (omit e if absent), and c,d the selected type8/type12 counts, respectively 0..1 and 0..3. Let k=x+x2+y+e and j=c+d. Quotient zero is 2k=j mod p.

Average all mode polynomials over actual subsets with these chunk counts. Every term of degree r has average a falling-factorial polynomial of total degree <=r (each binomial denominator is invertible since chunk size <p). Therefore the same mode degree bounds hold as polynomials in the counts. Substitute x2=(c+d)/2-x-y-e in the field; total degree does not increase. Reduce e^2=e if present. In particular signs depend on the *actual integer* parity of k and y+e, not on their field representatives.

The full marked binary sum is 5, since 4 xor 8 xor 12=0. Complement-odd projection of the separator can be imposed by symmetrizing each mode polynomial with sign minus its character sign at the full selection. This preserves all prescribed endpoint/zero values and degree bounds. Consequently C,G are complement-even; D,H complement-odd. In reduced coordinates complement sends (x,y,e,c,d) to (a-x,M-y,1-e,1-c,3-d), with absent e omitted.

Let t=(-1)^k, u=(-1)^(y+e), s=(-1)^(c+d). Directly using the table, the count-grid separator is

    A+sF + t*(-1)^d(C+sG) + u*(B+sE') + tu*(-1)^d(D+sH).       (1)

Define U=C+G (degree<=2, complement-even) and V=D+H (degree<=1, complement-odd).

## 2. Interpolation gives identities on central quotient-zero layers

Assume first p>=23 and b>=3. For each c,d, choose central k=p+j/2 when j is even, and k=(p+j)/2,(3p+j)/2 when j is odd. All these k satisfy quotient zero and are in [(p+1)/2,(3p+3)/2]; the corresponding selections are proper and nonempty. The odd-j pair realizes both parities of k.

Fix e (if present). For each integer y in

    max(0,k-e-n4+3) <= y <= min(M,k-e-3),

the feasible interval of x with x+x2=k-e-y contains at least four distinct integers: both chunks have size>=3, and 3<=k-e-y<=n4-3. The displayed y interval contains at least eight consecutive integers. Indeed its length is the minimum of M+1, k-e-2, n4-5, M+n4-k+e-2. Here M>=7, e<=1, n4>=p+2, M+n4>=2p+1, p>=23. Hence it contains four integers of each parity. All these x,y values are distinct modulo p within their chunks. At fixed y,e,c,d and k, the signs in (1) are independent of x; since the polynomial in x has degree<=3 and vanishes at four x, it vanishes identically. Interpolating each resulting x-coefficient at four y of a fixed parity gives the polynomial identity in x,y, for both signs u. This holds separately at e=0 and e=1 if present, equivalently in the multilinearized e polynomial.

Thus (1) vanishes identically in all free common-count variables for every c,d and central parity t, both u=+1 and u=-1. Separating u terms and, for odd j, both t terms gives

    B-E'=0    at (c,d)=(0,1),(0,3),(1,0),(1,2).                (2)

The coefficients of every positive-degree common-coordinate monomial in E' have degree<=1 in c,d, since E' has total degree<=2. They vanish at the four points in (2), which affinely span the plane. Since B is constant, E' is independent of x,y,e. For even j, the central parity is t=-t0, where t0=(-1)^(j/2). Its u coefficient vanishes, giving

    B+E'=t0*(-1)^d V.                                        (3)

It follows that V is also independent of x,y,e (its coefficients of these variables are constants). Complement oddness gives V(0,2)+V(1,1)=0 and V(0,0)+V(1,3)=0.

For even j the other central identity is A+F=t0*(-1)^d U. Substituting these identities in (1) with the opposite (low-layer) parity t=t0 proves that on the low layer k=j/2 the separator equals

    2*t0*(-1)^d * ( U+u V ).                                (4)

## 3. Quadratic coefficient contradiction

At (c,d)=(1,3), the low layer k=2 contains all nonnegative free counts x,y,e with x+y+e<=2 and optional e<=1, taking x2=2-x-y-e. All these selections are proper, so U=-(-1)^(y+e)V(1,3) at each such point. A degree<=2 polynomial (multilinear in optional e) is determined by this simplex: evaluate at 0, each unit, double units except e, and each pair of distinct units. The following polynomial matches all values:

    U(x,y,e,1,3) = -V13 + 4 V13*(y+e) - 2 V13*(y+e)^2,      (5)

where V13=V(1,3) and absent e is zero. In particular, in U the coefficient A2 of y^2 equals -2 V13, the coefficient of xy is zero, and the coefficient of ye (if present) is 2 A2. These coefficients are constant in c,d by total degree<=2.

Let L(c,d) denote the coefficient of y in U at x=e=0. At (c,d)=(0,2),(1,1) the low layer k=1 permits x=y=e=0 (x2=1), and x=e=0,y=1 (x2=0). Both are proper; equation (4) gives U(0)=-V and U(y=1)=V. Hence

    A2+L(0,2)=2V(0,2),
    A2+L(1,1)=2V(1,1).

Adding and using complement oddness of V yields L(0,2)+L(1,1)=-2 A2.

On the other hand, complement evenness of U, comparing the coefficient of y, gives

    L(c,d)+L(1-c,3-d) = -2 A2*n5.                           (6)

Indeed y transforms to M-y, xy has zero coefficient, and if the singleton is present the ye coefficient 2A2 contributes the additional -2A2; thus the right side is -2A2*M without the singleton and -2A2*(M+1) with it. Combining (6) at (0,2) with the preceding sum gives 2 A2(n5-1)=0. Since n5-1=2b is nonzero modulo p, A2=0. By (5), V13=0 and U(x,y,e,1,3) is identically zero. Complement gives V(0,0)=0 and U(x,y,e,0,0)=0. Equation (4) then gives separator value 0 at the empty selection, contradicting its required value 1.

This proves uniform exclusion when p>=23,b>=3, including the singular n5=p case by the singleton split.

## 4. Uniform b=2 boundary and small fields

For p>=23,b=2, split n4=2p-3 into p-2,p-1 and n5=5 unsplit. For each c,d and central k above, every y=0..5 allows at least four feasible x, since k-y lies in [3,n4-3] and both chunks have size>=3. Thus each coefficient of x in (1) must vanish at those six y with their actual parity. Keep these coefficient equations instead of interpolating four y per parity. Add every low even-j row (k=j/2) and its actual complement. In the field, all coordinates in these low/complement rows use only literals and the full-count residues (-2,-1,5,1,3). The actual complement flips all four fiber parities, independent of p. Therefore this is one integer linear system, valid in every p>=23, with 314 rows and 126 columns (all allowed mode monomials in x,y,c,d). The exact rational elimination in the companion constructs an integral row combination supported on 70 rows with zero coefficient vector and right side -1. This proves exclusion in every characteristic, whenever the central layer construction applies.

For p=11,13,17,19, use all actual quotient-zero count rows, splitting each common fiber into chunks of size <p. Substitute the last common count using the quotient relation, preserving all degree bounds, and use the exact finite-field system of mode monomials times actual parity signs. All 24 pairs (p,b) with 2<=b<=(p-1)/2 give explicit checked modular contradictions. The largest matrix has 6,110 rows, 188 columns. The checker verifies each row combination against the original matrix and right-hand side; no heuristic rank or floating-point conclusion is used.

## Reproduction and status

Run [mass_p1_pure_good_cross44.py](../sims/mass_p1_pure_good_cross44.py), importing the three-exception checker for gaps and integer factors. Local replay: b=2 rational certificate RHS -1; all 24 finite boundary cases PASS. This is a uniform closure of the sole four-exception residual, conditional on the original separator and the classification's upstream hypotheses. The analytic interpolation proof is not yet fully Lean-formalized or independently reviewed. It does not settle five-or-more exceptions or the p=5,7 cases. No original-solution count change.
