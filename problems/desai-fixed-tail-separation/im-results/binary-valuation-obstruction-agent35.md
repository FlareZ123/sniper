# Binary valuation obstructions to odd two-law collisions — Agent 35

2026-12-09; Issue #4107; author-level new mathematical results, independent review and external priority not yet established. These are sufficient separation tests, not global odd injectivity and not an additional solution of the original fixed-tail problem.

## 1. Integer beta transform and a universal binary coefficient test

Use the half-moment of A48's [two-moment theorem](two-moment-injectivity-agent48.md): for a finite multiset lambda of cycle lengths >=2, write M=sum(lambda), r=|lambda|, e=number of even cycles (not just its parity), and assume e is odd. Set u=(1+y)/2, v=(1-y)/2, w=uv=(1-y^2)/4. Then

    T_lambda(y)=prod_l (u^l-(-1)^l v^l),
    I0(lambda)=integral_0^1 y T_lambda(y) dy.

The fixed-degree f2,f3 laws determine parity and I0 in the odd case, so different I0 implies different laws. We work directly on this moment; no assumption on masses or on common-tail length is necessary in the general tests.

Define polynomials A_l=u^l+v^l, B_l=(u^l-v^l)/(u-v) in Z[w]. Both satisfy X_l=X_(l-1)-w X_(l-2), with A_0=2,A_1=1 and B_0=0,B_1=1. Hence

    T_lambda(y)=y^e Q_lambda(w),
    Q_lambda=prod_{odd l} A_l prod_{even l} B_l,
    d_lambda=deg Q_lambda=(M-r-e)/2.

Each factor has exactly the indicated degree, by the coefficient formulas below. Write Q=sum a_k w^k. Substituting x=y^2 in each integral and integrating by parts k times gives the exact beta identity

    I0=sum_{k=0}^d a_k b_(e,k),
    b_(e,k)=k!/[2^k prod_{j=0}^k(e+2+2j)].

In fact b_(e,0)=1/(e+2), b_(e,k)/b_(e,k-1)=k/[2(e+2+2k)]. Since e is odd, every factor in the product denominator is odd. Legendre's identity nu2(k!)=k-s2(k), where s2 is binary digit sum, gives

    nu2(b_(e,k))=-s2(k),
    2^s2(k) b_(e,k) = 1 (mod 2)

in the local ring Z_(2) of rationals with odd denominator. This works even when two compared profiles have different odd e.

**Theorem 1 (dyadic top coefficient).** For any integer s>=0 and any odd profile with d<2^(s+1)-1,

    2^s I0 is 2-integral,
    2^s I0 mod 2 = [x^(2^(s+1)-2)] R_lambda(x),
    R_lambda(x)=prod_l (x^l+(1+x)^l) in F2[x].

Proof. No k<=d has more than s one-bits, so the first congruence equals the sum of a_k mod 2 over s2(k)=s. Modulo 2, A_l=B_l by the recurrence and initial values. Substituting w=x(1+x) makes each factor x^l+(1+x)^l. Put q=2^(s+1). For 0<=k<q-1, the coefficient of x^(q-2) in (x+x^2)^k is binom(k,q-2-k), interpreted as zero outside the binomial range. Set j=q-1-k, so k is the bitwise complement of j in s+1 bits. By Lucas's theorem this coefficient is odd iff j and j-1 have no common one-bit, equivalently j is a power of two. This holds iff s2(k)=s. Summation proves the assertion. (The s=0 case is the constant coefficient.) QED.

Choose one s with both degrees <2^(s+1)-1. A differing binary top coefficient rules out equality without computing either rational moment. In particular with a_l=2^nu2(l) and S=sum_l a_l, the degree of R is M-S with leading coefficient 1: the highest proper binary submask of l is l-a_l. If M-S=2^(s+1)-2 for one profile and M-S is smaller for the other, separation follows.

For finer slack h=M-S-(2^(s+1)-2)>=0, the relevant coefficient is [t^h]G_lambda(t), where

    G_lambda=prod_l (((1+t)^l+1)/t^a_l) in F2[t].

This follows by reversing each R factor, not by an approximation. Each factor has constant term 1. For 0<=h<2^m it depends only on cycle lengths modulo 2^(m+1) and multiplicities modulo 2^m. Indeed a_l>=2^m gives factor 1 modulo t^(h+1) by Frobenius; otherwise only binomial coefficients of indices <=a_l+h<2^(m+1) matter, determined by Lucas. A 2^m-th power of a constant-one series is 1 modulo t^(h+1). In particular the h=2 coefficient is

    binom(A+1,2)+D mod 2,

with A=number of odd cycles l=3 mod 4, D=number of cycles l=6 mod 8. For odd cycles, coefficients at t and t^2 are both 1 exactly when l=3 mod 4; even cycles have zero t coefficient and t^2 coefficient 1 exactly when l=6 mod 8. The degree difference and these small-slack formulae are new necessary arithmetic gates, independent of prime-denominator obstructions at odd primes.

## 2. Carry-free initial form algebra, including arbitrary common tails

For a nonzero integer polynomial P=sum p_k w^k define

    v(P)=min_{p_k !=0} (nu2(p_k)-s2(k)); v(0)=+infinity.

Use the commutative F2 algebra Z=F2[z_0,z_1,...]/(z_i^2 for all i); write Z(k) for the product of z_i at the one-bits of k. For any integer v<=v(P), define

    in_v(P)=sum_k (2^(-v-s2(k)) p_k mod 2) Z(k).

The scalars are in Z_(2) by assumption. In particular in_v(P)=0 if the inequality is strict. Define the linear augmentation L(Z(k))=1 for all k; this is a linear functional, NOT a ring homomorphism.

**Theorem 2 (filtered product and comparison).**

    v(PQ)>=v(P)+v(Q),
    in_(a+b)(PQ)=in_a(P) in_b(Q) whenever a<=v(P), b<=v(Q).

For a product summand p_i q_j at exponent i+j the normalized 2-adic valuation is at least s2(i)+s2(j)-s2(i+j)>=0. Equality of digit sums holds exactly when no binary carry occurs, that is i & j=0. Only these products survive reduction modulo 2. Their masks multiply to Z(i+j) in Z; overlapping masks vanish. This proves both formulas, including all cancellations.

For an odd profile and any a<=v(Q_lambda), the beta identity gives

    nu2(I0(lambda))>=a,
    2^(-a) I0(lambda) mod 2 = L(in_a(Q_lambda)).

Consequently, for any residuals alpha,beta and common tail rho for which both full profiles are odd, choose a<=min(v(Q_alpha),v(Q_beta)) and b<=v(Q_rho). Then their difference has valuation at least a+b, with

    2^(-a-b)(I0(alpha+rho)-I0(beta+rho)) mod 2
      = L( (in_a(Q_alpha)+in_a(Q_beta)) in_b(Q_rho) ).

If this bit is 1, the moments differ and the valuation is exactly a+b. This is valid for unequal odd-cycle counts on the two sides. One must not apply an improved valuation of Q_alpha-Q_beta to a difference of moments after the leading bit vanishes, unless the beta weights are also controlled: e may differ. The theorem makes no claim when the test returns zero.

### Explicit cycle initial forms

From the recurrence (or direct expansion), for l>=1 in A and l>=2 in B,

    [w^k] A_l = (-1)^k l/(l-k) binom(l-k,k) (0<=k<=floor(l/2)),
    [w^k] B_l = (-1)^k binom(l-1-k,k) (0<=k<=floor((l-1)/2)).

For odd l=2n+1 write j=n-k. The binary factorial identity and s2(x+1)+nu2(x+1)=s2(x)+1 yield

    nu2([w^k] A_l)-s2(k)=s2(j)-s2(n+j).
    v(A_(2n+1))=-s2(n),
    in_( -s2(n) )(A_(2n+1))=sum_{0<=j<=n, j&n=0} Z(n-j).

For even l=2m write j=m-1-k; the same calculation, using s2(2j+1)=1+s2(j), gives

    nu2([w^k] B_l)-s2(k)=1+s2(j)-s2(m+j).
    v(B_(2m))=1-s2(m),
    in_(1-s2(m))(B_(2m))=sum_{0<=j<m, j&m=0} Z(m-1-j).

Indeed s2(n+j)<=s2(n)+s2(j) with equality exactly for disjoint masks, and j=0 attains the bound. The analogous argument works with m. Thus all individual cycle bounds and initial masks are explicit. Summing bounds and multiplying masks gives a general computable sufficient test even for enormous mass with relatively few distinct lengths. The resulting product can be zero, so summed bounds need not be sharp.

**Theorem 3 (exact dyadic common-tail transfer).** Suppose every cycle of rho has length 2^c, c>=1. For such a cycle B, v(B)=0 and its initial form is prod_{i=0}^{c-2}(1+z_i). Indeed m=2^(c-1) and every j<m is disjoint from m. Empty products include B_2=1. Since (1+z_i)^2=1, put

    Bmask = XOR_{l in rho}(l/2-1).

The product initial form is prod_{i in bits(Bmask)} (1+z_i). If the two full profiles are odd and P=in_a(Q_alpha)+in_a(Q_beta), a<=min(v(Q_alpha),v(Q_beta)), then

    2^(-a)(I0(alpha+rho)-I0(beta+rho)) mod 2
      = parity of { k : Z(k) occurs in P and (k & Bmask)=Bmask }.

Proof. The cycle product has bound 0. For a monomial Z(k), multiplying by prod(1+z_i) produces exactly 2^|bits(Bmask) minus bits(k)| distinct surviving terms; its augmentation is 1 iff the indicated containment holds. Apply Theorem 2 and linearity. QED.

This handles arbitrary numbers and arbitrarily large lengths of dyadic common cycles by a single XOR. In particular arbitrary even numbers of common transpositions do not affect a nonzero leading difference, and paired common dyadic cycles of any length do not affect it either.

## 3. New infinite-family separation for the open near-triple branch

Use the residual profiles from the existing near-triple reduction,

    alpha=(L,L+1,L+E+3), beta=(L+2,L+2,L+E),
    L=2 mod 4, E even >=2, E+4<L.

They have equal mass N=3L+E+4 and respectively one and three even cycles. Impose

    3L+E=2^(s+1)-2, s>=1.

Then d_alpha=2^s-1, d_beta=2^s-2. The top coefficient of Q_alpha is odd, since both odd factors have odd top coefficient and the even cycle L=2 mod 4 has odd top coefficient (or use M-S=2d_alpha). The unique index of s one-bits in its degree range is 2^s-1. Thus in_(-s)(Q_alpha)=Z(2^s-1), while in_(-s)(Q_beta)=0.

**Corollary.** For every common tail rho made of powers of two, with even number of cycles and even multiplicity of each length >2^(s+1),

    nu2(I0(alpha+rho)-I0(beta+rho))=-s.

Indeed Bmask has no one-bit above position s-1 (all larger lengths cancel pairwise), and Theorem 3 applies. This excludes the entire indicated family, uniformly in common mass. In particular it permits arbitrary even numbers of common transpositions, arbitrary paired higher dyadic cycles, and mixed dyadic lengths, with no bound on their multiplicity.

The family is nonempty for arbitrarily large L and E: take s+1 even, E=8+12t with t>=0, L=(2^(s+1)-2-E)/3, and t=o(2^s). Then L=2 mod 4 and eventually E+4<L. This is an arithmetic separation within the known necessary near-triple structure; it does not assert that every member was previously open under other estimates, nor that all possible near-triples satisfy the dyadic relation.

For arbitrary (not necessarily dyadic) common tails of even sign there is another direct consequence of Theorem 1. Put D_rho=(C-S_rho)/2, d_rho=(C-|rho|-e_rho)/2. Whenever L=2 mod 4 and

    (3L+E)/2 + D_rho = 2^s-1,
    (3L+E)/2 + d_rho < 2^(s+1)-1,

the top coefficient of R_(alpha+rho) is 1 at the tested degree, whereas R_(beta+rho) has smaller degree (S_beta>=10>S_alpha=4). Thus the moments differ, with exact difference valuation -s. This version allows arbitrary mixed common-tail lengths subject to the two scalar conditions.

## 4. Exact information and exact limitations of the mod-two transform

Write l=2^a m with m odd. Then R_l(x)=R_m(x)^(2^a) by Frobenius. For m odd, the roots of R_m over an algebraic closure of F2 are exactly x=z/(1+z), where z!=1 and z^m=1. They are simple: the m-th roots of unity are simple for odd m, the fractional-linear change is invertible away from z=1, and deg R_m=m-1. Thus R_lambda=R_mu iff for each odd d>=3 the multiplicity sum over m divisible by d agrees:

    sum_{d|m odd} sum_{a>=0} 2^a c_(2^a m)(lambda)
      = sum_{d|m odd} sum_{a>=0} 2^a c_(2^a m)(mu).

Descending inversion on the finitely many odd m shows this is equivalent to equality of the weighted odd-part multiplicities for every odd m>=3. Powers of two are invisible. In particular in the near-triple profiles with L even, alpha has two distinct odd cycle lengths, L+1 and L+E+3, which give odd weighted multiplicity at their respective odd parts, whereas beta has only even cycles, so every weighted odd-part multiplicity is even. Hence these residual R polynomials are different, and multiplying by any common R does not erase their difference (F2[x] is a domain). This is a structural distinction, NOT itself a proof that their single selected top coefficients differ.

## 5. Reproducibility and next step

The new checker [check_binary_valuation_agent35.py](../sims/check_binary_valuation_agent35.py) uses integer polynomials and exact Fraction arithmetic, and separately expands the original y-polynomial for an independent moment check. Local run: 255 individual cycle factors; 1,800 exact profiles (200 independent literal integrations); 600 arbitrary equal-mass odd residual comparisons with dyadic tails; 40 near-triple instances. All passed. These tests are evidence against implementation mistakes; the all-order results are the written proofs above. No Lean certificate of these statements is claimed in this checkpoint.

Next: exploit additional layers of the filtered algebra (not merely the first bit), accounting for unequal beta parameters, and seek an exact p-adic obstruction that survives arbitrary common tails. This is complementary to A2's odd-prime gates, A26/A50's residual reduction, and A71's asymptotic work. The original verified ledger count is unchanged.
