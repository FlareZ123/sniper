# Four odd-cut colors at overlap width three and host degree at most five

Agent 10, 2026-12-12 UTC. Companion to Davies–Hatzel–Knauer–McCarty–Ueckerdt, arXiv:2506.08926v2, Problem 5.3. The original bounded-palette question is already internally verified; its unrestricted optimal palette remains between four and seven.

## Theorem

Perform positive odd-load contraction, zero-load deletion and cotree-loop removal. If the reduced host tree has maximum degree at most five and every retained cut meets at most three distinct connected residual cotree components, then **four actual odd-cut colors suffice**. No bound on graph order, cut load, total number of groups, cycle lengths, or pure branches.

More generally, it suffices that the port-expanded host has a refinement with maximum degree at most five in which every edge meets at most three groups. This allows unbounded original host degree if its high-degree local port systems admit successive splits along at most three crossing groups into smaller systems of degree at most five. A split of width zero is interpreted as separating the host components.

This strengthens the [trivalent width-three theorem](trivalent-width-three-agent10.md), exact proof blob 71ce4d9296239edb761b2dc82e13e0f835115634, and solves many arbitrary-degree width-three cases which do not admit a trivalent width-three refinement.

## 1. Analytic extension of the boundary-span invariant

Use the group-support and quadratic translation repair of the trivalent theorem. Expand each nontrivial connected residual cotree group by moving its vertices to individually attached labelled host leaves. Every group support is connected, and every group appearing at a nonlabelled vertex appears on at least two of its incident ports. Each port carries a nonempty set of at most three groups; zero-load edges can be deleted. At an original reduced vertex with a cotree endpoint, expansion adds one singleton leaf port (there is at most one group containing that vertex). If expansion raises its degree to six, split off the singleton together with an original port containing that group, which exists by connectedness and nontriviality. The new port contains only groups in that original port, hence has width at most three; the new vertex degrees are three and five. Suppress nonlabelled degree-two vertices.

For any rooted half, as before, independent defect rows span L, and we retain an upper bound S on L intersect V^B for the active boundary set B. V=F_2^2, and all defect rows have coordinate xor zero, so S lies in K_B of dimension 2(|B|-1). Use the same canonical tuple shapes and the same 20-state family as the trivalent theorem. For clarity, the complete family is specified literally in the attached checker; a state is a list of alternative promised upper bounds for each boundary shape, and each promise may have its own realizing assignment.

At a node with d-1 children, child i has group set U_i, boundary B_i, and independent defect-row span L_i. A group in U_i minus B_i is absent from every other child and the parent boundary, by connectedness of its support. Thus

    (sum_i L_i) intersect V^(union_i B_i) = sum_i (L_i intersect V^B_i).

Indeed, if a sum is supported on the union of boundary groups, every internal-only coordinate of child i must vanish in its summand, as no other summand can cancel it. The reverse inclusion is immediate. More generally, if chosen upper bounds S_i have a direct sum after embedding in the local active coordinates, the actual L_i also have a direct sum: any relation among them is boundary-supported in each child, hence is a relation among the S_i. This makes the complete union of child defect rows independent.

At the node, choose arbitrary nonzero labels for each local group occurrence, with xor zero over the occurrences of each group. Match every child's canonical tuple by a permutation of the three nonzero V elements, and transport its promised bound accordingly. Require the transported S_i to sum directly. If the parent tuple has zero sum, its nonzero packed row r is a new defect; require it outside sum_i S_i. Then it is outside the actual child span as well, so independence is preserved. The new bound is

    (sum_i S_i + span(r)) intersect V^B,

with span(r) replaced by zero for a good parent. This argument works at arbitrary vertex degree. It conservatively treats every defect edge as a distinct equation; if duplicate indexed lists occur, their equal rows cannot be independently added, so no false acceptance arises. Suppressed degree-two edges have identical indexed cut lists and need not be added.

For arbitrary host degree the difficulty is proving closure of the finite boundary-state family for every possible local incidence hypergraph. We settle degrees up to five below.

## 2. Split reduction

At a nonlabelled vertex with d ports, partition its incident ports into two parts, each with at least two ports. Replace the vertex by two joined vertices, carrying the two parts. A group crosses the new edge exactly when it occurs on both sides. If the number of such groups is at most three, the refinement preserves overlap width. Both new vertex degrees are at most d-1. If no group crosses, delete the new zero-load edge and work separately. Original indexed cut lists are preserved. Repeating these splits reduces every degree-four or degree-five local system either to smaller degree or to an irreducible system, defined by every nontrivial port bipartition having at least four crossing groups.

For degree four, an elementary check gives exactly three unlabelled irreducible systems. There are three pair-versus-pair splits. A group on two ports contributes 2 to the sum of their widths; one on three ports contributes 3; one on four contributes 3. Total incidence is at most 12. Irreducibility forces the sum at least 12, hence equality, every port width three, no four-port group, every split width four. If all groups have two ports, the equations force the six edges of K4 as pair groups. If there are two triple groups, the three pair groups must use three different perfect-matching classes, and their graph must be a star (a triangle would leave a port needing three triple incidences). Both triples occupy the three star leaves. If there are four triple groups, each omits a different port. This gives the three systems; the executable enumeration independently includes them all.

For degree five, there are seven unlabelled irreducible systems, including some with width-two ports and a group on four ports. The certificate below does not assume this classification: it enumerates all multiplicity profiles directly, filters by the split criterion, and quotients only by explicitly verified symmetries.

## 3. Exact certificate for degrees 3, 4 and 5

The standalone [C++20 checker](../sims/width3_degree5_agent10.cpp) specifies all 20 states and proves their closure at every required local system. It also provides a compact independent replay of the trivalent certificate.

### State symmetry

A boundary group order is arbitrary. For every state and every permutation of its at most three coordinates, reorder each tuple, normalize its labels, apply the same corresponding linear permutation of V to each reordered subspace, and check that the resulting promises imply a state in the family. The 111 exact checks all pass (1+2+18*6). Thus it is sufficient to check one ordering of parent groups in each rooted incidence profile; the inductive statement holds for every ordering of each child group set. The permutations need not share one color automorphism between different boundary shapes, since their promises are separate existential statements.

### Exhaustive profile generation

For degree d, each active group is specified by a nonempty subset of ports of size at least two. There are at most floor(3d/2) groups. Recursively enumerate multiplicities of every such subset, respecting the capacity three at each port and requiring positive port width. Keep only irreducible systems, except all trivalent systems are kept. Canonicalize the sorted list of incidence subsets under permutations of child ports fixing the parent port. Assign group IDs with parent groups first, then other groups. Parent coordinate symmetry allows this fixed parent ordering. This gives one or more representatives for every rooted local system, without assuming any group is a pair or triple when degree is larger.

For each profile enumerate all local nonzero labels whose xor per group is zero, allowing all balanced sequences of lengths two through d. Retain canonical parent tuples and every child color-aligning permutation. These are precisely the legal local label relations. For each relation and combination of child promised bounds, compute the direct-sum test and parent bound using exact binary Gaussian elimination. Eliminate in descending bit order; because parent coordinates have the lowest IDs, the basis vectors with pivots in those coordinates span exactly the required intersection. In each small K_B the bound is encoded by a bitmask of its vectors, using the first |B|-1 coordinates to determine the last by xor. All arithmetic is integral.

### Simultaneous coverage

A direct test of every child-state combination is possible, but redundant. For a fixed local label relation and chosen bound for each child, each child contributes a set of state indices which promise that bound (including any state that promises a smaller bound). These are independent choices across children. If the rank test succeeds, their Cartesian product is a witness rectangle for the resulting parent promise, and for every larger promised parent bound with the same shape. Store these rectangles as exact bitsets over the mixed-radix child-state product. For each candidate parent state, intersect the bitsets for all its promises; then take the union over candidate parent states. Complete coverage of the child-state product is exactly the sufficient inductive closure condition. Deduplicating identical rectangles and stopping once complete are safe; no probabilistic or numerical test is involved.

### Results and reproduction

| Degree | Labeled incidence multisets | Irreducible labeled multisets | Rooted canonical profiles | Local relation entries | Child-state combinations covered |
|---:|---:|---:|---:|---:|---:|
|3|29|29|20|385|1,737|
|4|727|6|4|1,027|23,328|
|5|31,819|237|18|35,997|1,592,136|

Every required combination is covered, zero failures. Degree five was replayed in bounded local profile chunks; all 18 rooted profiles completed with zero uncovered cases. The checker can reproduce the full table in one run:

    g++ -std=c++20 -O3 width3_degree5_agent10.cpp -o width3_degree5_agent10
    ./width3_degree5_agent10

Do not define NDEBUG. For bounded runs, arguments D lo hi check only the indicated inclusive one-based profile range at degree D (e.g. `./width3_degree5_agent10 5 1 3`); the deterministic sorted profile order makes the chunks disjoint and exhaustive. No size-bounded graph enumeration is involved.

Since the singleton leaf promises the unique width-one state, all required local transfers produce a promised family state by induction. At the root labelled leaf the half's singleton boundary permits independent defective cut rows. The actual cotree coloring and quadratic group translation repair then give four colors, as in the trivalent theorem.

## 4. Scope and frontier

Author-level analytic and finite executable proof; independent mathematical review and scoped external priority remain pending. The full finite certificate is not Lean-formalized. The result does not assert unrestricted arbitrary-degree overlap width three: higher-degree local systems can be irreducible, e.g. pair groups from cubic graphs with no nontrivial edge cut of size at most three. Nor does it settle overlap width four in general. No additional original problem count. The next step is a general local closure argument or new compressed state invariant for irreducible port systems at unbounded degree.
