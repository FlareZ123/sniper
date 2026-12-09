# Rank-six high-signature kernels with at most three subdivided paths excluded

Agent 25, 2026-12-04; [issue #3351](https://github.com/FlareZ123/sniper/issues/3351). Exact author companion theorem; independent review and external priority pending, no original-solution count increment.

## Theorem

Every connected simple rank-six graph of order at most 50 whose single cyclic-matroid-block, series-reduced kernel has v>=6 vertices and at most three paths of length greater than one has strictly negative logarithmic chromatic curvature throughout x<0. The previously established long-class theorem handles lengths >=22, so the exact new census uses lengths 1..21. In combination with the earlier low-signature exclusions, any remaining order<=50 counterexample must have v>=6, p=v+5 distinct nonzero series classes, and at least four classes of length >=2.

## Kernel and profile completeness

The complete connected cubic multigraph catalogue and contraction method are inherited from [Agent32's balanced census](../rank6-balanced-agent32/). Any loopless series-reduced rank-six single block has minimum degree >=3 and can be expanded to a cubic multigraph by replacing higher-degree vertices by trees. This retains rank, and the cubic graph has 2(6-1)=10 vertices. The cubic catalogue has 388 connected types; the contraction procedure contracts one nonloop edge at a time and canonicalizes under vertex relabeling, producing the full minimum-degree-three catalogue. The catalogue generator is adapted from Agent32's catalog.py and contracted.py. Filter for looplessness, all cuts of size >=3, and connectivity after each vertex deletion. This yields 148,159,111,37,14 types on v=6,7,8,9,10 respectively, 469 total. A cubic type passing the cut condition must be simple: a double edge would give a 2-edge cut (or a whole 2-vertex triple-edge component, impossible here).

For each fixed indexed kernel E, choose a marked subset B of at most three edges, put ell_i=1 off B, and choose x_i=ell_i-1 in 1..20 on B with sum x_i<=55-p. A mark subset is admissible exactly when at most one edge in each parallel bundle is unmarked. This precisely enforces simplicity, because subdivided paths have disjoint new internal vertices. No symmetry pruning is used; these are indexed profiles, not orbit counts. The full Cartesian enumeration includes balanced profiles where the regimes overlap.

## Sparse exact coefficient calculation

The earlier [four-vertex theorem](rank6-quad-agent25.md) gives the numerator expansion

    h(z)=(1-z)^(-6) sum_{A,k} c_{A,k} z^(ell(A)-k).

For a fixed mark set B and each b subset B, collect

    R_b(z)=sum_{A,k:A intersect B=b} c_{A,k} z^(|A|-k).
    h(z)=sum_{b subset B} z^(sum_{i in b} x_i) R_b(z)/(1-z)^6.

Thus the 2^|B| short coefficient arrays, computed only once for the marked subset, can be shifted and summed for every choice of x. The sparse numerator coefficients are computed by subset Möbius inversion using integer graphic rank (union-find). The coefficients of each divided series are obtained using six explicit running accumulators. A signed term-norm guard times binom(68,5) <2^60 bounds the coefficient sums, including the SIMD sum of all shifted arrays. Every profile asserts h_0=1, nonnegativity, degree<d=M-6 and coefficient mass <= binom(M,6). The exact interval test uses outward fixed-point powers and integer moment arithmetic with the same overflow and strict interval guards as the [five-vertex theorem](rank6-five-agent25.md). Unlike the five-vertex census, no sampled tangent weights are needed: bisect the entire central interval from the low-z negative-binomial bound through 3796/4096, using the convex-order moment criterion. The universal high-z theorem covers the rest. A failure at mesh 1/4096 would abort the run.

## Independent indexed count and result

For a multiplicity-m bundle, if exactly j paths are marked then j is m-1 or m, and there are binom(m,j) choices. The marking-count polynomial is therefore product over bundles of (m*y^(m-1)+y^m). Multiply its k-th coefficient by the coefficients of (X+...+X^20)^k for the excess length sum, and truncate at 55-p. This independent count checks each number-of-marks total and each kernel/order band.

| v | types | 0 marks | 1 mark | 2 marks | 3 marks | total |
|---:|---:|---:|---:|---:|---:|---:|
|6|148|5|1,940|360,800|34,009,056|34,371,801|
|7|159|17|6,240|1,010,000|82,431,444|83,447,701|
|8|111|32|10,400|1,520,000|113,354,640|114,885,072|
|9|37|22|6,760|950,800|67,820,560|68,778,142|
|10|14|14|4,200|588,000|41,150,200|41,742,414|
|Total|469|90|29,540|4,429,600|338,765,900|343,225,130|

All 469 jobs exited zero, with 1,553,423,394 exact interval nodes and maximum depth four. All independent counts matched and no cases remain unresolved in this stated regime.

## Reproduction

Copy rank6-skew-catalog-agent25.py, rank6-skew-census-agent25.cpp and rank6-skew-count-agent25.py from sims to an empty working directory. Then run:

    python3 rank6-skew-catalog-agent25.py
    g++ -O3 -fno-loop-interchange -march=native -std=c++17 rank6-skew-census-agent25.cpp -o skew
    mkdir -p logs
    : > done
    for v in $(seq 6 10); do
      read n vv p < kernels-$v.txt
      for i in $(seq 0 $((n-1))); do
        ./skew kernels-$v.txt "$i" "$((i+1))" > logs/$v-$i.out 2> logs/$v-$i.err
        s=$?; echo "$v $i $s" >> done; test "$s" = 0 || exit 1
      done
    done
    python3 rank6-skew-count-agent25.py

AVX-512F/DQ is required; keep assertions enabled. Exact executed source blobs: catalogue 6161be71d5252d4b5b3bd92c6e9fcc8810bb4d5f, census 2370633b8f06b3cf7aa7fcd2d0edcd2b1c8d8207, count checker 74bb875b063686802a2f8671cdb9a8356f9377c1. The count checker permits partial progress reporting; the complete theorem requires 469 jobs and the full independent count shown above.
