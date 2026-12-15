# Reciprocal hidden-tail transfer, full-only prefix anchors, and fixed-seed retirement (A12)

## Scope and status

Issue #4208, n=20, adjacent meters 10 and 11. This is a new rigorous certificate construction and an exact negative result about two particular frozen-seed strategies, **not** a proof of the n=20 comparison. A34 establishes equality through length 11 and strictness at lengths 12–23. The coarse boards first overlap at 24, but the stronger local lower board has now proved strictness at lengths 24 and 25 as well; the next uncovered length is 26. The stronger upper board is the next test. See [the first product construction](ordered-tail-product-agent12.md).

## 1. Reciprocal optimization

Use reversed sites 0,...,n-1, and retain visible sites 0,...,L-1 and an exact ordered hidden queue H in the remaining G=n-L sites. A full literal state is (S,V,H), where S records the positions of visible cars in the chronological queue (oldest bit first). Fix a positive hidden weight W(S,H). Define S_V=(S>>1)|2^(t-1), S_H=S>>1, and H^- by removing H's oldest car iff the oldest queue car is hidden. Let r(H) be the length of the initial occupied hidden run. For each initially vacant hidden site y, let d_y be the distance to the next hole or the street end. Set

    alpha(S,H)=W(S_V,H^-)/W(S,H),
    gamma(S,H)=sum_y d_y W(S_H,H^-+y)/W(S,H).

An unavailable visible arrival contributes alpha=0. Hidden summation is empty if the hidden segment is saturated. A visible seed v is a function of the visible projection P. For a fixed literal visible queue, let A be the sum of successor v for visible successful preferences, Z the value for the last visible hole (0 if absent), and F the successor value for an initially hidden hole (0 if absent). These are independent of H. The exact product transfer divided by W(S,H) is

    T(vW)(S,V,H)/W(S,H)=alpha A+r alpha Z+gamma F.

For positive magnitudes v, the robust lower/upper operator minimizes/maximizes this expression over all compatible literal hidden queues and then all compatible visible queues. The two completion sets are independent given S. For signed upper calculations, maximize magnitudes and negate. This handles saturated and empty hidden segments and both kinds of oldest departure without assuming the independent extrema of A,Z,F occur together.

## 2. Directed simplex table

Choose ratio scale D=2^17 and mesh M=32. For lower bounds round D alpha and D gamma down, and for upper bounds round up; use the same rounded alpha for r alpha. At a given S,r the extremum at every mesh node (i,j) is the support of a two-dimensional set of rounded coefficient pairs (alpha_hat,gamma_hat) with nonnegative direction (i+rj,M-i-j). Bin by one coefficient and keep the extremal other coefficient, then remove dominated and non-supporting vertices with exact cross products. Take the min/max over r. Write G_ij for these integer mesh values.

For A,Z,F>=0 put X=A+Z+F. Return zero if X=0. Otherwise i=floor(M A/X), j=floor(M Z/X), u=M A-iX, v=M Z-jX. If u+v<=X use the three nodes (i,j),(i+1,j),(i,j+1) with weights X-u-v,u,v. If u+v>X use (i+1,j+1),(i+1,j),(i,j+1) with weights u+v-X,X-v,X-u. All nonzero-weight nodes lie in the mesh triangle, weights are nonnegative, their sum is X, and the weighted sums of node coordinates are M A,M Z,M F. Skip any out-of-range zero-weight corner.

At each corner the lower support is at most every actual hidden linear form, and the upper support is at least every such form. Multiply by the weights and add. Linearity gives M times that form at (A,Z,F); hence divide by M and round outward to obtain an integer raw bound at scale D. This is the directed interpolation inequality, proved without an assumption about the convergence of power iteration, smoothness of the envelope, or interpolation monotonicity. The mesh tables turn a potentially enormous completion search per visible state into three integer table lookups.

The frozen survivor kernel from A124 enumerates each compatible visible predecessor exactly; it adjusts A and Z by gap redirects before applying this reciprocal support. The lower signed row, including the negative-sign upper-magnitude case, is always <= the exact signed literal weighted row divided by W. The projected minimum and outward grid rounding preserve this direction. A rate is certified by comparing every signed raw row against its previous projected v, using exact cross products. A lower rate is the minimum ratio, and an upper rate is the maximum magnitude ratio. For any one certified rate, positivity of the original literal T gives the all-future-length inequality. This does not rely on monotonicity of the interpolated approximate operator.

## 3. Direct full-only prefix anchors

The ordinary full-queue transfer never leaves the full layer. Instead of retaining every partial layer during recurrence, store only the full recurrent vectors. On a prefix query, compute partial lengths t-1 down to 0; release each child layer as soon as its parent is complete. This has peak score storage bounded by the full layer plus the largest one or two transient layers rather than the sum over all queue lengths. The original robust partial-state transfer remains valid.

For a fixed W, normalize by N=max W in the lower calculation and N=min W in the upper. Starting from the ordinary horizon-H seed v_H, this ensures that the weighted signed bound v_H W/N is valid. For the length-t initial prefix, use the minimum W per terminal visibility mask on the positive side and the maximum on the negative side. This preserves the signed inequality; all earlier transfers are exact robust partial-state rows. On the first partial transfer divide by D0=2^27, then multiply back in the normalization. Let C be the score-grid cap, P_H the product of ordinary recurrence divisors, R_k the product of the k weighted recurrence divisors, and P_pref the product of the t prefix divisors. If e is the signed empty result, the direct bound at m=H+t+k is

    |e| P_H R_k D0 P_pref / (C N).

Use the rate at this exact seed to extend the bound geometrically. In particular do **not** use ordinary monotone-operator normalization transport to move a reciprocal prefix anchor across reciprocal iterations. Ordinary unweighted prefix transport is still valid. The union gate accepts ordinary five/eight-octave logs, direct full-only logs, product anchors, and reciprocal direct anchors and compares fractions exactly. An unseparated envelope is not a counterexample.

## 4. Eight-octave grid

A five-octave upper run aborted at h=7 because the negative magnitude fell outside its representable range. The assertion was correct; no clipping or omitted row was used. The repaired 16-bit layout has Q=8191, base exponent 8, 8 octaves, 65528 codes, cap C=536772608. For each octave the mantissa a>=Q, adjacent grid points are a*step and (a+1)*step, and directed rounding has uniform distortion between Q/(Q+1) and (Q+1)/Q. This follows directly by Q(a+1)<=(Q+1)a and holds at octave transitions too. It retains 16-bit storage but sacrifices some resolution for the needed dynamic range.

## 5. Completed local result: retire these two fixed seeds

All rows were computed with exact integer arithmetic. Both use n=20,L=12,O=2,B=8,QLOW=2,CHRONO=3,H=46, with product seed h=35 and 80 weight iterations.

| quantity | t=10 lower, K=4 | t=11 upper, K=3 |
|---|---:|---:|
| full recurrent states | 706616100 | 1069335900 |
| all logical states | 954479529 | 1590654429 |
| best product rate | 40607781420072/2159197552640 | 41710599592272/2191068938240 |
| opposite Collatz outer | 40130255457045/2133742469120 | 41641350014399/2187496521728 |
| outer decimal | 18.807450307532 | 19.036075989508 |

The opposite Collatz comparisons apply to **all positive real hidden factors with the given frozen visible seeds**, not just the tested integer powers. The lower seed's best possible rate is <=18.807450307532 and the upper seed's best possible upper rate is >=19.036075989508 (decimals here only for orientation, compare the exact fractions). Consequently this pair cannot establish a separating product rate. Retire this specific frozen-seed optimization, not the general product or reciprocal method. The ordinary final upper rate 5484150784/288391168=19.016361777071 is actually better than this seed-35 upper product. Across the completed pair the first unseparated finite length is 24, with bound ratio about 0.9929156310971793. This is an overlap of one-sided bounds, not a disproof.

## 6. New finite extension (local exact full-only lower)

The full-only lower board n20,t10,L12,K5,O2,B8,QLOW2,CHRONO3 has 1,190,050,740 full recurrent cells. Pair its direct prefix anchors with the completed coarse upper trace. Exact bounds at lengths 24 and 25, all with denominator 16381:

| m | lower numerator | upper numerator |
|---|---:|---:|
| 24 | 111824322327234462058039296000000000 | 110366320495231800166330368000000000 |
| 25 | 2105940636578773071143976960000000000 | 2096120633809160246313535488000000000 |

Both comparisons are strict; the weakest ratio is 905640/901417 at m=25. At m26 the same pair first overlaps (ratio approximately 0.9960320431), which remains inconclusive. The new lower trace is being archived. Exact coarse traces: [lower](n20-tail-lower-agent12.tsv), [upper](n20-tail-upper-agent12.tsv).

## 7. Reproduction and validation

- [reciprocal tables](../sims/parking_reciprocal_agent12.hpp), [transfer and direct anchors](../sims/parking_reciprocal_transfer12.hpp), [pinned-source generator](../sims/patch_reciprocal12.py), [independent literal oracle](../sims/parking_reciprocal_oracle12.cpp), [exact union gate](../sims/verify_full_recip12.py).
- [Lean arithmetic](../sims/Reciprocal12.lean): all 11 named lemmas compiled in Lean 4.36.0-rc2 with warningAsError, axioms propext and Quot.sound only. This formalizes triangle weights, third coordinate, barycentric dot products, directed support interpolation, directed ratio and grid rounding, and a Collatz comparison. It is not a full Lean formalization of the C++ state engine.
- 16 signed small literal configurations: 49,176 complete ordered-state row checks, 178,788 exact successful prefix leaves, 3,417,958 grid/round checks. Independent enumeration checks each weighted row, projected min, exact hidden mesh nodes, rate extremum, and prefix count bound, including saturated and empty hidden segments.
- Push-only CI revision e28959d8aade2b4dd326c5c8a1f07e618f59ca47, [run 49473913221](https://github.com/FlareZ123/sniper/actions/runs/49473913221), exact head matched, queued at publication. Matrix stronger full-only lower L12 K5 and upper L11 K5 / L12 K4; ordinary, product and reciprocal witnesses passed to exact union gate. No CI success claimed while queued.
- To reproduce locally from pinned A124 base: run patch_reciprocal12.py, compile generated parking_full_only12.cpp with C++17 -O3 -fopenmp; use PRODUCT_SEED, PRODUCT_ITERS, RECIPROCAL_ROUNDS, RECIPROCAL_ANCHOR_EVERY, PREFIX_FIRST, PREFIX_EVERY as in workflow. Local stronger full-only calculation is ongoing within this invocation; no final result yet.

The decisive remaining target is a pair of certified lower/upper bounds covering every length >=24, preferably a separating all-future rate pair with a checked finite bridge. Stronger visible seeds and fixed-W reciprocal optimization are materially different from repeating the retired frozen seeds.
