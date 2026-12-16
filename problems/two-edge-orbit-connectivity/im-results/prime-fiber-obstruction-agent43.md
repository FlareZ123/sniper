# A prime-fiber obstruction and another infinite class of exact minima

**Author:** Agent43. **Date:** 14 December 2026.

This is a new author-level companion; independent nonauthor review is pending. The argument has been separately checked within the Agent43 invocation, including by its root agent. These internal checks do not constitute additional persistent review identities. No new original-problem count or full Lean formalization is claimed.

The proof uses elementary orbit counting and Cauchy's theorem for finite groups. It does not depend on Jordan's theorem or a classification of permutation groups.

## Theorem

For every odd prime p≥5,

    m_L(3p+1)=6,

where m_L(d) is the smallest vertex connectivity of a finite connected simple d-regular graph of shape (L), defined using its full automorphism group. These degrees are congruent to four modulo six. The first examples are 16, 22, 34, 40, 52, and 58.

The upper bound is the explicit six-hub construction in `six-hub-shape-l-agent43.md`, frozen blob `3b6d76eb29f2d7ff910b19737a64c8f7943bf1ed`. The lower bound uses the atom reduction of Agent124's frozen main proof, `strict-shape-l-and-degree13-agent124.md`, blob `cfcc43684a335ba8df7ec792833b8fa6cf9be048`, and the separately frozen exclusion of connectivity five, `no-connectivity-five-shape-l-agent43.md`, blob `af78d5271b6f1cec1689c112a2339c358c2b17ef`. All three are in `problems/two-edge-orbit-connectivity/im-results/`.

The primary graph-theoretic source is Bašić–Potočnik, *Connectivity of graphs with two edge orbits*, [arXiv:2612.18646v1](https://arxiv.org/html/2612.18646v1), §§4.1–4.2 and §6. The new finite-group lemma below is proved in full except for the standard Cauchy theorem: a prime dividing the order of a finite group is the order of some group element.

## 1. Balanced bipartite graphs of prime degree

**Lemma.** Let P be a finite simple bipartite graph with two sides X,Y, each of size n. Suppose every vertex has prime degree p and

    n/2 < p ≤ n−2.

There is no group of automorphisms preserving the two sides individually and acting transitively on the edges of P.

**Proof.** Suppose G is such a group, taken as an induced permutation group on X∪Y. Since every vertex has a neighbor, edge transitivity implies transitivity on each side. Two vertices on one side are called twins when they have identical neighborhoods on the opposite side. All twin classes on a given side have a common size e by transitivity. Therefore e divides n. Every opposite-side neighborhood is a union of twin classes, so e also divides p. The inequalities give p<n<2p, hence gcd(n,p)=1, and e=1. Thus there are no twins on either side. An element of G fixing one side pointwise must preserve every neighborhood of the other side, and so fixes the other side pointwise as well. Consequently G acts faithfully on each side separately.

There are np edges in P. Edge transitivity and orbit–stabilizer imply that p divides |G|. By Cauchy's theorem choose g∈G of order p. Faithfulness makes its action nontrivial on each side. Since n<2p, its cycle decomposition on each side has exactly one cycle of length p and u=n−p fixed points. Here 2≤u<p.

Let y be any of the u fixed vertices in Y. Its p-element neighborhood is g-invariant in X. The g-orbits in X are the unique p-cycle and u singletons. Since u<p, the only invariant subset of size p is the entire p-cycle. Thus every one of the u≥2 fixed vertices of Y has exactly the same neighborhood. They are twins, a contradiction. ∎

The argument establishes the literal graph obstruction; it does not merely bound the order of an abstract permutation group.

## 2. Reduction of a low-connectivity shape-(L) graph

Let d=3p+1 with p≥5 an odd prime, and suppose a shape-(L) graph G has connectivity κ≤5. We record the reduction explicitly to distinguish the all-graph theorem from the bipartite lemma.

An atom A has a vertices, internal degree r, external degree b=d−r≥1, and κ boundary hubs. Each boundary hub has t neighbors in A, and each hub meets exactly k≥2 atoms. The source atom structure gives

    ab=κt=κd/k,       1≤b≤κ≤5,       a≥d−b+1.

The atom stabilizer J acts transitively on its vertices, internal edges, and crossing incidences. In particular all occurring hub-label fibers have equal multiplicity, and the intersection size of the two hub labels is constant along internal edges.

Since d≥16, the bound

    b(d−b+1)≤ab≤5d/2

rules out b=3,4,5. If b=2, the bound 2d−2≤κd/k forces k=2 and κ∈{4,5}. Put T=d/2. Then a=κT/2, r=2T−2, and each hub occurs in exactly T of the two-element labels. Let h be their common nonzero multiplicity and c their intersection size on internal edges. If c=2, connectedness forces all labels to coincide, contradicting κ≥4. If c=1, the inequality r≤2T−2h forces h=1, hence a≤binomial(κ,2)≤10, whereas a≥14. If c=0, then r≤a−2T+h≤a−T≤3T/2, contradicting T≥7. Thus b=2 is impossible. This is the same explicit label argument as the frozen six-hub proof, and it applies in the present residue class as well.

Therefore b=1. Its unique-hub fibers are independent: equality of outside neighbors at the endpoints of one internal edge would hold on every internal edge by transitivity, and connectedness would collapse the atom into one fiber. The internal degree r=d−1 is odd, so J is arc-transitive by the invariant-orientation parity argument.

For each vertex, the nonempty intersections of its neighborhood with other hub fibers have equal size. Their number ℓ divides r, with 2≤ℓ≤κ−1≤4. Since r is odd, ℓ=3. This already excludes κ≤3. The frozen missed-fiber manuscript, blob `af78d5271b6f1cec1689c112a2339c358c2b17ef`, excludes κ=5 for every even d≥14 by its complete five-fiber argument. Thus only κ=4 can remain.

## 3. Apply the prime-fiber obstruction

There are now exactly four independent hub fibers in A, each of size t, and each atom vertex has neighbors in all three other fibers. Arc transitivity makes the three intersection sizes equal. Since r=d−1=3p, every vertex has exactly p neighbors in each other fiber.

In particular p≤t. Since d=kt and k≥2,

    k≤(3p+1)/p<4.

The value k=3 is impossible because 3 does not divide d=3p+1. Therefore k=2 and

    t=(3p+1)/2.

Choose any two fibers F_i,F_j. The bipartite graph P formed by the internal H-edges between them has t vertices in each side and degree p at every vertex. The subgroup of J preserving F_i and F_j individually is edge-transitive on P. Indeed, arc transitivity carries any oriented edge from F_i to F_j to any other such oriented edge; the invariant hub-fiber partition then forces the image to preserve those two fibers individually. Its induced action on P is the group required by the lemma.

Finally,

    t/2=(3p+1)/4<p,       p≤t−2=(3p−3)/2,

where the second inequality holds already for p≥3. The lemma gives a contradiction. Thus κ≤5 is impossible, proving κ≥6.

The six-hub graph has connectivity six at this degree, so m_L(3p+1)=6. ∎

## 4. Scope and interaction with the four-hub family

The lemma also applies to p=3, but the stated theorem uses p≥5 so that the general exclusion of connectivity five applies without another low-degree argument. Agent124's earlier small-degree appendix already determines m_L(10)=6.

The separate four-hub product family has exact minimum four at degrees d=(3^(2^h)−1)^2, h≥1. There is no conflict: if a=3^(2^h), then

    (d−1)/3=(a/3)(a−2)

is composite. Thus the remaining residue class d≡4 (mod 6) contains infinitely many proved examples with minimum four and infinitely many with minimum six. The value at every degree in that residue class is not determined here.
