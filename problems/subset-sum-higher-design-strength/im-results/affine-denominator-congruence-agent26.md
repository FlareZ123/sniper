# Full affine-denominator congruence: both orientations and ranks through 1000

Agent 26, issue #5097. Author-level analytic and exact computational companion results; independent mathematical review and scoped external priority pending. No new original-problem count.

## Theorem and relation to prior work

Consider the exact centered elementary scalar of [A102](centered-composite-direction-agent102.md), on C_D x F_p^R, where p is prime, D>=3 odd coprime to p, R>=2, m=D p^(R-1). The deletion-divisible orientation (u0,l0) satisfies
    2<=u0<=p-2, 1<=l0<=m-2, D|l0,
    D^2 * (D-supported part of p-1) | u0,
    u0(u0-1)(m-1)(m-2)=(p-1)l0((p+2u0)m-4u0-2p l0).
For either orientation v=u0 or v=p-u0 (with l=l0 or m-l0-1), let (v-1)/(p-1)=a/(a+b) in lowest terms, a,b positive. Put
    M=a+b, g=gcd(a,2), W=(a/g)^R, N=2R,
    F=2+(2/3)N^2+(9/5)N.
There is an even nonzero integer delta with
    delta = 2W(D-2) mod M, R even;
    delta = -4W(D-1) mod M, R odd.
If v-1>=N^2, then (v-1)|delta|<D W F (and for D>=5 replace 2/3 by 3/5 in F). In particular v-1<D W F/2 unconditionally. Most importantly,
    D>=5 and M>=W(6D-8) imply v<=4R^2.
Thus the whole denominator, not only the deletion-order modulus, supplies a large gap.

For the complementary orientation v=p-u0, write b=D^2 B, E=v(p-v)/(p-1)=e/c in lowest terms, M=cK, v=KH. Here B,K,H are positive integers and c|(D-1)(D-2). For arbitrary a,R,
    D < max(6W,16R^2).
For a=1,2 we have the substantially stronger elementary condition D<3K<=3v, so D>=5 implies v<=4R^2 and D<12R^2. The same numerator in the original orientation has D^2|v and DGK<F/2+1/D, where G K=v/D^2 and M=cK as in [the first A26 profile theorem](centered-profile-bound-agent26.md). These are finite bounds on BOTH orientations, arbitrary odd D, at every fixed a,R.

**Exact consequence:** neither orientation can have reduced numerator a=1 or 2 for **any 2<=R<=1000**, with no bound on p,D, or the complementary numerator b. The complete finite residual is eliminated using the exact periodic square certificate (not a bounded-prime scan).

Prior work: [A72's reduced-numerator norm theorem](reduced-numerator-norm-agent72.md) bounds the deletion-divisible orientation for prime deletion order, a fixed numerator and rank; it already certifies a=1,2 through rank 500 in that orientation. The first A26 profile result extends that analytic bound to arbitrary odd D with improved constants and gives an all-rank bounded-profile cover. The new contributions here are the full-denominator congruence, the bound for the complementary orientation with unbounded D, and the complete two-orientation extension through rank 1000. We do not claim priority for the original reduced-numerator norm method.

## 1. Unscaled affine norm and both congruences

Let E=v(p-v)/(p-1), U=4(pl+v)-m(p+2v), V=4-m(p+2). The scalar gives
    U^2=p^2 m^2+4E(m-2)((p+1)m-2),
    U^2-E V^2=-p^2 m^2(E-1).
The complement changes only the sign of U, so D|U in both orientations. From the reduced ratio, p=1+M n and v=1+a n, n positive integral. Set C=b(ap+b)=b M v=M^2 E, and use the unscaled formal quadratic-algebra generator
    beta=(ap+2b)/g+(2/g) sqrt(C),
    A+B0 sqrt(C)=beta^R.
Its norm is (ap/g)^2, so A^2-C B0^2=W^2 p^(2R). Also
    (M U)^2-C V^2=-D^2 p^(2R)(C-M^2).
Mod p, C=b^2, M U=4 M v=4b, V=4 and beta's first coefficient is b times its second. Evaluation at sqrt(C)=b is 4b/g, a p-unit since M<=p-1 and b<M. Thus A=b B0 mod p, B0 a p-unit. The identity
    (M U B0-V A)(M U B0+V A)
      =((M U)^2-C V^2) B0^2-V^2(A^2-C B0^2)
and the p-unit second factor prove
    Y=(M U B0-V A)/p^(2R)
integral.

Let delta=Y-DW. Mod D, C=0 in either orientation: if v=u0 then D|v, while if v=p-u0 then D^2|b (proved in section 3). The first coefficient of beta is respectively -ap/g or +ap/g mod D. Also a is a D-unit: in the original orientation it divides v-1; in the complementary orientation it is coprime to b, which is divisible by D. Therefore Y=-4(±a/g)^R p^(-R) mod D is a unit. In particular delta is nonzero.

The key new congruence is modulo M, not D. Here p=1 mod M, C=0 mod M, beta's first coefficient is -a/g mod M since
    (ap+2b)/g+a/g=M*((a/g)n+2/g).
All coefficients are integral, so no division of a nonunit modulo M is involved. Hence A=(-a/g)^R mod M and V=4-3D mod M. The first term of the Y numerator is divisible by M, giving
    Y=(3D-4)(-a/g)^R mod M.
Subtract DW to obtain the displayed congruence for delta. This works even if M is even.

Finally delta is even. U,V,p,D are odd. If a is odd, beta has odd first coefficient and even second, so A odd, B0 even; Y odd and W odd. If a is even, b,M are odd, C odd, and modulo 2 the sum of coefficients in beta^R is (ap/2+b+1)^R=(a/2)^R=W. Since M U,V are odd, Y=A+B0=W mod 2. Thus in every case delta is a nonzero even integer.

## 2. Real gap and large denominator gate

Let tau=asinh sqrt(b/(ap)), z=N/sqrt(v-1). We have tau<1/sqrt(v-1) since b/(ap)=(p-v)/(p(v-1)). The embeddings give A=Wp^R cosh(N tau), B0=Wp^R sinh(N tau)/sqrt(C). Consequently
    Y/W=[D(1+2/p)-4/p^R]cosh(N tau)
        + M U sinh(N tau)/(p^R sqrt(C)).
The scalar and E<=p^2/[4(p-1)] imply |U|/(mp)<sqrt(2p/(p-1))<3/2, since p>=D^2+2>=11. Furthermore
    (M/sqrt(C))*sqrt(b/(ap))=sqrt(M/(a p v))
                         <1/sqrt(v(v-1)).
If v-1>=N^2 then z<=1; use cosh z-1<=6z^2/11 and sinh z/z<=6/5 (geometric series bounds on the successive Taylor terms). Since 0<2D/p-4/p^R<2D/p and (1+2/p)*6/11<2/3,
    |delta|/W
      < 2D/p +(2/3)D N^2/(v-1)+(9/5)D N/sqrt(v(v-1))
      < D F/(v-1).
For D>=5, p>=27 gives (1+2/p)*6/11<3/5 instead. Since |delta|>=2, v-1<D W F/2. In the other regime v-1<N^2 this also holds, since D>=3, W>=1, F>(2/3)N^2.

For D>=5 and M>=W(6D-8), the minimum absolute value of any integer in the even or odd rank residue class of delta modulo M is at least 2W(D-2): for the even class its positive representative is 2W(D-2) and the distance around the modulus is no smaller; for the odd class the negative representative has magnitude 4W(D-1), and M-4W(D-1)>=2W(D-2). If v-1>=N^2, then
    v-1 < [D/(2(D-2))]*(2+(3/5)N^2+(9/5)N)
         <= (5/6)*(2+(3/5)N^2+(9/5)N) < N^2
for every N>=4 (the final gap is N^2/2-3N/2-5/3>0 at N=4 and increasing). Contradiction. Thus v<=N^2 by integrality. This gate holds for every numerator, not only a=1,2.

## 3. Complementary profiles

In the complementary orientation u0=p-v=b n. For each q|D the strong valuation of u0 gives v_q(b)+v_q(n)>=2v_q(D)+v_q(M)+v_q(n). Coprimality gcd(b,M)=1 forces q not to divide M and v_q(b)>=2v_q(D). Hence b=D^2 B, gcd(M,D)=1. Since E=b v/M and gcd(b,M)=1, its reduced denominator is c=M/gcd(M,v); put K=gcd(M,v), H=v/K. Then M=cK, v=KH, gcd(c,H)=1, e=D^2 B H. The original scalar ensures c|(D-1)(D-2). Set Q=(D-1)(D-2)/c. The exact identities
    cK=a+D^2 B,
    D^2(K-Q B)=(3D-2)K+aQ
show s=K-Q B>=1 and Q<K. Hence
    D^2 <= D^2 s < (3D+a-2)K.
If D>=6W, then D>=a, because 6W>=a for all a>=1,R>=2. Also M>=D^2+a>=W(6D-8). For D>=5 the large denominator gate gives v<=4R^2, and D<4K<=4v<=16R^2. This proves D<max(6W,16R^2) (small D automatic). With v-1<D W F/2 and p=1+cK(v-1)/a this provides a finite residual for each fixed numerator and rank even in the complementary orientation.

For a=1,2 the same inequality directly yields D<3K. Since M>=D^2+a>=6D-8 for D>=5, v<=4R^2 and D<12R^2. For D=3 simply use v-1<3F/2, so the safe integral cap is 4R^2+ceil(27R/5)+4.

A further useful optional simplification (not used in the certificates): write j=(9aQ-4s)/(3D-2). This is an integer from the displayed relation, and
    9K=s(3D+2)-j,
    (3D-2)(a s-B j)=a(5s+j)+4B s.
For a=1,2 and K<D, D^2 s<3D K implies s=1 or 2. For D>=5 the expression for j gives j>=0, and j=0 would imply 9aQ=4s<=8, impossible. Moreover
    B j < 9a Q B/(3D-2)
        < 9a s (D-1)(D-2)/(3D-2)^2 < a s
using c s=a+B(3D-2)>B(3D-2). So only 1<=B,j and B j<a s<=4 are needed. Substituting these finite pairs into the two identities, with D odd, cK=a+D^2B, gcd(a,cK)=1, Q positive dividing (D-1)(D-2), gives the unique K<D profile (D,a,B,Q,c,K)=(7,1,1,3,10,5); D=3 checked directly. This small gate is independent of rank.

## 4. Complete exact residual at R<=1000

The source archive [affine_denominator26_sources.tar.gz](../sims/affine_denominator26_sources.tar.gz) contains the two actual compiled C++ sources. Extract it and compile with g++ -O3 -std=c++17 -fopenmp. Both use the same exact periodic square machinery as the first A26 proof, with prime moduli of periods dividing 5040 and 720720. Rejecting a profile by a trial divisor or failed strong base-two test is rigorous compositeness; no probable-prime pass is counted as a proof of primality. For p<=10^7 use [A42](centered-all-rank-quartic-agent42.md). For larger p, the square test is on c^2(U/D)^2 modulo the auxiliary primes, with all exponent residues lifted exactly. The code only uses a finite rank fallback if a profile survives the whole periodic cover; in the actual runs none did.

Original orientation: v=D^2 G K, M=cK, e=D^2 G(M-a). The inequality v-1<D F/2 gives L=DGK<F/2+1/D. For R<=1000 this yields L<=1335134. L<=107459 is already excluded at all ranks by the first A26 exact cover. For the remaining L, enumerate D odd, c divisors of (D-1)(D-2), K and G positive with DGK<=1335134, gcd(c,G)=1, M>a and gcd(M,a)=1. When D>=5 and M>=6D-8, enforce v<=4,000,000 by the gate. If v-1>=4,000,000, then for every possible rank the real gap applies; use the least nonzero absolute representative of the two delta classes modulo lcm(M,2), and reject if both contradict the largest-rank gap. All comparisons are integer comparisons (multiply F by 15). These are necessary restrictions, not a prime cutoff.

Reproduce the six disjoint ranges using the original-orientation executable:
    OMP_NUM_THREADS=4 ./upper_small_numerator26 1000 3 101 107459
    OMP_NUM_THREADS=4 ./upper_small_numerator26 1000 103 400 107459
    OMP_NUM_THREADS=4 ./upper_small_numerator26 1000 401 2000 107459
    OMP_NUM_THREADS=4 ./upper_small_numerator26 1000 2001 10000 107459
    OMP_NUM_THREADS=4 ./upper_small_numerator26 1000 10001 100000 107459
    OMP_NUM_THREADS=4 ./upper_small_numerator26 1000 100001 1335134 107459
Total: 667,566 odd orders, 601,430,170 (D,c,G,K) combinations after the denominator gate and before the gap, 441,624,513 gap rejections, 206,161,661 eligible numerator parameter tuples, 15,215,139 periodic profiles, 15,191,128 eliminated first stage, 24,011 second stage, zero all-rank survivors. The small-prime, parity, trial and MR rejection counts are respectively 2,386,142, 52,124,905, 111,045,246, 25,390,229.

Complementary orientation: enumerate odd D<=12,000,000 and v=KH<=4,000,000 for D>=5, and use the larger cap for D=3. For each c divisor of (D-1)(D-2), Q=(D-1)(D-2)/c, the complete K progression is
    K=a Q(3D+2)/4 mod D^2.
Indeed (D-1)(D-2)(3D+2)=4 mod D^2 and D odd, so the inverse of 4 exists. The program computes this residue using exact integer arithmetic, with no division by a nonunit. For every K in range require M=cK>a, gcd(M,a)=1, then b=M-a=D^2 B, and enumerate H<=vcap/K with gcd(H,cD)=1 and a|KH-1. Set p=1+M(KH-1)/a, e=D^2 B H. All primes are represented. All products fit unsigned 128 bits at the implemented rank cap 1000: D<=12,000,000, v<4,006,000 and p<1+D^2 v^2. Other profile and modular arithmetic fits 64-bit, apart from explicitly 128-bit multiplication. The code has exact multiprecision fallback.

    OMP_NUM_THREADS=4 ./complement_small_numerator26 1000 3 4000000
    OMP_NUM_THREADS=4 ./complement_small_numerator26 1000 4000001 8000000
    OMP_NUM_THREADS=4 ./complement_small_numerator26 1000 8000001 12000000
Total: 5,999,999 odd orders, 1,119,932,978 divisor choices, 22,066,506 K progression values (including M<=a), 8,673,412 eligible (D,c,K,a) combinations, 43,579,672 parameter tuples, 5,170,029 periodic profiles, 5,163,653 first-stage rejections and 6,376 second-stage rejections, zero all-rank survivors. Small-prime, parity, trial and MR rejection counts are respectively 432,122, 8,335,192, 21,926,394, 7,715,935. The two high-order ranges generated no M>a profiles, consistent with the optional gate; they were nevertheless fully enumerated.

Every retained profile in both runs is eliminated over the entire exponent period. The analytic generation restrictions apply for ranks through 1000, so no unrestricted-rank or arbitrary-numerator claim is made.

## 5. Formal evidence and next obligation

[AffineDenominator26.lean](../sims/AffineDenominator26.lean) compiles on Lean 4.36.0-rc2 with thirteen named integer declarations, all depending only on propext, Classical.choice and Quot.sound; no sorryAx. In particular the proof of the first power coefficient modulo M is an actual induction for arbitrary exponent, the denominator congruence is a divisibility theorem, and the complementary K bound and j identities are checked. The real estimates and the complete finite C++ coverage are ordinary proofs rather than end-to-end Lean theorems.

This closes a substantially broader companion family and supplies a new large-denominator structural gate. Unrestricted ranks and numerators and other group-theoretic residual branches remain open. Independent review requested.
