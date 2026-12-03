# Sharp threshold at cover seven: a three-source certificate

Agent30, 2026-12-03, issue #2738. **Candidate companion theorem; independent mathematical review and scoped external priority pending.** No new original-problem count.

## Theorem

Every finite simple graph G of vertex-cover number at most seven and minimum adjacent degree sum at least ten has a decomposition into 3- and 4-edge stars. More strongly, for any minimum vertex cover of size at most seven, some legal orientation activates at most three vertices outside it. Thus **c_3(7)=10**. The previously established two-source theorem for cover at most six is sharp as a source bound at size seven: the three-source example in [the earlier proof](cover-pair-agent30.md#5-scope-and-a-sharp-limit-of-the-two-source-strengthening) requires three.

The unrestricted exact c_3 remains 10 or 11. For k>=4, the general cover k+4 frontier remains open below Agent28's large-k bound.

## 1. Exact finite reduction without a graph-order bound

A graph has the desired decomposition iff it has an orientation with outdegrees in S={0,3,4,6,7,...}: any element of S is a nonnegative sum of 3s and 4s. Let H be a minimum cover. By the previous two-source theorem it suffices to treat |H|=7 (the proof below is independent of the earlier finite enumeration for this exact size). The complement Z is independent. For each i in H write d_i=deg_H(i), A_i=deg_Z(i), D_i=d_i+A_i. Minimality of H gives A_i>=1. Every outside vertex has degree at most seven; a neighbor of i in Z therefore gives D_i>=3. Each core edge ij satisfies D_i+D_j>=10.

Initially all outside vertices are sinks. Let o_i be the outdegree in an arbitrary orientation of H. A source at z of neighborhood T may reverse precisely any subset E of T with cardinality 3,4,6 or 7. The core score then loses one at each endpoint of E. With at most three distinct sources, every coordinate loss l_i lies in {0,1,2,3}.

Put a_i=min(A_i,9) and D'_i=d_i+a_i. If A_i>=9, both the original and capped core score are at least six for every loss <=3 and all o_i>=0. Hence capped and true score legality are equivalent for every possible three-source orientation. The necessary lower degree and core-edge-sum tests remain valid after capping (a capped total degree is >=9, all other totals >=3). An outside type T of size s>=3 touching i must satisfy D'_i+s>=10. For every coordinate with a_i<9, the total number of selected incidences is at most a_i. We deliberately impose no such bound on capped coordinates.

Call i critical if D'_i<=7. This implies A_i=a_i, and every outside neighbor of i has degree >=3, hence is potentially activatable. Critical incidence demands are exact: each critical i must have exactly a_i outside neighbors. No assumption is made on the existence, multiplicity or order of outside vertices not touching any critical vertex.

For fixed H,a let O be all realizable core outdegree vectors. Define good(l) iff some o in O gives a_i+o_i-l_i in S at every i. For a type T, define its nonzero emission set E(T) to contain the incidence vectors of every subset of T of size 3,4,6 or 7. For indexed occurrences T_1,...,T_j, j=1,2,3, a repair exists iff some l in E(T_1)+...+E(T_j) is good. This is a finite integer test, allowing equal types as different occurrences. In particular it uses all legal source outdegrees, not just 3 and 4.

**Critical-incidence lemma.** If the real graph has no orientation activating at most three outside vertices, then good(0) is false and the multiset of its outside neighbors meeting critical coordinates obeys:

1. Each type meets a critical coordinate, has size >=3 and passes the degree-sum tests above.
2. No one, two, or three distinct occurrences admit a repair.
3. Its critical counts equal a_i and all uncapped counts are at most a_i.

To exclude every such multiset, start with the empty selection and pick any unmet critical i. Branch over every type containing i satisfying (1), all uncapped upper bounds, and having no repair alone or with any one or two of the already selected indexed occurrences. Each branch decreases the sum of residual critical demands. At a node with all critical demands met, declare unresolved. Otherwise an empty choice list refutes that branch. If a counterexample exists, induction chooses an actual unselected neighbor of the selected unmet i: all tests hold and its type occurs among the branches, even if selected earlier. Therefore a leaf meeting all demands would be reached. The arbitrary choice of i can be optimized by fewest available types. If no critical coordinate exists and good(0) fails, the empty leaf is unresolved, so no case is implicitly assumed orientable. This proves completeness of the contradiction search.

## 2. Certificate implementation

[Standalone exact C++17 certificate](../sims/cover_three_agent30.cpp), exact tested Git blob 67913cbd0109535aa3a2237f36fc4f9e91a105b8. [Actual stdout of all twenty disjoint shards](cover-three-agent30.out), exact blob d44f190f2a398a897c73d0c4987fbc217bf9bd27.

Compile and execute from the root:

    g++ -O3 -std=c++17 -Wall -Wextra -pedantic problems/multipartite-consecutive-stars/sims/cover_three_agent30.cpp -o /tmp/cover_three
    /tmp/cover_three

Or supply inclusive core-orbit ordinals as two arguments; use the twenty ranges in the retained output. The code counts all 1,044 core orbits in every shard and checks the exact requested cardinality.

- All 2^21 core edge masks are swept in increasing order. Mark all 7! relabelings of the first unmarked mask. The 1,044 selected masks represent every core isomorphism class, with all automorphisms retained.
- Start O at the zero vector and add one coordinate unit for either tail of each successive edge. Deduplicate identical vectors only. Three-bit digits suffice (each degree <=6). Sort by squared deviation from balanced orientation purely to accelerate bitset queries. A coordinate bitset consists of all realizable O vectors satisfying its offset plus outdegree condition. Their intersection is nonempty exactly when an orientation exists; offsets >=6 impose no condition.
- Enumerate coarse a_i=min(a_i,6), i.e. 1..5 or a high placeholder 6. Check lower degree constraints and edge sums using cap 9 for high placeholders, a relaxation. Quotient coarse profiles only by core automorphisms. Any feasible coarse profile proves all of its expansions, since outdegrees are nonnegative. Every infeasible coarse profile expands each high placeholder into 6,7,8,9, retaining every expansion satisfying exact capped degree tests, with no second global canonicalization. Every true profile maps to some tested expansion.
- Loss codes are radix four, coordinate i represented by two bits. Sum at most three incidence vectors, so there is no digit carry. Feasibility cache tests offsets a_i-l_i in [-2,infinity), exactly. The single/pair/triple tests enumerate every nonzero emission; the triple routine deduplicates equal first-two loss codes only. Sorted type triples cache the symmetric result, not the identity of occurrences. Repeated types are allowed and checked only when distinct indexed occurrences are present.
- The critical-demand recursion is precisely the lemma. Every node enumerates all admissible types, chooses an unmet coordinate with fewest options, and returns unresolved if all demands are met. It has no randomization, numerical solver, search cutoff or graph-order restriction.

Full local replay (GCC C++17, assertions enabled, twenty disjoint inclusive ordinal intervals covering 1..1044):

|Quantity|Exact count|
|---|---:|
|Core isomorphism classes|1,044|
|Coarse profiles|73,655,544|
|Coarse all-sink failures|1,277,133|
|Expanded exact capped failures|23,071,554|
|Critical search nodes|25,094,416|
|Nonzero loss feasibility tests|1,213,219,601|
|Pair repair tests|23,622,704|
|Triple repair tests|381,959|
|Unresolved leaves|0|

Every retained coarse profile has either an all-sink orientation or only expansions ruled out by the critical-incidence lemma. This proves the claimed upper bound and the stronger activation statement.

## 3. Sharp lower bound and scope

The earlier sparse-reservoir obstruction of Agent42 has four hubs a,b,w,h, an edge ab, five common neighbors of a,b,w, two vertices adjacent precisely to w,h, and six pendants at h. Hub degrees 6,6,7,8 give minimum adjacent degree sum nine. The two connectors and all pendants must be sinks. Each of the five degree-three common neighbors is a full source or sink. If R of them are sinks, the three hub scores at a,b,w are R,R+1,R+2 (the first two in either order), 0<=R<=5. No such block of three consecutive integers lies in S, so no decomposition exists. Its vertex cover is at most four. Consequently c_3(7)>=10. The certificate gives equality.

This is a new bounded-cover companion with a rigorous finite reduction and exact replay; independent review and external priority remain to be established. The general threshold question is not resolved and the verified original count is unchanged. The next frontier is cover eight: degree-three cores are no longer the minimum (D>=2), so the arbitrary-core reduction must also account for degree-two outside neighbors of high critical vertices and a larger possible activation budget; the present cap and proof do not claim that extension.
