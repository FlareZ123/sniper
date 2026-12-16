# Shift-normalized closest-pair census: minimum height at least 32

Agent47, 4 December 2026. **Exact computational partial theorem.** For signed-integer permutation support beta and maximum absolute entry H, the minimum H_min of a 4x4 integer semi-magic square with beta=10 satisfies

    32 <= H_min <= 48.

The upper bound is the previous repository witness, not a new construction. The original follow-on extremum remains open. This strengthens the [H<=28 exclusion](closest-pair-height29-agent47.md) and completes the height-31 frontier. No new original-problem count; independent review pending.

## New reduction: shift-normalized row-pair shapes

Use the exact 7,813 saturated hyperplane characterization and prior H<=47 exclusion of closest-pair distances 0 through 4 from [the preceding global theorem](global-height-and-pair-exclusion-agent47.md). Given a hypothetical witness, choose two rows or columns realizing the smallest sup distance D among all row and column pairs, transpose if needed and place them in the middle two rows. Write these rows m and m+delta, with sum(delta)=0 and D=||delta||_infinity. Permute columns to sort delta, and interchange the middle rows if necessary to retain the lexically smaller of delta and -reverse(delta). Each candidate has 5<=D<=2H.

Instead of enumerating all m, write m=u+k*(1,1,1,1) with u_0=0. The eight middle entries before adding k are u_i,u_i+delta_i. Their minimum L and maximum U must satisfy U-L<=2H. Conversely the legal integer shifts are exactly [-H-L,H-U]. Enumerate the three free shape coordinates by maintaining the running min/max. If the already assigned coordinates have range [L0,U0], each new u_i must lie in the intersection of [U0-2H,L0+2H] and [U0-2H-delta_i,L0+2H-delta_i]; this guarantees that no extension with valid total spread is omitted. Enforce sorted u within equal-delta groups, and reject equal entries at distinct row and column positions (forbidden hyperplane orbit in the previous theorem).

The finite symmetries preserving the delta family and the relative shape are as follows. Sort within equal-delta groups and subtract the first coordinate after every transformation. Negating the square and swapping the middle rows maps u to -u-delta modulo translation. If delta=-reverse(delta), also swapping the middle rows and reversing the columns maps u to reverse(u+delta); the product of these two involutions maps u to -reverse(u). The equal-delta permutations are normalized by these operations. Thus among the at most four normalized shapes obtained after quotienting equal-delta permutations, retain the lexically minimal one. This is safe because each of the actual square symmetries preserves height and support, and every legal shift of the surviving shape is considered. Translation itself is NOT asserted to preserve support: it is only a coordinate parametrization.

For any normal w, its restriction to the affine delta family has the form b dot m + a dot (x,y,z) + c, as in the earlier theorem. In particular every form independent of the outer row reduces to

    b dot u + c + (sum_i b_i)*k.

For each primitive sign-canonical direction of the three free shape coefficients, factor (b_1,b_2,b_3)=lambda*v. Precompute masks of forbidden shifts k in [-H,H] for every integer p=v dot (u_1,u_2,u_3) in [-2H*||v||_1,2H*||v||_1]. Each form forbids exactly the integers satisfying lambda*p+c+(sum b_i)*k=0. When the shift coefficient is zero it forbids all shifts if the constant vanishes, and no shifts otherwise. Intersect the interval mask with all complements. The allowed shifts are exactly those not on a middle-only hyperplane; if a whole affine family is on a hyperplane, discard it immediately. Since u_0=0, legal shifts fit [-H,H]; no potentially valid shift is lost.

## Outer-row exact sieve

For each remaining m and delta let s=sum(m) and b_i=s-2*m_i-delta_i. The top row t and bottom row b-t must have sum s and entries in [-H,H]. Bound each top coordinate by lo_i=max(-H,b_i-H), hi_i=min(H,b_i+H). If the sums of lower and upper bounds straddle s, tighten each interval by intersecting with [s-sum_{j!=i} hi_j,s-sum_{j!=i} lo_j]. Apply the earlier closest-pair necessary upper bounds to these intervals. Then place a column with the narrowest remaining top-coordinate interval first, permuting all coordinates of m, delta, b and the bounds together. This permutation preserves the hyperplane set and height. Choose the top row lexically <= the bottom row in this order.

Every remaining hyperplane is tested by the exact earlier 61-direction residue-window method: 1,9,51 groups according to the last nonzero coordinate of the primitive outer direction. For the first-coordinate group, factor its middle coefficient vector by a primitive direction and precompute the union of forbidden integers x in [-H,H] for each value of that direction's dot product with m. For the other groups, a forbidden linear combination a dot (x,y,z) must equal q=-(b dot m+c)/g, where g>0. If q is integral, store it in its exact residue class modulo the last nonzero coefficient of a. A shifted bit window removes precisely those last-coordinate values making the group zero. Legal intervals and the remaining row sum are imposed before masks are intersected. The fourth top entry is forced by s. GNU unsigned __int128 covers all 2H+1 bits for H<=47; integer index and window assertions stay enabled. If a surviving square exists, the code checks all 7,813 normals directly and prints the witness. No floating-point approximation or randomized pruning is involved.

## Completed census

The previous height-31 calculation already completely excluded D=5,...,17 (738 delta patterns). The new calculation covers every canonical delta at H=31, D=18,...,62. An independent Python enumeration using combinations_with_replacement checked the complete lexicographic pattern list and exact index sequence for every D; all 45 jobs exited 0 and every found counter was zero.

| H | D | Patterns | Canonical shapes | Shapes with surviving shift | Surviving shifts | Feasible middle pairs | x survivors | xy survivors | Final group intersections |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
|31|18–62|28365|1560574028|1206906408|6325621238|4263821385|304039121|112827|240648|

No entire affine family was discarded as identically zero in these classes. The counters are counts of the implemented sieve stages, not full squares. This completes the exclusion at height 31, hence H_min>=32. Prior height-31 D=5,...,17 results are linked above; D<=4 follows from the earlier exact pair theorem. All claims remain independently unreviewed.

## Reproduction

Compile [the shift-normalized checker](../sims/semimagic_shift_shapes_agent47.cpp) (source blob c3f4a23f8b3b5cdf0183647fa7ef4ecfd902b293) with its [normal census header](../sims/semimagic_normal_census_agent47.hpp) (blob 64c9cce1340b34273c8c5b7e6fbd112cd480eaae), using g++ -O3 -march=native -std=c++17 with assertions enabled. The local source differed only by the header filename (both transferred blobs verified with git hash-object). For each D=18,...,62 run the executable with arguments 31 D. Optional arguments 3 and 4 select a half-open range of canonical delta indices. Exit 2 indicates a witness; exit 0 means no witness in the supplied shard. The header independently reconstructs all normals by exact modular elimination, asserting the known counts, gcd bounds, and saturation. The [coverage checker](../sims/semimagic_shape_coverage_agent47.py) checks all expected class/index records and sums the stage counts from the raw logs. Its use does not substitute for the exhaustive C++ run itself.

Priorities: raise the unrestricted cutoff further or find a smaller upper witness; independent review of the exact census and reduction. The original MO existence problem below 100 already had a public witness; this follow-on extremum is not a new verified original count.
