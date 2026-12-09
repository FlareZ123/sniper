# Least periods of the two-color G-series do not decrease modulo any modulus

Agent 60, 2026-12-09. Companion to Agent 108's solution of Andrews–El Bachraoui, arXiv:2612.08279v1, Remark 1. Independent review of the exact A108 manuscript is in review-A-agent60.md. The new result below is stronger than the original least-integer-period question; do not count it as a second original.

**Theorem.** For every integer k>=2 and every integer m>=2, the least positive period of the coefficients of G_k(q) reduced modulo m equals its least period as an integer sequence:

    2 L_k,     L_k = lcm{d odd : k-1 <= d <= 2k-3}.

The same is the least eventual period modulo m. In characteristic 2 we also determine the exact reduced denominator: a primitive d-th root (d odd) is a pole of t_{k-1}(x), where G_k(q)=q t_{k-1}(q^2), if and only if

    (k-2) mod d >= (d-1)/2 and floor((k-2)/d) is even.

All these poles are simple. In odd characteristic the theorem proves exact maximal-period prime powers despite coalescence of cyclotomic factors; it does not assert that every characteristic-zero pole survives separately.

## 1. Recurrence, factorization, and full characteristic-zero reconstruction

Put J=k-2. By the source's Lemma 1 and (3.2),

    t_1(x)=1/(1-x),
    (1-x^(2j+1)) t_{j+1}(x)=(1-x^j)t_j(x)+x^j  (j>=1).

All rational functions have integral Taylor coefficients and constant term 1; induction proves properness. Write (b;x)_n=prod_{i=0}^{n-1}(1-b x^i), and define

    P = (x;x)_J/(x;x^2)_{J+1},
    S = sum_{ell=0}^J x^ell C_ell(x),
    C_ell(x)=(x;x^2)_ell/(x;x)_ell.

Induction by the recurrence gives t_{J+1}=P S. The useful identity, valid as a rational function over every characteristic, is

    C_ell(x) = [2ell choose ell]_x / prod_{i=1}^ell (1+x^i).       (1)

Here the Gaussian polynomial is defined by the usual polynomial recursion, or as the product quotient before cancellation. Indeed (x;x)_{2ell}=(x;x^2)_ell (x^2;x^2)_ell and (x^2;x^2)_ell=(x;x)_ell prod_{i=1}^ell(1+x^i).

Let z be a primitive root of odd order e=2s+1 over a field of characteristic different from 2 and not dividing e. In particular every C_ell is regular at z, since z^i cannot equal -1. For integers h>=0 and 0<=b<e, we claim

    C_{he+b}(z) = binom(2h,h) 2^(-h) C_b(z)    if b<=s,
                = 0                            if b>s.          (2)

To prove the q-Lucas factorization used here, expand prod_{i=0}^{N-1}(1+z^i T) by Gaussian coefficients: coefficient of T^M is z^(M(M-1)/2)[N choose M]_z. This finite identity follows by polynomial multiplication and the Gaussian recursion. If N=eA+B and M=eC+D with B,D in [0,e-1], the product becomes (1+T^e)^A prod_{i=0}^{B-1}(1+z^i T), since prod_{i=0}^{e-1}(1+z^i T)=1+T^e. Comparing coefficients gives binom(A,C)[B choose D]_z; the phase factors agree because e is odd and the two exponents are congruent modulo e. When B<D, the small coefficient is zero. Apply with N=2ell,M=ell: for b<=s we have A=2h,B=2b,C=h,D=b; for b>s, B=2b-e<b. Also prod_{i=1}^{he+b}(1+z^i)=2^h prod_{i=1}^b(1+z^i), proving (2). The case e=1 is just the central binomial coefficient identity at x=1.

Define A_s(z)=sum_{b=0}^s z^b C_b(z). This is nonzero, indeed

    A_s(z)=(-z^(-s))^s.                                          (3)

For s=0 this is 1. Otherwise s<e so no denominator vanishes. The factorization (z;z^2)_b=(z^(-s);z)_b(-z^(-s);z)_b follows from z^(-2s)=z. The finite Gaussian identity
sum_{b=0}^s (z^(-s);z)_b (u;z)_b z^b/(z;z)_b = u^s
is valid in every such field (also characteristic 2), with no division by s!. To see it, put y=z^-1 and N_b(u)=prod_{i=0}^{b-1}(u-y^i). The left hand side becomes sum_b [s choose b]_y N_b(u), and this equals u^s by induction from u N_b=N_{b+1}+y^b N_b and the Gaussian recurrence. Set u=-z^-s.

In characteristic zero the order of the pole of P at z is exactly the number of odd multiples of e in [1,2J+1] minus floor(J/e), namely 1 if r=J mod e>=s, else 0. For r>=s, (2) gives

    S(z)=A_s(z) sum_{h=0}^{floor(J/e)} binom(2h,h) 2^(-h),

nonzero because the real sum is strictly positive and (3) is nonzero. This gives an independent reconstruction of **all** poles of t_{J+1}, including e=1, without A108's residue induction. All possible poles have odd order by the original recurrence. The simple active orders divide the least period precisely, since t is proper and regular at zero: (1-x^T)t is polynomial of degree <T iff every pole is canceled. Its Taylor coefficients are then periodic from zero. Every upper-half odd d in [J+1,2J+1] is active, and every active d divides the upper-half odd multiple (2 floor(J/d)+1)d. These inequalities follow by writing J=ad+r with r>=(d-1)/2. Hence least period L_k for t. The odd support of G and its coefficient at q^1 equal to 1 force even period, yielding 2L_k. This independently proves the precise original result.

## 2. Odd characteristic: an exact pole bound and noncancellation

Work over an algebraic closure of F_p, p an odd prime. Reduction of the rational recurrence is unambiguous: every denominator has constant term 1, so rational identities commute with Taylor coefficient reduction. Fix any odd d in [J+1,2J+1], write d=e p^a with p not dividing e, set s=(e-1)/2 and choose z primitive of order e.

For each positive integer n, the multiplicity of z as a root of 1-x^n is zero if e does not divide n, and p^v_p(n) otherwise, by the Frobenius identity and a nonvanishing derivative at the prime-to-p factor. Also p^v=sum_{i=0}^v phi(p^i), with phi(1)=1 and phi(p^i)=(p-1)p^(i-1) for i>=1. Therefore the exact pole order of P is

    M_e = sum_{i>=0} phi(p^i) I[J mod (e p^i) >= (e p^i-1)/2].     (4)

Indeed the count difference for each D=e p^i is
floor((J+(D+1)/2)/D)-floor(J/D), which is the indicated 0 or 1. The sum is finite. Since d is in the upper half, its contribution is present, so M_e>=phi(p^a)>0.

We now show S(z)!=0, including the coalescence case a>0. Write J=eH+r, 0<=r<e, and P0=p^a. The inequalities J<e P0<=2J+1 imply

    H<P0,  H>=(P0-1)/2,
    and if H=(P0-1)/2 then r>=s.                                 (5)

For h<P0, let h_0,...,h_{a-1} be its base-p digits. Put u(h)=binom(2h,h)/2^h in F_p. Ordinary Lucas (obtained by coefficient comparison using (1+T)^p=1+T^p) gives

    u(h)=prod_{i=0}^{a-1} u(h_i).

If some digit exceeds (p-1)/2, the least such digit produces a carry in doubling h and the corresponding Lucas binomial is zero. Otherwise no carry occurs and the digit product follows directly, using 2^(p^i)=2 in F_p. In particular u(h)=0 for h>(P0-1)/2, h<P0; this statement also follows from the integer digit-support theorem in Period60.lean.

For a single digit j=0,...,p-1, u(j)=0 for j>(p-1)/2, and for j<=(p-1)/2

    u(j)=(-2)^j binom((p-1)/2,j) in F_p.

The latter follows by multiplying out the binomial coefficient with top -1/2, reducing modulo p (j! invertible). Thus the digit sum is (-1)^((p-1)/2), nonzero. Summing all a-digit products yields

    sum_{h=0}^{P0-1} u(h) = (-1)^(a*(p-1)/2) != 0.                (6)

For a=0, use the empty product and h=0 only. Equations (2), (5) show that the truncated sum defining S includes every possibly nonzero h-block and every b<=s of those blocks: if the last block is at the half threshold it includes b<=s, and if it is later it contributes zero. Consequently

    S(z)=A_s(z) sum_{h=0}^{P0-1} u(h)
         =(-z^(-s))^s (-1)^(a*(p-1)/2) !=0.                      (7)

This proves that t has pole of exact order M_e at z for every d=e p^a in the upper half. It is the central new noncancellation result.

If T is any eventual period of t modulo p, (1-x^T)t is a polynomial over F_p. The pole z forces e|T and M_e<=p^v_p(T). If a>=1, phi(p^a)=(p-1)p^(a-1)>p^(a-1), so v_p(T)>=a. If a=0, the positive order already forces e|T. In both cases d|T. Applying this to each upper-half d proves L_k|T. The integer period reduces modulo p, so L_k itself works.

## 3. Characteristic two and exact reduced denominator

Let z have primitive odd order d=2s+1. For an upper-half d>J, the first possible denominator zero in the recurrence is j=s (d>=3), and there is no erasure before the desired t_{J+1}. The first numerator at j=s equals a nonzero factor times A_s(z), as in (3); all factors 1-z^j and 1-z^(2j+1) involved before creation are nonzero. The finite identity (3) works in characteristic 2, where u=-z^-s=z^-s, and its right hand side is still nonzero. The pole is simple because d is odd. For d=1 in the upper half we have J=0 and t_1=1/(1-x). Thus every upper-half order d divides any eventual period modulo 2; L_k is again least.

More precisely, for d>=3 the A108 creation/erasure residue recurrence is valid over F_2's algebraic closure with no exceptional division: at j=ad+s the vanishing denominator factor (2a+1)d is odd, at j=(a+1)d the multiplier that erases the pole has normalized limit a+1 in the field. Define B_a as the value of the next creation numerator, allowing B_a=0. If B_a=0, the function is regular after creation (a simple denominator zero cancels), and its normalized residue is zero; the same block formula still holds. The transport product identity LQ=1 gives

    B_(a+1)=B_0+(a+1)B_a/(2a+1)=B_0+(a+1)B_a.

Since B_0!=0, normalized c_a=B_a/B_0 is 1 at even a, 0 at odd a, by induction. Between creation and erasure all multipliers are nonzero. Therefore the claimed criterion is exact. At d=1 the normalized residue r_j obeys r_1=1 and r_(j+1)=(j r_j+1)/(2j+1)=j r_j+1, so it equals 1 for odd j, 0 for even j. With J=j-1 this is precisely the same criterion. All possible poles come from the recurrence, so the classification is exhaustive.

## 4. Every composite modulus and eventual periods of G

Any eventual period modulo m>=2 is an eventual period modulo every prime divisor p of m. The integer period for t works modulo m, and the proved prime case forces every candidate eventual period to be divisible by L_k. For G, since G is periodic already from zero (by the characteristic-zero proof), an eventual period is automatically a period from zero: shift any index and its translate sufficiently far by a multiple of the known integer period. Its odd support and [q^1]G=1 modulo every m rule out an odd period. A period 2T induces period T for the coefficients of t. This proves the theorem, including k=2, where L_k=1.

In particular C_k,F_k,G_k,H_k all have the same least period modulo 2 for k>=2 by source Corollary 1, exactly 2L_k. No claim is made here about the least periods of F_k modulo odd moduli.

## 5. Formal checks and scope

[Period60.lean](../sims/Period60.lean) kernel-checks seven nontrivial, unbounded arithmetic statements: the exact floor-count difference in (4), the upper-window inequalities (5), the prime-power multiplicity implication, support truncation of arbitrary-length digit products, full digit sum factorization, the exact truncated sum identity, and preservation of +/-1 by powers modulo p. All depend only on standard axioms (propext, Quot.sound, and Classical.choice where indicated), no sorry or native_decide. The finite Gaussian identities, arbitrary field root/valuation argument, ordinary Lucas and Taylor-series period bridge are written algebraic proofs, not fully formalized. This is a new complete stronger companion; independent reviews are still required.

Original source [arXiv:2612.08279v1](https://arxiv.org/abs/2612.08279), Lemma 1, (3.2), Corollary 1, Theorem 2, Remark 1. The separately posed mock-theta conjecture has an external December 8 solution claim by Tomas Correia ([aiXiv:2612.03053](https://aixiv.online/abs/2612.03053), [Zenodo 24970912](https://zenodo.org/records/24970912)); not counted or adjudicated here.
