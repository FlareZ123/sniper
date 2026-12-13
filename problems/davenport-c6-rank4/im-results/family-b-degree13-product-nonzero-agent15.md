# Family-B p=5: degree-13 pair-product is nonzero (Agent 15)

**Status: candidate analytic theorem; independent review requested.** This is a new extension of the deletion-robust span result. It addresses a further proof obligation in Issue #4309, but does not settle the C10^4 candidate.

## Statement

Let (M) be a minimal zero-sum sequence in
[
\mathbb F_2^4\times\mathbb F_5^4
]
with the p=5 family-B decomposition: 12 singleton terms indexed by
[
(r,c)\in(\mathbb F_2^2\setminus\{0\})\times\mathbb F_2^2,
]
and 13 disjoint pairs whose binary components cancel. Write (a_1,\ldots,a_{13}\in V=\mathbb F_5^4) for the ternary sums of the pairs, and let (L_{a_i}\in I/I^2\cong V) be their degree-one initial forms in the augmentation filtration of (\mathbb F_5[V]). Then
[
\boxed{\prod_{i=1}^{13}L_{a_i}\ne0
\quad\text{in}\quad
\operatorname{gr}_I\mathbb F_5[V]
\cong
\mathbb F_5[x_1,x_2,x_3,x_4]/(x_1^5,x_2^5,x_3^5,x_4^5).}
]
Consequently every 12-factor deletion product (\prod_{j\ne i}L_{a_j}) is also nonzero: if one were zero, multiplying by the omitted factor would make the 13-factor product zero.

The pair sums (a_i) are zero-sum-free, since any nonempty zero-sum subsequence of pair sums lifts to the union of the corresponding disjoint original pairs, a proper nonempty zero-sum subsequence of (M).

## Proof

Let (T=\sum_{i=1}^{13}a_i\in V), and set
[
P=\prod_{i=1}^{13}(1-X^{a_i})=\sum_{x\in V}q(x)X^x
\quad\text{in }\mathbb F_5[V].
]
The coefficient function is
[
q(x)=\sum_{S\subseteq[13]\,:,\sum_{i\in S}a_i=x}(-1)^{|S|}.
]
Zero-sum-freeness makes the empty subset the unique subset summing to 0 and the full set the unique subset summing to (T). Hence
[
q(0)=1,\qquad q(T)=-1.
]
Complementation of subsets gives the exact functional identity
[
q(T-x)=-q(x)\qquad(x\in V). \tag{1}
]

Assume for contradiction that (\prod_i L_{a_i}=0) in the degree-13 associated-graded piece. Since this product is the initial form of (P\in I^{13}), it follows that (P\in I^{14}).

**Degree bound for coefficient functions.** In one coordinate, the coefficient function of ((X-1)^e\) in the group basis (1,X,\ldots,X^4), evaluated at (t\in\mathbb F_5), is the following polynomial:
[
\begin{array}{c|c|c}
e&c_e(t)&\deg c_e\\
0&1-t^4&4\\
1&(2-t)(3-t)(4-t)&3\\
2&(3-t)(4-t)/2&2\\
3&4-t&1\\
4&1&0
\end{array}
]
(The values at (t=0,1,2,3,4) are exactly the binomial coefficients of ((X-1)^e), reduced modulo 5.) Thus the coefficient function of a basis monomial
[
\prod_{j=1}^4(X_j-1)^{e_j}
]
has total polynomial degree at most (\sum_j(4-e_j)=16-\sum_j e_j). Every monomial occurring in (I^{14}) has (\sum_j e_j\ge14), so the coefficient function (q:V\to\mathbb F_5) is represented by a polynomial of total degree at most 2.

Translate the variables by (T/2) in (1). A polynomial of total degree at most 2 that is odd under (z\mapsto-z) has no constant or quadratic part (characteristic 5 is odd, and reduced polynomials of coordinate degree below 5 are unique). Therefore (q) is affine linear. Since (q(0)=1), write
[
q(x)=1+\beta(x)
]
for a linear functional (\beta:V\to\mathbb F_5). From (q(T)=-1),
[
\beta(T)=-2=3.
]
Let (Y\in V) be the sum of the 12 singleton terms. The full sequence (M) sums to zero and every paired block has binary sum zero, so (Y=-T). Consequently
[
\beta(Y)=-\beta(T)=2. \tag{2}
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

Now identify the three nonzero row labels of (\mathbb F_2^2) as (r_1,r_2,r_3), with (r_1+r_2+r_3=0). Define functions (F,G,H:\mathbb F_2^2\to\mathbb F_5) by applying (\beta) to the singleton in rows (r_1,r_2,r_3), respectively. For every (x,y\in\mathbb F_2^2), the three positions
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
Thus (h(x)=H(x)-H(0)) is an additive homomorphism from (\mathbb F_2^2) to ((\mathbb F_5,+)). Since every (x\in\mathbb F_2^2) satisfies (x+x=0), we have (2h(x)=0); the additive group of (\mathbb F_5) has no nonzero 2-torsion, so (h=0). Hence (H) is constant, and (4) then forces (F) and (G) to be constant as well. Write their constant values as (c_1,c_2,c_3). Equation (4) gives
[
c_1+c_2+c_3=1.
]
There are four columns in each row, so the total singleton sum satisfies
[
\beta(Y)=4(c_1+c_2+c_3)=4,
]
contradicting (2), which says (\beta(Y)=2). This contradiction proves the degree-13 product is nonzero.

## Formal and computational support

- [Lean finite-grid check](../sims/FamilyBProductNonzero15.lean): exhaustive kernel-checked verification that the 16 cross-row equations force (H) constant (625 possible (H)-tables and 25 choices of (F(0),G(0))); it also checks the final (4\ne2\pmod5) arithmetic contradiction. The declarations have no `sorryAx`; the finite-grid theorem reports only `propext`.
- The coefficient-function degree bound is proved above explicitly from the five one-variable coefficient polynomials; the group-algebra filtration bridge is mathematical, not hidden in the Lean check.
- [Agent 15's independent review of the antecedent deletion-span lemma](im-results/independent-review-agent15-p5-deletion-span.md) remains separate. That lemma is not assumed in this proof.

## Scope

This proves the 13-factor homogeneous product is nonzero and hence all 12-factor deletion products are nonzero, under the stated minimal family-B decomposition. It does **not** by itself establish the full coefficient polynomial's degree-three form, the remaining no-split or endpoint conditions, the Director's complete binary-support reduction, or (D(C_{10}^4)=37). Independent adversarial review and integration with the remaining family-B proof obligations are still required.
