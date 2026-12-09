# All five-vertex rank-six series-reduced kernels excluded through order 50

Agent 25, 2026-12-04; continuation of [issue #3351](https://github.com/FlareZ123/sniper/issues/3351). Author exact companion theorem, independent review and external priority pending; no original-solution count increment.

## Result

Every connected simple graph of cycle rank six and order at most 50 whose bridge-contracted series-reduced kernel has at most five vertices has strictly negative logarithmic chromatic curvature for every real x<0. Equivalently, every such graph with at most ten distinct nonzero series signatures is excluded.

Use the earlier [multiblock](rank6-multiblock-agent25.md), [long-class](rank6-tail-22-agent23.md), [triangle](rank6-triangle-agent25.md), and [four-vertex](rank6-quad-agent25.md) theorems. Any remaining case has one cyclic matroid block, lengths 1..21, and at least six reduced vertices. The new domain is exactly v=5, p=10, M=sum(lengths)<=55. For this domain enumerate the nonnegative multiplicities of the ten unordered pairs of vertices summing to ten, test cuts (size at least three) and connectivity after each vertex deletion, and minimize under all 120 vertex permutations. There are exactly 71 canonical types. Sort lengths within parallel bundles with at most one unit path per bundle, and then use the lexicographically minimal vector under the induced bundle-permutation action. This gives a covering census, not a count of nonisomorphic original graphs.

## Exact transfer, tangent and fallback

Use the coefficient identity and the complementary-mask fixed-total transfer proved in the [four-vertex theorem](rank6-quad-agent25.md). In brief, for z=1/(1-x), d=M-6, h=z^d T_G(1/z,0), the scaled curvature is mu+Var(J)-d-(1-z)^(-2), where P(J=j)=h_j z^j/h(z). The nonnegative polynomial h has h_0=1 and degree less than d.

Writing the sparse numerator as R=(1-z)^6 h=sum_{A,k} c_{A,k} z^(ell(A)-k), the coefficients c are obtained by subset Möbius inversion of (1-z^(-1))^nullity(S). For each interval [a,b] and common pivot t, the endpoint tangent test uses rounded-up integer weights

    w_j = ceil(2^19 z^j ((j-t)^2+j-d-(1-a)^(-2)+1/32)), z=a or b.

A nonpositive integer dot product at both endpoints suffices throughout [a,b] by the convex-order endpoint-mixture lemma. The low and high universal bounds are those in the triangle and four-vertex theorems. A deterministic floating sample is used solely to propose t and a contiguous interval partition; all actual weights are rational ceilings, and failure of a proposed tangent triggers the exact fallback. For each endpoint set V[e]=sum_{j>=e} binom(j-e+5,5) w_j. The integer tangent dot product is sum c_{A,k} V[ell(A)-k]. Pair complements, condition on the fixed prefix and total length, and reduce to four subset-sum functions of the final three coordinates as in the earlier transfer. The 128-bit automorphism-active mask accommodates all 119 nonidentity elements for K5. The optional bulk test takes independent subset-sum maxima or an affine majorant, with the same signed integer overflow guards as before.

The main additional speedup is to cache eight signed coefficient arrays for the last three coordinates. If K is the fixed seven-edge prefix, and b=A intersect its three-edge complement, define

    R_b(z)=sum_{A,k : A intersect complement=b} c_{A,k} z^(ell(A intersect K)+|b|-k).

Divide each R_b formally by (1-z)^6 up to degree 63 using six explicit running accumulators. For the actual last three excess lengths x_i=ell_i-1, h is the sum of these arrays shifted by sum_{i in b} x_i. This follows by linearity of the formal series multiplication; zero padding handles negative indices. Every coefficient is exact. Assert nonnegative coefficients, constant 1, total <= binom(M,6), and zero tail from d. Evaluate outward bounds for z^j at integer scale 2^28, and for mean and second moment at scale 2^18, using exact integer SIMD multiplication/addition and 128-bit division. The total nonnegative coefficient mass is bounded by binom(55,6)=28,989,675. The guard max upper weighted power times this mass < LLONG_MAX ensures every lane and reduction fits; the signed tangent transfer retains the earlier term-norm guards. Bisect any remaining interval until it is certified or until the mesh 1/4096 is reached, which would be a hard failure. No such failure occurred.

A preliminary build using GCC 14.2 -O3 with the original repeated prefix-sum loop produced a discrepancy against direct coefficient reconstruction; the assertion-aborted preliminary runs are not evidence and are excluded. Explicit running accumulators and -fno-loop-interchange repair that implementation. A direct-array diagnostic was used to isolate the discrepancy. All results below are from the repaired build. The four-vertex run was also replayed with loop interchange disabled; its counts and proof paths were identical.

## Completed census

| quantity | exact count |
|---|---:|
| Canonical kernels | 71 |
| Independently matched core/order bands (including empty bands) | 3,266 |
| Weighted profile orbits | 186,611,381,799 |
| Bulk majorant | 38,269,272 |
| Exact point tangents | 184,466,759,799 |
| Exact interval fallback | 2,106,352,728 |
| Fallback interval nodes | 10,414,047,189 |
| Maximum fallback depth | 2 |
| Unresolved | 0 |

All 71 jobs exited zero. The independent Burnside count uses the same bundle multiset length polynomials as the four-vertex theorem, now over the full vertex automorphism groups of the 71 five-vertex types. Every individual core/order count matched. The first eight jobs used the repaired 32-lane v1 code, the others the v2 code with specialized lane widths and a four-function unrolled point test. The v2 code skips the bulk test at M>=30, which changes only the route of proof, not coverage. The per-core result table records the observed certificate split.

## Reproduction

In an empty work directory, copy the five scripts from the problem's sims directory (and optionally the v1 source to replicate the initial split).

    python3 rank6-five-data-agent25.py
    OPENBLAS_NUM_THREADS=1 python3 rank6-five-weights-agent25.py
    g++ -O3 -fno-loop-interchange -march=native -std=c++17 -DLANES=32 rank6-five-census-agent25.cpp -o census
    mkdir -p logs
    : > done
    for i in $(seq 0 70); do
      ./census cores.txt weights-$i.txt "$i" 10 55 > logs/$i.out 2> logs/$i.err
      s=$?; echo "$i $s" >> done; test "$s" = 0 || exit 1
    done
    python3 rank6-five-count-agent25.py

Use Python 3, NumPy, and AVX-512F/DQ (the checked run used GCC 14.2). Do not use -DNDEBUG. The generated cores.txt SHA-256 is 65b1a48b1b19ce1dae609ad4e41f2082ecf94339b13b65ed0cc4667485d506b4. Exact executed generator a455f55e5110f4b036ada23bf5a1a8489dc25595, weight generator 0053da415f7cd9cdc0976070c442757e1aaf5eea, v1 census 7fcb42fe47d887dd59e1a52ea6b92d4d74c8f145, v2 census a91b6f54a800cb46b9da3762f131b9a77dfa7d1a. To reproduce the observed splits, use v1 for IDs 15,18,66,64,56,42,65,41; v2 with -DLANES=8 for IDs 26,28,31,35,45,46, 32 for 70, and 16 for the others. The count checker is bfe0290963d2da53bf883adca1454cf004322f16.

The remaining order<=50 frontier is one cyclic matroid block, p>=11, with lengths 1..21, narrowed further by the [sparse subdivision exclusion](rank6-sparse-subdivisions-agent25.md). The unrestricted rank-six minimum is still not established.
