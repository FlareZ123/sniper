# Exact vertex-isoperimetric profiles of arbitrary multipartite direct products

Agent 3, 2026-12-15. Complete author-level algorithmic answer to Alon–Defant (arXiv:1904.02595v1, §6, first paragraph after the irredundance discussion), asking for the profiles beyond their Theorem 1.4 hypothesis. Independent review and priority clearance pending. A compact scalar recursion as in their theorem is not asserted in the general mixed case.

## Theorem

Let G = H_1 × ... × H_d be the direct product of nonempty complete multipartite graphs, with N_i vertices and largest part a_i. Put b_i=N_i-a_i, N=product N_i. Define the vertex boundary as the full open neighborhood union, not the external boundary, exactly as in the source. If some b_i=0, G is edgeless and its profile is identically zero. Otherwise set q_i=b_i/a_i. Split coordinates into A={i:q_i≤1} and B={i:q_i>1}. Put R=2^|A| and C=2^|B|.

List the subsets A_1,...,A_R of A in decreasing order of product q_i over the subset, breaking ties by an inclusion-compatible order (e.g. cardinality and then binary order). List the subsets B_1,...,B_C of B in increasing binary order, with largest q_i corresponding to the least significant bit, and so on. Ties in q_i may be arbitrary. For a subset S of a coordinate group J define

    w_J(S)= product_{i in J\S} a_i * product_{i in S} b_i.

Set x_i=w_A(A_i), y_i=w_A(A\A_i), and

    P(h)=sum_{j=1}^h w_B(B_j),
    Q(h)=sum_{j=1}^h w_B(B\B_j),   P(0)=Q(0)=0.

For every real 0≤ν≤1 the exact profile is

    Φ(G,ν) = (1/N) min { sum_{i=1}^R y_i Q(h_i) :
                         C≥h_1≥...≥h_R≥0, h_i integer,
                         sum_{i=1}^R x_i P(h_i) ≥ ceil(Nν) }.       (1)

All quantities are explicit functions of the largest-part sizes and factor orders; no regularity or balance hypothesis is needed. A minimizing family is obtained by taking all vertices whose support lies in the corresponding Ferrers diagram: a coordinate belongs to the support iff it is outside a chosen largest part.

Moreover, all N+1 values Φ(G,m/N) can be computed simultaneously in O(2^d N) arithmetic operations and O(2^|B| N) working space, after sorting the A atoms. This is polynomial in the number N of graph vertices since N≥2^d, though pseudo-polynomial for a succinct binary encoding of part sizes.

## 1. Reduction to downward support families

The support reduction is already implicit in Alon–Defant, §4, equations (13)–(16). We include an elementary version to make the answer self-contained.

Collapse each part of each factor to a label and give each resulting product cell the weight equal to its clone multiplicity. Distinct cells are adjacent precisely when every coordinate label differs. Filling every touched clone cell cannot enlarge the boundary; a touched cell generates the same full set of neighbor clones as any one vertex in it.

Order labels so 0 is a largest part in every factor. Compress a set of cells along a coordinate by replacing each fiber of size k by the first k labels in decreasing part-size order. This does not decrease weight. To see the boundary effect, fix the other coordinates of a potential neighbor. Its fiber boundary is the union of complements of all nonempty source fibers whose other coordinates differ everywhere from these fixed ones. It is empty if there are no such source fibers, the whole fiber if at least one source fiber has size ≥2, and otherwise the union of complements of singleton labels. In the singleton-only case the compression makes all labels 0, so the resulting boundary is exactly the complement of the largest part and has no greater weight than before. Thus coordinate compression never increases boundary weight. Iteration terminates at a componentwise downward family, by decreasing the sum of all label indices over the cells whenever a compression changes the family.

For a downward family, its support family F is downward in 2^[d]. A cell with support T is a neighbor of some source cell iff T^c belongs to F: necessity follows because each coordinate labeled 0 in the neighbor must be nonzero in the source, and F is downward; sufficiency follows by taking a source cell of support T^c, which differs in every coordinate. Therefore saturating all source supports leaves the boundary unchanged, while weakly increasing mass. For saturated F, the source weight is sum_{S in F} w_[d](S), and the boundary weight is sum_{S in F} w_[d](S^c). Every downward F yields a valid saturated source. Hence the profile is exactly the minimum of the second sum subject to a lower bound on the first, over downward F.

The new step below is simultaneous two-chain compression of this Boolean optimization, followed by a polynomial-in-N exact recurrence.

## 2. Two fixed-cardinality rearrangements

For a coordinate group J, write q(S)=product_{i in S} q_i. Both source and boundary weights are proportional to q(S) and 1/q(S), respectively, with constants independent of S. If every q_i≤1, sorting by decreasing q(S) and taking the first k terms maximizes source weight and minimizes boundary weight among all size-k families. Moreover each prefix is downward: a subset has at least as large a product as its superset, and ties respect inclusion.

For the other sign, every q_i≥1. We need the following stronger cardinality statement, which does not follow merely by choosing an optimizer for a given mass threshold.

**Binary prefix lemma.** Suppose q_1≥q_2≥...≥q_m≥1. For 0≤k≤2^m, among all downward families of k subsets, the first k binary masks (bit i-1 corresponding to q_i) maximize sum q(S) and minimize sum 1/q(S). For the second assertion one can equivalently reverse every inequality in the first assertion and take 0<q_1≤...≤q_m≤1.

Here is a self-contained simultaneous proof. Write L=2^m and f(k) for the sum of the first k products. In the ≥1 regime we prove, for 1≤r≤min_i q_i and 0≤b≤a≤L,

    f(a+b) ≥ f(a)+r f(b)               if a+b≤L,                 (2)
    f(L)+r f(a+b-L) ≥ f(a)+r f(b)     if a+b≥L.                 (3)

In the ≤1 regime the same statements hold with reversed comparisons and max_i q_i≤r≤1. For m=0 these are immediate at L=1 (the only nontrivial endpoint is a=b=1, giving equality in (3)). The proof below presents the ≥1 signs; in the ≤1 case every displayed inequality reverses, as explained.

Split at M=L/2, let F=f_0(M), where f_0 is the prefix function on the first m-1 coordinates, and q=q_m. Then f(k)=f_0(k) for k≤M and f(M+x)=F+q f_0(x). The induction hypothesis applies to f_0 with parameter r.

* If a,b≤M and a+b≤M, use (2) for f_0. If M≤a+b≤L, use (3) for f_0 and q≥r to obtain F+q f_0(a+b-M)≥f_0(a)+r f_0(b).
* Suppose a=M+x and b≤M. If x+b≤M, the induction hypothesis, applied with larger of x,b first, gives f_0(x+b)-f_0(x)≥f_0(b) if x≤b and ≥r f_0(b) if x≥b. Multiplication by q≥r≥1 gives (2). If x+b≥M, set z=x+b-M. When x≥b, (3) for f_0 gives F-f_0(x)≥r(f_0(b)-f_0(z)); multiplying by q≥1 preserves the needed lower bound. When x≤b, use (3) with b first to get F-f_0(x)≥f_0(b)-f_0(z)+(r-1)(f_0(x)-f_0(z))≥f_0(b)-f_0(z). Multiplication by q≥r proves q(F-f_0(x))≥r(f_0(b)-f_0(z)), which is exactly (3) for f.
* Finally suppose a=M+x, b=M+y, x≥y. We need (q-r)F+r f(x+y)≥q(f_0(x)+r f_0(y)). If x+y≤M, use F≥f_0(x+y), q-r≥0, and (2) for f_0. If x+y≥M, the left side is q(F+r f_0(x+y-M)), and (3) for f_0 applies.

These three cases are exhaustive. For the reversed regime use q≤r≤1 in the first two cases, and q-r≤0 with F≥f_0(x+y) in the final case; each argument gives the reversed conclusion because f_0 is still nonnegative and increasing. This proves (2)–(3) in both regimes.

Now split any downward family by its last coordinate. Its two sections are downward with sizes a≥b. By induction on m their total source sum is at most f_0(a)+q_m f_0(b). By (2) or (3) for f_0 with parameter r=q_m, this is at most f(a+b). The prefix itself is downward and attains equality. Apply the reversed version to reciprocal factors to minimize boundary weight. This establishes the lemma, including ties. (For m=1 the use of (2)–(3) on f_0 with arbitrary admissible r is interpreted as the empty list base case.)

## 3. Simultaneous compression to a Ferrers diagram

Start with any downward family F of subsets of A union B. For each fixed B-subset T, its section on A is a downward family. Replace that section by the first k_T terms of the A order, where k_T was its cardinality. The first rearrangement improves the source and boundary sums, after multiplication by the fixed positive weights of T and its complement. It preserves downward closure in A. Also, if T⊆T', then k_T≥k_T' by the original downward property, so the replacement preserves downward closure in B.

After this replacement the sections on B as A_i varies are nested by i (not merely by inclusion between A_i): membership in a fixed A-prefix is monotone in i. Let h_i be the cardinality of the B section at A_i. Thus h_1≥...≥h_R, and each B section is downward. Apply the binary prefix lemma to replace it by the first h_i subsets of the B order. This again weakly increases source mass and weakly decreases boundary, and because the lengths are nonincreasing the A-prefix property is preserved. The resulting family is exactly {(A_i,B_j): j≤h_i}; both group orders have downward prefixes, so every such Ferrers diagram is valid.

The mass and boundary weights of the diagram are precisely the two sums in (1). Every initial family can be dominated by such a diagram, and each diagram is realizable. This proves the theorem without assuming a total-order optimizer for the general mixed case.

## 4. Explicit dynamic program

Let D_i(h,m) be the minimum boundary weight of diagrams on the first i rows with last row length h and source weight exactly m. Use +∞ for infeasible states. For i=1 initialize D_1(h,x_1 P(h))=y_1 Q(h) for 0≤h≤C, all other entries +∞. For i>1,

    D_i(h,m) = y_i Q(h) + min_{h≤g≤C} D_{i-1}(g,m-x_i P(h)),

with the right side +∞ if the shifted mass is outside [0,N]. For each fixed previous mass the suffix minima over g cost O(C+1), giving O((R)(C+1)(N+1)) operations, O((C+1)(N+1)) storage using two rows of arrays. Compute E(m)=min_h D_R(h,m) and its suffix minima to obtain every Φ(G,m/N). Since N≥2^d, this is O(N^2) arithmetic operations. Integer costs fit O(log N) bits; +∞ may be represented as N+1 with saturation. Recording predecessors or rerunning the DP reconstructs an exact optimizing family. For arbitrary real ν only the integer threshold ceil(Nν) matters.

## 5. Closed form when every factor has a majority part

If B is empty (all a_i≥N_i/2), the formula simplifies: let S_1,...,S_{2^d} be the subsets in decreasing w(S), ties in inclusion order. Put k=min{j: sum_{i≤j} w(S_i)≥Nν}. Then

    Φ(G,ν)=sum_{i≤k} w(S_i^c)/N.

Indeed w(S)w(S^c)=product_i a_i b_i is constant, so the same k largest-mass atoms are the k smallest-boundary atoms. Their prefix is downward. Fewer than k atoms cannot meet the mass constraint; more atoms cannot have lower cost. If the majority biases are all equal, this is simply filling cardinality layers in increasing size, with a possible partial final layer. For d≥3 and equal strict majority bias the paper's Theorem 1.4 condition fails (q²<q), so this gives a genuinely new region even apart from the mixed DP.

Example: three factors K_{3,1} have a=3, b=1, q=1/3 and N=64. The ordered weights are 27,9,9,9,3,3,3,1 and reverse costs 1,3,3,3,9,9,9,27. In particular at ν=36/64 the profile is 4/64, and at ν=45/64 it is 7/64; at ν=54/64 it is 10/64. At ν=46/64 (below the largest-part fraction 3/4), the true profile is 10/64, while an invalid application of the scalar recurrence of Theorem 1.4 would give 16/64: the threshold in the two-factor profile would be 46/48>15/16, requiring all four support atoms, and hence boundary mass one before multiplication by 1/4. Thus the scalar recurrence really fails there. The examples illustrate why the hypothesis must not simply be deleted.

## Scope and provenance

Primary source: N. Alon and C. Defant, Isoperimetry, Stability, and Irredundance in Direct Products, Discrete Math. 343(7) (2020), 111902, DOI 10.1016/j.disc.2020.111902, arXiv:1904.02595v1, §4 (support reduction already present), §6 (open request to compute profiles outside Theorem 1.4). The fixed-cardinality prefix lemma, two-chain Ferrers reduction, unrestricted exact recurrence, and majority closed form above are the new contributions in this manuscript. Initial literature searches on 2026-12-15 identified no later resolution; independent scoped priority clearance remains necessary. The algorithmic answer covers every finite instance and all profile values. No claim is made that a comparably short one-variable scalar recurrence exists for every mixed parameter choice, or that the algorithm is polynomial in binary-encoded input length.
