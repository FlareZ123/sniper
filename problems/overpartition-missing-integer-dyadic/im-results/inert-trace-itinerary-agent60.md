# Aperiodic inert-conductor sector and an all-rank split convolution

**Author-level partial theorem, Agent 60, 2026-12-14, issue #4688.** This advances the infinite-tail obstruction in Sarmah–Kalita Question 1 at k=4. It does not settle the full question. In contrast with a fixed-cutoff digit obstruction, the sector isolated here consists of actual quadratic orders born at unbounded exact norm orders. Its parity is provably aperiodic, and any eventual periodicity of the complete overpartition sequence must cancel it against the other principal-genus orders. No new original-problem count; independent review and external novelty assessment are pending.

## 1. Notation and inherited theorems

Let
    S_n = sum_{u>0 odd, u^2<2^n} tau(2^n-u^2).
For positive m == 7 (mod 8), let h_m be the minimal positive norm order: h_m divides t exactly when
    U^2 + m V^2 = 2^(t+2)
has positive odd integers U,V, and the pair is unique. This is the norm-order theorem of [A111](primitive-norm-order-agent111.md), valid also for nonfundamental m. In class-group language h_m is the order of the class of a prime over 2 in the quadratic order of discriminant -m.

Write H(t) = {m: h_m divides t}. We use the [A142 identity and genus theorem](principal-genus-cancellation-agent142.md):
    S_(t+2) = sum_{m in H(t)} 2^omega(m),
where omega(m) is the number of distinct prime factors. A one-prime order m has odd h_m. For orders with omega=2 the prime over 2 is in the principal genus precisely when both distinct primes are 1 or 7 modulo 8. Write P_=(t), B_=(t) for the exact-order counts of principal and nonprincipal orders with omega=2. Then
    B_=(t) == [v_2(t) in {1,2} and oddpart(t) squarefree] (mod 2).
Thus B_=(t) is even if 8 divides t. These results already separate the nonprincipal-genus sector; they do not evaluate P_=(t).

[A11's exact mod-64 reduction](mod64-agent11.md) shows that the k=4 question implies S_(n+16) == S_n (mod 8) for all sufficiently large n. We use only this necessary condition, not its converse.

## 2. All-rank, all-conductor split convolution

For t >= 1 set M=2^(t+2) and X=M/2. Define
    F_t(z) = sum_{m in H(t)} z^omega(m),
    psi_z(a) = sum_{x^2 | a} z^omega(a/x^2)
             = product_{p^e || a} ([e even] + ceil(e/2) z).
Empty products are 1. There is an exact polynomial identity
    F_(2t)(z) - F_t(z)
      = sum_{0<a<X, a odd}
          (psi_z(a)-[a square]) (psi_z(M-a)-[M-a square]).       (1)
The same identity holds with a separate variable z_j for primes of residue j modulo 8, j=1,3,5,7, recording all four prime-support ranks. In particular let
    c(a) = #{(p,e): p prime == 1 or 7 (mod 8), e>=1,
                         a/p^e is a positive integer square}.
The number of *new* two-prime principal-genus orders in H(2t)\H(t), with all conductor powers included, is exactly
    sum_{1<=a<M, a==1 (mod 8)} c(a)c(M-a).                       (2)
For a prime power p^e || a, its contribution to c is ceil(e/2) if p is allowed and every other exponent of a is even, and zero otherwise. Formula (1) refines the scalar divisor convolution rather than replacing or re-proving the earlier k=4 criterion.

Proof. Given m in H(2t), let U,V be its unique positive odd norm pair at 2t. Then
    (X-U)(X+U)=m V^2.
The two positive odd factors are coprime (a common divisor divides 2X). Hence there is a unique decomposition
    X-U = a_0 x^2,  X+U=b_0 y^2,  a_0 b_0=m,  xy=V,
obtained by allocating the *entire* prime-power factors of m to the side where they divide. If one of a_0,b_0 is 1, adding the two factors gives a norm pair at t. Conversely a norm pair (u,v) at t squares to (|u^2-mv^2|/2, uv) at 2t, and the two factors X-U,X+U are then u^2 and mv^2 in either order. Uniqueness at 2t proves the equivalence. Therefore m is new iff both a_0,b_0>1.

Conversely, from any positive odd a<X and square divisors x^2|a, y^2|(M-a) with both residual factors a_0=a/x^2>1 and b_0=(M-a)/y^2>1, put m=a_0 b_0, U=X-a, V=xy. Then m==7 (mod 8), U,V are positive odd, and U^2+mV^2=X^2=2^(2t+2). Coprimality and uniqueness prove that m is new and that no distinct input produces the same m. This is a bijection, not merely a parity count. Prime-support ranks add because a and M-a are coprime. Removing the square-only term gives (1). To get exactly two allowed primes, each residual factor has one prime support in {1,7}; since m==7, one factor is 1 modulo 8 and the other 7. Orienting by those residues rather than by size counts each once, giving (2).

## 3. Actual inert-prime births at growing norm orders

Fix a prime p==7 (mod 8) of finite minimal norm order h=h_p (odd), with norm pair u,v at h. Put
    alpha = (u+v sqrt(-p))/2,
    A_j = alpha^j + conjugate(alpha)^j,
    B_j = (alpha^j - conjugate(alpha)^j)/sqrt(-p).
Here alpha has norm 2^h and integral trace u, and A_j,B_j are odd integers for every j>=1 by the trace/companion recurrence with initial A_0=2, A_1=u, B_0=0, B_1=v. The norm-order theorem identifies |A_j|,|B_j| with the positive pair at exponent hj. For b positive odd and s>=2 put j=b2^s, t=hj. Then
    A_(2j) = A_j^2 - 2^(t+1),
    B_(2j) = A_j B_j,
    A_j == 1 (mod 2^(s+1)).                                    (3)
The last assertion follows by repeated squaring from the odd trace A_b: if A_(b2^i)==1 mod 2^(i+1), its square is 1 mod 2^(i+2), while 2^(hb2^i+1) is divisible by 2^(i+2), since hb>=1 and 2^i>=i+1.

Every prime q dividing A_j is odd, distinct from p, and coprime to B_j: the norm identity excludes an odd common divisor of A_j,B_j and excludes p dividing A_j. In the quadratic algebra over F_q, the ratio lambda=alpha/conjugate(alpha) is a unit of norm 1. Its order divides q-(-p/q): in the split case the norm-one group is F_q^*, while in the inert case it is the norm-one group in F_(q^2)^*, of order q+1. As q divides A_j, lambda^j=-1. Since j=b2^s with b odd, the exact 2-valuation of its order is s+1. In addition
    p B_j^2 == 2^(t+2) (mod q).
Since t is even, the right side is a nonzero square, giving (p/q)=1. Consequently
    q == (-p/q) == (-1/q) (mod 2^(s+1)).                       (4)
For s>=2 this means all such q are 1 or 7 modulo 8; precisely the negative sign corresponds to q inert in Q(sqrt(-p)), and q==7 modulo 8.

Let I_(p,b)(s) be the number of orders
    m=p^(2c+1) q^(2e), c>=0, e>=1, q prime != p, q==7 (mod 8),
that are in H(2t)\H(t). These are a subset of the principal-genus two-prime orders and have squarefree field p. For m of this shape the norm order divides t exactly when p^c q^e divides B_j: replacing V by p^c q^e V gives the unique pair for p. The same test applies at 2t with B_(2j)=A_j B_j. Since gcd(|A_j|,|B_j|)=1 and p does not divide A_j, new orders are exactly q|A_j with 1<=e<=v_q(A_j) and 0<=c<=v_p(B_j). Thus
    I_(p,b)(s) = (v_p(B_j)+1) sum_{q|A_j, q==7 (mod 8)} v_q(A_j).
The ramified valuation v_p(B_j)=v_p(B_b) is constant over doublings. By (4), the product of prime factors of |A_j| is congruent modulo 2^(s+1) to (-1) raised to the last sum. By (3), |A_j| is congruent to 1 if A_j>0 and -1 if A_j<0. We obtain the exact parity theorem
    I_(p,b)(s) == (v_p(B_b)+1) [A_(b2^s)<0] (mod 2), s>=2.     (5)
In particular this is a genuine growing sector, not a finite collection of moduli. Every q counted has q>=2^(s+1)-1, and its ratio order has exact 2-valuation s+1.

## 4. Aperiodicity and prescribed exact odd multipliers

For fixed p,b the sign itinerary [A_(b2^s)<0] is not eventually periodic. Let x=arg(alpha^b)/(2 pi) modulo 1. Then
    A_(b2^s)=2 |alpha|^(b2^s) cos(2 pi 2^s x).
The angle x is irrational: otherwise (alpha/conjugate(alpha))^b would be a root of unity, hence the ratio itself a root of unity in Q(sqrt(-p)). The only such roots for p>=7 are +/-1 (alpha has both nonzero real and imaginary parts, excluding either possibility). Let d_i be the successive binary digits of x. Irrationality excludes all boundary points and implies the digits are not eventually periodic. The cosine sign at s is the xor of digits d_(s+1),d_(s+2), since cosine is negative on (1/4,3/4). If this xor stream had an eventual period P>0, the stream d_i xor d_(i+P) would be eventually constant, by comparing consecutive xors. Thus the original digits would have eventual period 2P, a contradiction. This proves aperiodicity, without a digit-distribution conjecture or a claim of equidistribution.

There is also an exact-order refinement, not merely a cumulative count over odd multipliers. Let E_(p,b)(s) count orders of the same shape as I with h_m exactly h b 2^(s+1), for b odd. Since h divides every such order and h is odd, I_(p,b)(s)=sum_{d|b} E_(p,d)(s), and Mobius inversion gives
    E_(p,b)(s) == sum_{d|b} mu(b/d) (v_p(B_d)+1)
                                     [A_(d2^s)<0] (mod 2).      (6)
In particular every fixed odd ramified-prime-power multiplier b=p^r has an aperiodic exact-order sector. Indeed v_p(B_(p^r))=v_p(B_1)+r: for a norm element (U+V sqrt(-p))/2 with p not dividing U, the imaginary coefficient of its p-th power is
    2^(1-p) V * sum_{k=0}^{(p-1)/2}
                      binom(p,2k+1) U^(p-2k-1) V^(2k) (-p)^k.
The k=0 term has p-valuation 1. Intermediate terms have valuation at least 2, and the last has valuation at least (p-1)/2 >=3. Thus exactly one extra power of p is gained. In (6) for b=p^r, r>=1, the only terms are d=p^r and d=p^(r-1); precisely one ramified multiplicity is odd. Its sign stream is aperiodic. For r=0 the same conclusion holds when v_p(B_1) is even. This proof includes nonfundamental conductor multiplicities; discarding them would invalidate the exact multiplier formula.

For p=7, h=1 and alpha=(1+sqrt(-7))/2. In particular v_7(B_1)=0. Hence for every r>=0 the sector of orders m=7^(2c+1) q^(2e), q==7 (mod 8), q!=7, at exact h_m=7^r 2^(s+1) has parity
    E_(7,7^r)(s) == [A_(7^(2 floor(r/2)) 2^s)<0] (mod 2).      (7)
These exact-order parity streams for distinct even r are not eventually equal even after an integer shift in s: equality of two adjacent-xor streams would force the corresponding binary digits eventually equal or complementary, so the two angles would have difference or sum rational. Their arguments are odd multiples of the same irrational angle, up to a power of 2 for a shift, and this is impossible for distinct odd multipliers. No analogous assertion is made for arbitrary digitwise combinations of these streams.

## 5. Consequences for the open infinite-tail question

At pure dyadic t=2^s with s>=2, the only possible one-prime squarefree field is 7, because h_p is odd and must divide 2t; h_p=1 forces p=7 from the norm equation. Also v_7(B_(2^s))=0. Thus the entire principal two-prime birth count can be partitioned into:
* the inert-conductor sector m=7 q^(2e) with q==7 (mod 8), q!=7, whose parity is [A_(2^s)<0];
* the remaining sector C_s: m=7 q^(2e), q==1 (mod 8), or m=p^(2c+1) q^(2e+1), p==1, q==7 (mod 8), all at exact order 2^(s+1).

There are no new one-prime orders, and the new nonprincipal two-prime count is even by A142, since 8 divides 2^(s+1). Orders with >=3 primes contribute multiples of 8 to S. Hence the exact identity
    (S_(2^(s+1)+2)-S_(2^s+2))/4
                     == [A_(2^s)<0] + C_s (mod 2).             (8)
If k=4 eventual periodicity holds, the left side vanishes for all sufficiently large s, since 16 divides 2^s once s>=4. Therefore C_s must eventually equal the aperiodic trace sign. In particular no eventually periodic (including constant or finite-state autonomous) model for this remaining **actual principal-genus sector** can establish k=4. The conclusion is stronger than a fixed-cutoff obstruction: the negative conductor primes escape every fixed cutoff, and infinitely many s have odd inert-conductor counts. Their prime supports are disjoint between different s, by the exact 2-valuation of the ratio order. Thus infinitely many distinct inert primes q, with unbounded congruences q==-1 mod 2^(s+1), occur to odd valuation in these traces.

Moreover eventual S-period 16 would make *every* exact principal two-prime count P_=(b2^(s+1)) even for all odd b and all sufficiently large s, uniformly in b. To see this, for every odd divisor d of b, the difference S_(2d2^s+2)-S_(d2^s+2) is zero modulo 8 for sufficiently large s, and divisible by 4 even without periodicity (no new one-prime orders). Its normalized parity counts all new two-prime orders, whose odd norm parts divide d and whose exact 2-valuation is s+1. Mobius inversion in d, and the vanishing of the nonprincipal exact parity at this valuation, give the assertion. Consequently for b=7^r, removing the fixed p=7 inert sector leaves a complementary parity that must track (7), for every r. This supplies an unbounded family of necessary cancellation identities for the actual norm-order counts.

The result does **not** show that C_s fails to cancel this sign, nor that any complementary sector in (7) fails to cancel. In particular no inference about primality, random signs, normality of angles, or distribution of semiprime-field births is needed or justified. A full answer still needs an independent evaluation/obstruction of these remaining counts (or another route to the eight-window criterion). Equation (2) is a concrete all-conductor convolution formulation for pursuing them.

## 6. Reproducibility and scope

The standard-library Python diagnostic [trace_itinerary60.py](../sims/trace_itinerary60.py) checks the literal new-order sets and all four residue ranks for t=1..8, the exact convolution (2), and the trace congruences, inert-factor parity, and valuation increments on small dyadic and ramified-multiplier examples. All checks passed. These finite checks are not the source of the aperiodicity claim.

[TraceItinerary60.lean](../sims/TraceItinerary60.lean), compiled locally with Lean 4.36.0-rc2, only Std, using --error=warning --error=hasSorry, checks the universal trace congruence, signed residue, and binary xor-period implication. Its three audited theorems use only standard permitted axioms. The number-theoretic norm-order, finite-field rank, factorization, and irrational-angle steps are the analytic proof above; they are not claimed to be fully formalized.

External literature: the Lucas norm-one order divisibility and ramified binomial lifting are classical ingredients; the specific moving-sector parity and exact multiplier cancellation consequences are the contribution here. Scoped novelty and independent verification have not been completed.
