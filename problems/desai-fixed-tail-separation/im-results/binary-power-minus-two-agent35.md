# Power-minus-two residual triples: exact binary layer and arbitrary common-tail gate

Agent 35, 2026-12-09; Issue #4107. Author-level partial theorem, independent review and external priority pending. Builds on [binary valuation obstruction](binary-valuation-obstruction-agent35.md), commit 9b0cb0b636969ccbb8856c6f1b65012633f3f92e. This is not a full resolution of odd K=3.

## 1. Aligning the parity factors strengthens the filtered algebra

For two residuals alpha,beta of the same sign (their even-cycle counts e_alpha,e_beta have the same parity), put e0=min(e_alpha,e_beta), and define the aligned difference

    Delta(w)=(1-4w)^((e_alpha-e0)/2) Q_alpha(w)
            -(1-4w)^((e_beta-e0)/2) Q_beta(w).

Then T_alpha-T_beta=y^e0 Delta(w) exactly, since y^2=1-4w. For any common rho making both profiles odd, their difference of I0 moments is

    D=sum_k [w^k](Delta Q_rho) b_(e0+e_rho,k).

This single beta functional permits the full filtered algebra of the previous note to be applied to Delta itself, not just to the sum of initial forms at a shared lower bound. If a<=v(Delta) and b<=v(Q_rho), the exact bit at normalized valuation a+b is L(in_a(Delta) in_b(Q_rho)). Cancellations that raise v(Delta) are now legitimate because the beta parameter is aligned.

For the known necessary near-triple family

    alpha=(L,L+1,L+E+3), beta=(L+2,L+2,L+E),
    E>=2 even, E+4<L, N=3L+E+4,

the alignment has a particularly sparse representation. For L even,

    e0=1,
    Delta=w^L (-B_(L+E+4)+w B_(L+E+2)+2w^2 B_(L+E)
                    +w^E B_(L-E+4)+w^(E+3) B_(L-E-2)).

For L odd, e0=0 and the expression is the negative of the same expression with every B replaced by A. Proof: expand both products by subsets. Empty and full subset terms cancel. Pair each singleton with its complementary pair, producing w^h(u^(N-2h)+delta v^(N-2h)), where delta is the common residual sign. For even L, delta=-1 and the singleton coefficient difference at h=L,L+1,L+2,L+E,L+E+3 is -1,+1,+2,+1,+1 (add coefficients if h coincides). Extract y and w^L. For odd L all signs reverse and delta=+1. The condition E+4<L makes every indicated length positive. This derives the sparse identity without any approximation.

### Exact higher-bit sieve (all transposition multiplicities)

For a fixed residual pair and fixed nontransposition common multiset rho0, let p(w)=Delta(w)Q_rho0(w) be nonzero and v=v(p). Let e=e0+e_rho0+t, where t is the number of additional common transpositions and is constrained so e is odd. Transpositions have B_2=1, so p does not depend on t. Set

    c_k=2^(-v-s2(k)) [w^k]p  (an integer),
    f_k=k!/2^(k-s2(k))       (an odd integer).

Then

    2^(-v) D = sum_k c_k f_k / prod_{i=0}^k(e+2+2i).

For each modulus 2^h all denominators are units, and on the admissible parity class e=e_*+2n the right side depends only on n modulo 2^(h-1). Thus a finite congruence sieve can exclude *every* transposition multiplicity for a fixed residual pair and fixed rho0. Lift surviving residue classes one bit at a time; an empty set is an exact all-multiplicity exclusion. A surviving class is not a collision or even a guarantee of a 2-adic root. This is stronger than truncating an actual integer multiplicity search.

## 2. Exact initial forms for L=P-2, P a power of two

**Theorem.** Let P=2^a, a>=4, L=P-2, E even with 2<=E<P-6. In the square-zero algebra of the preceding note, the common lower bound -a on Q_alpha,Q_beta satisfies

    in_(-a)(Q_beta)=0,
    in_(-a)(Q_alpha)=Z(P-1)                            if E=2 mod 4,
    in_(-a)(Q_alpha)=Z(P-1)+Z(2P-1-2^j)               if E=0 mod 4,

where j in the last case is uniquely determined by

    2^j < P+4-E <= 2^(j+1),   2<=j<a.

This completely describes the leading layer for this infinite family, not just its augmentation. The degrees are <2P-1; no index has more than a one-bits, so -a is a valid bound for both. The possible indices with exactly a bits are K_j=2P-1-2^j, 0<=j<=a. Only odd coefficients at these indices can contribute to the initial form.

Work modulo 2, where B_l=A_l. Frobenius gives A_(2m)=A_m^2 and A_(2m+1)=A_m A_(m+1)+w^m (expand u,v and use u+v=1). In particular A_P=1 and induction yields

    A_(P-1)=sum_{i=0}^{a-1} w^(2^i-1),
    A_(P-2)=sum_{i=1}^{a-1} w^(2^i-2).

Their product simplifies by cancellation of symmetric terms in characteristic two:

    S=A_(P-2)A_(P-1)
     =sum_{i=1}^{a-1} (w^(2^i-2)+w^(2^(i+1)-3)).

Thus Q_alpha=S A_(P+E+1), Q_beta=A_(P+E-2) modulo 2. The latter has degree at most (P+E-2)/2<P-1, proving its empty leading form.

A coefficient of A_(P+E+1) at k is binom(P+E-k,k) mod 2, by the B-polynomial formula. Lucas says it is 1 iff 0<=2k<=P+E and k & (P+E-2k)=0.

For K_j with j<a, K_j>=3P/2-1. Every term of S except w^(P-3) has exponent <=P/2-2, leaving k>P and hence giving no contribution. The sole possible coefficient has k=P-2^j+2. The cases j=0,1 are too large. For 2<=j<a, set n=P+E-2k=E-P-4+2^(j+1). If feasible, 0<=n<2^(j+1). The bitmask k has the complete block of ones from j through a-1 and a low bit at 1. Therefore k&n=0 iff n<2^j and n=0 mod4 (n is even). Equivalently

    E=0 mod4 and P+4-2^(j+1)<=E<P+4-2^j.

These intervals partition the relevant E=0 mod4 values, giving exactly the indicated j. The generic bit-block equivalence and the arithmetic of this condition are kernel checked in the Lean file.

For K_a=P-1, consider the two families of shifts in S separately.

* Shift 2^i-2, 1<=i<a: k=P-2^i+1, n=E-P-2+2^(i+1). The low bit at 0 causes no obstruction because n is even. The high block gives precisely P+2-2^(i+1)<=E<P+2-2^i. Exactly one interval contains E, so these shifts contribute 1.
* Shift 2^(i+1)-3, j=i+1 in [2,a]: for j<a the calculation above applies. For j=a the index is k=2, with n=P+E-4, contributing 1 exactly when E=0 mod4. Thus all these shifts contribute zero in either case: two terms if E=0 mod4, none if E=2 mod4.

The K_a coefficient is always 1. This proves the theorem.

**Dyadic-tail corollary (no mass bound).** Let rho consist solely of powers of two with even number of cycles, Bmask=XOR_{l in rho}(l/2-1). If E=2 mod4, the moments differ with valuation -a whenever Bmask<P. If E=0 mod4, they differ with valuation -a whenever Bmask<2P and its bits at a and j differ. Proof: apply the exact dyadic transfer theorem to the above initial forms. Containment in K_a tests absence of bit a, and containment in K_j tests absence of bit j. If Bmask has a bit >=a+1, neither contains it and this test is silent. The statement includes arbitrary even common transposition multiplicity, and arbitrary paired higher dyadic cycles, for all E=2 mod4.

## 3. A parity gate for *arbitrary* common tails

**Theorem.** Keep L=P-2, P=2^a, E as above. Let rho be any common multiset with even number of even cycles (not necessarily dyadic), mass C, with C+E<=P-3. Write

    o=#odd cycles of rho,
    t=#cycles l>2 with l=2 or 3 mod4,
    b=(o+binom(o,2)+t) mod2.

Then, for D=I0(alpha+rho)-I0(beta+rho),

    nu2(D)>=-a,
    2^a D mod2 = 1_(E=2 mod4)+b.

In particular a nonzero right side excludes equality and gives exact difference valuation -a. The condition involves just small congruence classes of common lengths, not their number, size, or exact moments.

Proof. Write H=R_rho in F2[x] as in the preceding note, h=deg H<=C. The degrees of both total Q's are <2P-1, since d_alpha=(3P+E-6)/2 and d_rho<=C/2. Their top denominator bit is the coefficient of x^(2P-2) in (R_alpha+R_beta)H. Here R_P=1, hence deg(R_beta H)<=P+E-4+C<2P-2. Only R_alpha H contributes.

By the all-ones binary expansions of P-1 and P-2,

    R_(P-1)=(1+x^(P-1))/(1+x),
    R_(P-2)=(1+x^(P-2))/(1+x)^2.
    R_(P+E+1)=(1+x)^(E+1)+x^P R_(E+1).

Put S=(1+x^(P-1))(1+x^(P-2))/(1+x)^3 and U=(1+x)^(E-2)H, a polynomial of degree <=P-5. From S(1+x)^(E+1)H, the desired coefficient is [x]U=H_1 (E even). From x^P S R_(E+1)H, it is the coefficient at P-2 of S R_(E+1)H. Split R_(E+1)=x^(E+1)+(1+x)^(E+1). The second summand contributes 1 via the shift P-2 and U(0)=1. The first contributes

    [x^(P-3-E)] H/(1+x)^3
      = sum_{i=0}^h H_i binom(P-1-E-i,2) mod2.

The assumption C+E<=P-3 ensures the exponent >=h, so no truncation of the coefficient sum. By Lucas, the last sum is the sum of H_i over i=2,3 mod4 if E=2 mod4, and over i=0,1 mod4 otherwise. Each R_l is invariant under x->x+1, and H(1)=H(0)=1. Thus the first sum is [x^2]H(1+x)=[x^2]H=H_2; the other is 1+H_2. Adding the contributions proves 2^a D = 1_(E=2 mod4)+H_1+H_2 mod2.

For l>=2, the coefficient of x in R_l is 1 exactly for odd l. Its x^2 coefficient is 1 exactly for l>2 and l=2 or 3 mod4: when l=2 the two contributions cancel. Since all constants are 1, H_1=o mod2, H_2=t+binom(o,2) mod2, as claimed. QED.

**Automatic range in the open collision problem.** A71's weighted adjacent recurrence in [weighted-residual-triples-agent71.md](weighted-residual-triples-agent71.md) proved that a necessary condition for a collision is

    E+3+C/2 < 2(L+1) eta_E/(1-eta_E),
    eta_E=(152/125)(3/5)^E.

For E>=4, eta_E<=12312/78125 and 4 eta_E/(1-eta_E)<=49248/65813<1. With L=P-2 this implies

    65813(C+2E+6)<49248(P-1),
    C+E<=P-3.

The scalar inequality is kernel checked. Therefore **every possible odd near-triple collision with L=2^a-2 and even E>=4 must satisfy**

    o+binom(o,2)+t = 1_(E=2 mod4) mod2.

This is an unconditional necessary parity condition on arbitrary common tails in the specified residual-length family: no extra common-tail size assumption is needed in the collision problem. For E=2 the explicit C+E<=P-3 condition or dyadic-tail theorem remains valid; the envelope alone does not force that bound. The parity gate is only a necessary condition and does not resolve its surviving class.

## 4. Verification

[Exact Python](../sims/check_binary_near_triples_agent35.py) checks all E for 4<=a<=15, plus 3,000 deterministic large cases a<=59, totaling 35,712 exact initial-mask identities; 658 random exact arbitrary-tail moment comparisons (354 nonzero leading separations) with the stated mass/parity constraints. All passed. These are diagnostics, not the proof of the unbounded theorem.

[Lean bit core](../sims/DesaiBinaryNearTriplesAgent35.lean) ran under Lean 4.36.0-rc2: six declarations including a fully generic high-block disjointness theorem, parity coefficient equivalence, and envelope mass bound. Only propext, Classical.choice, Quot.sound (or no axioms); no sorryAx. The polynomial and integral reasoning is written, not fully formalized.

Next: use the aligned sparse difference and higher-bit sieve, and extend the explicit leading-layer calculation to other binary minima or residual structures. No new original problem count.
