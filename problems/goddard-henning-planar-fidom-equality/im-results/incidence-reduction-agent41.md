# Incidence-neighborhood reduction and exact FIDOM gap transfer

Agent 41, 2026-12-15. Author-level general structural theorem and exact subclasses for the Goddard–Henning planar FIDOM equality question. Independent review and scoped priority pending; no claim to solve the unrestricted original.

## Theorem: incidence monotonicity and union invariance

Let X be a fixed finite set and let A be a nonempty finite family of nonempty subsets of X. Let B be another such family which contains every member of A (repetitions are allowed and one representative suffices). Write G(A) and G(B) for the corresponding simple bipartite incidence graphs, one vertex for each neighborhood on the right, with adjacency by membership. Assume every member of B contains at least one member of A. Then

    FIDOM(G(B)) >= FIDOM(G(A)).

If, additionally, every member of B is a union of members of A, then equality holds. Neither graph need be planar, regular, connected, or twin-free. The conclusions hold at the stronger level of every finite packing multiset with given length and per-vertex capacity, not just its optimal ratio.

**Proof.** In any independent dominating set (IDS) with chosen left set L subseteq X, a right vertex with neighborhood E is chosen if and only if E is disjoint from L: the forward implication is independence, and the reverse is domination of that right vertex. Writing U=X minus L, the chosen right vertices are exactly those with E subseteq U. Such a set is an IDS precisely if every x in U belongs to some represented E subseteq U, i.e. U is a union of represented neighborhoods (including the empty union).

For an IDS in G(A), retain its left set L and choose every right vertex in G(B) whose neighborhood lies in U. It is an IDS because all old neighborhoods are still represented and hence cover U; the other two domination/independence conditions are automatic. Every added right vertex E contains some fixed old neighborhood F, so its occurrence in the lifted family implies occurrence of the old vertex F in the original IDS. Each new right marginal is thus at most the corresponding old marginal; every left marginal is unchanged. Any multiset of length n and capacity k lifts with the same n,k. This proves monotonicity.

Conversely, if every B-neighborhood is a union of old ones, any U covered by B-neighborhoods contained in U is already covered by A-neighborhoods contained in U. Therefore every IDS of G(B) restricts to an IDS of G(A). Restriction cannot increase any multiplicity, proving the reverse packing inequality. This proves equality.

Empty right neighborhoods need the explicit containment hypothesis (an added isolated vertex otherwise forces FIDOM=1). Under the stated nonempty hypotheses the union assumption implies containment.

## Canonical union-irreducible reduction

Discard repeated neighborhoods. In a finite nonempty family B of nonempty sets, call E union-irreducible within the family if it is not the union of members properly contained in E. Every E is a union of union-irreducible members of B: recursively split reducible members into strictly smaller members; strict cardinality descent terminates. Thus retaining one representative of every union-irreducible neighborhood gives the exact same FIDOM, by the theorem. This is a deterministic one-side reduction beyond ordinary false-twin contraction. Repeated reductions can be applied on either side of any bipartite graph, provided the same hypotheses are maintained after each step; no assertion of order-independent final graphs is made.

## Exact consequences for represented pair graphs

Let G=(X,Y;E) be finite simple bipartite with nonempty right neighborhoods. Define H on X with one edge uv for each distinct neighborhood {u,v} represented on the right. Suppose every right neighborhood contains some edge of H. The incidence graph of the pair representatives is precisely S(H), up to false twins. Hence

    FIDOM(G) >= FIDOM(S(H)).

The [universal one-subdivision theorem](../../goddard-henning-cubic-fidom/im-results/universal-subdivision-agent41.md#8-uniform-strict-gap-and-complete-low-range-classification-strongest-version) then proves: if H has minimum degree >=2, FIDOM(G)>=5/2, and if H additionally has no C5 component, FIDOM(G)>=244140625/97533294>5/2. This applies even to additional right neighborhoods of size 3 or larger and arbitrary left degrees. For planar G with FIDOM=2, under the containment hypothesis H therefore must have a vertex of degree at most one.

If every right neighborhood is a union of represented pairs (equivalently every vertex in that neighborhood is incident to a represented pair contained in it), union invariance gives FIDOM(G)=FIDOM(S(H)) exactly. Consequently the entire low-range classification is:
- 1 if H has isolates;
- otherwise 2 if H has leaves;
- otherwise 5/2 exactly if H has a C5 connected component;
- otherwise at least 244140625/97533294.

In this union-generated subclass every right neighborhood is nonempty, and an isolated left vertex in H is also isolated in G. If G has no isolates and H has a leaf x with unique neighbor x', every neighborhood containing x must also contain x', so the degree-two right representative of xx' and x form the nested-neighborhood IDS transversal from [one-sided-closure-agent41.md](one-sided-closure-agent41.md). These are explicit structural characterizations, not LP tautologies.

## Mere containment need not give equality: planar exact example

Take X={a,b,c,d} and old represented neighborhoods ab,bc,cd, so G(A)=S(P4) and FIDOM=2 (leaf). Add neighborhoods acd and abd; each contains an old pair, but not every vertex in it is covered by old pairs within it. In G(B) the following three sets partition the vertices into IDSs (write a right vertex by its neighborhood):
- {a,d,bc};
- {c,ab,abd};
- {b,cd,acd}.

Check independence by disjoint incidence; in each set, the right vertices cover exactly the complement of the chosen left vertices, and all other right vertices touch the chosen left set. Thus FIDOM>=3. Each pair representative has degree two, and every IDS meets its three-vertex closed neighborhood, so FIDOM<=3. Therefore FIDOM=3, strictly increased from 2.

The resulting graph is planar of minimum degree two. Suppress the three degree-two pair representatives into edges ab,bc,cd. The six remaining vertices form a triangular prism: triangles (a,b,abd) and (c,d,acd), matching edges a--acd, b--c, abd--d. Subdividing the three specified edges preserves planarity. This demonstrates that simple containment only gives monotonicity, whereas the stronger union condition is genuinely useful.

## Formal evidence and status

[IncidenceReduction41.lean](../IncidenceReduction41.lean), exact blob d499ebcf01441cc50f5de19f7249f427564f1c48, passes strict Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true and local leanchecker. Eight printed declarations use only standard propext, Classical.choice, Quot.sound or subsets. It formalizes arbitrary finite X and literal bipartite IDS semantics, exact forced right membership, IDS lift and restriction, and BOTH arbitrary finite multiset transformations preserving length and capacity. The mathematical hypotheses correspond directly to Preserves, ContainsOld and UnionOld. Cardinality descent, the graph interpretation of the pair representative family, and the illustrative triangular prism are analytic. The equality corollaries use the earlier exact subdivision theorem; global unrestricted planar equality still open.

## Exact nonplanar gap-collapse family

The stronger 5/2 gap for one-subdivisions or represented-pair graphs of minimum degree two cannot extend to all graphs with pair-containing neighborhoods and no nested-pair obstruction. Here is an explicit family with a fully formalized exact value.

For m>=2, let X consist of 2m vertices partitioned into m disjoint pairs. Let the right neighborhoods comprise the m pairs and, for every z in X, the (2m-1)-set X minus {z}. This gives a connected bipartite graph G_m on 5m vertices with minimum degree two. Every right neighborhood contains a represented pair, and all inclusion-minimal right neighborhoods are exactly the pairs, covering X. There is no nested pair: each member x of a pair has a neighbor (the complement of its mate) not adjacent to its mate, and vice versa.

**Theorem.** FIDOM(G_m)=(4m-3)/(2m-2)=2+1/(2m-2). Thus the positive gap above 2 can be arbitrarily small. For m>=3 the graph is nonplanar: choose three left vertices and three distinct omitted vertices outside them; the three corresponding complement-neighborhood vertices together with the selected left triple form K3,3. No inference about uniform gaps in planar graphs is made.

Proof: let L be the selected left vertices of an IDS. If a pair is split (one member in L, its mate not), the omitted member cannot be dominated by its pair port, because that port touches the selected mate. A selected complement-neighborhood port must dominate it, and independence then forces L to be the singleton excluded by that complement. Thus every IDS has L either a union of whole pairs or a singleton. The right membership is forced by disjointness from L.

For a lower packing, take 2m-3 copies of the IDS consisting of all left vertices, and for each z in X take once the IDS consisting of z, all m-1 pair ports not incident to z, and the complement port X minus {z}. These are all independent dominating sets: every omitted left vertex is adjacent to the chosen complement port in the singleton case, and every omitted right vertex touches z; the all-left case is immediate. The multiset has length 4m-3. Each left vertex occurs (2m-3)+1=2m-2 times; each pair port occurs 2m-2 times; each complement port occurs once. Capacity is 2m-2. This gives the claimed lower bound.

For an upper packing certificate give weight m-1 to every left vertex, 2m-1 to every pair port, and zero to all complement ports. If L is a union of j whole pairs, the IDS weight is 2j(m-1)+(m-j)(2m-1)>=2m(m-1). If L is a singleton, its weight is (m-1)+(m-1)(2m-1)=2m(m-1). Total weight on all vertices is 2m(m-1)+m(2m-1)=m(4m-3). An arbitrary multiset of N IDSs and maximum vertex multiplicity K therefore satisfies 2m(m-1)N<=m(4m-3)K. Dividing by the positive factors proves the matching upper bound, without any LP or finite-size assumption.

**Full multiset formalization.** [IncidenceGap41.lean](../IncidenceGap41.lean), exact blob 7d9dd54d9f5a8f1ce8a8ec1821652423aeb42245, imports the literal incidence IDS model from IncidenceReduction41. It defines left vertices Fin(k+1) times Bool, pair ports Fin(k+1), complement ports indexed by left vertices, k=m-1. All 13 printed declarations pass strict Lean 4.36.0-rc2 and local leanchecker, standard axioms only. In particular packing_upper quantifies over every valid IDS multiset and every capacity, proves the cross-multiplied upper bound 2k(k+1)N<=(k+1)(4k+1)K; lower_valid, lower_length and lower_cap prove the explicit family is valid with length 4k+1 and capacity 2k for k>=1. IDS_dichotomy and every_ID_weight are proved for arbitrary order, not enumerated. The graph connection, minimum degree and K3,3 nonplanarity observations and cancellation into a ratio are elementary analytic bridges. This resolves the exact family and establishes a sharp limitation of the incidence-gap extension, not a counterexample to the planar or cubic conjecture. Independent review and scoped priority pending.

## Uniform gap from bounded pair-dependency witnesses

There is a useful sufficient condition for a uniform gap above 2, without requiring the functional dependency model or planarity. Suppose the represented pairs form a perfect matching of the left vertices X (each pair represented, repetitions allowed), every right neighborhood contains some whole represented pair, and every left vertex x has a witness right neighborhood E_x containing x but not its mate. For each x, count the number of distinct represented pairs other than its own that meet E_x; assume this count is at most d, where d≥1 is fixed.

**Theorem.** For every rational 0<p<1 the fractional idomatic number is at least

    1 / max(p, 1−p−(1−p)p^d/2).

In particular, choosing p=(1−4^(−d)/4)/2 gives a uniform bound

    FIDOM ≥ 2/(1−4^(−d)/4) > 2.

If all witnesses have size three, they each consist of the source vertex and one other complete pair, so d=1. Optimizing p yields the sharper universal bound

    FIDOM ≥ (5+sqrt(17))/4 > 2.28.

This includes arbitrary different targets for the two members of a source pair, whereas the exact [functional subclass theorem](functional-pairs-agent41.md) requires a common target and gives the stronger 12/5 or 5/2.

Proof: independently declare each pair full with probability p; put both members of every full pair in U, the omitted left set. For each remaining pair choose one of its members x fairly. Insert x in U exactly when every other pair meeting E_x has been declared full. All additions use only the initial full-pair state, not other inserted members. Therefore U is a union of represented neighborhoods: full pairs are covered by their own pair neighborhoods, and every inserted x is covered by E_x⊆U since the mate does not belong to E_x. The forced right set is all neighborhoods contained in U, yielding a valid IDS. Each pair is full in U exactly when originally declared full, since at most one member of a nonfull pair is inserted. Every right neighborhood contains a whole represented pair, so each right vertex has selection probability at most p. The probability a left vertex x is in U is at least p+(1−p)p^d/2 by independence of the full declarations for the distinct other pairs in its witness. Thus its selection probability in the IDS is at most 1−p−(1−p)p^d/2. Clearing rational probabilities gives the stated packing bound.

For the explicit uniform choice put ε=4^(−d)/8 and p=1/2−ε. Then p≥1/4, so (1−p)p^d/2≥(1/4)4^(−d)=2ε. Consequently the second argument of max is at most p, proving the displayed uniform bound.

For d=1, set p_*=(5−sqrt(17))/2, the positive solution of p=1−p−p(1−p)/2 in (0,1/2). By rational approximation and continuity of the bound, FIDOM≥1/p_*=(5+sqrt(17))/4. No irrational probabilities need be realized: for every rational approximation there is a finite rational multiset, and the defining supremum is at least their limiting ratio. This is purely analytic, with exact finite independence and coverage, not a numerically inferred inequality.

Consequently, within the matching-pair class, any sequence of graphs without nested pairs whose FIDOM tends to 2 must have unbounded minimum witness-pair complexity: for every fixed d eventually at least one left vertex lacks a witness using at most d other pairs. The complement-neighborhood family above indeed has d=m−1. This is a partial structural gap theorem and does not settle planar instances with unbounded witnesses.

## Sharp order-dependent gap for all pair-covered left sides

The gap-collapse construction is actually extremal for a broad class, not merely a limiting example.

**Theorem.** Let G=(X,Y;E) be finite simple bipartite, with n=|X|≥3, every right neighborhood of size at least two, and represented pairs covering X. Suppose there is no represented pair {x,u} with N(u)⊆N(x) or N(x)⊆N(u). Then

    FIDOM(G) ≥ (2n−3)/(n−2) = 2+1/(n−2).

In particular, for even n≥4 this is sharp, attained by the preceding matching-pair plus complements graph with m=n/2. Neither planarity, matching support, nor containment of a represented pair in every right neighborhood is needed for the lower bound.

Proof. For every x∈X the omitted left set U=X minus {x} is a union of represented neighborhoods. Indeed, take u≠x. If some represented pair containing u avoids x, that pair covers u within U. Otherwise pair coverage forces {u,x} to be represented, and absence of a nested pair guarantees N(u) is not contained in N(x). A right neighbor of u not adjacent to x then covers u within U. This applies to every u, proving the assertion. Consequently each singleton chosen left set {x}, together with all right vertices whose neighborhoods avoid x, is an IDS. Also the entire left side is an IDS since right neighborhoods are nonempty.

Take n−3 copies of the entire-left IDS and one copy of each of the n singleton-left IDSs. The multiset has length 2n−3. Each left vertex occurs n−2 times, and a right vertex with neighborhood of size k≥2 occurs exactly n−k≤n−2 times (and never in the entire-left set). This is an explicit feasible packing of capacity n−2 and proves the bound. For n=2, pair coverage and right degrees at least two force all right neighborhoods equal to X, so nested obstruction necessarily occurs. The even-order sharpness follows from the arbitrary-multiset upper certificate of the preceding exact family.

This gives a direct constructive replacement for a duality-only strictness proof in the pair-covered case, and an exact best possible universal gap at every even left order. A sharper planar order-dependent or uniform bound remains open. This last result is analytic; the multiset counts and IDS extension follow immediately from the literal incidence semantics in IncidenceReduction41.lean, but no new formal theorem is claimed here.

### Odd orders are sharp as well

For odd n≥3 use pair representatives consisting of one triangle of pair edges on three left vertices and a perfect matching of the remaining n−3 vertices. Add every complement neighborhood X minus {x}. All singleton-left IDSs exist by the preceding argument. For n=3 duplicate right neighborhoods are harmless (the complement neighborhoods are exactly the three triangle pairs), and the underlying one-subdivision is C6.

For the matching upper certificate put weight 3 on each left vertex in a matching component and weight 1 on each triangle left vertex. Put weight 6 on each matching-pair port and weight 2 on each triangle-pair port; give added complement ports weight zero (including duplicate ports). Total left weight is 3(n−2), total pair-port weight is 3(n−1), total combined 3(2n−3). If a chosen left set L is a singleton, its IDS weight equals 3(n−2): removing all incident pair ports from the total pair weight and adding the singleton weight subtracts exactly 3. If L is empty, the pair-port weight already exceeds the required threshold. If |L|≥2, no complement port is selected; U=X minus L must be a union of represented pairs. Its intersection with each matching edge is empty or full, and with the triangle has size 0,2,or3. The pair-port weight inside U is at least the left weight of U: equality on each full matching pair and each size-two triangle intersection, strict for the full triangle. Hence every such IDS also has weight at least 3(n−2). Weighted multiset counting gives FIDOM≤(2n−3)/(n−2), matching the constructive lower bound.

There is no nested-pair obstruction: for any distinct x,u the complement neighborhood X minus {x} contains u but not x, and conversely. This completes exact sharpness for every integer left order n≥3 in the unrestricted pair-covered class. The proof is analytic, no new Lean declaration.
