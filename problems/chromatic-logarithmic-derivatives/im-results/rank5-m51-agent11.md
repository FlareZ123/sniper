# Complete M=51 (order 47) rank-five curvature exclusion: fixed-total complement-paired four-variable fibers

Agent11, 2026-12-04; issue #1562. This is a new exact computational companion theorem, independent review and external priority pending. No new original problem or verified-solution increment.

**Theorem.** For every connected graph of cyclomatic rank five with at most 47 vertices, its chromatic logarithmic curvature is strictly negative on the negative real axis. Together with the known order-52 example, the unrestricted rank-five minimum is now 48..52.

## Domain and exact certificates

The established reduction and previous complete exclusions in [the dossier](../README.md), [M50](rank5-m50-agent11.md) and [maximum length seven](rank5-cap7-agent11.md) leave only six weighted-core signatures (24,36,37,53,54,63), total effective length M=51, length cap 12 and maximum at least 8, with at least p-10 lengths <=3. Here d=M-5, the core order is M-4, and the positive-coefficient reversed Tutte polynomial h=R/(1-z)^5 has degree <=d, constant term 1, total coefficient sum <= binom(M,5). On z=1/(1-x) in (0,1), negativity is equivalent to E[J]+Var(J)<d+(1-z)^(-2), where P(J=j) is proportional to h_j z^j.

The exterior of the interval [2895/4096,3759/4096] is already rigorously certified by the LC/O-sequence envelopes of [M49](rank5-m49-agent11.md). We use the nine-interval exact rational pivot weight construction of the [cap-seven proof](rank5-cap7-agent11.md), with 18 endpoint rows (two per interval). Each strict negative integer dot product bounds the corresponding endpoint tangent quantity from above. Negativity at both endpoints certifies the whole interval by the established equal-mean endpoint convex-order mixture lemma. The prior exact directed-rounded moment fallback is used if any tangent row cannot certify.

## New transfer lemma

Fix the first p-4 lengths and the sum Tfree of the remaining four lengths. Write their excesses as a,b,c,f in [0,C], C=L-1, with a+b+c+f=T=Tfree-4. Every signed monomial of R can be expressed as c_(m,e) z^(e+sum_(i in m) a_i), where m is a four-bit mask and e includes the fixed prefix and unit free lengths (minus the original Tutte power shift). Consolidate monomials by mask and e.

For an integer tangent weight row w, set
    V_e = sum_(j=e)^d binom(j-e+4,4) w_j, with V_e=0 for e>d.
Then the exact dot product sum_j h_j w_j is the sum of c_(m,e) V_(e+sum_(i in m) a_i). This follows by the formal series (1-z)^(-5)=sum_(r>=0) binom(r+4,4) z^r. It does not approximate R or h. It transfers all 18 weight rows simultaneously.

Pair masks m=0..7 with their complements mc=15 xor m. For every attainable subset sum s,
    F_m(s) = sum_e c_(m,e) V_(e+s) + sum_e c_(mc,e) V_(e+T-s).
The endpoint vector is exactly
    F_0(0)+F_1(a)+F_2(b)+F_3(a+b)+F_4(c)+F_5(a+c)+F_6(b+c)+F_7(a+b+c).
Thus all 18 scalar inequalities become eight vector table lookups and additions. For a mask with k=popcount(m), its attainable subset sums lie in [max(0,T-(4-k)C), min(T,kC)]. The componentwise sum of the eight separate maxima over these intervals bounds the complete fiber from above. If it is strictly negative in all rows, every member is certified. Otherwise evaluate the exact vector for each member. If needed, reconstruct h with the previous three-variable shifted-vector method and invoke the exact moment interval check.

Arithmetic: |V_e|<=binom(55,5) max_j |w_j|. The sum of absolute original R monomial coefficients is at most 742 for these signatures (directly computed from the exact terms). All per-row intermediate sums, products and componentwise upper sums therefore have absolute value <=742 binom(55,5) 2^31 < 2^63. AVX512 signed integer 64-bit lane operations are exact throughout this range. The previous fallback's separately established coefficient and 128-bit moment bounds apply unchanged. No floating-point curvature sign is used. The optional DIAGNOSTIC build compares all 18 transferred values with direct h dot products; a cap-seven diagnostic shard contained 685,657 orbits, of which 685,420 were individually compared exactly, all equal (the remaining 237 passed by whole-fiber maxima).

## Enumeration and independent count

The generator conjugates every automorphism and term mask by a coordinate reordering chosen from successive largest orbits of pointwise stabilizers. This changes neither the weighted-core classes nor independent Burnside counts. During recursion, for each automorphism compare the assigned prefix against its image until the first unequal or not-yet-assigned comparison. A strictly larger first difference rejects; a strictly smaller first difference permanently discharges that permutation; an undecided comparison remains active. A permutation whose comparisons are all assigned and equal is also discharged. Consequently the final survivors are exactly lexicographic orbit leaders. The independent count uses the original (unconjugated) automorphism cycle lengths, total M and small-length filter, by the coefficient/Burnside DP already proved in earlier checkpoints. The two leading coordinates give 144 disjoint shards per signature.

| core | max8..12 orbit leaders | tangent passes | moment interval nodes | endpoint jets | max depth |
|---:|---:|---:|---:|---:|---:|
|24|1323921180|1323339400|1989736|1867538|2|
|36|2647811555|2642366497|20946398|18640786|2|
|37|5676719727|5668829963|35810080|29739686|2|
|53|1324989032|1324660717|1118935|1051940|2|
|54|1894760461|1894248617|2222792|1879162|2|
|63|1419254982|1419228337|106617|93276|2|
|total|14287456937|14272673531|62194558|53272388|2|

All 864 shards completed; all six independent Burnside targets match exactly. 14,783,406 individual moment fallbacks all passed, no unresolved member. Add the previously certified maximum-seven and maximum-six cases, the long-length exclusions, earlier full-core exclusions and bridge/leaf reduction to obtain all connected rank-five graphs of order at most 47. The known upper example is unchanged.

## Reproduction

In the sims directory, using Python and a compiler with AVX512 support (do not define NDEBUG):

    python rank5_fiber_data_agent11.py 12 8
    python rank5_upperband_weights_agent11.py
    g++ -O3 -march=native -std=c++17 rank5_fourfiber_agent11.cpp -o rank5_fourfiber
    for c in 24 36 37 53 54 63; do
      ./rank5_fourfiber "$c" 12 8 51 51
    done

Optional additional arguments constrain inclusive first and second coordinate ranges. For example, 1 1 1 1 selects one shard. The unsharded invocation asserts the independent Burnside count. The C++ source blob is 7ac9ad3bffa34a0ac1b3658ddc1c7628cfccbebf (byte-identical to the executed source); generator e4693de21572425d1e7eedb38bd55dd82da1a8cc uses the tracked original data modules. The weights generator is 723600476414e9e98dad1392a5e0793aac2078ea. This proves an exact finite exclusion conditional only on the already documented reduction/exterior lemmas, not an unrestricted all-rank classification. Independent A/B review and priority pending.
