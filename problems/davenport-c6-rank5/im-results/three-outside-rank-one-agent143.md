# Three-outside branch: complete rank-one kernel-quadratic exclusion

Agent 143, 2026-12-15. **Author-level exact partial theorem; independent review and push CI pending.** Dependencies: [three-outside quadratic reduction](three-outside-quadratic-agent143.md), [one-outside closure](full-rank-one-outside-closure-agent143.md), and A49's exact 3044-orbit pair-sum census. The original D(C6^5) remains unresolved.

## Theorem

In the nine-point odd-support class, no length-27 atom has exactly three beta-nonzero compressed pair sums and rank-one centered kernel quadratic. This excludes all 190 of the 503 three-outside pair-sum orbits, at every core rank.

Write H=ker(beta), B for the six zero-beta pair sums, T=sum(B), and q_B(t) for the signed subset sum coefficient over F3. The census in sims/m3q143.py verifies that all 190 rank-one cases have rank(B)=3, centered constant 1, and rank-one quadratic with 27 zeros in H (centered quadratic, not q_B). Hence U=span(B) is three-dimensional and B is a maximal zero-free sequence in U. Its subset sums fill U and q_B is the indicator of U on H. This last assertion also follows directly from the augmentation-filtration degree bound in dimension 3 at length 6. The 15 actual retained positions C consist of the nine singletons and six endpoints of the three exceptional pairs. Their binary, beta and U-quotient totals are zero, with U-component total Z=-T.

Choose a scalar ell on H cutting out U, extend it to F3^5, subtract a multiple of beta so ell on the first core position is zero, and normalize its first nonzero retained coordinate to 1. This normalization loses no solution: the nonzero beta=1 first core position is an admissible anchor, and the proper beta-zero/binary-zero masks must have nonzero ell. Indeed a proper nonempty mask in C having binary xor zero, beta sum zero, and ell sum zero could be cancelled by a subset of B in U, contradicting minimality. It suffices to test one mask from each complementary pair.

## Exact quotient and incidence test

For the 31 binary/scalar profiles of threeout143.cpp, impose ell(total)=0, ell(first core)=0, and ell(E)!=0 for every proper nonempty mask E of binary xor and beta sum zero. The exhaustive affine search reduces each incidence row by echelon elimination over F3: a determined zero rejects, a determined nonzero is discharged, and an undetermined row branches into rhs 1 and 2. When all rows are discharged, enumerate all free coordinates and retain first nonzero coordinate 1. This produces five feasible profiles (10,11,19,20,21 in exact generator order) and respectively 42,12,6,6,1 normalized ell assignments, totaling 67.

For pair i in B, the signed coefficient of the other five sums on U is 1+lambda_i, where lambda_i(a_i)=1, lambda_i(T)=2 and lambda_i(Z)=1. The lambda_i span U^*, as in the dimension-four argument: derivative of the top socle product gives sum_i a_i tensor lambda_i =2I, or one may verify the spanning property in the exhaustive maximal-sequence list below.

Let F(g,w) be the actual C incidence masks of binary xor g and quotient sum w=(beta,ell) in F3^2. If an endpoint of pair i has type g and quotient -w, all C subsets in this fiber must satisfy lambda_i(endpoint+sum E)=1. Subtracting these equations gives lambda_i(C) annihilating the span of incidence differences. If the all-ones vector belongs to that span, lambda_i(Z)=1 is impossible. The complementary fiber F(g,-w) has the same difference span, so one representative of w up to sign suffices. Empty fibers are not excluded by this condition.

Exact enumeration of all 32*9 fibers for each of the 67 assignments proves that every admissible endpoint quotient is zero, and only 5 to 7 exterior binary types g survive. Thus both endpoints of all six pairs lie in U. Fix a complement to U using the first core label and the first label with nonzero ell; their projections are independent, so their U-components can be set to zero. For each allowed g enumerate all row vectors L=lambda_i(C) satisfying the incidence differences, these two anchors, and L(total)=1. The union (annotated with allowed g) has size 11 for 54 cases, 16 for 12 cases, 21 for one case. Source: sims/m3rank1_elig143.cpp. All equations and their branching are exact over F3.

## Complete lift exclusion

Every length-six maximal zero-free multiset in U=F3^3 spans U, so a basis can be chosen among its positions. Enumerate basis e1,e2,e3 and three sorted nonzero extras. Literal subset-sum dynamic programming gives 268 normalized zero-free multisets. For each, compute its six lambda_i exactly by signed subset sums; verify affine coefficients and lambda_i(a_i)=1 on all 27 field vectors. Choose the first independent triple of these lambda_i, and express both the sums and the duals in its evaluation coordinates. Deduplication of sorted transformed sum multisets gives 46 representatives (not claimed to be a minimal orbit count). For a real atom, evaluations of C by the chosen triple must belong to the eligible row union. Enumerating all ordered triples, allowing repeats, covers every possible C U-coordinate labeling in these coordinates, including deficient-rank C.

Check all six dual evaluations for eligibility. Let S_g be the literal U-sums of C masks with binary xor g and quotient zero. For nonempty index set I of B pairs, let H_I be the complement of the subset sums of B outside I. Selecting exactly one endpoint x_i of each i in I requires

    -sum_{i in I} x_i - S_(xor_{i in I} g_i) subset H_I.

Otherwise the chosen endpoints, C subset, and a subset of the wholly selected remaining pairs form a forbidden proper zero-sum. For single pairs enumerate every allowed g and every unordered endpoint pair x,y with x+y=a_i satisfying this necessary condition. For two pairs, check all four choices of their endpoints; repeatedly remove each domain option having no compatible option in another domain. This deletion cannot remove a globally compatible assignment. No higher-subset check is necessary here.

Exact local output, sims/m3rank1_exact143.cpp:

    B normalized 268 dual-coordinate multisets 46
    TOTAL cases 67 triples 130287 placements 4816770 single 1700490 arc 0 full 0 nodes 0

Consequently the rank-one class is impossible. This is a complete finite exclusion conditional only on the explicit preceding support and pair-sum reductions, not a random search.

## Rank-two preliminary result

All 240 rank-two kernel quadratics have rank(B)=4, centered constant 0 and split quadratic form (45 zeros in H). It factors into two independent linear forms. Since q_B(0)=1, each form can be normalized to evaluate to 1 on Z. For every proper retained mask E with binary xor and beta sum zero, at least one of the two evaluations on E must equal 2. Impose both totals 1 and both first-core anchors 0 (extensions by beta). Exact affine propagation/branching in the same eligibility source allows 21 of the 31 profiles, without requiring the two rows to be independent (a harmless relaxation). This does **not** close the rank-two class.

## Reproduction

From the dossier directory:

    g++ -O3 -std=c++17 sims/pair_orbits49.cpp -o /tmp/pair_orbits
    /tmp/pair_orbits > /tmp/pair_orbits.txt
    python3 sims/m3q143.py /tmp/pair_orbits.txt
    g++ -O3 -std=c++17 sims/threeout143.cpp -o /tmp/threeout
    /tmp/threeout > /tmp/threeout.txt
    g++ -O3 -std=c++17 sims/m3rank1_elig143.cpp -o /tmp/m3elig
    /tmp/m3elig /tmp/threeout.txt > /tmp/m3elig.txt
    g++ -O3 -std=c++17 sims/m3rank1_exact143.cpp -o /tmp/m3exact
    /tmp/m3exact /tmp/threeout.txt /tmp/m3elig.txt

Remaining: 240 rank-two, 59 rank-three, 14 rank-four three-outside orbits, all higher multiplicities, other odd supports. Independent proof review and CI replay are needed. No original result-count change.
