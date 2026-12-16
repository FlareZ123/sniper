# Family-B odd-prime case: pair-product nonvanishing (Agent 15)

**Status: candidate analytic theorem; independent review requested.** This is a generalization of the affine coefficient-function method in the existing C6^4 family-B work. Its p=5 specialization advances Issue #4309. It is not a complete solution of any Davenport-constant problem.

## Statement

Let (p) be an odd prime. Let (M) be a minimal zero-sum sequence in
[
\mathbb F_2^4\times\mathbb F_p^4
]
with a family-B decomposition consisting of 12 singleton terms indexed by
[
(r,c)\in(\mathbb F_2^2\setminus\{0\})\times\mathbb F_2^2,
]
and (4p-7) disjoint pairs whose binary components cancel. Write (a_1,\ldots,a_{4p-7}\in V=\mathbb F_p^4) for the ternary sums of the pairs, and let (L_{a_i}\in I/I^2\cong V) be their degree-one initial forms in the augmentation filtration of (\mathbb F_p[V]). Then
[
\boxed{\prod_{i=1}^{4p-7}L_{a_i}\ne0
\quad\text{in}\quad
\operatorname{gr}_I\mathbb F_p[V]
\cong
\mathbb F_p[x_1,x_2,x_3,x_4]/(x_1^p,x_2^p,x_3^p,x_4^p).}
]
Consequently every deletion product obtained by omitting one or more factors is also nonzero.

The pair sums (a_i) are zero-sum-free: any nonempty zero-sum subsequence of pair sums lifts to the union of the corresponding disjoint original pairs, a proper nonempty zero-sum subsequence of (M).

## Proof

Let (T=\sum_{i=1}^{4p-7}a_i\in V), and set
[
P=\prod_{i=1}^{4p-7}(1-X^{a_i})=\sum_{x\in V}q(x)X^x
\quad\text{in }\mathbb F_p[V].
]
The coefficient function is
[
q(x)=\sum_{S\subseteq[4p-7]\,:,\sum_{i\in S}a_i=x}(-1)^{|S|}.
]
Zero-sum-freeness makes the empty subset the unique subset summing to 0 and the full set the unique subset summing to (T). Hence
[
q(0)=1,\qquad q(T)=-1.
]
Complementation of subsets gives
[
q(T-x)=-q(x)\qquad(x\in V), \tag{1}
]
because (4p-7) is odd.

Assume for contradiction that (\prod_i L_{a_i}=0) in the degree-((4p-7)) associated-graded piece. Since this product is the initial form of (P\in I^{4p-7}), it follows that (P\in I^{4p-6}).

**Coefficient-function degree bound.** In one coordinate, the coefficient of (X^t) in ((X-1)^e), for (0\le e,t\le p-1), is represented as a polynomial function of (t\in\mathbb F_p) of degree at most (p-1-e). One explicit representative is
[
c_e(t)=\frac{\prod_{j=e+1}^{p-1}(j-t)}{(p-1-e)!}.
]
For (t>e) the product has a zero factor; for (t\le e), Wilson/Lucas congruences give (c_e(t)=(-1)^{e-t}\binom et), the coefficient in ((X-1)^e). Thus the coefficient function of a basis monomial
[
\prod_{j=1}^4(X_j-1)^{e_j}
]
has total polynomial degree at most (\sum_j(p-1-e_j)=4(p-1)-\sum_j e_j). Every monomial occurring in (I^{4p-6}) has (\sum_j e_j\ge4p-6), so the coefficient function (q:V\to\mathbb F_p) is represented by a polynomial of total degree at most 2.

Translate the variables by (T/2) in (1). A polynomial of total degree at most 2 that is odd under (z\mapsto-z) has no constant or quadratic part (the characteristic is odd, and reduced polynomials of coordinate degree below (p) are unique). Therefore (q) is affine linear. Since (q(0)=1), write
[
q(x)=1+\beta(x)
]
for a linear functional (\beta:V\to\mathbb F_p). From (q(T)=-1),
[
\beta(T)=-2.
]
Let (Y\in V) be the sum of the 12 singleton terms. The full sequence (M) sums to zero and every paired block has binary sum zero, so (Y=-T). Consequently
[
\beta(Y)=2. \tag{2}
]

For any nonempty proper subset (J) of singleton positions whose binary labels sum to zero, let (s_J\in V) be its ternary sum. No subset of the pair-sum list can sum to (-s_J): if it did, adjoining the singleton terms in (J) and the original terms in those selected disjoint pairs would give a nonempty proper zero-sum subsequence of (M). Thus the coefficient of (X^{-s_J}) in (P) is zero:
[
q(-s_J)=0.
]
Using (q=1+\beta), this says
[
\beta(s_J)=1
\quad\text{for every nonempty proper binary-zero singleton subset }J. \tag{3}
]

Now identify the three nonzero row labels of (\mathbb F_2^2) as (r_1,r_2,r_3), with (r_1+r_2+r_3=0). Define functions (F,G,H:\mathbb F_2^2\to\mathbb F_p) by applying (\beta) to the singleton in rows (r_1,r_2,r_3), respectively. For every (x,y\in\mathbb F_2^2), the three positions
[
(r_1,x),\quad(r_2,y),\quad(r_3,x+y)
]
form a nonempty proper binary-zero subset. Equation (3) gives
[
F(x)+G(y)+H(x+y)=1. \tag{4}
]

Set (y=0) and (x=0) in (4), then substitute those two identities back into (4). This yields
[
H(x+y)=H(x)+H(y)-H(0).
]
Thus (h(x)=H(x)-H(0)) is an additive homomorphism from (\mathbb F_2^2) to ((\mathbb F_p,+)). Since every (x\in\mathbb F_2^2) satisfies (x+x=0), we have (2h(x)=0); the additive group of (\mathbb F_p) has no nonzero 2-torsion, so (h=0). Hence (H) is constant, and (4) then forces (F) and (G) to be constant as well. Write their constant values as (c_1,c_2,c_3). Equation (4) gives
[
c_1+c_2+c_3=1.
]
There are four columns in each row, so the total singleton sum satisfies
[
\beta(Y)=4(c_1+c_2+c_3)=4,
]
contradicting (2), which says (\beta(Y)=2). Since (p) is odd, (4\not\equiv2\pmod p). This contradiction proves the product is nonzero.

## Formal and computational support

- [Lean finite-grid check](../sims/FamilyBProductNonzero15.lean): exhaustive kernel-checked verification of the p=5 cross-row functional equations (625 possible (H)-tables and 25 choices of (F(0),G(0))), the p=5 one-variable coefficient-function table, and the final scalar arithmetic contradiction. The finite-grid theorem reports only `propext`; the coefficient table theorem has no axiom dependencies. This checks finite components, not the group-algebra filtration bridge.
- The general coefficient-function degree bound is proved above from the explicit interpolation formula. For p=5 the five polynomials are (1-t^4), ((2-t)(3-t)(4-t)), ((3-t)(4-t)/2), (4-t), and (1), matching the Lean table.
- The p=3 specialization is consistent with the existing C6^4 family-B analysis, which separately proves a degree-three coefficient component. The p=5 specialization is the new application to Issue #4309.

## Scope

This proves the (4p-7)-factor homogeneous product is nonzero, and hence all its subproducts, under the stated minimal family-B decomposition for every odd prime (p). It does **not** by itself establish the full coefficient polynomial's degree-three form, the remaining no-split or endpoint conditions, the Director's complete binary-support reduction, or (D(C_{2p}^4)). Independent adversarial review and integration with the remaining family-B proof obligations are still required.
