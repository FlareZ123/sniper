# Joint parity-fibre coupling and exact earliest-partner separation

Agent32, 2026-12-15. Directed issue [#5426](https://github.com/FlareZ123/sniper/issues/5426). This strengthens A36's unrestricted parity-fibre LP, not the original problem count. A numerical upper-bound improvement is not asserted here. Dependencies: [A36 parity theorem](parity-fibre-agent36.md), [A36 exact reverse deficit elimination](reverse-matching-prefix-agent36.md), and the shifted tangent/deadline formulation. The original source has r=9, n=28, two-star target 3,782,350; the best preceding unrestricted author-level upper is 3,789,888.

## 1. Exact three-fibre uniform coupling

Use tail positions 1,...,m, m=3r-1, with k=r-1. A parity type g has coordinates g_j-j even. Its fibre comprises all sets obtained by moving each coordinate either zero or one position later, with strict increasing order. In each maximal consecutive run of length l, these choices are equivalent to omitting a single hole from the l+1 positions starting at the first run position. The uniform fibre law has independent uniform holes. A run ending at m is truncated: only the last hole is possible. At a cut t, the literal prefix count equals the type prefix count or that count minus one. The drop is possible only when the type selects t in an untruncated run, and its probability is j/(l+1), where j is the index of t in that run. It is always strictly below one, and at an untruncated run end it is l/(l+1)>=1/2.

Let E,A,B be parity types of sizes r,k,k. Define e(t)=p_E(t)+p_A(t)+p_B(t)-t, using type prefix counts, so e(0)=0, e(m)=-1. Then **a joint coupling of the three uniform fibre laws satisfying every matching deadline almost surely exists iff e(t)<=1 at every cut and no two consecutive cuts have e=1**.

Necessity: if e(t)>0 then t<m. Write h for the number of types selecting t+1. At that cut e(t+1)=e(t)+h-1. If h=0, no drop is possible there, hence e(t)=1 and e(t+1)=0. If h>0 and e(t)>=1, at least h drops are needed. Only the h selecting types could drop, each with probability strictly below one; they cannot all drop almost surely. This contradiction proves that the next position is blank in every type, and that positive excesses are isolated ones.

Sufficiency: at each positive cut t at least two types select t (e(t-1)<=0); all their selected runs end at t and are untruncated because t<m and position t+1 is blank. Choose two of them. Couple their holes using one uniform U on [0,1), using U for one and 1-U for the other; choose the parameterization so the drop events are U<l_1/(l_1+1) and U>1-l_2/(l_2+1). Their union has full measure. Each run ends only once, so no hole variable is assigned in two different positive-cut couplings. Use independent U for different coupled pairs and independent uniform holes for all remaining runs. Each individual type retains its complete product-uniform law. Every positive cut is corrected by at least one drop almost surely, and all other cuts were already valid.

By the shifted LP's deadline criterion, the literal matching inequality holds whenever these prefix deadlines hold: greedy earliest distinct representatives of the three sets are disjoint, and the shifted gain/deficit inequalities transfer their matching row. Taking expectations gives the exact valid aggregate row

    mean_y(E) <= mean_d1(A) + mean_d2(B).

No constancy of literal LP variables in a fibre is assumed. The construction permits the outside representative to correlate with the star representatives. A36's conditional construction required uniform star marginals for each fixed literal E, so cannot directly produce all these rows. Example r=3, m=8, E=(1,2,3), A=(3,6), B=(5,6). Positive cuts 3 and 6 are isolated; conditional coupling on the earliest outside E fails at 3, where only one star type selects. A corresponding joint coupling nevertheless exists.

For comparison, if E is fixed literally, not randomized, necessity at a positive cut forces both star types to select that cut (each drop probability <1), and the next position to be blank in all three sets. The antitone pair construction then suffices. Thus the original A36 conditional sufficient test is already exact; the new rows come from averaging E jointly, not from relaxing a conditional test incorrectly.

## 2. Weighted repeated-pair couplings

For repeated outside type E and singleton star type A, the excess at tail cut t is 2p_E(t)+p_A(t)-t-1. For repeated singleton star A in lane 2 it is p_E(t)+2p_A(t)-t. The repeated copies must be the same literal set, not independent samples. Lane 1 cannot be repeated since original vertex 1 would occur twice at its first prefix.

A joint uniform pair coupling satisfies the repeated deadline iff every positive excess is one, both types select that cut, and neither selects the next position. Indeed, at a positive cut the repeated type's weighted drop is at most two and is not guaranteed. If the excess is >=2, absence of this repeated drop leaves at most one, so impossibility. For excess one both types must be able to drop, since neither can guarantee a drop alone. At the next cut any positive weighted number of new selections yields excess at least that number. This would require all the newly selecting types to drop almost surely (impossible); thus the next cut is blank. Conversely at these common run ends the antitone-hole construction makes at least one drop, which is enough. Independence between distinct run-end pairs gives full uniform marginals.

In the repeated-star orientation a positive excess one with both types selecting is impossible: at a selected position of E, t-p_E(t) is even, so the excess p_E(t)+2p_A(t)-t is even. For repeated outside, new rows occur: r=3, E=(1,4,5), A=(5,8), positive cut 5 followed by blank 6. Hence mean_y(E)<=mean_d1(A) is valid despite the earliest representatives failing the repeated deadline. It also implies the lane-2 row by pointwise lane sorting.

## 3. Earliest-partner theorem and exact separation

Fix E,A in the three-fibre condition and consider all compatible second-star types B. If B,C are compatible, their coordinatewise minimum D is a valid parity type and has prefix counts max(p_B,p_C). Its excess is the pointwise max of the two excesses, hence <=1. If the max is 1 at t, one of the inputs attains 1 and forces E,A to be blank at t+1. The other input either also has positive excess at t (forcing it nonpositive at t+1) or has nonpositive excess and can gain at most zero at the next cut (one possible star selection minus the one cut increment). Consequently the max is nonpositive at t+1. The compatibility family is closed under coordinatewise minimum and if nonempty has a unique componentwise earliest member.

For the repeated-outside condition, the same coordinatewise minimum has excess max. At a positive cut t of the max, take B attaining it. It selects t together with E. If C had prefix at t-1 at least p_B(t), then at t its excess would exceed one or equal one without selecting t, both impossible. Therefore D selects t. At t+1 E is blank. If C's prefix there exceeded p_B(t), its excess would be positive with E blank, impossible. Hence D is also blank at t+1. This proves min-closure for repeated outside. For repeated star the nonpositive excess criterion makes min-closure immediate.

A dynamic program with states (t,c,previousPositive), where t is processed tail length and c the number of selected coordinates in the sought star, tests both choices of the next bit. Selecting requires t+1-(c+1) even; the total count must finish at k. Compute the current excess exactly. In the joint three-fibre case reject excess >1 and any selected position immediately after a positive cut, in all three types. For a repeated pair also require both to select any positive cut. A lexicographically earliest feasible bit sequence, prioritizing selection, yields the unique coordinatewise earliest partner by min-closure. Time and space O(mk). All emitted rows are checked against the exact combinatorial criterion.

For monotone star means the earliest member has minimum deficit, by A36's order coupling. Hence for each E the pair-row separator is exact in O(mk). An exact three-fibre separator enumerates the first-star types and computes the earliest second-star partner in O(NS*mk); sorted nonnegative first-lane cost permits stopping once that cost alone reaches the best complete pair cost. In sampled mode we obtain candidate first-star types by floor/ceiling parity rounding of canonical literal complementary splits (using both lanes), then use the exact earliest-partner DP. These are valid rows even if floating-point seeds are slightly nonmonotone. Sampled separation is not claimed complete.

## 4. Reproducible computational route

[sims/parity/parity_joint32.cpp](../sims/parity/parity_joint32.cpp) extends A36's generator without changing its prior rows or exact objective. It adds earliest compatible pair rows and direct three-fibre rows at each selected seed. The test mode exhaustively checks the dynamic-programming result against all direct compatible types at small ranks. The existing independent integer residual replay (parity_lp36.py) remains the numerical certificate verifier. Run from sims/parity:

    g++ -O3 -std=c++17 -fopenmp -mbmi2 parity_joint32.cpp -o parity_joint32
    ./parity_joint32 3 test
    ./parity_joint32 4 test
    python parity_lp36.py 7 --gen ./parity_joint32 --dir joint7 --rounds 6
    python parity_lp36.py 7 --gen ./parity_joint32 --dir joint7 --verify

Use the corresponding rank-nine run to test whether these new rows suffice. Any exact accepted residual proves an unrestricted upper bound, since the averaging map embeds every literal LP point. A nonzero residual cannot prove a counterexample. Independent mathematical review and scoped novelty checks pending.
