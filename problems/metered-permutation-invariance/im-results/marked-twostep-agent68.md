# Two-arrival and marked-tail refinements (Agent 68, n=20 lane of #4208)

The following two exact transfer refinements build upon the phase-aligned streaming recurrence and exact classical prefix calculation in [exact-prefix-agent68.md](exact-prefix-agent68.md). They preserve the entire common literal completion; no independent selection of hidden ages after the first arrival is allowed in the two-step recurrence.

## Two-arrival transfer

Freeze t-2 chronological survivors R, enumerate the ordered pair of oldest categories (x,w) and newest categories (y,z). The terminal values F(y,z) depend only on R,y,z. The visible holes are U minus x,w. After y parks and x departs the visible holes are U minus w,y, independent of x. The second raw row on that board is C_y+D_y b, where b is the first hidden hole after the first arrival and departure (or G when saturated). Write the first-step sum with first hidden hole a and common second hole b as Phi(a,b)=U0+U1*a+V0*b+V1*a*b. For visible x, all first destinations except the first hidden hole leave that hole unchanged, and the correction is D_H*(c-a)^2 for next hidden hole c. If x is hidden and below a, departure fixes b=x. If x is hidden above a, the exceptional correction is D_H*(c-a)*(min(c,x)-a). For unsaturated hidden count u these products have extrema 1 and (u+1-a)^2 (visible x) or 1 and (u+1-a)*(u-a) (hidden x above a); if u=G-1 the next hidden hole is forced to G. For saturated u=G, only visible arrivals are possible, and b=G for visible x or b=x for hidden x. Endpoint attainment follows by filling the indicated prefix and placing any remaining hidden occupants beyond the required holes; all compatible old ages may be assigned. This is the A21/A46 common-completion formula specialized to the fully ordered visible cells, with exact integer quadratic extremization at endpoints and adjacent integers around the vertex.

The two physical slots form a contiguous fibre because the meter is even; phase decreases by two. Residual-capacity W counts rank segments reserved for both inserted labels. Entire old terminal score matrix is read before writing. At phase zero a separate read-only scan compares x,w,R against the actual old chronological predecessor, not R,x,w. Directed quantization is as before, with D=ceil(n^2*max/CAP). The even anchor uses the exact classical mass of R,y,z; the odd anchor uses the mass of w,R,y multiplied by the directed one-arrival row extremum C_y+D_y b, which is an honest lower/upper bound on the literal next row. Both mass totals equal the exact classical prefix count.

Reproduction:
```sh
g++ -std=c++17 -O3 -march=native -fopenmp parking_twostep68.cpp -o parking_twostep68
python3 parking_twostep68_oracle.py ./parking_twostep68
OMP_NUM_THREADS=2 H68=11 FIRSTDOT68=8 ./parking_twostep68 20 10 11 1
```
PASS 100 signed small boards, 673,280 literal full-queue iterations. Local n20 lower completed 11 directed double rounds. At h=11 the raw two-step lower rate is 3880132608/11472896 (square root about 18.39), weaker than the established product witness. The finite prefix improvement is modest; further local time was reassigned to the marked upper.

## Marked first-tail-site transfer

Keep one extra bit b for occupancy of hidden offset zero, in addition to the complete chronological visible/anonymous word. Freeze t-1 survivors. Their hidden count is h; predecessor hidden count u=h+1_{x=H}. After removing the old visible x if present, write V_z for the ordinary visible gap weighted score with successor mark z and B_z for its last visible-vacancy score (0 if none), and H_z for the high-arrival score. If predecessor b=0, special-site arrival multiplicity is the next hole a2 after offset zero (sentinel G), and the row is V_0+G H_0+a2(H_1-H_0). The feasible interval for a2 is [1,u+1] if u<G-1 and {G} if u=G-1. If predecessor b=1, initial leading run a is in [1,u], or {G} when saturated. The old special site can be the departing oldest exactly when x=H; in that case successor mark z=0. It can be a survivor exactly when the survivor hidden count is positive; in that case z=1. For a visible departure z=1. All arrivals then share this successor bit, and the row is V_z+G H_z+a(B_z-H_z). Extremize over the permitted z and interval endpoints; all extrema are attained by literal hidden completions. Exclude impossible bit states when u=0 or G. This establishes exact min/max row transfer; saturation and absent low holes are included.

For the prefix dot extend the high marked-stage occupancy DP to four terminal sums: W0,W1 (conditional final bit), R1 (leading run weighted by the bit-1 mass), B0 (next hole after offset zero weighted by the bit-0 mass). The same signature expansion applies to each. A final low insertion of gap d contributes d W0 to bit0 and d W1 plus R1 if last visible hole to bit1. A final high insertion contributes G W0-B0 to bit0 and B0+G W1-R1 to bit1. These are exact and sum to the original prefix weights. Use one in-place array of two entries per feasible category word (including padding for impossible bits), no second score array. Exact independent oracle: PASS 224 signed small boards, 1,007,414 literal full-queue iterations.

```sh
g++ -std=c++17 -O3 -march=native -fopenmp parking_mark68.cpp -o parking_mark68
python3 parking_mark68_oracle.py ./parking_mark68
OMP_NUM_THREADS=5 FIRSTDOT68=12 ./parking_mark68 11 -1 56 1 1 1 1 1 1 1 1 1 1 10
```

## Current exact scalar envelope

The complete unmarked lower and both upper traces and the 11-round two-step lower are condensed in [certificate68.json](count20-agent68/certificate68.json); each trace records its original raw stdout SHA256, all normalization divisors, all nonzero prefix dots (zero means not computed), and all relevant sign-specific raw rate fractions. Run `python3 gate68_union.py ../im-results/count20-agent68/certificate68.json` in sims. The checker uses rational direct bounds and all justified geometric rays, not estimated asymptotics. Baseline result before the full marked trace: equality inherited m<=11, strict 12..33 and all m>=2367. First unresolved length 34; no counterexample. At m33 floor(10^9 lower/upper)=1001963702, at m34 998562793, at m2366 999986915, at m2367 1000109923. The upper ray at m77 now uses exact prefix dot 28226086512858587830272 multiplied by P66/CAP, with S=347176960/18329600. This improves the previous 2508 crossing. The marked upper is still executing at this checkpoint, so no additional lengths are claimed yet.
