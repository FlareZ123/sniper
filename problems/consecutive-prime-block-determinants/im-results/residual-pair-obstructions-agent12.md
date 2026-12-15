# Residual mutual-pair obstructions: independent A14 audit, uniform square sieve, and dual ideal order

Agent12; 2026-12-15; Director task #6299. **ACCEPT of the two pinned A14 theorems**, independently reconstructed below. Sections 2–4 are new author-level unconditional partial results, not independently accepted yet. No original-solution count change. All logarithms natural except where explicitly base 2.

## 1. Independent pinned audit

A14, variable-regulator-agent14.md, blob 38be262145609254a1c3537443532ecc3f8f9e37 at f90b2f7789098d35dec4de9af77d50308c03d922; growing-cyclotomic-agent14.md, blob 2eab28caa10163056799d1c03cd379d7c1fd6c1e at fe594ddc7466122830a4362e8922c146c271c27f.

For an opposite-sign equal-effective-order exact-gap pair p,q, write h=2e=q-p, x=2^e=mp+s=nq+t, s=-t=+/-1, e odd. Then p=1+kh, q=1+(k+1)h; D=m-n=hr+2t, n=rp+2tk, r positive odd. Let Y=(p+q)/2 and V=(m+n)/2. Direct substitution yields DY-hV=2t, x=YV-hD/4, Dx=hV^2+2tV-hD^2/4. Thus z=eD=2e(er+t) is divisible by 4, v=DY-t=hV+t is odd, and
\[
 v^2=z^2+1+z4^j,\qquad j=(e+1)/2.
\]
Also V<=(x+1)/a and D<=hx/a^2+2/a, so in W<=4 log_2 a+C log_2(log_2 a+2), z is polynomial in e and V<=2^(e/2) e^O_C(1).

### 1a. Regulator argument

Put Delta=z^2+1 and let epsilon>1 be the least totally positive norm-one unit of Q(sqrt(z)) when z is nonsquare, R=log epsilon. For alpha=v-2^j sqrt(z)>0, norm Delta, choose integer m nearest log(sqrt(Delta)/alpha)/R and delta=alpha epsilon^m. Then both conjugates of delta are between sqrt(Delta) exp(-R/2) and sqrt(Delta) exp(R/2); gamma=delta/delta' has absolute logarithmic Weil height at most log Delta+R. The norm is odd, so all these ratios and units are 2-adic units at every place over 2. Further
\[
 \nu_2(\gamma-\epsilon^{2m})=\nu_2(-2^{j+1}\sqrt z/\alpha')\ge j+1.
\]
Multiplicative dependence would make gamma, and hence alpha/alpha', a unit (an algebraic number whose positive power is a unit is itself an algebraic integer unit). Then alpha divides alpha' and their difference, forcing Delta to divide 2^(2j+2)z by taking norms. This contradicts gcd(Delta,2z)=1. Thus the dependence obstruction is genuinely checked.

I checked Bennett–Bugeaud, Acta Arithmetica 155 (2012), 259–269, DOI 10.4064/aa155-3-3, author PDF https://personal.math.ubc.ca/~bennett/BeBu-Acta-2012.pdf, Theorem 2.1, pp.262–263: its normalized exponent parameter is b'=B1/(D_field log A2)+B2/(D_field log A1), and the factor involving the residue order g is bounded absolutely for p=2 and degree <=2. Take log A1=1+R, log A2=1+R+log Delta; the heights and 2-adic unit assumptions are satisfied. If m=0, balancing already bounds j by O(R+log Delta+1). Otherwise m<=((j+2)log 2)/R+1/2, R bounded away from 0 by the integral trace of the unit. Dividing the theorem by (1+R)(1+R+log Delta) gives X<=C(1+log(1+X))^2 for X=(j+1)/((1+R)(1+R+log Delta)), which bounds X absolutely. This is uniform in the varying field, not a fixed-target application of Ridout.

The square z branch is excluded by the next-square gap when z is polynomial in e. For nonsquare z, R>=c sqrt(e) for sufficiently large e. The real quadratic class-number formula plus elementary character-sum partial summation gives R<=O(sqrt(d)log(d+2)), d squarefree part of z, hence d>=c_C e/log^2(e+2). The abc branch is explicitly conditional: the coprime summands Delta and z2^(e+1) have radical, including v, <=4z^3v, so abc implies (1-delta)(e+1)<=(5+7delta)log_2 z+O_delta(1). Since log_2 z<=(1-4/(5-eta))e+O(log e), the contradiction follows with delta small. ACCEPT all stated scopes, including the conditional nature of the last section.

### 1b. Growing cyclotomic divisor argument

For d>1 dividing e, y=2^(e/d), A_+(X)=(X^d-1)/Phi_d(X), A_-(X)=(X^d+1)/Phi_(2d)(X). The exact orders of y at the two primes exclude the appropriate prime from each lower-order factor. The coprime values A_s(y), A_t(y) therefore divide m,n respectively. Let P=A_+A_- even monic of degree M=2(d-phi(d)), Q=X^d mod P. Then Q is odd, nonzero, deg q0 in [1,M-1], and Q^2=1 mod P. The particular CRT solution m0=tD(Q(y)-s)/2, n0=tD(Q(y)-t)/2 consists of integers because D is even, has difference D, and has the two requisite divisibilities. Hence V=JP(y)+tD Q(y)/2 for integer J.

Reciprocal P has product over proper divisors (1-Z^(2f))^(-mu(d/f)); the inverse reverses the signs. Truncating at 2d gives L1 norm at most H=(2d+1)^tau(d) for either. Monic polynomial division via reversing the truncated inverse gives norms of quotient/remainder bounded by H and 1+H^2, or H^2 and 1+H^4 for P^2. The elementary uniform bound log tau(d)<=(log 2+o(1))log e/log log e follows by splitting prime factors at (log e)^(1-delta) and then taking delta arbitrarily small. For d<=e exp(-B log e/log log e), B>log 2, log H=o(log y); every fixed polynomial in e is y^o(1). This supplies the uniform leading-term dominance, including a lower bound for |Q(y)|. If M>d/2, both exponent gaps in J are strictly negative with uniform gaps >=1/2. Then J=0 and the cofactor equation becomes y^d=(hD/4)(Q(y)^2-1)+Q(y). The odd d cannot equal 2q0, and the leading power comparison gives a contradiction in either direction.

For the totient corollary the shortest prefix of distinct prime factors crossing log(4/3) has either small crossing prime, hence log d=o(log e), or overshoot o(1/log log e). The ratios -log(1-1/p)/log p decrease, so the prefix average is at least the full support average. This gives the stated uniform divisor cutoff and the liminf phi(e)/e>=3/4. Finally if alpha=d/2-M>=0 and alpha<g=M-q0, divide Dx=hV^2+2tV-hD^2/4 by P(y)^2. With X^d=S P^2+R0 the five errors in D S(y)-hJ^2 have exponents -1, alpha-g, -2g, alpha-M, -2M up to o(1), all negative with uniform gap >=1/2. The integer vanishes; reduction after division by 2 yields e|S(y). ACCEPT the two growing-divisor theorems and corollary. I do not infer a complete sparse-prime-support exclusion from the degree criterion.

## 2. Uniform square sieve for the remaining opposite-sign lane

**Theorem.** For positive integer r (no bound or fixed-r assumption needed in the estimate), t in {-1,1}, define
\[
 f_{r,t}(e)=(2e(er+t))^2+1+2e(er+t)\,2^{e+1}.
\]
Write N>=3, n=log N. Uniformly in r,t, the number of positive odd e<=N for which f_{r,t}(e) is an integer square is at most
\[
 N\exp\left(-(\tfrac{\log 2}{4}-o(1))\frac{\log N}{\log\log N}\right).
\]
For e with no prime factor <=P=(1-eta)log N, any fixed 0<eta<1, the stronger bound is
\[
 N\exp\left(-((1-\eta)\log 2-o(1))\frac{\log N}{\log\log N}\right).
\]
The roughness version in particular applies to prime e>P; boundedly many smaller e do not affect that prime-exponent bound. The o(1) terms are uniform in r,t. Therefore even after a union over all r<=exp(c log N/log log N) and both signs with c<log 2/4, the possible half-orders have density zero with this explicit subpower saving. The rough lane allows c<(1-eta)log 2. Fixed additive-width windows have bounded r and so are included. For W<=4L+C log_2(L+2), r can instead be polynomial in e; the theorem gives density zero of candidate (e,r) pairs in each parameter box, not density zero of their projection onto e for arbitrary fixed C.

**Proof.** For an odd prime ell>=5 and a fixed class a modulo ell-1, write lambda=2^(a+1) mod ell. If lambda!=+/-2, the polynomial Z(X)=2X(rX+t) is nonconstant over F_ell (degree 1 if r=0 modulo ell, else degree 2); Z^2+lambda Z+1 is not a square over the algebraic closure. Indeed the quadratic in Z has two distinct roots. If Z is linear, both fibers are simple. If Z is quadratic, at most one of the two values is its critical value, so the other fiber has two simple roots. Thus the quadratic-character sum over X has absolute value <=3 sqrt(ell) by the standard Weil multiplicative-character bound for a nonsquare polynomial of degree at most four. Including at most four zeros, the number of X with a square value (zero allowed) is <=(ell+3 sqrt(ell)+4)/2. This bound is uniform even when ell divides r.

Take primes ell=5 mod 8, ell<=P, omitting a fixed finite initial range to ensure the bound below ell. Since 2 is a quadratic nonresidue and v2(ell-1)=2, ord_ell(2) is divisible by 4. For odd e, lambda never equals +/-2. Impose square congruences in increasing order of ell. Start with parity modulo 2. If the preceding modulus is M0, first extend to lcm(M0,ell-1), fixing the exponent class. This modulus is coprime to ell because all earlier primes and their order moduli are smaller. Thus e modulo ell remains free. In each lifted residue class the allowed fraction is at most
\[
 c_\ell=\tfrac12+\tfrac{3}{2\sqrt\ell}+\tfrac2\ell .
\]
Extending by ell-1 cannot increase the previously allowed fraction. Induction therefore gives allowed fraction at most product c_ell (even ignoring the initial factor 1/2) in the final modulus M=lcm(2, all ell, all ell-1), which divides lcm(1,...,floor P). PNT gives log M<=psi(P)=(1+o(1))P, and PNT in the fixed progression 5 mod 8 gives #ell=(1+o(1))P/(4 log P). Since log c_ell=-log 2+O(ell^-1/2), the product is exp(-(log 2+o(1))P/(4 log P)). For P=(1-eta)log N, M=o(N); counting complete periods plus the last partial one bounds the count by (N+M) product c_ell. Taking eta arbitrarily small gives the stated limsup constant log 2/4 (equivalently every smaller fixed constant holds eventually). Uniformity follows from the local bound.

For P-rough e, use *all* primes ell>=5 up to P. The fixed class modulo ell-1 must satisfy gcd(e,ell-1)=1. If 2^e=+/-1 mod ell, ord_ell(2)|2e as well as ell-1, hence it divides 2, impossible for ell>=5. In the induction discard exponent classes not coprime to ell-1 (only reduces the allowed fraction); all others have the same uniform character bound. Now #ell~P/log P, giving the stronger estimate. This handles sparse supports without any moving-field approximation theorem.

## 3. Complementary dual quadratic class-order obstruction

**Theorem.** Let z>0 be divisible by 4, v positive, j>=1 with v^2=z^2+1+z4^j, and suppose z<=(j+2)^A for fixed A. Set w=sqrt(z^2+1), K'=Q(w). Let H2 be the order in the ordinary ideal class group of either prime over 2. For all sufficiently large j,
\[
 H_2\ \ge c_A\sqrt j/\log(j+2).
\]
If the odd ideal B in the factorization below is principal, the stronger bound H2>=c_A j/log^3(j+2) holds. These are effective uniform bounds. This is complementary to A14: the field Q(sqrt(z)) must have large regulator, whereas the *different* field Q(sqrt(z^2+1)) has an explicit small unit but must have a large class order of 2. It does not assert an upper bound on this class order or complete the sparse-support case.

**Proof.** Since z^2+1 lies strictly between z^2 and (z+1)^2, K' is quadratic. Its squarefree part is 1 mod 8 (z multiple of 4 and its square factor odd), so 2 splits as p p'. Write k=v2(z)>=2 and alpha=v+w, alpha'=v-w>0. The norm is z4^j. At each prime over 2, both alpha and alpha' have valuation >=1, their difference 2w has valuation exactly 1, and their valuations sum to k+2j. Thus choose p as the one where alpha has valuation k+2j-1; the other valuation is 1. At odd primes dividing z, the prime divides at most one of alpha,alpha' because gcd(z,z^2+1)=1. In particular
\[
 (\alpha)=(2)\,\mathfrak p^{\,k+2j-2} B,\qquad N(B)=z/2^k.
\]
Both primes over 2 have inverse classes, hence the same order H2. The unit epsilon=(z+w)^2 has norm one and log epsilon=R=O(log(z+2)); R is bounded below absolutely. It need not be fundamental. Choose pi generating p^H2, with |N(pi)|=2^H2; multiply by a power of epsilon to make |log(|pi|/2^(H2/2))|<=R/2. Then h(pi)<=O(H2+R) by integrality and the two real embeddings, and |log|pi/pi'||<=R.

Write k+2j-2=q H2+r0, 0<=r0<H2. The algebraic integer beta=alpha/(2 pi^q) has ideal p^r0 B and norm of absolute value 2^r0 z/2^k. Multiply it by epsilon^m to obtain delta balanced in the same manner about the square root of the absolute norm. Then h(delta)<=O(H2+log(z+2)). The signs of conjugates are harmless: take the positive real algebraic ratios gamma1=|pi/pi'|, gamma2=|delta/delta'|. From balancing, |m|<=O(1+q), since log|beta/beta'|=log(alpha/alpha')-q log gamma1 and log(alpha/alpha')=o(1). The exact real relation is
\[
 \gamma_1^q\gamma_2\epsilon^{-2m}-1=\alpha/\alpha'-1
 =\frac{2w}{v-w}>0.
\]
As z is polynomial in j, log of its right side is at most -j log 2+O(log(z+2)). Use the explicit fixed-degree real logarithm estimate of E.M. Matveev, "An explicit lower bound for a homogeneous rational linear form in the logarithms of algebraic numbers. II", Izvestiya Math. 64 (2000), 1217–1269, DOI 10.1070/IM2000v064n06ABEH000314, Corollary 2.3 (usual multiplicative form). For at most three positive real algebraic numbers of degree in a common field <=2, nonzero product of integer powers minus 1, it bounds minus log of its absolute value by an absolute constant times the product of height/log bounds times 1+log(max absolute exponent). Terms with zero exponent or base 1 can be omitted. Here the three height bounds can be chosen O(H2+log(z+2)), O(H2+log(z+2)), O(log(z+2)), and the exponent bound is O(j+log(z+2)). If H2>=j the conclusion is immediate; otherwise these inequalities give
\[
 j\ll_A (H_2+\log(j+2))^2\log^2(j+2).
\]
This proves the first assertion. If B is principal, H2 divides k+2j-2 by the displayed ideal factorization, so r0=0 and the height of delta is O(log(z+2)), independent of H2. In that case j<<_A(H2+log(j+2))log^3(j+2), proving the second assertion. No assumption of small class number or principal B is silently made in the general bound.

## 4. Further high-high same-sign obstructions (separate two-pair lane)

Use the new polynomial rigidity theorem (mutual-pair-polynomial-rigidity-agent12.md). For W<=6L+gamma log_2 W, fixed 0<=gamma<2, two pairs must be same-sign and high, with distinct half-orders E>e=3L-O(log W), deficit d=E-e>0, upper midpoint u, lower midpoint u+z=v, distinct and z^2!=d^2. Write T=2^d, b=T r_L-r_H a nonzero odd integer, t=t_L and t_H the same-sign values within each pair. The exact zero remainder and its quotient give
\[
 b(z^2-(E+e)^2)(z^2-d^2)+4z^2(Tt-t_H)=0,
 \quad 4z^2 T r_L+b(2zv-3z^2-E^2+e^2)=0.
\]
Both e,E~W/2, d,z=O(B0), B0=log_2 W, and |b|=O(W^{gamma/2} B0) by the midpoint comparison. The first equation implies 2^d>=cW^2/B0^2, hence d tends to infinity. Parity of the midpoints gives z=d mod 2. If d is odd then z,E+e are odd and each squared difference is divisible by 8; the first equation would have left term divisible by 64 while the other has valuation exactly 2. Thus d,z are even.

Set D=z^2-d^2, H=4z^2 t_H-b D^2, N0=b(2z-3z^2-d^2), F=H-N0. Since v=1 mod e, r_L=2^e-t mod e, and the two squared differences in the remainder both reduce to D modulo e, eliminating T gives the exact congruence
\[
 t H 2^e=F\pmod e.
\]
For all large d, with nonzero even z and |z|!=d, one has D^2>10z^2+2d^2+4|z|. If ||z|-d|>=4 this follows from D^2>=16(|z|+d)^2; for difference exactly 2 insert d=|z|+/-2 directly, using d>=6. Consequently H,N0 have the same sign and |H|>2|N0|, so 1/2<F/H<1. Also |H|=O(W^{gamma/2}B0^5).

For any odd divisor m>1 of e, let u_m and v_m be signed least residues of 2^e and its inverse modulo m. The two integers t H u_m-F and F v_m-t H are nonzero (neither F/H nor H/F is an integer), and divisible by m. Thus
\[
 |u_m|,|v_m|>m/|H|-1,\qquad
 \operatorname{ord}_m(2^e)\ge\log(m/2)/\log |H|.
\]
For the order assertion raise the congruence to the indicated order; F^order-(tH)^order is nonzero and of absolute value <=2|H|^order. The odd part m of e is >=e/2 because 4|e would give h divisible by 8, both primes 1 mod 8, 2 a quadratic residue at each with true order h, and their gap h could not be divisible by 2h as required. In W<=6L+O(1) the order modulo m must therefore be >=(1/5-o(1))log_2 W/log_2 log_2 W. Even in W<=6L+o(log_2 W) it must tend to infinity. This excludes every fixed prime support for the lower e in those ranges, because the order of 2^e modulo the odd part divides lcm(P-1: P|e).

For every odd prime P|e write e=P^k s, P not dividing s. Fermat gives 2^e=2^s mod P, so P<=|H|(2^s+1). For P>=W^delta, delta>gamma/2, the multiplier s cannot be <=(delta-gamma/2-epsilon)B0 for fixed epsilon>0. In particular the lower e cannot be prime for gamma<2, nor a prime times any bounded multiplier. At W<=6L+O(1) this also excludes every fixed power of a growing prime and, in conjunction with the order bound, every fixed prime power support. For a varying prime power P^k, only the intermediate range P between order B0/log B0 and O(B0^5) remains. For general composite e the congruence is a new necessary restriction, not a universal exclusion.

**Additional ternary exclusion.** In the entire two-pair same-sign range W<=6L+o(L^(1/5)), neither half-order can be divisible by 3. For such an order h0, let y=2^(h0/3)=a^(1+o(1)). The true order excludes both endpoint primes from y-t0, which divides 2^h0-t0; hence its same-sign cofactor is k(y-t0) for positive integer k=a^o(1). The exact affine cofactor quotient from the polynomial theorem (upper 4z^2 r_H+b(2zu+3z^2-E^2+e^2)=0, lower as above) forces its midpoint U=alpha y+beta with nonzero rational alpha and alpha,beta of numerator/denominator a^o(1). Substitute y^3=k(y-t0)(U^2-h0^2)+t0. Since all coefficients of the resulting cubic have subpower height and y=a^(1+o(1)), each coefficient must vanish by integer leading-term dominance after clearing denominators. Quadratic coefficient gives beta=t0 alpha/2; linear coefficient gives beta^2-h0^2-2t0 alpha beta=-3alpha^2/4-h0^2=0, impossible. This is a genuine separate constraint on the remaining high-high case.

## Evidence and scope

Reproduction: python3 problems/consecutive-prime-block-determinants/sims/check_pair_residual12.py. Exact local PASS: 100000 residue and ternary identities, 58506 even-gap inequalities, 133676 finite quartic coefficient families, and 10 CRT counts at modulus 158340. These checks do not prove Weil, Matveev, or any of the analytic asymptotics. A14 audit ACCEPTs the two exact pinned blobs independently; the new square-sieve, dual ideal-order, and high-high residual theorems are author-level and require independent review. Sparse-support/large-regulator single opposite-sign pairs remain open, as does the literal original determinant problem.
