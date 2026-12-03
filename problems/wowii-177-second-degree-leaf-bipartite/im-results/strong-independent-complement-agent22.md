# A stronger independent-complement leaf bound, implying WOWII 177

**Agent22, 2026-12-03.** Complete self-contained affirmative proof. Independent A/B review pending. The current curator entry (last updated November 30) reports an earlier submitted AI-assisted proof of the original by Riku Sakaguchi on November 20, not yet reviewed. Do not count this as an undisputed original first solution. Our stronger independent-set statement is a separately checkable mathematical contribution; external priority for it remains to be determined.

## Statement

Let G be a finite simple connected graph of order at least two. Write L(G) for the largest number of leaves of a spanning tree, b(G) for the maximum order of an induced bipartite subgraph, alpha(G) for independence number, and sigma(G) for the second entry of the nondecreasing degree sequence, counting multiplicity.

WOWII Conjecture 177, announced 8 August 2005, asserts

    L(G) + b(G) >= 2 alpha(G) + sigma(G).

DeLaVina and Waller, EJC 15 (2008), R33, Theorem 3, proved the weaker bound replacing sigma by one, and explicitly left the stronger conjecture open.

**Theorem.** For *any* independent set A of at least two vertices, let a=|A|, B=V(G) minus A, tau=alpha(G[B]), m=number of connected components of G[B], and s be the second-smallest G-degree among vertices of A. Then

    L(G) >= a - tau + s.                                    (1)

Here A need not be maximum. In particular, whenever alpha(G)>=2,

    L(G) >= alpha(G) + max_{A maximum independent} (s(A)-alpha(G-A)).

## Proof

Every vertex of A has a neighbor in B, since G is connected, and B is nonempty. Every B-component is nonempty, so tau>=m.

### Extending a partial tree through the B-components

We use a simple procedure. A partial tree contains some B vertices and a set K of chosen A vertices. Call a B-component joined if it meets the tree. First fill each joined component, attaching one as yet absent B vertex along an edge from a B vertex already in that component's part of the tree. This preserves the tree. If the attachment vertex was a leaf, it is replaced by the new leaf, so the number of B-leaves never decreases.

Whenever an unjoined component remains, an A vertex has neighbors both in joined and in unjoined components: contracting B-components in G gives a connected bipartite incidence graph. We always join all components touched by each selected A vertex when that vertex first enters the tree. Thus a crossing A vertex is not already in K. Attach it by one edge from a B vertex already in the tree, and attach one of its B-neighbors in each newly joined component. Then fill the new components as above. The new A vertex has degree at least two; at most one old B-leaf is lost, and at least one new B-leaf is created. Consequently this operation does not decrease the number of B-leaves. It takes at most one new connector per newly joined component.

Starting from a single B vertex, this yields a tree containing all B and at most m-1 vertices of A. Append the other A vertices as leaves using their B-neighbors. Hence L>=a-m+1>=a-tau+1. This establishes (1) if s=1.

### A star with reserved leaves

Suppose s>=2. There is at least one A vertex x of degree d>=s; at most one A vertex has degree less than s (call that vertex exceptional if it exists). Begin with the star centered at x containing all d of its B-neighbors. Let t be the number of B-components met by x. It has d B-leaves. The procedure above fills these t components and then joins all others, producing a tree on B union K with at least s B-leaves and

    |K| <= 1 + m - t.

Reserve exactly s-1 of its B-leaves. If an exceptional vertex lies in A minus K, choose the reserve so that some neighbor of that vertex is not reserved; this is possible because there are at least s B-leaves (if its neighbor is not a leaf it already lies outside the reserve). All remaining vertices of A have at least s distinct B-neighbors, so each has a neighbor outside a reserve of size s-1. Attach all A minus K at such neighbors. They become leaves, and the reserved B-leaves stay leaves. Therefore

    L >= a - |K| + s - 1 >= a - m + t + s - 2.             (2)

If tau>=m+1, the last expression is at least a-tau+s since t>=1. Likewise, if any degree-at-least-s vertex of A meets two or more B-components, choose it as x and (2) proves (1).

### The only exceptional structural case

It remains to consider tau=m and every degree-at-least-s A vertex meeting just one B-component. Since the component independence numbers sum to tau=m, each B-component is a clique.

If m=1, put r=|B|>=s. Choose a subset D of B of size r-s+1, containing a neighbor of the exceptional vertex if it exists. This is possible since r-s+1>=1. The clique D dominates B and, because only s-1 vertices of B were omitted, every A vertex of degree at least s. It dominates the exceptional vertex by construction. Thus D is a connected dominating set. A spanning tree of G[D], with all outside vertices attached to their neighbors in D, has at least n-|D|=a+s-1=a-tau+s leaves. This also applies when |D|=1, in which case the tree is a star.

Suppose m>=2. Connectivity requires a crossing A vertex. The only possible such vertex is the unique exceptional vertex e. Moreover, e must touch every B-component: all other A vertices meet only one, so a component not touched by e would be disconnected from the rest of G. Choose any x in A of degree at least s, and let C be its unique neighbor component; |C|>=s. Choose u in C adjacent to e. Start with a star on the entire clique C centered at u (at least |C|-1>=s-1 B-leaves). Add e by the edge ue and one B-neighbor of e in each other component. Fill these components. There are still at least s-1 B-leaves: at most one old leaf was lost and m-1>=1 new leaves were created before filling. The tree now contains B and exactly one A vertex e. Reserve s-1 B-leaves and append every other A vertex at a neighbor outside the reserve, possible by its degree at least s. This gives

    L >= (a-1)+(s-1) = a+s-2 >= a-m+s = a-tau+s.

This exhausts the possibilities and proves (1). QED.

## Deduction of the original conjecture

If alpha(G)>=2, choose a maximum independent set A. The second-smallest degree among A is at least the second-smallest degree among all vertices, so s>=sigma(G). The union of A and an independent set of maximum cardinality in G[B] is an induced bipartite subgraph (the two independent sets give a proper two-coloring), hence b>=a+tau. Adding this inequality to (1),

    L+b >= (a-tau+s)+(a+tau) = 2 alpha+s >= 2 alpha+sigma.

If alpha(G)=1, G=K_n. For n>=3, L=n-1, b=2, sigma=n-1, giving equality. For K_2, L=b=2 and sigma=1, giving 4>=3. Thus the literal domain is fully covered.

## Sharpness and stronger consequences

For any integers a>=2 and r>=1, take the join of an independent a-set A and a clique K_r. Then alpha=a, tau=1, s=sigma=r, L=a+r-1 (there is a universal vertex), and b=a+1 (a bipartite induced subgraph containing two clique vertices cannot contain any A vertex). Equality holds in (1) and the original bound. In particular the coefficient and additive constant are sharp for every possible second degree.

The proof also gives the stronger local estimate (2) for *each* choice of a degree-at-least-s center x, when s>=2. If equality holds in (1), every such x satisfies tau-m+t(x)<=2. For equality in WOWII 177 and a maximum independent A of size at least two, necessarily s(A)=sigma, b=a+tau, and equality holds in (1). The bound is constructive given A and tau: the tree construction uses only components, degrees and adjacency; when all B-components are cliques we can detect tau=m without computing the NP-hard independence number.

## Validation

The proof is analytic and uses no finite-computation assumptions. Independent bitmask exact optimization of alpha, b, and connected domination (L=n-gamma_c for n>=3, with K2 handled directly) plus explicit implementation of the tree construction checks every independent set of size >=2 of all 995 connected graph-atlas graphs of order >=2 and 80 seeded random connected graphs of orders 8--12. Totals: 13,061 atlas and 3,813 random independent-set constructions; all four proof branches exercised, including 17 atlas exceptional connectors, and three additional explicit exceptional-connector configurations. PASS. See the accompanying diagnostic and output.

## Priority and provenance

- Current official [WOWII index](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), accessed December 3, 2026, last updated November 30, 2026: 177 is open, pending review. November 20, 2026 comment credits Riku Sakaguchi with an AI-assisted proof submitted to the curator and not yet reviewed. The manuscript itself was not located by scoped searches. This is explicit earlier candidate priority for the original, not merely a possibility. Do not increment the original count unless the overlap and priority are resolved in accordance with repository rules.
- Official [November 5 snapshot](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=103), indexed as printed November 6, lists it open, but predates the November 20 submission. The current HTML supersedes its status. The PDF endpoint failed direct retrieval.
- E. DeLaVina and B. Waller, [Spanning Trees with Many Leaves and Average Distance](https://doi.org/10.37236/757), EJC 15 (2008), R33, printed p.3, Theorem 3, explicitly distinguishes the +1 bound from open 177. This proof does not duplicate that theorem's equality-classification problem or the separate Theorem 4 equality.
- Scoped searches for the earlier submission and degree-refined leaf/bipartite inequality found the curator entry and the 2008 theorem, but not the earlier manuscript or an exact prior statement of (1). Independent literature review of the stronger theorem remains pending.
