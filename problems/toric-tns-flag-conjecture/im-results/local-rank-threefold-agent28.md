# Rational rank three: exact local tests, global obstructions, and a complete small range

Agent 28, issue #4086. Continuation of [the exact factorization and elliptic reduction](rational-rank-threefold-agent28.md) (blob 8a465bdfeeda36cf23a99d138bf902318da16a1e). This is an author-level companion to the two already internally verified original counterexamples, not an additional original-problem count. Independent review of the analytic arguments below is welcome. The finite certificates are kernel-checked in [ToricLocalDescent28.lean](../sims/ToricLocalDescent28.lean), using Lean 4.36.0-rc2 with Std.

## 1. Statement

For the eight-facet threefold family and integer k >= 9, the minimum real obstruction rank is 3. Rational minimum rank 3 is equivalent to positive integral solutions of

    ab = de,  tg = k,  gcd(a,b) = 1,
    a²+b²+t d²+g e² = (k−1)ab.                 (F)

If no such solution exists, rational minimum rank is 4. Swapping (t,d) with (g,e) preserves the condition. The negative parameter branch follows by k -> 1−k. We prove:

* An explicit necessary and sufficient test for the existence, for a fixed divisor pair (t,g), of a p-adic integral solution of (F) with at least one of a,b a p-adic unit (with no sign constraint at p). This needs only primes dividing 6k(k−1)(k−9) when k>9. Such local admissibility is necessary, not sufficient, for a global solution.
* Every positive k >= 9 divisible by 4, every k = 5 mod 8, every k = 1 mod 16, and every k = 9 mod 16 with k>9 and even v_2(k−9) has rational minimum rank 4. These disjoint classes have combined natural density 23/48. In particular the lower natural density of rational rank-4 parameters is at least 23/48, before further odd-prime exclusions.
* The genus-one quartics
      W² = −4t r⁴ + (k²−6k−3) r² − 4g
  with (k,t,g) = (83,1,83), (87,3,29), (123,3,41) have points at every completion of Q but no rational points. Thus local obstructions cannot decide the problem. A 3-isogeny descent proves the global exclusions, not a height cutoff.
* For 9 <= k <= 100, rational minimum rank is 3 exactly at
      9,10,11,14,15,18,26,30,34,35,38,42,54,55,59,62,63,70,74,82,90,95,98.
  At each other k in this interval it is 4. There are 23 rank-3 and 69 rank-4 parameters in the interval.

## 2. Local formulation and classification

Normalize the unit among a,b to 1 (swap a,b first if necessary), and write r=d/a, s=e/a. The equality ab=de gives b/a=rs, so the exact local condition is an integral root of

    (r²+g)s² − (k−1)rs + t r² + 1 = 0.         (B)

Write A=k²−6k−3, D=A²−64k=(k−1)³(k−9). The discriminant and an equivalent norm identity are

    W²=−4t r⁴ + A r² − 4g,
    (8t r²−A)² + t(4W)² = D.                    (N)

For nonzero denominator r²+g the quadratic formula recovers s from W. The real condition is satisfied for every positive divisor pair when k>=9: the quadratic in r² has positive roots, and one can choose r>0 and then s>0 (the two roots of B have positive sum and product). At k=9 the roots coincide.

The following tables are symmetric under t,g interchange. A "square" at an odd prime means a nonzero quadratic residue when applied to a unit. v_p denotes valuation; the unit of a nonzero integer n is n/p^v_p(n).

### p >= 5

* If p divides k and exactly one of t,g, the class is locally admissible. If p divides both, admissibility is equivalent to p=1 mod 3.
* If k=1 mod p, admissibility is equivalent to −t being a square modulo p.
* If k=9 mod p, admissibility is equivalent to either −t being a square, or BOTH 3/t being a square modulo p and (k=9 or v_p(k−9) even).
* Otherwise the class is locally admissible.

Proof. In the first case, suppose p divides t but not g. Modulo p the equation is 1+b²+b+g e²=0 with b=de. The smooth conic (2b+1)²+4g e²=−3 has p−1 or p+1 affine points, at most two with e=0. Pick e nonzero and lift the equation for e by its nonzero partial derivative, keeping b fixed; d=b/e. If p divides both factors, a²+ab+b²=0 modulo p forces a,b units and a nontrivial cube root of unity for their ratio. Conversely choose d=1 and lift b=e near such a root; the derivative 2b+1 is nonzero.

When k=1 modulo p, multiplying F by a² and using ab=de gives (a²+t d²)(a²+g e²)=0 modulo p. A unit a can be chosen, and −t and −g have the same square class. Conversely if −g is a square, set r=0 and solve g s²=−1 by Hensel.

When k=9 modulo p and −t is a nonsquare, F modulo p is the equation

    (a−b)² + t(d−3e/t)² = 0.

Hence a=b are units and t r²=3 modulo p. The anisotropic norm in N forces v_p(D) even, because its two square terms cannot cancel at their leading common valuation. Conversely, if v_p(k−9) is even (necessarily at least 2 in this case), the unramified quadratic norm X²+tY²=D has a solution with X,Y divisible by p: divide by the even power of p and use the surjective norm on the residue-field units and Hensel's lemma. Recover r²=(A+X)/(8t), a unit with square residue 3/t; put W=Y/4. The denominator r²+g has residue 12/t, a unit, so B has an integral solution. For k=9 take X=Y=0. If −t is a square instead, set s=0 and lift t r²=−1.

In the last case t,g are units and the quartic in N has four distinct roots over an algebraic closure of F_p (since k(k−1)(k−9) is nonzero). Its smooth projective double cover has genus one, hence by the Hasse bound has an F_p point, which lifts by smoothness. At infinity −t is a square (use s=0), and at a finite point with r²+g=0 one uses the linear form of B, since (k−1)r is a unit. More explicitly, on the finite quartic with W²=(k−1)²r²−4(r²+g)(t r²+1), one can select the sign of W making the numerator in the quadratic formula integral after cancellation, or use s=2(t r²+1)/((k−1)r+W) with the denominator a unit. This proves an integral B solution. Equivalently a rational p-adic point on the bihomogeneous B curve determines a primitive projective solution of F by the Segre parametrization; if t,g are units the equations exclude a=b=0 modulo p.

### p = 3

* If at least one of t,g is a unit, admissibility is equivalent to at least one of t,g being 2 modulo 3.
* If both are divisible by 3 with minimum valuation >=2, the class is inadmissible.
* If exactly one has valuation 1 and the other has larger valuation, admissibility is equivalent to the unit of the valuation-one factor being 2 modulo 3.
* If both have valuation 1, write t=3u, g=3v, m=uv=k/9. Admissibility is equivalent to u=v=1 mod 3 and either m=1 or the unit of m−1 being 2 modulo 3.

Proof. If a factor is 2 modulo 3, lift a square root of the negative reciprocal and set the other coordinate to zero. If both are 1 modulo 3, the normalized equation becomes (1+r²)(1+s²)=0, impossible. If one is 0 and the other 1, it becomes (b−1)²+e²=0 (after interchange), forcing b=1 and e=0 despite b=de. This proves the first assertion.

If both factors vanish modulo 3, F gives a=b units. Thus r,s are units, h=rs and z=r/s are 1 modulo 3, and B is equivalent to

    (h−1)²/h + t z + g/z = k−3.               (3)

Reduction modulo 9 proves the stated necessary conditions on valuations and units. For the case with exactly one valuation 1, set h=1 and solve the quadratic t z²−(k−3)z+g=0 after division by 3 (interchange factors so t has valuation 1). Its root z=1 modulo 3 is simple. Then z is a square in Z_3, so take r=sqrt(z), s=1/r.

If both valuations are 1, the reduction modulo 9 requires u+v=2 mod 3, hence u=v=1. The variables X=8tr²−A and Y=4W of N are divisible by 9 and 3, respectively. Divide N by 9:

    X1² + 3u Y1² = (k−1)³(m−1),   X=3X1, Y=3Y1.

The two terms have valuations of different parity when both are nonzero, and their leading units are 1 modulo 3. Therefore the unit of m−1 must be 2 modulo 3. Conversely, if this holds, choose X1 or Y1 zero according to the parity of v_3(m−1), and solve the remaining square equation using Hensel. Since m=1 mod 3, X1 is divisible by 3 in either case. Recover r²=(A+3X1)/(8t), a unit congruent to 1 modulo 3. Taking W=3Y1/4 gives an integral root of B since r²+g is a unit. For m=1 the pair t=g=3 has r=s=1.

### p = 2

* If k is even, admissibility is equivalent to at least one of t,g being odd.
* If k is odd and k=3 mod 4, the class is admissible.
* If k is odd and either factor is 7 mod 8, the class is admissible.
* In the remaining odd case (k=1 mod 4, neither factor 7 mod 8), the class is admissible exactly when t=g=3 mod 8, k=9 mod 16, and either k=9 or v_2(k−9) is odd.

Proof. If both factors are even, B is impossible modulo 2. If exactly one is even, take t even, r=1, and lift the odd root s of B modulo 2: the derivative with respect to s is odd. For an odd factor g=7 mod 8 set r=0 and take s²=−1/g. When k=3 mod 4 one factor is 3 or 7 mod 8; if g=3 mod 8, put r=2. With q=A/4 odd, the square equation

    Z²=−t r⁴+q r²−g,    W=2Z

has an odd square root because the right hand side is 1 modulo 8, and B gives integral s.

For k=1 mod 4 both factors have the same residue modulo 4. If both are 1 mod 4, B forces r,s odd modulo 4; the four choices of factor residues 1 or 5 mod 8 then all contradict B modulo 8. In the remaining case both factors are 3 mod 8. B modulo 8 forces r,s odd: if exactly one is even, the left side in the equation (r²+g)s²+t r²+1=(k−1)rs has residue 4, the right side 0. Write H=A/8, an integer, and rewrite N as

    (t r²−H)²+t Z²=S,    S=D/64, W=2Z.

For k=1 mod 16, H=7 mod 8 and t r²−H=4 mod 8, so the first coordinate has valuation 2. For t=3 mod 8 the norm of two 2-adic coordinates with unequal valuations has valuation twice the smaller; for equal valuations v it has valuation 2v+2. Thus the valuation cannot reach v_2(S)>=9. For k=9 mod 16, H=3 mod 8 and the first coordinate is divisible by 8. If k>9, then v_2(S)=3+v_2(k−9), and the same norm rule requires this to be even. Conversely let n=v_2(S) be even (n>=8), and U=S/2^n odd. Choose

    X=2^(n/2−1) sqrt(4U−t),    Z=2^(n/2−1).

The unit under the square root is 1 mod 8. Then X is divisible by 8 and r²=(X+H)/t is a unit congruent to 1 mod 8. In B's quadratic formula with W=2Z, the denominator 2(r²+g) has valuation 3, while the numerator (k−1)r±2Z has valuation 3 because v_2(k−1)=3 and v_2(2Z)>=4. Thus s is an odd integral 2-adic number. The k=9 case is again t=g=3, r=s=1.

## 3. Reciprocity and a density bound

At every odd prime p dividing k−1 the local test requires the Legendre symbol (−t/p)=1, and hence the Jacobi symbol (−t/N)=1 for the odd part N of k−1. For even k, the 2-adic test gives at least one odd factor; take t odd. Then N=k−1 and N=−1 mod t. Quadratic reciprocity gives

    (−t/N) = (−1/N)^(1+(t−1)/2) (−1/t).

If k=0 mod 4 then N=3 mod 4, so the right side is −1 for every odd t. For k=2 mod 4, the same equation requires the odd factor to be 1 mod 4.

For odd k, write k−1=2^v N. Since N=−2^(−v) mod t and t is odd, reciprocity gives

    (−t/N) = (−1/N)^(1+(t−1)/2) (−1/t) (2/t)^v.

This formula also holds when t=1 or N=1 using the usual Jacobi-symbol convention. In particular a factor t=7 mod 8 makes the right side −1. Neither factor can be 7 mod 8. In the odd k=1 mod 4 case the local 2-adic condition now forces both factors to be 3 mod 8, k=9 mod 16, and k=9 or v_2(k−9) odd. The stated disjoint congruence classes have densities 1/4, 1/8, 1/16, and sum over j>=2 of 2^(−2j−1)=1/24, giving 23/48. (The last class is a union of residue classes with a geometric tail, so its natural density exists.) The earlier all-prime-factors-1-mod-3 obstruction remains useful in addition.

## 4. Three globally insoluble locally soluble quartics

The local tables certify (83,1,83), (87,3,29), (123,3,41) at every prime and the real place. Since k>9 all three quartics have distinct roots. It remains to rule out rational points, for which the exact elliptic equivalence in the first note gives the curve

    E: Y² = X³ + q X² + kX,  q=((k−3)/2)²−3

for odd k, after the rational scaling U=4X, V=8Y. A rational point on the quartic has X<0, because U=−4t r² for finite real points with r nonzero. The points at infinity would require −t to be a rational square; r=0 would require −g to be a rational square. Neither is possible. Conversely the earlier reduction produces rank-three witnesses from the negative real component.

We prove E(Q) has order six for each of the three k. Use the standard 3-isogeny descent of H. Cohen and F. Pazuki, "Elementary 3-descent with a 3-isogeny", arXiv:0903.4963v3, Proposition 2.2 (rank formula), Theorem 3.1 and Theorem 4.1 (cubic coverings). This is the only non-elementary input besides the standard arithmetic of elliptic curves and Hasse's bound; the relevant cubic equations and all their obstructions are made explicit below.

The rational 3-torsion point (1,(k−1)/2) has tangent slope (k−3)/2. Translate X−1 to x_T and subtract its tangent from Y, giving

    y_T²+(k−3)x_T y_T+(k−1)y_T=x_T³.

Completing the square and scaling gives the model y²=x³+(a x+b)² with a=k−3, b=4(k−1). Here x=4x_T and y=4(2y_T+(k−3)x_T+(k−1)). The descent homomorphism alpha is y−(a x+b)=8y_T modulo rational cubes, with exceptional torsion values the class of 2b and its inverse. Thus its image contains the class k−1. For a rational affine point with y_T nonzero, y_T(y_T+(k−3)x_T+k−1)=x_T³ shows that its cube class is supported on primes dividing k−1: at any other prime use x_T=m/d², y_T=n/d³ for the integral Tate equation with the usual coprimality, so if a valuation is not divisible by 3 both factors must have positive valuation and then the prime divides k−1. Equivalently this is the support condition in Theorem 3.1.

For k=83,87,123, k−1=2q0 with q0=41,43,61 prime. The possible cube-class group is F_3², and the known torsion image spans a line. If the image were larger it would contain class 2. Setting y_T=2u³, its other factor=v³/2 and x_T=uv gives the necessary projective cubic

    V³−4U³−2(k−3)UVW−2(k−1)W³=0.

For k=83,87,123 respectively there is no primitive nonzero solution modulo 37,13,19. These three finite claims are verified by Lean declarations a83,a87,a123. Therefore |im alpha|=3.

The dual 3-isogenous curve can be scaled to

    Ehat: y²=x³−3(A' x+B')²,
    A'=3(k−3),  B'=−12 k²(k−9).

Indeed the unscaled parameters are Dhat=−3, ahat=a, bhat=(27b−4a³)/9; scaling x,y by 9,27 produces these integers. The dual descent map alphahat sends a finite point to the class of y−(A'x+B')sqrt(−3) modulo cubes in K=Q(sqrt(−3)); its norm is x³. The Eisenstein integers are a UFD, with units generated modulo cubes by zeta=(−1+sqrt(−3))/2. Inert and ramified prime ideal exponents of a norm-cube element are divisible by 3. For a split rational prime p not dividing 2B', both conjugate ideal valuations must vanish modulo 3: write x=m/d²,y=n/d³ with coprime numerators and denominator. The numerator n−d(A'm+B'd²)sqrt(−3) has norm m³. If one exponent is nonzero modulo 3, both are, so p divides m,n and d(A'm+B'd²); p does not divide d, forcing p to divide B'. This proves the claimed support restriction.

For the three k, the only split prime dividing 2B' is respectively p=37,13,19, with generator pi=5+2sqrt(−3), 1+2sqrt(−3), 4+sqrt(−3) of norm p. Thus the possible dual image lies in the group generated by zeta and N(pi)pi modulo cubes. To rule out every nontrivial class it suffices to rule out a representative from each projective line: v=zeta, pi, zeta*pi, zeta²*pi, using the class N(v)v. Inverses are equivalent for membership in the subgroup.

For v=v1+v2 sqrt(−3), write the descent element as N(v)v times a cube (X+Y sqrt(−3))³, with X,Y rational. Norm comparison gives x=N(v)(X²+3Y²). Comparing the imaginary coefficient with −(A'x+B'), then homogenizing and multiplying by 2, yields the necessary cubic

    2v2 X³−6v1 Y³+(2B'/N(v)) Z³
       +6v1 X²Y−18v2 XY²+2A' X²Z+6A' Y²Z=0.

Clear denominators and divide by the common coefficient gcd. In the order of monomials X³,Y³,Z³,X²Y,XY²,X²Z,Y²Z the exact primitive coefficients and a modulus excluding every primitive projective solution are:

| k | v | coefficients | modulus |
|---|---|---|---:|
|83|zeta|1,3,−12234864,−3,−9,480,1440|32|
|83|pi|2,−15,−165336,15,−18,240,720|27|
|83|zeta*pi|1,11,−110224,−11,−9,160,480|32|
|83|zeta²*pi|−7,−3,−330672,3,63,480,1440|32|
|87|zeta|1,3,−14169168,−3,−9,504,1512|32|
|87|pi|2,−3,−544968,3,−18,252,756|43|
|87|zeta*pi|−1,21,−1089936,−21,9,504,1512|32|
|87|zeta²*pi|−1,−5,−363312,5,9,168,504|32|
|123|zeta|1,3,−41392944,−3,−9,720,2160|32|
|123|pi|1,−12,−1089288,12,−9,360,1080|61|
|123|zeta*pi|1,7,−726192,−7,−9,240,720|32|
|123|zeta²*pi|−5,3,−2178576,−3,45,720,2160|32|

For each row, a primitive integer triple has a unit coordinate modulo the prime power; homogeneity allows setting that coordinate to 1. Exhaustion of the three finite charts is kernel-checked in the twelve corresponding declarations d83_*, d87_*, d123_*. Consequently |im alphahat|=1. The 3-isogeny descent rank formula 3^(rank+1)=|im alpha| |im alphahat| now gives rank zero.

The displayed model E has good reduction at 5 and 7 for all three k: its discriminant is nonzero modulo those primes, as is immediate from k(k−1)(k−9). Its point counts, including infinity, are (6,6), (6,12), (6,12) respectively (kernel declaration torsionCounts). Prime-to-p torsion injects under good reduction, so torsion has order dividing 6. The known points (0,0) of order 2 and (1,±(k−1)/2) of order 3 generate order six, with remaining finite x-coordinate k (addition by (0,0) sends a nonzero X to k/X). All X coordinates are nonnegative. Rank zero proves there is no rational point on the negative component, and the three explicit quartics violate the Hasse principle. In particular these three parameters have rational minimum rank 4, despite locally admissible factor pairs.

## 5. Exact finite interval independent of the analytic local tables

The Lean file contains 208 triples (t,g,M) with prime-power M such that B has no root modulo M. Since any primitive solution of F has one of a,b a unit modulo M, its normalized r,s would solve B modulo M. Declaration allBad verifies the 208 obstructions, and coverage verifies that every positive ordered divisor pair t<=g with 9<=tg<=100 is either in this list or the explicit 27 localRows. The 27 local rows comprise 25 distinct k, including the two global exclusions 83 and 87.

The file also contains the 23 tuples (k,t,g,u,v,w) in witnessRows; allWitnesses verifies positivity and the exact homogeneous quartic identity

    w²=−4t u⁴+(k²−6k−3)u²v²−4g v⁴.

Then r=u/v>0, W=w/v², and the roots of B have positive sum and product; therefore there is a positive rational s. This gives a primitive positive solution of F by the prior equivalence. witnessCoverage confirms that each remaining local k is in the witness list or is one of the two rank-zero exceptions. This finite classification therefore does not depend on completeness of the analytic local criteria, nor on an unsuccessful search for a point. It also does not purport to decide the full infinite family: further nonlocal obstructions and positive-rank cases remain possible.

## Reproduction and limits

Run Lean on ToricLocalDescent28.lean using the repository's pinned 4.36.0-rc2 toolchain. All 20 named theorems pass kernel reduction; no sorry, native_decide, or custom axioms. The finite checks for the 208 pair exclusions, pair coverage, all 15 descent charts, and torsion counts have no axiom dependencies; the two witness checks use only Lean's standard propext, Classical.choice and Quot.sound. The p-adic proofs, reciprocity, descent-map and arithmetic-geometry argument are written mathematics and are not represented as fully formalized. The companion [toric_local_sieve28.py](../sims/toric_local_sieve28.py) implements the exact local tables, not a global decision procedure. For 9..100000 it retains 16828 k and rejects 83164; retained values include genuine global failures. These are exact finite sieve counts, not a density estimate for the actual rational-rank-three set.

Source for the classical descent: Cohen–Pazuki, arXiv:0903.4963v3 (2009), https://arxiv.org/abs/0903.4963v3. No claim is made that the quartics are historically new examples of the Hasse principle failure as abstract curves, or that the rank-3 family classification resolves an additional original conjecture. The new result is their exact role in the threefold rank problem, the local criterion, density bound, and complete small range.
