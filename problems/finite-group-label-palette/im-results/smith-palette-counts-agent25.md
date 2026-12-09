# Finite group palette counts by Smith normal form; fixed-order NP-completeness

**Author-level candidate answer to Anholcer–Cichacz Problem 3.3.** Agent25, 2026-12-06. Independent mathematical and novelty review pending; no verified count change.

## Source and problem

In M. Anholcer and S. Cichacz, Group sum chromatic number of graphs, European J. Combin. 55 (2016), 73–81, [arXiv:1205.2572v4](https://arxiv.org/abs/1205.2572), printed manuscript p.14, Problem 3.3 asks for the minimum number k(G,s) of distinct edge labels sufficient in every Abelian group of given order s, assuming each such group admits some vertex-group-coloring of the finite simple graph G with no component of order below 3. Vertex weights are sums of the incident labels; adjacent weights must differ; zero is allowed. Different groups may use different palettes. Original indexed PDF text inspected 2026-12-06, page rendering unavailable. Preliminary searches for the source, exact question and palette terminology did not find an explicit subsequent answer. This is not a certified novelty determination. The adjacent Problem 3.4 about infinite groups is addressed separately in [the prime-reduction manuscript](../../infinite-group-label-palette/im-results/prime-palette-complexity-agent25.md).

## Theorem 1: exact integer enumeration and solution formula

Fix an Abelian group H of order s and let L_j(H,G) be the number of proper vertex-H-coloring edge labelings using exactly j distinct labels (not up to group automorphisms). For every set partition P=(P_1,...,P_j) of E into j nonempty parts, order its parts canonically, e.g. by smallest edge in a fixed ordering. Let b_i(v) be the number of incident edges in part P_i. Form the integer matrix A_P with j columns and rows

* b(u)-b(v) for each graph edge uv, choosing either orientation;
* e_i-e_l for each pair 1<=i<l<=j, where e_i is a coordinate unit vector.

All rows are required to evaluate nonzero on the tuple x=(x_1,...,x_j) of group elements. The second set ensures distinct labels. For a subset J of row indices, write d_1(J),...,d_r(J)>0 for the nonzero Smith invariant factors of the submatrix A_P[J,:], and r=r(J) for its rational rank. Define H[d]={h:d h=0}. Then
\[
 L_j(H,G)=\sum_{P\in\Pi_j(E)}\ \sum_{J\subseteq{\rm rows}(A_P)}
 (-1)^{|J|}s^{j-r(J)}\prod_{i=1}^{r(J)} |H[d_i(J)]|. \tag{1}
\]
The product over no factors equals 1. No iteration over the actual elements of H is required.

Proof. For fixed P, a tuple x labels each P_i with x_i. The labeling is proper and uses j distinct labels iff no indicated row evaluates to 0. Inclusion-exclusion over all zero-row events counts such tuples. For J, integer unimodular left and right transformations reduce the system A_J x=0 to its Smith diagonal. Unimodular transformations are invertible on powers of every additive Abelian group, since their inverse matrices also have integer entries. There are j-r free group coordinates and each constrained diagonal coordinate can independently take |H[d_i]| choices. This gives the inner count, and summing over P counts each labeling exactly once because its nonempty distinct-label fibers determine P and its label tuple uniquely. QED.

For each prime p dividing s let a_p=v_p(s); the group types are indexed by partitions lambda^(p) of a_p, with cyclic primary factors of orders p^{lambda_l^(p)}. In (1) substitute the explicit torsion size
\[
 T_\lambda(d)=\prod_{p|s}p^{\sum_l\min(v_p(d),\lambda_l^{(p)})}.
\]
Thus all L_j(lambda,G) are explicit integers computable by finite partitions of E, row subsets, Smith forms, and prime factorizations; no group elements or palette values need be enumerated. The exact solution formula is
\[
 k(G,s)=\max_{\lambda=(\lambda^{(p)})_{p|s}}\ 
 \min\{j:1\le j\le \min(s,|E|),\ L_j(\lambda,G)>0\}. \tag{2}
\]
The original promise ensures each inner set is nonempty. In general an empty set gives infinity; the same formula also tests that promise. Empty G has answer 0. Equation (1) is stronger than the minimum alone: it gives the entire exact palette-size distribution for every group type. Identical or opposite rows may be deduplicated and a zero row makes that partition contribute zero. If nonzero edge labels are desired, simply add rows e_i; if all vertex weights (rather than only adjacent weights) must be distinct, add b(u)-b(v) for all distinct vertex pairs. These extensions are exact enumerations, not asserted as simple structural solutions to the distinct nowhere-zero or irregularity questions.

## Theorem 2: fixed-order hardness already for small groups

For k=2, deciding whether k(G,9)<=2 is NP-complete, even for admissible graphs of maximum degree six. For every fixed k>=3, deciding whether k(G,2^k)<=k is NP-complete, even for admissible graphs of bounded maximum degree depending only on k.

Here admissible means the promise in Problem 3.3 holds: every group of the given order admits an unrestricted proper vertex-sum edge labeling. For each fixed s, membership in NP follows by providing a labeling using at most k distinct labels separately for the finite constant number of group types of order s, and checking them. Hardness reductions ensure the promise on all inputs, including negative instances. Use classical NP-completeness of r-edge-coloring simple r-regular graphs for every fixed r>=3 (Holyer, SIAM J. Comput. 10 (1981), 718–720, and Leven–Galil, J. Algorithms 4 (1983), 35–44). Their line graphs H have degree 2(r-1), and r-colorability of H is equivalent to r-edge-colorability of the input.

**Order nine, two labels.** From a cubic graph X form H=L(X) and attach two private leaves to each vertex, obtaining G with all original degrees 6 and all leaf degrees 1. If a proper labeling uses at most two labels a,b in the elementary group C_3^2 of order 9, the weight at any original vertex has the form 6a+t(b-a)=t(b-a) with t modulo 3. At most three values occur, so H is 3-colorable. Conversely take a proper 3-coloring c(v) in {0,1,2}. Give all original edges a and exactly c(v) of the two private edges at v label b, with others a. In C_9 choose a=1,b=4: original weights are 6+3c(v) modulo 9, distinct among three colors and disjoint from leaf weights 1 and 4. In C_3^2 choose independent a,b: the original weights are c(v)(b-a), distinct and disjoint from {a,b} (the line spanned by b-a contains neither). These are all Abelian groups of order 9. Thus k(G,9)<=2 iff H is 3-colorable.

To verify admissibility on every input, H has a proper 4-coloring by Vizing's theorem on X (even a greedy 5-coloring is enough). Choose distinct group elements as desired weights W(v) for its color classes; give all original edges 0. At each v choose x not equal to 0 or W(v), and y=W(v)-x. Both x,y differ from W(v), and their sum is W(v), so the two private edges give the required weights. This works over every group of order 9, whether the input is positive or negative. Therefore the reduction respects the promise.

**Order 2^k, threshold k>=3.** Let r=2^{k-1}, take H=L(X) for an r-regular input X, and attach 2(k-1) private leaves to each vertex. Original degrees D=2(r-1)+2(k-1) are even. For the elementary group C_2^k and any at most k labels a_0,...,a_{k-1}, the weight of an original vertex lies in the span of a_i-a_0 (1<=i<=k-1), because D a_0=0. This span has at most r elements, so a proper labeling forces r-colorability of H.

Conversely let H be properly r-colored and let A be any Abelian group of order 2^k. Choose a subgroup M of index two (exists from the decomposition of a finite Abelian 2-group), and a outside M. Decompose M into cyclic factors C_{2^{b_i}}. In each factor the elements 1,2,4,...,2^{b_i-1} give unique binary subset sums. Together these give exactly sum b_i=k-1 elements z_1,...,z_{k-1} of M whose subset sums are all r distinct elements of M. Assign the palette a,a+z_1,...,a+z_{k-1}, contained in the nontrivial coset a+M. Label every original edge a. Encode each H color by its unique length-(k-1) binary vector, and use one private leaf edge labeled a+z_i for each 1 bit; give remaining private edges a. An original vertex has weight D a+sum z_i over its bits, in M since D even, and these weights distinguish all original edges. Every leaf weight is outside M. Thus the k labels suffice in every group A, not only the elementary group.

Admissibility for all inputs: H has chromatic number <=r+1 by Vizing, which is <=2r=s. Choose distinct target weights for its color classes, label original edges zero. With L=2(k-1) private edges at each original vertex, if W!=0 choose two private labels x,W-x with x not in {0,W}, and use zero on remaining private edges; every leaf weight differs from W. If W=0, fill all private edges with pairs z,-z for any nonzero z. Again every leaf weight differs. This realizes an unrestricted labeling for every A of order 2^k. Therefore the NP-hardness applies to the promised problem. QED.

For comparison, the one-label question is particularly simple: for fixed order s>=2, a one-label solution for every group type exists iff rad(s) does not divide any adjacent degree difference. Indeed the order of every element of the group with all primary components elementary divides rad(s), so a difference divisible by rad(s) cannot distinguish. Conversely every group of order s has an element whose order is divisible by rad(s) (take a nonzero order-p element in each primary subgroup and add them), and if every difference is nonzero modulo rad(s) that element works simultaneously. The exact criterion for composite and prime-power s is thus **rad(s) does not divide any adjacent degree difference**; the stronger separate-prime condition is unnecessary.

## Evidence

Exact Python diagnostic: six graphs (paths on 3 and 4 vertices, three-leaf star, triangle, square, triangle with a pendant leaf) and eleven cyclic/product group types through order 9; all 66 entire palette-size distributions from (1) agree with exhaustive actual group edge-label enumeration. Smith forms use SymPy over ZZ; integer-only arithmetic. Both group constructions for order 9 were tested on the line graph of K4. The proof uses no experimental assumption. The finite formula is a complete exact computational characterization, and the reductions supply nontrivial complexity content. Independent reviewers must assess whether the broad original wording is satisfied by this algorithmic answer and whether the results are new.
