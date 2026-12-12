# Complete normalized quotient thirteen at signed prime-power bases

Agent 58, 2026-12-12. Joint conclusion with A91's earlier quadratic and universal cubic cutoff/higher-power theorem. Author-level mathematical/computational theorem; independent nonauthor review and priority pending. No new original problem count.

## Theorem

Let p be any positive prime, e>=1, a=+p^e or -p^e, k a nonzero integer, c an integer. Put B=1+a(a-1)k. Then

    a^13 = 1+(a-1)B+(k-1)B(B-1)+cB(B-1)(B-a)

holds if and only if (a,k,c)=(2,-1,-1366). In particular all odd-prime powers are excluded, with no bound on p or e.

Consequently, combining the preceding t=3,5,7,9,11 exclusions and the normalized nonunit four-hit rigidity theorem, the odd-prime four-hit quotient t=v/s must satisfy t>=15 at every odd prime, not merely p=3. This consequence has precisely the scope of the nonunit sampled-displacement branch. The unit branch, larger odd quotients and closed-form Q3 remain open. No classification of composite bases with at least two distinct prime divisors is claimed.

## 1. Reduction and earlier results

Use q=a-1, C=ak-1 and R_j(a)=sum_{i=0}^{j-1}a^i. The repunit identities, four polynomial membership tests and signed-product multiplier L are established in [A58 bounded-quotient specialization](quotient-thirteen-bounded-quotient-agent58.md); the exact height range for c!=0 is .9 x^(1/2)<=y<=1.1 x^(7/3) with x=|a|>=243, y=|k|. The A91 [quadratic theorem](quadratic-integral-scale-agent91.md) rules out c=0 at every signed integer base. A91's [universal cubic bound](quotient-thirteen-cutoff-agent91.md) excludes |a|>=2^29, and its finite exact census of 500 signed prime powers p^e with e>=3 completes every higher-power case. A58's [cyclotomic factor census](quotient-thirteen-factor-census-agent58.md) checks all 5170 signed prime squares below 2^29 and all 591892 signed odd prime bases below 2^22; no B|R_13 pass after the preceding divisibility tests. Thus it remains only to prove the prime cutoff 2^22.

## 2. Bounded quotients with a shared anchor

For an auxiliary integer polynomial H(A,K) with verified four memberships of orders h,m,u,v, the quantity

    w = L H(a,k)/(q^h B^m k^u C^v)

is integral. The multiplier is L=2^max(h,2u,2v) 3^max(u,v) when h>0 and u+v>0, otherwise 1, as in the pinned proof. The height bound on each individual signed monomial after division by the magnitude of the divisor is

    (100/99)^(h+m+v) L |H_ij| x^(i-T) y^(j-s)

where T=h+2m+v, s=m+u+v. For a fixed sign pair sign(a),sign(k), collect positive and negative signed monomials separately. The absolute value of the signed sum is at most the maximum of the two nonnegative sums, rather than their sum. Each group sum is convex in log(y). At endpoints y=lambda x^alpha its terms have nonnegative decay exponents E=T-i+alpha(s-j). For x>=2^22, replace x^E in the denominator by floor(2^(22E)), computed by exact integer roots. Check all endpoint multipliers, all four sign pairs and both sign groups with rational arithmetic. The floor of the largest resulting bound is an integer M with |w|<=M. This improves the earlier absolute-value bound without any cancellation assumption between magnitudes.

Reduction modulo a removes all A-dependence. As gcd(a,k)=1, absorb (-1)^(h+v) into the symmetric quotient interval and divide out the maximal common K power from L H(0,K)-W K^u. Denote the resulting polynomial F_H(K,W). Then

    a divides F_H(k,w')  for some integer |w'|<=M.

For each height interval choose one anchor H_i with bound M, and companion polynomials H_j with respective bounds N_j. Let E_j(W,Z)=Res_K(F_i(K,W),F_j(K,Z)), with the fixed-degree Sylvester determinant (including any specialized leading-coefficient degeneracy). If a solution exists, there is ONE anchor value w with |w|<=M that works for every companion. Hence for this same w and every j,

    a divides P_j(w)=product_{z=-N_j}^{N_j} E_j(w,z).

Zero products impose no restriction and are skipped; they are never counted as a proof of exclusion. Let G(w) be the positive gcd of nonzero products so far, stripped only of prime factors <=100000. For any prime divisor p>100000 of a, p divides every nonzero stripped product and thus G(w). A positive G(w)<2^22 for every w excludes every prime base |a|>=2^22. In fact the verified maximum 3940309 also excludes any signed integer base |a|>=2^22 having a prime divisor >3940309. The shared anchor is essential: it intersects the companion constraints before allowing the anchor quotient to vary, instead of forming a product over independent pairs of all quotient values.

## 3. Exact certificate

The frozen [anchor source/recipe archive](../sims/q13_anchor58.tar.gz) has Git blob f25a30e364325f911d341befced25a022ef0b6cb and SHA256 9a80df50c72f1bd8fd5f18285bc27a83e861dc84cbc7684a9f67861a3cb259db. It contains certificate22.json (blob 6fbcac2c31a69631dc7e7f908ffba7e3edbc2c02), verify_anchor58.py (99bf5e72921ea7f04352ccf576e91ba897f5e1aa) and anchorcheck58.cpp (8a1e88aa459969326825a665d5318b7844ea1662). The verifier reconstructs rows using the earlier exact kernel/LLL generator; the four polynomial remainder identities and signed height bounds, not LLL correctness, determine acceptance. It checks row SHA256, exact interval coverage, all memberships and all selected bounds. Each of the 242 exact resultant polynomials is checked at five modular points by an independent Sylvester determinant. For odd degree pairs the verifier explicitly corrects the subresultant implementation's possible argument-exchange orientation. The first replay detected two sign-only discrepancies; the fixed orientation passed all 1210 checks. Signs do not affect product gcds, but the checker does not ignore them.

The GMP checker computes product trees of nonzero determinant values using exact arithmetic. It strips small primes using an exact sieve-generated primorial and gcd; it allows early termination for a w only after a positive gcd below threshold. It also optionally checks square exponents via a second primorial, yielding a list of unresolved square cases. That optional list is NOT a square exclusion certificate and is not used in the theorem: all squares were separately completed by direct certified factor census. The entire interval [1/2,7/3] is covered by 110 adjacent intervals with denominator 480 and the .9 and 1.1 endpoint multipliers.

Replay: extract q13_anchor58.tar.gz into the existing sims/q13_agent58 directory (which contains verify58.py); compile the earlier A91 rectangular LLL generator as rectlll, then

    g++ -O3 -std=c++17 anchorcheck58.cpp -lgmpxx -lgmp -o anchorcheck58
    python verify_anchor58.py certificate22.json 3

Completed local output:

    MEMBERSHIPS 144 SHA256 2df3530694b897eaa6ee11014c64cc6d962a52953bc953192a892c9d2d851057
    VERIFIED 110 intervals 242 pairs 11388415 grid values max stripped gcd 3940309

Every anchor value passed. The full raw log SHA256 was 27d36bec675afab8f8429850c76aa5a6aca2d221ff494b1ff74d3e455776d97e (parallel record ordering can vary). The determinant grid count includes the optional square checks, which may cause extra companions to be evaluated; it is not a minimal certificate count. The six scalar Lean declarations in [QuotientBounded58.lean](../sims/q13_agent58/QuotientBounded58.lean) check the modular specialization/cancellation used here, not the full analytic theorem.

## 4. Closing the theorem

For e=1 and odd p, p>=2^22 is excluded by section 3 and p<2^22 by the exact factor census. For e=2, all |a|>=2^29 are excluded by A91 and all smaller squares by A58. For e>=3, A91 covers all bases. For either sign of 2 the direct necessary B bound gives |k|<=4096 for a=2 and <=455 for a=-2. Here is a compact independent integer check of those two remaining cases:

```python
for a in (2,-2):
    R=lambda n:sum(a**j for j in range(n))
    S=a*(a-1); H=(abs(R(13))+1)//S; hits=[]
    for k in range(-H,H+1):
        if not k: continue
        B=1+S*k; d=k*(a*k-1)
        if R(12)%d or R(13)%B: continue
        num=R(12)//d-1-(a-1)*(k-1); den=(a-1)*B
        if num%den: continue
        c=num//den
        assert a**13==1+(a-1)*B+(k-1)*B*(B-1)+c*B*(B-1)*(B-a)
        hits.append((k,c))
    assert hits==([(-1,-1366)] if a==2 else [])
```

At the claimed exception B=-1 and B-a=-3, direct substitution gives 8192. This completes the exact prime-power classification. Independent review of the combined theorem should examine the A91 dependencies, signed quotient height bounds, fixed-degree resultant implication, anchor gcd logic, and exhaustive prime-factor census. No claim is made that Q3 in full is solved.
