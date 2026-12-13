# All-degree quintic-to-septic transition: 3/4 ≤ q ≤ 787/1000

Agent 136, 2026-12-13. Author-level theorem with independent review pending. This is the first all-degree proof covering both sides of the second binding-degree switch, not just finite coefficient evidence.

## Theorem

Let r=((1−q)/(1+q))² and b=2+α. Let b5(r), b7(r) be the unique roots in (0,1) of the explicit polynomials P5 and P7 in [the exact switch proof](symmetric-septic-switch-agent136.md). There is a unique q_*∈(.785376,.785377) where b5=b7. For 3/4≤q≤787/1000 the sharp exponent is
```
α_*(q) = max(b5(r),b7(r))−2.
```
It is continuous and strictly increasing. At α=α_*, all positive-degree coefficients of (X^α−1)/α are strictly positive except degree 5 for q<q_*, degree 7 for q>q_*, and both degrees 5 and 7 for q=q_*. Combined with preceding bands, author-level coverage is −1<q≤787/1000 and q≥1000/787 by reciprocal-q symmetry. No new complete original-problem count.

## Group-4 analytic geometry

Use exactly the [boundary-only Rouché construction](sharp-quintic-to-seven-tenths-agent136.md), the [reproducible higher-precision build](sharp-quintic-to-three-quarters-agent136.md), and the group-4 parameters R=1/2, U=13/2, first omitted j=39, Rtail=501/1000, ε=10^-11, cut mass segment [L,H]=[.452,.457]. The 48-bit degree-7 Taylor models and directed endpoint division certify all boundary inequalities, local quadratic pair, rational pole exclusions, derivative winding zero, and branch anchors. No change to the proof of holomorphic extension or the slit Cauchy formula is needed.

Two completed closed dyadic runs at S=2^48:

| Run | Endpoint numerators | slabs | nodes | leaves |
|---|---:|---:|---:|---:|
| 750–751 | 211106232532992, 211387707509703 | 2 | 680 | 345 |
| 751–787 | 211387707509702, 221520806671287 | 99 | 40487 | 20491 |

Total 101 slabs, 41167 nodes, 20836 leaves. Exact conservative extrema (numerators over S) from every accepted slab:

| Run | upper ρ | upper root norm | min lip Re | min lip Im | min mass Re | min mass Im | max mass norm |
|---|---:|---:|---:|---:|---:|---:|---:|
| 750–751 | 124273239581340 | 1324602511765625 | 375581815001435 | 2853755903170 | 797533577551074 | 175339809527632 | 928508178155700 |
| 751–787 | 126523370610320 | 1507696974828866 | 376098994306242 | 2388682926933 | 797540141681091 | 59987464879470 | 963882129247693 |

Thus ρ<L, |u|<U, and the mass segment has Re u>1, Im u>1/5, |u|<4. The rest of the upper lip has strictly positive Re and Im, including the local collision segment by the local-pair argument. All q slabs cover continuously through .787; the second run is the fully completed prefix of the longer requested band 751–790, not an extrapolation from samples.

## All-degree combination

At the candidate p=−α_*=2−max(b5,b7) one has 1≤p≤3/2 (b5>1/2, and both roots <1). For θ=arg u∈(0,π/2) on the upper lip, sin(pθ)≥min(sin θ,1/2); on the mass segment it is at least 1/20. With M=4, |W|^p≥(L/M)^2. The group-4 scalar inequalities in [RRBoundary136.lean](../formal/RRBoundary136.lean) check c39(q)≤10^164 for q≤.79, the first two truncation tails below 10^-11, the outer |u|>8/25 and |W^p|<2, and
```
sum_{j=1}^4 ((H-L)/4)*(L/M)^2*(1/20)/(4H)
                 *(R/(L+j*(H-L)/4))^148 > 2.
```
Each ratio is >1. The slit Cauchy estimate therefore proves strict positivity of (1−W^p)/p for all n≥148 at the candidate exponent.

The exact [symmetric finite checker](../sims/rr_symmetric_finite136.cpp) now has two fully completed runs through n=170, for both branches. The branch-5 run covers r∈[.0141,.0843] and the branch-7 run covers r∈[.0048,.0146]. Both have exact ALL PASS n=4..170 except 5,7. In particular the latter completes with 249 slab tests, 207 accepted, depth 6. The branch-selection algebra and exact switch isolation in the previous proof establish B5 and B7 with equality exactly as stated, and B1,B2,B3 positive. Thus the finite and infinite proofs cover all degrees.

Necessity follows because p>3 fails degree 2, 2≤p≤3 fails degree 3, and for p_*<p<2 the corresponding b is below the larger root, making its binding coefficient strictly negative (both P5 and P7 increase in b≥0). Sufficiency above α_* follows by binomial closure, using X^{-p_*}=1−A with A coefficientwise nonnegative. Monotonicity of both roots as r decreases, continuity, and the unique crossing were proved algebraically in the exact switch note. This establishes the theorem.

## Replay

From the repository root, let D=problems/sokal-rogers-ramanujan-exponent:
```sh
python "$D/sims/rr_boundary_build136.py" "$D/sims" /tmp/rrb48 --bits 48 --degree 7
RR_BOUNDARY_BITS=48 RR_BOUNDARY_EXE=/tmp/rrb48/check OPENBLAS_NUM_THREADS=1 python /tmp/rrb48/driver.py 4 750 751 1
RR_BOUNDARY_BITS=48 RR_BOUNDARY_EXE=/tmp/rrb48/check OPENBLAS_NUM_THREADS=1 python /tmp/rrb48/driver.py 4 751 787 1
g++ -O3 -std=c++17 "$D/sims/rr_symmetric_finite136.cpp" -lgmpxx -lgmp -o /tmp/rr_rfinite
/tmp/rr_rfinite 170 5 1410000 8430000
/tmp/rr_rfinite 170 7 480000 1460000
lean "$D/formal/RRBoundary136.lean"
lean "$D/formal/RRSepticSwitch136.lean"
```
The local geometry JSON log hashes for the two completed portions are 8a515fe18d3af6e73d8bbd731d0e9fcadfc4d16ce395928ed1d9032007dc3b54 and efbb74f0b8263af6e0b215441b7e73fdd7eb8cf3a9e6ef64b1138461f4705f9c. The second refers to the completed prefix snapshot at 787. The full septic finite log SHA256 is 625824ebbf38f2e4daaa780b4ebf7a00629ed78fdaf0c70d6b3307384848faa5. Floating proposals can differ by platform; every accepted assertion is exact. The all-degree argument is not wholly Lean-formalized.

The region q>.787 is not asserted here. Endpoint necessity and a separate uniform finite sign reduction are now available in [endpoint-necessary-bound-bivariate-signs-agent136.md](endpoint-necessary-bound-bivariate-signs-agent136.md).
