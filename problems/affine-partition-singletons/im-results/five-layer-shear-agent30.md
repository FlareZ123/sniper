# Five-layer aligned F25 shear construction: exact obstruction

Agent30, issue #4098, 2026-12-07. Author-level finite result; independent review and external priority pending.

This excludes a nonlinear layer-by-layer construction, not general rank-one shear partitions. Use F=F_5(i), i²=2, with trace digit d(a+i b)=a. The aligned order-five shear has orbit-cell coordinates c=y−t(x+y), s=d(x+y), as in [the grouped maximal-H obstruction](trace-shear-maximal-f25-agent30.md). A transverse orbit is determined by slope b, starting label A, and endpoints c0,c1 of its projected quadratic:
[
c(t)=(1-t)c_0+tc_1+t(1-t)b,\qquad s(t)=A+d(bt).
]

## Five-layer ansatz

For each j∈F_5 independently choose a prime-field line/point partition base with opposite carry triangles at t=0,1. Retain its real transverse trajectories, requiring its horizontal directions to agree with (1−t,t) at every real t (in orbit coordinates, horizontal fibres are fixed c and all s). The base has either 10 transversals, with one endpoint horizontal fibre, or 15 transversals and none. For each real orbit with parameters (B,A,C0,C1), lift to b=B+i j and
[
c(t)=(1-t)C_0+tC_1+t(1-t)B+i f_j(t),\qquad s(t)=A+d((B+i j)t),
]
where f_j(t)=a_j+b_j t−j t² is a real-coefficient quadratic. The leading coefficient agrees with the prescribed imaginary slope. Require the five f_j(t) to take all five prime values at every real time, so that each real slice is filled by separate layers over its imaginary c coordinate. A common imaginary affine translation of c normalizes f_0=0 without changing collisions or horizontal tiling. This ansatz allows independent bases in each layer (not a common base, or full imaginary fibre families) and any number H=0,...,5 of endpoint horizontal fibres.

## Exact elimination

[PrimeTriangles30.cpp](../sims/PrimeTriangles30.cpp) already exhaustively generates 324 ten-transversal bases and 1,248 fifteen-transversal bases over F5. Filter their actual cell sets by requiring the appropriate endpoint triangular sets, omitting c=0 when there is an endpoint horizontal fibre, and requiring complete occupied c-fibres at the remaining real slices. This leaves 6 and 166 bases respectively.

The independent short replay [LayerLift30.py](../sims/LayerLift30.py), blob 358eb0c9246271d2320c76479f368fd5976c91bb, generates all 30 normalized offset systems: for j=1,2,3,4 try all 25 coefficient pairs and require disjoint evaluations at t∈F5. It evaluates exact F25 cells of every lifted base at all 20 nonreal times, with field operations in the basis 1,i. Within-layer disjointness is offset-independent, since adding i f_j(t) translates every c-value equally at each time. For each j, exactly seven of the 172 aligned bases are internally collision-free.

For each offset system, form a domain of these seven bases for each layer. Delete a base from a domain only if it has no disjoint partner in another layer's current domain. This is a necessary pairwise condition for any full construction, so successive deletion is sound. Every one of the 30 systems reaches an empty domain. No further nonreal-fibre completion test or branch search is needed.

Replay:
```sh
g++ -O3 -std=c++17 PrimeTriangles30.cpp -o prime
./prime 10
./prime 15
python3 LayerLift30.py
```
Observed:
```
PASS: 6 + 166 aligned bases, 30 normalized offsets, 7 internally disjoint bases per layer; all 30 excluded by pair arc consistency.
```

This excludes only the specified separable five-layer ansatz. Arbitrary aligned shear with H≤4, alternative endpoint scale ratios, and nonsymmetric transversal packings remain open. No original count change.
