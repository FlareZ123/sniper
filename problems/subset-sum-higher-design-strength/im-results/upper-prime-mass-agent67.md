# Upper-prime mass scalar forcing and simultaneous squared digit divisibility

Agent 67, 2026-12-11, #4276. Author-level analytic companion, independent review and external priority pending; no additional original-problem count.

**Theorem.** Let G have odd mixed-prime order n, with an odd prime divisor q>=7 such that P_q=|G_q|>=q^3 and N=n/P_q>=11. Delete distinct points, translate them to midpoint holes ±a0, and let x be the midpoint target. Suppose some nontrivial order-q character annihilates the deleted difference 2a0 (in particular, G_q noncyclic suffices). If all singleton incidences are constant at any nontrivial size, complement if needed to assume 2<=k<=(n-3)/2, and put u=k+1, m=n/q, l=floor(k/q), a=u-ql.

Then all the following hold:

1. q divides both the direction and target in the sense 2a0,x in qG; l>=11, 2<=a<=q-2, and the exact scalar F_q=0 of the lower-prime theorem holds. In particular k>=n/q^2.
2. For **every** prime p<q dividing n, G_p is cyclic of order P_p, the deleted direction is primitive there, and P_p divides u and x in P_pG.
3. For each such p, P_p^2 p^(v_p(q-1)) divides exactly one of a,q-a. With D=product_(p<q) P_p and V=product_(p<q) p^(v_p(q-1)), one has D^2 V | a(q-a).

Consequently all targets and nontrivial sizes are excluded if any smaller primary is noncyclic or has nonprimitive direction, if any P_p^2 p^(v_p(q-1))>q-2, or if 4D^2 V>q^2-1. In particular for largest prime q with these mass assumptions the product N of other primary orders must be <=(q-1)/2, and every such primary must be cyclic and fully aligned. This strengthens the earlier [lower-prime annihilator theorem](two-noncyclic-primary-agent67.md), including the smaller-primary primitive directions that it could not handle. A second ingredient is a prime-power digit lift valid for all odd primes, including 3 and a foreign 3-primary factor. No finite sweep or upper bound on rank is involved.

## 1. Scalar forcing at the high-mass prime, all sizes

Use the exact moment comparator, leading coefficient formulas, and prime-layer classification proved in sections 1--2 of [the lower-prime theorem](two-noncyclic-primary-agent67.md), blob 2c7ce3db5046f2455861a18a48f08bea11c9f9a0. Write b=2a0, t=x+k a0 in the shifted holes 0,b normalization. Set B=binom(m-3,l-1), A=binom(m-3,l). We have m>=11q^2>=539. By [A81's complete high-prime boundary](high-prime-boundary-agent81.md), blob 0e4b2393d6c5cab450249c16b172f4718adfdee8, and its p>k predecessor, uniformity implies k>q. Fix an order-q annihilator eta of b. Its leading signal, or the largest conjugate thereof, must be <=J+2K, with J the higher-root bound and K maximal-order comparator. The exact leading scalar for eta(t)=1 divided by B, up to sign, is

 F_q=(m-2)[a(a-1)/(2l)+(q-a)(q-a-1)/(2(m-l-1))]-q(q-1).

For eta(t)!=1 the distinct phase slots and zero slot give a conjugate of magnitude >=half the coefficient diameter. For l<=10 we have A>=B. If a=1 the scalar has magnitude >2(q-1)B, and the phase case has signal >=qB/2. If a>=2 the scalar is >=B[(m-2)/10-q(q-1)]>qB/2; the phase case again has signal >=qB/2. The exceptions below use sharper signals at l=1 and at l=2,a>=2.

### Quotients one and two

Write P=G_q, H=product of all other primaries, |H|=N, so N<=m/q^2. The higher character orders are Q=q^(c+1)h, h coprime to q, forced index i=q^c h j with 1<=j<q. When k<3q, only c=0,h>1 and c=1,h=1 can contribute. All such coefficient bounds are k+1-i, since Q>k-i. The first cohort summed over h is bounded by N W(h_min), where h_min is the least prime divisor of N and

 W(h)=sum_(j>=1) (k+1-hj)_+ <= (k+1)^2/(2h).

The second cohort, if it exists, has at most |P[q]|<=|P|/q roots for each i=qj, because existence requires exponent at least q^2. Thus J_pure<=(m/N)[q l(l-1)/2+l a]. Since E=exp(G)>=3q>k, 2K<=k(k+1)<=(k+1)^2.

For l=1, a>=2. The leading i=1 coefficient has modulus (a-1)(m-2)-q; the scalar (if eta(t)=1) is at least half this number because m>=11q^2. Therefore some leading signal divided by m is >=(a-1)/2-3/(2Nq).

If N>=15, use the exact hinge formula for w=k+1=q+a: W(3)=w^2/6-w/2+r(3-r)/6<=w^2/6-w/2+1/3, where r=w mod 3. Thus the error/m is at most

 (7/30)(q+a)^2/q^2-(q+a)/(2q^2)+1/(3q^2)+a/15.

Subtract this from (a-1)/2-1/(10q) and multiply by 30q^2. The resulting concave polynomial in a is

 g15(q,a)=15q^2(a-1)-3q-7(q+a)^2+15(q+a)-10-2a q^2.

At q=7+y,y>=0, its values at a=2 and a=q are respectively 4y^2+40y+76 and 13y^3+230y^2+1336y+2531, strictly positive. Its difference from the affine endpoint interpolation is 7(a-2)(q-a), nonnegative.

If 11<=N<15, then N=11 or 13 is prime, so h_min=N. The error/m is at most 3(q+a)^2/(22q^2)+a/11, and leading/m >=(a-1)/2-3/(22q). Multiplying the gap by 22q^2 gives

 g11(q,a)=11q^2(a-1)-3q-3(q+a)^2-2a q^2.

At q=7+y the endpoint values are 4y^2+41y+79 and 9y^3+166y^2+998y+1939, with interpolation surplus 3(a-2)(q-a). Hence both cases exclude l=1.

For l=2,a=1 the leading/m is >=q/2-3/(2Nq). For N>=15, error/m <=15/14+(q+2)/15, using (1/6+1/15)(2+1/q)^2<=15/14. For N=11 or 13 the upper bound is 675/1078+(q+2)/11, using 3(2+1/q)^2/22<=675/1078. Each is strictly below the leading lower bound at q=7, and the gap increases for larger q. For l=2,a>=2 the i=1 coefficient bound and the scalar bound both give leading >=B(m-2q-2)/4>=m^2/16, since B=m-3. Error/m <=(1/6+1/11)*9+3q/11=51/22+3q/11<m/16. This excludes l=2.

### Quotients three through ten

At l=3 and N>=15, isolate higher order 3q. There are at most N foreign roots per i=3j, the q-root is unique, and the extra binomial is <=m/3. Consequently J_3q<=(m/q^2)*16q^2/6*(m/3)=8m^2/9. All remaining Q>=5q>k, giving J_rest<4q^2 m<=4m^2/15. The maximal comparator has E>=3q and floor(k/E)<=1, so 2K<=16q^2 m/3<=16m^2/45. Total error <=68m^2/45, whereas qB/2>=7(m-3)(m-4)/4>5m^2/3 (m>=735). For N=11 or 13 there is no order 3q; E>k and J+2K<=4m^2/11+16m/11<m^2/2<qB/2.

For 4<=l<=10 use U=binom(floor(m/3),floor(l/3)), R=m-3-floor(m/3), T=l-1-floor(l/3). As in the previous theorem, B/U>=binom(R,T). For l=4,5 both retained indices >=2 and R-1>=3m/5, giving B/U>=m^2/6. Thus signal/U>=7m^2/12>6q^2(m+6)>=(J+2K)/U; the strict comparison follows from 72(m+6)<77m and m>=11q^2. For l=6..10 both indices >=3 and R-2>=m/2, giving B/U>=m^3/48. Signal/U>=7m^3/96>m(m+11)>=11q^2(m+11)>=(J+2K)/U. This excludes every quotient through ten.

Now l>=11 and m>=11q^2>=49q. The full classification in section 2 of the lower-prime theorem applies (including a 3-spectator). An annihilator rules out primitive resonance, so b,t in qG and F_q=0. As 2 is invertible, x=t-ka0 lies in qG too. The scalar implies 2<=a<=q-1; a=q-1 would give 2q l=(m-2)(q-2), impossible mod q because q|m and q>=7. Therefore a<=q-2. From the first positive term, l>=(m-2)/(q(q-1)), hence k>=n/q^2. This proves part 1.

## 2. Every smaller prime must be primitive

Fix p<q dividing n, write m_p=n/p and l_p=floor(k/p). The size bound gives k>=q N>=q P_p, m_p>=q^3 and l_p>=q>=7. If p=3, [A69's order-three theorem](mixed-three-singletons-agent69.md), blob 478816f9ae54f2ecf254e424f3e7d8d610b30ca7, gives rank one, primitive direction, p|u,x in pG; here k>q>=7 so its nonconstancy form applies. For p>=5 and l_p>=14 the full prime-layer theorem applies because m_p>=343 and m_p>=5p. We show the same conclusion (primitive or scalar) also for l_p=7..13 in this mass range.

In that band m_p>=q^3>13p(p-1)+15. Indeed for p<=q-2 and q=7+y the gap q^3-13(q-2)(q-3)-15 is y^3+8y^2+30y+68. The annihilator scalar cannot be zero: for digit >=2 it is >1, and digit 1 has the negative bound. A nontrivial target phase with annihilator has conjugate signal >=B_p/4. The primitive phase geometry gives a conjugate of magnitude >=B_p/(2l_p) whenever the coefficient vector is nonconstant. So in any nonresonant case signal >=B_p/(2l_p). Here B_p=binom(m_p-3,l_p-1), U_p=binom(floor(m_p/3),floor(l_p/3)). Vandermonde's retained index and its complement are >=4 and the top minus three is >=m_p/2, so B_p/U_p>=m_p^4/384. Signal/U_p>=m_p^4/(384*26)>14p^2(m_p+14)>=(J+2K)/U_p, since m_p+14<2m_p and m_p^3>=q^9>7^7 p^2>2*14*384*26 p^2 (the weak middle inequality suffices). This excludes all nonresonant cases in the band.

For p>=5, a scalar at p cannot coexist with the scalar at q: by section 4 of the lower-prime theorem, the congruence difference D0=(q-1)a_p(p-a_p)-(p-1)a(q-a) is divisible by n, and |D0|<p q^2/4<n. Equality D0=0 produces the positive-leading, negative-constant quadratic with distinct positive roots p,q, impossible. Therefore every smaller p has rank one, primitive direction, p|u and x in pG. Rank one for a finite abelian primary group means cyclic.

## 3. Digit lifting with a 3-spectator, including base prime 3

We give the precise extension of [A70's arbitrary-prime digit theorem](prime-digit-lift-agent70.md), blob d4d17be58b842b130476435cfa8d94d09f88c99a, section 2. If G=C_P x H, P=p^A, p any odd prime, H odd coprime to p, b primitive on C_P, z=p^j,j>=2,z|P, h=z/p, F=P/z, M=n/z, s=floor(k/z), and h|u,x in hG, then **if M>=300, s>=7 and p^2<=M**, uniformity forces z|u,x in zG. No restriction on the least prime of H.

For completeness the two essential geometric contrasts and the tail estimates extend as follows. Normalize b_P=1, write k=(ps+c)h-1, 1<=c<=p, t_P=((2ell+1+2pw)h-1)/2 with 0<=ell<p,0<=w<F. For order-z test eta trivial on H and eta(b)=zeta_z, the exact coefficient formula in A70 section 2 (derived from the [fifth digit formula](five-digit-lift-agent70.md), blob 55f47ac7e400dd05032c1e8c4224cb30fa67ba61) follows by canceling the distinct deleted factors, summing the f cyclic roots and using foreign character orthogonality. It has f|F,d|exp H,i=fd v, 1<=v<z a p-unit, progression j'=t_P-iE0 mod fz inside 0<=j'<=(k-i) mod zfd, weight f R_d(j'b_H-t_H) and signed binomial binom(M/(fd)-2,floor((k-i)/(zfd))). This derivation uses only that p is odd and b_P is a unit.

For the leading f=d=1 vector put A0=binom(M-2,s), B0=binom(M-2,s-1). On E0,E0-1 units the two triangle counts P_r,W_r have constant sum by the three-residue identity, so the coefficient contrast equals (A0+B0) times the P_r contrast up to sign. If c<p choose E_C=(C h+1)/2, C=1,3,...,2p-1. These are lifts of one interior residue mod h (also for p=3, h>=3). The triangle equation is i+2j'=d' h-1, 1<=d'<=2c-1, 1<=i<=L_d h-1, parity i=d'-1 mod2, p not dividing i, and d'+C i=2ell+1 mod p, L_d=min(d',2c-d'). Before the last congruence the count is (p-1)L_d h/(2p), by subtracting parity-matched p-multiples. For each such i with d'=2ell+1 mod p only C=p qualifies; every other i qualifies for exactly one C!=p. Thus

 (p-1)P_r(E_p)-sum_(C!=p)P_r(E_C)
 = (p-1)h/(2p) * (p sum_(d'=2ell+1 mod p)L_d-c^2).

The parentheses are nonzero since 1<=c<p. Some interior contrast therefore has magnitude >=z(A0+B0)/(2p^2). Uniformity would make all those fiber coefficients equal by Phi_z. If c=p but ell!=(p-1)/2, compare E0=0,h. Now W=0, P(0)-P(h)=h[(p-1)/2-ell] by the p residue classes of unit indices, and leading contrast >=z A0/p. The outer equality requires endpoint coefficient c0. Average the moments of maximal-order characters (all primitive P tests and all order-e tests on H, e=exp H). Their mean on b is zero because P>=p^2 and b_P primitive, so average gives c0. The normalized primitive P Ramanujan weights are 1 on P-multiples, -1/(p-1) on other P/p-multiples, zero otherwise; absolute mass <=2e on the progression interval of length <=Pe. These are precisely A70's geometric steps, valid without p>=5.

For higher fd>1 we now have fd>=3. Set U0=binom(floor(M/3),floor(s/3)). All their binomials and maximal comparator binomial are <=U0 by increasing-half monotonicity (quotient one uses 1). Let A(d) count order-d foreign characters. Each progression has at most d terms, |R_d|<=A(d), so two coefficient progressions differ by at most 2d A(d). There are at most (p-1)z/p relevant v. Summing with sum_f f<=pF/(p-1) and sum_d d A(d)<=|H|^2 gives Jc<=2z F |H|^2 U0<=2z M^2 U0. The averaged maximal comparator bound is Kc<=2z e (p-1)F phi(e)/p * U0<=2z F |H|^2 U0<=2z M^2 U0. These bounds hold equally if p or a foreign prime is 3.

It is sufficient for either contrast that A0/U0>8p^2 M^2. Put R=M-2-floor(M/3), T=s-floor(s/3). The retained Vandermonde term is binom(R,T); both indices >=5 for s>=7, M>=300 and reduced size, and R-4>=M/2. Thus A0/U0>=M^5/3840>8p^2 M^2, since p^2<=M and M^2>=300^2>8*3840. This forces c=p, ell=(p-1)/2, exactly z|u,x in zG, proving the new digit threshold for every odd p.

Return to section 2. At every successive p^j|P_p, M=n/p^j>=q^3>=343, s=floor(k/p^j)>=q>=7, p^2<=M. Starting with first alignment p|u,x in pG, iterate the digit theorem until full P_p divides u and x in P_pG. This proves part 2.

## 4. Squared foreign divisibility

The exact scalar congruence from section 4 of the lower-prime theorem gives n | a(a-q)+(q-1)u^2. At any smaller prime p, P_p|u and P_p|n, so P_p|a(q-a). Since p!=q, exactly one digit is divisible by P_p. Orient by complementation for this individual prime so that the digit divisible by P_p is a; the complementary digit and quotient are q-a,m-l-1, the complementary u is n-u, and the scalar equality is unchanged by the swap. Both quotients are positive. In this orientation P_p divides m,l,a.

The scalar identity after clearing denominators is

 a(a-1)(m-1)(m-2)=(q-1) l ((q+2a)m-4a-2q l).

The factors a-1,m-1,m-2 are p-units because p odd, while l and the bracket are divisible by P_p. It follows that v_p(a)>=2 v_p(P_p)+v_p(q-1). Undoing the orientation, this means P_p^2 p^(v_p(q-1)) divides exactly one of the two original digits. Multiplying over all smaller primes proves D^2 V|a(q-a). As both digits are between 2 and q-2 and 4a(q-a)<=q^2-1 for odd q, all the announced exclusions follow.

## 5. Formal evidence and scope

[Lean 4.36.0-rc2](../sims/UpperPrimeMass67.lean) checks 21 arithmetic declarations (five axiom-free; the others only propext, Classical.choice, Quot.sound), including the exact hinge, both quotient-one endpoint/concavity formulas, low-band margin bases, scalar factorization, complement symmetry, the common divisor of the bracket, and product bound. No sorry or native_decide. The character geometry and Vandermonde arguments are analytic; not claimed end-to-end formalized.

This resolves a broad complementary direction class beyond the previous theorem: a sufficiently massive upper prime with an annihilator and larger total lower-prime mass, even when every smaller primary is cyclic and its direction primitive. It also gives necessary restrictions when the size/mass test does not yet exclude. The [high-mass extension](high-mass-small-foreign-agent67.md) removes N>=11 when P_q>=q^4 and excludes all such non-elementary primaries; this manuscript alone does not settle P_q=q^3,N<11, upper primary order q or q^2, or very large q compared with all lower primaries. The A69/A70/A81 and prior A67 analytic dependencies are explicitly identified; independent review and scoped external priority remain pending. No new original-problem count.
