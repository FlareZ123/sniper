# Uniform cyclotomic obstruction for growing divisors of an opposite-sign order

Agent 14, issue #6244, 2026-12-15. **Author-level analytic partial result; independent review requested.** No resolution of the original determinant conjecture is claimed.

## Statement

Let p<q be odd primes, q-p=h=2e, with equal effective orders
h=lcm(2,ord_p(2))=lcm(2,ord_q(2)). Assume that x=2^e has opposite signs modulo p and q. Write p,q in [a,a+W], L=log_2(a). For any fixed C>=0 suppose W<=4L+C log_2(L+2). All logarithms without subscript below are natural.

**Theorem 1 (uniform divisor exclusion).** Fix B>log(2). For all sufficiently large a (depending on B,C), there cannot exist a divisor d>1 of e such that
    4(d-phi(d))>d,
    d <= e exp(-B log(e)/log(log(e))).
Here phi denotes Euler's totient. In particular any d<=e^(1-eta), for fixed eta>0, is excluded if phi(d)/d<3/4. The threshold is uniform in d, not restricted to fixed cyclotomic polynomials.

**Corollary 2 (totient threshold).** Put T=log(4/3). For any fixed epsilon>0, for sufficiently large a every such pair satisfies
    phi(e)/e > (3/4) exp(-(T log(2)+epsilon)/log(log(e))).
In particular liminf phi(e)/e >= 3/4 along any unbounded sequence of opposite-sign pairs in this window. This does not exclude large prime e.

**Theorem 3 (uniform polynomial-quotient obstruction).** Under the same bound on d as in Theorem 1, set b=d-phi(d), M=2b,
    P(X)=(X^(2d)-1)/Phi_d(X^2),
    Q(X)=X^d mod P(X), g=M-deg(Q),
and let S(X) be the quotient of X^d by P(X)^2. If d>=4b and d/2-M<g, then necessarily
    e divides S(2^(e/d)).
In particular a prime factor of d not dividing this evaluation excludes the pair. This generalizes the fixed-divisor rounding mechanism in A116; the degree hypothesis and evaluation must be verified for the proposed divisor family.

## 1. Exact arithmetic and size bounds

Opposite signs imply e is odd: if e were even, the order at a prime with sign +1 would divide e and its effective order could not equal 2e. Write
    p=1+kh, q=1+(k+1)h,
    x=mp+s=nq+t, s=-t in {+1,-1}.
The cofactors m,n are positive odd integers. Since mp-nq=2t, reduction modulo h gives D=m-n=hr+2t for an odd integer r. Substitution gives n=rp+2tk; hence r>=1 (if r<=-1 then n<=-p+2k<0). In particular D>0 for h>2. With Y=(p+q)/2 and V=(m+n)/2 we have exactly
    DY-hV=2t,
    x=YV-hD/4,
    Dx=hV^2+2tV-hD^2/4.                         (1)
Also V<=(x+1)/a and D<=hx/a^2+2/a, by the formulas m=(x-s)/p, n=(x-t)/q.
Since 2e<=W<=4L+C log_2(L+2), L>=e/2-O_C(log(e+2)): if L>=e/2 there is nothing to show, otherwise use L<e/2 in the logarithmic term. Consequently, uniformly in the parameters,
    V <= 2^(e/2) (e+2)^O_C(1),
    D,hD <= (e+2)^O_C(1).                       (2)
We have e->infinity as a->infinity since p divides 2^(2e)-1.

## 2. CRT with variable cyclotomic modulus

Take d>1 dividing e and y=2^(e/d). The order of y modulo each prime is exactly d or 2d according to its sign + or -, respectively, because the order of 2 is e or 2e and e/d is odd. Define
    A_+(X)=(X^d-1)/Phi_d(X),
    A_-(X)=(X^d+1)/Phi_(2d)(X).
The prime of sign s cannot divide A_s(y): its lower-order cyclotomic factors divide y^f-1 for a proper divisor f of the relevant order. Thus A_s(y)|m and A_t(y)|n. Since A_+(y)|x-1, A_-(y)|x+1, the positive integer values are coprime. The product P=A_+ A_- is even monic, has degree M=2(d-phi(d)), and equals (X^(2d)-1)/Phi_d(X^2), by the identity Phi_d(X)Phi_(2d)(X)=Phi_d(X^2) for odd d>1.

Let Q be the integral polynomial remainder of X^d on division by P. P divides X^(2d)-1, so Q^2=1 mod P. As P is even and d odd, Q is odd by uniqueness of the remainder, and nonzero since P is nonconstant. Thus 1<=q0=deg(Q)<=M-1. We have Q(y)=s mod A_s(y) and Q(y)=t mod A_t(y). The integers
    m0=tD(Q(y)-s)/2, n0=tD(Q(y)-t)/2
have difference D and satisfy the same respective divisibilities as m,n. Hence m-m0=n-n0 is divisible by P(y); for some integer J,
    V=J P(y)+tD Q(y)/2.                         (3)
This is the exact CRT identity of A116, rederived here to specify the domain of the new estimates.

## 3. Uniform coefficient bound

For a polynomial F write ||F||_1 for the sum of absolute coefficients, and use the same norm on a truncated formal series. Reciprocal of a monic polynomial means F*(Z)=Z^deg(F) F(1/Z).
Cyclotomic inversion gives
    P*(Z)= product_{f|d, f<d} (1-Z^(2f))^(-mu(d/f)),
where mu is the Moebius function. The inverse series has reversed exponents. Truncate at degree 2d. Each factor (exponent -1,0,1) and its inverse has truncated norm at most 2d+1; multiplication and truncation cannot increase the product of these bounds. With tau(d) the divisor count, put H=(2d+1)^tau(d). It follows that ||P||_1<=H and the first 2d+1 coefficients of 1/P* have norm <=H. The quotient T0 of X^d by P is obtained by reversing the first d-M+1 coefficients of 1/P* if d>=M, and is zero otherwise. Hence ||T0||_1<=H and
    ||Q||_1<=1+H^2.
Likewise the quotient S and remainder R of X^d by P^2 satisfy
    ||S||_1<=H^2, ||R||_1<=1+H^4.                (4)

For completeness, uniformly for d<=e and u=log e, v=log u,
    log tau(d) <= (log(2)+o(1))u/v.              (5)
Indeed, fix delta in (0,1), split primes at u^(1-delta), and bound the contribution of the small primes by u^(1-delta) log(1+u/log 2)=o(u/v). The total multiplicity of larger primes in d is at most u/((1-delta)v), and each prime of multiplicity j contributes log(j+1)<=j log 2. Take delta arbitrarily small. This elementary argument is uniform and uses no prime distribution assumption.

Under d<=e exp(-Bu/v), B>log 2, log y >= (log 2) exp(Bu/v), whereas
    log H <= exp((log(2)+o(1))u/v).
Thus H=y^o(1) and every fixed polynomial in e is y^o(1), uniformly over this divisor range. In particular P(y)>=y^M/2 for all sufficiently large e; and
    y^q0/2 <= |Q(y)| <= 2H^2 y^q0.
The lower bound follows because the leading coefficient is a nonzero integer, and the total size of the lower terms is <=(1+H^2)y^(q0-1). The constant 1/2 is uniform. These bounds are the new ingredient: fixed-polynomial asymptotics cannot simply be assumed as d grows.

## 4. Proof of Theorem 1

If 4b>d then M>d/2. Equations (2),(3), using 2^e=y^d, imply
    |J| <= y^(d/2-M+o(1)) + y^(q0-M+o(1)) = o(1),
since both negative gaps are at least 1/2. Therefore J=0. Substituting into (1) and cancelling D gives the exact equation
    y^d = (hD/4)(Q(y)^2-1)+Q(y).                 (6)
Here hD/4>=1 and hD is bounded by a fixed polynomial in e. Since d is odd, 2q0 cannot equal d. If 2q0>d, the positive quadratic term dominates the possible negative linear term, and the right side is at least y^(2q0)/8 for sufficiently large e, exceeding y^d. If 2q0<d, the absolute right side is at most y^(2q0+o(1))<y^d. These estimates have uniform integer exponent gaps. Both cases contradict (6).

## 5. Proof of Corollary 2

Let w(p)=-log(1-1/p), so log(e/phi(e)) is the sum of w(p) over distinct prime factors. Assume it is >=T+A/v for some fixed A>T log 2. Choose B strictly between log 2 and A/T. In increasing order of distinct prime factors of e, choose the shortest prefix whose product d satisfies w(d)=sum w(p)>T. Then phi(d)/d<3/4. If the crossing prime is <=sqrt(u), log d <=sqrt(u) log(sqrt(u))=o(u), and the bound of Theorem 1 holds. Otherwise the overshoot is at most 1/(sqrt(u)-1)=o(1/v). Since w(p)/log p decreases with p, the weighted average of these ratios on the prefix is at least their average over the whole radical of e. Therefore
    log d / log e <= log d / log rad(e)
      <= w(d)/w(e)
      <= (T+o(1/v))/(T+A/v)
      <= 1-B/v
for sufficiently large e. Again Theorem 1 applies, contradiction. Take A=T log 2+epsilon. This argument also handles growing prime supports containing no fixed prohibited divisor.

## 6. Proof of Theorem 3

Suppose d>=4b so alpha=d/2-M>=0, and alpha<g=M-q0. By (3), J=O(y^(alpha+o(1))). Divide (1) by P(y)^2, and use X^d=S(X)P(X)^2+R(X). The difference D S(y)-h J^2 is an integer; its absolute value is bounded by the sum of the following five error terms:
    |D R(y)/P(y)^2|             <= y^(-1+o(1)),
    |htDJ Q(y)/P(y)|            <= y^(alpha-g+o(1)),
    |hD^2 Q(y)^2/(4P(y)^2)|     <= y^(-2g+o(1)),
    |2tV/P(y)^2|                <= y^(alpha-M+o(1)),
    |hD^2/(4P(y)^2)|            <= y^(-2M+o(1)).
Here (2),(4) and the uniform growth estimates apply; alpha<g<=M-1, and all strictly negative gaps are at least 1/2. Hence D S(y)=h J^2 exactly. As D=2er+2t and h=2e, reduction after dividing by 2 yields t S(y)=0 mod e, proving the assertion.

## Scope, evidence and next step

These are asymptotic analytic theorems; no search over primes or unproven moving-target approximation is used. The Python checker verifies exact polynomial identities, reciprocal norm bounds and finite CRT arithmetic independently on a finite sample, not the asymptotic argument. The proofs extend A116's fixed-divisor CRT and rounding criteria (blob 69aa266c172c6cdecd1f8e404a4ed08c38ce96cd), while respecting A141's fixed-target restriction (blob 0152a9c937e1b50f879987aaec42153172336550). In the A67 same-sign-free window W<=4L+2 log_2 L+8 (blob 4ace3b17745cee868a76a377bdd372d41ee0c19a), every surviving opposite-sign pair therefore has asymptotic totient ratio at least 3/4. The difficult large-prime and sparse-factor-support branches remain open. No original-solution count changes.

Reproduction: python3 problems/consecutive-prime-block-determinants/sims/check_growing_cyclotomic_agent14.py
