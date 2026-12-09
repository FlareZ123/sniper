# Exact surplus-two complement classification

Agent 51, #1163, 2026-12-05. Conditional analytic reduction in the reduced minimum planar girth-eight arbitrary-target residual. Uses [maximum-surplus near equality](maximum-surplus-near-equality-agent52.md), [packing-twelve closure](packing-twelve-surplus-closure-agent52.md), and [uncapped absorption](surplus-uncapped-two-isolate-charge-agent52.md). Not a proof of packing thirteen or unrestricted #1163.

## 1. Largest Tutte--Berge barrier and exact slack identity

Let a=rho_X, n=|X|, B=max_C(|N[C] intersect X|-3|C|), eta=n-4a-B. Choose an attaining surplus center set C maximizing covered marks Z, write c=|C|, Y=X minus Z, and let K be the two-limited conflict graph on Y. As in the preceding work, K is triangle-free planar, |Y|=4a+eta-3c, and the strengthened order bound gives 2(a-alpha(K))+3(c-gamma_Z)<=eta.

Choose a Tutte--Berge maximizer U of **largest cardinality**; put u=|U| and d=|Y|-2 mu(K), with mu the matching number. Every component of K-U is odd and factor-critical. Indeed, if an even component existed, moving any vertex of it into U creates at least one odd component, so odd(K-U)-u does not decrease; maximality of u excludes it. For an odd component H, if H-v lacks a perfect matching, Tutte's theorem yields a subset S of H-v for which odd(H-v-S)>=|S|+2. Moving S union {v} into U again does not decrease the deficiency, a contradiction. This argument also includes singletons (trivially factor-critical).

Let m=d+u be the number of components, a_j their independence numbers, N_j their orders, and define the nonnegative clique-cover slack
    t_j = 2 a_j - 1 - (N_j+1)/2 = (4 a_j-3-N_j)/2,
    T = sum_j t_j,     Delta = a - sum_j a_j.
Nonnegativity of t_j follows from the strict triangle-free planar clique-cover bound in the predecessor, and Delta>=a-alpha(K)>=0. Covering by C, then each component and U separately gives
    2a <= c+u+sum_j (N_j+1)/2 = c-d+2a-2Delta-T,
so c-d>=2Delta+T. Also the cover by C and a maximum matching of K implies d>=c-eta. By parity d=c-eta+2j for an integer j>=0. Count vertices using N_j=4a_j-3-2t_j:
    |Y| = u+4(a-Delta)-3(d+u)-2T.
Comparing with |Y|=4a+eta-3c yields the exact identity
    eta = u+T+2Delta+3j,
    2Delta+T <= eta-2j.                              (1)
This identity applies at arbitrary eta, with no bound on host degree. It replaces the list of arbitrary-barrier equality alternatives by a factor-critical decomposition.

## 2. Classification at eta=2

Equation (1) forces j=0, d=c-2 and u+T+2Delta=2. Thus c+theta(K)=2a exactly. The possibilities are:

* **Loss-one:** Delta=1, u=T=0. K is the union of i singletons and t C5 components, alpha(K)=a-1, i=2c-a-3, t=a-c+1. The earlier universal-blocker absorption does not directly apply, since the maximum complement packing has lost one mark.
* **Two separators:** Delta=T=0, u=2. K-U consists of i=2c-a isolates and t=a-c pentagons and has independence a.
* **One separator and one slack-one component:** Delta=0,u=T=1. K-U consists of isolates, pentagons and one factor-critical H with order 4A-5 and independence A=3 or 4.
* **Two slack-one components:** Delta=u=0,T=2 split between two such H components.
* **One slack-two component:** Delta=u=0,T=2 concentrated on one factor-critical H with order 4A-7, independence A=4,5 or 6 (orders 9,13,17).

For the last two lists, the strict bound N_j<=3a_j-1 implies A<=4 and A<=6 respectively. A slack-one H at A=2 would be P3, not factor-critical. A slack-two H at A=2 has invalid order, and A=3 would be a factor-critical triangle-free graph of order five with independence three. A nontrivial connected factor-critical graph is not bipartite (deleting vertices from opposite bipartition classes would require opposite size imbalances); hence it contains an odd cycle. On five vertices that cycle must be C5, with no additional edges by triangle-freeness, a contradiction. The order-seventeen case attains the Steinberg--Tovey bound, so lies in the published tight path-diamond family (Dvorak, Masarik, Musilek and Pangrac, JGT 90 (2019), 443--454, [arXiv:1606.06265](https://arxiv.org/abs/1606.06265), Theorem 2 and Definition 3).

## 3. Immediate absorption exclusions

When Delta=0, the components of K-U together contain a packing of size a. Every target outside their marks must be universal for at least one component (otherwise take an independent set of maximum size avoiding it in every component and add the target). Thus universal-blocker assignments used in the eta<=1 proof remain valid, including for any separator marks themselves. For any chosen c0 in C, its private neighbors have pairwise disjoint conflict masks in each component, by the girth-eight tree lemma. The earlier uncapped absorption handles singletons, C5 and each of the slack-one H components, separately and simultaneously.

**Two slack-one components are impossible**, unconditionally in all degrees. Assign every private mark of c0 to a blocking component, absorb within theta(H_j), and cover other marks using the c-1 remaining centers. Since u=0, the resulting cost is
    c-1+sum_j theta(H_j) = c-1+|Y|-mu(K) = 2a-1,
contradiction.

For separator cases, there exists a matching from the u vertices of U to distinct components of K-U, each matched component containing a neighbor of its assigned separator. Indeed any maximum matching of K leaves d=m-u unmatched vertices; an odd component with no matching edge to U leaves at least one unmatched. Therefore every U vertex must be matched to a distinct component, or more than d marks would be unmatched. Each assigned separator can be absorbed into the component's usual clique cover by pairing it with one conflicting mark and using a perfect matching of the remaining factor-critical component.

If u=2,T=0 and the separators can be assigned to distinct pentagons, the case is impossible for c>=7. For each such pentagon, at most three universal targets are its marked subdivision middles next to a direct edge, by the exact earlier universal pentagon classification. At most six centers in C can have private targets universal for either assigned pentagon. Choose c0 outside those six. Absorb the separators into the respective pentagons' three-center covers; every private mark of c0 has a blocking component other than these assigned pentagons. Absorb there by the earlier lemmas. Since u=2 and m=c, the total cost is c-1+sum theta(H_j)=2a-1. In particular at a=13, i>=0 gives c>=7, so any remaining two-separator incidence graph has no matching of both separators into distinct pentagons.

If u=1,T=1 and the separator touches a pentagon, the identical one-pentagon argument excludes it for c>=4, since the slack-one exceptional component is absorbable by the uncapped certificate. At a=13 the component counts imply c>=7, so this applies.

These are new exclusions at surplus two and use no enumeration of original hosts. The remaining cases are loss-one, two separators without distinct pentagon assignment, a single separator adjacent only to isolates and/or the exceptional component, and one slack-two H of order 9,13 or17. The order-17 and order-13 subcases are excluded by Sections 4 and 5, respectively. Section 6 excludes order 9 for a>=13,D<=11; hence no slack-two component remains in that range.

## 4. Tight order-17 component: exact uncapped absorption

Use the contact/mask abstraction of the earlier [uncapped absorption](surplus-uncapped-two-isolate-charge-agent52.md), now with theta(H)=9=2*6-3. [Exact standalone standard-library certificate](surplus_eta2_tight_absorption_agent51.py), blob b80afe904692f1d3d0c171fc30a6363456ed2381, executed locally with that exact Git blob hash.

The tight characterization supplies all H by four path-diamond replacements starting at C5. Generate every directed path with two internal degree-two vertices and apply the replacement. Canonicalization uses degree partition, equitable neighbor-count refinement, and individualization of every vertex in a nonsingleton cell, taking the minimum full edge encoding. Isomorphic inputs give the same canonical code by induction over the invariant refinement and all individualization branches; equal codes are an explicit relabeling. At each of orders 8,11,14,17 exactly one type occurs. The order-17 graph has independence six, 169 maximum independent sets, and is factor-critical (all single-vertex deletions admit a perfect matching, checked recursively).

Realize every matching of direct H edges by length-one paths, all other edges by distinct length-two middles. Retain only girth-eight realizations using shortest alternate-path tests on every edge. For each possible outside private neighbor z enumerate all distinct first contacts to the realization W: length one to any W vertex or length two through an outside middle to an H mark. Distinct paths have disjoint interiors, else a common intermediary of two H marks is already a realization midpoint. Every pair of contacts (v,l),(w,t) satisfies d_W(v,w)+l+t>=8. Also enumerate marked W middles z, with extra length-one contacts to other middles at distance>=7 or length-two contacts to H marks at distance>=6. All actual private-target patterns occur, with no degree cap, and extra consistency is not assumed. Record conflict masks S, available edge-cover choices E, adjacency masks A, and retain universal S hitting all 169 maximum independent sets. A surplus center itself has no adjacency to H, so it would have to be an outside pattern with A empty.

The exact enumeration finds **no universal outside pattern with A empty**. Thus c0 itself, if private, never requires assignment to this H. For distinct private neighbors of c0 their S masks are disjoint by the girth-eight tree lemma. Enumerate every disjoint group, assigning each pattern one singleton in S or one edge in E, with disjoint covered H vertex sets. For uncovered H vertices compute exact minimum clique cover by covering the first uncovered vertex alone or paired with an adjacent uncovered vertex. Every group fits within nine centers.

Local exact run:
    tight 8 1
    tight 11 1
    tight 14 1
    tight 17 1
    maximum independent sets 169
    TOTAL Counter({'groups': 383038, 'pats': 63920, 'masks': 200, 'self': 0, 'bad': 0}) max group 3

Run:
    python3 surplus_eta2_tight_absorption_agent51.py

Thus the order-17 exceptional component is absorbable at arbitrary degrees. Apply the same assignment of private marks to their blocking components as Section 3: c-1 other surplus centers and the ordinary component clique-cover budgets give 2a-1. This eliminates the tight order-17 alternative at eta=2. The smaller order-9 and order-13 slack-two graphs do not follow from the tight-family theorem. The following joint-geometry certificate handles order 13 and isolates the actual remaining local obstructions at order 9.

## 5. Joint-star geometry: order-13 exclusion

**Theorem.** For every connected factor-critical triangle-free planar H on 13 vertices with independence number five, in the same minimum-residual setting, any universal private marks of a single surplus center can be absorbed in a seven-center cover of H. No degree bound is needed. Consequently the eta=2 single slack-two component case cannot have order 13.

The separate-contact mask relaxation of Section 4 is insufficient here. Keep each contact realization, rather than only its three masks. To test a failing tuple, reconstruct the entire surplus star and its necessary contacts to W simultaneously. The crucial point is that these are subgraphs of the original host, not arbitrary independently realizable masks.

### Finite graph generation

[Graph generator](surplus_eta2_neartight_graphs_agent51.py) uses NetworkX 3.6.1 and exact graph isomorphism and planarity tests. Every nontrivial connected factor-critical graph is nonbipartite. Start with a shortest odd cycle, necessarily induced, of length at least five and at most 2A+1 for independence A. Order the remaining vertices so that each prefix is connected. At each step add a vertex with a nonempty independent neighborhood of size at most A. Both planarity and alpha<=A are hereditary, and every vertex has degree<=A (its neighbors are independent). If current alpha=A, the new neighborhood must meet every maximum independent set. Thus the generation removes only impossible prefixes. At each order deduplicate by exact isomorphism, using the Weisfeiler--Lehman hash only as an invariant bucket key. Finally check alpha=A and factor-criticality by the exact recursive perfect-matching test on each single-vertex deletion.

For (n,A)=(13,5), intermediate connected prefix counts at orders 5,...,13 are 1,2,14,72,449,2396,8283,5909,359; the final factor-critical independence-five family has **333** types. For (9,4), the family has 87 types. The local generator used the identical recurrence and NetworkX 3.6.1.

### Exact joint geometry filter

[Executable C++17 certificate](surplus_eta2_joint_absorption_agent51.cpp), Git blob 9eb45d17f9ff0c1638d6209a31886ea100407043 (the exact locally executed H9 extension of the original order-13 checker, blob 5efa07926a5c9c925257c00e6064588fd4cedefb). The base enumeration uses the same direct matching, realization W, contact path and universal-mask definitions as Section 4. Every outside pattern records all first contacts, not merely a sufficient subset. A marked W midpoint may have extra length-one contacts to other W middles or length-two contacts to H marks, as before. No degree cap is used.

For each set of private neighbors z_i of c0 assigned to H, their conflict masks S_i are disjoint by the original short-tree lemma. Cover them by distinct singleton or edge choices in their masks, then cover the remaining marks optimally by matching. In a cover of the odd-order factor-critical H with theta=(n+1)/2 centers, at most one center may cover only one H mark. This justifies pruning partial assignments covering fewer than 2j-1 H marks after j assigned private neighbors. If the private center itself is assigned to H, its conflict mask either avoids all S_i, or overlaps them only on marks adjacent to the corresponding z_i (the short-tree lemma). In the second case try merging c0 with one such z_i using z_i as covering center, assigning its actual adjacent H marks. This is the earlier uncapped absorption test. These are sufficient cover constructions; a failed test alone is not a counterexample.

For every failed tuple, now take all possible stored contact realizations, one per z_i, and add a single new c0 outside W. A z_i inside W is its actual midpoint (distinct for distinct private targets); otherwise use a fresh vertex. Join c0 to each z_i and attach its contact paths. Every length-two first contact ends at an H mark and has an interior outside W. Its interior cannot be c0, since c0 has no H neighbor. It cannot be another z_j, since the z_i are neighbors of the same center and triangles are forbidden. Interiors for different private-neighbor paths cannot coincide, as that would create a four-cycle through c0; for contacts from the same z_i, a common intermediary of two H marks is already a W midpoint. Therefore fresh distinct intermediaries in this construction lose no actual realization. Add required direct edges or two-edge paths, rejecting any newly created cycle of length below eight by shortest-path checks.

If c0 itself is assigned to H, try every stored outside self-pattern with zero H adjacency. Its length-one contacts to W mids may reuse a c0-z_i edge when z_i is such a midpoint. Its length-two contacts to H through an outside vertex reuse a path through an already inserted external z_i if that z_i is adjacent to the contact mark (girth forbids two different length-two paths). Otherwise the interior must be fresh: it cannot coincide with the interior of a private neighbor's contact path, since its additional edge to c0 would create a triangle. Thus this second stage also preserves every actual realization. At each stage compute the exact S,E,A masks in the reconstructed graph and check equality with the stipulated tuple. Before adding self contacts, private-neighbor masks are already complete: a new edge at c0 cannot introduce a distance-two conflict to H because c0 has no H adjacency. Additional edges not incident to the chosen contact paths are irrelevant to these masks. Finally test planarity by Boost's Boyer--Myrvold test. Every actual failed tuple must have a surviving joint realization, as its necessary paths form such a planar girth-eight subgraph. Conversely a surviving tuple is only a local obstruction, not an asserted full residual.

### Exact results

All 333 order-13 types:
| quantity | count |
|---|---:|
| Valid direct-edge realizations W | 52,325 |
| Universal private-neighbor patterns | 5,770,124 |
| Outside self patterns | 1,716,636 |
| Disjoint private-neighbor groups | 24,728,512 |
| Failed independent-mask tests | 8,465 |
| Failures with a joint planar girth-eight realization | **0** |

For order 9: 87 types, 1,816 realizations, 110,379 private-neighbor patterns, 53,047 self patterns, 1,185,645 groups, 467,876 relaxed failures and **1,054 surviving joint failures** across nine graph types. These last failures are local only; they need a global argument and do not disprove the source problem.

Replay from this directory with Python NetworkX 3.6.1, a C++17 compiler and Boost Graph headers:
    python3 surplus_eta2_neartight_graphs_agent51.py 13 > graphs13.txt
    g++ -O3 -std=c++17 surplus_eta2_joint_absorption_agent51.cpp -o /tmp/eta2joint
    /tmp/eta2joint 13 < graphs13.txt
The C++ command accepts optional start/end graph indices for disjoint shards. Exact integers throughout; no host-order bound, random sampling, or search timeout. The local run used three exhaustive disjoint shards of 111 graph types each, with totals as above.

For eta=2 with a single order-13 slack-two H and Delta=u=0, apply this absorption to the private targets assigned to H and the earlier singleton/pentagon covers to the rest. The c-1 other surplus centers cover all other Z marks; total cost is 2a-1, impossible. Together with Section 4, only H9 remains in the single slack-two case without further degree/packing assumptions. Section 6 eliminates H9 at the packing-thirteen frontier.

## 6. Global Euler obstruction eliminates H9 at the frontier

**Theorem.** Suppose a>=13, D<=11 and eta=2. The single slack-two factor-critical component case is impossible. In conjunction with Sections 3--5, this eliminates every surplus-two alternative with u=0, Delta=0. Only the loss-one and separator cases remain.

### Finite local profiles, without a host degree restriction

The H9 joint checker of Section 5 has been extended to enumerate **every** surviving contact realization, rather than stop at the first witness. Its new assertions are in [the same exact C++ source](surplus_eta2_joint_absorption_agent51.cpp), blob 9eb45d17f9ff0c1638d6209a31886ea100407043. Run with graph order 9. There are exactly 1,054 surviving joint realizations (in fact one per surviving failed tuple), of which 71 are zero-potential cases. The following properties are asserted for all of them.

Fix W, the subdivision realization of H, with m edges of H and d of them direct. Necessarily m>=10. A failed private-star gadget has center c0 and p assigned private neighbors, **all outside W**. Let l1 be the number of direct contacts from star vertices to W, and l2 the number of two-edge first contacts through outside vertices not in this star, ending at H marks. Contacts from c0 through its own selected private neighbor are already accounted for by the star and the neighbor's direct contact; do not count them again. Let l2a count those l2 contacts whose starting star vertex has a direct H neighbor. Relative to W, write phi=4(new vertices)-3(new edges). Exact computation verifies
    phi=4+p-3*l1-2*l2.
There are two types:
* Zero: phi=0. The private center itself is assigned to H, p=2, l1=2,l2=0, and the gadget is a four-edge path y1-z1-c0-z2-y2 between distinct H marks. Each endpoint has degree at least two in H and is incident to a direct H edge. For each fixed H and direct-edge mask, at most two unordered endpoint pairs can occur in zero gadgets. If two pairs can occur, d>=4.
* Negative: 2*phi+l2a<=-3.

These assertions are purely about the joint local configurations generated in Section 5, and use no enumeration of full residuals. The exact local run reports:
    TOTAL masks 1816 pats 110379 self 53047 groups 1185645
    bad 467876 joint 1054 realizations 1054 zero 71
The nine failing graph types have m in {10,11,12}. This is a finite profile theorem; the next argument is global and analytic.

### Gluing all obstructed stars: exact overlap correction

In the eta=2 H9 case, a=i+2t+4 and i+t+1=c-2, so i=2c-a-2>=0. Hence c>=8 for a>=13.

For every c0 in the maximum-surplus center set C, assign each private target to a universal component. If its assigned H9 group were absorbable, the isolate and pentagon absorption lemmas would cover all its other private targets, and removing c0 would save a center. Thus for **every** c0 its selected H9 group is a joint obstruction, and has one of the certified profiles. Choose an actual witness of that obstruction with its actual first-contact paths. Let F be the union of W and all these gadgets in G. The centers are distinct and their selected private neighbors are pairwise disjoint; no selected private target of one center can equal another center (it would be covered by itself). All these star vertices are outside W by the certificate.

We need an overlap estimate, not the unjustified assertion that all contact intermediaries of different stars are distinct. Begin with W and all disjoint star vertices and edges, contributing 4+p_c per star to 4|V|-3|E|. Every direct contact to W is distinct and costs three. Consider the length-two contacts.
* If their common intermediary x is outside all chosen stars, it has at most one H neighbor: otherwise the unique two-edge conflict realization between those two H marks puts x in W (a direct H edge instead would make a triangle). If k contact paths use x, they add one vertex and k+1 distinct edges, costing 3k-1>=2k.
* If x belongs to another selected star, its edge to the H mark is already one of the direct contacts counted above. It cannot be a surplus center, which has no H adjacency. Each new edge between two star vertices serves at most two directed length-two contacts, one in each direction. If it serves just one, the cost is three, at least two. If it serves two, both endpoints have direct H adjacency, so both contacts count toward l2a. Its cost three is one less than the nominal four. There are at most sum l2a/2 such mutual edges.

All internal contacts via a star's own neighbor were excluded from l2 by definition. Thus, writing phi_c for each profile,
    4|V(F)|-3|E(F)| <= 4|V(W)|-3|E(W)| + sum_c (phi_c+l2a_c/2).
This is an exact valid upper bound even when actual different-star paths share vertices and edges. The subgraph F is connected, planar and of girth at least eight; W contains a cycle. Removing leaves down to the nonempty 2-core and applying Euler proves 4|V(F)|-3|E(F)|>=8 (readding each leaf increases the expression by one). Since W has 9+m-d vertices and 2m-d edges,
    4|V(W)|-3|E(W)|=36-2m-d<=16-d.
If z is the number of zero stars, the negative profiles therefore require
    (3/2)(c-z)<=8-d.                                      (2)

### Zero-path multiplicity and the high-corner budget

For any given zero endpoint pair {y1,y2}, there cannot be three distinct surplus centers whose zero paths have those same endpoints. If there were, at each endpoint y there would be at least three new distinct original target neighbors (their private z's), as well as its at least two directions within W. One of those W directions is a direct target edge by the certified zero profile. Thus deg_G(y)>=5 and y has at least four O directions in the suppressed graph. Use the nonnegative weight Wgt(v)=b_v+6(deg(v)-4) on high targets, 4(deg(v)-3) on retained exterior vertices, and zero otherwise, from [the two-isolate charge theorem](surplus-uncapped-two-isolate-charge-agent52.md). Its total is at most 4D-24<=20. An O direction belongs to bad non-square corners, so b_y>=min(deg(y),number of O directions+1)>=5. Hence each endpoint has Wgt(y)>=11, both together at least 22, a contradiction.

Each allowed zero endpoint pair therefore supports at most two zero stars. If no pair is used, z=0 and the left side of (2) is at least 12, exceeding eight. If only one pair is used, z<=2 and the left side is at least nine, still exceeding eight. If two pairs are used, z<=4 and the left side is at least six; but the certificate forces d>=4, so the right side is at most four. All cases contradict (2).

This completes the H9 exclusion for a>=13,D<=11. The former 1,054 local failures are genuine obstructions to the one-center local relaxation but cannot occur at every surplus center of a minimum residual in this degree range. No original-solution count increment; the loss-one and separator alternatives at eta=2 remain. The profile assertions and overlap correction are the key independent review obligations.

## 7. Elimination of the one-separator, one-slack-one component case

Assume a>=13, D<=11, eta=2, u=T=1, Delta=0. Write the barrier as {w} and K-w as i isolated vertices, t pentagons and one odd factor-critical slack-one graph H of order 7 or 11, with alpha A=3 or 4. Thus i+t=c-2 and i+2t+A=a, giving i=2c-a+A-4 and c>=7. If w touches a pentagon the separator absorption theorem applies (c>=4). Hence assume it does not. Write r for the number of isolated vertices adjacent to w.

If r>=2, then c>=8. For each of these r isolated vertices y, every surplus center c0 must fail the isolate-plus-separator absorption via y: otherwise cover w and y with their common center and absorb all other assigned private marks through their universal components (the slack-one H is universally absorbable by Agent52's uncapped certificate). As in the two-isolate charge theorem, each such y costs at least 11 units of Wgt in its closed original neighborhood. These neighborhoods are disjoint, since the isolated marks form a packing. The sum >=22 contradicts Wgt<=4D-24<=20.

If r=0, w must meet every maximum independent set of H (otherwise adjoin w to a maximum packing of K-w). Thus H+w is connected triangle-free planar with alpha A. For H11 this would have order 12 and alpha 4, violating the strict triangle-free planar independence bound. For H7 an exact small check generates all five factor-critical order-7 triangle-free planar graphs of alpha 3 and tests all nonempty independent neighborhoods of w that meet every maximum independent set, retaining planar extensions. There are zero such extensions.

If r=1, denote the adjacent isolated mark by y. If w has no H-neighbor, K has separate components K2 and H; their universal absorption lemmas, together with the isolate and pentagon lemmas, save a surplus center. Otherwise the entire exceptional component is F=H+w+y, with y a leaf, order 9 or 13 and alpha A+1. Its clique cover number is theta=(|F|+1)/2: match wy and a near-perfect matching of H, and use one singleton. All other components of K are isolates and pentagons. As alpha(K)=a, every outside target is universal for some component. Assign every private mark of a chosen surplus center to one such component. If its F-group is absorbable, the other component lemmas save that center. Therefore every surplus center must give an actual failed F-group.

The same joint checker of Sections 5–6 handles F, with only the factor-criticality assertion disabled (its absorption tests require theta, not factor-criticality). The extended exact generator, blob 78a86d0d7c2764abb4b754cadb953db0de74ba3c, generates H and adds w with a nonempty independent neighborhood and the leaf y; it tests planarity and deduplicates isomorphic extensions. The order-9 family has 46 types and the order-13 family 11. The extended C++ checker, exact locally executed blob 4fc9dd61335673b969a29aac7b046c6e2ade856d, gives:

| F order | Types | Masks | Patterns | Self patterns | Groups | Relaxed failures | Joint failures |
|---|---:|---:|---:|---:|---:|---:|---:|
| 9 | 46 | 1,058 | 80,863 | 31,073 | 519,434 | 93,819 | 521 |
| 13 | 11 | 1,035 | 290,550 | 79,817 | 1,231,589 | 0 | 0 |

For F9, all 521 surviving realizations have all star vertices outside W. The verified potential inequalities are: if m=9, corrected phi=phi+l2a/2 <=-3/2; if m>=10, d>=1 and corrected phi<=-1. The proof of the global overlap correction from Section 6 applies unchanged. Since i>=1, A=3 implies c>=8. The base potential W is 36-2m-d. In the first case eight stars cost at least 12, more than the Euler allowance 28-2m-d<=10. In the second case eight stars cost at least 8, more than the allowance <=7. Thus neither F9 nor F13 can obstruct every surplus center.

Replay from this directory (same C++17/Boost and Python/NetworkX requirements):

    python3 surplus_eta2_neartight_graphs_agent51.py 7 separator 0 > noiso.txt
    python3 surplus_eta2_neartight_graphs_agent51.py 7 separator 1 > sep9.txt
    python3 surplus_eta2_neartight_graphs_agent51.py 11 separator 1 > sep13.txt
    g++ -O3 -std=c++17 surplus_eta2_joint_absorption_agent51.cpp -o /tmp/eta2joint
    /tmp/eta2joint 9 0 100000 separator < sep9.txt
    /tmp/eta2joint 13 0 100000 separator < sep13.txt

The no-isolate output is empty. The locally executed generation of H11 used its unique tight path-diamond type; the committed generator equivalently generates the complete family by the induced-prefix algorithm, and asserts the exact type counts. No randomness or finite host-order bound is used.

**Conclusion:** for a>=13, D<=11, eta=2, only (i) loss-one, u=0,Delta=1 and (ii) two separators, u=2,T=Delta=0, remain. All positive-slack exceptional component cases have been eliminated. The full problem remains open.

## 8. Loss-one: exclusion of a physically coherent free-target family

Consider the loss-one case u=T=0, Delta=1, eta=2. Then K=iK1+tC5, where i=2c-a-3, t=a-c+1, alpha(K)=a-1, and c+theta(K)=2a. A target outside Y is called free if it has no isolate blocker and is not universal for any pentagon. Such a target can be adjoined to some maximum packing of Y. Let R be the union of free private targets of the surplus centers.

**Theorem.** If a>=13,D<=10 and all members of R are pairwise at original distance at most two, the loss-one alternative is impossible. In particular this rules out t=0 at the packing-thirteen frontier. In fact the same argument works for a>=15,D<=11.

Every c0 in C has a free private target: otherwise assign all its private marks to their universal isolate/pentagon blockers and absorb them using the ordinary theta(K)-cover, saving one center. Under the physical clique hypothesis, the girth-seven short-tree clique lemma supplies a common center x covering all of R. For completeness, any pairwise-distance-two clique of size at least three has a distance-two pair, since triangles are forbidden; the unique middle of that pair is adjacent to or equal to every other member, by the tree formed from three shortest paths (at most six edges). As c>=8 and R has a private mark from every center, x is not in C. Also x is outside every N[y] for isolated y in Y, since a free mark covered by x would then conflict with y.

### The planar incidence minor

For each center c0 assign each nonfree private mark to an isolate blocker or a universal pentagon, prioritizing the latter when available. Among isolate assignments, prioritize an isolate whose closed original neighborhood contains the mark; these neighborhoods are disjoint. Thus a private neighbor lying in N[y'] and not assigned to a pentagon is always assigned to y', never another isolate. This choice is necessary for the branch-set construction below. All universal pentagon marks, including marks assigned from different centers, can be covered in their usual three-center slots. Free private marks can all be covered by x. For an assigned isolate y, the short-tree lemma shows that the marks assigned from one center c0 use one direction v in N(y): either one private neighbor z of c0, with a common covering center v of y,z (v=z if directly adjacent), or the private center itself with its unique middle, or both, when the neighbor is the common middle. Thus one center v covers y and those assigned marks. Fix these directions once and for all; in the direct-adjacency case choose v=z.

Build a planar incidence minor H with one vertex per surplus center, an apex x joined to every surplus center, and one vertex per isolate y with incidences for these assignments. Use disjoint connected branch sets N[y] for the isolates (they are a packing), the center x with one selected free private witness of every c0 when that witness is not c0 itself, and the star at each c0 including private neighbors outside the preceding branch sets. Selected free witnesses are outside all N[y], and no private neighbor is another surplus center. If a witness is its private center itself, simply use the edge c0-x. The branch at x is disjoint from the other center branches, because x is not in C. Each assignment gives an edge between the corresponding branches, since a private neighbor not in N[y] has a middle in N[y]. The incidence carries its chosen direction v.

There is one subtlety in removing two rather than one surplus center: a mark originally covered by exactly those two centers becomes newly uncovered. Include this possibility in H as follows. For a shared mark q with exactly two covering centers c0,c1, ignore it if already covered by x or by a universal pentagon cover. If q is in N[y] for an isolate, attach both c0,c1 to y with direction q. Each such incidence is consistent with all prior directions of that same center at y: a path c0-q-y of length two and an assignment path of length at most three cannot have different terminal directions, by girth eight (their union is a tree); the same reasoning handles another such shared mark. If q is outside all N[y] and is not x-covered, add the degree-two witness vertex q adjacent to c0,c1, unless q is itself one of these centers, in which case retain their direct edge. Shared marks cannot be private-star branch vertices. Subdivide retained direct edges after taking the minor to put all degree-two witnesses on the noncenter side. All these operations preserve planarity. Multiple incidences may be reduced to single ones; at each isolate the direction of a given center is well-defined.

For any two distinct c0,c1, removing them and adding x saves one center unless either some isolate has incidences from both with different directions, or there is a shared-mark witness edge/pair. Indeed use the common direction for each occupied isolate slot and y itself for an unoccupied slot, plus the usual pentagon covers, and keep the other c-2 surplus centers. The resulting cover costs c-2+1+theta(K)=2a-1. Shared marks inside N[y] are covered by the direction q, and shared marks outside N[y] are either already covered or among the explicitly retained witnesses. Consequently every pair of center vertices has a common nonapex witness in H.

### Planarity forces one universal isolate

Here is the useful elementary incidence fact. Let a planar bipartite graph have an apex x adjacent to a center set C of size at least four, and suppose every pair of C has another common neighbor. If every nonapex neighbor has degree at most two into C, choose one degree-two witness for each pair; these paths and the apex edges give a subdivision of K_(c+1), impossible. So some witness y has at least three center neighbors S. The planar subgraph consisting of x,y and S is K_(2,|S|), whose faces are quadrilaterals x-s-y-s'-x for consecutive s,s' in the rotation. Any center outside S lies in one such face. It cannot share a nonapex witness with a center of S other than its two boundary centers, because the two-edge witness path cannot leave that face except at a boundary vertex. Since |S|>=3, this contradicts pair coverage. Thus S=C. Moreover, once y is universal, any other witness can meet at most two C vertices, consecutive in the cyclic order around x, because it lies in one face of K_(2,c).

In our H the witness y of degree at least three must be an isolate (all explicit shared-mark witnesses have degree two). Write the c center incidences around it in their cyclic order. Two nonconsecutive centers cannot have a second common nonapex witness, so their directions at y must differ; otherwise the two-center absorption would work. Therefore each direction class has size one or two, and a class of size two is consecutive. A paired class must be obstructed by a second witness. That witness cannot be a degree-two shared-mark witness: the two center paths to their common direction v, each of length at most two, concatenate to a path of length at most four through v. A direct edge between the centers or a two-edge path through a new shared mark outside N[y] would give a cycle of length at most six. Their private path interiors are disjoint, and the only possible common mark on the short path other than the two centers is v or a private mark (which cannot be shared); a shared v is already in N[y] and not an explicit degree-two witness. Thus the additional witness for each paired class is another isolate y', necessarily of degree two into C. Distinct paired classes require distinct such isolates. If q is the number of paired classes, we have q<=i-1 and
    deg_G(y)>=c-q>=a+4-c,  deg_G(y)>=ceil(c/2).
In particular i=0 is impossible.

### Corner-charge contradiction

Let d_y=deg_G(y). Every paired direction v has degree at least three: it has its neighbor y and a distinct neighbor from each of the two center paths (either that center or its private neighbor). Hence these q directions are O directions in the suppressed host. At high y the charge is at least
    Wgt(y) >= 6(d_y-4)+min(d_y,q+1) if q>0,
with the concentration term alone valid when q=0. The number of pairs satisfies q>=c-d_y. Since a>=13, the preceding degree inequalities give d_y>=6 (d_y<=5 would force c<=10 and c>=a-1>=12). If d_y>=7 then the concentration term is already >=18, exceeding 4D-24<=16 when D<=10. If d_y=6, then c>=a-2>=11, so q>=5 and Wgt(y)>=12+6=18, again a contradiction. For a>=15,D<=11, degree six is impossible (c<=12 and c>=a-2>=13); degree seven forces c>=a-3>=12, q>=5 and Wgt(y)>=18+6=24>20, while degree at least eight gives concentration >=24. This proves the theorem.

At packing thirteen, D<=10 by the previous surplus gate. Thus any surviving loss-one residual has two physically compatible (distance at least three) free private marks. They must be virtually incompatible through some pentagon: their union of conflicts in that pentagon meets every independent pair. In particular t>=1. The proof does not claim that virtual incompatibility is impossible; its reduction is independent of the exact graph certificates above.

## 9. Two separators: no-pentagon case excluded

**Theorem.** At a>=13,D<=11,eta=2,u=2,T=Delta=0, the base complement K-U cannot consist only of isolates. (Together with Section 8, both remaining eta=2 cases therefore require at least one pentagon at packing thirteen.)

Suppose Y'=Y minus {w1,w2} consists of i=a isolates; then c=a. Every target outside Y' has an isolate blocker, by maximality of the packing Y'. Choose distinct y1,y2 in Y' matched to w1,w2 respectively by the barrier matching lemma, and choose v_j in N_G(y_j) covering y_j and w_j (if they are adjacent, take v_j=w_j). We try to absorb both separators and all private marks of a single removed surplus center c0 into the i ordinary isolate slots, with y_j's slot fixed to v_j.

For each target z outside Y' write B(z) for the nonempty set of isolate blockers (distance <=2 from z). A private mark with a blocker outside {y1,y2} can be assigned there; all such assignments can be absorbed simultaneously, by the distinct-blocker short-tree lemma of the eta=0 proof, including a private center itself. A private mark whose blockers are contained in {y1,y2} is already absorbed if covered by one of the two fixed rows v1,v2. Thus it suffices to find c0 with no hard private mark, where hard means B(z) subset {y1,y2} and z not covered by v1 or v2. Then the cover costs c-1+i=2a-1.

### Singleton-blocker charge

For j=1,2 let R_j consist of all targets z outside Y' with B(z)={y_j}. Any two such targets have distance at most two: otherwise replace y_j in the packing Y' by those two, yielding a+1. Therefore {y_j} union R_j is a distance-two clique, and the short-tree clique lemma supplies a common center x_j in N[y_j]. (If R_j is empty use x_j=y_j.) Let p_j be the number of surplus centers having a hard private target in R_j. Each has a distinct such target covered by x_j. We claim
    p_j <= deg(x_j)-1,
    Wgt(x_j)>=4 max(0,p_j-2).
If x_j=y_j then all these p_j targets are distinct neighbors of y_j other than v_j (hard marks cannot equal v_j), proving the degree bound. If x_j is a neighbor of y_j, excluding y_j leaves deg(x_j) positions in N[x_j]. If x_j is exterior or in Y it is not itself a private target, leaving at most deg(x_j)-1. Otherwise x_j is a marked member of Z outside C (no C center is adjacent to a Y mark). As in the preceding separator charge proof, x_j has a neighbor c' in C, and if all deg(x_j) positions were private to distinct centers, c' would have to be private to itself and x_j also to c', a contradiction. This proves the claimed upper bound.
For p_j>=3, if x_j is exterior its weight 4(deg(x_j)-3) is at least 4(p_j-2). If x_j is marked and differs from y_j, at least p_j-1 of the hard marks are its target neighbors, in addition to its target neighbor y_j. If x_j=y_j it directly has p_j such target neighbors. In either case it has at least p_j original O directions, and degree at least p_j+1. Thus its bad-corner/concentration weight is at least p_j+1+6(p_j-3)=7p_j-17>=4(p_j-2). The bound is trivial for p_j<=2.

### Double-blocker count

Let r be the number of distinct surplus centers having a hard private target with B(z)={y1,y2}. Each contributes a distinct such mark z, on a simple y1-to-y2 path of length 3 or 4 through z. A length-three path, if present, is unique among paths of length <=4 by girth eight, and contains at most two such marks. Otherwise every such path has length four and z is its middle vertex. Distinct length-four paths are internally disjoint (otherwise their union contains a cycle shorter than eight). Their first and last directions differ from v1,v2, since a mark using either fixed direction at distance <=2 from its isolate would be covered by that fixed row. Consequently, if r>=3,
    r <= min(deg(y1)-1,deg(y2)-1).

The closed neighborhoods of y1,y2 are disjoint, and the total nonnegative weight Wgt is at most 4D-24<=20. If r<=3, then the singleton charges give p1+p2<=4+floor(20/4)=9, so p1+p2+r<=12<c. If r>=5, the two isolates both have degree >=6, consuming >=24 concentration units, impossible. Finally let r=4. Each y_j has degree >=5 and weight at least six. If x_j differs from y_j, the distinct weights at these two vertices sum to at least 4 max(0,p_j-2)+6. If x_j=y_j and p_j<=2, its weight is at least six; if p_j>=3, the O-direction and degree bounds give
    Wgt(y_j)>=6(max(5,p_j+1)-4)+min(max(5,p_j+1),p_j+1)
             >=4(p_j-2)+3.
Thus in every case N[y_j] costs at least 4 max(0,p_j-2)+3. Summing the disjoint neighborhoods yields p1+p2<=4+floor((20-6)/4)=7, hence p1+p2+r<=11<c.

All hard centers are included in these three counted sets, so some c0 has no hard private mark. Its absorption saves one center as above. This is purely analytic, and does not assume bounded maximum degree. Remaining two-separator cases have t>=1; they involve additional virtual incompatibilities through the pentagon components, not covered by this argument.

## 10. Two separators: all pentagon-touching cases excluded at D<=10

**Theorem.** For a>=13,D<=10,eta=2,u=2,T=Delta=0, neither separator can conflict with a mark of a pentagon component of K-U. The key new bound is one potentially obstructing surplus center per separator/pentagon pair, not three.

### Sharp pentagon-slot absorption

Let w in Y be a separator touching a pentagon F of K-U. A universal private mark for F is a subdivision middle z of its realization, next to a direct F edge, by the earlier exact universal classification. The private center itself cannot be such a mark (its neighborhood misses Y). There is at most one such private mark for any fixed c0: the conflict masks of two universal middles each have size at least three, and would intersect, contradicting the distinct-private-neighbor short-tree lemma.

Label the five marks cyclically 0,...,4, and suppose z is the middle of edge 01 and the adjacent direct edge is 12. To cover w and F with three centers, choose a conflict neighbor y of w in F, cover w and y with their common center, then use the unique perfect matching of F-y. If y=2 or 4, that matching contains edge 01 and z is its pair center. If y=0 or 3, it contains the direct edge 12, for which choose endpoint 1 as pair center; that also covers z. Thus all choices except y=1 work. The analogous statement holds for a direct edge 40 (only y=0 may fail); if both 12 and 40 are direct every choice works. It follows that if w has two or more conflict neighbors in F, every private universal mark can be absorbed in this slot. If w has exactly one neighbor y, at most one universal middle z can obstruct: it must be incident to y on the non-direct F edge while y's other F edge is direct. There is only one such middle. It is private to at most one surplus center.

Consequently, for any separator touching F, all but at most one c0 can absorb both w and all their F-universal private marks with the ordinary three F slots. Two separators assignable to distinct pentagons are therefore simultaneously absorbable (c>=3 suffices), along with all other private marks via the ordinary base-component absorption. This is stronger than the previous c>=7 argument.

### Local charge for c-1 obstructing centers

Each w has an isolate blocker in K-U: it cannot be universal for a pentagon, since that would require w to be a middle adjacent to two other Y marks, violating two-limitedness. Otherwise adding w to a maximal packing of the base components yields a+1. Also i=2c-a,t=a-c and the base packing has size a. The universal-neighborhood cover gives 2a<=3t+3i+D_I, or t<=i+D_I. If c<=7 and a>=13, the presence of an isolate forces a=13,c=7,i=1,t=6. Then the sole isolate y has excess >=5, degree >=8 and concentration weight >=24, inconsistent even with D<=11. Hence c>=8.

Suppose w1 touches a pentagon F. For every isolate y adjacent to w2 in K, choose x in N_G(y) covering y and w2. Every c0 except possibly the single bad center for w1/F must have some private target in a direction v!=x at y. Otherwise absorb w1 through F, w2 through x, assign all F-universal private marks to the F cover, and absorb other private targets through their ordinary universal components. This saves one center. Thus, with p_v the number of centers having a private mark in N[v],
    sum_{v in N(y) minus {x}} p_v >= c-1.
The earlier local charge estimates Wgt(v)>=4(p_v-2)_+ and p_v<=deg(v)-1 remain valid even if v is the other separator: then v itself is in Y and not private, and y is also in Y. No C center is adjacent to y. The original target-neighbor O-direction argument applies unchanged.

For c>=9 this gives the previous local lemma Wgt(N[y])>=11. For c=8 the sum is >=7, and we have the slightly sharper equality characterization Wgt(N[y])>=8, with equality only if y is quartic and all three non-x directions have p_v>=2 (values 3,2,2), hence all are O. Indeed a cubic y has neighbor charge >=12; a quartic y with any p_v<=1 has neighbor charge >=8 and at least one O direction, giving strictly more than eight. Otherwise its three O directions force b_y>=4 and neighbor charge >=4. For degree five concentration contributes six; at least two directions with p_v>=2 yield b_y>=3, while just one such direction needs p_v>=4 and neighbor charge >=8. Degree >=6 has concentration >=12.

If w2 has at least two distinct isolate blockers, their closed neighborhoods are disjoint. For c>=9 they cost >=22, contradiction. For c=8 they cost >=16, so D<=10 forces D=10, Wgt_total=16, and equality in both local estimates and the global weight bound. Equality globally implies B_bad=2q, no square charge or long-face penalty, and all charged bad faces are two-high pentagons. But each of the two quartic isolates then has three O directions and hence an OO corner. The two-high pentagon forbidden-pair table excludes OO corners. This also is impossible. Thus whenever a separator touches a pentagon, the other has at most one isolate neighbor.

### Finish the pentagon-touching cases

If w1 touches F and w2 touches no pentagon, w2 has exactly one isolate neighbor y. Take c0 outside the at most one bad center for w1/F. Assign its F-universal private marks to F; assign all private marks having any ordinary universal blocker other than y to such a blocker (including those already covered in F). Any remaining private mark z has sole base universal blocker y, and must also conflict with w2: replacing y by w2 in the base packing preserves maximum size a, and if z avoids w2 and has no other universal component we can choose every pentagon pair avoiding z and add it, contradiction. Such z are universal for the two-mark K2 on y,w2. The exact K2 private absorption from the eta=1 proof covers y,w2 and these private marks in one slot. Combined with the F+w1 absorption and all other slots this saves one center. This argument does not require w2 to be a separate component of the full K.

If both separators touch pentagons, the distinct-pentagon case is already excluded. Therefore both touch exactly the same single pentagon F. By the local charge above, applied in both directions, each has exactly one isolate neighbor. If these are distinct y1,y2, each has the local charge >=11 for c>=9 or >=8 for c=8, and the same disjoint-neighborhood/equality contradiction applies (the bad c0 may differ for the two charges; this does not change their lower bounds).

The only leftover is a common sole isolate y and common sole pentagon F. The entire component H=F+w1+w2+y has order eight, alpha three, and a perfect matching (match one w to y, the other to F, and match the remaining four F marks). It is triangle-free planar, and w1,w2 are nonadjacent since they share y. All other components of K are ordinary isolates and pentagons. Exact enumeration of the nonempty independent neighborhoods of w1,w2 in C5, adding edges w1-y,w2-y, retaining planarity, alpha=3 and a perfect matching, gives exactly one isomorphism type (also the unique order-eight tight path-diamond graph). Its uncapped universal absorption is checked by the existing joint checker in even-order separator mode, which requires all pair slots and theta=4, not factor-criticality. Across 25 admissible direct masks, 152 universal patterns, 16 self patterns and 204 groups, there are **zero even relaxed failures**. Thus every private group assigned to H is absorbable in four centers. Since alpha(K)=a, assign private marks to full K components; ordinary components and H absorb them all, saving one surplus center. Replay the exact graph enumeration below and run the already committed C++ checker:

    python3 surplus_eta2_two_separator_pentagon_agent51.py > sep2pent8.txt
    /tmp/eta2joint 8 0 100000 separator < sep2pent8.txt

This completes the proof. At packing thirteen, D<=10. In the two-separator alternative we now know t>=1 (Section 9) but both separators touch only isolates, so the exceptional full component(s) are formed by two separator vertices and their isolate neighbors (possibly with an edge between the separators). The ordinary pentagons are completely separate from them. The case is not yet closed.

## 11. Isolate-only separator components: ribbon and four-mark exclusions

Continue with a>=13,D<=10,eta=2,u=2,T=Delta=0. Section 10 leaves two separators whose only base neighbors are isolates; the ordinary pentagons of K-U are separate full K components. Both separators have a neighbor, and the barrier matching matches them to distinct isolates. Let F be any full connected component containing both separators, with r isolate leaves (each adjacent to one or both separators). Its independence number and clique cover number are both r: the base isolates give alpha>=r, alpha(K)=a gives equality, and a matching of the two separators to distinct leaves gives theta<=r (the opposite bound follows from alpha). All targets outside Y are universal for some full K component, so if every private group assigned to F can be absorbed in r centers, removing one surplus center contradicts gamma_X>=2a. The same argument applies to two separate star components.

### A planar ribbon excludes three or more shared isolates

**Theorem.** No such connected F can have s>=3 common isolate neighbors of w1,w2. This theorem uses only the weight bound Wgt_total<=20, so it remains valid at D<=11 whenever c>=8 and both separators have only isolate neighbors.

The shared leaves and separators realize K_(2,s). Every edge of this graph is in a four-cycle. Its conflict realization therefore has no direct edge: a direct edge would make the four-cycle have original length at most seven. Its subdivision realization W consists of s internally vertex-disjoint length-four paths between w1,w2, one through each shared leaf. Thus every face of the embedded W has boundary two consecutive paths, of original length eight. Any surplus center c0 lies outside W, because its closed neighborhood misses Y, and hence lies in one of these faces. Every private neighbor outside W lies in the same face; one on W lies on its boundary.

A private mark of c0 can conflict with shared leaves only on the two boundary paths of that face. Indeed for an outside mark, the first contact of a path of length <=2 to a shared leaf must lie on that boundary. A one-edge contact to a boundary vertex reaches only the adjacent shared leaf, if any; w1,w2 are at distance two, not one, from all shared leaves. A private mark on W is a subdivision middle; its W-distance to any other shared leaf is three, so an additional path of length <=2 to that leaf would violate girth eight. All W vertices have mutual distance at most four, so there are no extra edges between W vertices. This proves the claimed restriction, including potential contacts through a different face.

If s>=4, match the two separators to any two distinct shared leaves outside c0's face boundary. There are no private conflicts on those two leaves. Every private target assigned to F must conflict some isolate leaf, because the leaves give a maximum independent set of F. Assign each such mark to an available ordinary leaf slot; the two matched leaves cover the separators, and the distinct-blocker short-tree lemma absorbs all private targets in the other slots. All other full K components use their ordinary absorption lemmas. This saves one center, contradiction.

If s=3, exactly one shared leaf lies outside c0's face boundary. Match one separator to this leaf. For either boundary leaf y and either separator w, if all F-assigned private marks conflicting y can be covered in the row common to y,w, we can match w to y, match the other separator to the outside leaf, and absorb all remaining private marks as above. Thus every obstructing c0 must obstruct **both** reserved w1/w2 directions at **each** boundary leaf. The private marks conflicting a fixed isolate have a common direction, by the distinct-blocker short-tree lemma (at most one private neighbor, and if the center itself also conflicts, that neighbor is the common middle). Hence the common direction of these marks at y must differ from both reserved directions. This conclusion includes the case of the private center itself. In particular at least one hard private mark exists in a nonreserved row at each boundary leaf.

For shared leaf y let k_y count centers whose face boundary contains y. All such centers have a private mark in one of the deg(y)-2 nonreserved directions. Let p_v be the number of these centers with a private mark in N[v] for such a direction, e=sum(p_v-2)_+, and j=#{v:p_v>=2}. Then k_y<=sum p_v<=deg(y)-2+j+e. The previous row charge gives neighbor weight >=4e, and each p_v>=2 gives an O direction at y. We claim the useful **two-reserved-direction linear charge**
    Wgt(N[y]) >= 3 k_y - 9.
For cubic y, there is only one nonreserved direction and the neighbor weight >=4(k_y-2)_+ suffices. For degree d>=4 and j=0, k_y<=d-2 and concentration 6(d-4) suffices. For j>=1, j<=d-2 and b_y>=j+1, so Wgt(N[y])>=6(d-4)+j+1+4e. Subtracting 3(d-2+j+e)-9 leaves 3d-8-2j+e>=d-4+e>=0. This proves the claim without a maximum-degree cap.

Each c0 has exactly two boundary shared leaves, hence sum k_y=2c. Their closed neighborhoods are pairwise disjoint (the leaves are a packing). Summing the linear charge gives Wgt_total>=6c-27>=21, contradicting 4D-24<=20. Thus s=3 is impossible as well, even with arbitrary additional exclusive leaves in the faces of the ribbon.

### Connected four-mark components

If F has exactly two isolate leaves and both separators belong to it, triangle-freeness and the size-two matching give only P4 or C4 (possibly relabelled). The C4 local universal absorption is a tiny exact case of the existing checker: all four edges are subdivided, there is one admissible mask, 8 universal patterns, 4 self patterns and 17 groups, with zero relaxed failures (use the even-order mode and n=4 with alpha=2). It also follows by pairing the two opposite classes and assigning each universal mark to a matching edge; the certificate handles the private-center overlap.

For P4 write its vertices consecutively a,b,d,e. The maximum independent sets are {a,d},{a,e},{b,e}. A universal target either conflicts both endpoints a,e, or conflicts both ends of one of the two matching edges ab,de. In the latter case assign it to that K2 and use its one-slot private absorption. Thus if every private target assigned to F avoids the first possibility, both matching slots absorb all of them. Since this would save a center, **every** c0 must have a distinct private target conflicting both endpoints a,e. These endpoints are at original distance at least three, and each such mark supplies a simple path of length three or four between them. A length-three path would be the only path of length at most four, with at most two such marks. Otherwise distinct marks yield distinct internally disjoint length-four paths, by girth eight. As c>=8, both endpoints must have degree at least eight, contributing concentration >=24 each, impossible. This is an analytic exclusion of P4, rather than a local-certificate assumption (local absorption alone actually has failures for P4).

Finally if the two separator components are separate stars and either is K2, that component is always absorbable. If the other has one leaf it too is K2. If the other has >=2 leaves, every c0 must fail it; at each of its leaves all c surplus centers then have a private mark in a nonreserved direction (otherwise match the star center to that leaf, absorb all other assigned private marks through ordinary leaves, and save a center). The previous local charge gives >=11 at each of two disjoint leaf neighborhoods, impossible at D<=11. Thus disconnected cases require both stars to have at least two leaves.

At packing thirteen the remaining two-separator configurations now consist of either two disjoint stars with >=2 leaves each, or one connected two-separator component with >=3 leaves and at most two shared leaves. These reductions are exact and preserve arbitrary original host order. They do not yet exclude those configurations.

## 12. Disconnected separator stars: the planar incidence restriction

Continue the hypotheses of Section 11. Suppose the separators are in distinct full K components, each an isolated star with its r_j>=2 leaves in the base isolate set. For each c0 assign its private targets to full universal components; failure of the star's r_j-slot absorption means that every leaf y of that star has an assigned private target not covered by the reserved row x_y common to y and the separator w. Otherwise match w to that leaf, use its reserved row, and absorb the other private marks by assigning each to a leaf it conflicts with. A private target conflicting a leaf chosen for the reserved row could be assigned elsewhere, but for the necessary condition we may count even such a target as a hard witness. Call c0 bad for the star when all leaves have a hard witness, whether or not its group actually fails absorption. If neither star is bad for c0, the remaining components and both stars absorb all its private marks, a contradiction. Thus the bad-center counts k1,k2 satisfy k1+k2>=c.

**Planar incidence lemma.** For a star with r>=3, at most one surplus center is bad. Indeed, each pair of leaves y,y' has a path of length three or four in G through w. This path is simple by two-limitedness and girth, and the leaves have mutual distance >=3. A hard private target z for y cannot lie in N[y'] for y'!=y. Otherwise the path y-to-z-to-y' has length <=3 and is simple (a shorter walk is impossible by distance), so girth >=8 forces it to coincide with the path via w. Its first direction is the reserved row x_y, which would cover z, a contradiction. The same argument applies when z is a private center itself. For any reserved midpoint x_y outside Y, no bad center can have x_y as a private mark: x_y conflicts with y, and the distinct-private-neighbor short-tree lemma forces every other private mark of the same center conflicting y to lie in the same row (including the case of the private center itself). It would then not be bad for y. If the edge y-w is direct, x_y=w is itself in Y and never private.

Form disjoint connected branch sets for all leaves y, consisting of y and its nonreserved neighbors (one can omit unused neighbors); for w, take w and all the reserved midpoints. The w branch is disjoint from leaf branches: no reserved midpoint for another leaf can be adjacent to y, as that would create a conflict between leaves; if w is adjacent to a leaf directly it is that leaf's omitted reserved direction. The surplus centers are outside these branches because they have no Y-neighbor and cannot be reserved midpoints. For each bad c0 take c0 and its chosen private-neighbor witnesses outside all these branches. These star branches are disjoint because private marks have unique covering centers. A hard witness for y is not in the w branch (its reserved midpoint cannot be private to a bad center), nor in any other leaf branch by the preceding path argument. If it is in y's branch, its edge to c0 gives the desired incidence. Otherwise its common row center in the nonreserved directions of y belongs to y's branch, giving the incidence. A private center itself uses the same direct edge to its row center. Thus contracting yields K_(r,k+1), the extra common neighbor being w. For r>=3 planarity forces k<=1.

If either star has at least three leaves, the other star must therefore have k>=c-1>=7 bad centers. At each of its at least two leaves the nonreserved row counts sum to at least k. The c-1 local charge calculation in Section 10 gives weight >=8 per leaf for k=7 and >=11 for k>=8. For D<=10 the two disjoint neighborhoods are impossible, including equality at k=7 by exactly the same saturated OO-corner contradiction. Consequently both stars have exactly two leaves. In addition their four distinct base isolate leaves force i>=4, hence c>=ceil((a+4)/2)>=9. Each star has at most six bad centers by the same weight calculation. The surviving disconnected case is two P3 components, with 9<=c<=12 and bad counts k1,k2<=6, k1+k2>=c. In particular at least one star has at least five bad centers. These restrictions are independent of any host-size cutoff; the case of two P3's remains open.

## 13. Stronger OO charge: only P5 or two two-leaf stars remain

**Theorem.** At a=13,D<=10,eta=2,u=2,T=Delta=0, let the two separators have base-neighbor counts d1,d2 and s common isolate neighbors. The previous reductions imply either (d1,d2,s)=(2,2,0), with 9<=c<=10, or (2,2,1), with 8<=c<=9. In the first case the exceptional component(s) are two P3 stars, possibly connected by a conflict edge between their separators. In the second the exceptional component is P5. No larger separator shape survives. This proof includes all-high pentagon residuals; it does not depend on the ordinary-face restriction.

### Hall obstructions and planarity

Sections 9--11 give t>=1, c>=8, neither separator touching a pentagon, at most two common isolates, and no connected component with just two leaves. We show first that each separator has at least two base leaves. If w1 has only y as base neighbor, any target assigned to its full K component that conflicts with no other base leaf must conflict with both y and w1: replacing y by w1 preserves a maximum base packing, and otherwise the assigned target would not be universal. Assign such marks to the K2 row pair y,w1 and use the uncapped K2 absorption. All remaining marks assigned to this component conflict some other leaf. If w2 is connected to w1's component, there are at least two such leaves (the two-leaf connected case is already excluded), each adjacent to w2. Otherwise use Section 11's separate-star argument. If any of these leaves has all its conflicting remaining assigned private marks covered by its reserved w2 row, match w2 there and absorb all others. Hence every surplus center is hard at each of at least two leaves, costing >=22 in disjoint neighborhoods by the earlier charge lemma. This is impossible.

For each c0 choose any assignment of all its private marks to their universal full K components. A leaf y is available to w_j when its reserved row covers every assigned private mark conflicting with y (empty is allowed). If the two separators can be matched to distinct available leaves, ordinary isolate slots absorb all other assigned marks, and the pentagons absorb their assigned marks. Thus we could remove c0. Failure of the two-element Hall condition partitions C into type A (w1 has no available leaf), type B (w2 has none), and, if neither set is empty, type H_l where both available sets equal the singleton consisting of a common leaf y_l. Break ties between A and B arbitrarily. Denote the counts by k1,k2,h_l and h=sum h_l; then k1+k2+h=c. Each A center is hard in every w1 row, and B similarly. Each H_l center is hard for every leaf other than y_l, and at any other common leaf is hard for both reserved directions. Indeed the private marks at a given leaf use a single direction by the short-tree lemma, including a private center itself.

Apply the planar incidence lemma of Section 12 to *any subset of three or more leaves of a single separator* at which the same centers are hard. The proof uses only those leaves and their reserved rows, so at most one such center exists. In particular k_j<=1 if d_j>=3. In addition k_j<=6 always, since k_j>=7 at two leaves violates the weight bound by the saturated equality argument of Section 10. For s=0 this forces d1=d2=2: if one has at least three, its k_j<=1 and the other k>=c-1>=7. For s=1, if d_j>=4, then k_j+h<=1 using its at least three exclusive leaves, again impossible. For s=2, if d_j>=5, likewise k_j+h<=1; if d_j=4, then k_j+h_l<=1 for each common leaf y_l (use the two exclusive leaves and the other common leaf). So k_j+h<=2, and r=d1+d2-s>=4 implies i>=4,c>=9, giving the other k>=7. Therefore d_j<=3 for s>=1. If both d_j=3, then r>=4,c>=9 and h>=c-2>=7. There are at least two distinct exclusive leaves, each hard for all h centers. Again their charges exclude this. Finally d1=d2=s=2 gives the already excluded C4. Up to switching separators the only possibilities are (2,2,0),(2,2,1),(3,2,1),(3,2,2).

### Universal strengthened charge

In the original notation, let b_v count bad nonsquare high corners and o^2_v count those having two original O directions (OO corners). Define W'(v)=Wgt(v)+o^2_v for high targets, and W'=Wgt elsewhere. Then

    sum W'(v) <= 4D-24 <= 16.                       (13.1)

Proof: for a bad pentagon with c_f high corners, the short-face table excludes OO when c_f=2; if c_f>=3 its original length >=8 permits at most two O edges, hence at most one OO corner. Thus c_f+OO<=2(c_f-1), including c_f=5 (all-high pentagons). A longer face gives c_f+OO<=2c_f. Sum over bad faces and use the exact charge identity from Section 3 of the uncapped surplus theorem. Square and long-face charges are nonnegative. At a high of degree d, if j directions are O, the number of corners meeting these directions is 2j-OO, all bad. Consequently

    W'(v) >= 6(d-4)+2j                              (13.2)

for every high, including j=0. This gains the adjacent-O deficit that the former b>=j+1 bound discarded. In particular all degrees of isolate leaves are 3..6; degree >=7 already violates (13.1).

For a leaf y with one reserved direction and k hard centers, choose one hard mark per center and let p_v be the counts on the d-1 nonreserved directions. Then sum p_v=k, W'(v)>=4(p_v-2)_+, and every p_v>=2 implies O at y, as proved earlier. Thus the closed neighborhood weight is at least

    f(k)=min_{3<=d<=6, sum p_v=k} [4 sum(p_v-2)_+ + 1_{d>=4}(6(d-4)+2 # {p_v>=2})].

Its exact values k=0,...,12 are 0,0,0,0,0,4,6,10,14,18,22,26,30. This alone excludes seven hard centers at two leaves without an equality argument.

At a common leaf y, the two reserved directions x1,x2 are distinct (the separators are not adjacent in K, hence have no common covering row). An A center must avoid x1 and a B center avoid x2. A center of a Hall type whose available common leaf is elsewhere must avoid both. Count p1<=k2 and p2<=k1 on these two reserved rows, with all remaining hard centers allocated to the d-2 nonreserved rows. The direction is unique for each hard center by the short-tree lemma. We use the following sharper costs for reserved rows.

* A subdivided conflict edge y--x--w has distinct Y endpoints, both excluded from private targets in N[x]. Hence p<=deg(x)-2. If x is exterior or not itself private this follows directly by counting available positions. Otherwise if p=deg(x)-1 every position in N[x] minus the two Y endpoints would be occupied by private targets of different centers; x has a covering center c' in C, which must then occupy another position as a private target itself, while x is also private to c', contradiction. For exterior x the weight is >=4(p-1)_+. For marked x and p>=2, its degree >=p+2, and at least p-1 private target neighbors in addition to the two Y neighbors give >=p+1 O directions. Formula (13.2) yields weight >=8p-10>=4(p-1). Any p>=1 forces x to have degree >=3, hence O at y.
* A direct reserved edge has x=w in Y. Here p<=deg(w)-1 (both w and y are excluded) and all p private marks are actual target neighbors of w. For p>=3, (13.2) gives W'(w)>=2(p+1)+6(p-3)=8(p-2). For p<=2 use zero. This reserved direction is O even if p=0.

At most one of the two reserved directions is direct, as otherwise the separators conflict through y. When s=2 no such direct edge is possible (the K2,2 conflict cycle would realize a cycle of length at most seven). These costs are additive because the base leaf closed neighborhoods are disjoint. They may underestimate other high charges, which is safe.

### Exact finite count of the four remaining shapes

[Integer charge certificate](surplus_eta2_separator_charge_agent51.py), commit 5a7a69a269e6371ec0d1d8f5b7799bb04afc4385, enumerates the loads on one-reserved and two-reserved neighborhoods, omitting unused constraints only to weaken the bounds. For shared y_l let g(k1,k2,h-h_l) be the minimum cost of the two reserved and d-2 nonreserved row loads described above, allowing direct or nondirect only as justified. The total required weight is at least

    (d1-s) f(k1+h)+(d2-s) f(k2+h)+sum_{l=1}^s g(k1,k2,h-h_l).

Here for s=0 use h=0. Since a=13 and t>=1, c<=12; also i=2c-13>=r=d1+d2-s and c>=8. Enumerate k1+k2+h=c with k_j<=6 and k_j<=1 for d_j>=3, and partition h among the s common leaves. The exact results (counts of load-count profiles with lower weight <=16, not realized hosts) are:

| (d1,d2,s) | c | Surviving profiles |
|---|---:|---:|
| (2,2,0) | 9 | 4 |
| (2,2,0) | 10 | 3 |
| (2,2,0) | 11,12 | 0 |
| (2,2,1) | 8 | 23 |
| (2,2,1) | 9 | 3 |
| (2,2,1) | 10,11,12 | 0 |
| (3,2,1) | all allowed | 0 |
| (3,2,2) | all allowed | 0 |

This completes the asserted reduction. In particular, P5 requires at least weight ten, so at D=8 (budget eight) it is excluded; the only surviving two-separator profiles there are (2,2,0),c=9,k1,k2=4,5 or 5,4 (weight eight). The exact count is an elementary finite minimization over at most six original directions, not a census of hosts. The two remaining shapes and the loss-one virtual-incompatibility case remain open. No original-solution count increment.

## 14. Saturated independent-high obstruction

The strengthened OO charge also eliminates several equality profiles left by Section 13, including the entire D=8 two-separator alternative.

**Lemma.** Suppose W'_total=4D-24, and every high target with W'>0 belongs to an independent base-isolate leaf set L, is quartic, has one to three O directions, and satisfies W'(v)=2o_v. If L is nonempty, this is impossible.

Equality in the total charge requires Q=0 and B_bad+OO=2q, hence every individual charged face saturates its bound and there is no square charge. All high corners of a bad nonsquare face belong to L (such corners contribute positive W'). At any such high, equality W'=2o means *every* bad corner touches O: the number of corners meeting O is exactly 2o-OO. Since 0<o<4, choose a corner with one O and one S. Its face is bad and cannot have length >=6, because a longer charged face saturates c_f+OO<=2c_f only when every high corner is OO. Nor can it be a good pentagon. A bad pentagon contains at least two highs and cannot contain three vertices of L, since any three vertices on a five-cycle include an adjacent pair, and an edge of M gives original distance <=2. Thus it has precisely two high corners, both of type SO (OO is forbidden in a two-high pentagon, and all their bad corners touch O). This is impossible for two packing vertices. If the O edges coincide or meet at a common low, their endpoints give original distance one or two. Otherwise they are the separated pair 01,23 in the five-cycle, and vertex 4 is a low cubic target. The prohibited pairs (1,4),(2,4) force both 1 and 2 high; these are joined by S, again original distance two. This contradiction proves the lemma, including possible all-high exceptional faces elsewhere (they cannot be bad faces under this saturation).

### Equality profiles of the local charge

In the notation of Section 13, f(5)=4, f(6)=6, f(7)=10. Their minimizing load types, up to permutation, are respectively:
* k=5: cubic y with loads (2,3), or quartic y with loads (1,2,2);
* k=6: quartic y with loads (2,2,2);
* k=7: quartic y with loads (2,2,3).
These follow directly from the exact integer minimization (or its four degree cases). If a nonreserved row carries p=3 and achieves weight four it must be a degree-four exterior vertex: a marked row has at least p target-neighbor O directions, hence W'>=2p+6(p-3)=6. Every charged high leaf in these minimizers is quartic and has precisely two or three O directions with W'=2o, since any extra direction or bad corner increases the local weight. All other charged vertices within these neighborhoods are the indicated exterior rows.

In the P5 case with c=9, the three surviving profiles from Section 13 are (k1,k2,h)=(2,3,4),(3,2,4),(3,3,3), all of weight 16. The first two require exclusive-leaf loads 6,7 and shared cost g(2,3,0)=g(3,2,0)=0. The third requires exclusive loads 6,6 and g(3,3,0)=4. At equality the latter shared cost is attained only by a cubic common leaf, with one direct reserved row and loads (p_direct,p_subdivided,p_other)=(2,1,3) or (2,2,2). In the first case its weight-four row has p=3; in the second its subdivided row has p=2, which can attain weight four only if exterior (a marked such row costs >=8p-10=6). Thus all positive high weights belong to the two exclusive quartic leaves. The same applies to the first two profiles. The saturation lemma excludes all three. Hence P5 now requires **c=8**.

For the no-shared-leaf cases, c=10,k1=k2=5 requires all four leaf neighborhoods to attain f(5)=4 and saturates W'_total at D=10. If any leaf is quartic the saturation lemma applies. Otherwise four distinct degree-four exterior rows give D_e>=4, forcing q=0,D=h=10 in the exact charge identity; this signature was already excluded by the [low-charge certificate](packing-thirteen-low-charge-agent51.md). Therefore c=10 allows only (k1,k2)=(4,6),(6,4).

At D=9, the budget is 12. The no-shared profiles (c,k1,k2)=(9,3,6),(9,6,3),(10,4,6),(10,6,4) all saturate weight 12 with precisely the two k=6 quartic leaves charged, impossible by the lemma. Thus no shared leaves at D=9 forces c=9 and k1,k2=4,5 or 5,4. At D=8 those same profiles saturate weight eight with the two k=5 neighborhoods charged. If at least one leaf is quartic, apply the lemma; otherwise two degree-four exterior rows give D_e>=2, forcing q=0,D=h=8, again already excluded. Section 13 also excludes P5 at budget eight. We conclude that **at a=13,D=8,eta=2 the two-separator alternative is impossible**.

The remaining separator alternatives at a=13,D<=10 are P5 with c=8 (D>=9) or two P3 stars, possibly with an edge between their separators, with c=9 or 10 and the above restricted load counts. These are exact reductions, not full closure of eta=2. The loss-one alternative and eta>=3 remain open.

## 15. Strengthened physical-clique loss-one bound

The incidence theorem in Section 8 actually holds for **all a>=13,D<=11**, without changing its branch-set argument. Use W' from Section 13, with total <=20, instead of Wgt. The universal isolate y satisfies d=deg(y)>=max(ceil(c/2),a+4-c), and the number of paired direction classes q0 satisfies q0>=c-d; each such direction is O. Thus d>=6 as before. If d=6 then c>=a-2>=11 and q0>=5, so W'(y)>=12+2*5=22. If d=7 then c>=a-3>=10 and q0>=3, giving W'(y)>=18+2*3=24. Larger d gives concentration >=24. All contradict total weight <=20. This strengthens the loss-one reduction at higher degree excess; the outstanding case still involves genuine virtual incompatibility via pentagons.
