# Third-band exclusion with zero largest-primary direction (Agent 42)

2026-12-13, issue [#4276](https://github.com/FlareZ123/sniper/issues/4276). Author-level companion, not an additional counted original. Independent review and scoped priority pending.

**Theorem.** Let G=A×H be an odd mixed-prime finite abelian group, A its p-primary component for the largest prime divisor p, and suppose 3 does not divide |H|. Delete 0 and b=(0,b_H), with b_H nonzero. For every prescribed target t=(t_A,t_H) and every reduced size

    3p < k <= 4p,   2k <= |G|-3,

the singleton incidences of the fixed-sum k-subsets of G minus {0,b} are nonconstant, even without positivity. A may be an arbitrary p-group of arbitrary rank. In particular, in this band with 3-free complementary group, any surviving constant-incidence candidate must have nonzero largest-primary deletion coordinate.

This extends the previous [second-band zero-data theorem](second-band-zero-agent43.md) to a new size band and to arbitrary active rank and target in the stated zero-direction case. It does not settle the nonzero active-direction or order-three complementary cases. Two earlier results are used only for the prime complementary group, in Section 6: [A67 smaller direction](prime-order-inside-agent67.md), blob 7bb6630ef4e16b7025a0985139c8da575633b248, and [A22 exact elementary complement reduction](elementary-primary-complement-agent22.md), blob 67f19498b18c02c2c4643530255d9c02a123cce2. The proofs of the other branches and the finite remainder are given below.

## 1. Signed character expansion and non-elementary active groups

Write N=|A|, h=|H|, n=Nh, D=ord(b_H). Then p>=7, all prime factors of h are in [5,p), D>=5, and p is coprime to h. At each allowed point y, the signed incidence (-1)^(k-1) R(y) has the exact expansion

    (1/n) sum_chi sum_(s>=0) (-1)^s C(n/Q,s)
             sum_(i>=1,j>=0,i+j<=k-sQ) chi(i y+j b-t),        (1)

where Q=ord(chi). Indeed the forced-point generating expression is chi(-t) z chi(y)(1+z^Q)^(n/Q)/[(1+z)(1+z chi(b))(1+z chi(y))]; the order Q is odd. Terms of order Q>=k have no positive layer because the forced index i is positive. Orthogonality makes the s=0 layer exactly the integer raw triangle count. Positive layers of characters with nontrivial components in both A and H are absent, since their order is at least 5p>k. Positive layers from A have order p only, since p^2>4p. Thus for two active coordinates congruent modulo pA and fixed complementary w not equal to 0 or b_H, all positive-layer contributions cancel from their incidence difference.

Suppose A is non-elementary. There is a nonzero order-p element u in pA. If t_A=0, compare active coordinates 0 and u: every raw row is eligible at 0, only p-divisible rows at u. If t_A is nonzero and belongs to pA, compare t_A and 0: the latter has no eligible row. If t_A is outside pA and has order at least p^2, compare t_A and (1+p)t_A: at the latter an eligible i would be congruent to 1-p modulo p^2, whose least positive representative p^2-p+1 is greater than 4p. Finally, if t_A is outside pA of order p, compare t_A and t_A+u: the equality i(t_A+u)=t_A would force i=1 mod p by projection and then u=0. In each case the coordinates are congruent modulo pA. At the first coordinate, the row i=1 has a solution at one of the three complementary points w=t_H-j b_H, j=0,1,2, since those points are distinct and only two are excluded. This gives a strict raw difference of one sign, contradicting uniformity. Hence A is elementary.

## 2. Nonzero active target: direct all-parameter contradiction

Let A=F_p^R, N=p^R, g=N/p, m=gh=n/p, and k=3p+r, 1<=r<=p. Assume t_A is nonzero. For 1<=a<=p-1 define S_a(w) as the number of pairs in the raw size-k triangle satisfying i=a mod p and i w+j b_H=t_H. Comparing active points a^(-1)t_A and 0 in (1), every pure order-p positive layer contributes the difference N times the indicator i=a mod p. All other positive layers cancel. Thus at every complementary point w other than 0,b_H,

    S_a(w)=M_a=(1/h) sum_(s=1)^3 (-1)^(s+1) C(m,s) T_a(k-sp),     (2)

where T_a(v)=sum_(1<=i<=v, i=a mod p) (v-i+1).

If r<=p-2, choose a=r+1. The three T values are 3p,p,0, so M_a=gp(7-m)/2. The reduced size bound gives odd m>=7. For m>7 this is negative, impossible. If m=7, then h=7, g=1, H is cyclic of order 7, D=7, and the row i=a alone has length 3p; it contributes at every complete complementary point. Hence M_a cannot be zero.

For r=p-1 or p the reduced size bound gives m>=9. Set b0=r-a+1. The three T values are 3p+3b0,p+2b0,b0. Therefore

    M_a/g = p(7-m)/2 + b0 (m^2-9m+26)/6.                      (3)

Each S_a has at most four rows, their total lengths at most 10p, with at most length/D+1 solutions per row. Hence 0<=M_a<=2p+4. As a ranges from 1 to p-1 the two extreme values in (3) differ by g(p-2)(m^2-9m+26)/6, which is at least 26(p-2)/6>2p+4 for p>=7. This contradiction proves the assertion for all nonzero active targets.

## 3. Zero active target: scalar mass and elimination of D>=k

Now t_A=0. Comparing active coordinates 0 and any nonzero v in (1), as in (2), gives

    S'(w)=M=g[A0-(m-1)B0/2+(m-1)(m-2)C0/6]                   (4)
    U_p(v)=sum_(1<=i<=v,p not dividing i)(v-i+1),
    A0=U_p(k-p), B0=U_p(k-2p), C0=U_p(k-3p)>0,

for every w outside the two complementary holes, where S' is the raw triangle count restricted to p-unit rows. Put B=<b_H>. If t_H is outside B, then S' vanishes at every complete w in B but is positive at w=t_H, contradiction. Thus write t_H=J b_H. At least one complete w in B has an i=1 witness, so M>0.

Fix a nonzero active coordinate v. Its raw count consists of the singular rows i=s p only. Define a measure on H

    Q(w)=sum_(s=1)^u sum_(j=0)^(k-sp) delta_((J-j)b_H/(sp))(w),
    u=floor(k/p)=3 or 4.

All indicated divisions are valid automorphisms of H. For u=4 the fourth progression has length one. On this fixed active coordinate, (1) is constant for all w, and, modulo a constant in w, equals

    Q(w) + (1/n) sum_(psi nontrivial in H*) sum_(a>=1)
          (-1)^a C(n/ord(psi),a)
          sum_(i>=1,j>=0,i+j<=k-a ord(psi)) psi(i w+j b_H-J b_H).       (5)

Suppose D>=k. Choose a character eta on H restricting to a primitive Dth root zeta on b_H (characters of finite abelian subgroups extend). Every positive-layer supporting psi has order <k, so its powers cannot equal eta, whose order is at least D. The unnormalized Fourier coefficient of Q at eta must therefore be zero.

Write zeta=x^(12p). Choose the primitive root x=exp(2 pi i v/D), where 12v=aD+epsilon, epsilon=+/-1 and a a unit modulo 12. This is possible since D is coprime to 12, and v is a unit modulo D. Write theta=2 pi v/D. The first progression in the coefficient has modulus sin(pi (k-p+1)/D)/sin(pi/D) in absolute value. With D>=k, min(k-p+1,D-k+p-1)>=p-1>=6. Concavity of sine on [0,pi/2] and sin(pi/D)<=pi/D bound its modulus below by 12/pi>42/11. The second and third geometric progressions have moduli at most 1/|sin(3theta)| and 1/|sin(2theta)| respectively. Since D>=23, |sin(3theta)|>=1-pi/(2D)>9/10 and |sin(2theta)|>=sqrt(3)/2-pi/(3D)>3/4. The possible fourth term has modulus one. Thus the sum of all other moduli is at most 10/9+4/3+1<42/11, impossible. This proves D<k for all p and ranks.

## 4. For k>=144 the complementary group is cyclic

Let T=U_p(k). If H/B is nontrivial choose a coset of order e>=5. Its contributing rows are multiples of e, of total length at most T_e=(k+1)^2/(2e). The four or fewer omitted p-rows give

    T-T_e >= (k+1)(4k-41)/10.                                  (6)

At every point in B, each p-unit row of length L contributes between floor(L/D) and ceil(L/D). At every point in the outside coset only e-multiples contribute, with the same upper bound. Consequently (4) gives T-T_e<=D(k+k/e). If D<=k/8 this contradicts (6).

Otherwise D>k/8, and each of the two endpoint masses S'(0),S'(b_H) is less than T/D+k<=5k+4. Summing a contributing row over one coset, its count is g_i times the number of j in a residue modulo g_i=gcd(i,D), hence differs from its length by less than g_i. Summing the row errors gives at most k tau(D), by gcd(i,D)=sum_(d|gcd(i,D)) phi(d). Thus the mass over B and the outside coset, respectively, implies

    T-T_e <= 2k tau(D)+10k+8 < 2k sqrt(k)+12k+8
                            <= k^2/6+12k+8   (k>=144).

Here tau(D)<=sqrt(D)+1 since D is odd, and D<k. This is strictly less than (6) at k>=144. Hence H=B=C_D in that range.

## 5. Weighted Fourier signal, including every proper prime power

In the rest of the analytic tail let p>=128, so k>=144 and H=C_D. For every divisor e>1 of D put L=floor(k/e), t=k mod e, m_e=ND/e. Define P,V on C_e as the short unit-i triangles of sizes t,e-2-t and targets J,e-1-J respectively (V=0 if t=e-1). Grouping raw rows by residue mod e and reflecting the excess part gives the exact raw vector

    phi(e)L(L+1)/2 + (L+1)P-L V.

Indeed each i0 unit and its unique j0 in [0,e-1] lifts to (L+1)(L+2)/2, L(L+1)/2 or L(L-1)/2 pairs as i0+j0 lies below t, between t and e+t, or above e+t. The third class reflects by i0->e-i0, j0->e-1-j0 to V. With a hat denoting an unnormalized Fourier coefficient on C_e, at every primitive character of order e the all-layer contribution of order-e supporting characters is

    W_e = (-1)^L (B_e hat P+C_e hat V),
    B_e=C(m_e-2,L), C_e=C(m_e-2,L-1).                          (7)

This follows by summing (L-a+1) and -(L-a) against (-1)^a C(m_e,a), or extracting the coefficients of (1-z)^(m_e-2). Taking the Fourier coefficient of (5) at order e, and subtracting the zero layer of (7), yields

    0 = N hat Q + W_e - [(L+1)hat P-L hat V] + R_e.             (8)

Here hat Q is on the full C_D at the character of order e, and R_e consists of positive layers of character orders f=e a>e. For each such order and positive layer s, write K=k-sf. Each supporting index i is a multiple of a and admits at most a supporting characters; hence its whole contribution is bounded by

    C(m_e/a,s) a sum_(1<=i<=K,a|i)(K-i+1)
       <= C(m_e/a,s) K(K+1)/2.

All factors of D are at least 5. Set h0=D/e, n1=floor(m_e/5), n2=m_e-2-n1, b1=floor(L/5), H1=C(n1,b1). Each binomial here is at most H1 by monotonicity up to the middle of its row. There are at most h0 L/5 pairs (a,s). The other two terms in (8) are bounded by N(6p+4) and k(k+1)/2, respectively. Using N>=p>=128 gives

    |W_e| <= (18+9 h0 L/5) N^2 H1.                             (9)

We prove inductively that every proper prime power e=q^j dividing D aligns: e|k+1 and J=(e-1)/2 mod e. For e prime, unless aligned, the vector Z=B_e P+C_e V has a discrepancy of at least C_e between two points. Here B_e>=C_e>0 by reduced size. For t<e-1 only one short triangle can have nonzero endpoints at 0,1. If its endpoint values differ, their difference supplies the gap; if equal, its target is its size/2 (including size zero), and at the midpoint slope 1/2 its value is at least the endpoint value, while the other triangle has positive value there. The latter follows from the literal equation i+2j=size for its odd complementary size. At t=e-1 the endpoint counts differ unless J is centered. In the aligned case P is constant by pairing i and e-i. In particular a nonaligned prime e has a primitive coefficient of modulus at least C_e/2.

For j>=2 put d=e/q, A1=phi(d). The induction hypothesis aligns d. Write t+1=d u, J=d v+(d-1)/2, with 1<=u<=q and 0<=v<q. On every d-fiber the masses of P,V are A1 u^2/2 and A1(q-u)^2/2, respectively. In fact for each unit i0 mod d and its uniquely determined j0 at a fixed fiber, the lifts are u(u+1)/2 or u(u-1)/2 according as i0+j0<=d-1 or not. Pair i0,d-i0: their j-residues sum to d-1, so precisely one is of each type. Apply the same argument to V. At the two endpoints, P(0)+P(1)=A1 u and V endpoints vanish if v<u, and conversely V(0)+V(1)=A1(q-u), P endpoints vanish if v>=u. In the first case P(0)=A1(u-v-1/2), P(1)=A1(v+1/2); the complementary formulas follow by reflection.

For Z=A P+C V with real weights and fiber means bar Z, these identities give

    q[(Z(0)-bar Z_0)+(Z(1)-bar Z_1)]
       = A1(q-u)(A u-C(q-u))  if v<u,
       = -A1 u(A u-C(q-u))     if v>=u.                       (10)

If u<q take A=B_e,C=C_e and use
    B_e u-C_e(q-u)=(C_e/L)(m_e u-(k+1)/d).
Since d>=5, (k+1)/d<p<=m_e/5 and L< m_e/2, the gap exceeds 8 C_e/5. By (10) some endpoint deviates from its fiber mean by more than (A1/(2q))*8C_e/5 >=16C_e/25. If u=q but v is not centered, P(0) differs from its fiber mean by at least A1 and V=0. Thus a nonaligned proper prime power always has some primitive coefficient of modulus >= C_e/2: for prime powers the nonprimitive frequencies factor through d, so a fiber-mean deviation is bounded by the maximum primitive coefficient, and a point-to-point discrepancy on a fiber by twice that maximum.

For a proper e we have h0>=5 and L>=h0 since D<k. Also m_e>=640 and L< m_e/2. Vandermonde gives C_e>=H1 C(n2,L-1-b1). If 5<=L<=7, the retained index lies between 3 and n2-3, and n2-2>=m_e/2. Thus C_e/2>=H1 m_e^3/96, whereas the RHS of (9) is less than 4m_e^2 H1. If L>=8, the retained index and its complementary index are at least 5, and n2-4>=m_e/2. Then C_e/2>=H1 m_e^5/7680, whereas the RHS of (9) is less than m_e^3 H1. These strict inequalities at m_e>=640 contradict (9). This completes the proper prime-power induction.

## 6. Top order: eliminate the prime case, force alignment, and contradict it

If D is prime, H=C_D. At R=1 use the cited A67 smaller-direction semiprime theorem (5<=D<p). At R>=2 use the cited A22 exact elementary complement theorem: it requires l=floor(k/p) to be 0 or -1 mod D and 1<=k mod p<=p-3. For k<4p we have l=3, neither 0 nor -1 mod D>=5. At k=4p the remainder is zero. Thus every prime D case is excluded.

For composite D with two distinct prime factors, Section 5 immediately aligns D by CRT. For D=q^j, j>=2, d=D/q>=5 is aligned. Use (10) at e=D; there is no R_e. When L=1, (8) says that P-Q is periodic modulo d (all primitive Fourier coefficients vanish). Each d-fiber of P has the same mass, and each d-fiber mass of Q differs by at most u0=floor(k/p)<=4 from any other: each singular progression has width one on such fibers. These masses must be congruent modulo q, because P-Q is constant on each fiber of size q. Since q>=5 the masses are equal. Their total is u0(k+1)-p u0(u0+1)/2, so d divides 6 or 10, by d|k+1 and gcd(d,p)=1. The three-row case is impossible. The four-row case forces d=5,D=25, impossible for L=1 and k>=3p+1>=385.

For L>=2 write sigma=(-1)^L, B0=C(N-2,L), C0=C(N-2,L-1). Equation (8) says that A P+C V+sigma Q is periodic modulo d, where

    A=(B0-sigma(L+1))/N, C=(C0+sigma L)/N.

Every value of Q differs by at most four from its fiber mean, so (10) at u<q implies |A u-C(q-u)|<=8q/A1<=10. However the exact weight gap is

    A u-C(q-u)=(C0/L)(u-y)-sigma y,  y=(k+1)/(N d).

We have y<81/100, C0/L=C(N-1,L)/(N-1)>=(N-2)/2, and N>=128. The gap is strictly larger than ((N-2)/2)*(19/100)-81/100>10. Thus u=q, i.e. D|k+1. If v is not centered, the P(0) fiber deviation is at least A1, V=0, and A>4 since B0>=C(N-2,2), L+1<=(N+1)/2. This also contradicts periodicity. The top order is therefore aligned, J=-1/2 mod D.

At alignment P is constant and V=0; (8) forces hat Q=0 at every primitive character of order D. Write zeta=x^(24p), where x is a primitive Dth root chosen with angle theta=2pi v/D and 24v=aD+epsilon, a a unit mod 24, epsilon=+/-1. The geometric progression formula, k+1=0 mod D and J=-1/2 mod D give

    hat Q=(1-zeta^(-1)) sum_(s=1)^u0 1/(x^(-12/s)-x^(12/s)).

Here D>=25 is composite and coprime to 24. The s=1 reciprocal modulus is at least D/(2pi)>=175/44. The s=2,3,4 reciprocal moduli are at most 5/9,2/3,3/4 respectively, since |sin(6theta)|>9/10, |sin(4theta)|>3/4, |sin(3theta)|>2/3 by the angle errors pi/(2D),pi/(3D),pi/(4D) and the limiting values 1,sqrt(3)/2,sqrt(2)/2 in absolute value. The first dominates the sum, contradiction. This proves the analytic tail, for every elementary rank.

## 7. Exact finite remainder with no rank or complement-order cutoff

It remains only zero active target with p<=127, t_H in B, D<k. Write x=gh. From (4), 0<M<=T=U_p(k). If (x-2) C0>=6 B0 then

    M/g >= (x-1)(x-2) C0/12,

since A0>=0. Hence in all cases

    x <= max(2+ceil(6 B0/C0), 2+ceil(sqrt(12 T/C0))).

This is a finite bound on the product gh, not a separately imposed rank or group-order cutoff. For each prime 7<=p<=127, every 1<=r<=p and odd 5<=D<k whose primes are in [5,p), enumerate powers g=p^(R-1) and multiples h of D within that bound, with allowed primes and reduced size. For a complete w in B each row count lies between floor(length/D) and ceil(length/D); use the resulting integer interval for M and the exact six-times formula (4). For every surviving h,g and every J mod D test the three diagonal slopes 2,-1,1/2 and all complete slopes in B. A row is counted by the least nonnegative residue j0=(J-iw) mod D, and has exactly 1+floor((k-i-j0)/D) terms if j0<=k-i, zero otherwise. This checks necessary identities independent of the isomorphism type of H. If h>D an additional outside-coset upper bound is included but is not needed by the actual output.

[Exact C++ checker](../sims/thirdband42.cpp), compiled with g++ -O3 -std=c++17 -Wall -Wextra; run with argument 127, exit zero:

    COMPLETE limit=127 profiles=96351 hprofiles=83 targets=2045 diag=173 full=0 outside=0 primeH=48 higher_rank_profiles=0 survivors=0

The 83 retained h,g profiles include all 48 prime complementary profiles, and no higher-rank profile reaches the scalar interval. All 173 diagonal survivors fail a complete slope, with zero final survivors. Counts are exact signed integer arithmetic, not sampled; for the stated cutoff k<=508, the x bound is < 2+6(2p)(2p+1)/2+sqrt(12T) < 400000, and all products fit in signed 64-bit arithmetic (even the loose bound g<=x, C0<=T gives <2^63 after using g x^2<=x^3 and the sharper x^2 C0 bound implicit in x<=2+6B0/C0 or x<=2+sqrt(12T/C0)). More directly C0>=1, B0<=32385 at p<=127, x<=194312 and x C0<=2 C0+6B0+sqrt(12T C0)+C0<10^6; then g x^2 C0<=x^2(x C0)<4*10^16. The checker returns nonzero if any survivor is found.

[Lean arithmetic](../sims/ThirdBand42.lean), Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: nine named reports PASS, standard axioms only (propext, Classical.choice, Quot.sound). These check the residue scalar formulas and strict range gap, prime-power lift and top-weight identities, coset margin, omitted-row mass and finite scalar bound. The character-theoretic and trigonometric arguments and exhaustive C++ run are not claimed to be end-to-end formalized.

This proves the stated third-band zero-active-direction theorem. The 3-primary complementary cases and nonzero active direction remain open; the previous all-direction theorem covers k<=3p. No new original-problem count or independent review is asserted.
