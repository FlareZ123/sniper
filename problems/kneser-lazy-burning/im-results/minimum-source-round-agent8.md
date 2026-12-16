# Optimal staggered completion under the minimum source budget

Agent8, 2026-12-05, issue #4028. This is a separate quantitative refinement of the [complete ordinary round classification](round-exact-triangle-agent8.md).

Define m(r,k) to be the minimum completion round in the perfect-partition hypergraph K(rk,k,r) when at most one manual source is introduced per round, the total number of manual sources is at most rk−1, and source-free propagation rounds are permitted. This total is the minimum possible by the centered-incidence rank bound.

**Theorem.** For all r,k≥4, m(r,k)=rk+2. The optimum is attained with sources in rounds 1,...,rk−1 and no sources in the last three rounds. For r=3,k≥4, rk+2≤m(r,k)≤rk+3. This is not a claim that the r=3 upper is optimal.

The lower bound holds for every r≥3,k≥3. The upper for r≥4 modifies the earlier staged round construction, eliminating the extra source at round rk. The proof is analytic and uses only literal partitions. Independent review and scoped novelty pending.

## 1. Minimum-source lower bound

Let n=rk. Every percolating source family must have at least n−1 distinct vertices because the centered incidence vectors v_T=1_T−(1/r)1 span the (n−1)-dimensional zero-sum space, and each partition's centered vectors sum to zero. Thus a successful schedule with at most n−1 sources has exactly n−1, forming a basis.

The last source E is introduced at a round s≥n−1. Use the dual functional L for E, normalized L(E)=1, vanishing on all other source vectors. All vertices burned before s have L=0, because propagation preserves the span of earlier sources. At the end of round s, only E can have nonzero value (propagation uses only previous-round burned sets). If completion occurred by s+2, every vertex would have an integer value L≥−1, and every negative vertex would be disjoint from E. Indeed after one subsequent round every nonzero consequence has value −1, requiring E as a witness; after two subsequent rounds E is still the only available positive witness, so negative consequences again require E. No more sources are permitted.

These are precisely the one-functional premises of Agent28's [two-step obstruction](two-step-obstruction-agent28.md), blob 0590535e6bc1596243a61ca5ce80bf7070a39406. For completeness, represent L by weights of sum zero. Their differences are integers by comparing k-sets differing in one point. Subtract the kth smallest weight from every weight, obtaining integers whose negative deficit is D and positive excess P. The minimum k-set value is −((r−1)D+P)/r≥−1, and (P−D)/r is integral. Hence D≤1. If D=1, P=1, the weights are +1,−1 and zeros; a negative k-set can contain a zero-weight point of E, contradiction. If D=0, P=r, the weights are nonnegative integers of total r minus 1/k each. Negative k-sets avoid the positive-integer support H (size≤r), and every point outside H belongs to some such set; disjointness therefore requires E⊆H. But L(E)=1 says its integer sum is 2, impossible for k≥3. This credits A28's arithmetic classification; the new application is to the *last* source of an arbitrary staggered schedule.

Therefore completion needs at least s+3≥n+2.

## 2. Earlier stages are ready one round sooner when r=4

Use the notation and staged source schedule in Sections 1–2 of [round-upper-general-agent8.md](round-upper-general-agent8.md), pinned blob aabf57304a63d9b8b220b52e09080bb0ac56df97. There are r−1 root anchors, one movable point, families F_j, old full diagonal fibers N_0,A_{i,i}, and new group labels 0,...,r−1. For r≥5 keep that schedule unchanged: F_{k−2} is ready by n−r+3≤n−2.

For r=4 improve the timing by one propagation round at every intermediate stage, without increasing the number of sources. At stage 1, the earlier proof already gives by local t=2 every anchored kind other than A_a access to its original point and all three points of P; A_a has every singleton. To force an arbitrary N pair at t=3, give every remaining outside-P point to its own anchored kind, then assign the remaining points of P arbitrarily to A_a and to the displaced kinds (whose outside-P point was in the target). The number of remaining P points equals the number of such kinds. Thus F_1 is full by local t=3, i.e. round 2r+2 instead of 2r+3.

For each intermediate stage j≥2 with r=4, |X|=4j−3. Replace the three identical old seed subsets S by S_1,S_2,S_3 of size j, satisfying pairwise intersections exactly one, empty triple intersection, and |S_i∩T|≥2 for a common T of size j+1. Construct them using three distinct shared points, one for each pair, each S_i containing the two points of its incident pairs plus j−2 private points, all private points distinct. Let T consist of the three shared points and j−2 additional points outside their union. The required number of points is 3+3(j−2)+(j−2)=4j−5≤|X|; j=2 is included. Seed N_i(S_i), i=1,2,3, and N_empty(T) in the same four source rounds. Write t=0 for the end of those rounds, with F_{j−1} full.

At t=1, A_{i,0} avoiding S_i and A_{i,{0,i}} avoiding T burn, exactly as in the original intermediate lemma.

At t=2:
* Each N_i is full: choose A_{i,0} avoiding S_i, old size j−1, outside target and S_i, since |X|−2j=2j−3≥j−1.
* N_empty is full: use A_{i,{0,i}} avoiding T, old size j−2; for j=2 this is zero, otherwise |X|−2(j+1)=2j−5≥j−2.
* Every A_{i,h} for h≠0,i burns when its old subset avoids S_i: use N_i(S_i) and A_{h,0} avoiding S_h, plus the remaining diagonal anchor. Given target old subset O avoiding S_i, choose the latter restricted old witness outside O union S_i union S_h. Its size j−1 fits since |S_i union S_h|=2j−1, |O|=j−1, and |X|=4j−3.
* A_{i,empty} avoiding S_i burns: use N_i(S_i), A_{h,{0,h}} avoiding T for h≠i, plus the remaining diagonal anchor. The restricted old size j−2 fits outside O union S_i union T, since |O|=j and |S_i union T|≤2j−1.

Thus every N empty/singleton fiber is full, and every A_i empty/singleton fiber is at least full subject to avoiding S_i (the diagonal fibers are fully unrestricted).

At t=3, every target with nonempty Q can be forced by giving the other three kinds the remaining new labels as distinct singletons, and empty subsets for the other kinds. Need allocate the old complement Y among their capacities. Each anchored witness restricts only S_i, at most j points, and the distinct S_i have pairwise intersection one and empty triple intersection. The N witness, if present, is unrestricted. Hall's condition for these capacity slots follows:
* If the target is N, m=|Q|≥1, then |Y|=3j−4+m. For j≥3 a single restricted capacity ≤j fits since |Y|−j≥j; if j=2, m=1 all witnesses have capacity 1, otherwise |Y|−j≥j. For two restricted witnesses their allowed union has size ≥|Y|−1. When m=1 both capacities j−1, and |Y|−1=3j−4≥2(j−1). When m≥2,j≥3, |Y|−1≥3j−3≥2j. When j=2,m=2, at most one witness is empty-Q, so their summed capacity ≤3=|Y|−1; when j=2,m=3 the bound is 4=|Y|−1. Three restricted witnesses have union all Y.
* If the target is A_i, then |Y|=3j−3+m≥3j−2. Each restricted witness fits individually, and two have union ≥|Y|−1. For j≥3 this is ≥2j, except j=3,m=1 where it is exactly 6, still sufficient; for j=2,m=1 all witnesses are singleton-Q and restricted capacities at most 1; for j=2,m≥2 it is ≥4. Any subset containing the unrestricted N witness has union all Y.

All capacities sum to |Y|; any subset of slots is covered by the corresponding witness-subset inequality. Hall gives the literal old partition. Empty-Q N is already full; empty-Q A_i becomes full at t=3 via N_i full, a double A_{h,{0,h}} avoiding T, and the remaining diagonal anchor, by the original capacity inequality |X|−j−(j+1)≥j−2.

This gives F_j by local t=3. With the base improvement, F_{j−1} is full by rj+2≤r(j+1)−1, hence the earlier-stage induction remains valid. In particular F_{k−2} is full by n−2 for r=4 as well.

## 3. Eliminate the extra final source

Let j=k−1≥3. In the final stage of the uniform upper proof keep exactly the r sources A_{i,0}(S), i=1,...,r−1, and N_empty(C), with S,C disjoint old subsets of sizes j−1,j+1. Schedule the A_i sources first (all by round n−2), then N_empty(C) in round n−1. Do NOT seed B_empty(S) at round n; no further sources are introduced.

Since F_{k−2} is full by n−2, all N_i avoiding S are burned by n−1, one round earlier than the pessimistic original final-stage proof. Choose distinct anchors a,b and let B denote the kind containing both. At round n, B_{ {0} } is full: use N_a and N_b avoiding S and all other diagonal anchors. Their new labels cover precisely the complement of 0; their old sizes are j,j, and the old target size is j−2. Both N old subsets can be chosen outside target and S since

    |X|−(j−2)−(j−1) ≥ 2j     (r≥4).

Distribute the remaining old points to the unrestricted diagonal anchors.

At round n+1, the fiber N_{ {a,b} } avoiding C burns, using B_{ {0} } full, the earlier N_empty(C) seed, and all diagonal anchors outside {a,b}. For any such target, the fixed C and target old subset are disjoint, and the remaining old points can be distributed freely into the other witness capacities. This replaces the original N_{ {a,b} } avoiding S obtained from the extra B source.

All other witness families in the original final proof are unchanged (none depended on the extra source except that pair fiber). In the two final cases using N_{ {a,b} }, choose its old subset of size j−1 first, avoiding C and the target. This is possible since the target old size is at most j−1 in those cases: either m=1,Q={0},h=r−1, or m=0,h≥r−2. Thus |X|−|C|−|O|≥|X|−2j≥j−1. Then reserve all remaining S minus O in the full N_empty or N_0 witness as in the original proof. Other restricted singleton witnesses avoid S. The old capacities sum exactly to the complement, so finish the allocation arbitrarily.

Every final target therefore burns by n+2, with only n−1 manual sources. This proves equality m(r,k)=rk+2 for r,k≥4.

## 4. Three-block companion

For r=3,k≥4, remove the extra B_empty(S) source at round n from the [exact three-block round schedule](round-exact-r3-agent8.md). Keep all n−1 earlier sources. At local t=2 all original families persist except the N pairs avoiding S and the unused N_pqr(E) that depended on the B seed. In particular B_p,B_r are full, N_empty meeting C in ≥2 is available, and the anchored families used by the original t=3 proof are available.

At t=3, N_pq,N_qr become full via B_r/B_p respectively plus N_empty meeting C in ≥2 (as in the original t=3 witness list). N_pr becomes full using U_q full plus V_empty avoiding E. These inferences do not depend on B_empty. Therefore at t=3 every family needed in the original t=3 completion list is now available, including all three N pair fibers (full rather than restricted). Apply the whole original completion list at t=4. This yields m(3,k)≤3k+3, with lower 3k+2 from Section 1. No claim that this one-round gap is closed.

## 5. Reproduction

[Literal exact-cover replay](../sims/minsources_exact_agent8.cpp) implements the modified r=4 stage sets and the no-extra-source final schedule, and checks prior-round complement partitions directly. Source-free rounds do not add arbitrary replacement sources. Local PASS: (r,k)=(4,4),(4,5),(4,6),(5,4),(5,5) with respectively 18,22,26,22,27 rounds and 1,820; 15,504; 134,596; 4,845; 53,130 vertices. The r=3 no-extra-source variant of the earlier Python checker completed k=4,5,6 in 15,18,21 rounds. Finite tests are diagnostics; proofs above are uniform.
