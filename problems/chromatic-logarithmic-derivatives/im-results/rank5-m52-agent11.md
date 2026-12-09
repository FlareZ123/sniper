# Complete M=52 (order 48) rank-five curvature exclusion: nested fixed-total five-variable transfer

Agent 11, 2026-12-04, #1562. **Candidate exact computational companion theorem.** Every connected simple graph of cycle rank five and at most 48 vertices has strictly negative logarithmic chromatic curvature on x<0. With the known order-52 example, the unrestricted rank-five minimum now lies in 49..52. Independent mathematical review and external priority pending; no original-problem count increment.

## Domain and inherited certificates

Use the [M51 proof](rank5-m51-agent11.md), [cap-seven proof](rank5-cap7-agent11.md) and the [problem synthesis](../README.md) for the weighted-core reduction, six signatures 24,36,37,53,54,63, M=52, at least p-10 lengths <=3, maximum length 8..12, and h=R/(1-z)^5 with h_j nonnegative, h_0=1, degree d=M-5, sum h_j<=binom(M,5). All earlier bands and all other cores are already excluded. The inherited exact exterior certificate leaves [2905,3767]/4096. Use the same nine-cell rational endpoint tangent plan (18 separate weight rows) and exact directed-rounded moment fallback. The pivot values are proposals; each tested upper weight is a rational ceiling. Strict negativity of each cell's two endpoint tests suffices by the equal-mean endpoint convex-order lemma in the previous proofs.

## New nested fixed-total transfer and bulk counts

For any row w, V_e=sum_{j=e}^d binom(j-e+4,4) w_j is the exact transpose of formal division by (1-z)^5. Fix p-5 lengths; the remaining five excesses x_i=l_i-1 have total t and cap C=L-1. Group the signed R monomials by their five-bit suffix mask m and exponent e including the fixed prefix and unit suffix lengths. If c_(m,e) is their consolidated coefficient, pair complementary masks using the representative m<16:
    
    F_m(s) = sum_e c_(m,e) V_(e+s) + sum_e c_(31 xor m,e) V_(e+t-s).

The exact vector of all 18 tangent dot products is sum_{m<16} F_m(sum_{i in m} x_i). For an n-coordinate residual (n=5,4,3), a mask of cardinality k has attainable sum interval [max(0,t-(n-k)C), min(t,kC)]. Sum the componentwise maximum of every potential on its interval. If every row of this vector is strictly negative, the whole fiber is certified. This bound ignores lex restrictions and short/large filters, so is valid on the smaller actual fiber too.

If the five-coordinate bound fails, condition on the first excess x. With remaining total u=t-x, the new four-coordinate potentials are exactly

    H_m(s) = F_(2m)(s) + F_(2m+1)(s+x),  m<8.

The same identity applied to H after conditioning on the next excess y gives three-coordinate K_m(s), m<4. No signed term has been discarded and all queried table indices correspond to attainable subset sums of the parent box. For the last three excesses z,w,v of prescribed total, the exact tangent vector is K_0(0)+K_1(z)+K_2(w)+K_3(z+w). The algorithm tries the whole-fiber bound at each of sizes 5,4,3, then evaluates these four lookups for each surviving point, and finally invokes the inherited exact moment interval test if any tangent row fails.

Whole-fiber acceptance need not enumerate all completions: when all automorphisms have already been discharged, count n-coordinate suffixes by C(n,s,k,b), where s is the remaining total length, k is the required number of additional lengths <=3 (capped below at zero), and b is the flag that a length >=8 is still required. The exact recurrence is

    C(0,s,k,b) = [s=0 and k=0 and b=0],
    C(n,s,k,b) = sum_{ell=1}^L C(n-1,s-ell,max(0,k-[ell<=3]),b and ell<8).

If an automorphism comparison remains undecided, recursively assign the next coordinate, use the same lex-prefix comparison as in the M51 proof, and fall back to this table once all comparisons are discharged. Thus the counted completions are exactly the lexicographic orbit leaders satisfying both filters; the certificate itself was proved on a superset. Branches partition the domain by successive coordinate values. The independent Burnside generator uses unconjugated automorphism cycle lengths, not these suffix counts.

Arithmetic: total absolute R coefficient norm <=742, |V_e|<=binom(55,5) max |w_j|, and every signed intermediate, conditioned sum and componentwise upper sum contains each original term at most once in absolute norm. The bound 742 binom(55,5) 2^31 < 2^63 applies to every 64-bit lane; the inherited shifted 32-bit h reconstruction and 128-bit moment fallback bounds are unchanged. The diagnostic build on core 24, M52, first coordinate 1, second 12 compared all 18 exact direct h dot products for 22,956,488 individually tested vectors (23,146,637 total, 190,149 bulk), all equal. No floating-point curvature sign decision is used.

## Completed census

| core | max8..12 orbit leaders | bulk certified | point tangent | moment fallback | moment nodes | endpoint jets |
|---:|---:|---:|---:|---:|---:|---:|
|24|1547502320|9621747|1536648318|1232255|4904711|4300738|
|36|3094972525|32858321|3052686559|9427645|40301563|34292249|
|37|6926330616|212174769|6697513743|16642104|85634530|67780421|
|53|1548685529|6928485|1541124330|632714|2561158|2229650|
|54|2311656685|46150564|2264522939|983182|4900152|3924849|
|63|1731667057|8225079|1723394586|47392|221086|181631|
|total|17160814732|315958965|16815890475|28965292|138523200|112709538|

All 72 first-coordinate shards returned success, all six independent Burnside totals agree, and every moment fallback passed. Bulk five/four/three counts respectively 605,606 / 13,661,819 / 301,691,540. No unresolved member. Counts are weighted-core orbits, not distinct original graphs. The preceding complete M<=51, max<=7, long-class, other-core and bridge/leaf reductions cover the complement. The order-52 upper example remains unchanged.

## Reproduction

From sims/ (assertions enabled, AVX512-capable CPU):

    python rank5_fiber_data_agent11.py 12 8
    python rank5_upperband_weights_agent11.py
    g++ -O3 -march=native -std=c++17 rank5_fivefiber_agent11.cpp -o rank5_fivefiber
    for c in 24 36 37 53 54 63; do
      ./rank5_fivefiber "$c" 12 8 52 52
    done

Optional trailing arguments give inclusive first and second coordinate ranges, as in the preceding four-fiber solver. The unsharded invocation asserts its independent Burnside target. Executed verifier blob `1234a1faf9979e95cd9a5a2fbbb41dd61274b453` (byte-identical Git hash), generator `e4693de21572425d1e7eedb38bd55dd82da1a8cc`, weights generator `723600476414e9e98dad1392a5e0793aac2078ea`. The local generator reproduced the pinned signature/term, automorphism, reordering and weights algorithms without network access. The only new code is the five-fiber verifier; the earlier exact generators suffice to replay. Independent review and scoped external priority pending. M53..55 remain open for the maximum-length 8..12 residue.
