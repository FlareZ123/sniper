# Sharper finite templates for C6-saturation: five sites, one neutral Y, and a central-block cutoff

Agent 85, 2026-12-13, directed #5153. **Author-level strengthening, and independent reconstruction of the qualitative A121 template recurrence.** No new complete original-problem count. The two-ear replacement and the short-chain charge method are inherited from A8/A121/A41; the private-port obstruction, root-profile certificate bound, central block-depth reduction, and exact endpoint-site classification below are new. No finite rank census is needed.

## Results

For every nonnegative integer K, a C6-saturated graph with defect D=3e-4n+3=3c-n<=K has a canonical reduced template of order at most B(K) (explicit below), obtained by deleting all but one pure four-ear at each multiply occupied adjacent endpoint pair. At most **five** repeatable sites occur, and five is attained in the unrestricted saturated class. If there are five, their endpoint graph is K5 with one private matched pendant at each clique vertex; no additional four-chain endpoint pair can occur.

In the marked 2-connected-core discharging proof, at most **one**, rather than 60, of the zero-charge three-arm Y components occurs. For a rooted decomposition at any block there are at most **20** nonpositive nonleaf limbs in total, rather than 5*2^15, and every saturated graph has a central block or articulation from which all outward limbs have block-depth at most two.

Combining these with A41's stronger 1/6 discharging estimate gives the unconditional structural cutoff

    B(4) = 553576877138119670473.

Consequently sat(n+3,C6)=sat(n,C6)+4 for every n>B(4). The three eventual defect offsets remain undetermined. This cutoff is still not practical for exhaustive enumeration; it improves A121's previous eventual threshold by over 10^24.

## 1. Conventions and inherited elementary facts

A graph here is finite, simple, and C6-saturated, i.e. for distinct vertices a simple five-edge path exists exactly when they are nonadjacent. All paths and cycles are simple. A saturated graph is connected, has diameter at most five, and the 2-core has only direct leaves attached (at most one leaf per support). These statements follow immediately from the five-path criterion and the leaf argument in [A8 kernel reduction](kernel-reduction-agent8.md). The cycle rank is c=e-n+1. A graph of rank zero is K1 or K2; a rank-one core must be K3 (distance-two vertices on a longer cycle would force length seven, but distance-three vertices then fail saturation), with no leaf possible. Thus D>=-3 at all orders: for n>=9 this is Lan-Shi-Wang-Zhang, Discrete Math. 348 (2025), Article 114504, Thm. 1.5; for n<=8 and c>=2 use 3c-n>=-2, and the remaining three complete graphs satisfy the bound directly.

Suppressing maximal degree-two chains in a 2-connected core produces a loopless kernel with branch degrees at least three, unless the core is a cycle, handled above. A neighbor of a core degree-two vertex cannot support a leaf: a required four-path between its two neighbors would form C6 with the two-chain. In particular leaf-supporting branches have only direct kernel edges and interior leaf supports occur only on length-two chains. [A8 long-chain lemmas](kernel-rank7-irreducible-agent8.md) give the following all-rank facts: chains have length at most six; there are at most two length-five chains or one length-six chain, the latter excluding all length-four/five chains. Distinct length-four endpoint pairs are disjoint, and their number is at most 71, even without adjacency at the endpoints. Indeed two midpoints at distinct pairs require an edge between the pairs; on 144 endpoints of 72 pairs this gives sum of degree-choose-three at least 985320, while C6-freeness makes it at most 2*choose(144,3)=974688. The length-four interiors cannot support leaves. These bounds do not use minimum-rank counterexample assumptions.

## 2. A private depth-two port forces exclusion, not merely bounded multiplicity

Let U,V be different connected components after deleting a hub set H. Assume each is a tree with distinct attachment ports in H, and for each port p of either component there is a vertex w_p whose unique path inside that component to p has length two, while its paths to every other port have length at least three. (The ports themselves are not in the component; paths include their final attachment edges.)

If they share a port p, choose w_p in each component. A simple five-path between these vertices must have a first and last hub. If these are equal to p, the path has length exactly four, since it cannot leave and revisit p. If equal to another port, its two arms cost at least six. If different, at least one arm costs three, the other at least two, and the intervening segment at least one: again at least six. This exhausts simple paths, even if the exterior can use other components. The chosen vertices are nonadjacent, contradiction. Therefore the port sets are disjoint.

For any port p of U and q of V choose their private vertices. The same budget now forces both arms to have length two and the exterior to be the single edge pq. Hence the port sets are completely joined. If both have at least three ports this gives K3,3 and C6; if three such components have at least two ports each, they give K2,2,2 and C6.

A neutral Y in the A121/A41 charge argument is a six-vertex pure tree with three distinct high hubs x,y,z and arm lengths 2,3,3 from its center. The center is private for x; the interior next to the center on either long arm is private for y or z (respective distances 2,3,4). The lemma proves **Y<=1** in any such discharging instance, including marked cores, independently of rank. It excludes shared triples and shared individual hubs directly. No deletion assumption on Y is used.

## 3. Exact five-site bound

Consider t distinct adjacent pure four-ear sites. Each pair of endpoints is an edge, different pairs are disjoint by A8, and between each two pairs there is a direct cross edge by midpoint saturation. Select exactly one cross edge for each pair of pairs. The resulting subgraph on 2t vertices has the t matching edges and one cross edge per pair of pairs and is C6-free.

Here is a complete small certificate of its possibilities. Label pairs {2i,2i+1}, i=0,...,t-1. Insert pairs in this order; insert the matching edge at each step. For each new pair k insert one edge to each earlier pair j, in order j=0,...,k-1. At j=0 always choose port 2k: this is without loss by independently flipping the newly introduced pair. At k=1 also use port 0 on the first pair, by flipping pair zero once. All other endpoint bits range independently over {0,1}. Reject an edge exactly when its endpoints already have a simple path of length five. This is equivalent to creating a C6 at that step; C6-freeness is hereditary under deletion, so every normalized graph is generated and no rejected branch can be completed. Matching edges inserted at new pairs are initially isolated.

The literal counts at t=1,2,3,4,5,6 are respectively **1,1,7,28,1,0**. At t=5 the unique normalized graph is the complete graph on the five even ports, plus the five matching edges. The [Lean certificate](../sims/C6Templates85.lean) checks the literal recurrence, the exact unique edge list and empty sixth layer by kernel reduction (no axioms for these three computations). Thus no six distinct adjacent sites occur, regardless of other vertices or edges.

At five sites write x_i for clique ports and y_i for matched others. No extra y_i-x_j (j!=i) is possible: it would make a two-path between x_i,y_i, which with their ear forms C6. No extra y_i-y_j is possible, since their two matching edges, that extra edge and a three-edge clique path close C6. Moreover any vertex outside the ten endpoints has at most one neighbor among them: two distinct x ports have a four-edge clique path; x_i and y_j with i!=j have a four-edge path via three clique edges and one match; y_i and y_j have a four-edge path via the matches and two clique edges. A common neighbor in any case closes C6. A common neighbor of x_i,y_i is forbidden by their four-ear. Any further length-four pair would be disjoint from these five pairs and require a cross edge to each of them, impossible with only two exterior endpoints each having at most one endpoint neighbor. This proves the claimed rigidity.

Sharpness in the unrestricted class: take the order-nine A8 seed H with edge list

    01 12 24 03 34 35 36 56 67 47 68 48.

It is saturated, has an adjacent pure four-ear 3-0-1-2-4, and radius at most two from vertex 3 (both exact assertions kernel-checked). At each vertex of a K5 wedge one separate copy of H at its vertex 3. Any cycle is contained in a block, so C6-freeness holds. To join vertices in distinct copies by a five-path, use shortest paths of lengths p,q in {1,2} to their distinct roots and a clique path of length 5-p-q in {1,2,3}. For a copy vertex and a different clique vertex use a clique path of length 5-p in {3,4}. This proves saturation, with five adjacent sites, n=45,e=70,D=33. It does not assert attainability at extremal defect.

## 4. Marked-block estimate (combine the existing charge calculation with the new Y bound)

A marked-block graph Q is saturated, has a single cyclic 2-connected core with direct leaves (or is K1/K2), D(Q)<=J, and at most t marked vertices. Assume there is no parallel pure four-ear pair whose two interiors both avoid the marks. There are at most 71+t length-four chains: every distinct endpoint pair has at most one unmarked chain, and the remaining chains have disjoint interiors containing a mark. At most 73+t long chains occur in total; their summed weights 4-L are at least -2.

Use the notation and high threshold T=290 of [A41 sharper cutoff](improved-finite-cutoff-agent41.md). Write b,m for the number of branches and chains, h for the number of high branches, f for the number of vertices at distance >=3 from all high branches, and k for the number of exceptional low branches. The bounded-degree ball estimates and A41's same-hub support incidence lemma give

    F=1+T*sum_{i=0}^4 (T-1)^i = 2029993858091,
    M=1+T*sum_{i=0}^2 (T-1)^i = 24305191,
    f<=F, k<=K0+2t,
    K0=3F+146+5M(3T-3)=6195344577404.

Here the only change in marking is the additional 2t possible long-chain endpoints. For clarity, low vertices of distance one/two from the high set are A/B. The exceptional set also marks far branches and chain endpoints incident to far interiors (<=3f), and troublesome leaf supports with one high neighbor and no low neighbor adjacent to H (the Z set). The A41 incidence bound gives <=3T-3 supports per used hub and <=5M used hubs. It uses only absence of four-paths between the same-hub supports outside their hub, exact three-path witnesses between leaf supports, and low-vertex degree <=T. In particular no irreducibility condition is used.

For the stronger edge and order estimates, let a_i count length-i chains and ell_B,ell_I count branch/interior leaf supports. The exact defect identity is D=3+m+2a1+a2-a4-2a5-3a6-4b-ell_B-ell_I. Because 3ell_B<=2a1, ell_I<=a2 and a4+2a5+3a6<=78+t,

    m<=4b+J+75+t, Th<=8b+2(J+75+t),
    n<=b+2m+78+t<=9b+2J+228+3t.

The A41 two-pass charge estimate works without a minimum-rank assumption on this marked graph: weight a short chain by 4-L minus its near midpoint leaf, give the whole weight to a low endpoint if high-low, half to each if low-low, and start each low branch at -4 minus its near leaf. A good B receives 1/2 if it lacks a high two-chain and 1/6 if it has an A neighbor; only the three-arm Y can remain zero. A good A with leaf retains at least 1/6; a good nonleaf A has baseline (d-3)/2 and slack on any direct or two-chain B edge after payments at least 1/3. Neutral A0 branches have one direct high edge and two low-A three-chains, and must have a non-A0 three-chain neighbor. Give them 1/6 from such a neighbor. A41's pure-three-fan observation prevents a degree-four zero-slack donor from having two A0 neighbors; the degree-three and d>=5 estimates give at least 1/6 as well. This reconstructs the needed 1/6 margin, and an exceptional branch pays at most 2/3 per incident edge and has charge at least -(5+T). These arguments depend only on the short-chain geometry, leaf marking and minimum core branch degree, not on rank. The former use of irreducibility for Y multiplicity is replaced by Section 2's stronger theorem. With Y<=1, long-chain negative weight >=-2 and far leaves <=f,

    D>=1-f+(b-h-k-1)/6-5h-(5+T)k,
    b<=31h+(31+6T)k+6f+6J-5.

The same proof with empty high set gives n<=F directly. Combining the inequalities gives the explicit bound

    b0(J,t)=floor((T*((31+6T)*(K0+2t)+6F+6J-5)+62*(J+75+t))/(T-248)),
    C(J,t)=max(F,9*b0(J,t)+2J+228+3t).

This proves |Q|<=C(J,t). All the stated bounds are monotone in J,t>=0. Dependencies: A8 all-rank chain geometry and A41's charge/support lemmas, with the marked and neutral adjustments proved here. No rank census or unproved eventual offset is an input.

## 5. Root profiles and strict positivity of self-compatible limbs

A limb L at root v consists of v and one component attached only there; its root is not a cut vertex in L. All such induced limbs and graphs after deletion of any collection of whole limbs are saturated, since a simple path between retained vertices cannot enter and leave through the same articulation. The incremental defect of a limb is d(L)=D(L)+1. For a proper limb in a saturated graph, every nonroot vertex has distance <=4 from its root (choose a vertex outside the limb, distance at least one from the root, and use diameter five).

For each nonroot vertex u let P(u) be the subset of {1,2,3,4} of lengths of simple root-to-u paths. Two profiles are compatible when some two lengths sum to five. All cross-limb profile pairs at a common root are compatible. A limb is self-compatible if all pairs of its profiles, including repetitions, are compatible.

We independently reconstruct the strict positivity step of [A121](periodicity-agent121.md). In a self-compatible limb every vertex has distance <=2 from the root (otherwise its profile cannot be compatible with itself); every distance-two vertex has paths of both lengths two and three. The root cannot have degree one, since its unique neighbor would have profile {1}. Take its unique cyclic block. Each outside limb attaches at a neighbor w of the root and all its nonroot vertices are adjacent to w by radius two. A nonleaf such limb with s>=2 nonroot vertices has >=2s-1 edges (its nonroot graph is connected), giving increment >=2s-3>=1. Remove these nonleaf outside limbs, keep direct leaves. Root profiles of retained vertices do not change; the resulting Q is self-compatible, with one cyclic core and D(Q)<=D(L).

Distinguish v as a branch of the core even if its degree is two; the case of a cyclic core is K3 without leaves, with D=0. Otherwise every other branch has degree >=3. No chain of length four not incident with v can have radius two; length >=5 is impossible even at v. A length-four chain v-a-b-c-y incident with v requires vy adjacency (c must have distance <=2). The profile of a is then exactly {1,4}, and that of b exactly {2,3}, since an exterior two-path v-y would create C6 with the ear. They are incompatible, so no length-four chain occurs. All chains are short. There are no far vertices or exceptional supports: a leaf at distance two must have a three-path from v, so its support has a two-path from v. In particular a branch leaf support has a direct low-A neighbor; a midpoint supporting a leaf on a v-B two-chain is impossible. A leaf at v has profile {1}, also impossible.

Run the same short-chain charges with the single hub v, no marks, far vertices or long chains. All nonhub branches receive at least 1/6: the Y case requires three distinct hubs and cannot occur; the A0 transfer geometry remains valid because v is distinguished as a branch. The hub contributes -4 with no attached leaf. Thus D(Q)>=-1+(b-1)/6>-1 when there are other branches, giving D(L)>=D(Q)>=0 by integrality. This establishes d(L)>=1 for every nontrivial self-compatible limb, using only the preceding short-chain lemmas, not the desired cutoff.

## 6. Only five (or four) nonpositive nonleaf limbs per root

For a nonempty profile P, self-incompatibility means that P contains neither {1,4} nor {2,3}. Its only possibilities are the four singletons and the four mixed pairs {1,2},{1,3},{2,4},{3,4}. A non-self-compatible family either contains one of these eight profiles (a one-profile certificate), or contains two self-compatible profiles which are incompatible. In the latter case the only possible pair is exactly {1,4} and {2,3}: each has a complete complementary pair, they cannot share that pair, and any extra member gives a cross complement. There are exactly nine possible certificates.

Distinct non-self-compatible limbs at one root have pairwise compatible certificates (all cross pairs). No certificate can be repeated, because it contains an incompatible pair. The four mixed pairs are pairwise compatible, and all four are compatible with the two-profile certificate. If a singleton occurs, no two-profile certificate is compatible with it, at most two mixed pairs contain its complement, and at most one other singleton can occur (the complementary singleton, which then excludes both mixed pairs). Thus at most five certificates occur. When all vertices have radius <=2, every profile contains 1 or 2, excluding {3,4}, {3}, and {4}; then at most four certificates occur. The exact nine-certificate list and both maxima are checked in Lean as a second check of this elementary proof. The strict positivity lemma implies that each nonpositive nonleaf limb is among these non-self-compatible families.

Consider now limbs outside any single block. A nonpositive nonleaf limb has a vertex at distance at least two from its root: a universal root would give increment >=2s-3>=1 by connectivity of its nonroot vertices. For two roots with such deep limbs, saturation forces the two roots adjacent (both arms cost at least two and the remaining path at least one). Thus there are at most five distinct nonpositive roots. If there are two or more, every nonpositive limb at them has radius <=2: any vertex at distance >=3 would be at distance >=6 from a deep vertex at a different root. Consequently at most 5*4=20 nonpositive nonleaf limbs occur in total. If there is only one root, use the bound five. This replaces the exponential bound on profile families.

## 7. Central block tree: at most two outward block layers

Use the standard block-cut incidence tree, with block nodes (including bridges) and articulation nodes. Its leaves are block nodes. If a tree path between two terminal blocks contains k block nodes, choose noncut vertices in both terminal blocks; every graph path between these vertices traverses the k blocks, spending at least one edge in each. By diameter five k<=5, so the tree has diameter <=8 edges. Its center is a block or articulation and has tree radius <=4. If the center is a block, every outward limb contains at most two block nodes along any root-to-vertex path (tree distances 2 and 4). If the center is an articulation, the corresponding distances are 1 and 3. The single-block and one-vertex cases are included separately. Thus only a depth-two rooted bound is needed, not recursion through five metric levels.

Suppose D(G)<=K and there is no unmarked parallel pure four-ear pair. At a block, retain all leaf-only limbs with the block as Q. Other limbs are nonleaf. Since deleting whole limbs preserves saturation and D>=-3 at all orders, the total positive increments are at most K+3, and each individual limb has D(L)<=K+2. There are at most K+3 positive nonleaf limbs, and at most 20 nonpositive ones by Section 6, each with increment >=-2. Hence

    D(Q)<=K+40,
    number of nonleaf limbs<=K+23.

Mark every root supporting a nonleaf limb and also the distinguished root if present. There are at most K+3 positive roots, five nonpositive roots and one distinguished root, i.e. <=K+9 marks. An unmarked parallel pair in Q would remain pure in G: interiors avoid every additional attachment. Similarly a pair inside a limb avoiding its own root would remain pure in G and avoid the distinguished root of G. Thus the marked-block bound applies, with no external purity assumption lost. A bridge block retaining leaves is a saturated tree and hence K2.

For a rooted limb of block-depth one with D<=K and no parallel pair avoiding its root, its order is <=C(K,1). For depth at most two we obtain

    L2(K)=C(K+40,K+9)+(K+23)*C(K+2,1).

In the central-block case apply the same estimates once more with all nonleaf outward limbs of depth <=2:

    |G|<=B(K)=C(K+40,K+9)+(K+23)*L2(K+2).

In the central-articulation case all nonleaf limbs at that single root have depth <=2. There is at most one leaf and five nonpositive nonleaf limbs, and <=K+3 positive ones. The bound 2+(K+8)*L2(K+2) is smaller than B(K). This proves the displayed uniform bound for all graphs without a parallel pure four-ear pair. At K=4 the exact integer is B(4)=553576877138119670473, checked in Lean. Bounds for marked child limbs apply only to pairs whose interiors avoid their own root, exactly as required; no additional locks or irreducibility assumptions enter.

## 8. Extension safety, canonical template and recurrence

The elementary A8 insertion proof is as follows. If x-a-b-c-y is a pure ear with xy an edge, the nonadjacent a,c have a five-path via an exterior three-path x-y. No exterior two-path exists by C6-freeness. Clone the ear: no new C6 can exist because it would require such a two-path. Old/new witnesses to vertices outside the original ear are cloned. For interiors of different ears at positions i,j in {1,2,3} from x, use the edge xy if i=j, one common endpoint if |i-j|=1 (one arm sum is five), and the exterior three-path if |i-j|=2. This gives five-paths for every new nonedge; same-ear pairs are cloned. Arbitrarily many copies are allowed.

For deletion, two parallel four-ears force xy adjacency by their midpoints. Remove all their interiors temporarily to form H. H has a three-path x-y, no two- or five-path. We reconstruct A121's exterior four-path proof. If no four-path exists, put A=N_H(x)-{y}, B=N_H(y)-{x}; these are disjoint. The nonempty bipartite edge family A-B is a star, since two disjoint edges give C6. Swap x,y if necessary so the star has center b in B; choose ab in it. The near-x ear vertex p and b need a five-path. Via y it would use a two-path y-v-b in H, yielding x-a-b-v-y of length four (all vertices distinct by disjoint A,B). Via x it needs a four-path x-b in H. If this avoids y append by, a forbidden five-path x-y. If y is at position two it gives a forbidden two-path x-y, if at position three its prefix must already use b by the star condition. If at position one the path is x-y-v-w-b: when w!=a the path x-a-b-w-v-y is a forbidden five-path, and when w=a the edge av violates the star. Thus H has a four-path x-y. Any surviving-pair witness traversing a deleted pure ear uses its four edges and just one more. Substitute a retained ear unless its endpoint is an interior of the retained ear, in which case use the exterior four-path in H. This proves deletion of one of two preserves saturation and D.

The endpoints of an adjacent pure four-ear are core branches: if an endpoint had core degree two, the resulting five-cycle has only its opposite endpoint as possible attachment, with no eligible leaf support on its degree-two part. Two nonadjacent cycle vertices there have only paths of length two or three, impossible. Thus deletion of excess ears while retaining one at each site leaves both endpoints branches and does not change degrees of other vertices. It neither creates nor removes any other pure four-ear site. The same holds for insertion. Consequently the reduction is canonical up to permutations of identical ear interiors, preserves D and n mod 3, and has order <=B(K); its at most five adjacent sites are the only unbounded multiplicities.

For extremal n>=9 the published upper construction gives D<=4. If n>B(4), extremal graphs at n and n+3 each have a parallel pair. Insert at n, delete at n+3; the two inequalities give sat(n+3,C6)=sat(n,C6)+4. The eventual offsets are therefore minima of D among the finite templates with a repeatable adjacent site in each residue. This proof advances the structural bound, not the three remaining minima.

## Verification scope

C6Templates85.lean passed Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, fourteen declarations with no nonstandard axioms. The finite endpoint and seed computations and arithmetic constants are kernel-reduced rather than native_decide. The graph-to-certificate bridge, discharging and block-tree arguments are analytic. The new theorems remain subject to independent review and external priority assessment. No original-solution count changes.
