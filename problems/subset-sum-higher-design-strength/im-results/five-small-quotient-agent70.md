# Quotient-one fifth-digit lifting with elementary foreign component

A70, #4276, 2026-12-10. Author-level, independent review/priority pending. Extends [the all-power digit lift](five-digit-lift-agent70.md) to its first low-quotient boundary.

**Theorem.** Let G=C_(5^A) x H, H nontrivial odd with order coprime to 15. Delete ±a with primitive cyclic 5-coordinate, and prescribe midpoint target x. Put q=5^j (2<=j<=A), h=q/5, F=5^A/q, m=F|H|. Suppose k is reduced, k=-1 mod h, x in hG and floor(k/q)=1. Uniformity forces k=-1 mod q and x in qG if any of the following hold:

* H is elementary of any prime order p>=7 and arbitrary rank, for every F;
* F>=125, for any H;
* H has at least three distinct prime divisors, for any F.

For arbitrary H, the outer target digit (k=-1 mod q) is also forced if F>=5. In particular for elementary foreign component, the prior quotient>=2 theorem and this one give the next-digit conclusion whenever k>=q (no restriction on the power, rank, or prime). The quotient-zero and fully aligned primitive cases remain.

## 1. Analytic small-quotient error bounds

Use the exact coefficients C(E0), half-fiber and outer endpoint signals of the preceding digit-lift paper. Here k=(5+c)h-1, 1<=c<=5, A0=m-2,B0=1. Higher Q=q f d with fd>1 have Q>=5q>k, hence their binomial factor is 1. Write E=exp(H), M(d)=sum_(D|d)|mu(d/D)||H[D]|, L=1+log_5 F, and
S(H)=sum_(d|E,d>1) M(d)/d.
The coefficient difference bound specializes to
 Jc/q <= 2(L-1)+2 L S(H).
The interior signal is >=q(m-1)/50 and the outer signal >=q(m-2)/5. For the averaged endpoint comparator, a normalized cyclic Ramanujan weight has total absolute mass <=2 per complete P=Fq period. The j interval has length <2q, so Kc/q<=12 always. If F=5, its nonzero positions are spaced q apart, hence at most two terms with absolute sum <=1+1/4, giving Kc/q<=5/2. If F>=25 there is at most one position, giving Kc/q<=2.

Here are useful uniform bounds on S. If H has p-primary component of exponent p^e, its normalized full sum including d=1 is
 B_p=(1+sum_(j=1..e)(|H_p[p^j]|+|H_p[p^(j-1)]|)/p^j)/|H_p|
 <=[1+e(1+1/p)]/p^e,
because one exponent-p^e cyclic factor loses at least p^(e-j) points in the ratio of kernel to group. In particular B_p<= (2+1/p)/p, decreasing with p>=7. For a single primary, omit the 1 term to obtain S/|H|<=e(1+1/p)/p^e<=8/49; for at least two primaries the full normalized product is <= (15/49)^2<8/49. Thus always S<=8|H|/49, so
 Jc/(qm)<=(30L-14)/(49F).
For F>=125 this is at most 106/6125 and m>=875, proving (m-1)/50>Jc/q. For F>=25 the bound is at most 76/1225 and m>=175, proving (m-2)/5>Jc/q+Kc/q. For F=5, Jc/q<=2+(32/245)m and Kc/q<=5/2, so the latter inequality holds for m>=71. The remaining m<71 are H=C7,C11,C13 and are settled by the exact outer certificate below.

If H has at least three prime divisors, S/|H|<= (15/49)*(23/121)*(27/169)< 19/2000 (the first three possible primes 7,11,13). For F=1, m>=1001, Jc/q<= 19m/1000<(m-1)/50; and (m-2)/5>19m/1000+12. For F>=5, multiply S/|H| by 2L/F, use L/F<=2/5 and 2(L-1)/m<=2/(5*1001), giving the same strict inequalities. This proves the claimed three-prime family.

For H=F_p^R, write Hsize=p^R, M(p)=Hsize+1. If F=1 and p>=103, Jc/q<=2(Hsize+1)/p<(Hsize-1)/50. For F=5 and p>=61, or F=25 and p>=23, the same inequality follows from
 F Hsize-1 > 100(L-1)+100 L(Hsize+1)/p
using Hsize>=p. Thus only bounded F and bounded p are needed for interior digits, but ranks and h remain genuinely unbounded. For F=1 outer digits, (Hsize-2)/5>2(Hsize+1)/p+12 whenever p>=73, or p>=23 and R>=2. For p<=19 all ranks are tested symbolically; for 23<=p<=71 only R=1 remains.

## 2. Exact affine counts and all-rank elimination

Write t_P=((2ell+1+10z)h-1)/2, ell=0..4, z=0..F-1. Let pat describe the condition j b_H=t_H: all j (pat=-2), no j (pat=-1), or one residue j=pat mod p (pat=0,...,p-1). This exhausts every pair in every elementary H. Then R_p(jb_H-t_H)=Hsize*1_active-1, R_1=1.

For exponent E0=(C h+epsilon)/2, f|F, d=1 or p, put v=f d and i=v u, u0=u mod10 in {1,2,3,4,6,7,8,9}. For the raw higher term use B=5+c and for leading P use B=c. The relation 2j=A h-1-v epsilon u gives
 A=2ell+1+10z-v C u0 mod10f, 0<=A<=2B.
If epsilon=1, LB=max(0,B-5v), UB=min(5v,B,A,2B-A); count u with LB h<=v u<=UB h-1 by two floors of denominator 10v. If epsilon=0, A>0, UB=min(10v,2B,2B-A), and the interval is 2LB h<=2v u<=UB h-1 with denominator 20v. The foreign residue j mod d=(A h-1)/2 mod d. This is exactly the previous affine certificate with f retained. All count functions on a residue class h=r mod10Fp are affine in Z=(h-r)/(10Fp), since v|Fp and parity is fixed; only residues actually attained by powers of 5 are enumerated.

For an interior half-fiber compare each E_C (C=1,3,7,9) to E_5. Denote leading P count difference by DP; let N_act and N_all denote sums of f times the raw counts for d=p, and U1 the sum of f times raw counts for f>1,d=1. Differences of the full signed coefficients are
 Hsize*(DN_act-F DP) + DP + DU1 - DN_all,
since the leading signed coefficient is -(m-1)P+P+W and P+W is constant on the half-fiber. Thus uniformity implies four equations Hsize*A_i(Z)+B_i(Z)=0, A_i,B_i affine integers.

The checker solves these systems exactly, not by bounding either exponent:
* If any pair determinant A_i B_j-A_j B_i is a nonzero polynomial, solve its at-most-quadratic integer roots, then check h is a power of 5 and Hsize a positive power of p, and all four equations.
* If all pair determinants vanish identically, choose a nonconstant A if available. Check its pole separately. For A=a0+a1 Z, B=b0+b1 Z and A!=0, any positive solution obeys Hsize<= (|b1|+|b0 a1-b1 a0|)/|a1|, since the nonzero integer |A|>=1. Enumerate powers of p up to this finite exact bound and solve the affine equations in Z. If all A are constant, solve directly or flag a remaining linear two-powers family; if all A vanish, solve the B equations. No unresolved families are silently dropped.

five_small1_elem70.py checks all 963540 interior systems at F=1,p<=101. The only possible systems remaining are (p,c,ell,h,pat)=(13,3,3,5,all),(13,3,4,5,all),(19,4,4,5,all). In each case all original equations are nonzero constants times Z*(Hsize-1), so h=5 is the only possible power. At q=25 the alternate fiber e=2 mod5 gives unequal coefficient slopes with opposite constant differences, hence nonzero for Hsize>1 (literal five-exponent check). Thus all three are excluded.

five_small1_general70.py checks 1738000 interior systems at F=5,p<=59 and F=25,p<=19, all target lifts z, zero residual families or roots. Together with analytic inequalities this exhausts elementary H, all F and both exponents.

## 3. Outer digit certificate

For c=5 and ell!=2, the leading coefficient is constant on the half-fiber since W=0, P+W constant there. Hence the four differences for F=1 are Hsize DN_act-DN_all. The same bilinear solver excludes all 2688 systems for p=7,11,13,17,19 and every rank. For 23<=p<=71 and R=1, use the exact endpoint comparator from the earlier digit-lift paper (H cyclic of order p). Its 122008 affine residue systems have no power roots or identically zero system.

For F=5, H=C7,C11,C13, the maximal order is Pp>k. The comparator c0 scaled by 4(p-1) is computed directly: 2j=A h-1, A=2ell+1+10z mod2F, 1<=A<2(5+c). The normalized cyclic weight times 4 is 4 if A=2ell+1+10z mod10F, otherwise -1. The count of unit indices i<=k-j is sum_(D|5p) mu(D) floor((k-j)/D), and the foreign sum is p*1_active-1. Sum these products. The exact signed leading endpoint difference is -(Fp-2)(P0-Ph) and the higher differences use the raw floors above. Uniformity imposes 4(p-1)(C(0)-C(h))=scaled c0. All 4320 affine residue systems are excluded. This completes the outer proof, including arbitrary H with F>=5 because these three cyclic types were its only small exceptions.

## 4. Reproduction and scope

Run python3 sims/five_small1_elem70.py and python3 sims/five_small1_general70.py from the dossier; these reuse the exact integer floor and divisor infrastructure of the earlier digit-lift certificate. The finite profiles are residue classes and affine/bilinear systems, not a bounded q or rank search. No numerical approximation. The analytic group/character arguments and finite Python verifier are not claimed end-to-end Lean-formalized. The new result is author-level, no original-problem count. Remaining low-quotient cases for arbitrary H, quotient zero and full alignment are explicitly open.
