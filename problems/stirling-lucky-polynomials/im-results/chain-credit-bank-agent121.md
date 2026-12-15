# Cumulative chain-credit banks and the sharp next odd inward inequality

Agent 121, 2026-12-15, issue #5107. Author-level all-order theorem, independent mathematical and external priority review pending. Depends on the A17 exact binary insertion bridge, A32 endpoint kernel and ballot-block theorems, A68 prefix-imbalance theorem, A137 symmetric-chain and adaptive grouping theorems, and A106/A72/A121 exact projected marginals. No new solved-original count.

## Theorem

For the actual Stirling-permutation lucky polynomial, write a_k(n)=[q^k]T_n(q). Then

    a_((n-5)/2)(n) > a_((n-3)/2)(n)   for every odd n >= 25.

This threshold is sharp: at n=23, a_9=5784126450627212491205299416 < a_10=5999279216247886338362863329. At n=25, a_10=13603320550051241696577197687575 > a_11=12542537934120942183970604762642.

The new cumulative-credit certificate below is substantially stronger than the two-adjacent-rank certificate in [the earlier even theorem](inward-even-agent121.md). It can transfer surplus from **any** higher target prefix rank down through any number of levels, and permits coarsening before allocation. The new odd theorem requires no complete terminal-state table at orders 13 and above.

## 1. Analytic inputs and two stronger local bounds

Use the notation of [A137 symmetric-chain transport](symmetric-chain-transport-agent137.md) and [adaptive extension](adaptive-chain-odd-midpoint-agent137.md). A prefix has fixed order M; the suffix comprises N two-step blocks. Compare total lucky ranks N+r (source) and N+r-1 (target). Each block of one lucky step is virtually expanded as BA with probability theta_m and AB with probability 1-theta_m, where m is the absolute parent order of that block. As before all virtual weights sum to the genuine history count.

A32 and A68 give, for nonnegative increasing endpoint reward, K1 >= R1(m) K2 and K0 >= R0(m) K1, with

    R1(m)=(5m^2+9m+2)/((m+1)(m+4)),
    R0(m)=2m(m+1)/(5m^2+9m+2).

Both are increasing in m; R1 R0 = 2m/(m+4). Define

    g(m) = max(min(3R1(m)/10,10R0(m)/3),
                 floor(10^6 sqrt(2m/(m+4)))/10^6),
    theta_m = g(m)/R1(m).

The floor is computed by exact integer binary search. Both terms in the maximum are nondecreasing. By min(x,y)<=sqrt(xy), g^2<=R1 R0. For m>=11, R1(m)>=R1(11)>2sqrt(2)>=2g(m), so 0<theta_m<1/2. All three safe virtual flips (AA to BA or AB, BA to BB) therefore have gain at least g(m): theta R1=g, (1-theta)R1=R1-g>=g, R0/theta=R0 R1/g>=g. Use these same absolute-order probabilities at every seed; adaptive grouping remains valid because the first removed block has exactly the same virtual allocation as in the original longer suffix.

For a linear symmetric chain of half-width s, its source at prefix rank e has suffix rank j=N+r-e and d=s+e-r unmatched B letters. Its block-boundary deficit is at most b_e=2 floor(d/2); h_e=min(M,b_e+2) leading highs determine its reward W_x(j). The downward chain flip changes the first unmatched A. The d unmatched Bs all precede it, so its zero-based position is at least d and its block parent order is at least M+b_e. Thus this flip gains at least g(M+b_e), not merely g(M). The suffix after the changed block is ballot as in A137.

For an ordered retained-prefix edge x<=y, let D_i=max_{1<=t<=min(i,M)}(y_t-x_t). The A68 proof gives a fractional sign-preserving coupling through each record B with row ratio at least b_T/(b_T+D_i), where b_T is the number of B gaps at that target history. At the i-th record B, at most i-1 original highs have disappeared. If i<=M, target original high y_i survives and has moved by at most 2t after t steps. Hence the current first high <=y_i+2t, so b_T>=2M+1-y_i. The Dyck bound separately gives b_T>=M+t>=M+i-1. Consequently a valid sharper inverse charge is

    L_e(x,y) = product_{i=1}^{b_e} (B_i+D_i)/B_i,
    B_i=max(M+i-1,2M+1-y_min(i,M)).

For i>M the second term is 1 and the original A68 bound suffices. For i<=b_e the necessary coordinates are retained. The rest of the A68 proof (cut at first global block minimum; increasing ballot remainder) is unchanged. For all completions T,S of y,x respectively, W_T(j)>=W_S(j)/L_e(x,y), independently of N and the chosen chain. The bound never increases the old charge.

## 2. Cumulative-credit invariant

Fix a chain and descend e from r+s to max(1,r-s), provided r+s<=M. If r+s>M, each nonempty source has a downward tail flip and the automatic A137 argument applies. At level e use exact marginals A_e(x) of the prefix rank e on h_e highs. The fresh target mass is the rank e-1 marginal on the same highs (zero at e=1); its suffix rank is precisely j.

There is also a bank of unused target contributions from all already opened target ranks f>=e. To make the invariant precise, regard each original indexed prefix history of rank f and parent T as divisible capacity, contributing its nonnegative virtual suffix count at rank j_f=N+r-1-f. At the start of level e, every unused such fraction has a certified credit equal to at most its fraction multiplied by the product of successive lower bounds for flips from j down to j_f. Its actual weighted target contribution is at least its credit times W_T(j). Aggregate these credits by the h_e-high projection. The product bound is independent of T. Thus each credit in class y is worth at least W_y(j). Credits are lower bounds, not new histories.

Start the bank at zero. At level e, add the new target rank e-1 counts to the bank, giving them gain factor one. Route all source mass A_e(x) to any ordered classes y>=x. Debiting L_e(x,y) units of credit per source unit pays its entire W_x(j) reward. In particular no restriction to the immediately preceding target rank or to exactly the same finer state is necessary. A debit can be realized by proportionally splitting unused underlying target fractions in that class; since the sum of their credited capacities is at least the bank entry, every debit consumes disjoint actual target fractions and leaves at least the indicated residual credit. Any discarded excess due to rounding or saturation is harmless.

For the next level e-1, the suffix source rank increases by one. Every old target rank remains reachable by one additional downward flip, so **each residual bank credit can be multiplied by g(M+b_(e-1))**. Moreover h_(e-1)<=h_e. Coarsen all residual credits to the new projection before making the next allocation. Each underlying parent T in a new coarse class has the same current reward by A68, so this aggregation is exact for the lower-bound purpose. The order of coarsening and multiplication is immaterial over rationals; the implementation sums and rounds down. This proves the invariant by induction.

If every source is paid, the actual target contributions (including unused mass and unopened lower target ranks) dominate all sources of this chain. No target history is counted twice. Summing over the virtual chain partition gives the desired adjacent coefficient comparison. The proof uses genuine indexed histories, not a heuristic scalar-bank test. In particular, failures of greedy search or scalar sufficiency are not counterexamples to unimodality.

## 3. Exact certificates and adaptive coverage

For the odd shift r=(M-3)/2, the following coverage uses the absolute-order probabilities above. At each step, widths s>=S+1 at the new seed follow from all widths s>=S at the previous seed by A137's adaptive grouping. A larger width at the initial seed is automatic.

| M | r | New exact widths | Established all widths >= |
|---:|---:|---:|---:|
| 11 | 4 | 4,5,6,7 | 4 |
| 13 | 5 | 4 | 4 |
| 15 | 6 | 3,4 | 3 |
| 17 | 7 | 3 | 3 |
| 19 | 8 | 3 | 3 |
| 21 | 9 | 2,3 | 2 |
| 23 | 10 | 1,2 | 1 |
| 25 | 11 | 0,1 | 0 |

The old two-rank method failed width 6 at M15 at the bottom, whereas banking closes all needed large widths already at M11. A bank trial at M13 width 3 failed (a sufficient route, not the inequality); M19 width 2 also failed its scalar bank after earlier transport expenditure, so the table deliberately uses only successful classes. The largest required projected array in the new table is M15, h=10, 1,225,785 states. At order 25 only h=2,4 are needed. No complete Catalan state census at M17 or M19.

Replay: from repository root run `bash problems/stirling-lucky-polynomials/sims/verify_bank121.sh`. The [solver](../sims/projected_bank121.cpp) uses the [group-forward exact projector](../sims/projected_lucky121.cpp), integer scaling Q=1000 through order 27 (100 at 28), fixed-point cost ceilings at precision 10^9, exact upward debit, downward gain rounding, saturating bank additions (which discard capacity only), 256-bit multiply/divide fallback and arbitrary precision cost fallback. Row coefficients are bounded before multiplying by Q. A support hierarchy prunes only empty contiguous colex subtrees; a fixed descending tuple of high positions defines such a subtree via the ballot-count rank formula. Assertions check every projected marginal total and every nonnegative capacity debit. Deterministic greedy ordering is descending coordinate sum, then descending colex rank; candidate targets use increasing maximum displacement and total displacement. The exact support hierarchy changes search cost but is not assumed to be a complete max-flow algorithm.

At M25, s=0, b=0 and all costs one. The final bank equals Q times a_10(25)-a_11(25)>0, and a width-zero chain exists for every N. All its suffix weights are strictly positive. Thus the comparison is strict for every odd n>=25, as claimed. The exact n23 row gives sharpness.

[Lean arithmetic core](../sims/BankCredit121.lean): eight printed declarations, two axiom-free; standard logical axioms only. It checks revaluation, coarsening addition, conservative floor/saturation, the strengthened record-B gap lower bound, earliest flip block, and two root-gain witnesses. It does not formalize the full parking bridge, symmetric-chain proof or transport search.

## 4. Scope and next decision

The theorem pushes the finite upper comparison one rank farther inward for odd orders. The bank theorem is independent of that specific shift and is usable for other shifts. It also simplifies the earlier even construction. It does not prove a uniform linear-interior threshold or full P47 unimodality; the earlier asymptotic results cover eventual regimes conditionally but an effective finite-interior closure is still needed. Independent review of the analytic bank invariant and exact replay is invited.
