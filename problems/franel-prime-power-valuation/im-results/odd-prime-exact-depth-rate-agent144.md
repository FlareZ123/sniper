# Exact depth convergence and accelerated lifting of odd-prime Franel sums (Agent144)

## Statement and status

Author-level companion theorem, 2026-12-15. It is an arbitrary-depth strengthening of the signed valuation theorem in [Agent69's proof](../candidate-odd-prime-agent69.md) and [Agent144's higher fixed-precision theorem](odd-prime-higher-congruence-agent144.md). It does not claim another original problem: both original clauses of MO 496222 have external prior resolutions. Independent review and novelty comparison of this companion are pending.

Let p be any odd prime, h>=1 an integer, R=1+h, m=v_p(h), t=v_p(R). For q>=1 write

    U_q(k) = (-1)^k C(p^q-1,k),  0<=k<p^q,
    S_q(R) = sum U_q(k)^R,
    a_q = -S_q(R)/(h p^q).

All a_q are p-adic units congruent to 1 modulo p. For every q>=2,

    a_q == (1-R p^(q-1)) a_(q-1) mod p^(q+t).       (1)

In particular v_p(a_q-a_(q-1))=q+t-1. Thus a_q converges in Z_p to a unit a_infinity, and for all q>=1,

    v_p(a_infinity-a_q)=q+t,
    a_infinity == (1-R p^q) a_q mod p^(q+t+1).      (2)

When p>=5 the following stronger recurrences hold:

    a_2 == (1-Rp(1-p)-R^2 p^3) a_1 mod p^(t+4),    (3)
    a_q == (1-R p^(q-1)(1-p)) a_(q-1)
                                    mod p^(q+t+2), q>=3. (4)

Consequently the uniform accelerated approximation (including q=1) is

    a_infinity == (1-R p^q) a_q mod p^(q+t+3), p>=5. (5)

For the original unsigned family R=p^m+1, the signed and unsigned sums agree because R is even, and t=0. Formulas (1)-(5) are uniform in R and q, with no numerical cutoff or asymptotic exception.

## 1. Prefix increments and weighted moments

Work throughout in Z_(p), the rational numbers whose denominator is prime to p. Congruences and valuations are in this ring. Put U_0(0)=1 and D_r(k)=U_r(k)^R-U_r(k), so D_0(0)=0. The product identity

    U_r(k)=prod_{j=1}^k (1-p^r/j)

follows from the factorial formula. Each factor is in 1+p Z_(p). On splitting k=ps+b, 0<=b<p, factors with p|j give U_(r-1)(s) and all remaining factors give V in 1+p^r Z_(p). Thus U_r(k)=A V with A=U_(r-1)(s). We have D_r(k) divisible by p^(m+1), by the binomial theorem applied successively to exponents p and then h/p^m, or the usual odd-prime lifting-the-exponent lemma.

We will use the stronger binomial coefficient bound

    v_p(C(R,j)) >= m+t-v_p(j(j-1)), 2<=j<=R,

from j(j-1)C(R,j)=Rh C(R-2,j-2). For j>=3, at most one of j,j-1 is divisible by p, and v_p(j(j-1))<=j-2 (since 3^(j-1)>j). For j=2 the valuation of the coefficient is exactly m+t. With z=V-1, expansion gives

    (AV)^R-AV - (A^R-A)
       = (h A + R(A^R-A)) z + sum_{j=2}^R C(R,j) A^R z^j.

The linear coefficient is divisible by p^m, and the bound above shows that each higher term has valuation at least m+r. Hence

    D_r(k) - D_(r-1)(floor(k/p)) == 0 mod p^(m+r).  (6)

Here and below empty binomial sums cause no issue when R=2. This proof includes r=1.

### Block moment lemma

For r>=1 and any polynomial P over Z_(p),

    sum_{s=0}^{p^r-1} D_r(s)P(s) == 0 mod p^(m+r-1). (7)

If the reduction of P modulo p has degree at most p-2, then the stronger bound is

    sum_{s=0}^{p^r-1} D_r(s)P(s) == 0 mod p^(m+r).   (8)

To prove this, first consider an arbitrary interval of length p^d. For d>=1 its sum of P is divisible by p^(d-1): group into p consecutive blocks of length p^(d-1), whose terms at the same offset are congruent modulo p^(d-1), and use induction starting at d=1. For d=0 use exponent zero.

Under the degree condition, the sum on each interval of length p is zero modulo p, by the finite-field sum of powers (including degree zero, where there are p terms). The sharper divisibility by p^d for d>=1 follows by induction: for d>=2, the polynomial Taylor formula gives

    P(a+k+b p^(d-1))
      == P(a+k)+b p^(d-1) P'(a+k) mod p^d,

since 2(d-1)>=d. Summing b from 0 to p-1 kills the linear term modulo p^d because p is odd and p divides sum b. The result is p times the previous block sum modulo p^d.

Now telescope (6) along the base-p prefixes of s. There are integers E_j(a) such that

    D_r(s)=sum_{j=1}^r p^(m+j) E_j(floor(s/p^(r-j))).

For the j-th summand, E_j is constant on each of the blocks of length p^(r-j). Multiply by P and sum in each block. The ordinary block bound gives valuation at least m+j+max(r-j-1,0)>=m+r-1; the sharper bound gives m+j+r-j=m+r. Summing j proves (7) and (8). Clearing a common denominator prime to p reduces this proof to integer polynomials.

The complete integer-prefix regrouping and telescoping lemma is kernel checked in [FranelRate144.lean](../sims/FranelRate144.lean), especially weightedD and weightedDStrong. The hypotheses are the actual adjacent-prefix divisibility (6), shift congruence, and for the stronger result the Taylor and level-one sum conditions; the proof does not assume the desired weighted moment conclusion.

## 2. A uniformly controlled polynomial approximation to the primitive harmonic blocks

For q>=2 put N=p^q and for 0<=s<p^(q-1), 0<=b<p define

    H_(s,b) = sum_{1<=j<=ps+b, p does not divide j} 1/j,
    K_(s,b) = sum_{1<=j<=ps+b, p does not divide j} 1/j^2.

Let H_b=sum_{a=1}^b 1/a, K_b=sum_{a=1}^b 1/a^2, and c_l=sum_{a=1}^{p-1} a^(-l), including c_0=p-1. Define C_0=p c_1-(p-1); it is 1 modulo p. We require an approximation to

    L(s)=sum_{b=0}^{p-1} H_(s,b)
        =p sum_{i=0}^{s-1} sum_{a=1}^{p-1} 1/(pi+a)
          +sum_{a=1}^{p-1}(p-a)/(ps+a).

For any integer J>=1 expand 1/(pi+a) by a finite geometric series modulo p^J. If P_l(s)=sum_{i=0}^{s-1} i^l (so P_0(s)=s), then

    L(s) == p sum_{l=0}^{J-1}(-p)^l c_(l+1) P_l(s)
              +sum_{l=0}^{J-1}(-p)^l (p c_(l+1)-c_l) s^l
              mod p^J.                              (9)

The coefficient denominator of P_l divides lcm(1,...,l+1): expand i^l as an integral linear combination of falling factorials i(i-1)...(i-j+1) and use their summation formula P(s)=s(s-1)...(s-j)/(j+1). Thus multiplying P_l by p^(l+1) yields a polynomial whose coefficient valuations are at least l+1-floor(log_p(l+1)).

For odd p, c_1==0 mod p by inverse permutation and the sum of residues. Consequently every nonconstant coefficient in (9) is divisible by p^2: the l=0 first term is p c_1 s; the l>=1 first terms use the bound just proved; the l=1 second term has factor p(p c_2-c_1); and l>=2 are immediate. In particular with J=q,

    L(s) == C_0+p^2 P(s) mod p^q                   (10)

for a polynomial P over Z_(p).

For p>=5, c_2==c_3==0 mod p by inversion and finite-field sums; also c_1==0 mod p^2 because pairing a and p-a gives 2c_1==-p c_2 mod p^2. In (9), the first terms l=0,1 have coefficient valuations at least 3 and degree at most 2, l=2 has valuation at least 4 because c_3 is divisible by p, and l>=3 has coefficient valuations at least 4. In the second sum l=1,2 have valuations at least 3 and degree at most 2, l=3 has valuation at least 4 because c_3 is divisible by p, and l>=4 has valuation at least 4. Hence for p>=5, using J=q+1,

    L(s) == C_0+p^3 Q(s) mod p^(q+1),              (11)

where Q over Z_(p) reduces modulo p to a polynomial of degree at most 2<=p-2. Terms l=0 in the second sum are exactly C_0; all P_l have zero constant coefficient. This proves both polynomial statements for every s without a size-dependent denominator.

## 3. Exact recurrence and the convergence rate for every odd prime

Use N=p^q, A_s=U_(q-1)(s), and z_(s,b)=V_(s,b)-1 for the primitive product. Then

    z_(s,b) == -N H_(s,b) mod N^2.

The alternating binomial sum S_q(1)=0 for q>=1. Therefore summing the linear term h A_s z over s,b gives exactly zero for q>=2: it is h(S_q(1)-pS_(q-1)(1)). The remaining exact recurrence is

    S_q(R)-p S_(q-1)(R)
       = R sum_s D_(q-1)(s) sum_b z_(s,b)
         + sum_{j=2}^R C(R,j) sum_{s,b} A_s^R z_(s,b)^j. (12)

For completeness, the valuation v_p(S_q(R))=m+q and a_q==1 mod p follows already from this identity. At q=1, U_1(k)-1 is divisible by p, the Taylor terms of degree>=2 have valuation at least m+2, and sum_k(U_1(k)-1)=-p; hence S_1(R)==-hp mod p^(m+2). At q>=2 the R D z term has valuation at least m+q+1, while all higher terms have valuation at least m+2q, yielding S_q(R)==p S_(q-1)(R) mod p^(m+q+1). Induction gives the stated unit property.

Now apply (10) to the first term of (12). The error from z==-NH modulo N^2 has valuation at least m+t+2q+1, since D is divisible by p^(m+1). The error from (10) has at least the same valuation. The nonconstant p^2 P part contributes valuation at least t+q+2+m+(q-1)-1=m+t+2q by (7). Since sum D=S_(q-1)(R), the first term is

    -R N C_0 S_(q-1)(R) mod p^(m+t+2q).

All higher terms in (12) have valuation at least m+t+2q by the binomial bound in section 1. Divide the resulting congruence by -h p^q. Because C_0==1 mod p, this is precisely (1). The leading term -R p^(q-1) a_(q-1) has valuation q+t-1, and the error has valuation >=q+t. Thus the valuation is exact, not a lower bound.

## 4. Two more digits for p>=5

For q>=2, the first term of (12) now uses (11) and the stronger moment bound (8). The variation p^3 Q contributes valuation at least t+q+3+m+q-1=m+t+2q+2. The error from (11) also has at least this valuation. To handle the primitive product to the same precision, expand

    z_(s,b) == -N H_(s,b)+N^2(H_(s,b)^2-K_(s,b))/2 mod N^3. (13)

The error after multiplication by R D has valuation at least t+m+1+3q>=m+t+2q+2. In the second-order term modulo p, both H_(s,b) and K_(s,b) reduce to H_b,K_b since all full primitive blocks sum to c_1,c_2==0. Thus the sum over b of (H_(s,b)^2-K_(s,b))/2 is constant modulo p. Its value is -1 modulo p: sum_b K_b = p c_2-c_1==0, and sum_b H_b^2==2(p-1)==-2 mod p. The last identity follows from
sum_{b=0}^{p-1} H_b^2 = p H_(p-1)^2 - (2p-1)H_(p-1)+2(p-1),
obtained by interchanging the summations of the increments H_b^2-H_(b-1)^2=2H_b/b-1/b^2 and using sum_b H_b=p H_(p-1)-(p-1).

The replacement by -1 modulo p has error valuation at least m+2 before multiplication by R N^2, because D is divisible by p^(m+1). Hence the first term of (12), to modulus p^(m+t+2q+2), equals

    -R N C_0 S_(q-1)(R) - R N^2 S_(q-1)(R).        (14)

The second summand vanishes at this precision for q>=3, since v_p(S_(q-1)(R))=m+q-1>=m+2.

The quadratic term of (12) has C(R,2)=Rh/2 of valuation m+t. To compute its remaining sum modulo p^2, note z/N==-H_(s,b) mod p^2 (q>=2). Full primitive blocks vanish modulo p^2 by c_1==0 mod p^2 and c_2==0 mod p, so

    H_(s,b) == H_b - ps K_b mod p^2.

Thus

    sum_{s,b} A_s^R (z_(s,b)/N)^2
      == S_(q-1)(R) sum_b H_b^2
         -2p (sum_s s A_s^R)(sum_b H_b K_b) mod p^2.

The second term vanishes modulo p^2: A_s^R==1 mod p and the sum of s over a complete interval of length p^(q-1) is divisible by p. The first is zero modulo p^2 if q>=3, and equals -2 S_1(R) modulo p^2 if q=2 (S_1 is divisible by p and sum_b H_b^2==-2 mod p). Accordingly, the quadratic term contributes zero for q>=3 and -Rh N^2 S_1(R) for q=2 at the required precision.

All terms j>=3 have valuations >=m+t+2q+2 for p>=5, q>=2: for j=3, v_p(3*2)=0; for j>=4 use v_p(j(j-1))<=j-2 and q>=2. Combine with (14). For q>=3 we obtain S_q-pS_(q-1)==-R N C_0 S_(q-1) mod p^(m+t+2q+2). For q=2 the two exceptional second-order contributions combine to -R(1+h)N^2 S_1=-R^2 N^2 S_1. Since C_0==1-p mod p^3, division by -h p^q yields (3) and (4).

## 5. Limit and acceleration

The exact successive difference valuations q+t-1 tend to infinity, giving convergence of a_q in the complete ring Z_p. The tail starting with a_(q+1)-a_q has unique smallest valuation q+t; every later term has strictly greater valuation. This proves (2), including its residue by (1).

For p>=5 and q>=2, apply (4) at levels q+1,q+2,q+3 and discard the remaining tail modulo p^(q+t+3). The product of the three factors

    prod_{j=q}^{q+2} (1-R p^j(1-p))

equals 1-R p^q modulo p^(q+t+3): the linear terms telescope, and cross terms have valuations at least 2t+2q+1>=q+t+3. This proves (5) for q>=2. For q=1 use (3) at level 2 and (4) at levels 3,4; the only possibly surviving cross term is R^2 p^3 from the first two linear factors, and it cancels the exceptional -R^2 p^3 in (3). All other terms have valuation >=t+4. This proves (5) for q=1 as well.

## 6. Reproduction and verification scope

- [Exact regression](../sims/verify_franel_rate144.py) locally passed 641 recurrence/rate cases, 641 limit approximations at justified finite precision, and 2420 weighted moment checks. Uses modular signed rows with the p-power of each denominator cancelled before inversion; cross-checks against exact integer binomial coefficients for short rows.
- [Lean core](../sims/FranelRate144.lean) locally passed Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true. Eleven printed theorem axiom reports contain only standard axioms (propext, Quot.sound, Classical.choice). The actual prefix telescoping, finite-sum rearrangement and both abstract weighted divisibility bounds are kernel checked, conditional on their stated elementary congruence hypotheses. The analytic binomial/harmonic estimates, finite-field base sum and final valuation extraction are proved above in writing, not fully formalized.
- No original count increment. This is a new author-level companion theorem, with independent review and novelty assessment pending.
