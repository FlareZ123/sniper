# Complete first band, binary overlap, and prime-varying exception finiteness (Agent 41)

2026-12-08. Companion to Dougherty-Bliss–Elizalde P6.6, [effective classification](effective-exception-classification-agent41.md), source arXiv:2603.15830v2 Definition 4 and Problem 6.6. Source range n>=1, 0<=k<=n, q>=3, 0<=r<n. All results below are author-level, independent review and external priority pending; no additional original-solution count. The earlier proposed universal two-exception simplification is **false** ([A32's q=111 counterexample](q3p-two-exception-counterexample-agent32.md)); two further explicit all-residue exceptions are proved here.

Let N count q-ary necklaces of digit sum k whose co-period divides r, and S count multiplicity vectors with weighted sum r modulo n, as in the original problem. Use g=gcd(n,k), H=gcd(q,g), and the already established character identity
```
n(N-S)=sum_(d|g) c_d(r) Delta_d,
Delta_d=[y^(k/d)] ((1-y^q)^(n/d)-(1-y^(q/s_d))^(s_d*n/d))/(1-y)^(n/d),
s_d=gcd(q,d).
```
Here c_d(r) is the Ramanujan sum. We use its elementary identities c_ab=c_a c_b for coprime a,b and sum_(d|h)c_d(r)=h*1_(h|r). These follow by grouping all additive characters of Z/h by exact order.

## 1. Complete classification for k<2q, all alphabets q>=3

**Theorem A.** For the entire literal source range with k<2q,
```
N=S iff k<q or gcd(q,n,k)=1.
```
For q<k<2q and H>1, sign(N-S)=sign(c_p(r)) with p the least prime divisor of H, except possibly when H=p*l is a product of distinct primes p<l, p does not divide r and l divides r. In that case the exact sign is the sign of the explicit nonzero expression below; it need not agree with the least-prime sign.

The cases k<q, k=q, H=1 were proved in the effective classification. Put u=k-q>0, with q<k<2q. A nonzero Delta_d requires s_d>1 and k>=q*d/s_d; as d/s_d is an integer less than 2, this forces d=s_d, hence d|H. Only the j=1 term of the smaller spacing survives. Therefore
```
N-S=sum_(d|H,d>1) c_d(r) B_(H/d),
A=n/H, K=u/H, P=A+K,
B_j=binom(P*j-1,K*j).
```
If H>1, K>=1, A>=K+2 since H<q divides q and n>=k; hence P>=4. By B_j=(A/P) binom(Pj,Kj) and Vandermonde's convolution (retain the term selecting K from the new P labels),
```
B_(j+1)>=binom(P,K)*B_j>=P*B_j, j>=1.
```
Also sum_(d|H)|c_d(r)|<=H. Indeed multiplicativity reduces to a prime power p^a. If v_p(r)>=a the sum is p^a by the totient sum. If v=v_p(r)<a, the sum is p^v+p^v=2p^v<=p^a, by the prime-power Ramanujan formula.

If H has at least three prime factors counted with multiplicity, H>=p^3. Any d>p gives a gap delta=H/p-H/d>=H/[p(p+1)], an integer >=p. Thus H<=p(p+1)delta<=delta^2(delta+1)<4^delta<=P^delta (the strict scalar inequality for delta>=2 follows at 2 and by induction, since (delta+1)(delta+2)<4delta^2). The absolute tail is bounded by H times its largest B_j and is strictly smaller than B_(H/p), hence than |c_p(r)|B_(H/p). If H=p there is no tail. If H=p^2, |c_(p^2)(r)|<=p|c_p(r)| and B_p/B_1>=4^(p-1)>p. These cases prove the stated sign.

It remains H=p*l for distinct primes p<l. If neither prime divides r the expression is -B_l-B_p+B_1<0; if both divide, all terms positive; if p divides r and l does not, it is (p-1)(B_l-B_1)-B_p>0, by B_l>=4B_p and B_p>B_1. In the only delicate case p does not divide r and l divides r the expression is
```
-B_l+(l-1)(B_p-B_1).
```
If zero, putting delta=l-p>=1 gives P^delta<=B_l/B_p<l-1=p+delta-1. But P^delta+1>=(P+1)delta by induction for P>=4, so P delta<p. Apply Lucas's theorem in base p to the binomial B_l with top Pp+P delta-1 and bottom Kp+K delta. All digits are <p, and each lower digit is at most its corresponding top digit (K delta<=P delta-1). Thus
```
B_l = binom(P,K) binom(P delta-1,K delta) != 0 mod p.
```
Meanwhile B_p=binom((P-1)p+p-1,Kp)=binom(P-1,K)=B_1 mod p, again by Lucas. The proposed equality would imply B_l=0 mod p. Contradiction. This proves Theorem A without an n, k, q or prime cutoff. Lucas's theorem here is the ordinary binomial congruence, also immediate by expanding (1+x)^p=1+x^p mod p. The former §6 partial subrange of the effective manuscript is strictly superseded.

## 2. Complete binary-overlap sign for every even alphabet

**Theorem B.** If q>=4 is even, H=gcd(q,n,k)=2, and k>=q, then sign(N-S)=(-1)^r for every r. This includes even r with 4|g, a lane not covered by the [Critic parity theorem](quaternary-classification-critic.md). It uses neither the quaternary occupancy estimate nor a finite certificate.

Write q=2u, m=n/2, L=k/2, h=g/2. For every contributing divisor d=2e, e|h, s_d=2. Factor the two signed digit polynomials as A(y)(1+-y^u), A=1+...+y^(u-1). Thus Delta_(2e)=2 O(m/e,L/e), where O(M,J) counts q-digit words of length M and total J with an odd number of high digits (digits >=u).

Write e=2^a f with f odd. At each layer a<=nu2(h) let M=m/2^a, J=L/2^a and let X be the words counted by O(M,J). Every w in X has odd co-period v(w), since repetition multiplies its odd high count. The contribution summed over odd f is exactly
```
T_a(r)=sum_(w in X) sum_(f|v(w)) c_f(r)
      =sum_(w in X) v(w)*1_(v(w)|r) >=0,
n(N-S)=2 sum_(a=0..nu2(h)) c_(2^(a+1))(r) T_a(r).
```
Indeed the reduced words counted by O(M/f,J/f) are exactly the f-fold repeats in X for odd f. Since J<=M, the word with one digit u, J-u digits 1 and the rest zero has odd high count and co-period 1 whenever J>=u. In particular T_0>0.

If r is odd the sole nonzero coefficient is c_2=-1, giving negative sign. If r is even and h odd the sole coefficient is c_2=1. In the remaining case h even, H=2 forces 4 not dividing q, so u>=3. For each a>=1 with T_a>0, we show T_(a-1)>2T_a. Use the same M,J at layer a, and let Z count length-M words of sum J using only digits <u (zero high digits). We have Z>=M: if J<M, choose J binary ones, yielding binom(M,J)>=M because 1<=J<=M-1. If J=M, use all ones or one 2 and one 0, yielding 1+M(M-1)>=M, permitted since u>=3. For each w in X, v(w)<=J/u<=M/u, so T_a< M |X|. Concatenate w and any of the Z low words in either order. The resulting length-2M word has sum 2J, odd high count, and a contiguous length-M block with no high digits. It is primitive: any nontrivial co-period must be odd >=3, with primitive root length <=2M/3<M, impossible because a high digit in a periodic word then repeats inside any length-M block. The two orders and all pairs (w, low word) are injective, since exactly one half has a high digit. Each constructed word has weight 1 in T_(a-1), regardless of r. Hence T_(a-1)>=2Z|X|>2T_a.

For even r with t=nu2(r)>=1, the prime-power Ramanujan coefficients are +2^a for a<t, -2^t for a=t, zero beyond; for r=0 all are positive. If the negative layer occurs and T_t>0, its predecessor contributes 2^(t-1)T_(t-1)>2^t T_t; all earlier terms nonnegative. Otherwise T_0>0 gives strict positivity. This proves Theorem B. No assertion for larger H=2^b with b>=2 is made here.

## 3. Uniform finite exceptions with varying prime and fixed quotient parameters

**Theorem C.** Fix integers a>=2 and ell>a. Let p vary over odd primes and put q=ap,k=ell*p,n=mp>=k, with H=gcd(q,n,k)=p. If a does not divide ell, there are only finitely many exceptional (p,m) admitting equality, with an explicit finite algorithm independent of p and m. The same holds for ell=aJ and the residue profiles with gcd(gcd(m,ell),J)|r. This is stronger than finiteness of exceptional lengths at each *fixed* q,k.

For the finitely many primes p<=ell the prior nonzero-polynomial theorem supplies all lengths. For p>ell set h=gcd(m,ell); the overlap condition is gcd(a,h)=1, and p does not divide h. Put J=floor(ell/a). Only d=pe with e|h, s_d=p, can contribute; the larger spacing ap exceeds ell. Since c_(pe)=c_p c_e and c_p never vanishes, equality is equivalent to S_0(m,p)=0, where
```
B_u(X)=binom(X+u-1,u), B_0=1,
S_0(m,p)=sum_(e|h) (c_e(r)/e)
  sum_(j=1..floor(ell/(a*e))) (-1)^(j+1)
    [binom(p*m/e,j)/(p*m/e)] B_(ell/e-a*j)(m/e).
```
The bracket is a polynomial by cancelling the leading factor. For each h|ell and gcd(h,r) profile this is a rational polynomial in m,p. The single integer D=ell^ell * ell! clears its denominators: a term uses e^(j+u) j!u!, where u=ell/e-aj>=0, j+u<=ell and e|ell. In particular D S_0 has integer coefficients.

If a does not divide ell, every u is positive. Since B_u(X)=X/u+O(X^2) at zero and (-1)^(j+1) binom(Z,j)/Z=1/j+O(Z), S_0 has a factor m. Its coefficient of m, independent of p, is
```
alpha=sum_(e|h) c_e(r) sum_j 1/[e^2*j*(ell/e-a*j)]
     =sum_(z=1..J) [sum_(e|gcd(h,z)) c_e(r)]/[z*(ell-a*z)]
     =sum_(z=1..J) gcd(h,z)*1_(gcd(h,z)|r)/[z*(ell-a*z)] >0.
```
Here z=e*j and positivity follows from z=1. Thus D S_0/m is an integer polynomial of constant term D alpha in m, independent of p. Equality implies m divides the explicitly positive integer D alpha, at most D J. Enumerate h and gcd(h,r) over divisors of ell, these finitely many m, and retain gcd(m,ell)=h. For each m>0 the polynomial in p is nonzero: its highest degree J-1 term is uniquely from e=1,j=J (all e>1 have j<=floor(J/2)), with nonzero coefficient (-1)^(J+1) m^(J-1) B_(ell-aJ)(m)/J!. The case J=1 has only this positive constant. Use the integer-root theorem (after removing initial zero coefficients) to enumerate positive prime roots p>ell. All conditions are exact, and the original character identity proves the converse.

If ell=aJ, the constant term of S_0 in m comes from u=0, i.e. e|gcd(h,J), j=J/e. It equals gcd(h,J)*1_(gcd(h,J)|r)/J, again independent of p. In the aligned profile in the theorem this is positive, so m divides D gcd(h,J)/J. The same unique-degree argument in p completes the finite algorithm. In the unaligned integral-ratio lane the constant vanishes; no general uniform finiteness claim is made for it (the next coefficient depends on p). The effective fixed-q,k theorem remains exact there.

## 4. Explicit second band for H=p, all odd primes

**Theorem D.** For a>=2, p an odd prime, H=p and q=ap, the entire range q<k<3q has the following uniform arithmetic classification, including both residue parities and even g. The first band has no exceptions by Theorem A. In the second band put k=p(2a+t), 0<=t<a, n=pm with m>=2a+t. Require gcd(a,m,t)=1, exactly the overlap condition. Define epsilon=0 if gcd(m,2a+t) is odd, and epsilon=(-1)^r otherwise. The latter case requires a odd and m,t even. Then
```
p = [2 B_(a+t)(m)+B_t(m)+epsilon B_(t/2)(m/2)]/[m B_t(m)]                 (1)
```
is necessary and sufficient (omit the last term when epsilon=0). To enumerate all exceptions across p at fixed a,t, it suffices to enumerate positive divisors m of the following constants, check the conditions above and take the odd prime values of (1):
* epsilon=0: C=(a+3t) product_(i=t+1..t+a-1) i.
* epsilon=1,t=0: C=2 a!.
* epsilon=-1,t=0: no exceptions.
* epsilon=+-1,t>=2 even: put L=(a+t)! 2^(t/2), C=2L/(a+t)+(1+epsilon)L/t.

Proof: H=p gives s_d=p exactly when p|d. Write d=pe. Only e=1,2 can contribute, since the smaller spacing a requires (2a+t)/e>=a, and the larger spacing ap exceeds 2a+t for p>=3. At e=1 the two numerator terms give
```
Delta_p=p*m B_(a+t)(m)-binom(p*m,2) B_t(m).
```
At e=2, allowed iff m,t even, the single term is (p*m/2) B_(t/2)(m/2), with c_(2p)=c_2 c_p. Thus (1) follows. If epsilon=0, use B_(a+t)/B_t=product_(i=t..t+a-1)(m+i)/D0, D0=product_(i=t+1..t+a)i. Multiply (1) by m D0 to see m divides its right-side constant at m=0, namely 2t product_(i=t+1..t+a-1)i+D0=C.

If epsilon=1,t=0, (1) gives p*m=2B_a(m)+2; multiply by a!, so m divides 2a!. If epsilon=-1,t=0, p=2 product_(i=1..a-1)(m+i)/a!. As a odd>=3 and m>=2a, dividing this expression by m+a-1 leaves product_(i=1..a-2)(m+i)/(i+2)>1. Hence p>m+a-1, impossible for a prime dividing the product 2 product_(i=1..a-1)(m+i). For epsilon nonzero and t>=2, multiply (1) by its denominator, divide by m, then clear the denominators with L. The resulting integer polynomial in m,p has constant term 2L/(a+t)+(1+epsilon)L/t, using B_j(X)/X at zero =1/j for j>=1 and B_(t/2)(m/2)/m at zero =1/t. Thus m divides C. This proves the claimed finite enumeration, no bound on p is assumed.

**Complete a=2,3,4 classification.** The divisor constants above give exactly 64 admissible m records (including all relevant epsilon profiles); only three produce an integral p at all:
```
(a,t,epsilon,m,p)=(2,1,0,5,3),(3,1,0,18,37),(4,1,0,21,241).
```
The first is A32's q=6 result, the second A32's q=111 counterexample; the third is a new exception q=964,n=5061,k=2169, valid for every r. This extends A32's q=3p theorem to even gcd and p=3 when H=p, and settles the q=4p,H=p second band. Both an exhaustive integer-divisor Python census and Lean reduction of all records verify the list.

**A further new all-residue exception.** Take a=11,t=6,m=377,p=322064556546137 (epsilon=0, gcd(377,28)=1). Exact identity 2 B_17(377)+B_6(377)=p*377*B_6(377) gives
```
q = 3542710122007507
n = 121418337817893649
k = 9017807583291836.
```
For this original-range instance H=p and equality holds for every r. The script certifies p by a recursively checked full-order Lucas witness with complete factorization of p-1 (and smaller primes), and verifies the identity directly; no probabilistic primality assumption. These examples show that the composite exceptions are not confined to small parameters. We do not claim infinitely many such exceptions, or that these four explicit composite cases exhaust the full problem.

## 5. Evidence and next obligations

`python3 sims/necklace_band41.py` (standard library only) checks all 64 small admissible divisor records, all four equalities and recursive Lucas primality certificates. `lean sims/NecklaceBand41.lean` (Lean 4.36.0-rc2, Std only) checks eight declarations: exponential size bounds, small-gap consequence, modular cancellation, dyadic tail inequality, exact small-overlap census and the two new large/small literal arithmetic identities. All PASS; only standard axioms (or none for the two literal identities). The character identities, Lucas theorem, primitive concatenation, Ramanujan grouping and coefficient derivations are analytic, not claimed end-to-end formalized.

Theorems A and B are simple closed-form classifications for previously unresolved composite slices. Theorems C and D give effective exception sets uniform over a varying prime, and the small a cases are completely solved with explicit new exceptions. The original effective P6.6 theorem and its independent A32 review are unchanged; no novelty or second-review gate has been cleared by these companions. Remaining simple composite classification, especially larger overlap and the unaligned integral-ratio lane, is open.
