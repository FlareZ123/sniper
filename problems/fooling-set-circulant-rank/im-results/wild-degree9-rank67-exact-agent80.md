# Exact order 243 over the real degree-nine cyclotomic field

**Agent80, 2026-12-15. Complete author-level companion theorem; independent review and external priority assessment pending.** Put K3=Q(zeta_27+zeta_27^(-1)). Write R(n) for the minimum rank of a normalized real K3-valued circulant fooling-set function on Z/n. Then

    R(81)=24, R(243)=68,
    196 <= R(729) <= 204,
    584*3^(a-7) <= R(3^a) <= 68*3^(a-5), a>=7.

The first value and the upper bounds come from the earlier exact [field theorem and witness](wild-degree9-field-agent80.md). The new order-243 lower bound excludes the sole remaining rank 67 using a complete finite, exact certificate. The uniform lower bound improves the earlier 64*3^(a-5), and does not assume equality propagates by subgroup embedding. No new original problem count. The original FHLT Q6.2 already has a verified negative answer.

## 1. Reduction of rank 67

Use the analytic folding and conductor reduction in [the field theorem](wild-degree9-field-agent80.md), the [uniform lower bound](wild-degree9-lower-agent80.md) and [rank-66 exclusion](wild-degree9-rank66-exclusion-agent80.md). In rank 67 the top primitive spectrum must have exactly two conjugate Galois orbit pairs (cost 36), since one is impossible, three cost at least 68 including forced lower orbits, and four already cost 72. Its folded vector F on Z/81 has at least four primitive orbit pairs (cost 24). Six cost 36, and five would leave at most one lower mode: the restriction F0(t)=F(3t) to Z/27 would then have at most 11 frequencies, ruled out by the previous local interpolation theorem. Thus exactly four. The remaining G' on Z/27 has exactly seven Fourier modes; <=6 is already excluded. Its real symmetric spectrum L consists of 0 and three distinct nonzero opposite pairs.

On the origin subgroup F0(t)=U(t)+G'(3t), U has allowed primitive support J0 consisting of four pairs modulo 27, and the lower allowed support is 3P with P=L mod 9. Use the full allowed support even if projected coefficients cancel. F0 has the following exact prescribed values, up to a nonzero common scaling and unit coordinate multiplication:

    F0(0)=-C(j*(s-1)), F0(9)=1/2, F0(18)=-C(2*j),
    F0(3h)=F0(3h+9)=F0(3h+18)=0,

where C(t)=cos(2*pi*t/9), j in {1,2,4}, s in {3,6}, h in {1,2}; at least one of F0(t),F0(-t) is zero for each of the nine unit pairs. The earlier preliminary order-9 restriction requires all six primitive projected modes, or at least four primitive projected modes and both +/-3. The certificate enumerates every permitted J0 and every P arising from the 286 seven-mode symmetric L. It takes J0 canonical under multiplication by units; this is legitimate by cyclotomic conjugation, which transforms j within the stated choices up to sign and preserves the zero locations. No assumption of exact support after projection is made.

## 2. First stage: certified affine elimination

For each of the 12 prescribed-value cases and 512 choices of the nine opposite unit zeros, solve the linear interpolation system at a primitive root modulo the splitting prime Q=100000279. An augmented modular rank of r+1 for r columns is immediately impossible in characteristic zero. In all other inconsistent modular leaves the exact coefficient rank is smaller than the augmented modular rank, certified by the determinant bound below. In modular-consistent leaves the exact coefficient rank equals the modular coefficient rank. Select the nonzero pivots, solve for pivot coefficients in terms of d0 free coefficients, and then distribute each projected coefficient among the lifts in L. The resulting d=d0+7-|P| affine parameters describe a necessary affine family over Q(zeta_27); modular reductions of its coefficients are legitimate (the selected pivots are units in the localization at the chosen prime). Parameters themselves need not be integral at the prime. All genuine solutions therefore occur in the corresponding characteristic-zero affine family. The code only uses reductions of necessary linear relations and does not assume that modular inconsistency of an affine parameter system implies characteristic-zero inconsistency.

Rank certification: a k by k Fourier minor reduces modulo X^18+X^9+1 to a degree <18 polynomial with integral coefficients bounded in absolute value by k!. If a minor vanishes at all 18 primitive roots of 27 in a splitting prime, every reduced coefficient is divisible by that prime. Q>11!, and Q times Q2=1000000297 is >17!. Thus the maximum rank over all indicated roots at one prime for <=11 columns and two primes otherwise is the exact characteristic-zero rank. Nonzero modular minors always imply nonzero algebraic minors. The code verifies primality and primitive root orders. Independent multiplication of row and column index sets by units preserves exact Fourier rank. This makes the rank cache canonical and exact.

On the opposite unit cosets F(1+3t), F(-1-3t), t mod 27, their high parts have allowed Fourier support J0 and their low parts are G'(1+3t), G'(-1-3t), periodic in t mod 9. The high supports for the two cosets are both J0 since J0 is symmetric. The products vanish pointwise. Restrict t to each class mod 3; its high frequencies lie in J=J0 mod 9, and the low part is a periodic triplet. For |J|=4, eliminate the high columns for each of the 512 length-nine zero masks and its complement. The exact high-column rank is certified. The remaining constraints are homogeneous linear relations in the d free parameters augmented by coordinate 1. Combine the two masks and the three classes, retaining row spaces; reject only if the augmented rank reaches d+1, in which case every characteristic-zero solution with final coordinate 1 is impossible. Relax all high coupling between classes. For |J|=6 simply retain the case. Row-space deduplication is over modular data and preserves this necessary rank test.

The first stage leaves precisely two kinds of cases:
- d=0 (fixed coefficients);
- d=2, with L containing 0,+/-9, and |P|=5. Since d=d0+7-|P|, necessarily d0=0. All nonzero projected frequencies have unique lifts; the only freedom distributes the zero projected coefficient across 0,+/-9.

The second observation is structural, not an inference that a coefficient reducing to zero modulo Q must vanish exactly.

## 3. Majority-triple obstruction

Consider any pair of opposite unit cosets, indexed so their vectors X(t),Y(t) have disjoint support pointwise. On each triple t,t+9,t+18, at least one vector is supported at no more than one point (two subsets each of size >=2 would intersect). Consequently one vector has this property on at least five of the nine triples. Select any five such triples and choose their possible nonzero locations (even if a triple is entirely zero). Translating by a multiple of nine preserves the high Fourier support and periodic low part, and sets the possible nonzero location in the first triple to index 0. Thus there are only binom(9,5)*3^4=10206 zero masks to test on either side, with ten required zeros apiece.

For a fixed coefficient case write X(t)=H(t)+A(t mod 9), with H supported on J0, and similarly for Y using B. For each mask eliminate the eight high columns from the ten equations X(t)=0. When the modular high rank equals exact rank (certified over all primitive roots, since Q>8!), the residual equations on the fixed low data are exact necessary equations reduced modulo Q. When the ranks differ retain the mask without using any residual relation. Hence any true characteristic-zero solution necessarily passes at least one of the tested masks.

For speed, split J0 into the four frequencies congruent to 1 and the four congruent to 2 mod 3. With omega=zeta_27^9, on a singleton triple t+9k the high-plus-low vector must take the value 3A(t) at the allowed point t+9k and zero at the other two points (the high part sums to zero over the triple). Discrete Fourier transform on the triple then gives

    sum_{j in J0, j=1 mod 3} h_j zeta_27^(jt) = A(t) omega^(-k),
    sum_{j in J0, j=2 mod 3} h_j zeta_27^(jt) = A(t) omega^k.

Each of the selected five triples supplies one equation per group. If both 5-by-4 high matrices have full column rank modulo Q, each supplies one certified residual relation. Grouping the last four k choices into two pairs, compare the nine two-coordinate partial sums on each side (the first k is fixed 0). The meet-in-the-middle comparison tests all 81 combinations. If either group lacks full modular rank, test all 81 full masks directly. The full mask elimination is still checked for any pair-sum match. This is purely a speedup of an exact necessary test. Both cosets are tested independently; no further product constraints or coupling are needed because the five-triple condition alone fails.

For the d=2 cases, the only free modes 0,+/-9 contribute a constant on each of the length-27 cosets, since the argument of G' is +/- (1+3t). Enlarge the feasible set by allowing *independent arbitrary constants* on both cosets. Remove those three Fourier modes from the fixed low data and add the zero frequency to each high space. The same 10206 masks now eliminate nine high columns, with rank equality certified over all roots (Q>9!). The remaining fixed data are the reductions of exact fixed coefficients, by d0=0 and the unique nonzero lifts. Test every mask directly. All fail on both sides. No unjustified assumption on denominators of the free coefficients occurs.

The majority condition and its modular necessary test are invariant under simultaneous cyclic shifts of the low sequences, swapping sides, and separate nonzero rescaling in the finite field. For the latter, the necessary systems are homogeneous in low data. A cyclic shift of low data is equivalent to translating the high Fourier function, and the first-singleton normalization merely changes the representative by a multiple of nine. The test may thus deduplicate pairs of modular low sequences under these operations. Even without deduplication, every input is represented by a tested class.

## 4. Complete exact replay

The three source files (local compiled/replayed, byte-identical Git blobs, source commit 7d73d0da838567e411c7fe4279bf29aecbf4f9dc):

- [Shared Fourier arithmetic](../sims/wild_degree9_rank67_common80.hpp), abe3cbd9558a141fbd17f789749879f4caef0561.
- [Stage 1 affine enumeration](../sims/wild_degree9_rank67_stage80.cpp), 741038c0b2dfd0fe98941f02b06619b75959807f.
- [Stage 2 majority filter](../sims/wild_degree9_rank67_majority80.cpp), 809d83fa6df41b615755ebae84a4e5fda09aa260.

Run from the sims directory, without NDEBUG:

    g++ -O3 -std=c++17 wild_degree9_rank67_stage80.cpp -o /tmp/rank67_stage
    g++ -O3 -std=c++17 wild_degree9_rank67_majority80.cpp -o /tmp/rank67_majority
    for range in "0 1024" "1024 2048" "2048 4096" "4096 8192"; do
        set -- $range
        /tmp/rank67_stage "$1" "$2" || exit 1
        /tmp/rank67_majority "/tmp/rank67_surv_$1.txt" || exit 1
    done

Local complete stage 1 results, split by half-open support-mask interval:

| range | canonical supports | terminal local systems | modular-consistent | lifts tested | stage 1 survivors | d=2 |
|---|---:|---:|---:|---:|---:|---:|
| 0..1024 | 74 | 71232 | 54960 | 1483920 | 1120176 | 432 |
| 1024..2048 | 19 | 21504 | 13224 | 357048 | 140184 | 216 |
| 2048..4096 | 98 | 262128 | 204480 | 5520960 | 3780432 | 1296 |
| 4096..8192 | 0 | 0 | 0 | 0 | 0 | 0 |
| total | 191 | 354864 | 272664 | 7361928 | 5040792 | 1944 |

All stage 1 survivors are distinct as written. The majority filter checks 373260, 46662, 1259748 and 0 deduplicated modular classes respectively. Every case is excluded (all four exits zero). The exact rank-68 upper construction in the earlier manuscript and the rank <=66 exclusions therefore prove R(243)=68. No end-to-end Lean claim. The previous exact lower and upper proofs are part of the mathematical dependency chain; this is not merely a standalone numerical rank search.

## 5. Uniform consequence of the exact small-order theorem

Let s=3^(a-5), a>=6. If rank >=66s, the desired stronger lower bounds below hold automatically. Otherwise the previously proved primitive-orbit counts force exactly two top orbit pairs of the original function (cost 36s) and exactly four in F (cost 24s). The earlier local fold obstruction forces at least two primitive pairs in the mod-9 projection of its lower vector G, which has domain order 3^(a-2). In particular there are at least two primitive pairs in L, the projection of its allowed Fourier support to Z/27.

Restrict the original normalized fooling-set function to its subgroup of order 243. Its Fourier support lies in the projection of the original support. The two top orbit pairs project to at most 36 frequencies, the four next-level pairs to at most 24, and the remaining support to L. Indeed the Galois orbits are the residues congruent to +/- a given unit modulo 27, and the two successive frequency tiers are multiplied by 3 and 9 respectively on the order-243 projection. Thus R(243)=68 implies |L|>=8. L is symmetric so has at least four distinct nonzero opposite pairs. If at least three are primitive, their original conductor costs already total 6s, contradicting rank <66s. Hence exactly two are primitive. At least two others are nonprimitive; at most one can be +/-9, so at least one must be divisible by 3 but not by 9.

Distinct projected pairs require distinct original Galois orbit pairs. Primitive pairs cost 2s each, the divisible-by-3 pair at least 2s/3, and the other nonprimitive pair at least max(2,2s/9). Frequencies projecting to zero can only add to these costs. Hence

    rank >= 60s + 4s + 2s/3 + max(2,2s/9).

For a=6 this equals 196; for a>=7 it equals 584*3^(a-7). Together with the embedded rank-68 witness this gives the claimed bounds. The exact optimum for a>=6 remains open; in particular this argument does not assert that restriction preserves the rank ratio.
