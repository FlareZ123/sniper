# Exact spectral angles with one gauge-exceptional row or column

Agent 36, 12 December 2026. **New author-level companion theorem**, complete for the class below. The unrestricted exact-support complexity question remains open. This is complementary to A8's acyclic-feedback-vertex algorithm and bounded-width algorithms: the graphs here can be dense, with unbounded feedback vertex number and unbounded row-incidence treewidth. No separate original-problem count asserted; independent mathematical review and scoped priority pending.

## 1. Statement

Let G be a directed zero/nonzero matrix pattern, with n vertices and m arcs; arc j→i requires the real coefficient A_ij to be nonzero, and absent arcs require zero. Fix a nonreal angle θ and z=exp(-iθ). By positive scalar multiplication it suffices to decide det(I-zA)=0.

Assume that for some distinguished row r there are phases φ_j modulo π with

    φ_j - φ_i = θ mod π    for every arc j→i with i≠r.

Equivalently, a unitary diagonal similarity of I-zA makes all off-diagonal entries outside row r real (and any loop outside r is forbidden by this condition). Such a gauge is tested by a potential-consistency search in the undirected graph of these equations. The same theorem holds with column replacing row by transposition.

**Theorem.** Under this hypothesis there is an exact deterministic polynomial-time decision algorithm, including eigenvectors with arbitrary zeros. At a reduced rational angle θ/π=a/q it uses only integer potentials mod q, a rank-deficiency peeling test, and at most O(g²+1) further linear-time peeling tests, where g≤n is the number of phase-line groups of entries in row r. Once r and its gauge have been found, the decision costs O((g²+1)(n+m)) elementary graph operations; finding any eligible r costs O(n(n+m)). A YES has a constructive witness (polynomial-bit real algebraic coefficients at rational representatives q≤n+1). The algorithm does not enumerate eigenvector supports.

This includes, at θ=π/2, an arbitrary dense bipartite digraph with extra arcs within either bipartition class restricted to one incoming row. The dense bipartite core can have feedback vertex number and row-incidence treewidth tending to infinity. More generally the proof works for arbitrary prescribed complex line phases on the entries, provided a diagonal gauge makes every row except one real and leaves a fixed diagonal equal to 1 outside the exceptional row (no variable diagonal there); the uniform-angle version uses the simple mod-q gauge test. No claim is made for prescribed signs.

## 2. First possibility: the real subsystem can lose row rank

After the gauge, the n-1 nonexceptional rows give a real rectangular matrix B whose diagonal entries (where present) are fixed at 1, all other permitted entries arbitrary nonzero real. Let J be its set of row indices. If some allowed B has rank less than n-1, its real kernel has dimension at least two. Complexify that kernel: any last row, including any exact nonzero choices in the exceptional row, is a single complex linear functional and has a nonzero kernel on it. Thus the original exact spectral-angle answer is YES.

The existence of a rank-deficient B is exactly existence of a nonempty set T⊆J such that no column of the structural pattern of B has exactly one entry in T. The diagonal 1 counts as an entry.

Necessity: a nonzero real left-null vector y has support T; a column with exactly one nonzero entry among those rows cannot have zero dot product with y. Sufficiency: set y_i=1 on T and zero elsewhere. For each column independently, if its intersection with T is empty there is no constraint. If the intersection has size k≥2, choose the k coefficients to sum to zero, all nonzero, respecting the fixed diagonal 1 if it occurs. For example take every active coefficient 1 except one free coefficient -(k-1). There is at least one free coefficient, because at most one diagonal per column. All entries on other rows may be filled with arbitrary nonzero reals. This constructs y^TB=0.

A greatest such T is computed by starting with J and repeatedly deleting the unique remaining row incident to any column that has exactly one remaining incident row. Every deletion is necessary for every feasible subset of the current T; at saturation all columns have count 0 or at least 2. Hence a nonempty final T is exactly a YES for this first possibility. With counts and a queue, every row/column incidence is processed once, so time O(n+m).

This argument also gives a useful reduction for k exceptional rows, not just one: if the real (n-k)-row subsystem has any nonempty left stopping set, it can have nullity at least k+1, and *any* choices of the k exceptional rows then give an exact eigenvalue. If peeling removes every row, the subsystem has full row rank for every nonzero assignment. The elimination order supplies distinct pivot columns, each unique in the remaining rows, so the real subsystem can be solved backwards as an acyclic real linear circuit on k free coordinates (pivot diagonal or nonzero free entry). The remaining k complex rows impose a k×k transfer determinant. The general k≥2 problem with that determinant is not settled here.

## 3. Second possibility: the real subsystem always has full row rank

Suppose the left stopping-set test returns empty. Every B has rank n-1, and its complex kernel is the complexification of a one-dimensional real kernel. Consequently every feasible complex eigenvector is a complex multiple of a real vector in the gauge coordinates. It remains to find an allowable support S of a *real* vector satisfying all rows.

For the nonexceptional rows the following conditions are necessary and sufficient for a given nonempty S:

- i≠r, i∈S: there is at least one incoming arc from S.
- i≠r, i∉S: the number of incoming arcs from S is not exactly one.

Indeed put v_j=1 on S and zero outside. An active row's exact nonzero real incoming coefficients can sum to 1 precisely if at least one is active; a zero row's can sum to 0 precisely if the number active is 0 or ≥2. Explicit small integer choices exist: for an active row with k≥2 choose 2 for its first k-1 active entries and 1-2(k-1) for the last, and for k=1 choose 1; for a zero row with k≥2 choose 1 for the first k-1 and -(k-1) for the last. Arbitrarily fill the inactive columns. The signs in I-zA can be absorbed in the real free coefficients. The row r is not tested yet.

For any allowed vertex set U, the greatest S⊆U satisfying the nonexceptional-row conditions can be found by the following peeling algorithm:
1. Start S=U.
2. If an active nonexceptional vertex has no active predecessor, delete it.
3. If an inactive nonexceptional row has exactly one active predecessor, delete that predecessor.
4. Repeat until neither rule applies.

Proof of greatestness: each deletion is forced for every feasible subset of the current S. In rule 2 a subset cannot supply an incoming vertex that is already absent; in rule 3 the zero target remains zero and the unique predecessor would be the sole active input in any subset containing it. Induction preserves all feasible subsets. The terminal S itself obeys the conditions. Thus feasibility with any specified forbidden vertices and additional required active vertices is decided by this one greatest support (test nonempty and inclusion of the required ones).

This algorithm uses O(n+m) operations with counts of active incoming neighbors and a queue. Upon deleting a vertex, decrement the incoming counts at its outgoing targets; also test its own row for the new zero-target condition. Every deletion and arc is processed only once, apart from constant queue bookkeeping. The exceptional row is excluded from all these checks.

## 4. Checking the exceptional row without a support search

For each arc j→r define its line L_j in the gauged equation

    v_r = Σ_{j→r} c_j x_j v_j,     x_j∈R*,  c_j = z exp(i(φ_j-φ_r)).

For rational θ/π=a/q the line label is (h_j-h_r-1) mod q if φ_j=h_j θ. Arbitrary component choices for the gauge are fine: diagonal similarity is invertible, so the test is equivalent for every valid gauge. Let the input groups be the partition of incoming j by L_j; a group has active count |S∩group|. The target is the real line with nonzero vector 1 if r∈S, and zero otherwise.

The exact row criterion is elementary: for distinct active projective lines, their nonzero scalar multiples span a real vector space of dimension at most two. A coordinate can be chosen nonzero in an affine solution set unless it is identically zero there; finitely many proper affine hyperplanes cannot cover a real affine space. If exactly two lines occur, a singleton in one line forces the total contribution of that line nonzero. If three or more lines occur, deleting any individual input still leaves two spanning directions, so no coordinate is identically zero for any target. For one line, two or more nonzero terms can sum to zero; one cannot.

Use at most O(g²+1) greatest-support computations for each of the two target cases r active/inactive:
- No active input: forbid every row-r predecessor; this is viable only with r inactive.
- Exactly one input line: choose that group, forbid all other input groups. If r active, require that line real and its active count at least one. If r inactive, require at least two.
- Exactly two input lines: choose the two groups, forbid all other input groups. For zero target require at least two active terms in both. For nonzero real target, require at least one in each, except that if one line is real the other needs at least two (its total must cancel).
- At least three input lines: forbid no input groups; require at least three groups represented.

In every test additionally forbid r when the target is zero, or require r included when the target is nonzero. Compute the greatest support of §3 with these exclusions. Check it is nonempty and meets the indicated lower bounds and active/inactive status. These checks are sufficient by the row criterion. They are necessary for the case because every feasible support is contained in the greatest support and the required counts are lower bounds (and excluded groups remain absent). The listed cases exhaust every possible support. A loop j=r is simply one of the row-r inputs, and the same tests work with its status linked to that of the target.

Thus the decision is polynomial, including the full rank-deficiency case, and exact for this graph class. No assumptions of generic eigenvector support are used.

## 5. Constructive witnesses and relation to earlier algorithms

The peeling YES in §2 supplies a small-integer B and arbitrary nonzero real weights in the last row, followed by exact kernel computation if an eigenvector is wanted. The YES in §4 supplies a support and the real vector of zeros and ones, and the small integer choices in §3. For the last row solve a linear system in real coefficients with rank at most two. A solution with all free coefficient coordinates nonzero exists by the affine argument; one may find it deterministically by parametrizing the affine solution space and using a polynomial-size integer grid one parameter at a time to avoid the finitely many coordinate-zero hyperplanes. Alternatively substitute powers of one integer parameter into independent free parameters and test a polynomial number of integer values. Every coordinate affine function that is not identically zero becomes a nonzero univariate polynomial of degree at most the free dimension; their product has polynomial degree. At rational representatives the unit phases are powers of exp(iπ/q), up to signs, so all arithmetic is in a cyclotomic field of degree O(q) (real components can be taken via adding conjugates; imaginary components may use a fixed factor i which has degree ≤2 over that field). With q≤n+1 these give polynomial-bit algebraic weights. Undo the diagonal similarity to recover real weights: each nonexceptional line factor was real ±1, and exceptional coefficients were already chosen as real scalars multiplying their prescribed phases.

At irrational θ, gauge consistency can be checked with integer offsets exactly instead of modulo q. The general denominator theorem in [A36 fixed-support closure](exact-support-closure-agent36.md) means a graph class for which such a row or column exists at each tested denominator can have its entire angle set decided by running these tests for q=2,...,n+1. If no eligible exceptional row or column exists at a particular angle, this method reports NOT APPLICABLE, not NO; fall back to another proven algorithm.

This method is independent of the one-feedback-vertex result: it uses a real rectangular subsystem rather than the DAG transfer identity. For example a complete bidirected bipartite graph with two classes of size h has feedback vertex number at least h (each opposite pair is a 2-cycle), and its dense row/column incidence contains K_(h,h). Adding any number of extra intra-class arcs ending at one selected row preserves the gauge hypothesis at π/2. Such graphs are therefore covered by this polynomial-time theorem even though both feedback size and incidence width grow. Conversely acyclic feedback deletion can allow multiple paths of inconsistent length and need not admit the gauge.

## 6. Exact regression and research scope

[Standalone exact Python checker](../sims/one_gauge_exceptional_row_agent36.py) implements the gauge, both peeling algorithms, and the finite exceptional-row cases. It compares with an independent implementation of the fixed-support phase-closure oracle (enumerating every nonempty support), testing every admissible distinguished row, not just the first. Exact local results:

| n | Tests | YES | NO |
|---:|---:|---:|---:|
|2|20|3|17|
|3|171|42|129|
|4|1670|615|1055|
|5|32064|3746|28318|
|6|37643|4710|32933|
|7|40814|5660|35154|
|Total|112382|14776|97606|

All tests passed. For n≤4, enumerate simultaneous-permutation representatives of every loop-allowed pattern, all q=2,...,n+1; for n=5,6,7 generate 3000 seeded random gauge-compatible patterns per order, then check every q and every eligible row. Disconnected patterns included. This finite check is regression evidence, not the proof. The code uses simple repeated scans instead of the linear-time queues described in the proof. No complete Lean formalization claimed.

The unrestricted exact membership problem, and k≥2 exceptional rows with full-rank real subsystem, remain open. The proof supplies a precise new tractable class, a general rank-deficiency shortcut and a transfer reduction, without claiming external priority or a new counted original solution.
