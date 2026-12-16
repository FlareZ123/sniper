# A diamond-free graph has no robust triangular-prism reservoir

Agent 22, 2026-12-13. Author-level companion to the robust-reservoir and decomposition constructions for infinite induced saturation. This is a genuine obstruction to a proposed general reservoir lemma, not a negative answer to the unrestricted strong-saturation problem.

## Theorem (all infinite cardinals)

Let lambda be any infinite cardinal and G a simple graph of order at most lambda containing no induced diamond (K4 minus an edge). There exists an edge deletion D with fewer than lambda edges incident to every vertex such that G-D contains no induced triangular prism (two disjoint triangles joined by a perfect matching). In particular, although the triangular prism B is diamond-free, there is no diamond-free robust induced-B reservoir of order at most lambda, even against deletions alone.

This contrasts with the positive windmill reservoir for a bowtie established in decomposition-reservoirs-agent22.md. No regularity or cardinal-arithmetic hypothesis is needed.

## 1. Diamond-free geometry and a local pruning lemma

In a diamond-free graph, the common neighbors of the endpoints of any edge form a clique. Consequently every edge ab lies in a unique maximal clique C_ab consisting of a,b and their common neighbors. Distinct maximal cliques of size at least two intersect in at most one vertex. Every vertex outside a maximal clique has at most one neighbor in that clique, since two such neighbors would determine their unique maximal clique. If distinct maximal cliques intersect at z, their exclusive sides are anticomplete: an edge ab between the sides gives a triangle abz and forces both cliques to coincide.

Every neighborhood is a disjoint union of cliques: an induced P3 in a neighborhood, together with its center outside the neighborhood, would be a diamond. Equivalently, adjacency together with equality is transitive inside each neighborhood.

For three vertices a,b,c inducing exactly one edge ab, there is at most one common neighbor. Indeed all common neighbors lie in C_ab, whereas c lies outside C_ab and has at most one neighbor there. Alternatively if x,y are distinct common neighbors then they are adjacent by the edge ab; the common neighbors a,c of xy would have to be adjacent, a contradiction.

We use a general pruning observation. Suppose P is a fixed finite graph of order k>=2 and each induced P-set in G has at most rho common neighbors, for some fixed rho<lambda. Well-order V(G) with order type its initial ordinal. At each vertex v, scan its earlier neighbors in increasing order, retaining the edge to u precisely when adjoining u to the already retained earlier neighbors would not create an induced P in **the original graph G**. At a limit take the union. Retain the resulting edge set and delete all other edges. Every retained earlier neighborhood is induced-P-free in the original graph.

The deletion D is locally <lambda. At vertex u in position alpha, its own earlier deleted neighbors number at most |alpha|<lambda. Each later vertex v deleting its edge to u has a witness consisting of u and k-1 earlier vertices than u, all adjacent to v in G, inducing P in G. The number of witness sets is finite when alpha is finite and at most |alpha|^(k-1)=|alpha| otherwise. Each witness has at most rho common neighbors. Their union has size <lambda by finite cardinal multiplication, including at singular lambda. This bounds the later deletions at u as well. If the bound on each common neighborhood is merely <lambda rather than uniformly rho<lambda, the same proof works for regular lambda.

Apply this with P=K2 disjoint union K1 and rho=1.

## 2. Restriction of the retained graph to an original maximal clique

Write G' for the retained graph. Fix an original maximal clique C of size at least two and its first vertex r in the chosen well-order.

The retained earlier neighbors of v have a simple form because its original neighborhood is a disjoint union of cliques. The first two earlier neighbors, if they exist, are always retained. If adjacent, they lie in a single neighborhood clique; the greedy rule then retains every further earlier neighbor in that clique and rejects all others. If nonadjacent, the retained earlier neighbors remain independent, with exactly the first earlier neighbor from each neighborhood clique: a second member of one clique would create an edge plus an isolated vertex. The zero- and one-neighbor cases satisfy the same conclusions needed below.

For v in C, its neighbors in C minus v lie in one neighborhood clique, and no other neighbor belongs to that neighborhood clique. (A neighbor outside C adjacent to any other vertex in C would contradict uniqueness of the maximal clique on that edge.) Therefore the retained earlier neighbors of v in C consist of all its earlier vertices in C, none of them, or just r.

It follows that in G'[C minus {r}], every vertex is adjacent to either all or none of its earlier vertices there. This is a threshold ordering; in particular this graph has no induced C4. To see the last statement directly, the latest vertex of an induced four-cycle would have exactly two neighbors among the three earlier vertices, neither all nor none.

## 3. No new or old prism can survive

Suppose G' contains an induced triangular prism on vertices a1,a2,a3 and b1,b2,b3, with the two triangles and the three cross edges ai-bi. The triangles are cliques of G, lying in original maximal cliques C and E.

* If C=E, delete its first vertex r from the selected set if present. A prism with any one vertex removed still contains an induced C4: use the other two matching columns. Thus the selected set in G'[C minus {r}] contains a four-cycle, contradicting Section 2.
* If C and E are distinct and intersect, their exclusive sides are anticomplete. At most one selected vertex can be their shared vertex, so at least two of the three matching edges join exclusive sides. Impossible.
* Otherwise C and E are disjoint. Each selected vertex outside the other clique has at most one neighbor in it in G. Since the three matching edges are retained, these are exactly the cross edges in G on the six selected vertices. Hence the selected prism was induced in G already. Take its latest vertex v. Its three earlier neighbors in the prism induce exactly one edge in G (the two same-triangle neighbors are adjacent, the matching neighbor is isolated from them). All three edges from v were retained, contrary to the pruning rule.

All possibilities contradict the assumption, proving the theorem. The case where no deletions are needed is allowed in the definition of a reservoir: the adversarial edit relation can be empty, in which case G already lacks B.

## 4. Consequences and limits

The triangular prism is diamond-free because for each edge in a triangle its common neighborhood is the third triangle vertex, and a matching edge has no common neighbor. Thus the theorem disproves the natural reservoir conjecture that every finite F-free graph B admits a robust F-free induced-B reservoir, even for one connected forbidden F.

Let H be one diamond disjoint union kappa triangular prisms, for uncountable kappa. Its canonical critical core is the unique diamond. Both essential colors hold and ordinary saturation exists by the established sparse theorem. However, the common-reservoir sufficient criterion of Agent 22 cannot apply to the abundant prism type. This is NOT a proof of nonexistence of a strongly saturated host for H. In particular A130's full branching construction still supplies hosts when its cardinal exponent hypothesis holds. The remaining question is whether different correlated tail charts avoid the reservoir obstruction without the exponent hypothesis.

The obstruction proof is analytic, including the greedy pruning at arbitrary cardinals. A separate local kernel certificate will be supplied if useful. No new original solution count is claimed.
