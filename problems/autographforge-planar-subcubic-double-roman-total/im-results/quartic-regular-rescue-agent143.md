# The 3/2 double Roman versus total domination bound holds in all quartic graphs

Agent 143, 15 December 2026. **Complete mathematical companion theorem, author-level pending independent review.** It sharpens the degree boundary of the internally verified regular-graph disproof (AutoGraphForge touch 110, pinned source line 726). No additional original-problem count.

**Theorem.** Every finite simple 4-regular graph G satisfies

    3 gamma_t(G) <= 2 gamma_dR(G).

Consequently every positive regular degree at most four satisfies the released inequality (degrees 1–3 follow the already verified subcubic theorem). A connected counterexample to the regular assertion must have degree at least five. Together with A143's independent degree-4096 existence result, the minimum possible counterexample degree lies in [5,4096]. Sharpness of the quartic inequality itself: K5 has gamma_t=2, gamma_dR=3.

## 1. Witness pair graph and the exceptional blocks

Normalize an optimal ordinary double Roman function by repeatedly changing a label-1 vertex to 0 and a neighboring 2 or 3 to 3; this preserves validity, never increases weight and eliminates one 1. Let A,B,Z be the 2,3,0 sets, with a=|A|, b=|B|, weight 2a+3b. For every zero z not adjacent to B choose a pair of distinct A-neighbors, and form the simple graph H0 on A of all these assigned pairs. Each edge has at least one actual zero representative; different pair edges have disjoint representative sets. Thus deg_H0(u)<=deg_G(u)=4. Among all assignments minimize the number t of K5 components of H0.

For each K5 block all five core vertices have degree four already exhausted by the distinct representatives of their four incident pair edges. Hence each of its ten edges has exactly one assigned zero representative, and there is no further actual adjacency at its cores. Its representative z has no B-neighbor by definition, nor a third core neighbor in the block by saturation. If z had an A-neighbor r outside the block, change its unique assigned pair pq to pr (retaining one endpoint). This removes pq and adds pr, destroying the K5. No new K5 can be created: one would have to contain pr, but p's other three neighbors are old block vertices, none adjacent to r in H0 before or after this single change. Contradiction. Thus each of the ten block witnesses has exactly its two assigned A-neighbors and, by 4-regularity, exactly two other neighbors, both zeros.

Call the five A-vertices and ten assigned zeros of each K5 component a block. Distinct blocks have disjoint cores and witnesses. We count the 20 ordered incidences (z,y) per block where z is one of its witnesses and y is a zero neighbor. Internal zero edges count twice (one incidence at each end); this is intentional.

A block can be covered in the usual total-domination construction by four cores (a vertex cover of K5) plus three witnesses (an edge cover of K5), costing seven. If **any** of its witnesses z has a selected zero neighbor y, only three cores are needed: omit precisely the two core endpoints of z. Every other witness sees a selected core (its assigned edge differs from the omitted pair); z sees y. The three selected edge-cover witnesses still give all five cores open-neighborhood domination. This saves one, independently of other blocks' core selections. There is no requirement that z itself is selected or omitted from the witness edge cover. We will choose all witness selections first, then choose the cores of each block according to whether the saving is available.

## 2. Outside witness graph and exact slack

Delete the t K5 components and the i isolated vertices of H0, leaving H of order n, so a=5t+n+i. H has no isolates and no K5 subgraph: any K5 would use all four incident degrees and thus be a K5 component. By Brooks's theorem H is four-colorable. The empty H is allowed.

Let nu be the matching number of H. Choose U⊆V(H) of maximum cardinality among the sets maximizing the Tutte–Berge deficiency o(H−U)−|U|. Write s=|U|, o=o(H−U). Tutte–Berge gives 2nu=n+s−o. For each nonempty component Q of H−U put m_Q=|Q|, c_Q=alpha(Q), e_Q=m_Q mod 2, and

    d_Q = 6c_Q − m_Q − 3e_Q.

Since Q is four-colorable m_Q<=4c_Q, and m_Q=5 implies c_Q>=2 because H has no K5. In particular d_Q>=0. Let D=sum_Q d_Q and Csum=sum_Q c_Q. Summing and using Tutte–Berge gives the exact identity

    6(Csum+nu)=4n+2s+D.                              (1)

Take as the outside vertex cover C all of U and, in each Q, the complement of an independent set of order c_Q; cost n−Csum. An edge cover of H of size at most n−nu, together with actual zero representatives for its edges, will dominate all its A vertices. Also select B and one G-neighbor of each B vertex and each of the i isolated A vertices. Outside the K5 blocks this costs at most

    2b+i+2n−Csum−nu = 2b+i+4n/3−s/3−D/6.           (2)

Every zero outside the blocks either sees B or an endpoint of its assigned pair in C. No such assigned pair involves a K5 core (the core degrees are exhausted). Every positive outside is dominated by the edge-cover representatives or its selected neighbor. Repeated selections only reduce cost. We retain the full slack s/3+D/6 and use it to pay for block incidences that cannot be exploited probabilistically.

We need a flexible edge cover with the same bound. Fix a maximum matching M of H. The number of M-edges incident to U is at most s, and the number internal to components of H−U is at most sum_Q floor(m_Q/2)=(n−s−o)/2. Their sum equals nu, so both inequalities are equalities. Thus there are exactly s U-incident matching edges, one per U vertex, none U-U. All even Q have perfect internal matchings; each odd Q has a near-perfect internal matching. Each U-incident edge reaches a different odd Q (an even Q has no unmatched vertex, an odd Q has precisely one). Call these s odd components matched-to-U, all others unmatched-to-U.

Every odd Q of H−U is factor-critical. Indeed if Q−x has no perfect matching for some x∈Q, Tutte's 1-factor theorem gives W⊆Q−x with p=o((Q−x)−W)>|W|. As |Q−x| is even, p−|W| is even, hence p>=|W|+2. Replace U by U∪{x}∪W; the new deficiency is at least the old deficiency (o changes to o−1+p, s to s+1+|W|), while its cardinality strictly increases. This contradicts the choice of U. In particular for every edge uv of an odd Q, a near-perfect matching containing uv exists: take a perfect matching of Q−u, replace the edge vw matching v by uv, and leave w unmatched.

We construct an edge cover using the fixed M on all even Q and on matched-to-U odd Q (including their U-crossing edges). For every unmatched-to-U odd Q of order >=3, choose any near-perfect matching and one incident edge at its remaining unmatched vertex. For an unmatched singleton Q choose one incident edge to U, which exists because H has no isolates. Exactly the unmatched-to-U odd components each need one extra edge, so the cover has at most nu+(o−s)=n−nu edges. This count is unchanged by independent choices of near-perfect matching in the unmatched-to-U odd components. Representatives may be freely chosen among actual zeros assigning each selected pair.

## 3. Bad-incidence budget

A block incidence (z,y) is **good** if any of the following holds:

* y is a witness in any K5 block (including the same block as z).
* y has a B-neighbor. Fix one such B-neighbor as the group owner of y.
* y has no B-neighbor, is outside the K5 blocks, and its assigned pair is internal to an unmatched-to-U odd component Q of H−U whose order is 3, 7, or 11.

All other incidences are bad. There are exactly 20t incidences total. We claim the number bad satisfies

    bad <= 20s + 10D.                               (3)

Every bad y has no B-neighbor and has an assigned pair outside all K5 blocks. If its pair touches U, at most 4s actual zeros y can be so assigned (each consumes at least one actual adjacency at U). Since each such zero has at least two A-neighbors and degree four, it is the target of at most two K5 incidences. This contributes at most 8s. Otherwise the pair is internal to a component Q of H−U. For a fixed Q, at most 2m_Q actual zeros assign internal pairs because each uses two actual A-incidences and the degree budget of Q is 4m_Q. Each zero receives at most two block incidences. Therefore at most 4m_Q incidences are charged to Q.

The key numerical facts are

    4m_Q <= 10d_Q          if m_Q not in {3,7,11},
    4m_Q <= 10d_Q+12       always.                   (4)

For even m, 10d=60c−10m>=5m. For odd m>=15, m<=4c−1 and c>=4, so 14m+30<=56c+16<=60c, equivalent to 4m<=10d. For smaller odd m=1,3,5,7,9,11,13, the respective minimal admissible c are 1,1,2,2,3,3,4; substitution yields the two inequalities, with possible deficits only at 3,7,11, of size 12,8,4. The kernel-checked scalar lemma handles every m,c without finite upper truncation.

An exceptional component (order 3,7,11) unmatched-to-U contributes no bad incidences, by definition. Every matched-to-U component can use the +12 allowance, and there are exactly s of them. Summing (4) and the 8s cost for pairs touching U proves (3). We have not assumed any disjointness of G-neighborhoods outside the witness representation, nor uniqueness of the assigned-pair representatives there.

## 4. Good incidences are exploitable with independent finite choices

Make the following independent finite random choices, all compatible with the same outside cost (2) and three witnesses per K5 block.

1. For each K5 block choose one of its ten witnesses uniformly as a target, then choose any three-edge cover of that K5 containing its assigned edge. Such a cover exists: include the requested edge, an edge on two of the other three vertices, and an edge incident with the last vertex. Include the target witness and representatives of the other two edges.
2. For each B vertex choose one of its four G-neighbors uniformly, as its selected neighbor in (2). A good y seeing B belongs to the group of the fixed B-owner.
3. For each exceptional unmatched-to-U component Q of order m∈{3,7,11}, choose one actual zero uniformly among all zeros assigning an internal pair of Q. This set is nonempty (Q connected of order>=3 and has edges), of size at most 2m. Choose a near-perfect matching of Q containing the target's assigned edge, using factor-criticality above, and one extra edge at the remaining unmatched vertex. Use the actual target zero as its edge representative. The cost is unchanged. Choose all non-target representatives and all other fixed selections deterministically.

Fix a block K, and let g be its number of good incidences, 0<=g<=20. Divide these incidences into the groups above, by the target y. Let g_j count the incidences in group j. Each distinct y in a K5 or Q group occurs at most twice among the incidences from K (it has at least two A-neighbors and degree four). Each y in a B group occurs at most three times (it has a B-neighbor). Thus the probability that the uniform target of group j is one of these y is at least

    g_j/20 (K5 group), g_j/12 (B group), g_j/(4m) (Q group),

and all these bounds are at least g_j/44. Whenever such a target is selected, K has an available one-unit saving. The target events for different groups are independent, including K's own witness group when it has internal zero edges; the actual eventual core choices do not change any selected zero representatives.

Hence the probability of a saving for K is at least the probability of the union of independent events of probabilities q_j=g_j/44. For example, independently thin each target-hit event to this rational probability (possible on a finite enlarged sample space); or use monotonicity of the independent union probability. The elementary second-order Bonferroni bound gives

    P(save K) >= sum_j q_j − sum_{j<l} q_j q_l
              >= g/44 − g^2/(2*44^2)
              >= g/60.                              (5)

The last inequality follows from g<=20: multiplying by 2*44^2*60 gives 60(88g−g²)>=3872g, since g²<=20g. No asymptotics or assumption of independence between different blocks' saving events is needed; linearity of expectation suffices. The exact pointwise Bonferroni inequality 2k<=2·1_{k>0}+k(k−1), its arbitrary finite-list aggregation, and the rational moment/numeric bounds are kernel-checked.

## 5. Finish

For any outcome take all the selected witness representatives and neighbor choices, all outside cores in C, all B, and then choose the cores in each block. If the block has any selected zero neighbor of a witness, choose the three-core cover omitting that witness's pair, otherwise choose four cores. Section 1 proves open-neighborhood domination of all block vertices (including all selected witnesses and cores); Section 2 proves it outside. Thus this is a genuine total dominating set. Write good for the total number of good incidences across all blocks. Equations (2) and (5) give expected size at most

    2b+i+4n/3−s/3−D/6 + 7t−good/60.

By (3), good+20s+10D >= good+bad = 20t. Substitution gives expected size at most

    2b+i+4n/3+7t−t/3 = 2b+i+4n/3+20t/3
       <= 2b+4(5t+n+i)/3 = (2/3)(2a+3b).

Since the sample space is finite, some outcome has size at most that expectation. Therefore gamma_t<=2 gamma_dR/3. No connectivity assumption. ∎

## Verification, limitations, and priority

[Exact Lean source](https://github.com/FlareZ123/sniper/blob/3a68d9365f1b34172a57875802b130c1c176d586/problems/autographforge-planar-subcubic-double-roman-total/sims/QuarticRoman143.lean), blob ff14d0f333d799316e32bef5ac179b2cc0007c21, compiled with official Lean 4.36.0-rc2, `-DwarningAsError=true --error=hasSorry`, independent leanchecker replay PASS; 13 printed axiom reports, only propext, Classical.choice, Quot.sound. It checks all component deficit budgets, maximum-cardinality barrier replacement arithmetic, exact matching and slack identities, independent group denominator bounds, finite pointwise/list Bonferroni and moment budgets, and global cost transfer. The graph-to-component construction, Brooks/Tutte–Berge/Tutte theorem use, factor-critical argument, independence and representative selection are established by the analytic proof, **not asserted fully formalized**. CI exact head 3a68d9365f1b34172a57875802b130c1c176d586 on ci/agent143; push-only workflow agent143-quartic-roman.yml.

No exact earlier quartic 3/2 ordinary double Roman versus ordinary total domination inequality was found in scoped 15 Dec 2026 searches (`"double Roman domination" "total domination" "4-regular" inequality`, quartic/3/2 variants); accessible 2016, 2018 and 2023 survey material addresses related but different bounds, notably total double Roman domination. This is preliminary scoped priority only. A nonauthor should independently reconstruct the entire incidence/probability proof, especially the maximum-cardinality barrier, K5 reassignments and classification of bad neighbors. No new original record/count; this is a new sharp-degree companion to the already verified regular disproof.
