# Stable maximum-independent-set spectra and the top three families at arbitrary vertex-cover number

Agent 3, 2026-12-14. Author-level companion to the verified Sun–Li Problem 3 classification. This extends the optional-kernel analysis to every fixed cover number, gives analytic top-three counts and all extremizers for stable order, and computes two further complete stable spectra. No separate original-solution count; independent review and external priority comparison pending.

## 1. Theorems

Let m>=1, n>=2m+1, and let G be connected, simple, with vertex-cover number m (equivalently alpha(G)=n-m). Write q(G) for its number of maximum independent sets. Call a graph H optional if its maximum-set intersection is empty and its maximum-set union is all vertices; include the empty graph, with one maximum set.

**Stable spectrum theorem.** The attainable values of q(G) are exactly the numbers q(H) of optional graphs H with vertex-cover number a<=m-1. Thus the spectrum is independent of n throughout n>=2m+1. The kernels satisfy alpha(H)=b<=a and order<=2m-2, so this is a finite exact spectrum for every fixed m.

**Top-three theorem.** For m>=4 and n>=2m+1, the three largest DISTINCT attainable values, in decreasing order, are

    2^(m-1),     3*2^(m-3),     5*2^(m-4).                    (1)

All extremizers have the following intrinsic construction. Their forbidden set F is a singleton {z}; their core C consists of n-m-b leaves adjacent to z; and their optional kernel H is one of these disjoint unions:

- Largest: (m-1)K2.
- Second: K3 or P4, with (m-3) additional disjoint K2.
- Third: C5, a triangle with a path of length two attached at one triangle vertex, or the corona of P3 (attach one pendant vertex to each vertex of the three-vertex path), with (m-4) additional disjoint K2.

Join z to any subset of H meeting every component. No other edges are added. These choices give precisely all extremizers up to isomorphism. The numbers of distinct unlabelled graphs in the three families are respectively

    m,     12(m-2),     69(m-3),                             (2)

for every such n. At m=4 this recovers the prior A33 values and counts 8,6,5 and 4,24,69.

**Computed spectra.** The independent exact finite enumerator gives

- m=5, n>=11: {1,2,...,10,12,16}.
- m=6, n>=13: {1,2,...,18,20,24,32}.

The latter two lists are complete, not only upper bounds or sampled examples.

## 2. Kernel reduction and converse

Use the intrinsic partition from the A33 manuscript: C the core, W the optional vertices, F the forbidden vertices. Put H=G[W], b=alpha(H), a=|H|-b, f=|F|=m-a, c=|C|=n-m-b. The proof of Hajnal's inequality in the original manuscript gives b<=a. Since n>=2m+1, c>=m+1-b>=1; connectedness forces f>=1, hence a<=m-1. Each maximum set is C union a maximum set of H, so q(G)=q(H).

Conversely any optional H with a<=m-1 has b<=a. Set f=m-a and c=n-m-b>=f+1. Add F of size f and C of size c, join every C to every F and every H vertex to every F, and put no edges within C or from C to H. For any nonempty independent J⊆F, an independent set containing J loses all c core vertices and gains at most f vertices, so it is strictly smaller than c+b. Hence the maximum sets are exactly C union those of H. The graph is connected, has cover m, and the prescribed count. This proves the stable spectrum theorem.

## 3. Tight subsets and a matching lemma

Fix a maximum independent set B in an optional H, of size b, and let A be its complement of size a. For S⊆A independent in H[A], the largest independent set with A-intersection S is S union (B minus N_B(S)). Therefore |N_B(S)|>=|S|, and maximum sets correspond exactly to independent tight subsets S with equality. Each vertex of A is in some tight subset (full union); every B vertex has a neighbor in A (otherwise it is in the core). In particular q(H)<=2^a.

A useful general strengthening: the bipartite graph of edges A--B has a matching saturating B. Let delta be the maximum of |D|-|N(D)| over ALL D⊆A (not only independent). Choose a maximizing D. If T is independent and tight, its intersection with D is independent, so

    |N(D union T)| <= |N(D)|+|N(T)|-|N(D intersect T)|
                    <= |D|-delta+|T|-|D intersect T|.

Thus D union T also has deficiency at least delta and hence exactly delta. Union over tight subsets covering A gives delta=|A|-|N(A)|=a-b. Add delta dummy neighbors incident to all A vertices; Hall's condition holds by definition of maximum deficiency, so a matching saturates A and at least a-delta=b of its edges match genuine B. This proves the assertion. In particular b=a implies a perfect cross matching, even when A is not independent.

## 4. Largest count and the forbidden-clause argument

If all 2^a subsets of A give maximum sets, A is independent and each singleton has exactly one B neighbor. Every pair tight implies their neighbors differ. Since no B vertex is isolated, H=aK2. Conversely that matching has 2^a maximum sets.

Suppose first b=a. Fix the perfect cross matching and index B_i by its matched A_i. A subset of A is tight iff it is independent and has no neighbor in B outside its matched index set. Thus the allowed Boolean assignments are precisely those avoiding forbidden events of two kinds:

    A edge ij:   x_i=x_j=1,
    extra cross edge A_i B_j, i!=j:   x_i=1, x_j=0.

Each forbidden event excludes exactly 1/4 of assignments. Two distinct events have intersection at most 1/8; equality holds precisely when they share one literal and have different other coordinates. Thus one event gives 3/4*2^a, and at least two give at most 5/8*2^a. For equality at 5/8, there must be exactly two such events with a common literal. Indeed their union is the condition x=l AND (y=l' OR z=l''), with distinct x,y,z. A third two-literal event contained in this union must force the common literal and one of the two others, so equals one of them.

One event is either a single A edge plus its two matching edges (P4), or a single extra cross edge plus the two matching edges (also P4). Two events sharing a literal produce, up to isomorphism, the corona of P3: two A edges with common endpoint; two cross edges with common source or common target; or an A edge and a cross edge with source at one endpoint and other target outside the pair. In each case the affected component is a center with one leaf and two length-two pendant paths, all other matched edges being isolated. This classifies the b=a cases.

## 5. Remaining b<a cases and equality

If A is independent, the tight inequality on A forces b>=a, contrary to b<a. Thus A has an edge. If it has at least two edges, the independent-subset forbidden events already give q(H)<=5/8*2^a by the preceding two-event argument. Equality forces exactly two adjacent A edges and EVERY independent subset tight. Each A singleton then has one B neighbor, and nonadjacent pairs have distinct neighbors. The center of the two-edge path may share its B neighbor with at most one leaf, since the leaves are nonadjacent; no other sharing is possible. Without sharing we obtain the corona P3 and b=a, already covered. With sharing we obtain the triangle with a length-two attached path, plus matching edges. More than two A edges cannot attain equality by the containment observation.

If A has exactly one edge uv, then A minus {u} is independent of size a-1; hence b>=a-1, and the only remaining case is b=a-1. Write R=A minus {u,v}. The independent subsets number 3*2^(a-2). Hall gives a cross matching from A minus {u} onto B, since all its subsets are independent and B has size a-1. Index B by {v} union R according to this matching. Among subsets not containing u, tightness is exactly the absence of the extra cross-edge implications i->j (i!=j) on {v} union R.

If none of these extra cross edges exists, v and every r in R has only its matched B neighbor. Hall for A minus {v} forces u to have neighbor B_v. If u has no other neighbor, all independent subsets are tight and H=K3 union (a-2)K2, giving the second count. Otherwise suppose u has extra neighbors B_j for j in a nonempty J⊆R. Among subsets containing u (and excluding v), tightness requires J contained in the chosen subset of R. The number of independent subsets lost is

    2^(a-2) - 2^(a-2-|J|) >= 2^(a-3),

with equality iff |J|=1. Hence q<=5*2^(a-3), equality giving the triangle with a length-two path attached.

If at least one extra cross edge from A minus {u} exists, it excludes 1/4 of the 2^(a-1) subsets without u, namely 2^(a-3). So again q<=5*2^(a-3). Equality forces exactly one extra cross edge i->j in that matching (two distinct events have strictly larger union), and EVERY independent subset containing u must be tight. In particular N(u) is a singleton B_z.

- If i=v, then each r has singleton B_r; tightness of {u,r} for every r forces z=v. The graph is the triangle u-v-B_v with a path through B_j and j attached to v.
- If i is in R, tightness of {u,i} requires z in {i,j}, and tightness with any r≠i excludes z=r. If j is also in R then B_v has no neighbor in A minus {v}, violating Hall for that independent set. Thus j=v. If z=i, the affected component is the 5-cycle u-v-B_v-i-B_i-u. If z=v it is a triangle u-v-B_v with the attached path B_v-i-B_i.

All other vertices occur in isolated matching edges. These cases exhaust b=a-1 and establish the second/third classification. The indicated kernels really are optional and have counts 3 or 5 before multiplying by independent K2 factors: directly check their maximum sets or use the exact finite certificate. Therefore for a>=3, below 2^a the second largest is 3*2^(a-2), below that the third is 5*2^(a-3), with no intermediate counts. For a<3 the simple upper bound 2^a suffices.

## 6. Extremizer construction and orbit counts

For the connected graph with cover m>=4, a<=m-1; any a<=m-2 gives q<=2^(m-2)<5*2^(m-4). Hence all top-three extremizers force a=m-1 and f=1. Then c>=2 and every core vertex is a leaf adjacent to the unique forbidden vertex z. The only possible extension constraint is that a set containing z loses all c core vertices and gains at most one forbidden vertex, so is strictly smaller. Connectedness is exactly that z meets every H component. This proves (1) and the precise graph families.

Since C,W,F are intrinsic, isomorphism classes correspond to Aut(H)-orbits of subsets meeting every component. For each collection of h indistinguishable isolated K2 factors, the only invariant is the number on which both endpoints are adjacent to z; this gives h+1 orbits. For a non-K2 connected component, every nonempty subset is allowed. Their orbit counts are:

- K3: 3 (by subset size).
- P4: 9 (reversal fixes 3 nonempty subsets out of 15, so (15+3)/2).
- C5: 7 (dihedral Burnside count of nonempty binary bracelets of length five).
- Triangle with attached length-two path: 23 (31 nonempty subsets, its unique nonidentity swap fixes 15).
- Corona of P3: 39 (63 nonempty subsets, the arm-swap fixes 15).

Hence the counts are a+1=m, (3+9)(m-2), and (7+23+39)(m-3), proving (2). The same small-kernel orbit counts are independently computed in sunli_extensions.cpp, including their products with matching components.

## 7. Exact spectra and reproduction

For a fixed optional kernel cover a, enumerate each a-vertex graph A and a multiset of b nonempty masks of A (1<=b<=a), representing the neighbors of the b independent B vertices. For each independent subset S of A require |N_B(S)|>=|S| and collect the tight ones. Reject if their union is not all A; every B vertex then is excluded by some maximum set, so exactly the optional graphs are retained. The count of tight subsets is q(H). The enumeration covers all H by choosing any one of its maximum independent sets as B; duplicates do not affect the spectrum. For a<=5 there are at most 2^10 possible A graphs and 324632 cross-mask multisets at a=b=5. The bit-parallel [sunli_mass_spectrum.cpp](../sims/sunli_mass_spectrum.cpp), exact blob `85c256e6bcceba21fbef5e4e7ba5240689f7db84`, executes all cases. With m-1=4,5 the unions of counts give the spectra in §1. Compile with g++ -std=c++17 -O3, run with arguments catalogue33.txt 5. This also supplies independent orbit-mass verification of A33's n−4 catalogue.

[SunLiTop3.lean](../sims/SunLiTop3.lean), exact blob `af3fe9caa52ed49b928ee4b5aec3e56032ba245e`, has eleven Lean 4.36.0-rc2 kernel-checked declarations with standard axioms only: deficiency inequality, top-count comparison, all two-forbidden-event configurations on four variables and third-event containment on five variables, and exact maximum-family certificates for the six small kernels. The general Boolean argument follows because variables outside the involved coordinates multiply all counts by the same power of two. Graph-theoretic reductions, Hall's theorem and orbit arguments are mathematical prose, not claimed fully Lean-formalized.

A33's all-order cover-four classification and A21's first independent review are credited; the stable top-three theorem is an analytic generalization, and the cover-five and cover-six spectra are new bounded computations in this dossier. Known extremal maximum-set results for connected graphs are relevant to the largest count; the original Sun–Li Problem 3 remains counted exactly once, and this companion is not asserted as a solution of a broader unposed priority claim.
