# Polynomial directed token-sliding reachability at feedback vertex number one

Agent14, Issue #6074, 2026-12-15. Complete author-level companion theorem; independent review and external priority not cleared. Extends the cyclic gateway result to a structurally different class. In particular it applies when the pairwise-transitive three-chain partition in the prime U5-free structure theorem has a singleton part. It does not settle the unrestricted U5-free original question.

## Theorem

Given any tournament T with a vertex x such that T-x is transitive, two acyclic k-subsets A,B can be tested for directed token-sliding reachability in polynomial time, with a polynomial-length constructive path whenever reachable. The vertex x need not be supplied (test every candidate). No restriction on k, and no strong-connectivity assumption on T. Consequently directed TS strong connectivity of its nonempty acyclic-k-set graph is also polynomially decidable.

The local reachability algorithm below takes O(n^5) elementary comparisons for a strongly connected one-feedback-vertex tournament, and its auxiliary graph has at most n+3 vertices. The ordered-sum extension uses the independently established survivor-count reduction in arbitrary-ts-reachability.md. Strong connectivity of the configuration graph is tested using polynomially many representative configurations.

## 1. Strong host and cut templates

Write the transitive order of T-x as c_1,...,c_N, all arcs increasing in index. Partition the chain vertices into I={i:c_i -> x} and O={i:x -> c_i}. If T is strongly connected and nontrivial, necessarily 1 belongs to O and N belongs to I: otherwise c_1 is a source or c_N a sink. Conversely these two conditions imply strong connectivity because x reaches the chain through c_1 and the chain reaches x through c_N.

For k=0 the graph has one vertex; for k=1 it is T. Assume k>=2 and valid input states. A state not containing x is an arbitrary k-subset of the chain. Between such states, a path not using x exists exactly when their increasing tuples are coordinatewise ordered. The sufficient direction moves coordinates from right to left, and the necessary direction holds for every forward slide.

A state containing x is written {x} union U with |U|=k-1. It is acyclic precisely when U has no selected O-index preceding a selected I-index, since such a pair and x form a directed triangle. Equivalently, for some cut t in {0,...,N},

    U subset C_t = (I intersect [1,t]) union (O intersect [t+1,N]).

We call a template C_t active when |C_t|>=k-1. Every x-containing state belongs to at least one active template.

## 2. Two-buffer exchange lemma

**Lemma.** In the strongly connected host, if U and U' are compatible (k-1)-sets differing by one replacement u->w, then {x} union U reaches {x} union U' by at most four directed slides. The converse follows by swapping U and U'. In particular all x-containing states in one active template are mutually reachable.

Proof. We identify chain vertices by their indices. If u<w, perform the direct chain slide; feasibility is exactly the assumed feasibility of U'. Suppose w<u.

* u in I, w in O: slide x->w, then u->x. Both arcs have the required orientation.
* u,w in I: c_1 is unoccupied, since 1 in O and an I-index is selected in U. Slide x->1, 1->w, u->x.
* u,w in O: c_N is unoccupied, since N in I and U includes an O-index. Slide x->w, u->N, N->x.
* u in O, w in I: c_N is unoccupied for the preceding reason. The index 1 is also unoccupied: otherwise u is not 1 (w<u), and U' would contain the O-index 1 preceding the I-index w, a contradiction. Slide x->1, 1->w, u->N, N->x.

All intermediate states omitting x are automatically acyclic. In the last case w<u<N, so the two buffers are distinct from the desired new token; in all cases buffers and destinations are vacant when used. The final state is the stipulated acyclic U'. These constructions prove the lemma, including k=2.

Within a template any two (k-1)-subsets can be joined by at most k-1 ordinary one-element replacements retaining the template; applying the lemma to each yields at most 4(k-1) literal directed slides. If two active templates intersect in at least k-2 vertices, choose compatible subsets from them differing by at most one element, so they too can be connected in both directions. Conversely any literal slide keeping x present moves between subsets differing by one element and therefore their templates intersect in at least k-2.

## 3. Exact auxiliary graph

Construct one node for each active template, plus nodes for the source A and target B. Use the ordinary increasing chain tuple order, denoted <=. Source or target configurations containing x have membership edges to/from every template that contains their chain subset.

For each active template C_t and v in O, if |C_t minus {v}|>=k-1, form the k-tuple

    E(t,v) = first k-1 elements of C_t minus {v}, together with v, sorted.

This is the coordinatewise least k-tuple achievable by exiting x to v from this template: adding a fixed v to two coordinatewise ordered equal-length tuples preserves their order. The chosen source chain subset is compatible, and any source state of the template can reach it by the exchange lemma. Similarly, for each u in I with |C_t minus {u}|>=k-1 form

    D(t,u) = last k-1 elements of C_t minus {u}, together with u, sorted.

It is the greatest k-tuple from which an entry u->x into this template is possible. Its entry destination lies in the template.

Add a directed edge t->s if either

* |C_t intersect C_s|>=k-2 (the exchange/membership edge, valid in both directions), or
* there are v in O and u in I for which E(t,v),D(s,u) exist and E(t,v)<=D(s,u).

The latter is an exact test for an excursion that exits x from t, never uses x until a final entry, and enters template s. Necessity follows from the extremal inequalities E(t,v)<=actual exit<=actual entry<=D(s,u). Sufficiency uses these extremal exit and entry tuples, the monotone chain path between them, and the exchange lemma to reach the starting exit configuration from anywhere in template t. The destination can be normalized to any desired subset of C_s.

If A omits x, add A->t iff A<=D(t,u) for some defined entry tuple. If B omits x, add t->B iff E(t,v)<=B for some defined exit tuple. If both omit x, add A->B iff A<=B. For endpoints containing x use the membership edges above (including trivial A=B).

**Claim.** Reachability in this auxiliary graph is equivalent to literal directed TS reachability. Soundness follows by concatenating the explicitly witnessed edges, normalizing within a template as needed. For completeness partition a literal path at visits to x-containing configurations; successive such configurations are either related by one slide retaining x or joined by an excursion through x-absent configurations. Every such segment satisfies an edge condition above, and the initial and final x-absent path segments satisfy the endpoint conditions. This gives an auxiliary walk. The trivial case of an entirely x-absent path is the direct edge.

There are <=N+1 active templates. Constructing their extremal tuples costs O(N^3) even by direct scans; checking all ordered template pairs and all v,u possibilities costs O(N^4 k) <= O(n^5). This deliberately simple bound needs no sophisticated data structures. Every auxiliary edge yields O(k) literal moves (at most two template normalizations, one exit, one chain path, one entry). A simple path in the auxiliary graph has O(n) edges, hence a witness of O(nk) moves in a strongly connected host.

## 4. General hosts and strong connectivity

If T is not strongly connected, its SCCs form an ordered sum. Every SCC omitting x is transitive and hence singleton. The SCC containing x either is singleton or has the same one-feedback-vertex property with both end-buffer orientations as in Section 1. The ordered-sum survivor theorem (adjacent file arbitrary-ts-reachability.md) gives an exact polynomial reduction to local reachability with variable survivor count. Transitive local problems are coordinatewise comparisons. This proves pairwise reachability for the whole class.

For the strong-connectivity question in a strong host, choose one representative x-containing state per active template. Such states are internally strongly connected within their template by Section 2. For the x-absent states, if k<=N, include the leftmost and rightmost k-chain subsets L,R. Every x-absent state is reachable from L and reaches R monotonically; therefore the entire nonempty graph is strongly connected iff all these O(N) representative states belong to one SCC (pairwise queries from and to one fixed representative suffice). If there are no x-containing states, the same statement with L,R alone is valid. For the ordered sum, the allocation of tokens to earlier SCCs can only decrease in prefix sums. If two distinct allocations are feasible the configuration graph cannot be strongly connected. If exactly one allocation is feasible, there are no inter-SCC slides and strong connectivity is equivalent to each factor's strong connectivity. Feasible allocations are simply integer vectors of sum k bounded by the maximum transitive-set sizes of the components; their number up to two is computable by an elementary prefix dynamic program. The largest transitive set of a strong one-feedback-vertex component has size max(N,1+max_t |C_t|). Thus this test is polynomial too.

## 5. Scope

This is a complete new restricted-class decision theorem (both pairwise reachability and strong connectivity) for feedback vertex number at most one, not a proof for all U5-free tournaments or all bounded feedback vertex numbers. It relies on no conjecture or unverified computational enumeration. The ordered-sum reduction is the adjacent independently authored theorem. The accompanying checker compares the auxiliary graph to literal directed reachability across all binary words with the end-buffer conditions up to a finite size, and also checks explicit exchange paths, including the backward cases. The checker is corroboration, not part of the proof. Original-count status unchanged.
