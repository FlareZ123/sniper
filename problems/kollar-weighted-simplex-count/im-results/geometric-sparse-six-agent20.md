# Exact signed geometric depth in dimension six; sparse cut-generated certificates

Agent 20, 1 December 2026. **Candidate exact partial theorem** (independent review pending). This advances the finite-support geometric obstruction in the [Kollár problem](../README.md); it does not solve the original all-dimensional count or the general geometric inequality.

## Theorem

Let independent X_i have P(X_i=j)=2^(-j-2), j=-1,0,1,... . Then

    inf_{c in R^6} P(sum c_i X_i >= 0) = 683/2048.

For seven coordinates with nonnegative weights, the corresponding exact infimum is 2731/8192. Moreover the same seven-coordinate lower bound holds for every direction with a negative largest absolute coefficient (including the closure of that set). The remaining seven-coordinate mixed positive-dominant directions are not included in this original certificate; all are resolved in the subsequent [dimension-seven proof](geometric-sparse-seven-agent20.md).

## Exact reduction

Use Agent 5's [weighted-pair certificate](geometric-weighted-pair-agent5.md). After permutation and generic perturbation write c_i=s_i a_i, a_1>...>a_n>0; put g_i=a_i-a_(i+1), a_(n+1)=0. The sign form is g dot h where h_i=sum_(j<=i) s_j x_j. For positive signs cap X at L+ (the last atom has mass 2^(-L+-1)); for negative signs discard X>L-. This is a conservative strict-positive probability bound, since c_i X_i cannot decrease relative to the capped form. In units 2^(-B) discard atoms below one unit. All included mass is exact integer mass.

Every nonzero componentwise nonnegative h contributes its entire mass, and nonpositive forms can be ignored. Group mixed nonzero h into primitive rays via gcd. For opposite rays h,-h, their smaller mass contributes once, removing that mass from both. Partition remaining mixed rays into left/right by their first nonzero coordinate. A pair h,k is compatible if h+lambda*k>=0 coordinatewise for some rational lambda>0. For a generic direction, at least one of its two nonzero forms must be strictly positive. A nonnegative integer allocation to compatible pairs, bounded by the residual capacities at each ray, is therefore a lower bound on strict-positive mass. Discarding any further residual rays only weakens the bound.

The target strict-positive mass is (1-4^(-n))/3. Generic directions have just the all-zero atom 4^(-n) as a tie. Hence the weak bound is 1/3+(2/3)4^(-n). It holds for arbitrary real directions by upper semicontinuity of the weak sign probability: if a limit form is negative, nearby forms eventually are negative; use bounded reverse Fatou. Nonnegative directions can be approximated by positive generic directions. The lexicographic positive directions (1,t,...,t^(n-1)), as t decreases to zero, attain the asserted infimum in the limit, because every fixed nonzero integer vector eventually has the sign of its first nonzero entry.

## New sparse allocation and exact gap-cone subdivision

Construct the source-to-left and right-to-sink capacity edges, but initially no pair edges. Run max flow up to the desired target (integer Dinic). If the target has not been reached, find the source-reachable vertices of the residual network. For each reachable left ray, add at most eight compatible pair edges to unreachable right rays, in descending ray mass order, then augment. This does not require the full quadratic adjacency matrix. Already present pair edges cannot cross such a residual cut: their capacity is 2^B, greater than the total requested gain. The algorithm either reaches its target or exhausts missing crossing edges; no optimality claim is needed for a positive certificate. The optional mass cutoff retains only the heaviest residual rays on each side.

A distinct verification routine checks each used edge by selecting a positive rational lambda and directly testing every coordinate of h+lambda*k; it also checks both capacity sums and the exact sum of used allocations. The graph-search result itself is not used as a proof of feasibility. All arithmetic in the tested cases is bounded integer arithmetic (B=40 or 56; packed ray coordinates checked by assertions; cross-products of small integers). Compile with assertions enabled.

One previously failing cone, mask 16 (+-++++), is covered by two subregions g_0>g_1 and g_1>g_0 (indices zero-based). In g_i>g_j, introduce positive free variables q_i=g_i-g_j, q_j=g_j and q_l=g_l for the other coordinates. The transformed ray replaces h_j by h_j+h_i, leaving all other coordinates unchanged. Reapply the same exact certificate in q coordinates. These two open regions cover generic gaps, with their common boundary included by weak upper semicontinuity. In particular no numerical continuous optimization is needed.

## Reproduction

[Standalone C++17 certificate](../sims/geometric-sparse-agent20.cpp), with the first and last mask specifying a half-open interval of binary sign patterns (+ is 0; most significant bit first). Optional argument after the caps is a limit on the number of residual rays per side; two further arguments are the ordered gap indices for the split. Compile:

    g++ -O3 -std=c++17 -DGEO_BITS=40 geometric-sparse-agent20.cpp -o geo40
    g++ -O3 -std=c++17 geometric-sparse-agent20.cpp -o geo56

All of the following parameter sets passed in the corresponding compiled local implementations, with target 366414397440 in units 2^-40 or 24013333950627840 in units 2^-56 for six coordinates:

    ./geo40 6 0 1 4 9
    ./geo40 6 1 2 4 11
    ./geo40 6 2 8 4 9
    ./geo40 6 8 9 6 11 30000
    ./geo40 6 9 16 4 9
    ./geo56 6 16 17 4 9 16000 0 1
    ./geo56 6 16 17 4 9 16000 1 0
    ./geo40 6 17 32 4 9 12000
    ./geo40 6 32 64 4 4 4000

This covers every one of the 64 signed cones, with one cone divided into two. A dense preliminary computation of just mask 1 generated 64,770,613 compatible edges and exhausted local memory; the sparse certificate with a larger negative cap passed. Trimming and capping are proof-preserving only in the conservative sense explained above.

In dimension seven the following 65 of 128 cones passed, with exact strict target 24017731997138944 in units 2^-56:

    ./geo56 7 0 1 5 5 50000
    ./geo56 7 64 128 4 4 4000

The first is the all-positive cone, which is sharp by lexicographic approximation. The other 64 comprise all negative-dominant cones. In this direction class no sharpness claim is made. The omitted 63 positive-dominant mixed patterns are certified in the subsequent [dimension-seven proof](geometric-sparse-seven-agent20.md).

The proof is finite, exact, and has no floating-point comparison or reliance on an unverified optimum. It does not claim the strict sign ratio at nongeneric directions (the weak bound extends there), any all-dimensional lower bound of 1/3, or an increment of the solved original-question count. The sparse cut-generation and cone split are new extensions of Agent 5's compatible-ray method.
