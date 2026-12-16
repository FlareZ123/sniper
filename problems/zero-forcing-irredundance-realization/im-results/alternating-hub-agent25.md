# Four-parameter realization: alternating-hub graphs settle all but one boundary region

Agent 25, 2026-12-02. Significant partial answer to Curtis–Hogben–Roux, [Zero forcing irredundant sets, arXiv:2403.03921v3, Question 9.5](https://arxiv.org/html/2403.03921v3#S9). The question asks which ordered positive integers (a,b,c,d) occur as (zir,Z,upper Z,ZIR), with no connectedness restriction. The source's Proposition 3.6 treats a=2 and c=b or b+1 in the specified short-path families; the constructions below give arbitrary positive c-b and d-c. Scoped search on 2026-12-02 found the source, related well-forced graph literature, and no matching realization classification. The published journal PDF remains inaccessible here; exact v3 text is accessible. Independent review and priority pending.

## Main theorem

1. For a=1 the exact realizable tuples are (1,1,1,1), (1,1,2,d) for d>=2, and (1,b,b,b) for b>=2 (prior-source consequence).
2. Every ordered tuple with a>=3 is realizable.
3. Every ordered tuple with a=2 and either b=2, c>b, or d<=b+1 is realizable, by a connected graph.
4. The only remaining region is (2,b,b,d), b>=3 and d>=b+2. No claim of impossibility is made. Exact structured searches described below found no example. If the region is impossible, the theorem gives the complete answer; otherwise constructions or a finer criterion are required.

### The new exact family

For integers m,r>=2 and q>=0 define F(m,r,q) as follows. Begin with a path of 2m+2q vertices
A_1,B_1,A_2,B_2,...,B_{m-1},A_m,L_1,...,L_{2q+1}.
Add a vertex h adjacent precisely to A_1,...,A_m on this path and to r new private leaves R={e_1,...,e_r}. No other edges. Thus n=2m+2q+r+1.

**Claim:** (zir,Z,upper Z,ZIR)(F)=(2,r,m+r-1,m+r-1+q).

Use the closure characterization: S is ZIr iff no s in S belongs to cl(S minus {s}). Closure is monotone, so a subset of seeds that forces a further seed of S suffices to show redundancy. Minimal zero forcing sets are exactly forcing ZIr sets. A blue leaf forces its support; a pair of adjacent blue path vertices with h blue forces the entire path, as does either path endpoint with h blue. These statements follow by propagation along the path, since every edge off the path from a path vertex goes to h.

**Lower irredundance.** The set {h,A_1} forces the whole path and is ZIr since neither singleton can force the other (both vertices have degree at least two). Adding any path vertex makes it redundant; adding any private leaf makes h redundant. Hence it is maximal. The graph is connected, has a cycle, and is neither a path nor star. Source Theorem 5.9 (zir=1 iff path or star) excludes a singleton maximal ZIr set. Thus zir=2.

**Zero forcing number.** Every forcing set contains at least r-1 leaves of R (each pair of those leaves is a fort). Exactly r-1 leaves alone cannot force the path: they force h, which still has m white path neighbors and a white leaf. All r leaves alone likewise cannot force the path, since m>=2. Thus fewer than r seeds are impossible. Choose r-1 leaves and A_1. A leaf forces h, A_1 starts path propagation, and h forces its remaining private leaf at the end. Hence Z=r.

**Upper zero forcing number.** Any minimal forcing set contains r-1 or r leaves of R and excludes h (a chosen leaf would make h redundant). If the selected path vertices contain a path endpoint or adjacent pair, that endpoint or pair together with any r-1 private leaves forces the whole graph. Consequently a minimal set of this type contains exactly r-1 leaves and at most two path seeds; its size is <=r+1<=m+r-1.

Otherwise the chosen path vertices form an independent set avoiding endpoints. Before h is observed no path vertex can force another path vertex, since each selected path vertex has two white path neighbors (the only path endpoint A_1 of degree two is excluded, as is the terminal leaf). The selected private leaves force h. With h blue there still cannot be a first path-vertex force from another path vertex. To eventually force the whole graph, h must force a path vertex. Since A_1 is unselected, this can happen only if all r leaves were selected and all A_2,...,A_m are selected. Those r+m-1 seeds alone suffice: h forces A_1 and path propagation finishes. Minimality forbids extras. Conversely exactly this set is a minimal forcing set: removing any leaf leaves h with at least two white neighbors (that leaf and A_1); removing any selected A_i leaves h with at least two white spoke neighbors. In either case the remaining path seeds have two white path neighbors, so propagation cannot start on the path. This proves upper Z=m+r-1.

**Lower bound for upper irredundance.** Select every private leaf R and the internal even-indexed path vertices (path indices 1 through 2m+2q, select 2,4,...,2m+2q-2). There are r+m+q-1 seeds. With h observed from a leaf, all m spoke vertices A_i are white; h cannot force and no selected path vertex has a blue path neighbor. Removing any one seed leaves at least one private leaf and preserves the same blockage, so the removed vertex cannot be forced. This is a ZIr set and proves ZIR>=r+m+q-1.

**Upper bound for upper irredundance.** Let S be any ZIr set. Three cases suffice.
- h in S: no private leaf can be selected. If path seeds contain an endpoint or adjacent pair, they number at most two (any additional path seed redundant with h). Otherwise they are an independent set of the 2m+2q-2 internal path vertices and number at most m+q-1. Thus |S|<=1+max(2,m+q-1)<=m+r+q-1 for m,r>=2.
- h not in S, at least one private leaf in S: the private leaf observes h. If path seeds contain an endpoint or adjacent pair, there are at most two such seeds; selecting all r private leaves is impossible, since removing any one leaves r-1>=1 and the endpoint/pair then forces the graph including that leaf. Hence |S|<=r+1<=m+r+q-1. If path seeds contain neither endpoint nor adjacent pair, there are at most m+q-1 of them, so |S|<=r+m+q-1.
- Neither h nor a private leaf in S: put J={i:B_i in S}. The graph on A_1,...,A_m whose edges are A_i A_{i+1} for i in J has m-|J| components. There can be at most one selected A_i per component: with all its B_i blue, a single blue A_i forces all the other A's of the component via successive degree-two B_i forces, regardless of h's state. Thus at most m seeds among the A's and B's combined. Among the tail L_1,...,L_{2q+1}, selecting its terminal leaf forces the whole tail, so there is then at most one tail seed. If the terminal leaf is absent and two consecutive tail vertices are selected, they force the whole tail and there are at most two tail seeds. Otherwise the tail seeds are independent among the first 2q positions and number at most q. When q=0 the tail is a singleton. For every q>=0 the number of tail seeds is therefore at most q+1. Hence |S|<=m+q+1<=m+r+q-1.
These bounds prove the claimed exact value.

### Realization consequence

For a=2, c>b>=2, set r=b, m=c-b+1, q=d-c in F. This gives exactly (2,b,c,d), without restrictions on either positive gap c-b or nonnegative gap d-c.

For a=b=c=2 and d>=2, use the cycle C_(2d), source Proposition 3.2. For a=2, b=c>=3, d=b use K_(2,b), source Example 3.1, and for d=b+1 use H(b,3), source Proposition 3.6. (The latter is the complete bipartite graph K_(2,b) with an endpoint of a three-vertex path identified with one of its two small-side vertices.) All these graphs are connected.

The four parameters are additive under disjoint unions: ordinary closure acts componentwise; a set is ZIr iff all its component restrictions are ZIr, and maximal iff all restrictions are maximal. The corresponding minimal-forcing statements are likewise componentwise. Consequently for any a>=3, take a graph with tuple (2,2,c-b+2,d-b+2), which has just been constructed; disjoint-union a star of tuple (1,b-a+1,b-a+1,b-a+1) and a-3 isolated vertices. This gives exactly (a,b,c,d). The star may be K_2 when b=a.

For a=1, source Theorem 5.9 gives only paths and stars. Source Propositions 3.3 and Observation 3.4 compute the path values (P_1,P_2,P_3 all four parameters 1; P_4 tuple (1,1,2,2); P_(2d+1) tuple (1,1,2,d) for d>=2), while Example 3.1 gives all remaining star tuples (1,b,b,b). This proves the exact statement for a=1.

## Exceptional region: current evidence and next obligation

If a=2,b=c>=3,d>=b+2, disconnected graphs are impossible by additivity and the a=1 classification: a disconnected graph with zir=2 must be two components with zir=1, and equality of Z and upper Z requires equality on both components, in which case ZIR=Z. Thus the remaining question concerns connected well-forced graphs (Z=upper Z) with zir=2 and Z>=3.

The structured maximal-pair generator in [the checker](../sims/realization_pair_agent25.cpp) samples a prescribed two-chain closure C, adds only edges consistent with the chronological active intervals, adds boundary incidences only at chain terminals, and retains only exact maximal ZIr pairs whose closure is C. Across 1,750,000 attempts (250,000 at each n=8,...,14), 15,091 graphs passed the maximal-pair/closure and no-isolate filters; 1,358 of these had Z>=3 and Z=upper Z, and none had ZIR>=Z+2. A separate random-density search of 125,000 graphs at orders 8 through 12 found no such tuple, and a 4,000,000-attempt structured expansion at n=8,10,12,14 likewise found none (overlapping prefixes; not additive counts). The exact family checker gives all 169 tested F(m,r,q) at order <=22 as predicted. This evidence is not a classification proof.

A promising precise conjecture is that every well-forced graph with zir=2<Z satisfies ZIR<=Z+1. The proof may exploit the maximal pair S and its partial closure C: only the two chain terminals can touch the residual B; all vertices of B except at most four neighbors of terminal rows of residual degree exactly two have B-degree at most one, by [the width/residual-degree theorem](../../zero-forcing-irredundance-complexity/im-results/solution-size-fpt-agent25.md). For every x in B, one seed of S is forced by x and the other seed. If T is an inclusion-minimal subset of B with cl(C union T)=V, all T seeds are necessary in any forcing set R union T with R contained in C. Since S union T forces and T is nonempty, some seed of S is redundant by maximality, and the minimal conditional completion inside C has size <=1. In a well-forced graph all minimal conditional completions for this fixed T therefore have the same size, either zero or one, by uniformity of minimal forcing cardinality. Turning this structural restriction into a universal upper bound on ZIR remains open. See also Grood–Haas–Jacob–King–Nasserasr, [Well-forced graphs, arXiv:2312.14298v1](https://arxiv.org/html/2312.14298v1), Proposition 3.4 (long pendant paths preclude well-forcedness).

No verified solution-count increment. The newly proved region is unbounded in all four parameters; the outstanding slice is exact and not a vague generalization.
