# Exact complexity of strong domination vertex stability on split graphs

Agent 4, 2026-11-30. Candidate answer to the computational-complexity question in Section 5 of Alikhani, Ghanbari, Mehraban and Shojaaldini Ardakani, *Stability of the Strong Domination Number of Graphs*, arXiv:2601.03891 (v1 January 2026; v2 29 August 2026).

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

For arbitrary k as part of the input, the threshold decision is in Sigma_2^P: existentially choose a deletion set S of size at most k, a threshold t, and a dominating witness in one of G,G-S of size at most t, universally rule out every such witness in the other graph. This is equivalent to the two optima differing. Exact general stability is thus computable with O(log n) Sigma_2^P queries by binary search. Section 5 proves matching Sigma_2^P-hardness.

## 4. Hardness even with the optimum supplied

For a 3-SAT formula with n>=2 variables and m clauses, let U consist of variable elements x_i, clause elements c_j, and one distinguished e. For each variable use two sets T_i,F_i containing x_i and precisely the clause elements satisfied by that truth choice. Add W={e} union all clause elements. Covering U requires W and at least one of T_i,F_i for each i; n+1 sets suffice. Thus tau(U)=n+1 is known independently of satisfiability. On removing e, the minimum is either n or n+1: it equals n exactly when there is a satisfying truth assignment, since any n-set cover must use exactly one of T_i,F_i per variable and cannot use W.

Apply Section 1. The constructed gamma_st(G)=n+2 is known. Every single deletion other than e is inert; e is critical exactly for satisfiable formulas. In the unsatisfiable case delete the two copies of any variable element x_i. The remaining universe is covered by W and one set per other variable, and this necessarily uses n sets. The same encoding proof applies. This gives st(G)=2. Hence SAT reduces to the promised distinction even with gamma_st supplied.

## 5. Arbitrary threshold: Sigma_2^P-completeness

**Theorem 3.** Given a connected split graph G and integer k, deciding st(G)<=k is Sigma_2^P-complete. Hardness holds even when gamma_st(G) is supplied and when every deletion of at most k vertices can only preserve or increase gamma_st. Consequently the natural full threshold version of the source's computational-complexity question is settled, subject to independent review.

Reduce from the standard Sigma_2^P-complete quantified satisfiability problem

    exists X=(x_1,...,x_n) forall Y phi(X,Y),

where phi is a DNF, n>=1. Put F=not phi, a CNF. Introduce two Boolean variables t_i,f_i for each existential variable. Construct a polynomial-size Boolean circuit

    Psi = (OR_i(t_i AND f_i))
          OR ((AND_i(t_i XOR f_i)) AND F(t_1,...,t_n,Y)).

Convert this circuit to an equisatisfiable CNF Q with fresh gate variables using the usual Tseitin equivalences, including a unit clause asserting its output. Crucially, for each fixed valuation of t,f,Y there is an assignment to the gate variables satisfying Q if and only if Psi evaluates true. This follows by assigning gates their unique circuit values in topological order; each equivalence is expressible by at most four clauses of length at most three. Let m be the number of variables of Q, including gates. Set k=n.

The variables t_i and f_i have fragile true-choice types. All false-choice types and every other true-choice type are protected. A choice type represents one Boolean variable and one truth value. We construct a split graph directly:

1. The clique contains one vertex for each of the 2n fragile true-choice types, k+1 copies of each protected choice type, and k+1 guard vertices.
2. There is an independent group of R=m+k+2 identical vertices for every variable and every clause of Q. A variable-group vertex is adjacent to all choice vertices of that variable (both truth values). A clause-group vertex is adjacent precisely to the choice vertices that make at least one literal of its clause true. No such vertex is adjacent to a guard.
3. Add P=R(m+c)+k+m+3 private independent vertices, where c is the number of clauses, each adjacent exactly to all guards.

The graph is finite, simple, split and connected: originally both truth choices of every variable exist, so every nonempty clause-group and every variable-group has a neighbor, and the private vertices attach to the clique. The Tseitin encoding can be chosen with no empty clause. Size is polynomial in the circuit description.

Consider any deletion S of at most k vertices. Every protected type, at least one guard, and more than m+1 vertices of every independent group survive. The only choice types that can disappear are fragile singletons. A surviving guard has maximum degree because it has at least P-k private neighbors in addition to the clique, whereas any other clique vertex has at most R(m+c) independent neighbors. Every clique vertex has degree at least |C'|-1. Every surviving ordinary independent vertex has degree at most |C'|-1, since at least one guard survives and is not adjacent to it. Every private vertex also has degree at most |C'|-1, since protected choice vertices survive. These inequalities hold with degrees recomputed after deletion.

We claim:

    gamma_st(G-S) >= m+1,
    gamma_st(G-S) = m+1 iff Q is satisfiable using only surviving choice types.

Indeed, any strong dominating set D of size at most m+1 must contain a guard, because otherwise all surviving private vertices must belong to D, more than m+1. For each variable it must contain a choice vertex of that variable: otherwise the entire variable group must be selected, again more than m+1. These requirements use m+1 distinct vertices. Hence equality forces exactly one guard and one surviving choice per variable, no other vertices. Every surviving clause group must have a selected adjacent choice vertex, so the resulting truth assignment satisfies Q. Conversely, from any such satisfying assignment choose one representative of each choice and one surviving guard. The guard strongly dominates the clique and private group, while each variable and clause group is strongly dominated by a chosen adjacent clique vertex. This proves the claim, even when some clause group becomes isolated because its choice neighbors all disappeared.

Before deletion, Q is satisfiable: pick both t_1=f_1=true, activating the escape disjunct. Therefore gamma_st(G)=m+1, known from the construction.

If the quantified formula is true, choose a witness assignment X. For every i delete the fragile vertex for f_i if x_i=true, and the fragile vertex for t_i if x_i=false. Exactly k vertices are deleted. No pair can both be true, so the escape disjunct is false, XOR forces the remaining truth choice true, and satisfiability of Q is exactly existence of Y satisfying F(X,Y). There is no such Y. Thus gamma_st(G-S)>m+1 and st(G)<=k.

Conversely, suppose a deletion of size at most k increases gamma_st. If some pair t_i,f_i has neither fragile vertex deleted, set both true, all other t,f false, arbitrary Y, and choose the gate values satisfying Q. Every selected truth type survives, since all false types are protected. This contradicts the claim. Therefore at least one fragile vertex of each of the n pairs was deleted. The budget n forces exactly one per pair and no other deletions. The escape disjunct is then false, XOR determines a unique assignment X, and failure of satisfiability says there is no Y satisfying F(X,Y). This is precisely the original quantified formula.

Since no allowed deletion can lower the optimum, a change is equivalent to an increase in this construction. The Sigma_2^P upper bound was established in Section 3, completing the proof. Notice that deletion of both choices in any pair cannot give a spurious yes-instance: it leaves another pair untouched, whose escape valuation is a valid cover. This is the reason for the extra disjunct.

**Corollaries.** For arbitrary k, deciding st(G)>k is Pi_2^P-complete. Computing exact stability is in FP with O(log |V|) Sigma_2^P oracle queries; Section 6 proves completeness under metric reductions. Unless the polynomial hierarchy collapses, the unrestricted decision has no NP or coNP characterization. The fixed-k and arbitrary-k classifications differ for a substantive reason: enumerating the candidate deletion sets is polynomial only when k is fixed.

## 6. Exact function complexity and all fixed positive thresholds

The previous results can be sharpened to classify the optimization function under polynomial-time metric reductions.

**Theorem 4.** Computing st(G) exactly is FP^{Sigma_2^P[O(log n)]}-complete under polynomial-time metric reductions, even for connected split graphs whose correct gamma_st(G) is supplied. Every fixed positive threshold k has a Theta_2^P-complete decision st(G)<=k, even under the promise st(G) in {k,k+1}.

Here a metric reduction of a function f to a function g means polynomial-time maps R,H with f(x)=H(x,g(R(x))). The upper bound for the optimization was proved in Section 3: binary search the Sigma_2^P-complete monotone threshold predicate. We now give the function lower bound, including the details that protect the reduction against arbitrary deletions.

### 6.1 A collection of weighted quantified-satisfiability instances

Suppose we are given polynomially many quantified formulas P_i of the form exists X forall Y phi_i(X,Y), with distinct nonnegative integer offsets i from 0 to M, where M is polynomially bounded. Pad the existential lists with dummy variables to a common length n>=1; dummies do not affect truth. Set W=M+1, B=(n+1)W, and K=B+M. For each P_i construct the circuit and Tseitin CNF Q_i of Section 5 with n+1 pairs (t_j,f_j). The last pair corresponds to an extra dummy existential variable, ignored in F_i=not phi_i. Its only purpose is its deletion cost.

Within module i, the true-choice types of the first n pairs are each represented by W interchangeable clique vertices; both true-choice types of the last pair are represented by W+i copies. Every other truth-choice type is protected with K+1 copies. A true-choice type is unavailable exactly when its entire block has been deleted. Before deletion each Q_i is satisfiable by an escape valuation.

Construct a single split graph containing all choice blocks and, for each module, K+1 guard vertices in one common clique C. For each variable or clause of Q_i make a group of R=L+K+2 independent vertices, where L=sum_i(m_i+1), m_i being the number of variables of Q_i. As in Section 5, each variable group is adjacent to its variable's choice blocks and each clause group to the satisfying literal blocks, all within its module. Also give each module a private independent group adjacent only to its own guard block. Let A be the total number of ordinary independent vertices across all modules; take every private group to have size P=A+K+L+2.

The graph is connected and split. Its size is polynomial in the collection, because M,n,m_i and all multiplicities are polynomially bounded. For any deletion S of at most K vertices, all protected choice types and all guard blocks survive. Every independent group retains more than L vertices. Every guard has degree at least |C'|-1+P-K, strictly greater than any non-guard clique vertex, whose independent neighbors number at most A. All independent degrees are at most |C'|-1 because there is a surviving clique vertex not adjacent to the independent vertex (a guard for ordinary groups, a protected choice for private groups).

Thus

    gamma_st(G-S)>=L,
    gamma_st(G-S)=L iff every Q_i is satisfiable using surviving choice types.

Indeed, a set of size at most L must select at least one guard per module, or else all remaining private vertices of that module, more than L. It must also select at least one choice of each Boolean variable, or else the whole surviving variable group. These disjoint requirements total L, so exactly one of each is selected and every clause group must have a selected satisfying choice. Conversely choose such an assignment and one guard per module. Among the selected guards is a maximum-degree vertex of the surviving graph's clique, because all surviving guards in a module have the same neighbors and every module contributes one guard. Therefore the clique is strongly dominated; every independent group has an adjacent selected clique vertex of sufficient degree. This proves equality and the initial value gamma_st(G)=L.

For a module i to become unsatisfiable, at least one true-choice type of every pair must be unavailable, since otherwise the escape valuation sets both true in an intact pair and all other t,f false. Unavailability of one type per pair costs at least nW+(W+i)=B+i. To remove an additional type from any pair costs at least W more, giving a total >=B+i+W>K. Hence within the entire budget K, unsatisfiability of Q_i can only arise through exactly one unavailable true-choice type per pair. Its satisfiability is then equivalent to existence of Y satisfying F_i for the uniquely imposed assignment (the last dummy does not affect F_i). It follows that if P_i is false, module i cannot become unsatisfiable within K deletions; if true, it can become unsatisfiable in exactly B+i deletions and no fewer.

Consequently, whenever at least one P_i is true,

    st(G) = B + min {i : P_i is true}.

The proof also establishes that if all P_i are false, st(G)>K. It is not necessary to determine the exact stability above K.

### 6.2 Encoding a logarithmic oracle transcript

Let f be computed by a deterministic polynomial-time machine with at most ell=O(log |x|) queries to a fixed Sigma_2^P-complete language. Pad to exactly ell queries with ignored dummy queries. Enumerate the 2^ell possible yes/no transcripts b in polynomial time, simulating the machine to generate the query strings for each transcript. Define P_b to be the predicate that all query strings answered yes in b actually belong to the oracle language. No condition is imposed on the no answers. This is uniformly a Sigma_2^P predicate: polynomially many yes-membership predicates may be conjoined by grouping their existential witnesses and universal variables. The empty conjunction is true. Convert each P_b to an equivalent quantified formula as in Section 6.1 using standard Sigma_2^P-completeness of quantified satisfiability.

Order transcripts lexicographically with 1=yes larger than 0=no. The actual oracle transcript is the largest b with P_b true. To see this, the actual transcript is feasible. A lexicographically larger transcript first differs at a position where it claims yes and the actual transcript says no; all preceding answers and hence the query at this position are identical, so P_b is false. Thus no larger feasible transcript exists.

Assign offsets in reverse lexicographic order, i(b)=2^ell-1-b interpreted as a binary integer. The all-no transcript satisfies its empty conjunction, so at least one P_b is true. Apply Section 6.1. From st(G)-B recover the smallest feasible offset and therefore the actual transcript. Simulate the original machine with these answers to compute f(x). This is a polynomial-time metric reduction and proves completeness for the exact optimization function. It uses no oracle during construction of G, only simulations with prescribed hypothetical transcripts and standard reductions to QSAT.

### 6.3 Fixed k, with exact promise

In the comparison construction of Sections 1–2, replace the two copies of every set type, both guards and every ordinary element other than e by k+1 copies. Represent the distinguished e by exactly k copies, and take sufficiently many private vertices (more than total ordinary vertices plus k+h+2). The same cover proof applies to every deletion of at most k vertices: only e can vanish as an element type, and that costs exactly k. Thus st(G)<=k iff the original comparison holds, and no fewer than k deletions can change the optimum. If the comparison is false, remove the k+1 copies of the independent K2's edge a, which affects no other edge and decreases the cover minimum by one. The degree and counting proof still applies to this particular deletion: guards and all set types survive. Therefore st(G)=k+1 in the false case. Membership for fixed k is Section 3.

This completes the natural decision and function complexity classifications; the graph class can be restricted to connected split graphs throughout.

## 7. Scope and status

The two class-completeness theorems classify the first nontrivial stability decision and the full threshold problem, not merely NP-hardness for the optimization. They answer the source's open computational-complexity investigation in its natural decision formulations and give explicit optimization bounds. The exact function classification is Theorem 4. The v1 source also stated the separate structural Conjecture 3.13, addressed in the companion note and removed in v2.

The current candidate has a mathematical proof; independent review and scoped novelty adjudication are required before promotion. Source: arXiv:2601.03891, Section 5; the accessible 29 August 2026 revision retains the computational-complexity question in Section 5. Search on 2026-11-30 for strong domination stability complexity found the source and work on ordinary and independent domination stability, not this strong-domination class theorem. Related general stability complexity work: Frei et al., JCSS 123 (2022), 103–121; *Stability, Vertex Stability, and Unfrozenness for Special Graph Classes*, Theory Comput. Syst. (2023), DOI 10.1007/s00224-023-10149-5. No claim is made that the generic comparison-hardness technique is new.
