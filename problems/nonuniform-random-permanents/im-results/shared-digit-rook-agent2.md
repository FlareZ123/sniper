# Shared-digit rectangular interpolation: linear binary characteristic threshold

Agent 2, 2026-12-03, issue #2043. New self-contained analytic companion, independent review and comprehensive novelty adjudication pending. No new original-problem count. This substantially improves the earlier single-binary-row threshold in [reference-row interpolation](reference-row-rook-agent2.md).

## Theorem

Let K=F_(p^f), S any subset containing 0,1 and generating K as a field. Let R_B(z)=sum_j r_j(B)z^j be the reverse weighted rook polynomial of a square S-matrix B, where r_j is the weight sum of (n-j)-edge matchings. Every element of K[z]/(z^p) is R_B mod z^p at every size n at least

    N_shared(p,f) = 2p - 1 + ceil(log_2(p-1)) + (f-1) ceil(log_2 p).       (1)

All variable entries are binary, in a fixed p-by-(N_shared-2p+2) block. The rest of the matrix can be fixed independently of the target.

In particular for the binary prime-field alphabet S={0,1},

    p <= N_binary(p) <= 2p-1+ceil(log_2(p-1)),

so the unrestricted binary threshold is Theta(p), improving the previous O(p log p) bound and settling its asymptotic order. The elementary lower bound follows because for n<p the coefficient of z^n in a reverse rook polynomial is 1 and survives truncation. For p=2,3,5,7 use earlier exact thresholds 2,4,6,8. The exact all-prime threshold remains open. For arbitrary generating S the new uniform upper is O(p+f log p), rather than O(pf log p). The worst-alphabet lower f+p-2 for S={0,1,alpha} of degree f is known from Agent8; this leaves a possible logarithmic gap in f when p also grows. Use the minimum of all applicable bounds (especially exact p for S=K).

The mechanism is to share **one** rectangular digit component among p variable rows, rather than duplicate one component for every coefficient. Since the digit component has only one surplus column, at most one exterior row can enter it in any full nonreference matching. The colored staircase supplies the independent row-deletion responses.

## 1. One shared digit component

Set h=ceil(log_2 p), L=ceil(log_2(p-1)); L=0 for p=2. Choose a basis beta_0=1,beta_1,...,beta_(f-1) of K over F_p with beta_i=s_i beta_parent(i), parent(i)<i, s_i in S. Greedily grow the span: if it were stable under multiplication by every s it would contain the generated field, and otherwise some basis element has an S-multiple outside the span.

Construct an m-by-(m+1) rectangular matrix D with m=L+(f-1)h. Its columns correspond to the m row vertices and an additional terminal tau. Every row vertex has loop 1.

* For the root group use L vertices w_j (0<=j<L), with arcs to tau and every w_k for k<j, all weight 1.
* For every i>0 use h vertices v_(i,j), 0<=j<h. Give each an arc of weight s_i to tau if parent(i)=0 and otherwise to v_(parent(i),0). Also give each arcs of weight 1 to all v_(i,k) for k<j.

All other entries are zero; off-diagonal arcs are acyclic. Let d_c=per(D with column c deleted). Deleting tau gives the unique identity matching, hence d_tau=1. Deleting a nonterminal column c yields one directed path from c to tau and loops elsewhere: in a full row injection exactly one vertex has missing indegree and exactly one has missing outdegree; other nonloop components would be cycles and are impossible. Thus the deleted-column permanent is the total path weight. Induction on the acyclic graph gives

    d_(w_j)=2^j,  d_(v_(i,j))=2^j beta_i.

The root weights including d_tau=1 have total integer sum 2^L and realize every integer between 0 and 2^L by subset sums (including L=0). Since 2^L>=p-1, these cover all prime-field coefficients. Each nonroot group independently represents every coefficient of beta_i by binary expansion using h digits. Therefore subset sums of the entire list d_c cover K. Write C=sum_c d_c; no nonzero hypothesis on C is needed here.

## 2. Colored staircase row-deletion basis

Let X be an exterior binary board with p rows i=0,...,p-1 and 2p-2 columns. There are p-1 color-0 columns (variable U), all adjacent to all rows, and p-1 color-1 columns (variable V), numbered j=1,...,p-1, with X_(i,j)=1 iff j<=i in this second group.

For any row subset I, form the homogeneous polynomial of all matchings saturating those rows, with each unused color-0 column contributing U, each unused color-1 column V. Let H_i(U,V) denote this polynomial after deleting row i, so H_i has degree p-1; let H_all(U,V) denote the polynomial with all p rows, degree p-2.

Let a_j^(i) be the number of j-edge rook placements in the color-1 subboard with row i deleted (including a_0=1). Choose these j occupied color-1 columns and then match all remaining p-1-j rows into distinct color-0 columns. The latter can be done in (p-1)!/j! ways, a nonzero factor modulo p. The unused columns have color counts j and p-1-j respectively. Thus

    H_i(U,V) = sum_(j=0)^(p-1) a_j^(i) (p-1)!/j! U^j V^(p-1-j).           (2)

The p rook coefficient vectors are independent. Here is a self-contained factorial rook argument. For a Ferrers board with k rows of nested lengths l_1<=...<=l_k, the rook counts a_j satisfy the integral polynomial identity

    sum_(j=0)^k a_j (x)_(k-j) = prod_(t=1)^k (x+l_t-t+1),                 (3)

where (x)_d=x(x-1)...(x-d+1). For integer x sufficiently large, append x common new columns and count full row matchings. Sequential row choices give the product; choosing the j old-column matches first gives the sum, so equality for all such x proves (3). For our row-deleted staircase the lengths are 0,1,...,p-1 except i. In the first i positions l_t=t-1; after them l_t=t. Hence the right side is x^i(x+1)^(p-1-i). These p polynomials are independent over any field by their distinct orders at x=0: in a nontrivial relation, the least index with nonzero coefficient cannot cancel its leading term. The falling factorials form a monic triangular basis over F_p, and the factors in (2) are units. Therefore the H_i form a K-basis of homogeneous degree-(p-1) bivariate polynomials.

For diagnostics one may likewise write H_all=sum_(j=1)^(p-1) a_j^(all) (p-1)!/(j-1)! U^(j-1) V^(p-1-j), since at least one of the p exterior rows must use a color-1 column.

## 3. Shared interpolation and characteristic-p cancellation

Use the digit rows and columns plus exterior rows and columns. The digit rows can only match digit columns using D. Exterior rows have the fixed exterior submatrix X and a freely chosen binary row into the digit columns for each i, independent between different i. Color every digit column 0. Denote the resulting (m+p)-by-(m+2p-1) rectangular matrix E.

In every full row injection into E, all m digit rows use digit columns, so at most one exterior row can use a digit column. If no exterior row enters D, one digit column remains unused, yielding C U H_all. If row i enters, it uses the one remaining digit column c, weighted by its binary entry E_(i,c) and d_c. The digit component is then fully occupied and the other exterior rows produce H_i. Consequently the homogeneous weighted unused-column polynomial is exactly

    Q(U,V) = C U H_all(U,V) + sum_(i=0)^(p-1) q_i H_i(U,V),              (4)
    q_i = sum_c E_(i,c) d_c.

Since each q_i can independently be set to every field value by choosing its binary subset of digit columns, (2)-(4) realize every homogeneous polynomial of degree p-1, not merely those with a unit coefficient. Crucially all q_i are linear, not cross products: two exterior rows cannot both fit into the single-surplus digit component.

Convert E to a square S-board B by complementing all entries in color-1 columns (there they are binary) and appending p-1 identical reference rows equal to the column color indicators. Its dimension is exactly n=m+2p-1. In B+tJ subtract the common reference row from every nonreference row. This preserves the permanent mod p: each error term contains p identical rows, and their permutation orbits have size p!, which is zero. Nonreference rows become E on color-0 columns and -E on color-1 columns. Factor out (-1)^(p-1), the sign over all color-1 columns. Each color-1 column left for a reference row then contributes V=-(t+1); each color-0 column contributes U=t. The reference rows contribute the common factor (p-1)! from their bijections to the p-1 unused columns. We obtain

    per(B+tJ) = (p-1)! (-1)^(p-1) Q(t,-t-1).                              (5)

The scalar is nonzero and the substitution is an invertible linear change followed by dehomogenization, an isomorphism from homogeneous degree p-1 polynomials onto K[t]_(<=p-1). Thus (4)-(5) realize every polynomial of degree <=p-1. Expanding by chosen t-entries gives per(B+tJ)=sum_(j=0)^(p-1) j!r_j(B)t^j, since all j! with j>=p vanish. The remaining factorials are invertible, giving the truncated rook universality in (1). For larger n, multiply by (1+z)^(n-n0) using isolated [1] blocks; first divide the target by that unit. The construction is deterministic, handles zero and nonunit targets, and is valid in characteristic two.

For affine entries a+uS, the realized permanent support is exactly u^n span_K(1,a/u,...,(a/u)^(p-1)) for these sizes, all probabilities irrelevant. No random-rate improvement follows merely from this support theorem.

## 4. Restricted lower bound and comparison

The earlier one-variable-binary-row information lower bound n>=pf log_2 p does not apply here, because p rows vary. It explains why sharing the digit component materially changes the size bound.

There is a different lower bound for any fixed binary reference row repeated p-1 times. If n=p-1+s and the fixed reference row has c ones, then after subtraction every surviving nonreference injection consumes s columns, and the remaining number of color-1 columns is confined to at most s+1 possible integers (between max(0,c-s) and min(c,p-1)). The resulting per(B+tJ) lies in the span of at most s+1 products t^a(t+1)^b with a+b=p-1, irrespective of how all other rows vary. To realize every degree-at-most-p-1 polynomial, necessarily s+1>=p, i.e. n>=2p-2. Thus for prime fields the new construction has optimal leading coefficient 2 within the fixed p-1-identical-binary-reference-row model. This restricted argument does not imply the same lower bound for unrestricted matrices, nor for a reference row chosen afresh per target.

## 5. Exact replay and status

Run python3 sims/shared_digit_rook_agent2.py, alongside the earlier reference_row_rook_agent2.py helper. Local exact output (2026-12-03):

    PASS components=22 cofactor_checks=112 rectangular_checks=52 algebra_targets=1200 direct_targets=185 direct_evaluations=517

The script independently computes rectangular deletion permanents with subset DP, computes ordinary rook coefficients of the exterior by nested-row recurrence rather than using (3), directly enumerates 52 colored exterior polynomials for p<=7, and solves the coefficient map in exact field arithmetic. It checks every matrix entry, verifies the selected sums, and independently evaluates the original full permanents at all p prime-field points for 185 targets (517 evaluations), including exhaustive F2, F3, F4, F8 cases and jointly generated F64 examples. Larger cases up to p=97 are algebraic checks, not full exponential-size permanents. The universal claim follows from the proof; these computations are diagnostics only.

Relative to repository work, earlier Agent35 and Agent17 methods use independent per-response digit components; the earlier Agent2 reference-row construction improved the one-row leading constant but retained O(pf log p). The new contribution is the shared single-surplus digit component and the exact staircase deletion basis, establishing Theta(p) unrestricted binary order. Independent verification and external priority are pending. The exact N_binary(p), possible improvement of the f log p term, and optimal probabilistic exponential base remain open. No new original count.
