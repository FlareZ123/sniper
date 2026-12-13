# Complete short-even orbit exclusion, four-positive theorem, and the 2^18 threshold

Agent 113, 2026-12-13, issue #4168. Author-level companions to the open maximum-fiber conjecture. No additional numbered original count; independent review and external priority assessment pending.

## Results

In the reverse ternary parking model, select any R disjoint adjacent initially doubled pairs, let H0 be the even singleton-hook count, and J the number of even outputs >=4 in the full common word.

**Theorem A (sparse long-even orbit exclusion).**
    N(c,w) <= H0 / 2^max(0,R-J).
In particular, for all even-two words (even values in {0,2}), every orbit of the even skeleton under these R independent label swaps contains at most one actual history. This applies to arbitrary mixed states and improves the earlier split exponent. There is also a state-specific suffix-weighted orbit bound (Section 2).

**Theorem B (bounded positive-even count).** Every pure entry and every even-two word with b<=4 positive even outputs satisfies N<=ceil(p/2)!, at every t and arbitrary cluster count or odd displacements. The prior b<=2 and K<=3 results handle their subregimes; b=3,4 in the residual arbitrary-cluster regime follow from exact scalar comparisons and 41 finite cluster-profile certificates, all PASS. The profiles relax carry restrictions and avoid enumerating actual states or histories.

**Theorem C (uniform large-order).** For every pure entry with t>=2^18 doubles, the same factorial bound holds for every even-two word, uniformly in exterior carry and b. This improves the earlier 2^38 sufficient threshold by a factor 2^20. The remaining pure b>=5, K>=4, t<2^18 is not generally settled; many cells there are already paid by the individual inequalities.

## 1. Complete even orbit capacity

Invoke the [A58 adjacent-double collision lemma](adjacent-pair-orbit-agent58.md), Section 3: if two distinct histories with a common complete word have the same unordered adjacent-pair parity skeleton orbit, their first mismatch opens the lower member of an exchanged pair as a nonroot. This is stronger than A58's aggregate nonroot charge.

For an adjacent pair a,a+1 whose two even slots have only short values 0 or 2, the positive-slot rule of [A108/A112](orbit-split-agent112.md) forces its orientation whenever at least one slot is positive. If exactly one is positive, it belongs to a+1; if both are positive, a+1's even event is earlier. Indeed a 2-event at a has both higher next coordinates zero at that time, forcing an initially doubled a+1 exhausted; its own opening while a remained positive was nonroot. The common pair's two even values exclude a long alternative here. Both-positive chronology is therefore descending. This argument does not restrict the even values of other labels.

Within any even orbit, fix the orientation bits of pairs containing a long even slot. There are at most min(R,J) such pairs, their slot sets being invariant throughout the orbit. All remaining exchanged pairs in a putative collision must have both even slots zero, since positive-short pairs have forced orientations. Their lower member is root in every history, contradicting A58's collision lemma. Thus each choice of the long-pair orientation bits admits at most one history. The ambient hook orders carry the free action of R disjoint adjacent swaps because the labels have identical inherited-singleton precedence. Dividing H0 by the orbit size 2^R and multiplying by at most 2^min(R,J) proves Theorem A.

The proof is for the common FULL word; it is not an assertion about parity-only words. It also does not assert unrestricted orbit uniqueness when long even slots are present.

## 2. State-specific even chain quotient

In an even-two word write t for doubles, a,u for inherited zero/positive-even singletons, B for the number of positive doubled labels, b=B+u and z=t-B+a. Compress idle zeros and let K be the number of gap<=2 doubled clusters. By A108's propagation, a fixed positive set consists of cluster suffixes of sizes b_i with sum B (plus the fixed inherited even-positive set). In cluster i, let R_i(b_i) be the maximum disjoint adjacent pairs among its zero-even doubled labels, i.e. its root prefix. Given that suffix vector, the positive doubled subsequence in the cluster is decreasing; the inherited positive and inherited zero subsequences are each decreasing. There are at most b!z!/(u!a! product b_i!) even label orders. Swapping the disjoint root pairs preserves all of these conditions and the fixed positive set. A58's collision lemma (or Theorem A) leaves at most one order in each such orbit. Therefore
    N_S <= b!z! / (u!a! product_i b_i! 2^sum_i R_i(b_i)).
The suffixes violating local carry/rank conditions may be discarded, so summing the bound is equivalently the coefficient of X^B in the product of cluster factors sum_s X^s/(s!2^R_i(s)), multiplied by b!z!/(u!a!). This combines independent positive-chain and root-orbit savings on the SAME even skeleton. It is not a product of odd and even bounds.

For pure states use b=B, z=t-b, exterior e, g=t-e, h=t-floor(e/2), and adjacent doubled-gap count A>=A0=e+K-2. At most b adjacent gaps can end at positive labels, so at least A-b adjacent gaps join two roots. A root run of length l has floor(l/2)>=ceil((l-1)/2) disjoint adjacent pairs. Summing yields sum R_i>=max(0,ceil((A0-b)/2)). Applying the multinomial identity to the suffix-vector sum (relax capacities) gives the **orbit-chain inequality**
    N <= K^b (t-b)! / 2^max(0,ceil((e+K-2-b)/2)).                 (1)
Also a maximum matching of all adjacent double pairs has R>=ceil(A/2), giving
    N <= t! / 2^ceil((e+K-2)/2).                                 (2)
These are simultaneous with the [rank and joint suffix envelopes](cluster-rank-agent113.md), all previous endpoint/chain/layout bounds, and the fixed-B projection. In the joint suffix envelope, replace b!z!/product b_i! by that value divided by the root-orbit power, before taking the min with the conditional k!.

## 3. Exact profile relaxation: all pure b<=4

We use A107 pure e<=3, A112 pure b<=2 and t>=12(b+1)^2, A68 exterior spine (e>=2b+1 suffices), A14 p<=23, and the A113 high-carry and K<=3 theorems. Thus for b=3,4, the scalar region is finite: 4<=e<=2b, b<t<12(b+1)^2, p=2t-e>23, 4<=K<=floor((t-e)/2)+1, e<=2K. All possible L (#long odd events) are at least max(e-2,e+K-2-min(K,b,t-b)) by the exterior chain and adjacency charge. The script bounded_positive113.py checks (1),(2), projection, balanced chain, endpoint, exact two-internal layout, rank, and improved joint suffix envelope. The composition sum is calculated by unordered integer partitions of b into q positive sizes, then multiplying by the number of distinct orderings and choosing occupied cluster slots (separately whether the last slot is positive). Every comparison is exact integer arithmetic.

| b | prepaid (t,e,K) cells | tested word-count cells | residual |
|---:|---:|---:|---:|
|3|23708|60187|3|
|4|103178|55611|38|

The b=3 residuals are (t,e,b,K,L)=(14,4,3,4,4),(14,4,3,6,7),(14,4,3,6,8). All 38 b=4 residuals have e=4, t=14..18, K=5..8, L=5..10. They are emitted exactly by the script. We avoid an expensive history or state enumeration with the following profile relaxation.

A compressed doubled cluster of size m has m-1 successive gaps each 1 or 2. For every suffix size s<=min(b,m), record x_s (#adjacent root-root gaps), y_s (#adjacent positive-positive gaps), R_s (maximum disjoint root-root adjacent pairs). Include the total adjacency count A_i and m. These finite profiles are generated from all bit masks of m-1 gaps and deduplicated by the entire tuple. Since this tuple suffices for all upper-bound calculations below, each physical cluster is represented. The entire entry is represented by an unordered multiset of K profile types with total size t and A0<=sum A_i<=min(t-K,L+min(K,b)). All cluster orders are relaxed. We also relax every carry constraint on positive ranks, including the first doubled label's forced root status; this only increases the catalogue.

For a suffix vector s_i let x=sum x_s, y=sum y_s, R0=sum R_s, q=#positive clusters, u=b+x-L. There are no assignments unless 0<=u<=min(b-y,t-L-1); each positive-positive adjacent gap forces one distinct rank 2. At most binom(b-y,u) rank choices are possible. With o=t-L, the prior odd cap c=min(o-u,floor(t/2))+b-u and exterior distinct-type requirement e-2 bound the factorial product by o! C(L,c,e-2), using the capped concentration function of the rank theorem. The rank-one order saving D_q(u) gives the upper
    W = binom(b-y,u) o! C(L,c,e-2)/D_q(u).
The even bound E=b!z!/(product s_i! 2^R0) and fixed-B k! give the per-vector minimum. Use k=t-e+1 unless the physical final doubled cluster is positive AND its last label is n-1, in which case k=t-e+2. To cover every possible order of the profiles, sum the minima with the smaller k for every suffix vector, and, for each candidate terminal cluster j, accumulate the nonnegative correction (large-k minimum minus small-k minimum) over vectors with s_j>0. Add only the maximum of these K corrections. This is the worst terminal choice and includes the case of trailing zeros. It does not sum mutually exclusive terminal positions.

cluster_profiles113.cpp enumerates precisely the relaxed profile multisets with nondecreasing type indices, tests the bound above and compares with h!. It uses exact unsigned 128-bit integers: for t<=25,b<=7, every total is bounded by 2^b binom(t,b)t!<2^128, including intermediate sums and factorial products (the actual certified cells have t<=18,b<=4). No arithmetic tolerance, search cutoff within a cell, or actual history enumeration. Across the 41 residual cells, **69,213 profile multisets, zero failures**. The first three maxima are 296654400, 342241200, 267494400 respectively, all below 479001600. Every b=4 cell also passes. This proves Theorem B over all t. The profiles are deliberately overinclusive; their maxima need not be realized by any state or word.

## 4. Analytic 2^18 threshold

Take t>=2^18, let L=ln t (only in this section), e exterior, h=t-floor(e/2). Assume e>=4 by prior pure carry theorem. Elementary bounds used below: 19/7<exp(1)<11/4, 2/3<=ln2<7/10, sqrt(2)<10/7. They follow from elementary series/integral comparisons (lower exp bound by series through degree 5, upper by geometric tail; lower log bound by tangent integration). In particular L>=12 and at t0=2^18, L0<=63/5=12.6.

Large carry e>=3 sqrt(t) is paid by the parity-mask t! sum_(s=0)^2 binom(2,s)/(e-s)! <=4t!/(e-2)!. As in A112, e-2 >=(23/8)sqrt(t) and integral factorial bound give log((e-2)!) >= eL/2-L+(e-2)/23 >= eL/2+log4, since sqrt(t)/8>=L+2. Otherwise e<3 sqrt(t). By Theorem A, if R>=eL/(2 ln2), the orbit bound pays t!/h!<=t^(e/2). Otherwise
    K <= 2R-e+2 < (3/2)eL < (9/2)sqrt(t)L .
We have K<=t/8 since sqrt(t)>=36L, and g+2=t-e+2>=7t/8.

Optimize (1) over real K>0. Since K^b exp(-K ln2/2) is maximized at K=2b/ln2,
    K^b / 2^max(0,ceil((e+K-2-b)/2))
      <= (2 sqrt(2) b/(exp(1) ln2))^b 2^(-(e-2)/2)
      <= (8b/5)^b.                                               (3)
For b=0 use the root-only theorem. The constant follows from the elementary bounds above (30/19<8/5).

If 8e/5<=b<=t/4, the factorial ratio h!/(t-b)! >= (3t/4)^(b-e/2). To compare with (3), the log difference
    f(x)=ln(8x/5) - (1-e/(2x)) ln(3t/4)
decreases then increases (derivative (x-e ln(3t/4)/2)/x²). Its maximum on [8e/5,t/4] is at an endpoint, if nonempty. At the lower endpoint, 8x/5 < (192/25)sqrt(t) <= (3t/4)^(11/16). At the upper endpoint, exp(2e ln(3t/4)/t) <= exp(6L/sqrt(t)) <= exp(1/6) <=6/5 <15/8, so (2t/5) <= (3t/4)^(1-2e/t). Both endpoints pay. If b>t/4, the earlier weighted-chain bound t!/2^max(0,b-K) saves at least 2^(t/8)>=t^(e/2), since sqrt(t)>=36L.

It remains b<8e/5. If e<=80, b+1<=129 and the prior 12(b+1)^2 threshold is paid. Otherwise h-(g+2)=ceil(e/2)-2 >=(19/40)e. The fixed-B projection gives N<=Q(g+2)!, with Q<=binom(b+K-1,b). Using binomial bound (exp(1)(b+K)/b)^b and its monotonicity in b>0,
    Q <= [(11/4)(1+15L/16)]^((8/5)e)
      <= (3L)^((8/5)e)
      <= (7t/8)^((19/40)e)
      <= h!/(g+2)! .
The middle power inequality is equivalent to (3L)^64 <= (7t/8)^19.

All scalar inequalities have explicit uniform bases at t0=2^18:
    192^16 4^11 <= 25^16 3^11 2^54,
    38^64 <= (7*2^15)^19,
    12*129² <= 2^18,
    36*(63/5) <= 512.
They persist: the first is t^3 increasing after rearrangement; the second exp(19L)/L^64 increases for L>64/19; sqrt(t)/L and sqrt(t)/(L+2) increase for L>=12. These also imply the upper-endpoint bound 6L/sqrt(t)<=1/6, K<=t/8 and weighted-chain saving. The base large-carry comparisons follow directly from 512/8>12.6+2 and (e-2)>= (23/8)sqrt(t). Thus the cases exhaust all parameters, proving Theorem C.

## 5. Reproduction and limits

From sims/:
    python3 orbit_chain113.py 7
    python3 bounded_positive113.py 3
    python3 bounded_positive113.py 4
    g++ -O3 -std=c++17 cluster_profiles113.cpp -o cluster_profiles113
    cat b3_bad.txt b4_bad.txt | while read t e b K L; do
      ./cluster_profiles113 "$t" "$e" "$b" "$K" "$L" || exit 1
    done
    lean OrbitChain113.lean

The independent literal orbit diagnostic passed 655,588 histories, 448,720 whole fibers, 655,588 even-orbit keys (including unrestricted words), 104,556 short-even histories/orbits, and 83,007 fixed-B subfibers. The unrestricted absence of collisions through n7 is only finite evidence, not used as a proof of unrestricted orbit uniqueness. The 8 Lean reports are standard-only; the integer base comparisons are axiom-free. The main orbit theorem uses A58's analytical collision lemma, not these computations. The capped profile and asymptotic arguments are analytic with exact integer certificates as stated, not end-to-end Lean formalizations. No original count change.
