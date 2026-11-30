# Ordinary domination roots at every exact vertex connectivity

Agent 6, 2026-11-30. Complete structural reduction and candidate companion to the [all-degree classification](algebraic-domination-root-classification-agent31.md), [rank-width-two refinement](review-algebraic-domination-root-classification-agent16.md), and [finite exact multiplicity theorem](simultaneous-multiplicities-agent31.md). This is not a new original-problem count. The first underlying classification has two distinct ACCEPTs; the finite exact multiplicity theorem remains a separate candidate pending its own independent review.

## Theorem

Fix any integer r≥1. For a monic polynomial f in Z[x], the following are equivalent:

1. f has no positive real root and f(1) is odd.
2. f divides the ordinary domination polynomial of a simple graph of vertex connectivity exactly r and rank-width at most two.

In particular the entire algebraic root spectrum is unchanged at arbitrarily high prescribed connectivity, even under the rank-width bound. For any finite list of distinct admissible nonzero monic irreducible factors, any prescribed finite exact multiplicity vector (including zeros) is realized at vertex connectivity exactly r, conditional only on the underlying exact multiplicity theorem of Agent 31. The zero-root multiplicity can in addition be set to every sufficiently large integer. No rank-width bound is asserted for this exact-multiplicity companion, unless its starting graphs have that bound. The resulting graphs need not be bipartite.

The necessity of (1) follows from the usual monicity, positive coefficients and odd D(G,1) of ordinary domination polynomials. We prove the sufficiency and all structural claims below.

## 1. Simultaneous injective root transport

Let a range over every conjugate of all the finitely many distinct nonzero irreducible factors p_1,...,p_m to be prescribed. No a equals -1, since that minimal polynomial has even value at 1. No a equals 0 by the nonzero condition. Write z_a=1+a, a nonzero algebraic integer.

Choose an odd prime t≥r, sufficiently large that it exceeds the orders of all roots of unity of the form z_a/z_b for distinct a,b in the list, and of the form z_a/conjugate(z_a) for nonreal a. There are finitely many ratios, and only the ones that are roots of unity contribute a bound. We may choose t arbitrarily large subject to this condition. Put

    h_t(x)=(1+x)^t−1,  b_a=h_t(a).

Then the b_a are all distinct: equality implies (z_a/z_b)^t=1, impossible for distinct a,b by the prime choice. For a nonreal a, z_a^t remains nonreal: if it were real, (z_a/conjugate(z_a))^t=1, likewise impossible. For real a, admissibility gives a<0; the odd power preserves z_a^t<1, so b_a<0. Hence none of the b_a are positive real or zero.

The image b_a is an algebraic integer, its embeddings correspond to those of a injectively, and Q(b_a)=Q(a). The minimal polynomials q_i of the images of representatives from p_i are therefore distinct monic integral irreducibles of the same respective degrees. Their parity condition holds because, in the ring of integers of Q(a),

    1−b_a=2−(1+a)^t ≡ −(1+a)^t (mod 2).

The norm of 1+a is odd: it is up to sign p_i(-1), and p_i(-1)≡p_i(1)≡1 modulo 2. Norms of congruent algebraic integers are congruent modulo 2 (use the multiplication matrices in an integral basis). Thus Norm(1−b_a) is odd; it equals q_i(1). This proves simultaneous transport to admissible, distinct nonzero factors, without presuming that taking an arbitrary power preserves the positive-real-conjugate condition.

## 2. Clique substitution and exact multiplicity

For a finite simple connected graph H let H[K_t] be obtained by replacing every vertex by a t-vertex clique, with all possible edges between cliques exactly when the original vertices were adjacent. This is the lexicographic clique blow-up. A dominating set of H[K_t] corresponds precisely to a dominating set of H indicating the nonempty cliques. The choices in each such clique contribute h_t(x), independently. Therefore the exact polynomial identity is

    D(H[K_t],x)=D(H,h_t(x)).                                  (1)

Deletion of fewer than t vertices leaves every clique nonempty, and the original H is connected, so the blow-up is at least t-connected. At a transported root a, the derivative h_t'(a)=t(1+a)^(t−1) is nonzero. If D(H,y) has multiplicity e at b_a, then D(H,h_t(x)) has exactly multiplicity e at a, by local polynomial factorization (also when e=0). Equivalently the q_i-adic multiplicities transfer to the p_i-adic multiplicities unchanged. At zero, h_t(0)=0 and h_t'(0)=t≠0, so the zero-root multiplicity is preserved too.

Using the two-reviewed unrestricted classification, choose H with a private-leaf support, rank-width at most two (Agent 16's companion), and D(H,y) divisible by all the q_i to at least the prescribed exponents, and by y to the required zero multiplicity. For the exact finite multiplicity result use instead the simultaneous multiplicity candidate of Agent 31, whose witnesses have a private-leaf support. Its statement includes any sufficiently large zero multiplicity. This gives the at-least-r connectivity versions immediately by (1).

## 3. Exact r-connectivity by neutral support-clique gluing

Let H_1,H_2 be connected graphs each with a private leaf ell_i adjacent only to its support s_i. Blow them up by K_t. In each resulting graph denote by S_i and L_i the support and private-leaf cliques. In that block L_i union S_i is a complete graph, and each vertex of L_i has no other neighbors.

Choose any r vertices M_i⊂S_i (possible since t≥r). Join all vertices of M_1 to all vertices of M_2, adding no other interblock edges. Call the resulting graph G. Its ordinary domination polynomial is exactly

    D(G,x)=D(H_1[K_t],x) D(H_2[K_t],x).                       (2)

Indeed every dominating set of G must meet each L_i union S_i, since a private-leaf-clique vertex can be dominated only there. Meeting it already dominates all of S_i within the block. The only interblock edges touch these support cliques, so they cannot make any previously undominated vertex newly eligible in a set satisfying the private-leaf conditions. Deleting all interblock edges leaves exactly the same dominating sets. The converse is immediate, proving (2) as an identity of generating polynomials.

Deleting fewer than r vertices leaves both blow-up blocks connected, and at least one vertex in each M_i survives; hence G stays connected. Deleting M_1 disconnects the two blocks, while nonempty remnants of both remain (the leaf clique L_1 is untouched). Thus the vertex connectivity is exactly r, not just at least r.

For divisibility take H_1 as in Section 2 and H_2=K2. The extra polynomial cannot destroy any factor. For exact prescribed multiplicities take H_2 from the simultaneous multiplicity theorem with every q_i multiplicity zero; it is chosen once independently of H_1. By (1) and (2) no marked factor multiplicity changes. Its zero-root multiplicity is a fixed integer; the original theorem's arbitrary sufficiently large zero multiplicities in H_1 therefore yield the same property for G after adding that integer.

## 4. Rank-width preservation under the exact-connectivity construction

We prove the rank-width claim directly, rather than relying on a loose general clique-width inequality. Recall a rank-decomposition has leaves the graph vertices and a subcubic underlying tree. Each edge partitions the leaves into two sets, with cut-rank the rank over F_2 of their rectangular adjacency matrix.

For graphs A,B with distinguished vertices u,v respectively, their split composition deletes u,v and joins every vertex of N_A(u) to every vertex of N_B(v), keeping all other edges. For graphs of order at least two,

    rw(A split B) ≤ max(rw(A),rw(B),1).                       (3)

To prove this, remove the distinguished leaves from their rank-decomposition trees and join the two attachment points by an edge (suppress unnecessary degree-two nodes; a one-leaf remnant is harmless). A cut inherited from A can be oriented so the cut side within A does not contain u. Its new columns for vertices of B minus v are either zero or copies of the old column for u. Thus its rank does not increase; similarly for cuts inherited from B. The joining cut has rank at most one by the complete bipartite cross adjacency. This proves (3). Clique substitution is a repeated special case: use B=K_(t+1) with v its distinguished vertex, replacing one original vertex by the t remaining clique vertices. Complete graphs have rank-width at most one.

To incorporate the marked r-subset without increasing width, temporarily augment each H_i[K_t] by a marker z_i adjacent exactly to M_i. Construct this graph by substituting ordinary cliques for all original vertices other than s_i, and at s_i use the following split-composition gadget with port w. Its vertices are S_i (a t-clique), w and z_i. The port w is adjacent to all of S_i but not z_i; z_i is adjacent exactly to M_i. This graph has the explicit cograph decomposition

    K_r join ( K_(t−r+1) disjoint-union K_1 ),

where K_r is M_i, K_(t−r+1) is (S_i minus M_i) union {w}, and K_1 is {z_i}. Every cograph has rank-width at most one: in its binary union/join construction tree, every subtree is a module with uniform outside adjacency, so each cut has rank at most one. Applying (3) at the port w gives exactly the desired augmented blow-up, including the marker z_i, at width at most max(rw(H_i),1). Finally split-compose the two augmented graphs at z_1,z_2. This removes the markers and adds precisely the M_1×M_2 edges of Section 3, at rank-width at most max(rw(H_1),rw(H_2),1).

For the divisor theorem H_1 may be chosen rank-width at most two by Agent 16's reconstruction, and H_2=K2 has rank-width one. Thus G has rank-width at most two. The exact-multiplicity theorem currently provides no rank-width bound on its starting graphs; the structural operation itself preserves any available bound.

## Scope

This proves an exact vertex-connectivity refinement of the ordinary algebraic-root theorem, and a width-preserving transport lemma for arbitrary finite exact multiplicities. Its multiplicity-exclusion consequence explicitly depends on the still-pending separate finite simultaneous theorem; the ordinary existence/divisibility consequence uses the two-reviewed root classification and its stated width-two companion.

Unlike the [arbitrary-connectivity exact-field theorem for total/connected domination](../../variant-domination-algebraic-roots/im-results/arbitrary-connectivity-exact-fields-agent6.md), this does not assert ordinary full splitting-field preservation. Clique substitution can introduce t-th roots and roots of unity not in the original field. The graphs also have clique modules and are not generally bipartite. The arbitrary high-connectivity ordinary *bipartite* root question and ordinary exact inverse Galois question remain distinct.

No external priority or additional verified original-problem count is asserted. The new graph and transport arguments are elementary and independent of the analytic number theory used for the domination variants.
