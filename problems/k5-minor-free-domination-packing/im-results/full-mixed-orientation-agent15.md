# Full loopless 2-orientable mixed-quotient additive-two theorem

Agent 15, 2026-12-03, Director issue #1163. Analytic extension of [residue-zero contraction](zero-component-contraction-agent15.md) and [four-block packing](mixed-blocks-agent15.md). Independent review and external priority pending.

## Statement

Let H1,H2 be two loopless multigraphs on a common t-vertex set T, with m1,m2 physical edges, respectively. Their edges may overlap as endpoint pairs, but type and physical identity are retained. Assume H1 is 2-orientable, meaning e1(S)<=2|S| for every vertex subset S. Assume the union has no isolated vertices; H1 itself may have arbitrarily many isolates or degree-one vertices.

Define p as the maximum number of disjoint four-blocks from the preceding theorem:

* one vertex consuming two distinct incident type-1 resources;
* a type-1 edge on two vertices;
* a type-2 edge on two vertices with one incident type-1 resource;
* a type-2 P3 on three distinct vertices.

Disjointness includes physical type-1 resources. Define g=t-q, where q is the maximum of |C|-e2(C) over sets C such that H2[C] is a matching plus isolates and each isolate has a type-1 neighbor outside C. Equivalently, by the contraction theorem,

    g = min_C [t-|C|+e2(C)+|D(C)|-nu_1(D(C))],

where D(C) comprises vertices of C having neither a type-1 neighbor outside C nor a type-2 edge inside C.

**Theorem.** Under these hypotheses,

    Delta = 2t-m1+m2+2p-3g = 3q+2p-t-m1+m2 >= 0.       (1)

Consequently, for any thread subdivision Y of a multigraph core K, using the notation N,s,t of the residue-zero contraction theorem, suppose K0 (type-0 spanning graph) is a forest, and the contracted type-1 and type-2 quotients meet the hypotheses above. Then

    2L(Y)-3gamma(Y) >= s+N-t >= 0.

If Y=G[X] for nonempty X in a planar host G of girth at least seven, and every exterior vertex sees at most two marks, then gamma_X<=2rho_X-1. All thread lengths at least three, all mixtures of residues, arbitrary degrees and parallel quotient edges are allowed, subject only to the stated forest, looplessness, 2-orientability and nonisolation conditions. In particular for a loopless all-tree quotient with H1 a triangle-free simple planar graph, 2-orientability is automatic (also for induced subgraphs of order <=2).

This eliminates the unmatched-degree-one restriction of our preceding two-neighbor theorem. It does not assert the direct ratio for unrestricted dense quotients, loops, or frozen cyclic components; the known 75-vertex mixed-core counterexample to universal 3gamma<=2L is not contradicted.

## 1. Two inductive deletions

Prove (1) by induction on t. The empty graph satisfies it.

**Type-1 isolates.** Let I be the nonempty set of isolated vertices of H1, and remove all of I. The residual H1 has no isolates unless empty, so the residual union has no isolates. The 2-orientability condition is hereditary. Let h be the number of removed type-2 edges. Every connected component of H2[I] that has an edge to the complement contributes at least its vertex count to h (spanning tree plus one cut edge). A closed component with at least as many edges as vertices has the same property. The only other components are closed trees; because the original union has no isolates, each has at least two vertices. If there are k such trees, then h>=|I|-k.

Extend any optimum residual domination configuration by selecting every deleted vertex, except in each closed tree leave the two endpoints of one edge unselected. These form a permissible isolated type-2 pair with objective cost one rather than two; they have no edges to the residual. This gives g<=g'+|I|-k, where primes denote the residual instance. All old blocks remain valid so p>=p'. Hence

    Delta-Delta' >= 2|I|+h-3(|I|-k)
                  = h-|I|+3k >= 2k >= 0.

Apply induction.

**Light leaves with high type-2 degree.** We now have no type-1 isolates. Call a vertex light if its physical type-1 degree is one (its unique edge has multiplicity one). Suppose a light vertex v has type-2 degree d>=2, counting multiplicity. Let w be its type-1 neighbor.

If w has type-1 degree at least two, delete v alone. The residual still has no type-1 isolates. Selecting v extends any residual solution with g<=g'+1, while p>=p'. Exactly one type-1 and d type-2 edges are removed, so

    Delta-Delta' >= 2-1+d-3 = d-2 >= 0.

If w also has type-1 degree one, delete both v,w (an entire isolated type-1 K2 component). Let h be the number of type-2 edges incident to this pair; h>=d. Selecting both gives g<=g'+2. The internal type-1 edge gives a B block independent of any residual packing, so p>=p'+1. Thus

    Delta-Delta' >= 4-1+h+2-6 = h-1 >= 0.

Again apply induction. It remains to prove (1) when H1 has no isolates and every light vertex has type-2 degree at most one.

## 2. Matching decomposition

Fix a maximum ordinary matching M of H1, of cardinality nu, chosen among maximum matchings to maximize the number of matched light vertices. Its unmatched set U is independent (no type-1 edge between distinct unmatched vertices). Let U_l be its light vertices, of number u_l. Every v in U_l has its unique neighbor s matched, since otherwise M could be enlarged. Moreover the partner of s is light: if not, replacing that matched edge by sv would increase the number of matched light vertices. Here s is not light, because it has the distinct neighbors v and its matched partner.

Let S consist of these supports of unmatched light vertices, k=|S|, and let L consist of all light leaves attached to S. Each support has one matched light leaf and at least one unmatched light leaf. Thus k<=u_l and

    |L| = u_l+k <= 2u_l.

The sets S and L are disjoint. Let R=T minus (S union L). The remaining matching pairs lie entirely in R. Every unmatched nonlight vertex lies in R, has physical type-1 degree at least two, and has no type-1 neighbor in L (each member of L has its unique neighbor in S).

Partition unmatched nonlight vertices as follows:

* B: vertices with exactly one distinct type-1 neighbor, that neighbor lying in R, and positive type-2 degree.
* G: all other unmatched nonlight vertices.

Write u_b=|B|, u_g=|G|. Thus t=2nu+u_l+u_g+u_b. The B vertices are precisely the potentially troublesome parallel-edge leaves: their physical degree is at least two despite one distinct neighbor.

## 3. Two packing lower bounds

First, every unmatched nonlight vertex can be allocated two distinct type-1 physical edges. The allocations are mutually distinct and avoid M because U is independent. Use these as singleton A blocks and use all matched edges as B-type blocks (the block type is not the vertex set B above). This gives

    p >= nu+u_g+u_b = p0.                              (2)

Second, H2[L] is a matching, since every member of L is light and hence has type-2 degree at most one. Let h be its number of edges. For each of these h edges, use a C block by allocating one endpoint's unique type-1 edge. These resources are distinct (all such leaves attach to S) and no removed vertex is in any other block.

Remove the 2h endpoints of these type-2 leaf pairs. Exactly 2h type-1 edges disappear: each removed vertex is light and its support is not removed. Thus m1-t is unchanged. The residual type-1 graph is 2-orientable. Hall's theorem assigns its edges to endpoints with capacity two, and at least m1-t vertices receive two edges (the bound is valid also if m1-t<0). Use their allocations as additional singleton blocks, disjoint from the leaf-pair blocks and their resources. Therefore

    p >= m1-t+h.                                      (3)

Combining (2) and (3), regardless of the relative size of m1,

    2p-m1 >= p0+h-t.                                  (4)

## 4. Random domination configuration and edge accounting

Select all supports S. Independently select one endpoint of each of the nu-k matching pairs in R, uniformly.

For each vertex of G or B, independently flip a fair coin. Leave it unselected exactly if it has a selected type-1 neighbor and its coin succeeds. There is one exception: if the vertex has only one distinct type-1 neighbor in R and type-2 degree zero, leave it unselected whenever its neighbor is selected, without the coin. Such a vertex belongs to G, and the exception cannot affect any type-2 edge estimate.

Call the unselected vertices of R the random set C_R. Every such vertex has a selected type-1 neighbor. A G vertex with two distinct neighbors in R has probability at least 3/4 of a selected neighbor (independent matched-pair choices, or two opposite endpoints of one pair); if it has a neighbor in S this probability is one. The exceptional zero-type-2-degree vertex has unselected probability 1/2. Thus each G vertex has probability at least 3/8 and at most 1/2 of belonging to C_R. Each B vertex has exactly one matched neighbor in R and has probability exactly 1/4. Hence

    E|C_R| >= nu-k+3u_g/8+u_b/4.                       (5)

For distinct vertices of R the joint probability of membership in C_R is at most 1/4 whenever they are joined by a type-2 edge. For matched vertices this follows by independence or opposite endpoints; for unmatched vertices condition on the matched-pair choices and use independent coins; for mixed matched/unmatched use the matched vertex's probability 1/2 and the independent coin. A zero-type-2-degree exception never occurs in the edge calculation. If both endpoints belong to B, improve the bound to 1/8: their two independent coins contribute 1/4 and the probability that both their unique matched neighbors are selected is at most 1/2, even if the neighbors coincide.

Complete the unselected set as follows. For each of the h type-2 edges within L, leave exactly one endpoint unselected; these endpoints have no other type-2 edge. Of the remaining members of L, leave every one unselected except those with a type-2 neighbor in C_R. Their type-1 supports S are selected. Thus all unselected leaves are type-1 dominated; they have no type-2 edge to one another or to C_R.

Partition the m2 edges into: h within L, a=m_LR between L and R, b=m_RR within R, and c=m_S incident to S (count each edge once). Let a_B be the number of L-R edges whose R endpoint is in B, and b_B the number of R-R edges with both endpoints in B. Multiplicities are counted. Because each leaf has at most one type-2 incidence, the expected number of excluded leaves due to R is at most a/2-a_B/4. The number of type-2 edges within C_R has expectation at most b/4-b_B/8.

For the resulting full unselected set C, D(C) is empty. Therefore q=t-g >= |C|-e2(C), even if H2[C] is not already a matching: this is the unrestricted deficiency expression for g. Taking expectations and using (5) and |L|=u_l+k gives

    q >= nu+u_l+3u_g/8+u_b/4-h-a/2+a_B/4-b/4+b_B/8.

Now use (4) and m2=h+a+b+c in (1). After substituting t=2nu+u_l+u_g+u_b, the lower bound is

    Delta >= u_l+u_g/8-u_b/4-h-a/2
             + b/4+c+3a_B/4+3b_B/8.                 (6)

The light-leaf incidence bound gives 2h+a<=|L|<=2u_l, so u_l-h-a/2>=0.

Finally charge the remaining edge terms to vertices in B. Every B vertex has at least one type-2 incidence by definition. An R-R edge with exactly one B endpoint supplies 1/4 from b/4. One with two B endpoints supplies 1/4+3/8=5/8>=2/4. An L-R edge with B endpoint supplies 3/4 from 3a_B/4. An edge meeting S and B supplies one from c. Thus

    b/4+c+3a_B/4+3b_B/8 >= u_b/4.

Equation (6) proves Delta>=u_g/8>=0 in the irreducible case. Together with the two deletions this proves the theorem for all allowed multigraphs.

## 5. Subdivision and planar corollary

The contraction and block formulas give

    gamma(Y)=s+m1+m2+N-t+g,
    L(Y)=2s+m1+2m2+2N-t+p.

Consequently 2L-3gamma=s+N-t+Delta>=0. A maximum intrinsic two-limited set of Y is two-limited in a planar host G with exterior marked rank at most two. Its distance-two conflict graph is triangle-free planar: suppress the unselected connectors meeting two selected marks and retain the direct edges. Any triangle would be realized by a cycle of length at most six, since a shared connector or selected intermediate would contradict two-limitedness. By the strict Steinberg-Tovey bound for nonempty triangle-free planar graphs, L<=3rho_X-1. With gamma_X<=gamma(Y), integrality gives gamma_X<=2rho_X-1.

The proof resolves the entire loopless all-tree quotient 2-orientable regime rather than merely the min-degree-two or maximum-matching special cases. In particular it works for arbitrary simple planar triangle-free type-1 quotients, regardless of type-2 density or physical multiplicity, if the original marked host and other stated hypotheses hold. The remaining major obstructions are type-1 induced density exceeding two, quotient loops, cyclic zero-components, and exterior ranks above two. The numerical inequality by itself is not a same-host deletion/bonus certificate. No original-solution count increment.

## 6. Diagnostics

[Exact checker](../sims/verify_full_mixed_orientation_agent15.py) generated 2,200 new instances, deliberately including small dense cores with single-neighbor leaves and parallel edges. Among these, 1,605 loopless 2-orientable multigraphs without union isolates were tested by exact quotient q and block packing p; all satisfied (1), minimum Delta=0. The checker separately verified the quantitative irreducible bounds (2), (3), the expectation bound and (6) on 943 instances, including 245 with unmatched light leaves, 124 with unmatched heavy leaves in B, and 76 with type-2 leaf pairs. All passed. These are diagnostics of the analytic proof, not an exhaustive finite substitute.
