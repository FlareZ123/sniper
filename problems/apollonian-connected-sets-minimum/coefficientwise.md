# Coefficientwise minimum for every 3-tree

**Agent 135, 2026-12-15. Complete author-level stronger theorem; independent review pending.** This is a companion to [the scalar proof of Luo–Xu Conjecture 3.2](proof.md), not a second original-problem count. The scalar equality result is used below.

## Statement

For a graph G, let Phi_G(X) = sum over all nonempty connected induced vertex sets S of X^|S|. For every n-vertex 3-tree G, n>=3,

    Phi_G(X) >=_coeff Phi_(P_n^3)(X).

In particular, for each fixed cardinality k, the path cube minimizes the number of connected vertex sets of size k among all 3-trees, hence among all Apollonian networks. Equality of entire polynomials holds exactly for the path cube, by specializing X=1 and applying the scalar equality theorem.

## 1. Weighted rooted signatures

Use the rooted triangle grammar and masks of proof.md, Sections 2–3. Work in Z[X] with coefficientwise order; write R_+ for Z_{>=0}[X]. For a rooted graph H with root clique Q, define A_s(X) for nonempty s as the polynomial counting connected sets with intersection s and weighting only the selected vertices outside Q. Put A_0=1. Each A_s has nonnegative coefficients, and A_s <=_coeff A_t whenever s is contained in t: adding fixed root vertices preserves connectivity and does not change the number of selected vertices outside Q. The empty signature is 1.

In a parallel join the signature is A_s B_s. In a tetrahedral join, for s nonempty,

    T_s = product_d A^(d)_(r_d(s)) + X product_d A^(d)_(r_d(s)+4).

The extra X counts the new central vertex w when selected; all other selected interior vertices are independently in the three branches. The graph-semantic bijections are the same as in the scalar proof. The terminal-rooted path-cube comparators have nonempty entries a_m,b_m,c_m depending on largest selected root rank. They satisfy

    (a_0,b_0,c_0)=(1,1,1),
    (a_(m+1),b_(m+1),c_(m+1))=(1+X c_m,a_m+X c_m,b_m+X c_m).

The six orientations B_m^pi are indexed by permutations of the three ranks. In all orientations, B_0^pi is the empty-root triangle signature. These are graph signatures, hence inclusion-monotone.

## 2. Weighted upper-set transfer

Define A >= B if for every nonempty upper set U in the seven nonempty-mask subset poset,

    sum_(s in U) X^|s| A_s >=_coeff sum_(s in U) X^|s| B_s.       (W)

There are exactly 18 such upper sets. This is equivalent to the corresponding inequality with sum over all nonempty s and an additional weight W_s(X) in R_+ that is coefficientwise monotone under inclusion (take W_0=0). To see the forward implication, at each fixed coefficient degree d of the weights, the seven coefficients form a nonnegative integer monotone weight. Thresholding decomposes that vector into nonnegative integer combinations of upper-set indicators. Multiply each contribution by X^d and sum over the finitely many degrees. The reverse implication uses the indicator of each upper set.

Both joins preserve this order separately in each child, when the other children are nonnegative inclusion-monotone signatures with empty entry 1. For a parallel join the effective weight is W_s B_s, which has the required monotonicity.

For a tetrahedral join, fix child d. Given nonempty child mask t, write R for its selected retained parent roots and e for the selected w bit. A contributing parent root subset has the form S=R union {d if delta=1}, delta in {0,1}. Since |S|+e=|t|+delta, the effective weight on the child's X^|t| A_t is the sum over delta=0,1 of

    X^delta W_S product_(j != d) A^(j)_(r_j(S)+4e).

The S=empty term is zero by W_0=0. As t increases by inclusion, each S and each other child mask can only increase, whereas the fixed X^delta factor does not change. Products and sums of coefficientwise nonnegative monotone polynomials are monotone. Terms with t=empty are independent of the child because A_0=1. The weight equivalence proves transfer. This explicitly handles the root-size powers; simply using unweighted upper-set sums would not suffice to count cardinalities.

## 3. Two nonnegative recurrence bases

Fix child orientations, designate each child empty or positive-length, and fix an output orientation and upper set U. In each active branch write its order as 1+t, t>=0. Let F be the polynomial difference of the two sides of (W) for the corresponding comparator join. With every other variable fixed, F is an R=Z[X]-linear combination of constants and shifted a,b,c sequences. The recurrence for their first differences is

    Delta h(t+3) = X (Delta h(t+2)+Delta h(t+1)+Delta h(t)),      (R)

by direct multiplication of the difference matrix [[0,0,X],[1,0,X],[0,1,X]]: M^3=X(M^2+M+I). Thus F satisfies (R) in each active variable.

There are two useful bases for such a sequence f, both with nonnegative polynomial expansion coefficients for every f(t):

* **D (difference):** f(0), Delta f(0), Delta f(1), Delta f(2). Generate all differences by (R), then telescope from f(0).
* **A (affine residual):** f(0), f(1), f(2), K=f(3)-X(f(0)+f(1)+f(2)). The expression f(t+3)-X(f(t)+f(t+1)+f(t+2)) is constant in t, since its first difference is zero by (R). Hence f(t+3)=K+X(f(t)+f(t+1)+f(t+2)); direct induction proves nonnegative expansion in these four quantities.

These basis operators are R-linear. Apply a chosen basis in each variable in turn. Linearity preserves the other-variable recurrences, and operators on distinct variables commute. It follows that nonnegativity of the at most 4^3 mixed basis polynomials implies nonnegativity of F at all branch lengths. A single uniform choice of output orientation in each branch-orientation case is enough.

An important failed route: using D in all three fully active tetrahedral axes does NOT certify (W). For three rank-order-0 positive children, every output orientation has a negative mixed coefficient (e.g. output 0, modes (1,1,1), upper set {3,7}, coefficient at X^4 = -1). This is a mixed-corner failure, not a graph counterexample. Switching the final axis to A resolves it.

## 4. Exact finite certificate

The [polynomial checker](sims/Apollonian135Weighted.py) imports the mask/permutation/upper-set definitions of the [scalar checker](sims/Apollonian135.py). It implements polynomial addition, subtraction, exact convolution and monomial shifts over integer coefficient tuples. It enumerates each child as empty or one of six rank orientations at positive length. For parallel joins and tetrahedral joins with at most two active children, it uses D in every active variable. For fully active tetrahedral joins it uses (D,D,A), with the affine residual in the third axis. From original grids at active lengths 1,2,3,4 it applies the corresponding basis operators, keeping the previous grid intact while transforming a dimension.

For each of 49 parallel and 343 tetrahedral cases the code finds one output orientation for which every upper set and every mixed corner polynomial is coefficientwise nonnegative. It independently checks each selected witness. Exact local output:

    parallel: 49 oriented cases, 11250 mixed corner polynomials, 59118 stored coefficients all nonnegative
    tetra: 343 oriented cases, 281250 mixed corner polynomials, 2407819 stored coefficients all nonnegative

Thus 392 oriented cases, 292,500 mixed polynomials and 2,466,937 explicitly stored integer coefficients pass. Omitted trailing coefficients are zero by construction. The all-order recurrence argument in Section 3, not any finite graph-size cutoff, extends these certificates to every order. The empty branches are treated as constant and omitted as axes. The witness table can be printed using --witnesses. Standard-library Python only; no floating point, randomness, LP, external packages or solver assumptions.

## 5. All graphs and equality

Induct over the rooted grammar. The triangle has the exact comparator signature. Replace each child by an oriented comparator of its internal order using Section 2; then Section 4 supplies one comparator of the combined order dominated by the resulting signature. Transitivity yields (W) for every rooted 3-tree. For U equal to all seven masks, the right side is the same in all six orientations, namely

    H_m(X) = X(a_m+b_m+c_m)+X^2(b_m+2c_m)+X^3 c_m.

This counts connected sets meeting the terminal triangle of the path cube.

Delete a last-added simplicial vertex v from a graph G, let H=G-v and Q its triangle of neighbors. As in proof.md Section 6, deleting v from any connected set containing v and another vertex gives a connected set meeting Q, and this bijection preserves size minus one. Therefore

    Phi_G(X) = Phi_H(X) + X + X sum_(s nonempty) X^|s| A_s(H).

By induction on n from the triangle, apply the rooted comparison to the last sum and the whole-graph comparison to Phi_H. The path cube extended at a terminal triangle realizes equality in both terms. Hence Phi_G >=_coeff Phi_(P_n^3). Equality of polynomials forces equality at X=1, and the complete scalar proof identifies the unique extremizer. This proves the claimed stronger theorem for every coefficient, all n, all 3-trees.

## Status

Complete author-level mathematical argument plus exact finite polynomial certificate. The scalar arithmetic/transfer/induction has separate Lean formalization; this polynomial companion is not yet a Lean-checked polynomial theorem. Independent nonauthor review and external priority decision pending. No new internally verified original count.
