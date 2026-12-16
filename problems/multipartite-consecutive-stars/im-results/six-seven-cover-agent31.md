# Repair anchors and indegree quotas: exact cover k+3 for k=6,7

Agent31, 2026-12-03, issue #2738. **Candidate companion theorem, independent review and external priority pending.** This improves the earlier [five-level theorem](five-level-cover-k3-agent31.md) (exact author blob f1a5cb5423e20dcea37d435ba92be1ff56a9400b, main 82a52a06ff9a50c001514aea79b41733056bc873).

**Theorem.** For every integer k>=6, c_k(k+3)=k^2+1. The new cases k=6,7 follow from the repair-anchor lemma, an indegree-quota reorientation, and 15 finite scalar state contradictions. There is no graph-order cutoff. The k>=8 part and the sharp lower bound are in the earlier manuscript. The remaining cases for the k+3 restriction are k=3,4,5; the unrestricted threshold remains open.

## 1. Common setup

Use C=k(k-1), r=k+3, S=<k,k+1>, and H, Z, D_v, a_v, d_v as in Sections 1–2 of the five-level theorem. Thus |H|<=r, Z independent, D_v>=C-2, and all Z are initially sinks. In the case min D_v>=C+1, the earlier high-degree argument applies unchanged for k=6,7: its inequalities ceil((r-1)/2)<=k-1, and existence of an internal non-cut vertex different from the one receiver, still hold. Otherwise take a minimum-degree v with D_v=C-j, 0<=j<=2. At least M=k^2-2k-2-j low neighbors have missing sets of size <=2-j.

Use the rank-two extraction and kernel protection of that proof. With Q sources, kernel W and T=H-W of size t=k+1+L, j<=L<=2, every target is missed at most twice and each source misses m<=L-j targets. The protected kernel W scores are legal for k=6,7: their balanced starting scores are >=C-j-ceil((r-1)/2)>=C-k, and any repair changes a bad score C-1 to C-2 or C without affecting other W vertices. Every T score is initially >=C-k+safe where
```
safe = k-j-2+L-ceil((r-1)/2) = L-j  (k=6,7).
```
A provisional source prefix decreases each target score by zero or one; choose each next source minimizing stalls at B=C-1. If B has b occupants before step q there is one with at most floor(2b/(Q-q+1)) stalls there. For q<=k and q<=safe+k the only illegal provisional scores are B=C-1, F1=C-k-1 and F2=C-k-2; the dangerous legal predecessors of these gaps are D=C-2, F3=C-k-3.

## 2. Additional repair anchors

Use n_m, E, R, demand d, mandatory-flow deficiency and distinct-filler test of Section 3 of the earlier proof. Write b,d_0,f_1,f_2,f_3 for the occupancy counts of B,D,F1,F2,F3 respectively (d_0 here denotes the dangerous high count, not the demand). Thus R=b+f_1+f_2, d=R+f_2, and E=Lq-n_1-2n_2. First test the earlier sufficient full Hall conditions and distinct-filler criterion. Their proof did not require disjoint high/low visit histories, so they hold also up to q=k.

New observation: for q<=k-1, whenever the bad targets are repaired, each is a *safe anchor*. It can absorb every additional omission from incident active sources not yet assigned to it, independently of other anchors. A high repair reaches C; a lower repair reaches C-k and there are at most q-1<=k-2 further omissions at that target. The entire interval [C-k,C-2] is legal. Consequently if there are at least L such anchors, then after any full-capacity Hall repair the mandatory capacities can always be filled using only anchors. Indeed a source missing m targets sees at least L-m=ell_i anchors, so if it has used u<ell_i omissions among anchors, at least ell_i-u distinct incident anchor edges remain. Every active source ends with ell_i or ell_i+1 omissions, as required.

If R<L, we may create additional safe anchors from D or F3. To raise D=C-2 to C requires two distinct omissions; to raise F3=C-k-3 to C-k requires three. The latter target necessarily sees at least three active sources because its baseline was >=C-k and it has dropped by at least three. A D target sees at least q-min(2,n_1+n_2) sources. Choose a D anchors and c=L-R-a F3 anchors, with 0<=a<=d_0 and 0<=c<=f_3. For D anchors require q-min(2,n_1+n_2)>=2. Include their demands 2 and 3 along with the bad-target demands. All singleton Hall constraints now hold, provided no original B target has zero adjacency (the earlier z condition). The total demand is d+2a+3c and must be <=E+q. For L=2 the pair Hall lower bound is the same as before, and must be >= the sum of the two largest demands. For subsets of >=L+1 targets the available capacity is E+q, because every source misses at most m_i and has cap L-m_i+1. Therefore these scalar checks suffice for a full repair matching. It leaves exactly L anchors; complete each source using anchors as above. These checks are optional sufficient conditions and are only used for q<=k-1. In particular at q=k the checker uses only the older distinct-filler test, so no repaired lower score can reach the high gap by uncontrolled extra omissions.

## 3. Longer prefix charge and an initially-high cap

The earlier checker used N<=k-2 to ensure disjoint vertex sets visiting the high pair B,D and the lower triple F1,F2,F3. Here use N<=k and enlarge the cumulative charge budget at step q to
```
t + (q>=k-1 ? D(0) : 0) + (q>=k ? B(0) : 0).
```
Every vertex is charged once on entering each of the two ranges. To visit both within q<=k steps, a vertex needs at least k-1 decrements from D or k from B to F1. For q=k-1 it can only be initially D. For q=k it can only be initially D or B: an initial score >=C takes at least k+1 decrements to F1. This proves the displayed upper bound. (Some initially-D or initially-B vertices may never visit the low range; the budget is an overestimate.) As before the state tracks occupancies, n1,n2 and z; now also retain B(0),D(0) unchanged. The transition equations, entry/stall bounds and minimum-charge compression are unchanged.

For an additional test restricted to N<=safe, so no lower range entries can occur, assume there are at most h initially high targets (baseline >=C-1). Every visit to B is by a distinct initially high target, hence cumulative high entry count equals total charge minus D(0) and is <=h. The checker enforces this optional bound at initialization and each transition. This only rules out genuine paths in the explicitly assumed high-count case. It allows us to infer a lower bound on the number of initially high vertices if all prefixes fail.

## 4. New indegree-quota lemma

Let a simple core have at most ten vertices, with all D_v>=C and a balanced orientation. Suppose at most five vertices have initial score below C-1. Then there exists an orientation of the same core in which every score is >=C-3, with all low vertices still sinks.

Proof. Put delta_v=D_v-C>=0. For a high vertex v with initial score >=C-1, balanced indegree is >=(d_v-1)/2, giving delta_v>= (d_v-3)/2. To achieve score >=C-3 it suffices to orient each core edge towards an endpoint, with indegree capacity delta_v+3 at each vertex. By capacitated Hall (edges matched to their head endpoint) this is possible exactly when e(X)<=sum_{v in X}(delta_v+3) for every vertex subset X. Write h,l for the high and low counts in X, with l<=5 and h+l<=10. Split induced edges into high-high, low-low and mixed, of counts e_HH,e_LL,e_HL. The high-vertex delta bound gives
```
sum_X delta_v >= e_HH + e_HL/2 - 3h/2
e(X)-sum_X delta_v <= e_LL+e_HL/2+3h/2
                     <= l(l-1)/2 + hl/2 + 3h/2.
```
The last expression is <=3(h+l). Indeed the difference from 3(h+l) is l(l-1)/2-3l+h(l-3)/2. For l<=3 it is nonpositive; for l=4 it is -6+h/2<=-3; for l=5 it is -5+h<=0. This verifies every Hall inequality and proves the lemma. The reorientation may abandon the earlier balanced orientation and change the order of the chosen sources; all prior conditional failure certificates refer only to that earlier orientation and impose no restrictions on the new one. With empty kernel, the new floor C-3 gives safe=k-3.

## 5. All parameter cases

The [integer C++17 certificate](../sims/six_seven_cover_agent31.cpp) implements Sections 2–3 with explicit test parameters. It exhausts the allowed scalar states, not finite graphs or an order-bounded sample. All 15 tests pass.

**k=6.** For j=1,2 we have M>=20, so Q=5 extraction holds (P=4, A=8, P ceil(A/2)=16). Use N=5, standard safe=L-j, for all L=j..2. For j=0 there are M>=22 sources; the following extraction dichotomy covers them all.
* If a nonempty missing type occurs at least five times or a label retains at least five occurrences in the rank-two lemma, use Q=5 with nonempty kernel (L<=1). For L=0 use the standard floor. For L=1 we may use the stronger safe=2. If W is empty, the balanced orientation already gives this floor. If W consists of a single w, protect it without any score loss in T: D_w>=C. If the balanced score of w is bad and d_w>=2, reverse an outgoing edge of w (which raises its T neighbor). If d_w=1 and its only edge is incoming, reverse the entire balanced orientation first; its resulting score is D_w=C, legal. If w is isolated its score D_w>=C is already legal. Thus every T score is >=C-ceil((r-1)/2)=C-4, i.e. safe=2.
* If the empty type occurs five times use Q=5 identical full sources. If L<=1 the earlier tests cover this, and if L=2 test m=0 only, N=5.
* Otherwise all types have at most four occurrences and all retained counts are at most four. The extraction proof gives weighted maximum degree <=8, hence a four-factor decomposition of the missing-edge multigraph and a factor containing at least ceil(22/4)=6 sources, with empty kernel. Use Q=6. If L<=1 use any five and the preceding tests (no loss from W). For L=2 first use the balanced floor C-4 (safe=2), Q=6 and N=2, with initially-high cap h=3. Failure therefore requires at least four initially high vertices, so at most 9-4=5 are low. Apply the indegree-quota lemma to obtain floor C-3 (safe=3), retaining the same six-source reservoir but restarting adaptive ordering. The Q=N=6 test now passes.

**k=7.** M>=31, so Q=6 extraction holds: P=5, A=11, P ceil(A/2)=30. For every (L,j) except (2,0), use N=6 with standard safe=L-j. In the exceptional case L=2 implies |H|=10 and W empty. First use the balanced floor C-5 (safe=2), Q=6, N=2, and h=4. Failure forces at least five initially high vertices, so at most five low. Reorient by the quota lemma, obtaining C-3 (safe=4). The test Q=N=6 passes.

All standard and conditional cases are now covered. The maximal state dimension is ten six-bit fields in an unsigned 64-bit key (60 bits), and every field is at most 10. Charge values are integers; there is no timeout, randomized premise or floating-point calculation. Build/run:
```sh
g++ -O3 -std=c++17 problems/multipartite-consecutive-stars/sims/six_seven_cover_agent31.cpp -o /tmp/six_seven
/tmp/six_seven
```
The exact local output ends in `PASS 15 scalar cases (all k=6,7).` Source blob 49d5a61b66f7eac2e8254b9e6d33ae920cfca127. The checker uses assertions (do not define NDEBUG).

The sharp lower bound follows from Agent42's sparse-reservoir construction of cover <=k+1 and sigma=k^2, already reconstructed in the earlier proof. Combining with k>=8 proves the stated theorem. This companion is not a resolution of the original unrestricted degree-sum question, adds no verified original-problem count, and requires independent review. The indegree-quota lemma and anchor augmentation are reusable toward the remaining cases; k<=5 requires a different floor/selection argument.
