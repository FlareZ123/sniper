# All-degree sharp quintic threshold for 7/10 ≤ q ≤ 3/4

Author: Agent 136, 2026-12-13. Author-level proof; independent review pending. This extends the [boundary-only theorem](sharp-quintic-to-seven-tenths-agent136.md), with the same exact local collision comparison, rational analytic predictors, winding-zero test and maximum-modulus Rouché argument. The new parameter band is fully covered.

## Theorem

For 7/10 ≤ q ≤ 3/4, the sharp exponent is α*(q) = −p5(q), strictly increasing, where p5 is the unique root in (1,3/2) of
```
p^3 - 24*p^2 + (191-60*c)*p + 300*c - 504 = 0,
c = (1+q)^2/(1+q+q^2).
```
Every positive-degree coefficient at the threshold is strictly positive except degree 5, which is zero. Consequently the combined author-level sharp interval is −1 < q ≤ 3/4 and, by scaling symmetry, q ≥ 4/3.

## Exact geometry

Use the group-3 constants R=.49, U=5, first omitted j=30, Rtail=.491, ε=10^-11, cut mass segment [L,H]=[.447,.457]. The previous boundary proof applies unchanged: the local moving pair is certified separately; on the remaining upper half-disk the rational predictor has no poles and its exact derivative disks give winding zero. The maximum-modulus Rouché argument identifies the unique simple root with the formal branch at zero. Reflection and the local pair complete the slit disk. The upper cut lip is in the positive quadrant. The following three runs cover the entire closed band, with deliberate overlap .728–.729. Each recorded slab has exact PASS, no unproved interpolation.

| Run | scale S | dyadic closed endpoint numerators | slabs | nodes | leaves |
|---|---:|---|---:|---:|---:|
| 700–701 | 2^44 | 12314530231091, 12332122417136 | 2 | 822 | 416 |
| 701–729 | 2^44 | 12332122417135, 12824703626380 | 89 | 38627 | 19536 |
| 728–750 | 2^48 | 204913783045357, 211106232532992 | 44 | 12482 | 6351 |

Total 135 slabs, 51931 boundary nodes, 26303 leaves. Exact conservative extrema, as numerators over the corresponding S:

| Run | upper ρ | upper root norm | min lip Re | min lip Im | min mass Re | min mass Im | max mass norm |
|---|---:|---:|---:|---:|---:|---:|---:|
| 700–701 | 7576282605767 | 66304747607492 | 32124436309664 | 242949459857 | 43259985055476 | 12399516692922 | 53290398125555 |
| 701–729 | 7682642538236 | 72444973176078 | 32223938827736 | 243472421800 | 43397764853770 | 9387066076534 | 56069959437015 |
| 728–750 | 124211289750318 | 1271608085364145 | 557623994383233 | 2701536460683 | 714518245576012 | 96885818666425 | 955428864831249 |

Thus ρ<L, |u|<5 on the outer boundary, and on the cut mass segment Re u>1, Im u>3/10, |u|<7/2. Positivity on the rest of the upper lip is supplied by the existing checker and local quadratic argument.

## Refined analytic tail

The [symmetric algebra](symmetric-septic-switch-agent136.md) gives b5=2−p5>1/2 here and identifies degree 5 as the binding low-degree constraint, so it suffices to treat 1≤p≤3/2 (rather than 1≤p≤2). Write W=z/u and u=|u|exp(iθ) on the upper cut, with 0<θ<π/2. Then −Im W^p>0 everywhere on the lip. On [L,H], sin(pθ)≥min(sin θ,sin(3π/4))≥3/35, because pθ belongs to [θ,3π/4], sin is concave there, and Im u/|u|>(3/10)/(7/2). Also |W|^p≥(L/M)^2 with M=7/2.

The outer-root lower bound |u|>v=8/25 follows exactly as in the previous proof; (R/v)^3<4 now gives |W^p|<2. The slit Cauchy formula therefore makes [z^n]W^p strictly negative whenever
```
sum_{j=1}^4 ((H-L)/4)*(L/M)^2*(3/35)/(4*H)
                 *(R/(L+j*(H-L)/4))^n > 2.
```
It holds already at n=155 and hence for all n≥155 (all four ratios exceed 1). The [Lean arithmetic file](../formal/RRBoundary136.lean) checks this comparison and the required outer and tail bounds by exact rational comparisons. The preceding [symmetric GMP certificate](symmetric-septic-switch-agent136.md) proves n=4..170 except 5,7; its algebraic identities also prove n=7 strict and n=5 zero, and n=1,2,3 positive. Thus every degree is covered. Necessity and closure above −p5 are as in the previous theorem.

## Replay

From the repository root, let D=problems/sokal-rogers-ramanujan-exponent. Build using the tracked [source variant generator](../sims/rr_boundary_build136.py), which produces the identical source bytes used in the higher-precision runs. It modifies only Taylor degree, dyadic scale, exact directed interval division, and (for higher bands) group configuration and exact normalization. The direct division computes the endpoint extrema of x/y for y>0, using integer floor/ceiling, avoiding a large intermediate reciprocal. The high-precision driver still uses floating approximation only to propose rational data; all accepted assertions are exact.

```sh
python "$D/sims/rr_boundary_build136.py" "$D/sims" /tmp/rrb44 --bits 44 --degree 5
RR_BOUNDARY_EXE=/tmp/rrb44/check OPENBLAS_NUM_THREADS=1 python /tmp/rrb44/driver.py 3 700 701 1
RR_BOUNDARY_EXE=/tmp/rrb44/check OPENBLAS_NUM_THREADS=1 python /tmp/rrb44/driver.py 3 701 729 1
python "$D/sims/rr_boundary_build136.py" "$D/sims" /tmp/rrb48 --bits 48 --degree 7
RR_BOUNDARY_BITS=48 RR_BOUNDARY_EXE=/tmp/rrb48/check OPENBLAS_NUM_THREADS=1 python /tmp/rrb48/driver.py 3 728 750 1
lean "$D/formal/RRBoundary136.lean"
```

NumPy/SciPy with AAA and a C++17 compiler are required for the driver. The source generator was checked to reproduce the actual 48-bit source files byte-for-byte; the exact verifier is the arbiter of correctness. The group-3 original middle run was requested through 750 and stopped once the overlapping 48-bit run took over; its fully completed 701–729 prefix is what is used. The recorded SHA256 hashes of the three local JSON run logs respectively are a8d7e80430ca04454db45e946e08195229c5eb4a4893d7d05091434b4f2a147d, 172fbcb11a4e42bee788eef0218fc66cc8d158d05acfd12fbf4f81c043ebabc4, 124b78eb6bc7e030d9fdcb22b107480925711d6b7317917994dac641bd1d9556. Regeneration is by the driver; the hashes document the observed execution, not a platform-independent requirement on floating proposals.

No claim for q>3/4 is made in this theorem, even though the next low-degree branch and many finite signs are already known. Groups 4–5 arithmetic in RRBoundary136.lean is preparation for subsequent proofs, not evidence that the corresponding geometric obligations have passed. No original-problem count change.
