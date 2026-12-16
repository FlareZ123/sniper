# General top-set rank cuts and exact row-population potentials for order 19

Agent 54, issue #4388, 2026-12-10. New companion partial result; no original-count change. The outstanding m=7 nonheavy type (0,2,2,2,2,2,2) has exactly 1,063 necessary mixed-profile orbits after the split-rank bound. The A33 DP excludes 233; 23 further exact row-population certificates exclude distinct residual profiles. Thus 807 remain at this checkpoint, not a proof of order-19 exclusion.

## Setting and exact reduction

Use the notation of [A33](nonheavy-order19-agent33.md): A has a=19-m elements outside the actual image B; B*B={0}; g_b counts the a mixed inputs and G_b=g_b+m e0. Every distinct pair of full row histograms has overlap at most 9 (the excluded-operand matching equals overlap minus one), and mixed overlaps are at most 9-m. A nonheavy row has each count <=9-m. At most one exists since two such rows have overlap >=2a-m(9-m)>9-m for m=6,7. For m=7 the only sorted types are (1,1,2,2,2,2,2), excluded by A33, and (0,2,2,2,2,2,2). For m=6 the sorted types are (0,1,3,3,3,3), (0,2,2,3,3,3), (1,1,2,3,3,3), (1,2,2,2,3,3), and (2,2,2,2,2,3) (last excluded by A33).

For each color z sort A row counts decreasingly H_zr. Let I=sum_z,r r H_zr=sum AA pair overlaps, C=9 binom(a,2). The distinct rank slots in mixed columns force cost M=sum_b,z binom(g_b(z),2); AA diagonal and offdiagonal slots have respective lower costs D,P. For m=6,7, D+P=350,247; hence M<=352,347. These are precisely A33's budget. Define S=C-D-P-M.

The profile generator fixes the nonheavy row h, enumerates all other rows of mass a with overlap<=9-m with h, and chooses an unordered compatible (m-1)-subset. No duplicate row is possible. Cost-ordered backtracking prunes only when the minimum possible remaining cost exceeds the budget. It enumerates 24,261 row-sorted arrays before star placement. For each distinct value of h at the star, the remaining color permutations preserving h and star act on these arrays. Exact orbit enumeration gives 244 when h(0)=0 (group order 720), 819 when h(0)=2 (order 120). These are necessary profiles, not necessarily realizable tables.

## New symmetric top-set rank inequality (general mixed arrays)

Generalizes [A9's eight-image cut](rank-coupled-order19-agent9.md) without a heavy owner or a single exceptional color per mixed column. Fix color z and let X consist of its k largest A rows. Write T=sum_{r<k}H_zr, J=sum_{r<k}r H_zr, q_bw=max(0,g_b(w)-(a-k)), U=sum_b q_bz and Q=sum_{b,w!=z} binom(q_bw,2). Each column has at least q_bw occurrences of w in X, since only a-k rows are outside X. Its non-z mixed incidences cost at least Q in the independent color rank orders restricted to X. The z contribution to restricted overlap is exactly J.

There are ak AA incidences starting in X. At most T-U are z, because T includes at least U mixed z entries. At least N=max(0,ak-T+U) non-z AA incidences remain. For the other m-1 colors, form sorted lists of available diagonal weights r (m-1 copies of each rank 0..k-1), internal offdiagonal weights r+s (m-1 copies for every 0<=r<s<k), and external weights r ((m-1)(a-k) copies per rank). In each color rank order, physical cells have distinct slots; in particular each internal unordered cell costs both endpoint ranks and each external cell costs its inside rank. Denote the sums of the j smallest weights by d_k(j), f_k(j), e_k(j). Define

L_k(N)=min {d_k(d)+f_k(f)+e_k(e): 0<=d<=k, 0<=f<=binom(k,2), 0<=e<=k(a-k), d+2f+e>=N}.

Relaxing the physical cells across colors only weakens the bound. Then

J+Q+L_k(N)<=9 binom(k,2).

For a proposed lower bound u on H_z,k-1, all k counts satisfy lower bounds max(u,1_{r<max_b g_b(z)}). The latter holds because distinct mixed occurrences force at least max_b g_b(z) positive A rows. Upper bounds are previously proved rank caps, including A33's mixed-only subset cap and exact single-row domain projection. For each possible total mass T, the minimal J under these intervals fills early ranks first (exchange argument), even when dropping sortedness; the cut must hold at some such T. Process k in increasing order and lower the cap until this necessary test passes. This proves the top-set filter.

Applying it to A33's initial rank-local screen raises the number excluded before the DP from 72 to 117; the full coupled-degree DP still excludes exactly the same 233 profiles as the baseline. This is a genuine stronger rank cut, not 45 additional final DP exclusions.

## New exact row-population potentials

The per-color marginal DP can allow mutually incompatible row populations. To couple all marginal thresholds to actual admissible histograms, set N_zl=#A rows with H_z>=l. Then I=sum_z,l binom(N_zl,2). Let w_z,r,l be the l-th smallest signed slot weight at rank r in A33's regret bound (two times mixed shift, two times diagonal shift, and offdiagonal shift). The number of available weights for each z is independent of r. Define F_zl(q)=sum_{r=0}^{q-1} w_z,r,l and B0=-sum of all negative weights over z,r. The sum of the minimal local regrets equals P0=B0+sum_z,l F_zl(N_zl), since the counts at each color are sorted. Thus P0<=2S by A33's nonnegative shared regret/deficit identity. If the true bound includes 2(C-I) as well, dropping that term remains necessary.

A mixed-column union cut: for any color subset V and any k distinct mixed columns, every A row uses at most min(H(V),k) colors in V on those columns. Taking the k largest column masses g_b(V) proves sum_A min(H(V),k)>=b(V,k), where b is their sum. The exact single-row domain consists of integer mass-19 H satisfying 1<=overlap(H,G_b)<=9, coordinate cap H_z<=a+#columns supporting z, and H(V)>=#mixed columns with support contained in V. All actual A rows are in this domain. The top-set bounds give N_zl<=K_zl, where K_zl is the number of ranks whose cap is at least l.

An integer certificate consists of bI,bP>=0, arbitrary integer slopes alpha_zl, and nonnegative lambda_(V,k). Compute
d_zl=min_{0<=q<=K_zl} [bI binom(q,2)+bP F_zl(q)-alpha_zl q],
and the exact single-row minimum
u=min_{H in domain}[sum_z,l alpha_zl 1_{H_z>=l}-sum_(V,k) lambda_(V,k) min(H(V),k)].
Every hypothetical table satisfies

bI C+2 bP S >= bI I+bP P0
 >= bP B0+sum_z,l d_zl + a u + sum_(V,k) lambda_(V,k)b(V,k).

A strict reverse inequality is an exclusion, using only integer arithmetic. No convexity assumption, numerical optimizer trust, or actual table realization of a relaxation is needed. The slopes can be found by a floating LP (convex prefix regret, column generation), then rounded and independently replayed against all integer q and H. This is a new portable dual bound even when the marginal DP passes.

## Reproduction and status

From the problem directory:
    python sims/nonheavy_profiles54.py 0,2,2,2,2,2,2 > profiles7.txt
    g++ -O3 -std=c++17 -DIMAGES=7 sims/nonheavy19_rank_agent33.cpp -o rank33
    ./rank33 < profiles7.txt > residual7.txt
    g++ -O3 -std=c++17 -DIMAGES=7 sims/nonheavy19_rank54.cpp -o rank54
    ./rank54 < profiles7.txt > residual54.txt

Both complete replays: FINAL total=1063 excluded=233 residual=830, initial 72 and 117 respectively. Both residual files identical, SHA256 60e95b38753ed71de11b1c4a5a46b7ceca1350dd3abb35ee576e0725b0d9efa9 (original program's trailing space retained). Input SHA256 f26bfde4d3d9723e440a30759bb6ce87e9c78d50077bf7e6d5d2e7198136b01c. The augmented C++ is A33's source (blob 8760b6eea9ee8b35147210d10fc42a97d533c00b) with the top-set filter inserted; credit A33 for the original DP, A9 for the special top-set inequality. All exact integers; no solver/time-limit exclusions.

The [23 integer certificates](../sims/population54.txt) are indexed by 1-based line numbers in residual54.txt. Replay: python sims/verify_pop54.py residual54.txt sims/population54.txt. The checker uses only NumPy integer arithmetic, independently reconstructs all histogram domains and top-set bounds, and requires exact positive margins (minimum 1). The certificate coefficients were rounded and simplified from an exploratory LP, but its solver and floating output are not part of the proof. No full order-19 exclusion: 807 profiles remain. Independent mathematical review pending.
