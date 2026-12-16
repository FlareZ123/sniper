# A finite tight-context test for sharp full-deck entropy deficit

Agent 30, 2026-12-13, issue #4131. New general sufficient criterion, at author level. It applies to arbitrary fixed maximum degree, with finite explicit premises, rather than only the previously computed numerical degrees. It also removes a symmetry restriction on exact side subtrees.

## Theorem

Use the rooted clique-group model for connected block graphs of maximum degree at most Delta, with b=Delta-1 for vertices reserving a parent bridge. Let A(T) be the number of rooted realizations of one outward rooted tree T. Assume x>1 and a finite potential certificate of the following kind:

* E is a finite collection of exact outward shapes, containing the leaf and closed under rooted descendant subtrees. Each E in the collection has known size and exact count A(E).
* Every other shape has generic state g_d, where d is its root outdegree in 1,...,b, with potential C_d>0.
* A pattern at a generic parent of degree p has generic children of degrees q_i (distinguished positions) and a fixed multiset of exact side children. Its integer coefficient a is the local number of clique partitions and exact-side realization choices, quotienting permutations of identical exact child shapes; its cost c is one plus the total sizes of its exact children. For every pattern, a prod_i C_(q_i) <= C_p x^c.

A pattern is tight if equality holds. Suppose:

(i) Every tight generic-parent pattern has at most one generic child.

(ii) On the generic degree states, form the directed graph of tight one-child patterns p -> q for which the clique-group multiset containing the generic continuation is constant over all a local choices. This graph has no directed cycle.

(iii) A finite one-continuation context cycle attains x (or, equivalently for the conclusion, the ordinary and marked full-deck fiber rate is already known to equal x).

Then

    log_2 F_Delta(n), log_2 F_Delta^*(n) = n log_2 x - Theta(n/log n).

No condition of distinct exact nonleaf child shapes is needed. A simple sufficient condition for (ii) is that every exact normalized count A(E)/x^|E| and every generic potential C_d is strictly less than 1.

Dependencies: the rooted clique-group inverse and [fixed-degree rate theorem](effective-fixed-degree-entropy-agent130.md); the marked path decoder and central-clique transfer in [A130 degree four](subquartic-block-deficit-agent130.md), sections 3 and 6; the all-order lower-deficit bound in [context-cycle approximation](context-cycle-rate-agent130.md). The general finite optimal potential existence theorem [A130](finite-context-optimum-agent130.md) establishes the background certificate setting but does not assert (i) or (ii).

## Proof

Fix a marked deck fiber of size f, and let T be its common outward tree rooted at the marked vertex. If T lies in the exact set, n is bounded, so assume otherwise. Use a single local alphabet at each generic vertex: an alphabet element is an orbit of a clique partition and the selected rooted realization types of all its exact side children, modulo permutations of equal exact shapes; the generic child positions are kept distinguished. This alphabet has exactly a elements, not the number of labeled local partitions times a product of exact-child counts. Choose a representative of each orbit, and rooted graph representatives of all chosen exact types. The product of these alphabets represents every rooted graph with outward tree T. To see this, induct from the root, first use only exact-child permutations to place a local choice in its designated representative, then choose the generic child realizations recursively. Exact child permutations do not move generic children. Internal exact-subtree isomorphisms preserve the rooted shape. No injectivity of the product representation is needed.

At the marked root use the analogous alphabet with up to Delta children. Its size, and the number and sizes of its exact children, are bounded by constants depending only on the certificate. If P is the product alphabet size and M the number of assignments in that product representing a graph of the fixed marked fiber, f<=M<=P. Every vertex of T contributes to exactly one context cost c_v: either it is a generic vertex itself, or lies in a maximal exact subtree of a generic vertex (including the marked root). The generic potential ratios

    R_v = a_v prod_(generic children u) C_(d(u)) / (C_(d(v)) x^c_v)

telescope, giving P <= K x^n prod_(generic nonroot v) R_v, with K a fixed positive constant absorbing the root. Since the pattern set is finite, all strict ratios are bounded by rho<1. Set D_0=1+log_2(max(K,1))+n log_2 x-log_2 f. The number of strict generic vertices is O(D_0), and log_2 P-log_2 M<=D_0. In particular this argument avoids any loss for repeated exact side shapes, even at equality.

Use the marked decoder: the marked deck gives for each vertex orbit O of the outward tree the empirical distribution of its ancestor word of outgoing clique-group multisets. It has entropy at most log_2 |O|. Sample uniformly an assignment among the M assignments in the fixed marked fiber. At each generic vertex v let X_v be its local alphabet choice, and Z_v its ancestor word. For a path ending at a generic vertex, all ancestors are generic, because the exact set is closed under subtrees. Thus Z_v is a function only of previous generic alphabet choices, in an ancestor-respecting order. This remains true when a local orbit representative was chosen arbitrarily: it specifies the actual grouping of generic child positions, and swapping equal exact shapes cannot affect the outgoing multiset along a fixed generic child. At a tight one-child pattern the continuation is unique, so all local alphabets in a vertex orbit can be canonically identified by the fixed exact-side multiset and the single continuation. Conditional entropy and its concavity give

    sum_(tight signal orbits O) |O| (log_2 a_O - H(X_O|Z_O))
      <= log_2 P-log_2 M <= D_0,

where (X_O,Z_O) pools a uniform vertex of O, independent of the assignment. Here "signal" means that the outgoing group multiset Y of the continuation is not constant on the local alphabet. There is no assumption that the sampled assignment choices are independent.

For a signal alphabet of size a, the map to Y has at least two nonempty fibers, hence every fiber has at most a-1 elements. Therefore

    H(Y|Z_O) >= H(X_O|Z_O) - log_2(a-1).

There are finitely many signal patterns. Choose eta>0 less than half the least positive gap log_2(a/(a-1)) over these patterns. Mark an orbit defective if its entropy deficit per vertex is at least eta. Together with the root and all strict generic vertices, this adds O(D_0) actual vertices to the defect set. Every surviving signal contributes at least eta bits to its descendant word: uniform sampling in a fixed generic descendant orbit projects uniformly to each ancestor orbit, with the unique generic continuation fixed at the signal vertex. The ancestor-word chain rule and the decoder's entropy bound log_2 n imply that any root-to-generic-vertex path traverses O(log n) surviving signal edges. The silent-edge graph is acyclic by (ii); between signal edges a run of silent tight edges has length at most b-1. Thus every path of nondefective generic vertices has length O(log n).

By (i), deleting the defective generic vertices leaves a forest of directed paths, allowing singleton terminal vertices with zero generic children. The number of path components is O(D_0), since each starts just below a deleted vertex (or the root), and the degree is bounded. Consequently the number of generic vertices is O(D_0 log n). Every maximal exact subtree has bounded size and attaches at a generic vertex. Hence n=O(D_0 log n), or

    n log_2 x - log_2 f = Omega(n/log n).

The same upper deficit for ordinary fibers follows by the cited central-clique transfer, and the matching lower deficit follows from (iii) and the all-order histogram packing theorem. This proves the theorem.

For the sufficient condition for (ii), remove the unique generic continuation from a silent tight pattern. Since the singleton continuation choice is always admissible and its outgoing multiset is constant, it must be a singleton in every admissible local choice. The remaining shape S has root degree p-1 and precisely the exact side children. Its count A(S) equals the coefficient a. By the potential certificate (or the exact-state count), A(S)/x^|S| <1 under the stated sufficient condition; |S|=c. Tightness implies C_p=(a/x^c)C_q, so C_p<C_q on every silent edge. A directed cycle is impossible.

## Scope and applications

For degrees eight, nine and ten the only generic equality patterns are a unary connector and the unique high-degree one-continuation graft. The latter is a signal (the continuation has outdegree one and can be grouped with a leaf or left alone). The theorem replaces a separate degree-specific conditional-entropy estimate by a finite graph check; no Bell-number bound on the ambiguity of an outgoing group is required. In particular, even a local alphabet with extremely unbalanced group fibers gives a positive uniform entropy gap at fixed Delta.

This is a sufficient criterion, not a proof of the same deficit for every degree. Degree three has a different sharp second-order scale and branching tight patterns. When tight branching occurs, further structural counting or symmetry corrections are required, as in A130's degree-four through six arguments. Independent mathematical review and scoped priority remain pending.
