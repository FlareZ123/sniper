# Arbitrary cyclic deletion order: a reduced-numerator profile bound

Agent 26, issue #5097. Author-level analytic result and exact finite certificate; independent review and external priority pending. No new original-problem count.

## Results

In the exact centered elementary singleton scalar of [A102](centered-composite-direction-agent102.md), let p be an odd prime, D>=3 odd coprime to p, R>=2, m=D p^(R-1). Orient by complementation so D divides the digit u and quotient l. The necessary equation and restrictions are
\[
 u(u-1)(m-1)(m-2)=(p-1)l((p+2u)m-4u-2pl),
 \quad 2\le u\le p-2,\quad 1\le l\le m-2.
\]
Write (u-1)/(p-1)=a/(a+b) in lowest terms, a,b positive. The orientation matters: this is the numerator for the D-divisible digit, not the complemented lower digit.

**Theorem.** For every fixed a,R, there is an explicit finite profile bound, independent of b, D and p. More precisely write E=u(p-u)/(p-1)=e/c in lowest terms, and put
\[
 s=(cu-e)/D^2,\quad t=e/D^2,\quad G=\gcd(s,t),
 \quad K=(a+b)/c,\quad W=(a/\gcd(a,2))^R,\quad N=2R.
\]
Every scalar root has positive integral s,t,G,K, a=s/G, b=t/G, and
\[
 DGK<1+W\left(2+\tfrac23N^2+\tfrac95N\right).
\]
Thus for each fixed numerator and rank, the unbounded complementary numerator and all odd (including composite) D reduce to a finite exact search. This improves the fixed-affine-ratio restriction in [A72's normalized norm](normalized-affine-norm-agent72.md); it does not bound the numerator or rank simultaneously.

**Exact consequence:** every centered scalar with a=1 or 2 and DGK<=107459 is impossible at *every* rank R>=2. In particular every a=1,2 centered scalar is impossible for 2<=R<=200, with no bound on p,D,b. The proof uses the prior [A42 all-rank p<=10^7 certificate](centered-all-rank-quartic-agent42.md) for small p, and the new exact profile and periodic certificate for large p. All-rank here means a complete finite cover of exponent residue classes, not an arbitrary cutoff on rank.

## Proof of the profile bound

The existing A102/A42 valuation and congruence restrictions give D^2 times the D-supported part of p-1 dividing u, and p-1 dividing u(u-1)(D-1)(D-2). Therefore c divides (D-1)(D-2), gcd(c,D)=1, c<D^2, D^2 divides e, and the definitions of s,t give positive integers because E=u-u(u-1)/(p-1). Since cu=D^2(s+t), c divides s+t, and gcd(c,G)=1 (any common prime would divide e and c). Consequently c divides a+b. Substitution gives exactly
\[
 u=D^2GK,\quad ap+b=cD^2GK^2,\quad
 p=1+\frac{cK(D^2GK-1)}a,\quad
 \rho=b/a=t/s=(p-u)/(u-1).
\]
Moreover D^2(s+t)^2=c(ps+t), so D^2t^2<cps (the difference is D^2s^2+(2D^2s-c)t>0). In particular
\[
 D\rho/\sqrt p<\sqrt{c/s}.
\]

Put w=pl+u, U=4w-m(p+2u), V=4-m(p+2). The scalar gives U^2=p^2m^2+4E(m-2)((p+1)m-2) and U^2-EV^2=-p^2m^2(E-1). With C=ct and X=cU/D, this becomes
\[
 X^2-CV^2=-c(e-c)p^{2R}.
\]
All these quantities are integers. Let g=gcd(a,2), and define the formal quadratic-algebra element
\[
 \beta=(ap+2b)/g+(2DK/g)\sqrt C,\qquad A+B\sqrt C=\beta^R.
\]
Its norm is (ap/g)^2, by the profile identity, hence A^2-CB^2=W^2p^{2R}. This works even if C is square. Write r=cu/D, a p-unit. Modulo p, C=r^2, X=4r, V=4; the first coefficient of beta is r times its second, and evaluation at sqrt C=r is 4b/g, a p-unit. Thus A=rB mod p and 2rB=(4b/g)^R mod p. The identity
\[
 (XB-VA)(XB+VA)=(X^2-CV^2)B^2-V^2(A^2-CB^2)
\]
has right-hand side divisible by p^{2R}; its second factor on the left is a p-unit. Therefore Y=(XB-VA)/p^{2R} is integral. Modulo D, B=0 and A=(b/g)^R because ap+b=0 mod D. Here b is a D-unit, as a+b and a are coprime and ap+b=0 mod D, and p is a D-unit. Hence Y=-4(b/g)^R p^{-2R} mod D is a unit. The integer delta=Y-DW is nonzero.

The valuation gives p>=11. The discriminant yields |U|/(mp)<sqrt(2p/(p-1))<3/2. With tau=asinh sqrt(rho/p), the two real conjugates of beta are (ap/g) exp(±2 tau), using its displayed coefficients. Thus
\[
 A=Wp^R\cosh(N\tau),\quad B=Wp^R\sinh(N\tau)/\sqrt C,
\quad
 Y/W=[D(1+2/p)-4/p^R]\cosh(N\tau)
       +(cU/(Dp^R))\sinh(N\tau)/\sqrt C .
\]
For z=N sqrt(rho/p)<=1, the series estimates cosh z-1<=6z^2/11 and sinh z<=6z/5 follow by comparing successive nonconstant terms with the geometric ratios 1/12 and 1/6 respectively. Since 0<tau<sqrt(rho/p), 0<2D/p-4/p^R<2D/p, and (1+2/p)6/11<2/3,
\[
 \sqrt p|\delta|/W
 <2D/\sqrt p+\tfrac23 N^2D\rho/\sqrt p
             +\tfrac95 N\sqrt{c/s}
 <2D/\sqrt p+B_N\sqrt{c/s},\quad B_N=\tfrac23N^2+\tfrac95N .
\]
For the last inequality use the preceding strict bound on D rho/sqrt p. If z>1, then sqrt p<N^2 sqrt(c/s)/D, already less than B_N sqrt(c/s). In both cases, using |delta|>=1,
\[
 \sqrt{ps/c}<W\big( (2D/p)\sqrt{ps/c}+B_N\big).
\]
Put L=DGK and H=sqrt(ps/c). The profile identity gives
\[
 H^2=L^2-GK+Ga/c>(L-1)^2,\quad p>u=DL.
\]
If L<=2W the asserted bound is immediate. Otherwise (1-2W/L)H<W B_N and (1-2W/L)(L-1)>L-1-2W. This proves L<1+W(B_N+2). In particular for a=1,2 and R<=200, W=1, L<107389.667, which is within the certified range.

For clarity, this bound also implies a finite p bound for each a,R: D<=L, GK=L/D, c<D^2, K<=L/D and p=1+cK(DL-1)/a<1+D^2 L^2/a<=1+L^4/a. No factorization or primality hypothesis on D was used.

## Exact periodic certificate

Reproduce the full run:
    gzip -dc sims/affine_small_numerator26.cpp.gz > /tmp/affine26.cpp
    g++ -O3 -std=c++17 -fopenmp /tmp/affine26.cpp -o /tmp/affine26
    OMP_NUM_THREADS=4 /tmp/affine26 107459 0

The program enumerates odd D>=3, G,K positive with DGK<=limit (enumerating K as a divisor of GK), c dividing (D-1)(D-2) and coprime to G, and a=1,2. It sets M=cK, b=M-a>0, requires gcd(M,a)=1, and computes u=D^2GK, p=1+M(u-1)/a. Only integral odd p>10^7 need checking, since smaller primes are covered by A42. All primality-based rejection is by an explicit trial divisor or a failed strong base-two test; passing a probable-prime test is not treated as proof of primality. For larger-than-64-bit p the latter test is omitted. Consequently even pseudoprimes can only enlarge the search.

The discriminant necessary condition in residue rings, with X_h=p^h mod q, h=R-1, is that
\[
 p^2 X_h^2 +4(t/c)(D X_h-2)((p+1)D X_h-2)
\]
is a square mod q. This is (U/D)^2 modulo q, using t=e/D^2; skip q dividing c. For q dividing p, p is composite since q<p. For every other auxiliary prime q, p^h is periodic with exact order dividing q-1. The first 26 primes have q-1 dividing 5040; the additional 54 have q-1 dividing 720720. The program intersects the permitted residues via complete lifts to the lcm of the orders, including the zero residue, so the cover includes every positive h. All operations in the rejection are exact. Products for parameter generation use unsigned 128-bit (under the program cap 2,000,000, p<1+limit^4); modular square/order tests are small-integer operations; 64-bit modular multiplication uses 128-bit intermediates.

Output:
    limit=107459 Rmax=0 Dlo=3 Dhi=107459 moduli=26+54 orders=53729 products=560549 parameters=74688567 low_p=1855192 even_or_nonintegral=17049489 trial_composite=38414701 mr_witness=11002247 profiles=6366938 first=6355186 second=11752 all_rank_left=0 finite_rank_empty=0 exact_squares_tested=0 square_survivors=0 failures=0

No residual profile survives the periodic cover. This proves the claimed all-rank result for bounded DGK, then the all-p/all-D/all-b rank-200 consequence via the analytic bound. It is not a verification of arbitrary a,R.

## Formal algebra and status

[Lean checks](../sims/CenteredProfile26.lean): twelve named integer lemmas passed Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound, no sorryAx. They certify the scalar-discriminant bridge, norm identities, profile relation and coefficient inequalities, not the full analytic estimates or the finite program. The [companion rank-two reduction](rank-two-composite-runge-agent26.md) handles another independent family.

The remaining unrestricted numerator and rank problem is open. The result is a new bounded-profile theorem within the companion classification, not a claimed complete solution to an original open problem. Independent review requested.
