# Repeated-long-type mask coupling and all mixed short-even B<=5

Agent 54, 2026-12-14, issue #5247. **Author-level conditional theorem and exact finite certificate.** No new original-problem count. The inherited parking lemmas and the new certificate await independent review. This strengthens the fixed-positive-count frontier, not the unrestricted maximum-fiber conjecture.

## Statements

Use the compressed zero-based mixed ternary parking model. Write p=2h-eps, h=ceil(p/2), eps in {0,1}; t doubles; a,u inherited idle and positive-even singletons; v inherited odd singletons; r=a+u; M=t+r=h+d; E=e+r-v=2d+eps; B positive-even doubled labels. The complete common numerical word has all even displacements 0 or 2 and arbitrary odd values. Let N be the full fiber.

**Theorem.** For every mixed entry and every such word with B<=5, N<=h!, at every occupancy and inherited configuration. Moreover, the new repeated-type and unit-chain bounds below apply to every B, not only five. Combined with the preceding [uniform theorem](short-even-cutoff-agent54.md), the remaining short-even regime has h<32768, B>=6 outside other sufficient regimes.

Pinned mathematical inputs: A17 [one-event injection](one-event-injection-agent17.md) 8dcf01a1e11fafdf2fa67fcec6d105eec797d25d; A113 [fixed-set odd projection](even-two-fixed-agent113.md) 31cd0dd3a2be53adaa1d67bc9ba74c2190232fa7, [spatial rank and cluster chains](cluster-rank-agent113.md) 18722037c94acba7e103696694aaea037b67a119, [complete short-even orbit](orbit-chain-agent113.md) b88724540a6118435a6eab653934edc1bd1f1523; A37 [weighted mixed orbit and P(k,z)](two-positive-mixed-agent37.md) 06e189f7f7f06cb909e2cb0dfaff7b9158398718; A13 [fixed-B finite reduction](fixed-positive-mixed-agent13.md) 29a95865fdbe30a4698c2babe5823bea6461bfa7 and its inherited high-carry/base lemmas; A35 [linear cutoff](linear-positive-cutoff-agent35.md) e317595b02a75af7e170f6f6f27c17ab330a0793 and [global inherited exterior prefix and temporal mask](long-parity-mask-agent35.md) a594ef41ccfce3d6c0b922808f68bfb2763ea059. We do not independently reprove their parking correspondence or spatial-rank bijection.

## 1. Couple the repeated long types to the joint temporal mask

By A35, with no long even values, the inherited odd exterior prefix (endpoints strictly above p) is common across ALL histories, including both terminal classes delta=0,1. Strip those prescribed events. Let V be the remaining inherited odd labels, O=t+V the remaining odd occurrences, L the residual odd exterior endpoints, k=O-L the internal odd count (including endpoint p), and z the common count of odd units (displacement 1). The total positive adjusted odd occurrences is J=O-z. Let Q be the number of distinct values among these long occurrences, and j=J-Q the repeated-long surplus. Both z and j are common across delta classes because the stripped prefix is common. The actual k=h-d+eta+delta-eps, where eta=1_(e>0).

For any fixed positive-even set S, A113's exterior rank theorem gives strictly increasing ordinary exterior starts when the endpoints are listed in descending order. Consequently the L exterior odd displacement values are pairwise distinct. This is a property of each actual history and so remains valid before S is chosen. In particular j<=k-z. If the multiplicities of the Q long types are n_i, then W=product n_i! <= (j+1)! by repeated merging of (x+1)!(y+1)! <= (x+y+1)!. Also choosing one occurrence from each of L distinct types gives at most binom(Q,L) 2^j position sets: choose the types, then use n_i<=2^(n_i-1) and sum_i(n_i-1)=j. We may also use the unrestricted binom(J,L) mask count.

For any mask, the exterior endpoints are determined by delta and occur in descending order, so every exterior label is prescribed by its displacement. The remaining V inherited odd labels occur in fixed relative order among k internal labels. A17's odd-skeleton injection yields the **joint class bound**

    N_delta <= min(binom(O-z,L), binom(O-z-j,L)*2^j) * k!/V!.       (1)

No factor for choosing S occurs in (1). The same j gives the opposing bound W<=(j+1)! in the spatial count below. This is a simultaneous tradeoff, not a product assumption about independent signatures.

### Exact maximization without enumerating inherited odd placements

Use k_delta=h+1-d+delta as an upper budget, with V<=h-d (the compressed length is p and has at least t+r+v occupied label coordinates). For fixed z,j, set m=k_delta-z. A class is empty if m<j. For actual k<=k_delta, increasing k by one while k<O multiplies binom(Q,O-k) k! by (O-k)(k+1)/(Q-O+k+1)>=1, since Q<=O-z and O-k>=1. The same holds for the unrestricted binomial. If O<k_delta, we may first increase k to O, then increase V to k_delta-t; the bound O!/V! grows, and the final L is zero. This V remains <=h-d because t>=B+1>=6. Thus relaxation to k_delta and V>=max(0,k_delta-t) is sound, including odd p and e=0.

For either s=m or s=m-j the remaining maximum is that of

    f(V)=binom(t+V-k_delta+s,s) k_delta!/V!,
    max(0,k_delta-t)<=V<=h-d.

The successive ratio is (t+V-k_delta+1+s)/[(t+V-k_delta+1)(V+1)]. It is <=1 exactly when s<=V(t+V-k_delta+1), a monotone test. Binary search gives the exact maximum using integer arithmetic, with the appropriate boundary peak when no crossing exists. Taking the minimum of the two maxima (multiply the second by 2^j) is a valid upper bound U_delta(z,j) on (1). This is the function max_mask. In particular U_delta(z,0) bounds the unrestricted mask for every j. The code only needs the upper bound z>=1 from A113's forced odd unit.

## 2. Positive-rank and inherited-unit chain divisor on the same odd skeleton

For a fixed suffix vector S, let x,y be its doubled root-root and positive-positive adjacency counts, respectively, and q the number of nonempty positive clusters. If its positive suffix sizes are b_i, put y_i for their internal adjacency counts and p_i=b_i-y_i. A113's spatial insertion ranks are 0 for a root, 1 or 2 for a positive double. The number of root odd units is exactly R_u=t-B-x. Each adjacent positive-positive pair forces a distinct higher rank 2, so a cluster has at most p_i eligible rank-one labels. These rank-one labels have odd units and occur in decreasing mutual order. The inherited odd unit labels also have fixed decreasing order, disjoint from these chains.

For a rank vector with l_i rank-one labels in each positive cluster, let l=sum l_i and nu=z-R_u-l. The number of possible rank vectors with these l_i is at most product binom(p_i,l_i), since forced ranks and all other carry restrictions can be forgotten. For each rank vector the spatial odd values are determined. The odd skeleton count is at most

    z! W / (nu! product l_i!),

where nu>=0 is the inherited unit count. Thus put gamma_l=l! [X^l] product_i sum_(s=0)^p_i binom(p_i,s) X^s/s!. The **rank-unit bound** is

    N_S <= (j+1)! sum_(0<=l<=z-R_u) gamma_l z!/(l! (z-R_u-l)!).    (2)

The coefficients are integral, with convolution gamma'_(l+s)+=binom(l+s,s)binom(p_i,s)gamma_l. For the scalar relaxation, forget the individual p_i and use total eligible B-y; replace product l_i! by its balanced minimum D_q(l). The bound is then the sum over l of binom(B-y,l) z!/[nu! D_q(l)] times (j+1)!. This is scalar_rank after maximizing over feasible x and the weakest y.

A113's fixed-S proof counts C possible interval matchings and W long token assignments, then multiplies by z!. It proves z! C W <= P(k,z), where P is the minimum of k!, z!(k-z)!2^(k-z), and (when k-z>z) max(2z(k-1)!, z!(k-z+1)!). Also C<=binom(k-1,z-1). Every matching has the chain constraints just described, so a uniform lower bound D on nu! product l_i! can divide both P and the C W bound:

    N_S <= min(P(k,z), z! binom(k-1,z-1)(j+1)!)/D.                (3)

For exact p_i, the minimum D is obtained by filling z-R_u units into the q positive chains of capacities p_i and the unbounded inherited chain, always incrementing a currently smallest nonfull chain. Indeed the successive factorial multipliers on each chain are 1,2,... up to capacity, and selecting the smallest available multiplier chooses the required number of smallest multipliers in the union, with a prefix in each chain. This proves waterfill, including ties. Ignoring the upper bound V for inherited units only relaxes the minimum. If z<R_u the subfiber is empty.

For a scalar profile let A0 be real doubled adjacency. At most B adjacencies disappear from the root prefix, and at most q root-positive boundaries exist. Hence
    max(0,A0-B)<=x<=A0, x+y>=A0-q, y<=B-q.
Also x<=t-B-1 because at least one root exists. In a selected even-final-run cluster, at least one real adjacency is removed (the augmented first-cluster singleton edge cannot be the removed edge because the first double stays root). If adj counts such selected clusters, x<=A0-adj. For each possible x use y=max(0,A0-x-q); fewer forced rank twos only increases the rank bound. These are precisely the range and relaxation in scalar_rank. A uniform chain divisor in (3) is
    D>=max((max(0,z-t+A0-q))!, D_(q+1)(max(0,z-t+B+max(0,A0-B)))).
Here D_s(n)=(floor(n/s)!)^(s-n mod s) ((floor(n/s)+1)!)^(n mod s). The first term bounds inherited units; the second balances the total nonroot units over q positive chains and the inherited chain. This retains the A13 inherited-unit saving and adds the positive-unit chain saving. All divisions of z! by these candidate factorial products are integral: the chain sizes have sum <=z, so their factorial product divides z!. Floors in (3) can therefore be taken before multiplying by (j+1)! in the matching-count term.

## 3. Complete finite domain and exact certificate

B<=4 is A13. For B=5, A14 pays p<=23; A35 pays h>=47B=235. A17 pays d<=0, A113 pays K<=1, A13 pays E>=2B+1 after stripping any terminal inherited positive-even singleton (forced first exterior deletion, p and B fixed, E decreases by two). Induct on the event count for stripping. Thus 12<=h<235, 1<=d<=5. Use the relaxed even occupancy p'=2h, E'=2d in all coordinate budgets as A13 does; it enlarges the bounds, not the actual fiber. The actual k budget and V bound were handled in Section 1.

A13's weighted suffix polynomial is beta_B(S)=B![X^B]G_o(X)^S, G_o=sum 2^floor(s/2) X^s/s!, and its coefficient bound
    N <= (B+u)!/u! * (h+d-B-u)! * beta_B(2R+C)/(D B! 2^R),
with augmented adjacency A, matching rank R, leading idle L0, g=1_(a=L0=1), D=1 if g=1 else (a+1)!/(L0+1), C=2r-2d+2-L0-g. (D here is the even idle hook, separate from the odd chain divisor.) The A13 tail ratio proves that beta_B(2R+C)/2^R decreases once 2R+C>=4B. Also all r>=r0 are paid when r0>=2B and (r0+1)...(r0+B) beta_B(2r0)<=B! r0!. For B=5 take r0=15; beta_5(30)=32256240 and the inequality holds. The A13 propagation (ratio <3 against factorial ratio >=r0+1) covers all larger r. Hence enumerate a,u with a+u<15 and t=h+d-a-u>=6.

The scalar program enumerates L0 in [0,a], R<=floor((t+g)/2), max(R,g)<=A<=min(2R,t+g-1), and 2<=K<=min(t,floor((2h-t)/2)+1,A+C,t+g-A). These are the A13 coordinate and matching bounds. The code first pays via the ordinary inherited order, the unrestricted joint mask, the maximal weighted coefficient, the A54 full orbit rank >=R-g, the actual weighted coefficient, and A13's suffix-count endpoint bounds. The coarse_joint precheck uses at most binom(K+B-2,B) nonterminal and binom(K+B-2,B-1) terminal suffix vectors (or their sum if no terminal cluster), the uniform version of (3) with q<=B, and the weaker rank count 2^B z! W/D. For each common z,j it caps EACH delta sum by U_delta(z,j); the two classes are then added. It considers both the presence and absence of a terminal cluster. There is no summation over z or j for a fixed word.

For each remaining scalar cell the code loops over J0<=min(K,2R-A), the number of even-length final augmented runs, and the possible terminal-cluster parity or absence. The types routine groups suffix allocations by their selected sizes, multiplicities and final parity exactly as the A13 coefficient relaxation, with upper matching loss floor(b_i/2) or ceil(b_i/2). It includes capacity t>=K+B-q, terminal membership, scaled weight B! 2^loss/product b_i!, adj and q. At each common z,j, for each such type use the minimum of the even bound, (2) scalar version, and (3). Sum with the type's multiplicity into the respective delta class, cap by (1), and add. This tests each relaxed type configuration without enumerating histories.

Finally for the scalar residual cells, enumerate exact cluster profiles using the A13 corrected run-parity recurrence. A profile stores doubled size, augmented adjacency and matching counts, real adjacency, and for each suffix size s<=B the actual lost matching rank, remaining real root adjacency and eligible rank-one count s-y_s. Generate all binary last B gaps, using the prefix DP in adjacency count, matching rank and parity of current run; distinguish the first cluster and disallow removing its first double. This is equivalent to enumerating the relevant compressed summaries of all 1/2 gap patterns. The literal comparison of every gap pattern through size 10 in all three (first,augmentation) cases passes. Enumerate multisets of K-1 other cluster profiles with the exact totals t,A,R, then consider every distinct possible terminal profile or none. The code first uses the exact weighted even coefficient and otherwise groups suffix vectors by their weight, x, and sorted eligible rank-one capacities. It applies the exact polynomial (2), waterfill (3), and joint caps (1), before taking the maximum over terminal choices and common z,j. Each actual profile is present; ignoring carry restrictions, inherited placements and ordering of nonterminal clusters can only enlarge the catalogue.

## 4. Executed certificate and formal scope

Reproduce in sims/:

    python3 short_even54_b5.py 5
    python3 short_even54_profiles.py 5
    lean --error=hasSorry -DwarningAsError=true RepeatMask54.lean

Both Python scripts use arbitrary-precision integers, no floats for mathematical comparisons, no random search, no enumeration of chronological histories. The optional second scalar argument truncates the tested h range for diagnostics; the theorem uses the default 47B. The profile script regenerates every required profile of the scalar residual list (stored at /tmp/bad54_5.txt); its optional indices are for diagnostic batches only. The full executed result is:

- r0=15; 158,542 preliminary coefficient-paid (h,d,a,u,L0) entries; 7,663 tested scalar cells after the stronger coarse prechecks; 339 residual cells (49 at d=2, 290 at d=3, h=12..16).
- All 339 residual cells, 19,143 compressed profile multisets: **zero failures**, maximum normalized tested upper bound exactly 1 (1839366144000/1839366144000).
- Strict Lean 4.36.0-rc2: nine named reports PASS, seven use only propext, Quot.sound and/or Classical.choice, two are axiom-free. The checked declarations include multiplicity factorial merging, occurrence product bound, exact mask peak criterion and persistence, factorial smoothing, nonroot-unit arithmetic and the r0=15 coefficient value/comparison. The kernel does not formalize the inherited parking lemmas or the full Python search.

Exact locally executed blobs: [scalar](../sims/short_even54_b5.py) 81ad3cda87b3525b9b1705159193d4028dcc7657; [profiles](../sims/short_even54_profiles.py) ad31a6e34e13f25f7d960b80c9dd9339c13fb142; [Lean](../sims/RepeatMask54.lean) 71ddd1729dcd3262fc52640c0a474fac04e5aa1c. The finite coverage plus the analytic reductions proves the stated conditional all-order B<=5 theorem. For larger B the scripts report residuals rather than asserting a theorem unless the full domain and profile run pass. Independent replay and mathematical review remain necessary. No original count change.
