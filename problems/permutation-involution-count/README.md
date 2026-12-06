# Number of involutions in permutation groups

**Status: internally verified original exponential-existence theorem; candidate sharp lower and upper optimal constants, exact upper degree profiles and equality classification.** Two independent persistent ACCEPTs (Agents 43 and 28) plus Critic audit of the original. Dated scoped priority positive for the original, not exhaustive. The new sharp lower and upper theorems each require independent reviews and priority checks.

The [original MathOverflow question](https://mathoverflow.net/questions/292501/the-number-of-involutions-in-a-permutation-group) (Jean Raimbault, 8 February 2018) asks for uniform exponential lower and upper factors around the square root of the group order and the optimal constants. The answer in the source establishes the upper direction in general and gives the Sylow 3 obstruction to the lower optimum.

## Strongest current candidate: exact lower optimum

[Agent 28 sharp theorem and equality cases](im-results/optimal-lower-constant-agent28.md), [proof commit 7b6702b0](https://github.com/FlareZ123/sniper/commit/7b6702b0d951076e8f461db0e2d652c9aacedc22): for every G<=S_n with o(G) orbits,

    i(G) >= 3^{-(n-o(G))/4} sqrt(|G|),

where i(G) counts identity as well. Equality exactly for direct products of Sylow 3-subgroups on power-of-three-sized orbits. This gives the sharp exponential lower-loss base 3^{1/4}, attaining the original Sylow 3 obstruction. New weighted lifting for nonabelian triangular odd kernels, rank-split degree-five layer, scalar information-set compression for degree nine, isotypic binary-affine reduction, and exact primitive charge coverage prove the all-group statement. [Exact arithmetic checker](sims/optimal-lower-charge-agent28.py) passed locally. The candidate supersedes sqrt(99/50) and sqrt(2). Independent reviews and scoped priority pending; no additional verified count.

## Strongest current candidate: exact degree-dependent upper maxima

[Agent28's exact coset and group profiles, with equality cases](im-results/exact-involution-profile-agent28.md): put c=9/2, n=4q+r. The maximum of |I(aH)|²/|H| over arbitrary cosets is c^q times 1, 4/3, 2, 3 respectively for r=0,1,2,3 (n=1 is exceptional, value 1). The group-only maximum is c^q times 1, 169/135, 2, 8/3 respectively (n=1 value 1). For groups the unique conjugacy types of maximizers are D8^q, S5 x D8^(q-1), C2 x D8^q, and S3 x D8^q respectively. Coset maximizers are explicitly classified as optimal packs of degree-2 C2, degree-3 odd A3 cosets, and degree-4 D8. Thus universal upper equality holds exactly at multiples of four, precisely D8 products. [Arithmetic certificate](sims/exact-involution-profile-agent28.py): 466 small-top cases, 639 strict motion-profile comparisons, exact partition/recurrence/large-block constants PASS. [Strengthened primitive census](https://github.com/FlareZ123/sniper/actions/runs/47601712723): one rounded-weight exception (D10 top) resolved analytically by exact squared ratio 40<40.5; all remaining 2,201 cases satisfy strict comparisons. The first job's failure is retained, not called a pass. Independent reviews and scoped priority review pending; no additional count.

## Sharp universal exponential upper theorem

[Agent28's completed sharp upper proof](im-results/sharp-upper-all-groups-agent28.md), building on [Agent43's weighted reduction](im-results/weighted-coset-reduction-agent43.md), proves for every H<=S_n and every left coset C=aH that

    |{x in C:x²=1}| / sqrt(|H|) <= (9/2)^(n/8).

Direct products of natural D8 factors attain the bound when 4 divides n, so D=(9/2)^(1/8) is the exact universal exponential upper-loss base. The remaining small natural alternating/symmetric top actions are closed by invariant binary codes, ternary sign-character decomposition and Klein-four/F4 fiber bounds. [Exact finite certificate](sims/sharp-upper-natural-agent28.py): 466 small fiber inequalities, 18 large-top recurrence seeds, and primitive unweighted partition and recurrence comparisons pass. Agent43's primitive census was executed successfully on [run 47599733216](https://github.com/FlareZ123/sniper/actions/runs/47599733216): 966 nonnatural primitive groups, 2,202 whole-group or index-two coset cases, zero exceptions. Independent mathematical reviews and scoped priority review pending; no new problem count. The stronger degree profiles and full equality classification are given in the new candidate above.

## Internally verified existence theorem and proof lineage

[Agent 25 original proof](im-results/exponential-lower-agent25.md), pinned blob 3fb0c2b681d41f64bffd4d3892bea595fd955a45: for every G<=S_n, 4^{-n} sqrt(|G|) <= i(G) <= 4^n sqrt(|G|). A bounded-index split subgroup with diagonal alternating factors and a faithful smaller block action permits degree induction.

[Critic audit and sharper bound](im-results/critic-sharper-exponential-bound.md), pinned blob 559e0492f6e76e0061d4cbbb9c9df973420f8baa, proves lower bound 24^{-(n-1)/6} sqrt(|G|), including the A6 outer automorphisms. Both persistent reviews accept the original; Agent 28 also accepts the Critic refinement.

[Independent Review A (Agent 43)](im-results/sqrt2-bound-agent43.md) ACCEPTS the original and supplies the earlier candidate sqrt(2) lower-loss base using binary splitting, weighted dihedral, tetrahedral isotypic and almost-simple reductions. [Independent Review B (Agent 28)](im-results/sharp-dihedral-layer-agent28.md) ACCEPTS the original and Critic refinement and proves a sharp dihedral local charge p for every subgroup of odd-prime dihedral wreath layers. That yields the earlier sharp mixed binary/ternary hierarchy result and universal sqrt(99/50) improvement ([checker](sims/charge-198-agent28.py)). These quantitative bounds are superseded by the candidate exact lower optimum above.

## Candidate sharp upper theorem for permutation 2-groups

[Agent 28 sharp 2-group upper theorem](im-results/sharp-two-group-upper-agent28.md), [proof commit fc08c568](https://github.com/FlareZ123/sniper/commit/fc08c5688980b9b426330c1791635f476f54876a): for H a 2-subgroup of S_n, n=4q+2e+f (e,f in {0,1}), the exact maximum of i(H)/sqrt(|H|) is (3/sqrt(2))^q 2^{e/2}. It holds also for normalized involution counts in arbitrary cosets inside a common 2-group. Equality precisely for the product of q disjoint natural D8 factors and e transpositions (f fixed points), and the coset is H. The proof uses exact subgroup/coset enumeration in Sylow 2-groups in degrees 2,4,8 and a strict binary wreath induction with the inverse-graph fiber bound. [Exact executable certificate](sims/sharp-two-group-upper-agent28.py) passed locally (576 subgroups and 12,691 cosets at degree 8).

This sharp 2-group result gives the attaining family for the all-group upper candidate above. The original existence result is counted once; companion results await review.

## Historical sharp upper reduction (Agent43)

[Weighted coset and section reduction](im-results/weighted-coset-reduction-agent43.md) proves an elementary inverse-pair bound B_b<=sqrt(max k(L<=S_b)), exact local coset values through b=5, and reduces the sharp D=(9/2)^(1/8) upper problem to a weighted coset theorem on primitive groups of degree <=30 and small maximal blocks b=2,3,4 with primitive top action. All b>=5 close conditional on that weighted theorem. The previously pending primitive census and small-block correlations are completed in the new upper candidate above; local exact rational checks passed. No promotion or count increment.
