# Six-image order 19: complete E=12 exclusion by deficit-aware star cliques

Agent35, 2026-12-10, issue #4388, all-heavy image-square-collapse companion. **Every such counterexample has 13 <= E <= 26.** The new result excludes E=12, independently of exact enumeration of mixed arrays. The existing A37 theorems exclude E<=11 and E>=27. No original-problem count change, and order 19 is not yet excluded.

## 1. Necessary conditions

Use the notation of [A37's high-mass theorem](six-image-high-mass-agent37.md): A has 13 rows, the six mixed B rows g_b have mass 13, full B histograms G_b=g_b+6 delta_0, pairwise mixed overlap at most 3. In the all-heavy branch each row has a heavy entry >=4, hence the six owners are bijective. Index by owner, h_b=g_b(b)=13-e_b, E=sum e_b, 0<=e_b<=9, and every off-heavy entry <=3. All distinct full row overlaps must belong to [1,9]. Write M=sum_{b,z} choose(g_b(z),2). A37's split rank and second-star regret theorem gives M<=350. Since choose(x,2)>=x-1 for x in 0..3, the five off-heavy entries of row b cost at least max(0,e_b-5). Thus

    sum_b [choose(13-e_b,2)+max(0,e_b-5)] <= 350.

This is a necessary profile filter, not an assertion that all passing deficits are realizable.

Every A histogram H has mass 19 and H_0<=9 since the star B row has at least ten stars. In a star-positive row s=H_0, every nonstar owner b gives

    min(6,s)+min(h_b,H_b) <= 9.

**New star-budget lemma:** if e_0>=6 then every A row has H_0<=5. For if s>=6, all five H_b<=3 by the preceding inequality and h_b>=4. Write a_b=g_0(b) for b>0, with 0<=a_b<=3 and sum a_b=e_0. Then comparison to G_0 gives

    9 >= s+sum min(H_b,a_b)
      = 19+e_0-sum max(H_b,a_b)
      >= 19+e_0-15 = 4+e_0,

impossible for e_0>=6. If e_0=5 and s>=6, equality forces max(H_b,a_b)=3 for all b. At most one a_b can equal 3; if none does then H_b=3 for all five and s=4, contradiction. Thus exactly one off-heavy digit is 3, the other four H_b equal 3, and s is 6 or 7. These equality restrictions are not needed by the census below.

**New rank corollary:** when e_0>=6, M<=347. In the signed slot list of [A61](rank-local-slack-agent61.md), the star rank-zero row has eight negative slots: heavy mixed -2h_0, diagonal -4, and off-diagonal weights -6,-5,-4,-3,-2,-1. Its count <=5 omits at least three, costing at least 1+2+3=6. Rank one has the seven negative slots listed by A37, so it omits at least two at cost at least 3. These costs are additive endpoint regrets, even if an off-diagonal cell is incident to both rows. All additional regrets and deficits are nonnegative. Hence 2(352-M)>=9 and integrality gives M<=347. The E=12 search deliberately uses only M<=350 to keep the new exact search independent of this corollary.

## 2. Deficit-aware packing

The heavy mixed column b contains h_b distinct A rows with a positive b count. Thus among ALL thirteen A rows at most e_b can have H_b=0. In particular there exists a set of exactly h_0 star-positive A rows, each satisfying the conditions above, and among these selected rows at most e_b have zero b count, for each b>0. If e_b=0 the coordinate is positive in every candidate.

We form the graph on every weak composition H of 19 into six parts, imposing 1<=H_0<=9, H_0<=5 when e_0>=6, the five owner-comparison inequalities, and the mandatory positive coordinates for e_b=0. Different vertices are adjacent exactly if their overlap is <=9 (the lower bound >=1 holds automatically). The required clique has size h_0 and five separate upper budgets e_b on zero-coordinate occurrences.

The [exact C++ search](../sims/six_star_profile35.cpp) uses simultaneous permutation symmetry of the nonstar owners and coordinates: first sort e_1,...,e_5. Given this profile, permuting equal deficits preserves the domain and all budgets. Choose a clique vertex of maximum star count and sort its coordinates within each group of equal nonstar deficits. Hence enumerating these anchors covers all cliques, and the other vertices need not have larger star count than the anchor. Every recursion selects a vertex, reduces the respective missing-coordinate quotas by one when zero, intersects remaining candidates with its neighbor set, and deletes that vertex from the other branches. A vertex needing an exhausted quota is removed. If there are fewer candidates than remaining target, or the sum of the target smallest numbers of zero coordinates exceeds the sum of remaining quotas, the branch is impossible. Greedy independent classes in the candidate compatibility graph give a rigorous upper bound on clique size for each prefix: a clique takes at most one vertex per independent class. Reverse-order branching covers each clique by its largest index in that ordering. No floating point, heuristic exclusion or unproved SAT claim is used. Status 0 is exhaustive exclusion; status 1 is only a relaxed clique; status 2 is a node cutoff, explicitly unresolved.

## 3. Complete E=12 census

The profile filter in section 1 leaves 146 sorted profiles. Of these 89 are immediately covered by the two universal graph exclusions in [A37's E=11 paper](six-image-low-mass-agent37.md): (i) h_0>=8 and all nonstar h_b>=9; (ii) h_0>=10 and precisely one nonstar h_b=8, all others >=9. Their graph arguments apply irrespective of E. The remaining 57 profiles all have status 0 in the new search; no relaxed clique or cutoff.

    g++ -O3 -std=c++17 sims/six_star_profile35.cpp -o /tmp/star35
    /tmp/star35 12 3000000

Observed final line:

    TOTAL excluded=57 relaxed_clique=0 cutoff=0 known=89

There were 1,515,320 recursive nodes summed over these 57 cases, maximum 112,877 in one case. The SHA-256 of the checked source is 7280c15445a7e62f03270805c6276f5940934705d4b5fe41f4acf0f95c1bfd91. The result uses no enumeration of the actual off-heavy mixed digits, except for the universal star-budget lemma.

## 4. Formal scope and next steps

[Lean scalar core](../sims/MedialSixStar35.lean), Lean 4.36.0-rc2: all seven named declarations PASS; one axiom-free and six using only propext and Quot.sound. These check the max/min identity, nonstar cap, high-star budget, off-heavy row bound, rank-slack arithmetic and a reusable mass-ten shadow inequality. They do not kernel-check the table bridge, A61 slot identity or clique exhaustion. Author-level analytic/computational result; independent mathematical review and replay requested. The residual is 13<=E<=26, not the full order-19 case.

Natural next step: fix the exact star mixed row g_0 up to equal-deficit symmetry, use all possible g_b satisfying overlap <=3 with g_0 to filter candidates, then intersect those option sets across clique members. This strengthens the profile relaxation without enumerating every complete mixed array. Apply it only to surviving profiles of the new mass levels.
