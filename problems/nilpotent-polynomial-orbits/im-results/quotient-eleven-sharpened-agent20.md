# Sharpened universal quotient-eleven exclusion and exact signed-base census

A20, 2026-12-09; follow-up to [universal large-base exclusion](quotient-eleven-universal-large-agent20.md). New author-level companion; independent review pending.

**Theorem.** For integers a,k,c, k!=0, |a|>=2, B=1+a(a-1)k, consider

    a^11=1+(a-1)B+(k-1)B(B-1)+cB(B-1)(B-a).

There are no solutions at |a|>=3^63, regardless of c (and none at |a|>=3^26 if c=0). Among 2<=|a|<=100000 there is precisely one solution, (a,k,c)=(2,-1,-342). Thus a universal all-base exclusion would be false. The remaining possible range for an additional solution is 100001<=|a|<3^63, or <3^26 in the quadratic branch.

## Sharpened height certificates

Use the notation, necessary divisibilities, magnitude bounds, three ideal families, and exact resultant criterion of the preceding universal proof. The earlier uniform bound |H(a,k)|<=L x^W discards the smaller degree of every monomial below W. Instead for a short certificate H, put delta_ij=T-i-gamma*j for each nonzero coefficient H_ij; require all delta_ij>0. With x=|a|, y=|k|, low*x^beta<=y<=up*x^gamma, and the same lower bound x^T/C for the lcm of divisors, we obtain the sharper ratio bound

    C |H(a,k)| / x^T
      <= sum_{i,j} C |H_ij| up^j / x^delta_ij
      <= sum_{i,j} C |H_ij| up^j / floor(X^delta_ij)

for all x>=X. The final denominators are positive for X>=1. If this rational sum is strictly less than 1, divisibility forces H(a,k)=0 for all x>=X. For X=3^S and delta=p/q>0, the floor is computed by exact integer q-th root of 3^(Sp). No approximate real arithmetic is needed.

We use two rows per interval with certified integral ideal expansions, nonzero resultant after removing the nonvanishing factors, and the same exact leading-coefficient dominance test at the new X. The independent fixed-degree Sylvester determinant replay checks each resultant by polynomial interpolation as before. Split original intervals i=3 and 11 into four equal subintervals; i=6,7,8,9 into two; leave all others unchanged. Only the original first lower endpoint retains low=.9, and only the original last upper endpoint retains up=1.1; the isolated c=0 interval retains both. The union is exactly the required magnitude range. All 25 resulting intervals pass with the following individual sufficient exponents S (in increasing subinterval order).

| Original interval | Exponents S |
|---:|---|
|0|40|
|1|46|
|2|51|
|3|47,49,54,61|
|4|52|
|5|59|
|6|55,59|
|7|62,57|
|8|63,61|
|9|58,58|
|10|62|
|11|57,59,60,63|
|12|58|
|13|62|
|14 (c=0)|26|

The maximum is 63 (previous universal cutoff 94). This also supersedes the earlier special-multiple-of-three threshold 72. The quadratic branch's bound is 26. The [exact checker](../sims/sharpen11_20.py), blob 4df67f46a37f818d8253af0eb962d8cb88961405, uses the earlier row generator and independent integer identities/resultant verifier; all 25 certificates were checked locally with the verify flag, using disjoint batches and, for interval 11, two subinterval batches because of the command timeout. Reproduce in sims with python sharpen11_20.py START END, e.g. 0 5, 5 7, then each remaining index separately. The program regenerates and checks the pairs, not just searches for them. The program's binary search for a sufficient threshold is not a trusted step: the final rational sum and determinant comparisons are rechecked directly. The new certificates are exact computational proofs with the analytic bounds above, not new Lean declarations.

## Exact small signed-base census

For 3<=|a|<=100000 and c!=0, the earlier analytic bounds give

    y^2+y+10>=|a-1|,
    y^3<=|R_10(a)|/[(x-1)(x|a-1|^2-3|a-1|-1)].

The denominator is positive at x>=3. For each q=|a-1|, enumerate the complete residue set of k^2-k-10=0 mod q. Factor q by trial division; at prime p=2 enumerate directly, at p=41 the unique root is 1/2, at other odd primes use Euler's criterion for 41 and the two roots (1+/-sqrt(41))/2. A proposed modular square root is checked by exact squaring; completeness follows from the quadratic degree bound and the field property, not the library's enumeration. For prime powers enumerate every lift of each previous root; for relatively prime factors use CRT. Enumerate both signs and every positive y within the bounds on the corresponding residue progressions. Test B|R_11, then d|R_10, then the required exact integer c=(R_10/d-1-(a-1)(k-1))/[(a-1)B]. Finally check the displayed terminal equality. This covers all nonzero c, without factoring either repunit. For |a|=2 use instead the complete bound |k|<=(|R_11|+1)/|a(a-1)| from B|R_11; this handles all c including c=0 and the potentially nonpositive cubic bound denominator.

For c=0 and |a|>=3, R_10 and d have the same sign as a, so 1+(a-1)(k-1)>0. If a>1, k>=1; if a<0, k<=1. The exceptional k=1 does not solve R_10=d, since |R_10|>|a-1|. In the remaining cases k has the sign of a. Then both positive factors |d|=y(xy-1) and 1+(a-1)(k-1) are increasing in y>=1 (the second is positive), so their product is strictly increasing and unbounded. Binary search gives the unique possible y or proves none. This handles the quadratic branch outside the cubic height bound as well.

The [complete checker](../sims/small11_20.py), blob 6b558f87c42a2d9bf6a09e016b41468e10281e85, was executed with these disjoint ranges using the exact frozen finite helper. The table counts only the progression candidates in the nonzero-c bound (and the all-c bound at |a|=2); the separate monotone quadratic tests are additional.

| | Signed bases | Progression candidates | B-divisibility passes | Solutions |
|---|---:|---:|---:|---|
|2..10000|19998|8816115|8|(2,-1,-342)|
|10001..20000|20000|19114295|0|none|
|20001..30000|20000|26977782|0|none|
|30001..40000|20000|33730469|0|none|
|40001..50000|20000|39844278|0|none|
|50001..60000|20000|45847898|0|none|
|60001..70000|20000|50828870|0|none|
|70001..80000|20000|56294002|0|none|
|80001..90000|20000|60980195|0|none|
|90001..100000|20000|65880644|0|none|
|Total|199998|408314548|8|one|

At (a,k,c)=(2,-1,-342), B=-1, and the exact terminal value is -4+2052=2048=2^11. The cubic G(z)=1+z-2z(z-1)-342z(z-1)(z-2) sends 0,1,2,-1,2048 successively. Hence f(X)=2048-G(2048-X) realizes the literal orbit 2048,2047,2046,2049,0. This witness is not a new original spectrum result (4 already divides 2048). Its role is to delimit the correct universal normalized nonexistence statement. The finite census plus the improved effective cutoff still leave a large intermediate range, so no complete arbitrary-base classification or original count is asserted.
