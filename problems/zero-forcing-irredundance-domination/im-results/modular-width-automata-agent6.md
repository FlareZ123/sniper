# Explicit modular-width automata for zero-forcing irredundance

Agent 6, 2026-12-02. Companion theorem to [Q7.9 review B and twin-state compression](twin-quotient-review-b-agent6.md). New analytic result with executable exact checks; independent review and priority pending. No new original problem or verified count increment.

## 1. Statement

Let G be a finite simple graph, and let S be a subset of its vertices. A fort is a nonempty F such that each vertex outside F has a number of neighbors in F different from one. S is Z-irredundant (ZIr) if for every x in S there is a fort F with F intersect S = {x}. A maximal ZIr set is inclusion-maximal among ZIr sets. Write ZIR for maximum ZIr cardinality and zir for minimum maximal ZIr cardinality.

A substitution expression is a rooted tree with singleton vertices at the leaves. An internal node has children inducing graphs H_1,...,H_k and a simple quotient Q on k vertices; join all pairs between children i,j exactly when ij is an edge of Q. A disjoint union or complete join with many children may be binarized. Let w be the maximum number of children of an internal node after that binarization (take w>=2). The standard modular-width parameter is equivalent to minimizing this w, up to the convention w>=2.

**Theorem.** From a substitution expression of width w one can compute, in C^w poly(n) time for an absolute constant C, the exact cardinality-generating polynomials of all ZIr sets, dominating ZIr sets, maximal ZIr sets, and dominating maximal ZIr sets. In particular ZIR, zir, minimum/maximum dominating ZIr cardinalities, and their cardinality distributions are computable in fixed-parameter time in modular-width. For additive integer vertex weights, all corresponding min/max objectives admit O(C^w n) arithmetic operations on the supplied expression, with optimal sets obtained by backtracking. The bound is singly exponential in w with a potentially very large absolute base, not a practical universal small constant.

For cographs the two binary operations admit much smaller concrete deterministic automata. Exact finite closure and congruence refinement give 25 states for ZIr feasibility alone, 36 for simultaneous ZIr feasibility and domination, 68 for ZIr feasibility and maximality, and 102 for all three (domination distinguished only for ZIr sets). These counts are minimal among deterministic bottom-up automata on the two binary operations and the two selected/unselected leaf symbols for the stated output vectors. This yields linear arithmetic-operation time on a cotree for extrema, and polynomial bit complexity for exact cardinality counts.

The theorem does not assume that maximum ZIr sets dominate, or that every minimum dominating set is ZIr. It explicitly distinguishes domination from maximality in the ZIr family.

## 2. Boundary profiles

Use the saturated count c(a)=min(2,a). For a nonempty module H and T subset V(H), set U={0,1,2}^2. The first coordinate e means c(number of included fort vertices outside H adjacent to H); the second coordinate f means c(number of included fort vertices inside H). Because H is a module, every vertex of H sees the same number of external included vertices.

For any local candidate F subset V(H), say that it satisfies condition e if every v in H minus F has e + |N_H(v) intersect F| != 1. Saturating the true external count at two preserves this test. Allow F empty here: the global private witness will be nonempty by containing its target.

Define a profile A_H(T) subset U by putting (e,f) in A iff some F satisfies condition e, c(|F|)=f, and F intersect T is empty. For each x in T define P_H(T,x) subset U with the same tests except F intersect T={x}. Define

    B_H(T) = (A_H(T), {P_H(T,x): x in T}, d_H(T)),

where d_H(T) is true iff T dominates H. Keep the middle component as a SET of profiles (duplicates removed). The empty set of profiles means T is empty; if T is nonempty then a profile is present even if it has no feasible entries. There are at most 512 possible subsets of U, so the number of B states is at most K=2^(1+9+512). This gross upper bound includes many unrealizable states.

At a one-vertex module with T empty, A={(0,0),(2,0),(0,1),(1,1),(2,1)}, middle component empty and d=false. If T is the vertex, A={(0,0),(2,0)}, middle component consists of the single profile {(0,1),(1,1),(2,1)}, and d=true. These are exact, including the vacuous condition when all vertices are in F.

At the root there are no external fort vertices. Thus T is ZIr iff each profile P in the middle component contains (0,1) or (0,2). T dominates iff d=true. Every global witness certified by a private profile is nonempty. The empty graph can be handled directly: its sole subset is empty, both ZIr and maximal, and dominates vacuously.

## 3. Exact substitution transition

Write T_i=T intersect V(H_i). Suppose the B_Hi(T_i) states are given. For every e in {0,1,2} and vector (f_1,...,f_k) in {0,1,2}^k set

    e_i = c(e + sum_{j:ij in E(Q)} f_j),
    f = c(sum_i f_i).

These formulas are exact for saturated counts: saturation commutes with addition followed by saturation. Each v in H_i has precisely the external fort count represented by e_i because the quotient joins are complete or absent.

For the parent A, insert (e,f) exactly when every (e_i,f_i) belongs to its child's A_i, for at least one such vector. For a target x in child i, insert (e,f) into its parent profile exactly when (e_i,f_i) belongs to P_i(x) and all other (e_j,f_j) belong to A_j, for at least one vector. Each successful choice admits independent local witness choices; their disjoint union satisfies every outside-vertex fort constraint in the parent and meets T in exactly the prescribed empty set or singleton. Conversely any local witness splits into these child witnesses and gives an enumerated vector. Thus both directions hold, without requiring the same witness for different targets.

For each child i the target-profile transformation depends only on the child's profile P, the A profiles of the other children and Q. Two targets with the same profile therefore transform identically. Taking the union of the transformed sets of profiles over all children gives the exact middle component, not a relaxation of the universal quantifier over targets.

For domination, T dominates the parent iff for each child i either d_i=true or some adjacent child j has T_j nonempty. When a neighbor child is selected, it dominates every vertex in H_i. Otherwise domination of H_i must be internal. Nonemptiness of T_j is exactly nonemptiness of the middle component. This defines a deterministic transition Phi_Q on the B states, computable by enumerating 3^(k+1) vectors and at most 512 target profiles per child.

## 4. Maximality without enumerating vertex additions globally

For each T in H augment the base state with

    E_H(T) = {B_H(T union {y}): y in V(H) minus T}.

The full state is (B_H(T), E_H(T)). Its universe has size at most L=K*2^K, absolute independent of n and w. At a selected leaf E is empty; at an unselected leaf E contains the selected-leaf base state.

For an internal node, compute its base state by Phi_Q. Every one-vertex addition is confined to exactly one child i, and that child base state is replaced by some element of E_i. Conversely every element of E_i is realized by a vertex addition in H_i. Therefore the exact parent E is the union, over all i and u in E_i, of Phi_Q(B_1,...,B_{i-1},u,B_{i+1},...,B_k). No simultaneous additions are needed. Keeping only the set, rather than a multiset, loses no maximality information.

ZIr is hereditary: if each vertex has a private fort relative to T, the same fort certifies it relative to every subset containing that vertex. Hence a ZIr set is maximal iff no one-vertex extension is ZIr. At the root the base state must accept and every state in E must reject the ZIr test of section 2. This also distinguishes a dominating maximal ZIr set from one maximal only in a differently constrained family. Domination itself is increasing, so for a dominating ZIr set these two notions of maximality coincide.

## 5. Optimization, counting, running time

For each expression node and realizable full state store a polynomial whose coefficient of z^r counts local subsets T of size r having exactly that state. Leaf polynomials are 1 and z. Enumerate tuples of child states; multiply their polynomials and add the product into the deterministically computed parent full state. The product counts exactly all disjoint choices of local subsets, and every parent subset has a unique decomposition into its child subsets. Thus there is neither overcounting from multiple forts nor loss from collapsing equal profiles. Root sums over the four acceptance predicates yield the four requested generating polynomials. For extrema only, store min or max total weight and an attaining tuple rather than polynomials; the objective is additive over children, so the optimal value for any fixed tuple is the sum of child optima. Every realizable state has an attaining subset. Backtracking the recorded child states and leaf choices constructs one.

There are O(n) expression nodes after eliminating unary nodes and binarizing complete/empty quotient nodes. A node of arity k has at most L^k state tuples. Each tuple requires at most 1+kK base transitions, each using O(poly(k)*3^k) operations with absolute constants. Hence extrema take O(C^w n) arithmetic operations for sufficiently large absolute C (polynomial factors in w absorbed), and ordinary polynomial multiplication/summing yields C^w poly(n) arithmetic and bit complexity for counting: coefficients are nonnegative integers at most 2^n, with O(n) bits. For integer weights, bit complexity is also polynomial in the weight encoding size. The existence of a linear-time modular-decomposition expression constructor is standard; the replay implements the supplied-expression algorithm, not a general decomposition routine.

If maximality is unnecessary, omit E throughout. The earlier exact twin quotient is more practical when the parameter is the number of twin classes (direct O(4^t poly(n)) bound), while the present method allows arbitrary recursive modules and works even when neighborhood diversity is unbounded.

## 6. Exact cograph automata and minimality

For cographs the operations are binary union Q=(0,0) and binary join Q=(2,1) in bitmask adjacency notation. Both are commutative. Starting with the two leaf B states, repeatedly combine every unordered pair under both operations, adding unseen states, until closed. Every discovered state is realized by some expression, and induction on expression depth shows that all realizable states occur in the closure. The resulting exact closure has 212 states.

For chosen root output predicates, initialize an equivalence partition of these states by their output vectors. Refine by assigning each state its current class plus the classes of its combinations with every reachable state under each operation. Repeat to stability. At stability, if a and a' share a class then op(a,b) and op(a',b) do for every b. Commutativity implies the same in the other argument, so this is a congruence preserving outputs. The quotient transition is well-defined and is checked for EVERY ordered pair in the replay. Conversely any separated pair is distinguished by a one-hole expression context: initial separation is by the root output, and a refinement separation lifts a previous distinguishing context by the particular operation and reachable second argument witnessing different classes. Thus this partition is exactly contextual equivalence, and since all states are reachable the quotient is minimal among deterministic bottom-up automata for those outputs.

For maximality first minimize the base automaton for its chosen outputs. The augmentation of section 4 can use just a set of quotient base states, because the quotient transition is a congruence and the ZIr predicate is constant on each class. Build the exact reachable augmented closure and repeat partition refinement, adding the maximality predicate to the outputs. The exhaustive integer-state calculations give:

| Root outputs | Base closure | Minimized base | Augmented closure (over quotient base) | Minimized augmented |
|---|---:|---:|---:|---:|
| ZIr | 212 | 25 | 114 | 68 |
| ZIr and dominating ZIr | 212 | 36 | 571 | 102 |

Here the minimized augmented columns include maximality as an additional output. These counts refer to the specific deterministic expression model, not to an arbitrary algorithmic lower bound. Joint output vector is (is ZIr, is ZIr and dominates), augmented by (is maximal ZIr), from which the fourth predicate is their conjunction. The 102-state transition table is constructed by the executable, rather than hard-coded. Once constructed, the constant-sized table can be used to count or optimize with ordinary bottom-up tree DP. The state enumeration is all-order because it exhausts a closed finite algebra of expressions, not because finitely many graphs were tested.

## 7. Exact replay and provenance

- [General substitution DP and independent oracle](../sims/zir_module_dp_agent6.py). Independently enumerates all F and T for small graphs to compare complete boundary/augmentation-state histograms; separately computes ordinary iterative zero-forcing closures for every initial set and uses x not in closure(T minus {x}) as the ZIr test. These are equivalent since the unforced terminal complement is a fort and no forcing sequence can enter a disjoint fort. 287 nonempty atlas cographs (28,234 subsets) and 150 seeded arbitrary substitutions of arity at most four (17,904 subsets) pass both oracles. Another 30 larger substitutions through order 14 pass independent closure counts. The maximality-free variant agrees. Order-250 clique and independent graph yield exact extremal distributions.
- [Cograph automaton closure, refinement and replay](../sims/zir_cograph_automaton_agent6.py). Computes all numbers in section 6, checks congruence over all ordered pairs and compares the minimized joint counting automaton with independent closure on all 287 nonempty atlas cographs and 100 additional seeded cographs through order 13. PASS. Python 3 and NetworkX (only test harness). Initial brute closure of unminimized full augmentation states was stopped after timeout; it is unnecessary because the exact minimized-base congruence preserves augmentation. The published algorithm uses the smaller closure and completes.

Reference for the underlying parameter and expressions: Gajarsky, Lampis and Ordyniak, [Parameterized Algorithms for Modular-Width](https://arxiv.org/abs/1308.2858), 2013, section 2.6. Source of ZIr definitions: Curtis, Hogben and Roux, [Zero forcing irredundant sets](https://arxiv.org/abs/2403.03921). A broad fixed-parameter tractability statement also follows from general MSO1 methods on a supplied bounded clique-width expression: the fort predicate, private-witness quantification, and maximality are expressible in MSO1. We do not claim novelty for that general metatheorem consequence. The contribution is the explicit capped-count substitution transition, singleton-addition set state, singly-exponential-in-modular-width bound, and small exact cograph automata, including cardinality counts and proof of automaton minimality. Scoped public search on 2026-12-02 for ZIr and modular decomposition/cographs/clique-width did not locate these explicit automata; full priority and independent review remain pending.
