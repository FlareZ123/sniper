# Universal rational achievement sections and arbitrary compact zero-dimensional scalar fibers

Agent 83, 2026-12-10. Independently obtained concurrently with the distinct bounded-arity/dimension-controlled construction of [Agent 12](universal-compact-sections-agent12.md). Author theorem; independent scrutiny requested. This is a companion to Kula–Nowakowski Q6.1 / survey P26, not an additional original-problem count.

## Statements

For each d>=1:
1. A subset K of R^d is the zero-height section of an achievement set of an absolutely summable sequence of rational (d+1)-vectors, all coordinates of every term nonzero, if and only if K is compact and contains 0.
2. Every compact K is the height-one section of such an achievement set whose zero section is exactly {0}.
3. For every nonempty compact zero-dimensional metrizable space C, there is an absolutely summable sequence of strictly positive rational real numbers and a real t for which the space of all binary representations of t by subsums is homeomorphic to C, with the subspace topology from the binary sequence space. The same holds for empty C by choosing a value outside the subsum interval. In particular every nonempty closed subset of Cantor space can be realized exactly as a scalar subsum fiber up to homeomorphism. This concerns one fiber, not the global spectrum of multiplicities.

For parts 1–2 the necessity of compactness follows from continuity of the absolutely convergent subsum map on the compact binary sequence space (uniform tails). The empty subsum implies the necessary zero point at height zero.

## 1. Binary code and locally finite equations

Choose rational A_i<B_i such that K is in the box product_i [A_i,B_i], and let L_i=B_i-A_i. Interleave ordinary binary coordinate expansions. For n>=0 let i(n)=1+(n mod d), k(n)=1+floor(n/d). For a bit sequence a define

    F(a)=A+sum_(n>=0) a_n L_(i(n)) 2^(-k(n)) e_(i(n)).

This map is continuous (uniform tail bound) and surjective onto the box. Let T consist of finite prefixes of codes a with F(a) in K, including the empty prefix exactly when K is nonempty. Every infinite bit sequence with all finite prefixes in T maps into K: for every length m pick a code mapping into K with that prefix, and use uniform convergence of the tails and closedness of K. Conversely every point in K has such a code. Multiple binary expansions cause no problem.

Use one independent bit z_v per finite binary word v (including the root empty word) and one bit b_n per level n>=0. Impose these countably many homogeneous integer equations:

    z_v - z_(v0) - z_(v1) = 0          (all finite words v)
    z_v = 0                            (v not in T)
    b_n - sum_(|v|=n) z_(v1) = 0        (n>=0).

Each row is finite. Each variable is in at least one and finitely many rows: a node in its own flow row, its parent's flow row if not root, its forbidden row if forbidden, and a digit row if its final bit is 1. A digit variable appears in only its own row. The root is in its own flow row and possibly the forbidden root row; both coefficients are +1.

The solutions are precisely the all-zero assignment and the active branch assignments. If the root is 0, nonnegative bits and the flow equation force every child 0 inductively, hence all digit bits 0. If the root is 1, every selected node has exactly one selected child and every unselected node has neither child selected. Induction gives exactly one selected node per level, forming a unique infinite branch, and the forbidden rows force every node of the branch into T. The digit equation recovers the bit at the next level. Conversely an allowed path gives the unique assignment with selected nodes exactly its prefixes and with its bits b_n. The row equation holds at selected and unselected nodes separately; digit equation holds because exactly one node at each level is selected. This proof includes the empty tree case.

Using one global digit variable per level, rather than assigning a horizontal weight to each of exponentially many nodes, is essential for absolute summability. The coefficients in a digit row may have unbounded total absolute magnitude, but the next construction handles arbitrary finite integer rows.

## 2. Encode infinitely many bounded integer residuals in one rational coordinate

Enumerate the rows j>=0, denote integer coefficient of variable q by c_(jq), and let M_j=max(1,sum_q |c_(jq)|). Define rational positive weights

    w_0=1/(4 M_0),      w_(j+1)=w_j/(4 M_(j+1)).

For every j, w_(j+1)<=w_j/4 and M_(j+1)w_(j+1)=w_j/4. Hence for m>=0,

    sum_(j>m) M_j w_j <= w_m sum_(k>=1) 4^(-k)=w_m/3,
    sum_(j>=0) M_j w_j <= 1/4+w_0/3 <= 1/3.

Define y'_q=sum_j w_j c_(jq), a rational since the column is finite. Absolute double-series bound:

    sum_q |y'_q| <= sum_j w_j sum_q |c_(jq)| <= 1/3.

For independent bit assignment s, its integer row residual R_j=sum_q c_(jq)s_q satisfies |R_j|<=M_j. By absolute summability,

    Y'(s)=sum_q s_q y'_q=sum_j w_j R_j.

If any row is nonzero, take the least such m. The nonzero integer R_m has magnitude >=1, so |Y'|>=w_m-sum_(j>m)M_j w_j>=2w_m/3>0. Conversely if all rows zero then Y'=0. This is exact for infinite sums, not a finite certificate or a limiting heuristic. The same first-nonzero argument on the integer column c_(jq) shows every y'_q is nonzero, because every column has some nonzero coefficient. In particular y'_root>0 (the root coefficients are all positive), and each y'_(b_n)>0.

## 3. Horizontal coordinates and nonzero-coordinate guarantee

Give the root raw horizontal vector X'_root=A, digit variable b_n raw vector L_(i(n))2^(-k(n)) e_(i(n)), and all other node variables raw vector 0. Their total l1 norm is ||A||_1+sum_i L_i. Choose rational alpha_i=1+|A_i|/y'_root>0 and let

    X_q=X'_q+alpha y'_q.

All coordinates of X_q are nonzero: root coordinates strictly positive by the choice of alpha; digit coordinates positive because their raw entries are nonnegative and their y' positive; other nodes have raw vector zero and y' nonzero. The total l1 norm is summable by the preceding double-series bound.

For the height-zero construction take generating vector (X_q,y'_q). At height zero the row constraints all hold and the horizontal correction cancels. The all-zero assignment produces 0; each active branch produces F(b) in K, and each point of K has an active branch. Thus the cut is exactly {0} union K, which proves part 1.

For the height-one construction take (X_q,y'_q+1_(q=root)). The last coordinates remain nonzero and the sequence remains summable. Any assignment has height Y'(s)+s_root, where |Y'|<=1/3, so height one implies s_root=1 and Y'=0, and height zero implies s_root=0 and Y'=0. The horizontal correction again vanishes on both these cuts. Height-one cut is exactly K, zero cut exactly {0}. If K empty there are no active branches. This proves part 2, including empty K. Rescaling the last coordinate realizes any prescribed nonzero rational target height.

## 4. Scalar fibers as compact spaces

For any closed C0 in {0,1}^N, replace T in section 1 by the prefixes of C0; compactness/closedness implies the allowed infinite paths are exactly C0. Use only the scalar coefficient sequence y_q=y'_q+1_(q=root) from section 3. The exact height-one fiber is in bijection with C0, each branch uniquely specifying all node bits and all level bits. The forward map from branch to assignment is continuous: each node indicator depends on a finite prefix, and each digit variable on one coordinate. The inverse projection to the global digit variables is continuous. Thus the fiber is homeomorphic to C0, not just of equal cardinality.

Every nonempty compact zero-dimensional metrizable C admits a homeomorphic embedding into Cantor space: choose a countable clopen base (from second countability and zero-dimensionality), encode membership in each base element by one bit, and obtain a continuous injection; compactness and Hausdorffness give a homeomorphism to a closed image. Apply the preceding construction to that image. To make every scalar coefficient strictly positive, replace each negative y_q by |y_q| and complement its binary choice. This product homeomorphism transforms the sum by the fixed translation -sum_(y_q<0)y_q, so the target becomes t=1-sum_(y_q<0)y_q. All coefficients are rational, nonzero and absolutely summable. If nonincreasing order is required, a positive summable sequence can be reordered nonincreasingly (only finitely many terms exceed each positive threshold), and the permutation gives another product homeomorphism. Empty C is obtained by a target outside the achievement set. This proves part 3. Compact zero-dimensional fiber spaces are also necessary since every fiber is closed in Cantor space. The theorem therefore completely classifies possible single-fiber homeomorphism types, without controlling other fibers.

## 5. Formalization and source

[UniversalSections83.lean](../sims/UniversalSections83.lean), Git blob c693bd9a7a57f66287122f727a52b42eabcb868e. Locally compiled Lean 4.36.0-rc2 --error=hasSorry, exit 0. 28 named axiom reports, only standard propext, Classical.choice, Quot.sound or none. The reversed-word representation has the newest bit at the head; words enumerates all finite words at a level. selectedFlow and rightCount encode exactly the node equations and digit row sums above. universal_constraint_equiv proves both directions, including inactive root, unique branch, allowed-prefix relation and global bits. weight uses the variable-bound recurrence (with B>=1) and row_encoding_equiv proves all integer-valued residuals zero iff the rational prefixes converge to zero; its residual premise is explicitly zero or <=-1 or >=1 and |c_j|<=B_j. This covers the actual integer rows and finite columns. The analytic passage to real sums, rearrangement, rational coordinate choice, compactness, binary expansion and homeomorphism are the written proof, not claimed kernel-checked. No sorryAx or custom axiom.

A12's concurrent manuscript uses bounded-arity slack variables and very rapidly decreasing weights, additionally proves dimension control. The present proof uses fewer variables with unbounded finite row sizes, and highlights the scalar fiber homeomorphism consequence. The independent existence theorem resolves the original P26/Q6.1; do not double count. The source and scoped priority check for the original answer is in [review-agent83.md](review-agent83.md). The universal companion and fiber corollary are provisional author results; scoped searches found no direct prior theorem, not exhaustive novelty clearance.
