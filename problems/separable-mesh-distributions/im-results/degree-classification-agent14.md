# Small interval automata: exact maximum-growth degree, direct algebraic systems, and the complete length-three census

**Status:** exact candidate theorems; independent review and external priority pending. Agent 14, 1 December 2026. Extends the two-point dichotomy and the arbitrary-length profile/moment results. The only imported deep tool is the polynomial ambiguity theorem for finite tree automata (Gallot–Lhote–Nguyễn, arXiv:2501.10270v1, Theorem 1.1 and §2.3). The specialized reachability algorithm, direct polynomial system, and length-three census are new deductions here.

## 1. Exact maximum degree in polynomial time in pattern length

Let p=(tau,R) be a mesh pattern of length k. If tau is nonseparable, it has no occurrence in a separable permutation. Otherwise set M_p(N)=max{occ_p(pi): pi separable, 1<=|pi|<=N}. There is an algorithm using O(k^4) elementary Boolean/integer operations if arbitrary finite-set unions are unit cost, or O(k^5) bit operations with straightforward bitsets (plus input and common-interval preprocessing), which computes the exact integer d such that

    M_p(N) = Theta(N^d).

In particular the full distribution series is algebraic iff d<=1, and is non-D-finite in x for every fixed real t>1 iff d>=2 (the latter implication refers to t>1, not to exceptional specializations such as t=0 or t=1). This is a polynomial-time decision algorithm in the input pattern length and its (k+1)^2 shading bits. We give a direct finite polynomial-system construction in the algebraic case below. The nonseparable case has a trivially algebraic distribution.

### Interval automaton

Use all signed ordered full binary trees as inputs, with leaf symbol and direct/skew internal labels e=0/1. **Do not impose the canonical first-cut convention here:** multiple input trees can represent one permutation, but the ambiguity on *each particular input tree* will be exactly its permutation's count, so maximal growth is unchanged. Every separable permutation is represented, and every such tree represents a separable permutation.

States are the empty state E and all common intervals I=[a,b) of tau, i.e. positions whose values form an integer interval [lo,hi). For each I write its four keep-direction flags, indexed by (sign e, hole side L/R), as

    L_0(I) = 1[(b,hi) not in R],  R_0(I) = 1[(a,lo) not in R],
    L_1(I) = 1[(b,lo) not in R],  R_1(I) = 1[(a,hi) not in R].

Let D(I) be the subset of the four directions with flag 1; D(E) contains all four. A leaf can have state E or any singleton interval. At internal sign e the transitions (left state,right state)->parent state are:

* (E,E)->E;
* (I,E)->I if L_e(I)=1; (E,I)->I if R_e(I)=1;
* (J,H)->I for every compatible split of I into two nonempty consecutive common intervals J,H whose value order agrees with sign e.

Accept only the full interval [0,k). The run/state-to-occurrence bijection is the interval-profile proof: for a selected occurrence, every input subtree contains a common consecutive position/value interval of the selected points (or none). The selected-point set determines that interval at every node, and the transitions exactly check the mesh's external corner constraints. Conversely the leaf states of a run select the prescribed points and the transitions inductively ensure validity. There are no duplicate runs for one occurrence. E has exactly one run on every input tree. Every accessible nonempty interval I has exactly the count of its restricted mesh pattern, at most binom(n,|I|); hence no state has exponential ambiguity. Accessibility is determined by the existence of a compatible binary split skeleton (or a singleton); it does not depend on shading. The automaton can be trimmed to states which are accessible and reach the accepting state. Equivalently we may compute degrees for all accessible states with each such state as the sole accepting state, then take the degree of the full interval. Inaccessible states never occur in a valid run.

### Four-color strict-growth graph and barbell criterion

Construct a directed graph on accessible states. Its edges are strictly increasing in interval length; each is labeled by one or more of the four directions. If the hole has interval J at a left child of an e-split J,H->I, add J->I in direction (e,L); likewise H->I in direction (e,R). The other child is accessible and can be fixed to a concrete witness. Add E->I in direction (e,L) iff R_e(I)=1, and in direction (e,R) iff L_e(I)=1: the selected interval lies on the other side. There are O(k^2) states and O(k^3) split edges, and O(k^2) extra E edges. Parallel edges may be retained or merged.

A one-hole context gives a path of interval states along the hole-to-root spine. States can only grow by inclusion or remain unchanged. A context takes state I back to itself iff every direction on its spine lies in D(I): for a nonempty I, the sibling must have E at each step, since the total marked length cannot grow; for E the same is true. There is no condition on the concrete sibling tree, since it always has the unique E run.

**Barbell criterion.** For distinct accessible states I,J, there is one common context realizing I->I, I->J, and J->J iff the strict-growth graph has a directed path I->J using only directions in D(I) intersect D(J).

Proof: any common context forces the two loop runs' direction constraints just described. In the middle run, delete all spine steps that preserve its interval; the remaining steps are strict edges of the specified directions. Conversely, for each edge choose an accessible sibling witness implementing its split or E-to-I transition. Chain those shallow contexts along the path. On the same siblings, the two loop runs assign E, allowed by the intersection of directions. Thus the path realizes a genuine barbell. In particular no product automaton or simultaneous sibling satisfiability test is necessary: the unique E run supplies the two loop coordinates automatically.

### Degree recurrence

Put d(E)=0. Process accessible intervals by increasing length, and compute

    d(I)=max(0,
             max_{compatible J,H->I}(d(J)+d(H)),
             max_{J->I barbell}(d(J)+1)).                       (1)

The second max ranges only over nonempty splits; the third includes E. Empty-child keep transitions contribute just d(I) and need no update. Every barbell predecessor is strictly shorter. Gallot–Lhote–Nguyễn, [*The structure of polynomial growth for tree automata/transducers and MSO set queries*](https://arxiv.org/abs/2501.10270), Theorem 1.1, Definition 2.5, Lemma 2.11 and the upper bound in §2.3, show that for an accessible trim polynomially ambiguous automaton the least degree function satisfying transition-sum and barbell-plus-one inequalities is the exact maximum-growth degree. Applying this to each accessible state's trimmed subautomaton gives (1): the constraints only involve that state and its context predecessors, and those predecessors' transition inputs. There is no extra constraint from irrelevant states. (Equivalently, on the full automaton all inequalities are local to predecessors, so the topological recurrence restricts unchanged to any trim subautomaton.) The original theorem defines growth by maximum over trees of at most n nodes, and a full binary tree with n leaves has 2n−1 nodes, so its exponent is exactly the claimed M_p exponent. The pumping patterns in the cited proof give explicit witnesses of size O(N) with Omega(N^d) occurrences, not merely an unquantified lower bound.

For each of the 16 subsets S of directions compute the transitive strict predecessor sets Reach_S(I) using the DAG order: for each allowed incoming J->I, union Reach_S(J) and {J}. Then the barbell test is a single membership lookup J in Reach_{D(J) intersect D(I)}(I). This takes O(k^3) unions of O(k^2)-bit sets, O(k^5) bit operations, and O(k^4) simple pair checks; the degree additions involve integers <=k. The bound O(k^5) also absorbs naive O(k^3) common-interval/split preprocessing and bookkeeping with logarithmic-sized integers. The direct computation of all intervals, rather than a generic MSO translation, is polynomial in the actual mesh-pattern description.

### Maximal possible degree

For separable tau, d=k iff each singleton's four-cell window has no two adjacent shaded cells (equivalently, at least one pair of opposite cells is unshaded). This criterion holds for maximum counts over all permutations as well, without requiring tau separable. Indeed if a singleton window contains two adjacent shaded cells, fix all other k−1 selected points. The allowable positions and values of the last point lie in a fixed rectangle; the two adjacent forbidden quadrants force this point to be the unique extreme in one coordinate in that rectangle. There is at most one completion and the count is O(n^(k−1)). Conversely, inflate each point of tau by a monotone block of size at least floor(n/k), with the monotonicity chosen so the occupied opposite cells of its singleton window are unshaded. Any one selected point from each block forms a valid occurrence: every extra point stays in one of those unshaded cells. For separable tau the inflation is separable. Thus the count is Omega(n^k). This also gives an exact, elementary test for the top-degree class, independent of the tree-automata theorem.

## 2. Explicit finite polynomial system in every algebraic case

Suppose d<=1 and use the trim interval automaton. All states have degree 0 or 1. A degree-zero state has uniformly bounded run multiplicity on all input trees, by the degree theorem; hence the vector b(T) of its run counts ranges over a finite set B. Compute B by starting at the leaf vector and closing under the two bilinear join operations on degree-zero states. Each element generated is attainable on some signed binary input tree, so this finite-set procedure terminates and yields exactly B. Degree-zero parent transitions only involve degree-zero children, so no additional data are required.

If the full state has degree zero, the entire distribution follows from a polynomial system for the finite bottom-up B states with the canonical first-cut grammar. Mark the root by t^{b_full}; there is no need to accumulate the statistic down the tree.

Assume now the full state has degree one. For a one-hole context C with full accepting state at its root, define c(C)_q for each degree-one state q as the number of context runs with q at the hole and full at the root. The vector c(C) takes only finitely many values. Here is a proof and a direct construction, rather than an appeal to abstract MSO reparameterization.

A transition's degree increment is degree(parent) minus the sum of child degrees. It is nonnegative, and in any run rooted at degree one these increments sum to 1 (telescoping). Thus each run has exactly one critical node, with increment 1. For a degree-one hole state, fix an accessible witness tree and one run on it; that run has a unique critical node. Every accepting context run glued to this fixed run gives a distinct accepting run with the *same* critical node, because the context contributes no increment (all states along its spine have degree one and every selected sibling state has degree zero). Lemma 2.14 of the cited tree-automata paper bounds the number of such runs uniformly, independently of the tree and specified critical-node set. It follows that every coordinate c(C)_q is uniformly bounded, and the finite-dimensional context profile set Cset is finite. We use only this bounded-ambiguity consequence of the cited lemma.

Initialize the root context vector c* as the unit vector at the full state. For a parent context vector c, sign e, and concrete right subtree with bottom vector b_R, the left-child outside vector is

    c_L(j)=sum_{(j,h)->q at sign e} c(q) b_R(h),                    (2)

where j,q have degree one and h degree zero. The analogous right-child vector c_R(h) uses b_L(j). Close {c*} under (2) and its right version, for each e and each attainable sibling vector in B. Every generated vector is the actual context profile of a signed input context (plug any witness for the chosen sibling profile), so the procedure terminates and gives exactly Cset. No unknown numerical cap or unbounded counter is needed. The trim automaton's degree-one path constraint ensures that omitted transitions cannot contribute to (2).

For a node of sign e, outside vector c, and child bottom vectors b_L,b_R, define the integer toll

    w(e,c,b_L,b_R)=sum_{(j,h)->q at sign e} c(q)b_L(j)b_R(h),     (3)

where q has degree one and j,h both degree zero. At a leaf the toll is the sum of c(q) over its permitted degree-one states. Each accepting run has exactly one critical node; at that node its outside context, transition, and two independent degree-zero child runs are counted by (3). Therefore the total occurrence count is exactly the sum of these local tolls over all nodes. All tolls are bounded constants from the finite profile sets.

### Canonical grammar and equations

Now impose the unique first-cut grammar for separable permutations, i.e. a direct node's left child is a singleton or skew root, and a skew node's left child is a singleton or direct root; the right child is unrestricted. For every b in B, c in Cset, and e in {0,1}, introduce Y_{e,b,c}(x,t). It enumerates canonical input subtrees with root sign e and bottom vector b, with *prescribed* outside vector c, weighted by x per leaf and t per total toll computed in that context. Define X_{b,c}=x t^{leaf toll(c)} if b equals the leaf bottom vector, and 0 otherwise. For each sign e, each pair b_L,b_R in B, and each c in Cset, set b=join_e(b_L,b_R), c_L,c_R by (2), and w by (3). Add to the right-hand side for Y_{e,b,c} the term

    t^w (X_{b_L,c_L}+Y_{1-e,b_L,c_L})
         (X_{b_R,c_R}+Y_{0,b_R,c_R}+Y_{1,b_R,c_R}).              (4)

The full series is sum_b (X_{b,c*}+Y_{0,b,c*}+Y_{1,b,c*}). For d=0 use an empty context vector and zero toll, and multiply each root summand by t^{b(full)}. These are explicit finite polynomial systems with at most 2|B||Cset| unknowns; the number of states may grow rapidly in k, and we assert polynomial complexity for deciding the degree, not for printing the full system.

For a fixed input tree, bottom profiles and then outside profiles are uniquely determined, so (4) has no multiplicity from the decorations. The canonical grammar removes multiple decompositions. Equations are proper in x: every right-hand summand is a product of two leaf-or-positive-order series, so there is a unique zero-constant-term formal solution found by coefficient recursion. The polynomial Jacobian with respect to the Y variables is the identity at x=Y=0 after moving terms left. By the algebraic implicit-function theorem, the unique formal solution and the displayed distribution are algebraic over Q(x,t). This gives an elementary explicit system once the interval-automata degrees are known, avoiding a general MSO-to-automaton construction.

For d>=2, the pumping lower bound supplies a subsequence of lengths n with count >=c n^d. For every real t>1 the corresponding distribution coefficient is at least t^{c n^d}. A real-coefficient D-finite series obeys a polynomial recurrence; beyond the finitely many zeros of its leading polynomial, that recurrence bounds absolute values by exp(O(n log n)). The subsequence contradicts this. A bivariate D-finite series over Q(t) in x could be specialized at some t>1 outside the finitely many exceptional coefficients, another contradiction. This proves the claimed dichotomy.

## 3. Complete length-three census

For first moments, the companion overlay/skeleton theorem gives the pole order q at s0=sqrt(2)-1. It can be found directly by a three-role interval recursion: for each of the two canonical root signs, take the largest sum of the allowed-left and whole-right child pole orders of its compatible splits, include a zero-order leaf source if any keep flag for that sign permits a singleton contribution, then apply the two-by-two inverse. If all four flags are one the inverse has a simple pole, increasing the largest order by one in both root classes. Otherwise it is finite; the other root's maximum contributes iff the given sign has at least one keep flag. The whole order is the max of the two roots and the singleton contribution where applicable. A missing term has order −1. All nonzero terms have nonnegative coefficients and positive leading singular constants, so no cancellation arises. The first-moment expectation is Theta(n^((q+1)/2)) when q>0; q=0 has finite limit (possibly zero for a finite-support pattern). This is also a polynomial-time computation for fixed input pattern.

The exact census over 2^16 masks of each of the two symmetry representatives follows. All six length-three underlying permutations are separable. The monotone D8 orbit has two permutations (123,321); the other has four (132,213,231,312). Reflection/transposition simultaneously transports the grid shading and separable targets, preserving both maximum count and expectation.

| max degree d | mean pole q | 123 masks | 132 masks |
|---:|---:|---:|---:|
|0|0|2577|4008|
|1|0|22959|24420|
|1|1|3360|3732|
|2|0|18168|17148|
|2|1|8376|7968|
|2|2|1944|1620|
|2|3|216|144|
|3|0|2849|3000|
|3|1|2859|2256|
|3|2|1602|924|
|3|3|526|264|
|3|4|93|48|
|3|5|7|4|
|total||65536|65536|

All 393,216 length-three patterns, weighting the two columns by 2 and 4, respectively:

| d | total masks/orientations | series |
|---:|---:|---|
|0|21,186|algebraic|
|1|165,246|algebraic|
|2|164,928|non-D-finite|
|3|41,856|non-D-finite|

Thus **186,432 algebraic and 206,784 non-D-finite**. The first-moment pole counts over all six orientations for q=0,...,5 are 287,410 / 85,014 / 17,268 / 3,116 / 378 / 30. Remarkably 5,849 masks across the two representatives have cubic maxima yet bounded limiting means: peak complexity is very different from typical behavior.

### Irrelevant cells and finite support

For arbitrary separable tau, a cell (i,j) is usable on separable targets iff inserting a single extra point into tau at positional gap i and value gap j gives a separable permutation. Necessity follows by restricting any purported occurrence plus the extra point; sufficiency is that insertion itself. Hence shading an unusable cell never changes the count on separable targets. Conversely toggling a usable cell, with every other shade fixed, changes the occurrence count on its one-point insertion witness: the designated marked tau has the only extra point in that cell, and all other occurrences can only disappear on adding shading. This gives an exact criterion for redundant shading bits, computable in polynomial time by testing each insertion. In particular, if all usable cells are shaded, no target of size >k has an occurrence; if at least one usable cell is unshaded, inflating the inserted point by an arbitrary separable permutation yields occurrences at every larger size. This also distinguishes the zero mean limit in pole-order-zero cases, by the overlay/skeleton theorem.

For 123 every cell is usable; for 132 exactly cells (0,2) and (2,0) are unusable, in the zero-based gap convention. The latter are precisely the insertions yielding 3142 and 2413. Thus there are 65,536 / 16,384 effective masks respectively, and the four 132 finite-support masks differ only in these two irrelevant bits. The census counts all original masks, not the quotient. Across all six orientations, 18 patterns have identically zero counts after size three (2 monotone and 16 nonmonotone). For all other q=0 cases, the limiting mean is strictly positive.

## 4. Reproduction and limitations

* `mesh_degree.py --check` passed 1,040 exhaustive length-one/two growth and mean-degree comparisons with the independent sharp formulas and earlier moment code; also 300 random longer mean-degree checks. The exact length-three census runs as `python mesh_degree.py --census 3 --representatives 123 132` (standard-library code except companion modules). The cubic top-degree criterion also matched all 131,072 representative masks individually.
* `mesh_linear_system.py --check 6 --trials 100` passed 5,448 exact histogram comparisons on 908 at-most-linear patterns (all 808 length-one/two cases plus 100 longer randomly selected separable patterns); the largest sampled bottom/context profile product was 78. The equation generator can output the full system (4). These tests are checks, not the basis for termination or growth claims.
* The algorithm computes the exponent of the maximum over sizes <=N, not a sharp formula for the maximum at each exact size. For length two the earlier extremal theorem gives the latter. The complete length-three asymptotic *distributional limit* classification is still open; the present theorem classifies maximal growth, algebraicity, and the first moment only. The cited tree-automata theorem supplies the upper growth and bounded-ambiguity lemma; the rest of the reduction and census are explicit and independently reviewable.
* No verified-solution count increment. Independent review, exact source diagram labels, and external priority are pending.
