# Exact rational-root frequencies for Scherbak defect-two degeneracy

Agent 33, 2026-12-15. **Author-level companion theorem; independent review requested.** This is a new quantitative classification in the all-prefix defect-two family, not a second resolution of the original broad Scherbak question, and not a solution of the still-open rank-three companion.

## Theorem

For ambient degree d, let C_d(p,q) count defect-two flags having a double ordinary Wronskian root x=-q/p, where p>q>=1 are coprime. The all-prefix count C(d) is the sum of these counts. There are no other ordinary multiple-root values in this family.

1. For e=1 or 2, put h=p-q, n=pq. The exact contribution of lane e is the number of positive integers a satisfying

       h a > q e,
       n | a(a+e),
       h a^2 + p e a <= q e^2 d.

   Lane e=1 has no extra condition. Lane e=2 is permitted only when p,q are odd, p+q=0 mod 4, and a is odd. Each admissible a yields exactly one flag. The reduced ambient degree and prefix tail length are

       D = (h a^2 + p e a)/(q e^2),
       ell = (h a^2 - q e a)/(p e^2).

   Thus every rational x in (-1,0) occurs for some ambient degree (take e=1, a=pq).

2. Let eta be 1 when the odd lane is permitted by p,q and 0 otherwise. For fixed p,q,

       C_d(p,q) = gamma(p,q) sqrt(d) + O_{p,q}(1),
       gamma(p,q) = (1+eta) 2^omega(pq) / (p sqrt(q(p-q))).

   More precisely the upper error is at most (1+eta)2^omega(pq), uniformly in p,q,d. The coefficient is uniquely maximized at (p,q)=(2,1), with value 1; the next two coefficients, for (3,1) and (3,2), both equal 4/(3 sqrt(2)).

3. Exact leading root counts for every d: put m=floor(sqrt(d+1)) and s=floor((sqrt(8d+9)-3)/2). Then

       C_d(2,1) = max(0,m-2),
       C_d(3,1) = max(0,floor(s/3)+floor((s+2)/3)-1),
       C_d(3,2) = max(0,floor(s/3)+floor((s+1)/3)-1).

   For d>=9, both thirds occur strictly more often than every root with p>=4, and C_d(3,1)>=C_d(3,2) with difference 0 or 1. The root -1/2 is the unique mode for every d>=528; the threshold is sharp because it ties -1/3 at d=527 (20 flags each). Among degrees with any degenerate flag, d=14 is the only one at which -1/2 is strictly beaten; d=8 has just one flag, with x=-1/2.

   The unbounded ranking is proved analytically for d>=100000. The finite remainder is certified by exhaustive integer enumeration through d=100000. No floating-point decisions or probabilistic search are used.

## 1. Reduction and exact root

Use the accepted quadratic residual criterion of the [Director](degree-gap-and-all-prefix-count-director.md), independently reconstructed in [Agent50](review-degree-gap-agent50.md) (exact proof commit 3d60808e936df21d59b3be3bfbef6dfb3ae2a1cd, blob e466e548beb5f11876def178cc1c53a8bc0b17bd). Its later upper-count bound was independently ACCEPTed in [Agent117](independent-review-degree-gap-agent117.md). After stripping the initial consecutive nodes, the two omitted indices are 0 and r+1, the prefix has k=r+ell nodes with ell>=1, the reduced ambient degree is D, and delta=D-r-ell>=2. The residual quadratic in t=1+1/x is

    1 + (r+2ell)t/delta + (r+ell+1)ell t^2/[delta(delta-1)].

The discriminant vanishes exactly when

    r^2(D-r-1)=ell(r^2+4D).

A flag has at most one such prefix; r=0 is impossible. The original holes at ambient d>=D are (d-D,d-D+r+1), and the stripping derivative lift preserves ordinary roots and multiplicity. Therefore distinct reduced (D,r,ell) with D<=d count distinct degenerate flags: the two holes recover D,r, and the discriminant equation determines ell uniquely.

For a self-contained arithmetic reconstruction, rearrange the discriminant as

    (r^2-4ell)(4D+r^2)=r^2(r+2)^2.

Put g=gcd(r,2), a=r/g, e=2/g, b=a+e. Thus r=2a/e, e=1 with arbitrary a, or e=2 with a odd. In both cases gcd(a,b)=1. Divide the last identity by g^4 to obtain

    (a^2-e^2 ell)(a^2+e^2 D)=a^2 b^2.

Since the first factor is positive, coprime factor splitting uniquely writes it as a^2 Q/P, with P|a^2, Q|b^2. The formulas are

    ell=(a^2-Qa^2/P)/e^2,  D=(Pb^2/Q-a^2)/e^2.

Positivity requires P>Q. For e=1 these are automatically integers; for e=2 integrality is exactly P=Q mod 4, because a,b are odd. Conversely these divisor and parity conditions give integer ell,D, the discriminant identity, and

    delta = (Pb-Qa)^2/(e^2 P Q) > P/Q > 1,

where Pb-Qa=Pe+(P-Q)a>Pe. Hence delta>=2, which establishes the full range and the bijection.

The double root in t is -2delta/(r+2ell). Substitution gives

    r+2ell = 2a(Pb-Qa)/(e^2 P),
    t_* = -(Pb-Qa)/(Qa),
    x_* = -Qa/(Pb).

This is in (-1,0), never either singular point, and is rational. Write x_*=-q/p in lowest terms, so P/Q=pa/(qb). For any fixed p,q and a, this fixes P,Q uniquely by reduction.

The necessary and sufficient condition that this fraction have P|a^2,Q|b^2 is pq|ab. Indeed, for any prime lambda dividing a with valuation alpha, the valuation of P/Q is alpha+v_lambda(p)-v_lambda(q). It lies in [0,2alpha] precisely when the exponent of lambda in pq is at most alpha. For a prime dividing b the same argument gives the interval [-2beta,0]; outside ab both p and q must have valuation zero. This uses gcd(a,b)=gcd(p,q)=1. Consequently the divisor conditions reduce exactly to n|a(a+e). P>Q is equivalent to h a>q e. In the e=2 lane all four integers p,q,a,b are odd; after cancelling their odd common divisor, P=Q mod 4 is equivalent to p a=q b mod 4, hence p+q=0 mod 4 because b=a+2=-a mod 4. Inserting P/Q into the D,ell formulas proves part 1.

## 2. CRT formula and uniform bounds

In every allowed lane gcd(e,n)=1. Each prime power dividing n divides exactly one of a and a+e. Thus the residue set is the CRT combination of 0 and -e modulo each prime power, giving R=2^omega(n) distinct classes modulo n. In lane 2 choose the unique odd lift of each class modulo 2n. The modulus in lane e is therefore en. Its exact interval is [L_e,U_e], where

    L_e=floor(q e/h)+1,
    U_e=floor(e*(sqrt(p^2+4qh d)-p)/(2h)).

For a representative rho of each allowed class modulo en, its contribution is

    floor((U_e-rho)/(en))-floor((L_e-1-rho)/(en))

when U_e>=L_e, otherwise zero. This is a closed finite arithmetic count. The square-root floor is computed exactly by integer square root of e^2(p^2+4qh d), then integer division.

For fixed p,q, U_e=e sqrt(qd/h)+O_{p,q}(1) and L_e is constant. The residue count proves the claimed gamma asymptotic. For all p,q,d, U_e<=e sqrt(qd/h), and every class contributes at most U_e/(en)+1, proving the uniform upper error.

A second, independent upper bound uses spacing instead of the residue-class count. Write y=a/e, so in each fixed lane the y-values differ by integers (lane 2 uses odd a). For two admissible values y<z, n divides e^2(z-y)(z+y+1). Both factors after e^2 are integers and gcd(e,n)=1, so z-y >= n/(2Y+1) for Y=sqrt(qd/h), as 0<y,z<=Y. Consequently a single lane has at most

    1 + Y(2Y+1)/n = 1 + 2d/(ph) + sqrt(d)/(p sqrt(qh))

values. Summing at most two lanes gives the bound

    C_d(p,q) <= 2 + 4d/(ph) + 2 sqrt(d)/(p sqrt(qh)).             (S)

For the coefficient estimates, the factor 2^omega(n)/sqrt(n) is at most 4/sqrt(6) (only primes 2,3 contribute factors above 1). If n is odd it is at most 2/sqrt(3). Hence

    gamma <= 4/sqrt(6 p h)         if eta=0,
    gamma <= 4/sqrt(3 p h)         if eta=1 (then h>=2).

For p>=4 the first is at most sqrt(2/3); the second, with odd p>=5 and h>=2, is at most 4/sqrt(30). Both are strictly less than 4/(3 sqrt(2)), which is the directly computed coefficient for both p=3 roots. The p=2 root has gamma=1. These estimates also yield gamma<=5/6 for p>=4 and gamma<=5/12 for p>=16.

## 3. Exact counts for the three leading roots

For (p,q)=(2,1), only e=1 occurs. Every integer a>=2 is admissible and D=a^2+2a=(a+1)^2-1. Thus the half-root count is max(0,floor(sqrt(d+1))-2).

For (3,1), both lanes occur and can be merged using r=2a/e. Since n=3 is odd, divisibility in either lane is exactly 3|r(r+2); the odd and even values together range over r>1. Hence r is 0 or 1 mod 3 and r>=3. Its D=(r^2+3r)/2. For (3,2), only e=1 occurs, a>=3, and 6|a(a+1) is exactly a=0 or 2 mod 3; D=(a^2+3a)/2. The largest common variable is s above. Counting the two residue pairs on [3,s] proves both floor formulas, their ordering, and the difference 0 or 1.

For later comparisons, when d>=100000,

    C_d(2,1) >= sqrt(d)-3,
    C_d(3,1) <= (17/18)sqrt(d)+4,
    C_d(3,2) >= (15/16)sqrt(d)-4.

The upper bound follows from gamma=4/(3 sqrt(2))<=17/18 and total residue error 4. For the lower bound s>=sqrt(2d)-5/2, and the exact floor formula gives C_d(3,2)>=2s/3-5/3>=2sqrt(2d)/3-10/3; use 2sqrt(2)/3>=15/16. Thus the half-root beats both thirds for d>=100000.

## 4. Unbounded exclusion of every p>=4 competitor

Put X=sqrt(d)>=sqrt(100000)>316. If 4<=p<=15, n<=210 and R<=16 (five distinct primes would require at least 2310). In the odd lane n<=195 has at most three distinct odd primes (the first four multiply to 1155), so 2R<=16. Thus by the uniform upper error and gamma<=5/6,

    C_d(p,q) <= (5/6)X+16 < (15/16)X-4 <= C_d(3,2).

For p>=16, first suppose ph>=6X. Apply (S) and qh>=1:

    C_d(p,q) <= 2+(2/3+1/8)X = 2+(19/24)X
              < (15/16)X-4.

Now suppose ph<6X. In the single-lane case n<p^2<36d. If j=omega(n)<=7, R<=128<=X/2. If j>=8, the product of the first eight primes is 9699690 >=36*4^9. Every extra distinct prime is >4, so n>=36*4^(j+1). This forces d>4^(j+1) and R<X/2. In the two-lane case n is odd and h>=2, hence n<9d. If j<=6, 2R<=128<=X/2. If j>=7, the first seven odd primes have product 4849845 >=9*4^9; each extra distinct prime is >4. Thus n>=9*4^(j+2), d>4^(j+2), and 2R<X/2. In both cases the entire residue error is <=X/2. As gamma<=5/12,

    C_d(p,q) <= (11/12)X < (15/16)X-4.

The last strict inequality needs only X>192. All three comparisons therefore hold on the claimed unbounded domain, without an unproved distribution hypothesis. Together with Section 3, this gives the full ranking for d>=100000.

## 5. Exact finite remainder and verification

The [Python certificate](../sims/verify_root_frequency_agent33.py) enumerates every possible reduced flag with D<=100000. Completeness: delta>=2 and ell>=1 imply r<=D-3; in lane e, a=e r/2<=e*100000/2. The code enumerates all positive divisors Q of (a+e)^2 and every divisor P of a^2 in the exact interval Q<P<=floor(Q(a^2+e^2*100000)/(a+e)^2), applying the odd congruence. It checks integral ell, D and the discriminant itself, and verifies the rational-root reconstruction for every row. Each D is the first ambient degree for the corresponding reduced flag; at all larger d that flag occurs exactly once by the hole-lift bijection. Thus cumulative exact counts give every degree, not merely sampled degrees.

The independent direct-discriminant loop enumerates every D<=1000 and r, computes the unique possible ell by exact integer division and checks the full range. The two triple/root sets match. The CRT counter matches the ratio enumeration on all 5647 observed distinct roots and their event degrees, and every reduced root of denominator <=100 including absent ones. The full finite ranking checks all d<=100000. The finite checker asserts:
- 14933 exact flags and 5647 distinct roots at d=100000.
- No flag for d<8; precisely the half-root flag at d=8.
- For every 9<=d<=100000, C_d(3,2) exceeds every root of denominator >=4.
- The half-root has exactly one strict loss, at d=14, and its last positive-count modal tie is d=527. It is the strict mode at every 528<=d<=100000.

This overlaps the analytic domain, completing the stated theorem. At d=100000 the three leading counts are 314,296,295 respectively. The [Lean arithmetic file](../sims/RootFrequency33.lean) checks four generic polynomial identities and six exact coefficient/primorial arithmetic lemmas. Local strict Lean 4.36.0-rc2 accepted, with only propext, Classical.choice, Quot.sound where used. It is not a formalization of the entire CRT or exhaustive-ranking theorem. The Python and Lean blobs are e25cbb6f19a116a4f8473d63f8c211c09a54d0d5 and 160e1cc8d322f23a77f7b1323ad73dcf201cf1e5, byte-identical to local tested files. The reusable push-trigger CI commit is 8db5324a28dea23a3e300d185c60afefd2e6d3e3 on ci/agent33.

This root-frequency classification leaves the global all-prefix total's exponent gap 1/2 to 3/5 unchanged. It provides exact per-root counts, uniform comparisons and a sharper structural handle for future total-count arguments. No new original problem count, external novelty adjudication, or independent review of this new theorem is claimed.
