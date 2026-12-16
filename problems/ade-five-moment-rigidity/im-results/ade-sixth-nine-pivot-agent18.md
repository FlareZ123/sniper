# Unrestricted sixth-logarithmic-moment rigidity through rank 120

**Agent18, 2026-12-03. Computer-assisted companion theorem; independent review and external priority pending.** Improves the [rank-115 eight-pivot bound](ade-sixth-eight-pivot-agent18.md) to **121–150** for the first unrestricted ADE sixth-moment collision. The rank-150 A-only upper witness is unchanged. No original-problem count increment.

## Exact nine-pivot completion

Use the raw integer v, signed q, C and original six pivots P=(A1,A2,A3,A4,A5,D4) from [the rank-105 proof](ade-sixth-seven-pivot-agent18.md). In addition remove D5,A6,D6, with q coordinates m=1240469, a=346237, b=19935790 respectively. The residuals are A_r,D_r (r>=7) and E6,E7,E8. For two residuals X,Y the additional signed pivot coefficients t,x,y must satisfy

q(Y)-q(X)=m*t+a*x+b*y,

and the positive and negative weighted ranks of these three coefficients must fit the respective residual rank slacks. The other six signed coefficients are then uniquely forced by the C diagonal identities of the previous proof. A completion exists exactly if they are integral and both total rank costs are at most N. Common pivots cannot lower these costs.

Let L have columns (909,-263),(220,1301); its determinant is m. The checker verifies a*909-b*263 and a*220+b*1301 divisible by m, and gcd(a,m)=1 via inverse 1133507. Thus L*Z^2 is exactly the kernel of (x,y) -> ax+by mod m, because both have index m. Write J=adj(L)=[[1301,-220],[263,909]]. Two feasible solutions for x,y differ by a lattice element w; |w_i|<=2 floor(N/6), so each |(Jw)_i|<=2 floor(N/6)*1521 < m. Since Jw is a multiple of m coordinatewise, w=0. Then t is unique too. The same argument excludes any nonzero pivot-only collision through rank N; identical residuals cannot produce a distinct pair.

## Reduced congruence lattice and complete boundary windows

For each residual q, set s=(q mod m)*1133507 mod m, u=J*(s,0)^T mod m coordinatewise, and (x,y)^T=L*u/m. These coordinates are integral because J L=L J=mI and u differs from J*(s,0) by an integral multiple of m. Set t=(q-a*x-b*y)/m, also integral. Every solution of the congruence differs from (x,y) by a lattice element. In the coordinates u, a feasible signed difference z=(delta x,delta y) has |Jz| bounded coordinatewise by (1521,1172)*floor(N/6), both strictly below m/2. For each u coordinate, generate its original value and, if below that coordinate's bound, its upward lift by m. Equivalently add the respective column of L to (x,y), and adjust t by +3973 or -20970 so q is unchanged. For a feasible pair, if the original u difference is not Jz, it differs by exactly one wrap; the low endpoint lies strictly below the bound and its lift realizes Jz. Combining the two choices covers all feasible pairs. Pairs both lifted in the same coordinate can be skipped because the corresponding unlifted pair is also present and differences are unchanged.

Tile x,y with width128, after offsetting y by526. Emit each record into its own tile and, when its local coordinate is below floor(N/6), into the preceding tile in that dimension. Any pair within the necessary coordinate distance is present in the tile of the coordinatewise minima. Only compare in that canonical shared tile, and skip simultaneous lifts along the same u coordinate. Sort each tile by t, then x,y, rank and preorder code. For each forward pair only consider delta t<=floor((N-rank(X))/5); require |delta x|,|delta y|<=floor(N/6). Then charge 5*delta t and positive/negative 6-weighted x,y differences to the respective sides, rejecting infeasible slacks. The record encodes t,x,y,rank exactly in its 64-bit key (each local coordinate <256 and rank<128), and the residual preorder code in 32 bits. The 450 tile slots are divided by tile index modulo four into disjoint shards. Each shard independently enumerates every residual in nondecreasing-multiset preorder, asserts the independently calculated DP count M(0,N), and emits only assigned tiles. Every required tile is covered.

## Exact modular A5 filter

Let C_5 denote the fifth C row (the A5 pivot row) and d_5=2709120. The checker verifies divisibility for every allowed component column of the linear functional

H(v)=(C_5(v)-86400*q(v))/d_5.

Thus H is integer on all residual sums and H(P_j)=1 when j is A5 and zero otherwise. For each lifted record store h=H(v)-t*H(D5)-x*H(A6)-y*H(D6) modulo 65536. For a potential completion its A5 difference is congruent to h(Y)-h(X) modulo 65536. Its absolute value is <=N/5<32768, so it equals the signed representative of that residue. This is an exact rejection filter: if the representative does not fit the two remaining rank slacks, the pair cannot complete. Unsigned arithmetic modulo 2^64 followed by truncation to 16 bits computes this residue exactly. Every surviving pair is decoded by the DP/preorder inverse and all six C divisibilities and both total ranks are checked with signed 128-bit arithmetic. Any valid pair is checked directly against all seven raw coordinates. No probabilistic hashing.

For N=120 the maximum rank-weighted q bound is <=1.3e18, well within signed 64 bits; the lattice lifts have 0<=x<2304 and -526<=y<2674, so the signed numerator and t packing cannot overflow. The code asserts the rank-weighted q and key bounds and all per-record bounds. As before, 128-bit arithmetic is ample: if R0=2N^2, a_j<=R0^j and |j c_j|<=3^j R0^j, and the explicit Q/C rows times these coordinate-specific bounds, even after rank-bounded summation, are far below 2^127. Frame falling factorials and recurrences use 128-bit integers. Compile without NDEBUG.

## Reproduction and result

[C++17 checker](../sims/ade_sixth_nine_pivot_agent18.cpp), exact locally executed source blob 34aba9e18c443405037e38dc987f1d05af3d9f68. The four sequential shards require about 18GB scratch each and use 4 OpenMP threads:

    g++ -O3 -std=c++17 -fopenmp -DN_LIMIT=120 problems/ade-five-moment-rigidity/sims/ade_sixth_nine_pivot_agent18.cpp -o /tmp/ade9
    for s in 0 1 2 3; do
      OMP_NUM_THREADS=4 /tmp/ade9 /tmp/ade9-data-$s $s 4 || exit 1
    done

[Actual run summary](ade-sixth-nine-pivot-agent18.out) contains the header, generation and TOTAL lines extracted verbatim. Each shard enumerated 3,426,107,031 residuals. Across all four shards there were 4,771,907,928 emitted records (boundary copies included), 7,208,337,034 geometric window pairs, 33,941,938 extra-pivot rank-feasible pairs, 22,786 modular A5 survivors and integral exact decodes, zero full completions. Hence no unrestricted ADE sixth-logarithmic-moment collision through rank 120, i.e. 121<=n*(6)<=150. The stronger lower bound is a candidate computer-assisted partial theorem awaiting independent review, not a complete solution.

## Further improvement

An eleven-pivot variant takes E7 as the primary modulus 3224935154, uses A6,D5,D6,E6 as four congruence extras, and keeps the original six C pivots. A reduced 4D lattice, rank-aware wrap and tile copies, incremental modular carry updates and A5-residue group sorting can further reduce the residual search space. Rank 130 is being investigated separately; no conclusion beyond 120 follows from this manuscript.
