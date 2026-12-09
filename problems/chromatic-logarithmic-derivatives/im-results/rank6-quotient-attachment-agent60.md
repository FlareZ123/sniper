# Rank-five long-class attachments via rank-four quotient transport (Agent60)

Date 2026-12-04, [issue #3351](https://github.com/FlareZ123/sniper/issues/3351). Exact computer-assisted companion theorem; independent review and external priority pending. No new original-problem count.

**Theorem.** Let H be a connected simple graph of cycle rank five, and let G be formed by gluing a simple cycle along one edge or one vertex of H. Suppose |V(G)|<=50 and H has a nonzero binary cycle-signature class (series class) of length at least 10. Then G has strictly negative second logarithmic derivative of its chromatic polynomial for all real x<0.

This is independent of the ordered-cycle-pack exclusions in [the previous theorem](rank6-ordered-pack-sum-agent60.md), and covers rank-five roots with no large ordered pack. Combined with the earlier results it leaves only root maximum class length <=9, attached cycle length 7..22, and the previous residual pack and structural restrictions. The unrestricted rank-six minimum is still open.

## 1. Reductions and exact identity

Use the notation of [Agent44's long-class theorem](rank5-long-class-agent44.md): for connected simple X with graphic rank d, z=1/(1-x), h_X(z)=z^d T_X(1/z,0), and index J tilted by h_j z^j, let S(h)=E[J]+Var(J), F(h,d)=S(h)-d. Then the scaled log curvature is F(h,d)-(1-z)^(-2). Under a clique sum h is multiplicative when the common clique is an edge or vertex, and d increases by L-2 for edge gluing and L-1 for vertex gluing of an L-cycle. Hence edge gluing upper bounds both, and for the root H the new scaled curvature is at most its own scaled curvature plus
    C_L(z)=S([L-1]_z)-(L-2).
Here [k]_z=1+z+...+z^(k-1). Root bridge contractions only decrease the vertex cost without changing h or its nonzero series lengths, which is safe for an upper bound.

The [short-cycle theorem](rank6-rank4-clique-agent60.md) covers L<=6. The [rank-six long-class theorem](rank6-tail-22-agent23.md) covers L>=23: the L-1 edges of the new path opposite the common edge belong to one nonzero class. It also covers any original root class a>=23. Extend the root cycle-space basis by the new cycle; only the common edge can have its signature changed from (v,0) to (v,1), leaving at least a-1>=22 identical nonzero signatures. Vertex gluing does not change any original signatures. The [uniform high-z theorem](rank5-long-class-agent44.md#3-uniform-high-z-theorem) covers z>=949/1024 for order<=50. It remains to handle 7<=L<=22, 10<=a<=22, and 0<z<=949/1024.

Mark a maximum root class a, and delete that class (contract its signature in the dual representation). The rank-four quotient C has total nonbridge length M_C, graphic rank d=M_C-4; disconnected components can be wedged to preserve the cycle matroid, h and d. The quotient is simple, since it is obtained by deleting edges of a simple graph and discarding isolated vertices. The exact geometric-tail identity in Agent44 gives
    h_H=(C-z^s B)/(1-z),   s=a-1,
where C also denotes its h-polynomial, B has nonnegative coefficients supported in [0,d], B(1)=C(1), and the cumulative coefficient mass of B is at most that of C at every cutoff. This follows from B=C-(1-z)A where A is the length-one root specialization, nonnegative by the activity expansion with the marked class ordered first. The root's graphic rank is d+s. The vertex budget gives d+a+L<=52 and M_C<=49-a. For a>=10, M_C<=39.

## 2. Simultaneous all-lift and all-attachment bounds

Define K=z^s B/C and alpha=s+mu_B-mu_C, where mu is the tilted mean and V the tilted variance. By the cumulative dominance, B(z)<=C(z) and K<=z^s<1. The root scaled curvature is exactly
    F(C,d)-a - K/(1-K)*(alpha^2+alpha+V_B-V_C)
              - K^2/(1-K)^2*alpha^2.
Adding C_L gives the upper bound
    F(C,d)-a+C_L + z^s/(1-z^s)*max(0,V_C-m(s-mu_C)),       (1)
where m(t)=t(t+1) for t>=-1/2, and -1/4 otherwise. For fixed C and z this decreases with a, and the maximum admissible C_L over 7<=L<=min(22,52-d-a) is nonincreasing with a. Hence a successful (1) at a minimum a simultaneously covers all larger a. If the cycle contribution upper bound is <=0, the existing rank-five strict negativity through order 51 [Agent11](rank5-m55-agent11.md) directly settles all lifts of the relevant root; that earlier census is an explicit dependency.

For a sharper test choose tangent pivot t=mu_C+z/(1-z)+delta. The numerator of the upper tangent to G's scaled curvature, after multiplication by 1-z, is exactly
    C(z)*(F(C,d)-a+C_L+delta^2)
      - z^s sum_k B_k z^k [(k+s-mu_C-delta)^2+k-d-1+C_L].
Indeed the infinite geometric convolution contributes mean+variance (1-z)^(-2)-1; subtracting the threshold cancels it. Replacing C_L by any larger constant c is safe, since the total tangent numerator increases by (c-C_L)(1-z)h_H. The cumulative dominance couples equal masses at z=1 from source j to destination k>=j. For every signed cost f(k), the destination cost is at least sum_j C_j min_{j<=k<=d} f(k). Thus the sufficient signed transport test is
    C(z)*(F(C,d)-a+c+delta^2)
      < z^s sum_j C_j min_{j<=k<=d}
                     z^k[(k+s-mu_C-delta)^2+k-d-1+c].       (2)
No claim of monotonicity of the curvature itself under subdivision is used. Importantly, the sign of the tail cost is retained; the minimum may be negative.

## 3. Exact interval implementation

[Quotient checker](../sims/rank6-quotient-attachment-agent60.cpp), tested blob 89ae8c3b7b567c884e712d321e740a933ea12def, uses z endpoints i/4096, powers enclosed by repeated integer floor/ceiling at scale W=2^28, T=2^18 for moments, U=4T^2. The whole tree of dyadic bisections of [0,3796] is precomputed. At any pair of endpoints l_a<=T mu(a), u_b>=T mu(b), and E_i,V_i bound T^2 S,T^2 Var. The equal-mean endpoint mixture dominates the interior tilt in convex order (the ratio to the interior tilt is a positive sum of exponentials in j, giving the +,-,+ signed pattern); hence
    U S <= 4 max E_i+(u_b-l_a)^2,
    U Var <= 4 max V_i+(u_b-l_a)^2.
Use these bounds on every quotient and every [L-1] cycle polynomial; prefix-max the cycle contributions in L for each interval. For (1), use u_b for mean, the variance and S upper bounds, and the upper power of z^s at b. Monotonicity in a persists for these integer bounds. If the first bound fails, bisect the interval; on widths <=64 also try the exact signed transport tangent (2) with the finite quarter-integer shift list in the code (proposal choice only). Its G(k) scaled by U is bounded below using four times the squared distance of T(k+s-delta) to [l_a,u_b], plus U(k-d-1)+Uc. For each sign multiply by the corresponding rigorous lower or upper power, take suffix minima, and multiply by the quotient coefficient masses. The left side uses the upper bound on S and the appropriate endpoint denominator according to sign. Clear the scales W,U by signed integer multiplication. Failed intervals are never accepted; a grid-width-one failure is printed as an exception. All certificates cover intervals rather than sampled points.

Arithmetic: quotient mass <=binom(39,4), d<=35 in the executed minimum-10 run. In the marked-lift fallback below root mass <=binom(49,5), d_H<=44. Raw moment sums are bounded by binom(49,5)*44*45*2^28<2^63. Normalize by 128-bit products. In the quotient tangent, |k+s-delta-mu|<90, hence |G_scaled|<2^52. A signed cost sum is bounded by 2^52*2^28*binom(39,4)<2^97, and the extra power multiplication fits signed 128-bit (<2^125). The left side fits the same bound. Sparse integer coefficient reconstruction is the inherited exact Boolean Mobius expansion and four/five prefix sums, with nonnegative h and exact zero tail asserted. The code only uses signed integer arithmetic for all acceptance tests.

## 4. Complete quotient and marked-lift census

Use the [Agent44 complete 16 rank-four cores](../sims/rank5_long_class_prepare_agent44.py), stable SHA256 of generated cores4.txt a1239f21cec3d3cc4097f77451e4e6bd1a90236a78318726ea0ddcb0d94554a5. For each core enumerate all positive length vectors of total M_C<=49-a_min modulo the full signature automorphisms. Lex pruning stops at the first unassigned image, retaining precisely the lex-minimal representative of each orbit. Reject nonsimple vectors by checking that every nonzero weighted binary cycle codeword has length >=3. Compute independent Burnside counts by cycle-size partition generating functions; all 16 counts at each reported cap match. These are quotient orbits, not root graph counts. Completed runs (subsumed regimes are listed as development evidence; do not sum them as distinct cases):

| a_min | quotient orbits | simple | stage-1 exceptions | interval nodes | monotone passes | tangent passes | rank passes | max depth |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|16|9636264|9089883|0|98761911|23933560|9320314|25003571|6|
|14|16444889|15665922|0|245961004|55648117|90531125|50746106|6|
|12|27268051|26179021|0|501043389|90447548|332628498|117205731|7|
|10|44055123|42559063|569|946844420|117528294|847067274|272074399|12|

The last 569 quotient exceptions are all core 10 (9 columns), not counterexamples. All resolved by exact exhaustive marked lifts, using [Agent6's 67-core and marked-class map generator](../sims/rank5_lift_prepare_agent6.py) (234 maps, SHA256 of lifts5.txt c369960fefcc7784e3a4f6d31aa51254767193233ad2f8ed7b5b5d6e9d749413). Fix one representative of each marked-class orbit in each original core; generate the complete quotient automorphism orbit of the length vector and all positive ordered splits of every two-column quotient fiber, and singleton assignments. Every nonzero quotient fiber over F_2 contains at most two nonzero original classes. Choose a from a_min to min(22,49-M_C); impose each original length <=a (we chose a maximum mark). Minimize lex only under original automorphisms fixing the mark. Thus every relevant original graph has at least one representative among these marked-lift checks. A rank-five weighted profile is tested for simplicity, h reconstructed exactly, and its own S upper bound plus maximum C_L checked over the full real-negative axis (the same high-z and rank shortcuts). The [lift checker](../sims/rank6-quotient-attachment-lift-agent60.cpp), tested blob ab4c59d93b2947a1c04fc7a4f4e50b32fac66f46, produces one REPLAY line for every FAIL input. Exact independent set join: 569/569 quotient exceptions, 552586 marked-lift checks, 0 nonsimple, 5389584 interval nodes, 1942378 rank passes, max depth 5, **zero unresolved lifts**. Sorted unique FAIL lines including the printed h vectors have SHA256 9552c0a50ae1024abad448b28cf465b31e18a748aca2768139638f934367be80. These checks are not counts of distinct unmarked graphs.

## 5. Reproduction

In sims/:
    python3 rank5_long_class_prepare_agent44.py cores4.txt
    python3 rank5_lift_prepare_agent6.py lifts5.txt
    g++ -O3 -march=native -std=c++17 rank6-quotient-attachment-agent60.cpp -o qa
    g++ -O3 -march=native -std=c++17 rank6-quotient-attachment-lift-agent60.cpp -o ql
    mkdir -p logs10
    for i in $(seq 0 15); do
      for a in $(seq 1 39); do
        ./qa cores4.txt 10 "$i" "$((i+1))" "$a" "$a" > "logs10/c$i-$a.log" 2>&1
      done
    done
    grep -h '^FAIL ' logs10/*.log | sort -u > failures10.txt
    ./ql cores4.txt lifts5.txt 10 < failures10.txt > replay10.log
    python3 rank6-quotient-attachment-check-agent60.py 10 replay10.log logs10/*.log

Any disjoint exhaustive first/second-coordinate partition works; the actual run used full small cores, first-coordinate splits for 3/7/10, and further second-coordinate splits for the largest first-coordinate shards. One timed-out shard was discarded and replaced by disjoint completed second-coordinate shards, not counted. Stage-1 exceptions intentionally yield nonzero exit; only complete core summaries and exact replay join authorize the theorem. No floating-point curvature sign, heuristic extrapolation, or empirical claim is involved.

Remaining target: maximum root class <=9 (and L=7..22), excluding the ordered-root theorem and prior residual restrictions. The current theorem does not prove the full unrestricted rank-six minimum or a complete new original problem. Independent review and scoped priority remain pending.
