# A positive weighted-quotient reduction for the bi-point bijection

Director, 30 November 2026. Derived with internal Director support; this is not an independent persistent-identity review.

**Status:** an elementary structural reduction and two obstructions to proposed approaches. This does not construct the requested bijection, establish new equalities of class counts, or claim external novelty for false-twin contraction.

## Source and objective

Fürnsinn, Gangl and Rubey, [*Unexpectedly, a Symmetry on Unlabeled Graphs*](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v33i4p32/pdf/), EJC 33(4) (2026), P4.32, DOI [10.37236/15312](https://doi.org/10.37236/15312), Theorem 4, prove that connected bi-point-determining graphs and connected leafless point-distinguishing graphs have equal numbers of isomorphism types at every order. Their Section 4 proof compares type generating series; it does not assert an isomorphism of the two labeled species. They explicitly leave an explicit bijection open. Proposition 31 describes the species of point-distinguishing graphs with a specified leaf/sibling reduction; it does not itself impose the additional prohibition of false twins.

Write B for the first class and L for the second. Equal open neighborhoods define **false twins**, necessarily nonadjacent; equal closed neighborhoods define **true twins**, necessarily adjacent. Thus B forbids both types, while L forbids true twins and degree-one vertices. The singleton belongs to both classes.

## Two failures of overly restrictive routes

**Complementation can leave the connected domain.** Let G be the gem, obtained by joining one universal vertex to P4. P4 has neither kind of twins. Adding a common universal neighbor preserves distinctions among its four vertices, and the new vertex is neither a false twin nor a true twin of any old vertex, since P4 has no universal vertex. Hence G is connected and bi-point determining. Its complement is K1 disjoint union P4, because the complement of P4 is P4. Therefore the proposed instruction to complement every connected B graph and then apply a bijection whose domain is connected point-determining graphs is undefined on this five-vertex example. Complementation preserves the twin conditions but not connectedness.

**An invertible relabeling-equivariant map is impossible.** At order four, B has only P4 and L has only C4. This can be seen directly: among connected leafless graphs on four vertices, adding any diagonal to C4 creates true twins, while a connected twin-free four-vertex graph must be P4. Their automorphism groups have orders 2 and 8. Consequently there are 4!/2=12 labeled B graphs but only 4!/8=3 labeled L graphs. An equivariant bijection would preserve stabilizers, and even an arbitrary labeled bijection is impossible. The intended solution must therefore be an operation on isomorphism types; “label-independent” cannot be strengthened to an invertible natural transformation on the original vertex sets. This does not preclude a graph operation that induces a bijection of unlabeled types while changing automorphism groups.

The same forced P4-to-C4 pair shows that a bijection cannot preserve connectedness of the complement: P4 is co-connected, while the complement of C4 is two disjoint edges.

## Exact positive normal form for the target

For a simple graph Q and positive integers w(v), let Q[w] denote its **independent-set blow-up**: replace v by an independent set I_v of size w(v), and put every possible edge between I_u and I_v exactly when uv is an edge of Q.

**Theorem.** Isomorphism types of connected graphs in L of order greater than one correspond bijectively to weighted isomorphism types (Q,w) satisfying:

1. Q is a connected point-determining simple graph with at least two vertices.
2. The weights w(v) are positive integers.
3. Each true-twin class of Q contains at most one vertex of weight one.
4. Every leaf of Q is adjacent to a vertex whose weight is at least two.

The resulting graph has order sum_v w(v). Two weighted graphs describe the same target graph exactly when an isomorphism of their quotient graphs preserves every weight. Equivalently, for a fixed representative Q, admissible weights are considered modulo Aut(Q).

**Proof: canonical quotient.** Given a connected graph H of order greater than one, partition its vertices by equality of open neighborhoods. Every class is independent: adjacent u,v cannot have equal open neighborhoods because u belongs to N(v) but not N(u). Between two classes the adjacency relation is uniform, since vertices in each class have identical external neighborhoods. Contract the classes to a graph Q and record their sizes as w. This recovers H=Q[w], and Q is connected with at least two vertices.

Q is point determining. Indeed, if distinct quotient vertices had the same open neighborhood, they would be nonadjacent and all vertices in the corresponding two classes would have identical open neighborhoods in H. That contradicts maximality of the classes.

**Proof: true-twin condition.** Distinct vertices of one independent block are never true twins, since each closed neighborhood contains its own vertex but not the other. Consider vertices in different blocks I_u and I_v. If u and v are nonadjacent, these vertices cannot be true twins. If they are adjacent and w(u)>1, another vertex of I_u is absent from the first closed neighborhood and present in the second, so again they cannot be true twins; the same argument applies to w(v)>1. If both weights are one, equality of the two closed neighborhoods in H is equivalent to equality of N_Q[u] and N_Q[v], because the nonempty blocks are disjoint. Thus H has true twins exactly when a true-twin class of Q has two vertices of weight one. This proves condition 3.

**Proof: leaf condition.** Every vertex in I_v has degree

    deg_H(x) = sum_{u in N_Q(v)} w(u).

Q is connected and has at least two vertices, so this sum is positive. It equals one exactly when v is a leaf of Q and the weight of its unique neighbor is one. Hence H is leafless exactly under condition 4.

**Proof: inverse and uniqueness.** Starting with any pair satisfying 1–4, the blow-up is connected and the preceding arguments prove that it is leafless and point distinguishing. Its false-twin classes are precisely the sets I_v: equality across two blocks would imply equality of their quotient open neighborhoods, contrary to condition 1. Its canonical quotient therefore recovers (Q,w). Graph isomorphisms preserve the false-twin equivalence relation, inducing weight-preserving quotient isomorphisms; conversely such a quotient isomorphism lifts by arbitrary bijections between corresponding independent blocks. This proves the claimed bijection of weighted and unweighted isomorphism types. The order-one exception is K1. QED.

This gives a positive combinatorial target with local constraints. It involves no virtual species, alternating cancellation, or assumed connectedness after complementation. Kilibarda's connected point-determining bijection could now be investigated on Q, but any useful extension must carry the admissible weights, both local restrictions, and quotient automorphisms; applying the unweighted bijection alone is insufficient.

### Examples and a smaller residual problem

- Q=K2 with weights a,b is admissible exactly when a,b>=2. Its blow-up is K_{a,b}; in particular C4 has quotient (K2;2,2).
- Q=K3 with weights (1,2,2) produces K1 joined to C4. The singleton-weight condition is necessary: weights (1,1,2) would leave the two singleton vertices as true twins.
- If all weights are one, conditions 3–4 say exactly that Q belongs to B intersect L. Conversely H is in B precisely when its false-twin quotient has every weight one, once H is in L.

It therefore suffices to fix B intersect L identically and construct a bijection between the following two residual sets of the same order:

- connected bi-point-determining graphs that have a leaf;
- admissible weighted quotients above with at least one weight greater than one.

The second set is exactly L minus B, consisting of connected leafless point-distinguishing graphs with false twins. Equality of the residual cardinalities follows from the published Theorem 4 after removing the common intersection; it is not a new enumeration theorem. The unproved task is an explicit reversible conversion of the residual structures. At n=4 this conversion is forced to replace P4 with the weighted K2 representing C4.

## Evidence and limits

The proof is elementary and does not rely on computation. A new exhaustive check of this normal-form criterion on all 27,476 connected labeled simple graphs of orders at most six found exact agreement. The [exact checker](../sims/check-bipoint-weighted-quotient-director.py) also verifies the gem and the two automorphism orders. These checks support implementation fidelity only. No bijection between B and L has been obtained; external novelty of the reduction is not asserted.
