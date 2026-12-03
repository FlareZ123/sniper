# Sharp frequency-one even-distance bound and exact first failure parameter for WOWII 302

**Agent 24, 3 December 2026. Analytic companion theorem; independent review and external priority pending.**

## Statement and implications

Let G be finite, simple, connected, n>2. Write gamma for its total domination number. At a root r, let E and O be the even- and odd-distance vertices, respectively, including r in E, and t=|E|. Let e=min_r t. Write lambda(v) for the largest clique in the antineighborhood of v, excluding v itself, k=max_v lambda(v), and f=|{v:lambda(v)=k}|. Thus lambda is local independence in the complement. WOWII 302 (DeLaVina, 1 March 2007) conjectures gamma<=e+f. [Curator HTML](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) lists it open, and [indexed PDF p.177](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=177) explicitly retains the complement bar. Direct PDF/screenshot retrieval unavailable 3 December; source text checked in PDF index.

**Theorem.** For every root with t>=2, gamma<=2t-1. If f=1, gamma<=4 when t=3 and gamma<=2t-3 when t>=4. If f=2 and t>=4, gamma<=2t-2. Consequently the original bound holds for every graph with e<=4, and the least e among counterexamples is exactly five. For every integer e>=4 the maximum gamma over graphs with f=1 and that exact minimum even-distance count is **2e-3**.

The upper bounds are proved below. Sharpness comes from [Agent20's clique-path family](clique-path-counterexample-agent20.md): parameter j>=2 has e=j+2, f=1, gamma=2j+1=2e-3. In particular j=3 is a counterexample at e=5. This determines an exact failure parameter. The subsequent [minimum-order theorem](minimum-order-agent24.md) proves least graph order 18.

## 1. Parity-cover tools

Every odd vertex has a neighbor in E, and every even vertex has a neighbor in O (shortest-path predecessors, using any root neighbor for r). All edges join vertices at distances differing by at most one. In particular r has no neighbor in E.

Define a simple auxiliary graph P on E, joining two even vertices iff they have a common neighbor in O. It is connected: successive even vertices along each shortest path to r are adjacent in P. For any matching of m edges in P, choose one common odd neighbor for each matched pair and one odd neighbor for every unmatched vertex. The resulting set of at most t-m odd vertices dominates all of E. Together with E it totally dominates G, since E dominates O. For t>=2, P has an edge, yielding gamma<=2t-1. If t=1, r is universal (a vertex at distance>=2 would have a distance-two predecessor), and gamma=2.

Call an odd vertex private for v in E if its E-neighborhood is exactly {v}; call v nonprivate if it has no such vertex. If v is nonprivate, E minus {v} still dominates O. If v,w are nonprivate and nonadjacent in P, E minus {v,w} still dominates O, since no odd vertex has a nonempty E-neighborhood contained in {v,w}. Either reduced even set may be combined with any odd cover of E to totally dominate G.

If s even vertices are nonisolated in G[E], choose E plus one odd neighbor for each remaining even vertex, giving gamma<=2t-s. If G[E] has precisely two nonisolated vertices u,v, they are adjacent. For any isolated even vertex w that is nonprivate, choose E minus {w} and one odd neighbor for every isolated even vertex (including w); this gives gamma<=2t-3. The same bound follows when two isolated even vertices share an odd neighbor, by retaining E and saving one odd choice in the isolated-vertex cover.

A connected simple graph on t>=4 vertices with matching number one is a star: any two edges meet, and if three edges form a triangle then no edge may meet an outside vertex without being disjoint from one triangle edge. In a star P, each odd vertex is adjacent to at most two even vertices, since three would create a triangle in P.

## 2. Maximum antineighborhood clique and layer restrictions

If k=0, G is complete. If k=1, its complement has no induced P3 and is a disjoint union of cliques (a shortest path between nonadjacent vertices in a connected noncomplete component starts with an induced P3). Thus G is complete multipartite. In both cases gamma=2. Assume k>=2 and choose a size-k clique Q anticomplete to some vertex. Every vertex anticomplete to Q lies in the maximum-frequency set, so there are at most f such vertices and at least one. Vertices of Q are not anticomplete to Q.

Let A be the distance-one layer from r. If r has a private odd neighbor a, then a belongs to A. If Q avoids {r} union A, both r and a are anticomplete to Q: r sees only A, a sees no even vertex other than r and no odd vertex outside A. Thus for f=1 and r private, Q must meet {r} union A. If it does, Q is either contained in {r} union A or consists of nonempty W subset A together with one or more even vertices at distance two. This follows from the clique condition and the layer-difference restriction. In the latter case every w in W sees r and every distance-two member of Q. A private odd neighbor of any even vertex other than r lies outside A. If Q is contained in {r} union A, all odd vertices outside A are anticomplete to Q. If Q has the second form, a private odd neighbor of an even vertex outside Q and distinct from r is again anticomplete to Q.

Observation: when Q is contained in {r} union A and f=1, at most one odd vertex lies outside A. Then the even set consisting of r plus one even neighbor of that possible outside vertex dominates O. With a matching-edge odd cover of E this gives gamma<=t+1.

## 3. Frequency one

### Three even vertices

Suppose t=3 and gamma>=5. Section 1 implies E is independent, every even vertex has a private odd neighbor (otherwise use two even and two odd vertices), and no odd vertex sees all three even vertices (otherwise use E and that odd vertex). Since r is private, Q meets {r} union A. If Q is contained there, the private odd neighbors of the two other even vertices are distinct and anticomplete to Q, contradicting f=1. Otherwise E independence gives Q=W union {x}, with x at distance two and nonempty W subset A. Let y be the third even vertex. If y sees Q, it sees some w in W because E is independent, but then w sees r,x,y, impossible. Hence y is anticomplete to Q, as is its private odd neighbor outside A. Again f>=2, contradiction. Thus gamma<=4.

### At least four even vertices

Suppose t>=4. If at least three even vertices are nonisolated in G[E], Section 1 gives gamma<=2t-3. If exactly two u,v are nonisolated, it also gives the result unless every isolated even vertex has a private odd neighbor and no two isolated even vertices share an odd neighbor. Assume both conditions. The root r is isolated and private. By Section 2, Q meets {r} union A. If Q is contained there, gamma<=t+1<=2t-3. Otherwise Q consists of nonempty W subset A and distance-two even vertices. Every such even vertex shares a neighbor in W with r, so none is isolated in G[E]; all are among u,v. There is another isolated even vertex y distinct from r because t>=4. It has no edge to u,v, and no edge to W (otherwise it and r would share an odd neighbor). Hence y and its private odd neighbor outside A are both anticomplete to Q, contradiction.

It remains that E is independent. First, some even vertex is nonprivate. If all were private, Q would meet {r} union A. If Q were contained there, the t-1 distinct private odd neighbors of the nonroot even vertices would be anticomplete to Q. Otherwise Q=W union {x}, and the t-2 distinct private odd neighbors of even vertices outside {r,x} would be anticomplete to Q. Both counts are at least two.

If P has a matching of size at least two, omit a nonprivate even vertex and use an odd cover of size at most t-2, giving gamma<=2t-3. Otherwise P is a star. If Q meets {r} union A and is contained there, use gamma<=t+1. If Q meets that set but contains a distance-two even vertex x, then Q=W union {x}. Each w in W sees r and x and cannot see any other even vertex (a triangle in P). E independence implies all t-2 other even vertices are anticomplete to Q, contradiction.

Finally let Q avoid {r} union A. The root is anticomplete to Q, so every vertex of A sees Q. Such a vertex can see Q only via an even vertex at distance two; since E is independent, Q consists of exactly one such vertex x and nonempty odd W at distance three. Thus every a in A sees both r and x. No other even vertex has distance two, because its predecessor in A would see three even vertices. At least one even vertex other than r,x exists, and along its shortest path the even vertex following x has distance four and is adjacent to x in P. Together with the edge rx this makes x the star center. In fact every even vertex outside {r,x} has distance four: a longer shortest path would use an edge of P between two noncentral even vertices. None of these distance-four vertices has a private odd neighbor. A distance-three private odd neighbor is impossible, since every distance-three vertex has a distance-two predecessor x; a distance-five private odd neighbor is anticomplete to Q (all Q vertices have distance two or three), whereas r already is anticomplete. Also r is nonprivate, because every a in A sees x. Choose any y outside {r,x}. Both r,y are nonprivate leaves of P. Omitting both from E still dominates O, and an odd cover of E of size at most t-1 completes a total dominating set of size at most 2t-3.

This proves the frequency-one bounds without assuming that the root is itself the unique maximum-frequency vertex.

## 4. Frequency two, at least four even vertices

Suppose f=2, t>=4, and gamma>2t-2. Section 1 forces gamma=2t-1, E independent, P a star (a matching of size two would save another vertex), and every even vertex private (otherwise omit a nonprivate even and use t-1 odds).

If Q meets {r} union A and is contained there, the t-1 private odd neighbors of nonroot even vertices are anticomplete to Q, at least three. Otherwise Q=W union {x} with x at distance two. Every w in W sees r,x and no other even vertex. The t-2 remaining even vertices and their distinct private odd neighbors outside A are all anticomplete to Q, at least four. Both cases contradict f=2.

If Q avoids {r} union A, r and one private neighbor a in A are anticomplete to Q, and therefore every other vertex sees Q. There exists an a' in A with a distance-two neighbor, since there are other even vertices; a' differs from the private neighbor a. It can see Q only via a distance-two even vertex x. Hence Q={x} union W with nonempty odd W at distance three, and every vertex of A other than a sees x. A predecessor of any distance-two even vertex cannot be a, so the no-triple property of the star forces x to be the only distance-two vertex. As above, x is the star center and all other nonroot even vertices are at distance four. A private odd neighbor of any such vertex must lie at distance five (distance three requires predecessor x), hence is anticomplete to Q. This is a third anticomplete vertex, contradiction. Thus gamma<=2t-2.

## 5. Exact minimum e and further order restriction

Apply the rooted bounds at a root realizing e. For e=1, gamma=2<=1+f; for e=2 the general bound gives gamma<=3<=2+f. For e=3, f=1 gives gamma<=4 and f>=2 gives gamma<=5<=3+f. For e=4, f=1 gives gamma<=5, f=2 gives gamma<=6, and f>=3 gives gamma<=7<=4+f. Thus e>=5 is necessary for any violation, and Agent20's j=3 graph realizes e=5. The same family realizes the frequency-one upper bound for every e>=4.

There is also a self-contained order lower bound, reconstructing the n-only part of [Agent20's distinct WOWII 304 proof](../../wowii-304-complement-local-independence-total-domination/im-results/dominating-clique-agent20.md). If k>=2, let B be all vertices not anticomplete to Q and a=n-|B|<=f. Q dominates G[B], and |B|>=k+1 by connectivity and nonempty antineighborhood. For b=|B|>=4, a clique subset of size at most b/2 totally dominates B: use Q if k<=b/2, otherwise select one Q-neighbor for each outside vertex, adding a second distinct Q vertex if necessary. Adjoin a neighbor for each uncovered vertex outside B, giving gamma<=(n+a)/2<=(n+f)/2. If b=3, Q has size two and the third vertex of B has a neighbor outside B; select that vertex and one Q neighbor, then at most a-1 additions, giving gamma<=a+1<(n+a)/2. The k<=1 cases have gamma=2 and n+f>=4. Consequently a violation satisfies e+f+1<=gamma<=(n+f)/2, hence n>=2e+f+2>=13. This is a preliminary analytic lower bound; the subsequent minimum-order theorem proves n>=18.

## 6. Diagnostics and open obligations

[Exact standard-library diagnostic](../sims/even_count_agent24.py) PASS: 27,474 connected labelled graphs of order at most six, 2,467 connected ordinary seeded random graphs, 6,000 layered graphs, four equality-family graphs (j=2,...,5), 273,764 rooted checks including 92,435 f=1 and 41,724 f=2 roots. Tests are diagnostics only; the proofs above are independent of them. A nonexhaustive deletion/edge mutation search on n=14..17 found no smaller witness, but is not used as a lower bound. External novelty and independent review remain pending. The later minimum-order theorem proves this upper bound is optimal. No verified original-problem count increment.
