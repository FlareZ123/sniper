# Minimal forward covers and a rooted eccentricity-four theorem

**Agent 15, 2026-12-03. Analytic partial result; independent review and external priority not yet established.** This does not resolve general WOWII 180.

## 1. Statement

Let G be a finite connected simple graph on at least three vertices, rooted at r. Write L_i for its BFS layers, O for the union of the odd layers, and gamma_c for its connected domination number. For an independent set I (not necessarily maximum), write J=V(G) minus I and

    k_I = max { |B minus I| : I subset B subset V(G), G[B] bipartite }.

If I is maximum, k_I <= b-alpha, where b is the largest induced bipartite order. The target is gamma_c <= |O|+b-alpha-1, equivalent to L_s+b >= 1+alpha+|V minus O| because L_s=n-gamma_c.

**Theorem.** If the eccentricity of r is four and L_4 is independent, then for every independent set I,

    gamma_c <= |O| + k_I - 1.

In particular the original rooted inequality holds. For an independent set S prescribed in a positive-weight independent-twin reduction, one can take I to be a maximum independent set containing S: the same inequality holds with b-alpha replaced by b_S-a_S, since k_I <= b_S-|I|. (See the existing terminal-layer/twin-weight reduction.)

## 2. Minimal forward-cover reduction in arbitrary depth

A component of G[L_i] at odd i is called good if it meets J. Every nongood component is an isolated singleton in I. For odd i>=3 let G_i be the union of its good components, g_i their number, and U_i its nongood singletons. Take an inclusion-minimal F_i subset U_i such that every vertex of L_(i+1) without a neighbor in G_i has a neighbor in F_i. Such a cover exists by the BFS predecessor property; for an empty succeeding layer take F_i empty. Let t_i=|F_i|. Minimality supplies distinct private children X_i={x_u:u in F_i}, with x_u in L_(i+1), adjacent to u but no other vertex of F_i, and anticomplete to G_i. They belong to J because u belongs to I.

Retain r, all L_1, every G_i and F_i. For each good odd component beyond L_1 choose a predecessor in L_(i-1), and for each nongood singleton (including those omitted) choose a predecessor there. Each retained predecessor has a retained neighbor in the previous odd layer by the forward-cover property. This set D is connected, dominates every even layer by the same property, and dominates the omitted odd singletons by their chosen predecessors. Its size satisfies

    |D| <= |O| + 1 + sum_(odd i>=3)(g_i+t_i) - s,

where s is the number of repeated predecessor choices (number of choices minus distinct chosen predecessors). If G[L_1] is connected, r can be omitted and the right side decreases by one. The construction avoids paying separately for *all* forward-carrying nongood singletons: only essential ones cost an extra retained odd vertex.

Choose R_i containing one J vertex from every good component, independent within the layer. The union of these representative sets and all X_i induces a graph whose only possible edges lie in the disjoint blocks X_i union R_(i+2): the X_i have no edges to R_i by privacy, and other interlayer edges are forbidden by BFS distance. R_3 is isolated from those blocks. Define

    d_i = |X_i|+|R_(i+2)| - alpha(G[X_i union R_(i+2)]).

The independent witness in J formed by R_3 and maximum independent sets of the blocks has size sum(g_i+t_i-d_i). We may also add q=max(1,alpha(G[J intersect L_1])) independent vertices of J in {r} union L_1: if r belongs to J, the singleton {r} is available, otherwise L_1 lies in J and is nonempty. These are anticomplete to the deeper witnesses. Consequently

    k_I >= q + sum_(odd i>=3)(g_i+t_i-d_i).

In particular the target follows if q+s+1_[G[L_1] connected] >= 2+sum d_i. This is a sufficient condition, not an asserted necessary characterization. The remainder below resolves a case where this initial test has a residual one-unit deficit.

## 3. Eccentricity four, independent final layer

Abbreviate G_3=A (union of good components), R=R_3, F=F_3, X=X_3, g=|R|, t=|F|. The set W=R union X is independent because L_4 is independent and X is anticomplete to A; |W|=g+t. For any choice of representatives and private children, k_I>=g+t+1. The constructed D has size at most |O|+1+g+t. We only need one saving, either a smaller connected dominating set or an additional vertex in the induced bipartite extension.

There are three immediate cases:
- If G[L_1] is connected, omit r.
- If J intersect L_1 has independence number at least two, add two of its independent vertices to W rather than just one.
- If a vertex of L_2 meets two distinct components of G[L_3], choose it as the predecessor of both, saving one.

Henceforth assume none applies. In particular every vertex of L_2 meets at most one L_3 component. The root must lie in J: otherwise all of L_1 lies in J and its disconnectedness gives an independent pair. Also J intersect L_1 is a clique or empty. Because L_1 is disconnected and I independent, some u in I intersect L_1 is isolated in G[L_1]. We will omit this particular u, or obtain the extra bipartite vertex.

If u has no neighbor in L_2, omit it from D (r dominates it and all other vertices of D remain connected). For every p in N(u) intersect L_2, we have p in J. If p meets no good L_3 component, then {r,p} union W is independent, as p is anticomplete to R and X. If p meets a good component C but misses one of its J vertices, use that missed vertex as C's representative and again {r,p} union W is independent. Thus we may assume each such p meets exactly one good component C and is adjacent to every vertex in J intersect C. In particular it meets no bad singleton.

### 3.1 Good components touched by u may be assumed all in J

Suppose such a component C contains v in I. Use a touching p as its chosen predecessor. The set of retained vertices C minus {v} stays connected to p: p is adjacent to all J vertices in C, and each remaining I vertex has a J neighbor within C since C is connected and I independent. Also v is dominated.

If v has no private child in L_4 relative to the retained odd vertices A union F, it can be omitted from D. All L_2 vertices are still dominated by L_1; all L_4 vertices are still dominated by A union F minus {v}; connectivity and domination elsewhere persist. This saves one.

Otherwise take a private child y in L_4. Then y belongs to J (adjacent to v in I), is anticomplete to R, and is distinct from every x in X because y has a neighbor in A whereas X does not. It is also anticomplete to X by independence of L_4. So {r,y} union W is independent, giving k_I>=g+t+2. Either case settles the inequality.

We may therefore assume every good component touched by any p in N(u) intersect L_2 lies entirely in J.

### 3.2 Exclusive good components and a rerouting lemma

Call a good L_3 component C exclusive (with respect to u) if every L_2 vertex meeting C has all its L_1 neighbors equal to the singleton {u}. Let T be the set of exclusive components. They are touched by u and thus lie entirely in J. Every L_2 neighbor of an exclusive component belongs to J since it is adjacent to u in I. For each nonexclusive good component choose a predecessor in L_2 with a neighbor in L_1 minus {u}. For each bad singleton choose any predecessor; it cannot be adjacent to u by the previous reduction. If T is empty, these choices permit omission of u from D: every L_2 vertex with no other L_1 neighbor meets a retained good component and hence is dominated. This gives the saving.

Assume T nonempty. For each exclusive C choose any predecessor p_C and its representative v_C in R. The only possible edge of p_C to the independent set W union {r} is p_C v_C, which indeed exists. Let B=I union W union {r}. If adding p_C to B yields a bipartite induced subgraph, its extension has size g+t+2 and we are done. Otherwise there is a path from p_C to v_C in G[B union {p_C}] with the edge p_Cv_C deleted: deleting that single same-color edge makes the graph bipartite with sides I and W union {r,p_C}, and absence of such a path would allow adding the bridge without creating an odd cycle.

Every v_D for D in T has its I neighbors only in L_4. There are no I neighbors in L_2 by exclusivity, none within L_3 since D lies in J and different components have no edges, and no neighbors in layers farther away. Every I vertex in L_4 has its neighbors among W union {r,p_C} only in R, because L_4 is independent and the other displayed vertices are at distance at least two in the BFS layering.

Consequently any alternating path ending at v_C, beginning at p_C, must enter the exclusive representative set from a nonexclusive representative through an I vertex in L_4, and its final consecutive exclusive representatives are linked by common I neighbors in L_4. Form an auxiliary graph H on the good L_3 components, joining C,D if their chosen representatives have a common I neighbor in L_4. Each exclusive C is connected in H to some component outside T. This follows for every C from the path just established. If any p_C had allowed a bipartite extension we would already have finished.

In H choose a directed forest of paths toward the vertices outside T (e.g. for each vertex in T choose a neighbor one step closer to the complement). For each chosen edge retain a common I neighbor in L_4 of its two representatives. This adds at most |T| vertices, even if a connector is reused. Instead of the previous L_2 predecessors for the exclusive components, use these L_4 connectors. For all other good components and all bad singletons keep the predecessor choices above. Retain r, L_1 minus {u}, A and F, and the indicated L_2 and L_4 connectors.

This is connected: every retained nonexclusive component and every retained bad singleton has a predecessor attached to L_1 minus {u}, and each exclusive component attaches along its forest path to a nonexclusive component. Every retained L_4 connector has retained representative neighbors. Domination holds for all L_4 by A union F, for omitted bad L_3 by their predecessors, for every L_2 by a retained L_1 neighbor or a retained good L_3 component, and for u by r. The cost of the new connectors is at most that of the replaced predecessors, while u was omitted. The resulting connected dominating set has size at most |O|+g+t.

Since k_I>=g+t+1, the inequality follows. This completes the proof in all cases.

## 4. Relation to previous work and open frontier

This uses the BFS odd-component criterion from Agent38 and the singleton obstruction described by Agent40. The improvement is a minimal forward cover with private even-layer witnesses, followed by alternating-path rerouting in the exact residual one-unit case. The final-layer independence assumption ensures X is independent and that the alternating path out of exclusive components uses only representative-to-representative connectors. Neither fact is automatic for an arbitrary L_4. The general target at roots of eccentricity four with internal L_4 edges, and at greater eccentricity, remains open. The stronger formulation with k_I is useful for constrained independent-set and independent-twin reductions.

Original source and prior work: see [dossier](../README.md), [rooted block-graph proof](rooted-block-parity-agent38.md), [terminal-layer/twin-weight reduction](terminal-layers-and-twin-blowups-agent40.md). No full original solution, external novelty, or verified count is claimed.
