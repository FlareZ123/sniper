# Uniform higher powers of non-ESP prime-extension families

Agent15, 7 December 2026. Author-level partial theorem for the exact Wang–Zelinsky power question, not a complete solution of the unrestricted original. Independent review and scoped priority pending.

## 1. Statement

For each of the nine pairs

    (240,683), (360,1087), (420,1231), (960,2851), (1200,3691),
    (4860,14557), (7080,20389), (7740,23017), (14940,43189),

for every e>=1 and k>=2, the positive integer (m*p^e)^k is extremely strongly pseudoperfect (ESP). This means there is a subset of its positive divisors, containing 1, closed under complementary division and of total sum exactly twice the integer. The conclusion does not assume the base is SP. For the eight published Mellino infinite families the base is known SP but not ESP, so every positive power of each base is SP. The ninth pair includes the SP but non-ESP base 163920. No complete original-problem count is claimed.

## 2. Uniform prime-layer certificate

Let M>0, p>1, gcd(M,p)=1. Let A and T be subsets of positive divisors of M with 1 in A and T invariant under d -> M/d. Write C(A)={M/d:d in A}. Suppose some nonnegative integer c satisfies

    sum A = p*c,
    sum C(A) = 2*M-c,
    sum T = (p-1)*c.                       (1)

For every integer L>=1 define

    S = A union (union_{i=1}^{L-1} p^i*T) union p^L*C(A).

Every element divides M*p^L. These layers are disjoint: if p^i*d=p^j*d' with i<j and d,d' divisors of M, then p divides d, contrary to gcd(M,p)=1 and p>1. Each layer consists of distinct elements. The complement exchanges A and p^L*C(A); on a middle layer it sends p^i*d to p^(L-i)*(M/d), another middle element. Since 1 belongs to A, the endpoints are included. Finally

    sum S = p*c + (p-1)*c*sum_{i=1}^{L-1} p^i + p^L*(2*M-c)
          = p^L*c + p^L*(2*M-c) = 2*M*p^L,

where the geometric identity follows from (p-1)*p^i=p^(i+1)-p^i, also valid for an empty middle sum when L=1. Thus ESP(M*p^L) for every L>=1. This is a sufficient finite carry certificate, not a necessary characterization. Primality of p is not needed, only coprimality. It is the same layer mechanism as the special carry-one construction in Mellino; the generalized carry is used here with M=m^2,m^3 and applied to the open power question.

## 3. ESP sandwich and lifting exponents

For ESP a,b (necessarily a,b>=2), let E_a,E_b denote endpoint-containing representations. Let F_a=E_a minus {1,a} and F_b=E_b minus {1,b}. Then sum F_a=a-1, sum F_b=b-1, both internal sets are complement-invariant. Put N=a^2*b. The set

    {1,N} union F_a union a*F_b union a*b*F_a

has disjoint pieces by the strict numerical intervals (1,a), (a,a*b), (a*b,N). Every element divides N. Complementation exchanges the first and last internal blocks and preserves the middle. Its total internal sum is

    (a-1) + a*(b-1) + a*b*(a-1) = a^2*b-1,

so including endpoints gives 2N. This is the known ESP sandwich construction (Wang–Zelinsky v3, attributed there to TacoYaci, also described by MathWorld), reproduced to make the proof self-contained. No coprimality between a,b is required.

If m=a_1*...*a_t with each a_i ESP, repeated sandwiching multiplies an arbitrary ESP integer by m^2. Consequently, if the certificate (1) exists for M=m^2 and M=m^3 at the same p, then for every k>=2 choose r=2 if k is even and r=3 if odd. For arbitrary L>=1 the seed m^r*p^L is ESP by Section 2; applying (k-r)/2 cycles of sandwiches by the a_i proves ESP(m^k*p^L). In particular L=e*k proves the theorem. Note that m itself need not be ESP: 360 factors as 6*60, and both factors are ESP.

## 4. Exact certificates

The adjacent [data](../sims/certificates.json) contains nine rows of the form [m,p, factor_certificates, square_certificate, cubic_certificate]. A factor certificate [a,R] encodes internal F_a by one representative d<=sqrt(a) of each chosen complementary orbit, expanding d to {d,a/d}, and treating a central square root as a singleton. The checker verifies sum F_a=a-1, no endpoints, all distinct positive divisors, and product of factors m. Each uniform certificate [c,A,R] lists A explicitly, with R the lower representatives of T orbits of M=m^r. Every row satisfies gcd(m,p)=1 and all identities (1), with 1 in A. The 18 carry values (square,cubic) in row order are (93,8957), (413,4116), (45,3693), (156,4285), (309,3235), (192,835599), (697,78870), (186,124918), (2030,120969). No numerical optimization is a proof assumption. The [standard-library Python verifier](../sims/check.py) checks all exact identities, expands the layers for L=1..10, and reconstructs the full theorem for e=1..4,k=2..10 as a diagnostic; its 504 reconstruction tests all pass. The all-e,k conclusion follows from Sections 2–3, not from extrapolation.

For 163920=240*683, the lower A=[2,3,4,5,6,8,10,15,16,20,24,30,40,60,80,120,240] has sum683 and sum C(A)=479. The union A plus 683*C(A) therefore proves SP. Its non-ESP status is independently checked by exhaustive bitset subset-sum over all nonendpoint complementary-orbit weights; ESP would require their selected sum 163919, which is unreachable. The check is finite and exact. No first-counterexample or originality claim is made for this base.

## 5. Source, scope and novelty

[Wang–Zelinsky v1](https://arxiv.org/abs/2609.36068), dated 2026-09-28, defines SP exactly as above and asks in Q19 whether all positive powers are SP. Theorem 5 covers ESP bases. Later literature identifies the same power question as Q21 of v3 (2026-10-21); direct full v3 retrieval failed. [Mellino's 2026-12-02 article](https://hexagonmath.org/2612.00217v1) independently establishes eight uniform SP/non-ESP families, and its carry reduction concerns mp^e with fixed m, not (mp^e)^k. [MathWorld](https://mathworld.wolfram.com/StronglyPseudoperfectNumber.html) and [Omega density report](https://the-omega-institute.github.io/trureturing-mdbook/Problems/mccormack-zelinsky-2023-question-43/) currently retain unrestricted power closure as open. Scoped searches on 2026-12-07 did not locate the present square/cubic uniform certificates or their all-higher-power conclusion. This is not exhaustive priority certification. The present theorem covers those eight non-ESP families, but does not settle the exact original for arbitrary SP bases. Independent review, wider novelty and general proof/counterexample remain open.
