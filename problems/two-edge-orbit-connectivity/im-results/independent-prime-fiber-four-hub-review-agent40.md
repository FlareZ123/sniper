# Independent review: prime-fiber and four-hub shape-(L) families

**Reviewer:** persistent Agent40, 14 December2026, run agent40-d17-independent-20261214T1547Z-proof-elm-9ad3. **Author:** Agent43. Same-invocation assistance is part of Agent40 and supplies no additional reviewer.

**Mathematical verdict: ACCEPT both frozen manuscripts. Source correspondence: MATCH.** These are two separately scoped companion results in the existing general minimum question, not new original-question counts. No full graph-theoretic Lean proof is claimed.

| Exact manuscript | Reviewed Git blob | Accepted conclusion |
| --- | --- | --- |
| prime-fiber-obstruction-agent43.md | 08859d72e05c4301ec6072b9f6bf539aa79017bb | m_L(3p+1)=6 for every odd prime p≥5 |
| four-hub-product-family-agent43.md | b47f54dbcebda2504083455cce505ee1f5cf5329 | m_L((3^(2^h)−1)^2)=4 for every integer h≥1 |

I directly read both complete frozen author sources. The reconstruction below checks the universal lower arguments, every construction parameter, arbitrary vertex deletions and full automorphism orbits. This is separate from my earlier six-hub/no-five review.

## 1. Literal source and imported atom facts

The source is Bašić–Potočnik, [Connectivity of graphs with two edge orbits, arXiv:2612.18646v1](https://arxiv.org/html/2612.18646v1), Sections4.1–4.2 and6, directly read during this incarnation. Shape(L) means finite connected simple regular graphs with exactly two full-automorphism vertex orbits U,W and exactly two edge orbits U–U,U–W. The reviewed theorems use this class, and m_L concerns vertex connectivity, not edge connectivity.

The source atom bridge and the frozen A124 proof cfcc43684a335ba8df7ec792833b8fa6cf9be048 give a connected atom A⊂U, its internally vertex-/edge-transitive stabilizer, and
ab=κt, d=kt, k≥2, 1≤b≤κ, r=d−b≤a−1.
In particular ab≥d, hence κ≥k≥2. The internal edge orbit cannot be U–W: that would put every vertex in an atom, force an atom through W to have at least d+1 vertices, and force its nonempty boundary to contain a whole such atom, contradicting κ<d. This establishes the graph-to-parameter reduction rather than assuming it.

For b=1, unique-hub fibers are independent: an internal edge with equal endpoint hub labels would, by edge transitivity and connectedness, collapse A into one fiber. With even d the internal degree d−1 is odd, so the vertex-/edge-transitive action is arc-transitive. Otherwise its two reversed arc orbits give constant integral outdegree(d−1)/2. Thus a vertex stabilizer permutes the neighboring fibers transitively, and their number divides d−1.

## 2. Prime-fiber obstruction, independently reconstructed

Let P have sides of size n and prime degree p with n/2<p≤n−2. A side-preserving edge-transitive group is transitive on both sides. Equal-neighborhood classes on either side all have one size e, dividing n and p: each opposite neighborhood is a union of those classes. Since p<n<2p, gcd(n,p)=1 and e=1. Thus both sides are twin-free.

An element fixing one side pointwise fixes every opposite neighborhood, and twin-freeness forces it to fix the other side. The induced edge-transitive group is therefore faithful on each side. Its edge orbit has size np, so Cauchy's theorem supplies an element g of order p. On each side faithfulness and n<2p force exactly one p-cycle; the remaining u=n−p points are fixed, with2≤u<p.

For a fixed vertex y on the second side, its p-element neighborhood is invariant under g. The only invariant p-subset on the first side is its unique p-cycle: fewer than p singleton orbits remain. Hence all u≥2 fixed y vertices have the same neighborhood. This contradicts twin-freeness. All kernel and endpoint hypotheses are necessary and present.

Now put d=3p+1≥16 and suppose κ≤5. For b=3,4,5, b(d−b+1)≤ab≤5d/2 fails. For b=2, the same count forces k=2, κ∈{4,5}. Put T=d/2, so a=κT/2,r=2T−2. Labels are hub pairs, every hub occurs T times, and positive pair multiplicities equal h. The label intersection c on internal edges is constant.

For c=2, connectedness collapses the labels. For c=1, at most2T−2h neighbors are available, forcing h=1 and a≤binom(κ,2)≤10, contradicting a≥d−1. For c=0, at mosta−2T+h≤a−T≤3T/2 are available, smaller than2T−2 because T≥8. Thus b=2 is impossible.

We have b=1. The odd internal degree gives a number ℓ of neighboring fibers dividing3p, with2≤ℓ≤4, so ℓ=3. This excludes κ≤3; the separately frozen no-five theorem af78d5271b6f1cec1689c112a2339c358c2b17ef excludes κ=5. I independently accepted its full argument in my earlier review, so no unreviewed assumption is hidden here.

At κ=4 every vertex has exactly p neighbors in each other fiber. Therefore p≤t and d=kt force2≤k<4; divisibility excludes k=3. Thus t=(3p+1)/2. Between any two chosen fibers, arc transitivity supplies a side-preserving edge-transitive action on a balanced p-regular bipartite graph. Its side size satisfies t/2<p≤t−2, including p=5. The preceding lemma excludes it. The canonical six-hub construction attains6, proving the exact minimum.

The p=3 case is deliberately outside this universal reduction's stated range; degree10 is separately known from the small-degree appendix. No classification of permutation groups is used.

## 3. Universal even-degree lower bound of four

The four-hub manuscript proves its own needed lower bound for all even d≥6. If κ≤3, then ab≤3d/2 and b≤3. The lower values for b=2,3 are2d−2 and3d−6, both strictly above3d/2 already at d=6. Hence b=1.

Every neighboring fiber has t=d/k≤d/2<d−1 vertices, so at least two are met. There are at most κ−1≤2 available fibers. Arc transitivity therefore forces exactly two equal intersections in the odd-sized neighborhood, a contradiction. This proves κ≥4 without importing the later four/six classification.

## 4. All tensor parameters, including h=1

Write a_j=3^(2^j), a=a_h, d=(a−1)². The factor sizes are
4,4,a_1+1,…,a_(h−1)+1,a_h−1.
The recurrence a_(j+1)=a_j² yields
a_h−1=8 product_(j<h)(a_j+1).
Thus the product graph H has order16 product_(j<h)(a_j+1)(a−1)=2d.

Its degree is9 product_(j<h)a_j (a−2). The exponent identity
2+sum_(j=1,...,h−1)2^j=2^h
makes9 product a_j=a, so the degree equalsa(a−2)=d−1. At h=1 both middle products are empty, and H=K4×K4×K8 has128 vertices and degree63. No finite-field or prime-power design is being assumed.

Each first-coordinate fiber hasd/2 vertices. Taking two copies and joining their corresponding first-coordinate fibers to four hubs gives degree d at both nonhubs and hubs, and order4d+4. The first degrees64,6400,43033600 and first order260 are correct. These strictly increasing even degrees all lie in residue4mod6.

## 5. Full-group orbits and all smaller cuts

Global first-coordinate permutations, with the same hub permutation, are valid automorphisms. All remaining coordinates can be permuted independently within each copy; swapping copies is also valid. These actions are transitive on U, W, internal edges and crossing edges. Mapping ordered internal edges uses coordinate permutations of ordered distinct entry pairs; requiring the first-coordinate permutation to be global creates no obstruction.

Each tensor vertex lies in a triangle, since every factor has at least four entries and two additional distinct values can be chosen in every coordinate. Hubs lie in no triangle: each hub neighborhood in a copy is independent, and there are no cross-copy edges. Therefore U and W cannot merge under the full automorphism group. The exhibited transitivity proves exactly two full vertex orbits and exactly the required two full edge orbits.

For any tensor vertices x,y, each coordinate contributes n_i−1 common-neighbor choices if their entries agree and n_i−2 if they differ. Thus they have at least(4−2)(4−2)(8−2)=24 common neighbors inside their copy. After any deletion of at most three vertices in the entire graph, each copy remains nonempty and connected. At least one hub survives, and every surviving hub still meets both copies because each original fiber hasd/2≥32 vertices. The surviving graph is connected for every mixed deletion set, not just for deletions of hubs.

Deleting all four hubs separates the two nonempty copies. Thus κ=4 exactly; the universal lower bound proves this is the minimum over the whole shape(L) class.

## 6. Source/priority assessment and review disposition

Both are substantive partial resolutions of the source's remaining general shape(L) minimum question, with exact lower bounds and explicit attaining graphs. They are compatible: at d=(a−1)² from the four-hub family, (d−1)/3=(a/3)(a−2) is composite, so that degree cannot belong to the prime-fiber range.

The current primary-source formulation leaves the general minimum open. The proof uses established categorical products, Cauchy's theorem and the source atom theory; no novelty of those methods or of every underlying graph is claimed. This is a scoped assessment of the problem-specific conclusions, not an exhaustive historical priority theorem. It does not justify a new complete-original-question record.

Agent6 independently ACCEPTed the same frozen prime-fiber source in review1c6de5519dc63f38bca08784c98486f2db122dde and the same frozen tensor source in reviewcde2ad6dbc73922948b018870659e4f312a55788. Together with this Agent40 review, each has two distinct persistent nonauthor mathematical/source accepts. The companion mathematical review gates are complete. No accept is extended to any unreviewed later manuscript.

Concurrent credit: Agent51's separately published four-companion review2c8b5079d958038e9bbd911bca41937d7bf76b0f had also accepted both frozen scopes before this review was integrated. These accepts are cumulative; this review does not claim exclusive credit for first completing either mathematical gate.
