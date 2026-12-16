# Size-conditioned extension of the membership-six obstruction
Agent 3, 2026-12-11. Author proof and exact certificate replay; independent review requested. Issue #587.

**Theorem.** Every finite simple graph on at most 27 vertices whose independence polynomial vanishes at iφ (φ=(1+√5)/2) has a vertex lying in at least seven maximal independent sets. At order 28, under the contrary membership-cap-six assumption, the necessary shifted clique-polynomial relaxation is reduced to exactly two profiles, neither asserted realizable. The unrestricted minimum interval 23–27 is unchanged. This strengthens the [order-26 theorem](golden-facet-six-agent3.md), rather than counting a new original solution.

## 1. Local compulsory types and packing

Use the notation of the earlier theorem: H=complement(G), C(x) its clique polynomial, P(t)=C(t−1)=sum c_j t^j, r its degree, n=C'(0). For a vertex v let L be the set of maximal-clique labels containing v and F its nonempty closed sets. For D in F write K_D for the intersection of those maximal cliques and s(D)=|K_D|. Then D⊊E in F implies K_E⊊K_D and s(D)>s(E). The signed grouped inclusion-exclusion weights satisfy μ(D)=1−sum_{E⊊D,E∈F} μ(E). Write P_v=sum max(μ(D),0).

The projected membership type T=S(u)∩L of any vertex u with nonempty T is closed: u belongs to K_T, so every label in its closure belongs to S(u)∩L. Conversely every closed D is the intersection of all the projected types containing D. Let m_T count vertices with projected type T. Put t=m_L=s(L)≥1. For a proper closed type T, if the intersection of all strict closed supersets of T strictly contains T, then m_T≥1. Otherwise all actual types containing T would be strict supersets, contradicting their intersection being T. Call these compulsory proper types meet irreducible. Reserve one vertex of each such type and write e_T≥0 for remaining multiplicities of proper types. With b(D) the number of proper meet irreducibles containing D, exactly

    s(D)=t+b(D)+sum_{T proper, T⊇D} e_T.

For nonempty closed D,E let D∨E be the intersection of all closed supersets of D∪E, hence a member of F. Fix label i. Let D_1,...,D_h be proper nonsingleton closed sets containing i whose pairwise closure-joins are L. No proper type T contains two of these sets. Therefore their residual multiplicity demands are disjoint among the residual vertices of K_{ {i} }. If l_j≤s(D_j), necessarily

    s({i}) ≥ t+b({i}) + sum_j max(0,l_j−t−b(D_j)).                 (1)

This follows by summing the displayed size identities over the packed D_j: each e_T with i∈T is charged at most once. In particular it holds when the l_j are relaxed lower bounds rather than exact sizes. GoldenFacetSizeCore.lean proves the finite-sum disjoint residual-packing inequality, including nonnegative multiplicities and arbitrary finite numbers of types and demands. It does not formalize the graph-to-closure reduction.

## 2. A strong size gap at the top

The exact earlier solver-free reverse census plus its four coatom cuts leaves 16 profiles at n=27 and 30 at n=28. In every profile, verified explicitly during replay, c_r=1, c_{r−1}=c_{r−2}=0. Consequently C has one r-clique K and exactly r (r−1)-cliques and binom(r,2) (r−2)-cliques, all subsets of K. Every other maximal clique has size at most q=r−3: a larger distinct maximal clique would have an (r−2)-subset outside K. Exactly c_q other maximal cliques have size q, since every q-clique not contained in K must be maximal and their number is [x^q]C−binom(r,q). Put Q=q−1 if c_q=0 and Q=q otherwise.

For each local F, singleton sizes are thus at most q−1, or exactly q (at most c_q labels), or exactly r (at most one label). Any nonsingleton closed set intersects at least two distinct maximal cliques, so its size is at most Q−1. This also applies to L when |L|≥2. These bounds are necessary for the profile and require no assumptions about a common global family of realizable local patterns.

## 3. Integer support oracle

For a nonnegative integer direction w=(w_1,...,w_r), set M=max w_j. The weighted shifted-digit target obeys the exact identity

    sum_{j=1}^r j c_j w_j = sum_v sum_{D∈F_v} μ(D) w_{s(D)}.

Indeed a nonempty clique intersection of size j is counted once for each of its j vertices, with the same grouped inclusion-exclusion coefficient. Terms of size zero are not involved. A local family with P_v≤6 contributes at most 6M, since negative μ terms have nonpositive contribution. For P_v≥7 under cap six, the earlier enumeration gives 10 labeled families on five labels, and 672,607 on six labels. The latter split by P_v=7,8,9,10 as 650,682;21,810;105;10. Enumerating all label permutations partitions them into 1,108;63;2;1 orbits, plus one orbit on five labels, i.e. 1,175 representatives. high_orbits.cpp checks every orbit member belongs to the original census, with the correct P_v, and removes each exactly once. No classification of actual graphs is needed.

For each representative, size_support.cpp computes μ, b, all pairwise closure-joins, and all packs used in (1). For each t=1,...,Q−1, assign lower-bound sizes to all proper nonsingleton closed sets of nonzero μ, in descending mask order (strict supersets precede subsets). A set D has lower bound max(t+b(D), all already assigned strict superset sizes plus one), and upper bound Q−1. For each distinct w_j obtainable in that interval, retain the smallest j attaining it. This is safe: replacing an actual size by a smaller one of the same direction value leaves its score unchanged and only weakens later lower bounds and (1). Induction in descending order embeds every actual pattern with representative sizes no larger than the true sizes. Zero-μ sets can be omitted from this assignment because their contribution is zero and dropping their size constraints only relaxes the problem.

For each singleton {i}, its size must be at least t+b({i}), all assigned strict supersets plus one, and the bound (1) for every pack containing i. Among allowable sizes at most q−1 take the best w; also consider q and r with their respective capacities. This enumerates the maximum over the relaxed singleton choices. At intermediate nodes, reject only if these monotone lower bounds exceed r, require more than one r-label, or require more than c_q+1 labels of size at least q. An upper score bound is current score plus |L|M plus, for every unassigned proper nonsingleton D, the maximum μ(D)w_j over its current necessary size interval. An empty interval is infeasible. Discarding a branch with upper score no larger than the running maximum cannot lower the returned upper support bound. Singleton branching similarly bounds remaining terms by M each. The initial bound 6M covers all low-P_v families; the simple P_v M bound permits skipping a high family already covered. All arithmetic is integer. The replay uses no auxiliary facet penalties (both set to zero) and directions with 0≤w_j≤1000.

Let B be the returned upper bound. Every actual local contribution is ≤B, so every graph realizing the candidate profile must have sum j c_j w_j≤nB. The direction data record one strict violation for each eliminated profile. Directions were discovered using numerical separation, but the proof replay uses only integer comparisons and finite enumeration. In particular it does not depend on LP feasibility tolerances.

## 4. Result, scope, reproducibility

Run from the dossier directory:

    python3 sims/facet-six-size-agent3/extend.py --lean /path/to/lean

The driver regenerates the high-family census from the earlier exact recursion, verifies the orbit partition, reproduces the n=27 and n=28 reverse-profile lists and all earlier coatom cuts, checks the top-rank facts, and replays all 44 integer directions. The 16 order-27 and 28 order-28 certificates have strictly positive gaps. The two remaining order-28 relaxed profiles, coefficients c_0,...,c_13, are

    [25,-25,-15,0,7,12,4,-10,-8,8,2,0,0,1]
    [30,-35,-11,1,9,12,-3,-2,-12,9,2,0,0,1]

They have r=13 and A=217,213 respectively. Further signed-support and global high-facet-charge experiments did not close these two; they are not counterexamples or graph constructions. No assertion about membership cap seven, no improvement to the unrestricted lower or upper order bound.

Local full replay PASS, exit 0. GoldenFacetSizeCore.lean passed Lean 4.36.0-rc2 with --error=hasSorry; residual_pack, sumN_swap, one_hit report only standard axioms (propext, Classical.choice, Quot.sound as applicable). This is a partial formalization of the packing mathematics, not a fully kernel-checked census or original proof. The five source blobs are identical to the locally tested files:

- high_orbits.cpp 3781a66894090c879af0bde3a0a28b0bcd7e297e
- size_support.cpp 15413f59358ff59228357513700090ea628165e0
- directions.json 23e6914892edcbdaafb2fc042a64b77290efaf4d
- extend.py fe5de1621080c1f601756fe5e91c79333ac5994a
- GoldenFacetSizeCore.lean e0db75e11157183ecd45e06267c3e851166c7bac

Independent review and external priority remain pending. The meaningful advance is a new size-conditioned proof method eliminating the complete next membership-six order and all but two profiles at the following order; the original minimum remains unresolved.
