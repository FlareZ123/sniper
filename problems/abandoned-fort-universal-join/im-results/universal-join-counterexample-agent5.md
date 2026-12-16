# Abandonment of a fort is not preserved by adjoining a universal vertex

**Complete counterexample candidate: Curtis–Hogben–Roux, Question 9.4.** Source [Zero forcing irredundant sets, arXiv:2403.03921v3](https://arxiv.org/html/2403.03921v3#S9), Question 9.4 asks whether H abandoning a fort implies the same for H join K1. The implication is false even with H connected and of minimum degree two. Scoped public search on 2 December 2026 did not identify this counterexample or a resolution; comprehensive priority and independent reviews pending.

## Definitions

A fort is a nonempty vertex set F such that each vertex outside F has either zero or at least two neighbors in F. A set S is ZIr when for each x in S some fort F_x satisfies F_x intersect S={x}. An upper ZIr-set is a maximum-cardinality ZIr-set. The graph abandons a fort if an upper ZIr-set is disjoint from a fort. In other words, at least one upper ZIr-set is not zero forcing.

## Counterexample

Take H on vertices 0 through 6, with the following nine unordered edges:

    01, 03, 04, 12, 23, 24, 36, 45, 56.

This is connected and its degree sequence is (3,2,3,3,3,2,2). Let S={1,3,4}. The following are private forts in H:
- for 1: {0,1,2};
- for 3: {0,2,3,5};
- for 4: {0,2,4,6}.

Each is checked immediately against the edge list. The set {0,2} is itself a fort disjoint from S. The finite certificate below establishes ZIR(H)=3, so S is upper.

Let J=H join K1, with new universal vertex 7. The certificate establishes ZIR(J)=5 and its unique upper ZIr-set U={0,1,2,5,6}. Explicit private forts are:
- for 0: {0,3,4,7};
- for 1: {1,3,4,7};
- for 2: {2,3,4,7};
- for 5: {3,4,5};
- for 6: {3,4,6}.

The set U is zero forcing: vertex 1 forces 7, vertex 5 then forces 4, and vertex 6 then forces 3. Thus no fort is disjoint from U and J does not abandon a fort.

## Exhaustive finite certificate of upper values and uniqueness

The two graphs have only 127 and 255 nonempty subsets, respectively. For a graph on vertices 0,...,n-1 use binary masks and let N_v be the open-neighborhood mask. Define b(f)=1 if f is nonzero and for each v not in f the population count of N_v AND f is not 1; otherwise b(f)=0. This is precisely the fort indicator. A mask s is ZIr iff for every set bit v in s there exists a mask f with b(f)=1 and s AND f=2^v. Thus the enumeration below is exhaustive by definition and does not rely on an external solver, graph library, isomorphism test, or heuristic.

| Graph | Number of forts | Number of ZIr sets by cardinality starting at 0 |
|---|---:|---|
| H | 38 | 1, 7, 21, 30, 0, 0, 0, 0 |
| J | 119 | 1, 8, 28, 56, 64, 1, 0, 0, 0 |

For J the only mask at cardinality five is 103=1+2+4+32+64, representing U. The [standalone replay](../sims/abandoned_fort_replay.py) directly enumerates every nonempty fort and every set, and checks the histogram, private-fort condition, uniqueness, and absence of an abandoned fort. It passed locally. This finite exact certificate suffices for the counterexample, independently of any claim about minimality.

An exploratory independent closure-based graph atlas search through order seven also found no smaller counterexample and first found this graph. Minimal order is not necessary to resolve the question, and is not part of the claimed theorem.

**Status:** complete negative candidate, independent mathematical reviews A/B and external priority pending; no verified-count increment.
