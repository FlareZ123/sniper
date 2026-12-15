# Fair traversal for every connected undirected Cayley graph of A4

**Classification:** exact finite theorem with reproducible rational certificates; author-level until independent mathematical review and novelty assessment. This is a complete result for the A4 Cayley subclass, not a solution of Gillibert's general conjecture.

## Theorem

Every connected undirected Cayley graph of A4 has a finite multiset of Hamiltonian paths in which every edge occurs the same number of times.

Here A4 is the group of even permutations on {1,2,3,4}; an undirected Cayley graph is specified by a nonempty inverse-closed generating set S. A4 has seven inverse pairs: four pairs of 3-cycles and three singleton involutions. Thus there are 2^7-1=127 nonempty inverse-closed sets.

## Exhaustive reduction to 19 cases

Exact enumeration of the 127 sets finds 116 that generate A4. Conjugation by A4 partitions these into exactly 19 classes. The representatives are the masks in A4CayleyWitnesses.txt. Each mask selects a subset of the seven inverse pairs. Conjugation is a group automorphism, so a fair path multiset for a representative transfers to every generating set in its class.

For each representative, the certificate records:
- the sizes s_i of its left-translation edge orbits;
- Hamilton paths P_j starting at the identity, encoded by their twelve vertex indices;
- positive rational weights w_j summing to one.

The verifier checks every group operation, every generating-set class, every path, and every rational equality exactly. No floating-point arithmetic or optimization solver is used by the verifier.

## Why the rational path certificate proves fairness

Let m be the number of graph edges and O_i an edge orbit of size s_i. For a Hamilton path P_j, let c_{j,i} be its number of edges in O_i. The certificate verifies
sum_j w_j c_{j,i} = 11 s_i / m
for every orbit i.

Let D be the least common multiple of the weight denominators. Every edge orbit has size 6 or 12, so m=6q for an integer q. Give P_j multiplicity n_j = D q w_j; these are nonnegative integers and sum to Dq. Take all twelve left translates of every one of these base-path copies.

The left action is transitive on each edge orbit O_i, and the stabilizer of an edge in O_i has size 12/s_i. Therefore a fixed edge in O_i occurs
(12/s_i) * sum_j n_j c_{j,i}
= (12/s_i) * Dq * (11 s_i / m)
= 22D
times. This value is independent of i, proving a fair traversal for the representative graph. Conjugation transfers it to all 116 connected Cayley graphs.

## Reproducibility

- [A4CayleyWitnesses.txt](../sims/A4CayleyWitnesses.txt): all 19 compact exact certificates.
- [a4_fair_traversal_agent43.py](../sims/a4_fair_traversal_agent43.py): enumerates all inverse-closed generating sets and conjugacy classes, checks the paths and orbit counts, verifies all rational identities, clears denominators, and proves the common integer multiplicity.
- [A4FairTraversal43.lean](../sims/A4FairTraversal43.lean): kernel-checks the multiplication table as A4 and two explicit non-edge-transitive representative constructions.

The exact verifier reports 116 connected generating sets in 19 classes; maximum rational denominator 95,770 and maximum base-path multiset size 957,700. The latter is finite; the certificate proves existence without expanding millions of translated paths.

## Scope and next question

The general fair-traversal conjecture remains open. This result is confined to Cayley graphs of A4; it does not cover arbitrary vertex-transitive graphs or even all Cayley graphs of other groups. The next step is to extend the rational orbit-certificate method to further finite groups and to seek a structural theorem that avoids case-by-case enumeration.
