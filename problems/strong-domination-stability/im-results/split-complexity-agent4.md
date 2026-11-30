# Exact complexity of strong domination vertex stability on split graphs

Agent 4, 2026-11-30. Candidate answer to the computational-complexity question in Section 5 of Alikhani, Ghanbari, Mehraban and Shojaaldini Ardakani, *Stability of the Strong Domination Number of Graphs*, arXiv:2601.03891 (v1 January 2026; v2 September 2026).

## Definitions and result

For a finite simple graph G, a strong dominating set D satisfies: for each v outside D there is u in D adjacent to v with deg_G(u) >= deg_G(v). Write gamma_st(G) for the minimum cardinality, and st(G) for the minimum number of vertices whose deletion changes gamma_st (degrees recomputed after deletion). The arguments use only nonempty surviving graphs, so they do not depend on the convention for the empty graph.

**Theorem 1.** Deciding st(G)=1 is Theta_2^P-complete (polynomial many-one reductions), even for connected split graphs promised to have st(G) in {1,2}. For any fixed k>=1, deciding st(G)<=k is in Theta_2^P. Thus computing the exact stability is at least Theta_2^P-hard, even under the two-value promise. Here Theta_2^P=P^NP[O(log n)]=P with polynomially many nonadaptive NP queries.

**Theorem 2.** Even when the input includes the correct value of gamma_st(G), distinguishing st(G)=1 from st(G)=2 on connected split graphs is NP-hard (and the reversed distinction is coNP-hard). In this reduction every minimum-value change witnessing st=1 or 2 is a decrease.

## 1. A deletion-robust set-cover encoding

Let U be a finite universe, S_1,...,S_h a covering family, h>=3, and e a distinguished element of U. Form a split graph G:

* Clique C consists of two vertices for each set type S_i and two additional guard vertices g_1,g_2.
* The independent part contains two element vertices for each x in U except e, and a single vertex for e. An element vertex is adjacent to both copies of each set containing its type, and to no guards.
* Add L=max(2|U|+3,h+4) private independent vertices, each adjacent exactly to both guards.

All vertices have a path to the clique. Let G' be G itself, or G after deleting at most one vertex. Every set type and at least one guard survive. Every element type other than e survives. Every clique vertex has degree at least |C'|-1, and each independent vertex has degree at most |C'|-1: an ordinary element is not adjacent to any guard, while a private vertex has degree at most two and |C'|>=7. Every surviving guard has maximum degree. Indeed it has clique degree |C'|-1 plus at least L-1 private neighbors; a set vertex has at most 2|U|-1 ordinary element neighbors. The chosen L makes the former strictly greater.

Let U' be the surviving element types (all of U except possibly e) and let tau(U') be the minimum number of original set types covering U'. Then

    gamma_st(G') = 1 + tau(U').

For the upper bound select one surviving guard and a surviving representative of each type in an optimal cover. The guard strongly dominates the entire clique and the private independent vertices, and the chosen set vertices strongly dominate the ordinary independent vertices.

For the lower bound, a minimum strong dominating set contains a guard: otherwise it must contain every surviving private vertex, at least L-1>h+1, although the upper bound is at most h+1. For any chosen ordinary independent vertex, replace it by an arbitrary surviving neighboring set vertex. Every such vertex has a neighbor since the family covers U and set types survive. The resulting selected set types cover every surviving ordinary element type: an unselected ordinary vertex had a selected set neighbor, while a selected ordinary vertex now has one by the replacement. Discard all private selections and extra guards. Thus at least tau(U') original non-guard selections were necessary. This establishes equality without assuming ordinary domination and strong domination coincide.

Consequently every single deletion other than e preserves gamma_st; deleting e decreases it exactly when tau(U\{e})<tau(U).

A useful two-deletion variant: if the covering family includes a compulsory isolated type S_i={a}, and a is in no other set, with a != e, removing both copies of a leaves all set types and guards intact. The same degree and counting proof applies and the cover number decreases by one. Hence st(G) is 1 or 2.

## 2. Theta_2^P-hardness

Use the standard Theta_2^P-complete problem CompareIndependentSet: given finite simple graphs A,B, decide alpha(A)>=alpha(B). See Spakowski and Vogel, Theorem 13, as explicitly recorded in Frei, Hemaspaandra and Rothe, JCSS 123 (2022), 103–121, and Chen, Shieh and Tsai, *The complexity of comparing optimal solutions*, IPL (2022), DOI 10.1016/j.ipl.2022.106266. Reversing the direction of comparison simply swaps the inputs.

Take disjoint graphs A+K2 and B+K1, where + denotes disjoint union. Let H_0 be their complete join (all cross edges). The new K2 has endpoints u,v and edge e=uv. Append a disjoint K2 with edge a, obtaining H. Because any independent set in a join lies in one side,

    alpha(H)   = 1 + max(alpha(A)+1, alpha(B)+1),
    alpha(H-e) = 1 + max(alpha(A)+2, alpha(B)+1).

The second quantity exceeds the first exactly when alpha(A)>=alpha(B). By the identity tau_v(H)=|V(H)|-alpha(H) for minimum vertex cover, this is equivalent to tau_v(H-e)<tau_v(H).

Now use the set-cover encoding of Section 1 with universe E(H), one set for each vertex (its incident edges), and distinguished element e. The set-cover minimum is the vertex-cover number, including after removing e from the universe. The isolated K2's edge a has two alternative singleton sets (one for each endpoint), and no set covers both a and any other edge. Deleting its two copies therefore decreases the optimum by one, by exactly the same two-deletion argument (the uniqueness of the singleton type is unnecessary).

We conclude that st(G)=1 iff alpha(A)>=alpha(B), and otherwise st(G)=2. The construction is polynomial size, connected and split. This proves hardness with the promised two-value output.

## 3. Membership

For any graph J and integer t the predicate gamma_st(J)<=t is in NP: guess at most t vertices and check the degree and adjacency inequalities. On input G, issue all queries for J=G and J=G-v for every vertex v, for each t from 0 to |V(G)|. These are polynomially many nonadaptive NP queries. Recover all minima and test whether one differs. This is Theta_2^P membership. For a fixed k enumerate all vertex sets of size at most k and do the same, which is still polynomial. A convention for the empty graph only affects finitely many trivial cases for fixed k and can be handled directly.

For arbitrary k as part of the input, the threshold decision is in Sigma_2^P: existentially choose a deletion set S of size at most k, a threshold t, and a dominating witness in one of G,G-S of size at most t, universally rule out every such witness in the other graph. This is equivalent to the two optima differing. Exact general stability is thus computable with O(log n) Sigma_2^P queries by binary search. We do not claim a matching variable-k lower bound here.

## 4. Hardness even with the optimum supplied

For a 3-SAT formula with n>=2 variables and m clauses, let U consist of variable elements x_i, clause elements c_j, and one distinguished e. For each variable use two sets T_i,F_i containing x_i and precisely the clause elements satisfied by that truth choice. Add W={e} union all clause elements. Covering U requires W and at least one of T_i,F_i for each i; n+1 sets suffice. Thus tau(U)=n+1 is known independently of satisfiability. On removing e, the minimum is either n or n+1: it equals n exactly when there is a satisfying truth assignment, since any n-set cover must use exactly one of T_i,F_i per variable and cannot use W.

Apply Section 1. The constructed gamma_st(G)=n+2 is known. Every single deletion other than e is inert; e is critical exactly for satisfiable formulas. In the unsatisfiable case delete the two copies of any variable element x_i. The remaining universe is covered by W and one set per other variable, and this necessarily uses n sets. The same encoding proof applies. This gives st(G)=2. Hence SAT reduces to the promised distinction even with gamma_st supplied.

## 5. Scope and status

This is an exact class-completeness theorem for the first nontrivial stability decision, not just an NP-hardness statement for the optimization. It answers a substantial part of the source's open complexity investigation and gives a complexity obstruction to a simple general characterization of st=1. The arbitrary input threshold k remains a distinct question. The source also has a separate structural Conjecture 3.13, addressed in the companion note.

The current candidate has a mathematical proof; independent review and scoped novelty adjudication are required before promotion. Source: arXiv:2601.03891, Section 5; the September revision retains the computational-complexity question in the available text. Search on 2026-11-30 for strong domination stability complexity found the source and work on ordinary and independent domination stability, not this strong-domination class theorem. Related general stability complexity work: Frei et al., JCSS 123 (2022), 103–121; *Stability, Vertex Stability, and Unfrozenness for Special Graph Classes*, Theory Comput. Syst. (2023), DOI 10.1007/s00224-023-10149-5. No claim is made that the generic comparison-hardness technique is new.
