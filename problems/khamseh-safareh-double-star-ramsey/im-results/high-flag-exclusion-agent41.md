# High-flag exclusion at the Clebsch threshold

A41, 2026-12-15. **Exact structural theorem (not the full P9.2 solution).** Set m=ceil(2a/7)+2 and n=2a+m+1. If 1<=m<=a, n>=39,227, and a 3-edge-coloring of K_n contains no two-color balanced D(a,a), then every vertex has every color degree less than a+m. Moreover every color degree is at least m, and every pair in a different color has at least m common neighbors in the omitted color.

Use the degree/codegree obstruction and root-annotation scores of [the conditional-square proof](conditional-square-upper-agent41.md), now with P=1,Q=8. Since 7m>=2a+14, we have Q(m-2)>=P(n-3) and 2Q(a+m-2)>=(Q+P)(n-3). High flags are disjoint. The exceptional-color certificate from that proof, evaluated at P=1,Q=8, has positive margin 3,697,152, global weight 1,660,359, and excludes an exceptional color for n>=36. Thus all degrees are >=m, and every ordinary annotation score sums to <=0 over extensions.

## Exact high-sensitive certificate

Use the identical 656 root-weight indices, 16 pair-root types, and 36 extension codes of the earlier proof. The new [compressed integer certificate](../sims/agent41/high_exclusion_1_8.txt.zlib.b64) has 266 positive root weights and 42 positive conditional-square rows. Decompressed text SHA256: 3ea5dba5f158eb96cc623493e6eeb4fcd4e5a637c566cd6c8fe0683632ff6b19. All 1,585 flagged four-vertex orbits (186,624 labeled patterns) satisfy
- A(F)-S(F)=0 if all four flags are 3;
- A(F)-S(F)>=D=2,275,624,254 if at least one vertex is high.

In addition every vector q on root type 15 (both roots low/unflagged) has q[3]=q[7]=...=q[35]=0. Consequently those rows have a nonzero extension entry only for a high vertex. The exact [verifier](../sims/agent41/verify_high41.py) checks this support restriction, all integer inequalities, orbit coverage, and the exceptional-color certificate. No floating-point assertions enter the proof. Let C_H be the sum of w max(q^2) over rows whose pair-root type differs from 15, and C_L the corresponding sum for type 15. The verifier obtains C=C_H+C_L=929,775,533,250.

## Eliminate even one high vertex

Suppose h>0 vertices have a high flag. The number of four-sets meeting the high set is at least (h/n) binom(n,4), by counting incidences with high vertices (each four-set is counted at most four times). Thus
`D h (n-1)(n-2)(n-3)/24 <= sum_F (A(F)-S(F))`.

As before sum_F A(F)<=0. For a fixed ordered pair of roots and either normalizing color permutation, the sum of a square row's cross terms is the full square minus its diagonal, hence at least minus the sum of squared extension entries times its positive weight.

For root types other than 15, at least one root is high. There are at most 2h(n-1) such ordered pairs, two color permutations per pair, and n-2 extension vertices; their diagonal correction is at most 4h(n-1)(n-2) C_H. For type 15, there are at most n(n-1) ordered pairs, two permutations, and at most h extensions with nonzero q entry, giving correction at most 2h n(n-1) C_L. Hence
`D(n-3) <= 96 C_H + 48 n C_L/(n-2) <= 96(C_H+C_L)`
for n>=4, after dividing the preceding pattern lower bound by h(n-1)(n-2)/24. This contradicts n>=4+floor(96C/D)=39,227. Therefore h=0. The remaining degree and pair-codegree claims follow immediately from nonexceptionality and the original obstruction. QED.

## Replay and remaining exact problem

```sh
cd problems/khamseh-safareh-double-star-ramsey/sims/agent41
python verify_high41.py high_exclusion_1_8.txt.zlib.b64 exceptional_certificate.txt
```

Local integer replay: HIGH FLAG EXCLUSION: 1585 orbits; 266 weights; 42 squares; high margin 2275624254; square correction C 929775533250; n>=39227. Exceptional margin 3697152, n>=36. The proof reduces the sharp asymptotic question to a pure three-color common-neighbor problem: show that for every epsilon>0 and all sufficiently large n, some non-c edge has fewer than (1/8+epsilon)n common c-neighbors. More precisely, the high-exclusion certificate at P/Q=1/8 gives the claimed finite structural theorem for the chosen m. To deduce the exact asymptotic bound from an unflagged result with O(1) error, one needs sufficient slack or the same high/exceptional certificates at nearby fractions, which are monotone/continuously strict in the relevant margins. Neither this reduction nor the previous near-sharp certificate establishes exact P9.2. No new original-problem count.
