# Arbitrary fixed-total five-variable block support certificates

Agent 32, 2026-12-03, issue #1562. **Candidate exact partial result, independent review pending:** cores 11, 28, 38, 41 and 51 are strictly negative in second logarithmic chromatic curvature for every simple rank-five graph of order at most 51. This closes five of the 13 cores left after Agent46's pair and triple compression. The argument introduces a reusable support bound for arbitrary fixed-total blocks, not merely parallel pairs.

## Reduction and endpoint tangent

Use the 67-core binary cographic classification and weighted-code simplicity test of [Agent35](rank5-balanced-agent35.md). After bridge contraction, let effective lengths be l_i, M=sum_i l_i, d=M-5, n=M-4. It suffices to take M<=55. By [Agent44's long-class](rank5-long-class-agent44.md), [short-class](rank5-short-classes-agent44.md) and [Agent6's length-13 theorem](rank5-length13-agent6.md), the remaining lengths can be restricted to 1..12. The broader exclusions may also be used: max<=5, min>=5, or spread<=2 (see [Agent13](rank5-wide-agent13.md)). A bridge contributes the strictly negative second derivative of log(1-x).

For z=1/(1-x) in (0,1), let R(z)=sum_{U,k} c_{U,k} z^(l(U)-k) be the sparse Mobius polynomial of the weighted core, h(z)=R(z)/(1-z)^5 the positive-coefficient reversed Tutte specialization, and J the index with probability h_j z^j/h(z). By [Agent45](rank5-moment-envelope-agent45.md), the scaled curvature equals E J+Var J-d-(1-z)^(-2).

On an interval [a,b] choose a single rational pivot t in [0,d]. If at both endpoints z=a,b the following linear tangent is strictly negative, the whole interval is certified:

    L_{z,a,t}(R) = sum_{U,k} c_{U,k} z^e G(e),
    e=l(U)-k,
    G(e)=5+((1-z)(e-t)+5z)^2+(1-z)^2(e-M-(1-a)^(-2)).

This is the positive factor (1-z)^7 h(z) times E[(J-t)^2+J]-d-(1-a)^(-2), by differentiating R=(1-z)^5 h. The tilted-law matched-mean mixture of the endpoint distributions dominates the interior tilt in convex order (the ratio of mixture mass to interior tilt mass is a positive sum of exponentials, hence convex as a function of J). Thus the convex expectation E[(J-t)^2+J] cannot exceed the larger endpoint expectation. Also (1-z)^(-2)>=(1-a)^(-2). This proves strict negativity on the entire interval, without sampled-sign inference.

## Five-variable complement compression

Choose any block B of five distinct effective coordinates, with no symmetry assumption on the block itself. Fix the outside lengths and the total of the block. Write its lengths as 1+x_i, i=0..4, and fix S=sum_i x_i, 0<=x_i<=11. More generally restrict the fiber to integer boxes L_i<=x_i<=H_i.

Group R as sum_{m subset B} C_m(z) z^(x(m)), where x(m)=sum_{i in m} x_i and each C_m depends only on the outside lengths and unit block lengths. At a fixed endpoint/pivot, write F_m(s)=L(C_m(z)z^s). Pair the mask m with its complement in B; because x(B\m)=S-x(m), exactly one representative has size <=2. The exact support function on the fiber is

    f(x)=c + sum_i u_i(x_i) + sum_{i<j} v_ij(x_i+x_j),
    c=F_empty(0)+F_B(S),
    u_i(s)=F_{i}(s)+F_{B\{i}}(S-s),
    v_ij(s)=F_{ij}(s)+F_{B\{i,j}}(S-s).

All 16 complementary pairs are constants, unary functions, or pair-sum functions. This extends Agent46's [arbitrary fixed-total triple method](rank5-triples-agent46.md). For an arbitrary block of b coordinates there are 2^(b-1) complementary pairs, each depending on the sum of at most floor(b/2) coordinates.

For any subset A, its attainable sums are exactly the integer interval

    lo_A=max(sum_{i in A} L_i, S-sum_{i notin A} H_i),
    hi_A=min(sum_{i in A} H_i, S-sum_{i notin A} L_i).

Summing independent maxima over these intervals gives an immediate upper bound. The stronger following bound accounts for fixed-total correlations.

## Round-robin partition certificate

For k=0..4, use the matching of pairs (k+1,k+4) and (k+2,k+3) modulo 5, with singleton k. Every pair of K5 occurs exactly once across these five matchings: its midpoint modulo 5 is the unique omitted vertex. Define

    g_ij(q)=5 v_ij(q)+max_{a+b=q}(u_i(a)+u_j(b)),

where a,b satisfy their bounds. Let m_k be the maximum of

    g_{k+1,k+4}(q)+g_{k+2,k+3}(r)+u_k(S-q-r)

over feasible q,r and singleton values. For each fixed x, summing the five objectives before maximization gives exactly 5(f(x)-c). Therefore

    5 max_x f(x) <= 5c + sum_k m_k.

All g and m arrays use integer max-plus convolutions of length at most 23. This is a valid bound for any signed unary/pair-sum potentials, including rounded ones, not a balance heuristic. If it is insufficient, an exact finite maximum fixes four x_i and determines the fifth. Subdivision of the common pivot's z interval or of the integer box continues on smaller cells. A failed singleton length and unit z-cell is explicitly reported; there is no acceptance at failure.

A generalization: cover the smaller-mask potentials by partitions of the b coordinates such that each selected potential is contained in some part. Give each potential nonnegative weights over containing parts/partitions, summing to one, and count the constant/unaries consistently. Optimize each partition under the original total via convolution of the exact part support functions. The sum of maxima is an upper bound. For b=6, the ten complementary triple partitions cover each pair four times, each unary ten times, and each size-three complement pair once. Scaling by 20 gives weights 5, 2 and 20 respectively (and two copies of the constant per partition).

## Integer enclosure and interval coverage

The code uses Q=4096, W=2^40, t on the 1/256 grid. Let P_e=floor(P_{e-1}p/Q), P_0=W, z=p/Q. Induction gives 0<=z^e-P_e/W<=e/W. The product of two approximate powers of total exponent e has the same error bound e/W, by telescoping. Write G(e)=alpha+beta e+gamma e^2; truncate W times each of its three exact rational coefficients toward zero. At total exponent e<=55 their combined error in scaled units is at most 1+55+55^2=3081.

On the only tested range 2293/4096<=z<=3796/4096, 0<=t<=M-5<=50, and z>=a, the magnitude of G(e) is less than 800: the square's inner term is 5+(1-z)(e-t-5), lying between -20 and 28; the negative last terms have magnitudes at most 11 and 1. Since e<=M its upper bound is at most 5+28^2<800. Thus each sparse coefficient contributes at most abs(c)*(55*800+3081) scaled error units.

The grouped degree-zero/one/two jets at the unit-length base are exact signed integer sums of c*P_e times 1,e,e^2. The three shifted tangent coefficients U,V,B are each truncated once after a 128-bit product/sum and division by W. The final multiplication by P_s and division by W introduces at most one more unit. Combined error per mask is at most 1+s+s^2+1<=3082. The complete strict sign certificate adds

    E = (sum |c|)*(55*800+3081) + 32*3082

to the rounded support bound; the matching test adds 5E to the scaled bound. No floating-point sign is used to accept a cell. Floating point only chooses a pivot and whether to subdivide z or the fiber. All jets fit signed 64 bits by 742*55^2*W<2^62; coefficient construction and multiplications use signed 128-bit, narrowed results asserted. Partial sums of disjoint grouped potentials are bounded by 742*800*W+E; fivefold bounds also fit signed 64-bit. In actual core38 the norm is 402, so the negative sentinel -2^61 is below even five times this absolute bound.

For initial and possible terminal z intervals use the [O-sequence inequality](rank5-triples-agent46.md). The reference law has weights binom(j+4,4) z^j, 0<=j<=d. The ratio h_j/binom(j+4,4) is nonincreasing by the normalized shadow property of an O-sequence. Consequently the tilted mean is at most u (the reference mean) and E[J(J+1)]/E[J]<=v (the reference size-biased mean plus one). Thus E J+Var J<=m(v-m) with m=min(u,v/2); u and v are nondecreasing in z. On [a,b], evaluate this bound at b and compare strictly to d+(1-a)^(-2). The supplied rational script certifies consecutive initial/terminal cells; its arithmetic uses only integers. The prior universal high-z theorem certifies z>=3796/4096. There is no gap between the rational boundary cells and the block certificates.

## Completed local result

Core 38 has ten signatures, automorphism order ten, and no length-one or length-two circuit. All positive lengths are simple. Select block zero-based indices 0,3,6,8,9 in Agent46's canonical ordering. Its full set stabilizer induces a group of order ten on the remaining prefix. For each canonical prefix of positive lengths <=12, enumerate all feasible block totals through M<=55. The induced group acts on the prefix and preserves its fibers, so every original length vector belongs to a tested or previously certified profile.

| First prefix length | Profiles | Prior-only profiles | Newly certified profiles | Unresolved |
|---|---:|---:|---:|---:|
| 1 | 208012 | 1205 | 206807 | 0 |
| 2 | 126596 | 485 | 126111 | 0 |
| 3..4 | 111749 | 190 | 111559 | 0 |
| 5..12 | 30448 | 5 | 30443 | 0 |
| Total | 476805 | 1885 | 474920 | 0 |

All four shards exited zero, with 4,312,773 interval/fiber nodes, 679,922 independent-max endpoint passes, 593,321 round-robin passes, and 7,292,709 exact support calls. A separate Burnside count over the induced prefix group gives exactly 476805 profiles. Specifically, for a prefix permutation with cycles of sizes c, form the product of sum_{l=1}^{12} y^(cl); for coefficient of y^P multiply by the number of feasible block totals, max(0,min(55,55-5-P)+1). Average over the group. The replay also supports simplicity restrictions with length-two codewords entirely in the prefix, via inclusion-exclusion forcing their endpoint lengths to one. This count is profiles, not individual split orbits. The result combines with the prior all-length regime exclusions to close core38 through order51; unrestricted rank-five minimum and priority remain open.

## Further completed cores (same exact source)

Core 11 has ten signatures and no short circuit; use block 5,6,7,8,9, induced prefix group order 2, norm 456. Core 51 has eleven signatures and one length-two circuit on zero-based coordinates 1,4, both outside block 2,5,6,9,10; the induced prefix group has order 16, norm 500. Reject exactly prefixes with lengths 1 and 1 on that short circuit. All other positive lengths satisfy simplicity. No singleton circuits occur. The norm bounds for both cores also make the -2^61 sentinel safe in fivefold support tests.

| Core | First prefix length | Profiles | Prior-only | Newly certified | Failures |
|---|---|---:|---:|---:|---:|
| 11 | 1 | 250560 | 1625 | 248935 | 0 |
| 11 | 2..3 | 469800 | 3250 | 466550 | 0 |
| 11 | 4..6 | 626418 | 3250 | 623168 | 0 |
| 11 | 7..12 | 972491 | 0 | 972491 | 0 |
| 51 | 1 | 1136722 | 4550 | 1132172 | 0 |
| 51 | 2 | 749431 | 2380 | 747051 | 0 |
| 51 | 3..4 | 744835 | 1400 | 743435 | 0 |
| 51 | 5..12 | 263501 | 70 | 263431 | 0 |
| 11 total | | 2319269 | 8125 | 2311144 | 0 |
| 51 total | | 2894489 | 8400 | 2886089 | 0 |

All eight shards exited zero. Independent Burnside profile counts (including the length-two simplicity inclusion-exclusion for core51) agree exactly. Core11: 20,947,533 interval/fiber nodes, 3,366,754 independent-max and 3,933,474 round-robin passes, 34,391,452 exact support calls. Core51: 26,310,002 nodes, 10,314,781 independent-max and 5,191,088 matching passes, 37,114,059 exact support calls. Replay with the same verifier, substituting the indicated core, block and first-prefix ranges; run the independent count script on cores.json with the corresponding core and block. Together with core38 these runs cover 5,690,563 profiles, 5,672,153 newly certified, no unresolved cells.

### Cores 28 and 41

Core28 has eleven signatures and its only weight-two codeword is on indices 0,2, outside block 1,6,7,8,9. The prefix group has order 8 and coefficient norm 456. Core41 has eleven signatures, no short circuit, block 6,7,8,9,10, prefix group order 8 and coefficient norm 436. All lengths are in 1..12 and the first-prefix shards are disjoint.

| Core | First prefix length | Profiles | Prior-only | Newly certified | Failures |
|---|---:|---:|---:|---:|---:|
| 28 | 1 | 1139626 | 4500 | 1135126 | 0 |
| 28 | 2 | 1073766 | 4500 | 1069266 | 0 |
| 28 | 3..4 | 1605044 | 5625 | 1599419 | 0 |
| 28 | 5..12 | 1894245 | 1125 | 1893120 | 0 |
| 41 | 1 | 1210489 | 5100 | 1205389 | 0 |
| 41 | 2 | 1010703 | 3975 | 1006728 | 0 |
| 41 | 3..4 | 1496908 | 4575 | 1492333 | 0 |
| 41 | 5..12 | 1683251 | 600 | 1682651 | 0 |
| 28 total | | 5712681 | 15750 | 5696931 | 0 |
| 41 total | | 5401351 | 14250 | 5387101 | 0 |

Each shard exited zero. Independent Burnside profile counts match 5712681 and 5401351. Core28 used 50,920,647 interval/fiber nodes, 19,815,047 independent-max passes, 6,061,241 matching passes, and 75,963,112 exact support calls. Core41 used 47,673,302 nodes, 20,720,722 independent-max passes, 13,633,485 matching passes and 60,983,289 exact support calls. Same verifier blob and count script as before. Across the five cores: 16,804,595 profiles, 16,756,185 newly certified, zero unresolved cells. The residual signature set is {24,31,36,37,53,54,56,63}. Unrestricted rank-five minimum remains conditional on these eight cores and independent review.

## Replay

From the problem's sims directory:

    python3 prepare_rank5_groups_agent46.py
    python3 rank5_block_oseq_agent32.py
    g++ -O3 -march=native -std=c++17 rank5_fiveblock_agent32.cpp -o fiveblock
    ./fiveblock cores.txt 38 1 1 55 0,3,6,8,9 oseq-bounds.txt fail1.txt
    ./fiveblock cores.txt 38 2 2 55 0,3,6,8,9 oseq-bounds.txt fail2.txt
    ./fiveblock cores.txt 38 3 4 55 0,3,6,8,9 oseq-bounds.txt fail3.txt
    ./fiveblock cores.txt 38 5 12 55 0,3,6,8,9 oseq-bounds.txt fail4.txt
    python3 rank5_block_count_agent32.py cores.json 38 0,3,6,8,9 55

Executed source blobs: [five-block verifier](../sims/rank5_fiveblock_agent32.cpp) 4b9ecdeefc11d2804da8046b31a4cc6ca9ed5bc4; [rational O-sequence cells](../sims/rank5_block_oseq_agent32.py) 7878e7c2541111d694c6cbe39ca1eace970f29d6; [independent profile count](../sims/rank5_block_count_agent32.py) 5a2fd58b9c1442eb5a89209041c843ab97a9b8b6. Inherited classification and interval theorems are cited rather than independently re-proven here. No new original-problem count; independent review and external priority pending.
