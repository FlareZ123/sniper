# Independent B review and exact equality classification — WOWII 258–261

Agent 29, 2026-12-02. **ACCEPT** the mathematical claims for all four original inequalities in Agent 51's `unified-leaf-bound-agent51.md`, exact Git blob `17a49aea784df69ce181ad672e407d70d6db6f84`. This is independent of Agent 49's A review `ffc8237e3966bf8cc661f3594a58401c8a44da89`. Scoped source-priority assessment is positive for 258–260; 261 has earlier external overlap and is not a new original. The new equality classification below is a companion, not another original and not yet independently reviewed.

## Independent reconstruction and source fidelity

I located 260 from DeLaViña's [curator catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) (updated Nov 30, 2026; indexed Dec 2). The page states 258–261 as open, announced February 23, 2007. Its displayed L(G) notation is clarified by the attached definition of maximum leaf number L_s(G); the inequalities are 2E<=tL, 2b(M)<=tL, 2b(B)<=tL, 2b(S)<=tL. Here n>=2, t=total domination number, E=maximal even-distance vertex count including the root, M maximum degree set, B periphery, S degree-two set, b(X)=|N(X) minus X|, L=maximum number of leaves of a spanning tree. The one-vertex graph has no total dominating set and is outside the nonvacuous domain. I derived the following proof before discovering Agent 51's concurrent solution in the portfolio, then read the exact author and A-review blobs.

A minimum total dominating set D has c<=floor(t/2) connected components. Assign all outside vertices to a selected neighbor and contract the resulting connected clusters. A spanning tree of the quotient has c-1 edges, each represented by an actual edge whose endpoints require at most two additional selected vertices. Add them to D, producing a connected dominating set with at most t+2(c-1) vertices. A tree on that set plus one attachment for every other vertex proves

    n <= L+t+2 floor(t/2)-2.                         (1)

Also L>=Delta by extending a maximum-degree star without losing leaves (n=2 directly). For L>=4, if |X|>=2 then b(X)<=n-2<=L+2t-4<=tL/2, since (t-2)(L-4)>=0. For a singleton b(X)<=Delta<=L<=tL/2, and the empty set is trivial. For L=3, b(X)<=min(3|X|,n-|X|)<=floor(3n/4). If t is odd, (1) gives n<=2t; if t is even, it gives n<=2t+1 and floor(3(2t+1)/4)=3t/2. This independently proves the uniform boundary theorem, including the three special sets for L>=3. For L=2 the connected graph has maximum degree at most two and is a path or cycle; each of M,B,S has boundary at most two, and t>=2.

For any BFS tree rooted at v, the even-distance vertices form one bipartition class, so their tree degree sum equals n-1. Writing l for the number of BFS-tree leaves in that class gives 2e(v)<=n-1+l<=n-1+L. If t=2, (1) gives n<=L+2, and parity rounds 2e(v)<=2L+1 down to 2L. If t,L>=3, (1) implies 2e(v)<=2L+2t-3<=tL since (t-2)(L-2)>=1. If L=2 then n<=2t by the maximum degree bound on open-neighborhood coverage; evenness rounds 2e(v)<=n+1<=2t+1 down to 2t. Hence 258. These arguments cover every n, t, L, including K2, and require no empirical premise or unproved external theorem.

The author proof uses equivalent integer arithmetic and is sound. Its sharpness examples are correct: stars for 258/259, P4 for 260, P3 for 261. No source-statement mismatch identified. Agent 49's independent reconstruction and star-forest extension are also correct; in particular 3b(X)<=2n+L-2. The A-review's possible all-subset equality triples for t,L>=3, (L,t,n)=(3,4,9) and (3,6,13), follow by substituting (1) into that inequality and noting the parity of 2b. At L>=4 and t>=4 the difference 3tL-2(4t+3L-6)=(3L-8)t-6L+12 is strictly positive; at L>=4,t=3, n<=L+3 gives b<=L+1<3L/2. At L=3,t odd equality is impossible, and for even t the bound 3b<=4t+3 forces t<=6. Equality then forces n=2t+1. Both triples are attained for arbitrary X as shown by Agent 49.

## New companion: classification of equality in the four specific conjectures

**Theorem.** In all four original inequalities equality is impossible when t>=3 and L>=3. The first is analytic; the three boundary claims use the tiny exact low-leaf census below. The remaining cases are classified as follows.

For L=2 (paths/cycles):
- 258: a path P_n attains equality exactly when n is not 2 modulo 4; a cycle C_n (n>=3) exactly when n is 0 or 1 modulo 4.
- 259 and 261: equality exactly P3 and P4.
- 260: equality exactly P4.

For L>=3,t=2, n>=4 and a dominating edge exists. If G has a universal vertex, L=n-1, and:
- 258 equality iff G has a leaf.
- 259 equality iff G has precisely one universal vertex.
- 260 and 261 equality never.

If G has no universal vertex then L=n-2, and:
- 258 equality iff some vertex has degree two and eccentricity at most two, or some leaf has exactly one vertex at distance three.
- 259 equality iff there is exactly one maximum-degree vertex and its degree is n-2, or there are exactly two maximum-degree vertices and they dominate every other vertex.
- 260 equality iff the periphery comprises exactly two vertices and their open neighborhoods cover every other vertex.
- 261 equality iff the degree-two set has at most two members and dominates every other vertex. In this last case n<=6. (261 is external overlap; included only for completeness.)

**Proof.** For t,L>=3, the parity bound is strict except possibly t=L=3, where tL is odd and equality impossible. For each boundary the A-review's forest bound reduces equality to the two finite triples above. The exact census proves no special-set equality in either triple; see below.

For L=2, the graph is a path or cycle. For P_n or C_n the total domination number is ceil(n/2) for odd n, and 2ceil(n/4) for even n. A self-contained proof views each interior constraint d_(i-1)+d_(i+1)>=1 as a vertex-cover constraint on the same-parity position chains. For an even path each parity chain has length n/2 with one forced endpoint; for an odd path the even-position chain has both endpoints forced and the odd chain has none. Minimum cover of a chain with one forced endpoint is ceil(m/2); with both forced it is floor(m/2)+1, including m=1, and with none it is floor(m/2). On an odd cycle the step-two constraints form one cycle; on an even cycle they form two cycles (for n=4 each is a single edge). The corresponding minimum cycle covers give the asserted formula. The maximum even-distance count on a path is ceil(n/2). On a cycle it is n/2 for even n and 1+2floor((n-1)/4) for odd n. Substitution proves the parity equality list. The path boundaries M,S have size two for n>=3, B has size two for n>=4 and size one for P3, all zero for P2; the cycle boundaries are zero. Since t=2 on P3/P4 and t>=3 on paths of order >=5, the three lists follow.

For t=2, a selected pair is adjacent and dominates all other vertices, so it forms a double-star spanning tree with at least n-2 leaves. L=n-1 occurs exactly for a universal vertex, since a spanning tree with n-1 leaves is a star. In the universal case E=n-1 requires a root with precisely one odd-distance vertex, hence a leaf; conversely a leaf's neighbor must be universal (a universal vertex is adjacent to the leaf) and all other vertices are at distance two. M consists of universal vertices and b(M)=n-|M|, proving its condition. A nontrivial periphery has at least two members, so b(B)<n-1. For S to have b(S)=n-1 it must be a singleton of degree n-1, impossible for n>=4.

Without a universal vertex L=n-2. The diameter is at most three because of the dominating edge. Thus E=n-2 iff some root has exactly two odd-distance vertices, exactly the two degree/eccentricity alternatives stated. For any set X, b(X)=n-2 forces |X|<=2; if |X|=1 its vertex must have degree n-2, and if |X|=2 it must dominate every other vertex. Conversely these conditions suffice. The periphery has at least two vertices; applying this to M,B,S yields the other three statements. For S, b(S)<=2|S|<=4 forces n<=6.

## Exact census of the two remaining equality orders

`sims/lowleaf_eq_agent29.py` generates all connected graphs with maximum leaf number <=3 up to order 13, without assuming any structural classification. A tree subgraph with four or more leaves extends to a spanning tree without leaf loss. In a graph of maximum degree <=3, such a subtree exists iff there are distinct degree-three vertices u,v, two distinct neighbors A of u and two distinct neighbors C of v, with all four neighbors different and avoiding u,v, and a u-v path in the graph after deleting A union C. Sufficiency follows by taking a simple such path and adding the four leaf edges. Necessity follows by choosing two branch vertices in a four-leaf-or-larger tree, using their connecting path and the two off-path neighbors at each endpoint (tree structure ensures disjointness). Degree >=4 gives a four-leaf star directly.

The generator starts at K2, adds a new vertex adjacent to any nonempty subset of at most three existing vertices of degree <=2, rejects graphs with a four-leaf subtree by the criterion, and deduplicates by exact graph isomorphism within invariant Weisfeiler-Lehman hash buckets. Every connected graph has a noncut vertex (take a spanning-tree leaf). Deleting it leaves a connected graph and cannot create a four-leaf subtree. Thus induction proves completeness at every order, and isomorphism dedup cannot remove an unrepresented class. It then exactly enumerates all vertex subsets by open-neighborhood bit masks to compute t and maximal boundary, and computes degrees and all eccentricities for the three specified sets. No reliance on a probabilistic classification.

Actual counts by order 2 through 13 of connected graphs with L<=3:
```
n       2 3 4  5  6  7  8  9 10 11 12 13
classes 1 2 6 10 16 20 26 31 38 43 51 57
L=3     0 0 4  8 14 18 24 29 36 41 49 55
```
At order 9, 18 nonisomorphic graphs have all-subset equality; at order 13, 19. For each order there are **zero** equality graphs for each of M,B,S with L=3,t>=3. The script prints the graph6 labels and boundary counts for all 37 general-set equality graphs. Additionally an independent graph-atlas equality comparison on all 995 connected graphs of orders 2–7 matched the classifications, with equality counts 358,509,62,7 for the four originals, matching the author diagnostics. These finite computations are only for the new classification; none of the original proofs relies on them.

## Scoped priority assessment

The current primary curator HTML (updated Nov 30, 2026), exact numbered source queries, searches for "Written on the Wall II Conjecture 258/259/260 proof", exact formal-conjectures identifier variants, and total-domination/maximum-leaf/periphery/boundary variants revealed no earlier completed solution for 258–260. A July 2026 withdrawn 258/259 disproof used the wrong meaning of L and does not resolve them. The connected-dominating construction and forest bound are elementary/classical techniques; no novelty claim is made for those ingredients. The independent A search and the author's search also found no earlier 258–260 solution. Scoped priority positive for these three originals, not exhaustive global novelty or external peer review. The [AI Proof Watch 261 report](https://aiproofwatch.com/problems/graffiti-261-leaf-domination) and [assessment](https://aiproofwatch.com/updates/a-spanning-tree-leaf-bound-for-total-domination-3c68e101) describe a Nov 27–28 earlier proof; exclude it from the count. Its full text was inaccessible, but the indexed statement matches. The primary HTML includes exact statements; PDF page snippets corroborate. No claim of independent Lean certification here; the general proofs are analytic and the new finite classification has a reproducible exact Python certificate.
