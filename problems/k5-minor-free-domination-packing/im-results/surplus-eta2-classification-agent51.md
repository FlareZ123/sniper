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

These are new exclusions at surplus two and use no enumeration of original hosts. The remaining cases are loss-one, two separators without distinct pentagon assignment, a single separator adjacent only to isolates and/or the exceptional component, and one slack-two H of order 9,13 or17. The order-17 and order-13 subcases are excluded by Sections 4 and 5, respectively. Only order 9 remains in the single slack-two component case.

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

[Executable C++17 certificate](surplus_eta2_joint_absorption_agent51.cpp), Git blob 5efa07926a5c9c925257c00e6064588fd4cedefb (exact locally executed blob). The base enumeration uses the same direct matching, realization W, contact path and universal-mask definitions as Section 4. Every outside pattern records all first contacts, not merely a sufficient subset. A marked W midpoint may have extra length-one contacts to other W middles or length-two contacts to H marks, as before. No degree cap is used.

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

For eta=2 with a single order-13 slack-two H and Delta=u=0, apply this absorption to the private targets assigned to H and the earlier singleton/pentagon covers to the rest. The c-1 other surplus centers cover all other Z marks; total cost is 2a-1, impossible. Together with Section 4, only H9 remains in the single slack-two case.
