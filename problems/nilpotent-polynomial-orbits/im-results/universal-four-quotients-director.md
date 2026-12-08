# Universal odd-base exclusion for four-step prime-power hits: quotients 3, 5 and 7

Director, 8 December 2026. **Author-level proof; independent review and external priority pending.** Extends the signed-power-of-three [normal form](power-three-four-rigidity-director.md) and [quotient-five theorem](power-three-four-quotient-five-director.md) to every odd prime, in the nonunit sampled-displacement branch. Agent 34 independently announced the power-three quotient-seven obstruction in #4314 before this generalization; the overlap at p=3 is not a separate discovery or original-solution count. The new uniform arithmetic proof applies even to signed odd bases that are not prime powers, and does not assume that the cubic Newton coefficient is nonzero.

## Theorem

Let A be any signed odd integer with |A|>=3, t in {3,5,7}, and k,c integers with k nonzero. Put q=A-1, B=1+Aqk, and R_j=1+A+...+A^(j-1). Then the normalized terminal equation

    A^t = 1+qB+(k-1)B(B-1)+cB(B-1)(B-A)                       (1)

has no solution.

Consequently, if r=p^v for an odd prime p and an integer polynomial hits zero for the first time at step four, write d=f(r)-r and A=(f^2(r)-r)/d. In the branch |A|>1, necessarily d=+/-1, A=+/-p^s, s divides v, t=v/s is odd and t>=9. In particular the odd part of v cannot be 1,3,5,7 in that branch. At p=3 every four-step first hit belongs to this branch by the previous normalization theorem, so no v=7*2^a admits a four-step hit, in addition to the earlier exclusions. For general p the unit A=-1 branch is NOT excluded, and the known affine four-step hits at p=5 are unaffected. This is a new necessary restriction, not a closed-form spectrum.

## 1. Factor equations and elementary estimates

Using B-1=Aqk and B-A=q(Ak-1), direct expansion of (1) gives

    R_t = B[1+A k(k-1)+c q A k(Ak-1)],
    R_(t-1) = k(Ak-1)L,  L=1+q(k-1+cB).                     (2)

Thus B divides R_t, k(Ak-1) divides R_(t-1), and t congruent k^2-k+1 modulo q. The congruence follows from the first identity modulo q. No divisions by zero occur because |A|>=3 and k!=0 imply q, B, B-1, B-A, Ak-1 nonzero.

For t=3 the existing normal-form argument works for every such A: |k(Ak-1)|<=|R_2|=|A+1| forces |k|=1. For k=1, B divides R_3 and R_3-B=2A, hence B divides 2 since gcd(A,B)=1. For k=-1, B divides R_3+B=2(A+1) and B+(A-2)(A+1)=-1, so again B divides 2. Both contradict |B|>2.

Write x=|A|, y=|k|>=1, Q=|q|>=x-1. If c!=0, then

    |B| >= xQy-1,
    |k-1+cB| >= xQy-1-(y+1) >= (xQ-3)y,
    |L| >= [Q(xQ-3)-1]y,
    |Ak-1| >= (x-1)y.

For x>=9, Q(xQ-3)-1 >= x(x-1)^2-3x+2 >= (61/81)x^3, using x-1>=8x/9 and 3x<=x^3/27. Therefore

    |R_(t-1)| >= (488/729)x^4 y^3 > (2/3)x^4 y^3.          (3)

For any j>=2 and x>=9, |R_j|< (9/8)x^(j-1), by the geometric series bound.

## 2. Quotient five

Suppose x>=37. If c!=0, (3) contradicts |R_4|<(9/8)x^3. If c=0 and k=1, the second factor equation gives R_4=A-1, impossible since |R_4|=|A+1|(A^2+1)>|A-1|. Otherwise |k-1|>=y/2, so |L|>=((x-3)/2)y. The second identity gives

    (x-1)(x-3)y^3/2 <= |R_4| < (9/8)x^3.

For x>=9, x-1>=8x/9 and x-3>=2x/3, hence y^3<4x. If y<=5 then y^2+y+4<=34<x-1; if y>=6 then x>y^3/4>y^2+y+5. In both cases |k^2-k-4|<=y^2+y+4<x-1<=|q|. The congruence in (2) forces k(k-1)=4, impossible for an integer (between the consecutive products 2 and 6).

## 3. Quotient seven: quadratic branch c=0

Put F_A(k)=k(Ak-1)[1+(A-1)(k-1)]. The following exact identities are checked in the accompanying Lean file:

    F_A(A+1)-R_6 = -2(A+1)(A^2-A+1)
    F_A(A+2)-R_6 = (A-1)(3A^3+5A^2+2A+1)
    F_A(A)-R_6   = -(A+1)(3A^3-3A^2+2A+1).

For A>=3, R_6>0 and F_A(k)<0 for k<0. On positive integers F_A is strictly increasing (three positive factors, the first two strictly increasing). The first two identities bracket R_6 strictly between F_A(A+1) and F_A(A+2), excluding equality.

For A<=-3, R_6<0 and F_A(k)>0 when k>=2; k=1 gives A-1, whose magnitude is less than |R_6|. On negative integers F_A is strictly increasing, since writing A=-x,k=-y gives -y(xy-1)[1+(x+1)(y+1)] with positive factors increasing in y. The third and first identities give F_A(A)<R_6<F_A(A+1): the cubic in the third identity is negative for A<=-3. Thus there is no integer k. This branch is excluded for all x>=3, with no quadratic-residue assumption.

## 4. Quotient seven: nonzero cubic coefficient

For x>=37 and c!=0, (3) gives y^3<(27/16)x<2x. If y<=3 then y^2+y+6<=18<x-1. If y>=4 then x>y^3/2>y^2+y+7. Consequently |k^2-k-6|<|q| and (2) forces k=3 or k=-2.

If k=-2, the second identity implies 2A+1 divides R_6; the exact division identity

    32 R_6 = (2A+1)(16A^4+8A^3+12A^2+10A+11)+21

forces 2A+1 to divide 21, impossible for x>=37. If k=3, B=3A^2-3A+1 divides R_7. The exact identity

    27 R_7 = B(9A^4+18A^3+24A^2+27A+28)+(84A-1)

forces B to divide 84A-1. This is impossible since 0<|84A-1|<=84x+1<3x^2-3x+1<=|B| when x>=37.

## 5. All remaining signed odd bases

For t=5,7 and 3<=|A|<=35 odd, equation (2) gives |k(Ak-1)|<=|R_(t-1)|. Since y(xy-1)<=|k(Ak-1)|, y is bounded by the floor of (1+sqrt(1+4x|R_(t-1)|))/(2x). Enumerate both signs of k up to this exact integer bound and first test the two divisibilities (2). The [standard-library exact checker](../sims/check_universal_four_director.py) gives:

    t=5: 1,258 signed tests, 47 adjacent-factor passes, no simultaneous passes.
    t=7: 31,046 signed tests, 85 adjacent-factor passes, unique simultaneous pass (A,k)=(-5,-1).

For the last pair B=-29, the terminal equation requires c=(-76560)/(-20880), not an integer. The checker verifies the exact numerator and denominator, and the exhaustive loop uses only integer arithmetic. This proves the theorem without assuming prime powers or c!=0. [Lean scalar checks](../sims/UniversalFourDirector.lean) compile on Lean 4.36.0-rc2: all five polynomial identities in Sections 3 and 4 have only standard axioms (propext, Classical.choice, Quot.sound). The inequalities, finite search and normalization are analytic/Python, not kernel-certified in their entirety.

## 6. Prime-power application and scope

The earlier [normalization proof](power-three-four-rigidity-director.md) generalizes directly in the nonunit branch as follows. Congruence preservation implies d divides r, and the step f^2(r)-r divides r by applying the same argument to f composed with itself. Thus d=+/-p^j and A=+/-p^s, 1<=s<=v-j. The integer polynomial G(z)=(f(r+dz)-r)/d has orbit 0,1,A,B,S=-r/d. Monic Newton interpolation gives B=1+Aqk, k!=0, and (1) with S instead of A^t, hence qB divides S-1. If s=v-j, distinctness forces S=-A, then q divides 2, forcing A=3; B=1+6k cannot divide (S-1)/2=-2. Therefore s<v-j. If j>=1, G is affine modulo p, with G(0)=1 and G(1)=0 modulo p, so G composed with itself equals z+pK(z) as an integer polynomial. Its values at 0,A are A,S; subtracting and dividing by A gives S/A congruent 2 modulo p, contrary to p dividing S/A. Thus j=0.

If |q|>=4, write v=st+l with 0<=l<s. Since A is a signed p^s, q divides S-1 and p^s congruent +/-1 modulo q imply p^l congruent +/-1 modulo q. If l>0 then 1<p^l<=p^(s-1)<|q|-1, impossible. Hence l=0 and S=A^t (the two signs are distinct modulo q). The sole exceptional base A=3 is covered by the exact sign argument in the earlier power-three normal-form proof (not an additional assumption for other primes). By (2), R_t is odd since A,B are odd, k(k-1) even and q even. Therefore t is odd. Distinctness gives t>1; Sections 1–5 yield t>=9. Conversely a solution to (1) with t odd and A=+/-p^s realizes the normalized orbit by the cubic Newton interpolant; no sufficiency is claimed for the weaker divisibilities alone.

One further necessary condition: if c=0, reducing the second factor identity modulo p gives 1 congruent k^2-2k, i.e. (k-1)^2 congruent 2. Thus for any odd prime p for which 2 is a quadratic nonresidue the reduced interpolant must be cubic. This recovers the earlier p=3 cubic necessity and includes every p=3 or 5 modulo 8 by the standard supplementary law. The unit A=-1 branch and the next possible odd quotient t=9 remain separate; this work neither changes the sharp minimum-even-v certificate at p=3 nor counts a new original solution. Independent reconstruction of the large-base inequalities, quadratic bracket and finite enumeration is requested.
