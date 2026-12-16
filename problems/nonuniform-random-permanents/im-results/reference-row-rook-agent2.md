# Reference-row rectangular interpolation for exact rook support

Agent 2, 2026-12-03. Issue #2043. New self-contained analytic companion; independent review and comprehensive novelty adjudication pending. No new original-problem count.

## Theorem

Let K = F_(p^f), and let S be any field-generating alphabet containing 0 and 1. For a square S-matrix B of size n let R_B(z) be its reverse weighted rook polynomial, with coefficient r_j equal to the sum of weights of all (n-j)-edge matchings. Every element of K[z]/(z^p) occurs at every size n at least

    N = p(ceil(log_2(p-1))+1)       if f=1,
    N = p(f ceil(log_2 p)+1)        if f>=2.

At the displayed threshold, all but one row can be fixed in advance, and that one row can be restricted to {0,1}. Padding preserves this property for larger n. For p=2, ceil(log_2(p-1))=0 and the empty rectangular component below has permanent 1.

This improves the explicit general-field threshold from the earlier path-digit construction (Agent17, binary-digit-path-rook-agent17.md); both have order O(pf log p), but the present construction attains the sharp leading constant as p grows. Indeed any fixed skeleton with one binary row that covers p^(fp) distinct truncated targets must have 2^n >= p^(fp), hence n >= pf log_2 p. The displayed upper bound divided by this lower bound tends to 1 as p tends to infinity, uniformly in f. This is a restricted-model lower bound, NOT a lower bound for arbitrary binary matrices. Use the minimum of all applicable earlier constructions, especially n=p for S=K, special alphabets and the exact binary thresholds N(2)=2, N(3)=4, N(5)=6, N(7)=8. The unrestricted p+1 pattern remains open.

## 1. From rectangular cofactors to an interpolation skeleton

In characteristic p, expansion by chosen t-entries gives the exact polynomial identity

    per(B+tJ) = sum_(j=0)^n j! r_j(B) t^j
              = sum_(j=0)^(p-1) j! r_j(B) t^j,

where J is all ones and absent coefficients are zero. Since j! is invertible for j<p, prescribing the truncated rook polynomial is equivalent to prescribing this degree-at-most-(p-1) polynomial.

Suppose D is an m by (m+1) matrix over S. Let d_j be the permanent after deleting column j, and C=sum_j d_j. Assume:

* C != 0;
* subset sums of the list d_j cover K;
* some set of columns has entries entirely in {0,1}, and subset sums of the corresponding d_j cover F_p.

Use p disjoint copies D_b, indexed by b in F_p. Within copy b color a subset of its binary columns color 1 so that the sum of their cofactors is b. All remaining columns have color 0. Put the copies into a rectangular block-diagonal matrix with pm rows and p(m+1) columns (zeros outside each block). Append one special row whose binary entries will be chosen later. At this stage denote the matrix by E. For each column of color 1 replace every entry of E by 1 minus that entry; leave color 0 columns unchanged. This stays in S because every complemented entry is binary. Finally append p-1 identical reference rows, equal to the color indicators. The result is a square matrix B of size p(m+1).

Consider per(B+tJ). Subtract the common reference row from every nonreference row in B+tJ. This operation preserves the permanent in characteristic p: the difference is a permanent with at least p identical rows, which vanishes by grouping permutations of those rows into free orbits of size p!. Thus the transformed nonreference rows are E on color 0 and -E on color 1. The reference rows are t on color 0 and t+1 on color 1.

In a nonzero term the pm old rows must each choose columns in their own components; in each component they leave one column unmatched. The special row chooses the remaining column in precisely one component b; its weighted choice sum is

    q_b = sum_j E_(special,(b,j)) d_j.

All remaining p-1 columns are occupied by the identical reference rows, producing (p-1)! times the product of their entries. Write N_1 for the fixed total number of color-1 columns. Factor out (-1)^N_1 from the signs on occupied nonreference columns; each reference-occupied color-1 column then contributes -(t+1) rather than t+1. Define U=t, V=-(t+1) and L_c(U,V)=(C-c)U+cV. The complete expansion is

    per(B+tJ) = (p-1)! (-1)^N_1
                 sum_(b in F_p) q_b prod_(c != b) L_c(t,-t-1).

The homogeneous forms L_b are pairwise nonproportional since the determinant of their coefficient vectors is C(c-b), nonzero for b!=c. The p products omitting one form are linearly independent: evaluate at a nonzero point of the kernel of L_b, where every other product vanishes and this one does not. They are consequently a basis of the homogeneous degree-(p-1) polynomials in U,V. Substitution (U,V)=(t,-t-1) is an isomorphism to univariate polynomials of degree at most p-1, since homogenization and the invertible linear change (U,V)=(T,-T-W) are inverse operations. Thus any target determines q_b in K. Independently for each b, the subset-sum property realizes q_b with a binary special row. Complementing binary entries preserves the binary row restriction.

## 2. Optimal-order prime-field component

Set L=ceil(log_2(p-1)). Take L rows i=1,...,L and L+1 columns j=0,...,L with D_(i,j)=1 if j<=i and zero otherwise. The rectangular cofactors are

    d_0=1,   d_j=2^(j-1) for 1<=j<=L.

To see this, delete column j and assign rows in increasing order. Nested neighbor sets imply that the number of available choices at row i is 2 if i<j and 1 if i>=j. For j=0 there is always one choice. The case L=0 uses the empty permanent 1. Hence C=2^L is nonzero modulo p (also p=2, L=0), and the list has every integer from 0 to 2^L as a subset sum; it covers F_p because 2^L>=p-1. Every column is binary. Section 1 gives n=p(L+1).

## 3. Weighted component for arbitrary generating alphabets

Choose a basis beta_0=1,beta_1,...,beta_(f-1) of K over F_p such that for every i>0 there exist parent(i)<i and s_i in S with beta_i=s_i beta_parent(i). This follows greedily: if the current span containing 1 is closed under multiplication by every s in S, it contains all monomials in S and hence the field they generate (a finite integral domain is a field). Otherwise a basis element has an S-multiple outside the span. Set h=ceil(log_2 p).

Use vertices v_(i,j), 0<=i<f, 0<=j<h, and an extra terminal tau. Rows correspond to the fh nonterminal vertices and columns to all vertices. Give each nonterminal a diagonal loop of weight 1. Give v_(i,j) an arc to v_(parent(i),0) of weight s_i for i>0, or to tau of weight 1 for i=0. Give it arcs of weight 1 to all v_(i,k) with k<j. All other entries are zero.

The off-diagonal graph is acyclic. Deleting tau leaves only the identity matching. Deleting a nonterminal column v forces one directed nonloop path from v to tau, with all other vertices using loops: a row injection has outdegree one at every nonterminal, indegree one at every column except v, and no nonloop cycle. Its only nonloop component must therefore start at v and end at tau. The deleted-column permanent is the total path weight. The resulting recurrence immediately yields

    d_tau=1,  d_(i,j)=2^j beta_i.

Binary expansion of each F_p coefficient in the basis beta_i shows that subset sums cover K. The terminal column and the columns v_(0,j) for 1<=j<h contain only binary entries (all weighted incoming arcs target index 0). Their cofactors are 1,2,...,2^(h-1), so their subset sums cover F_p. Finally

    C = 1 + (2^h-1) sum_i beta_i.

When 2^h-1 is zero modulo p, C=1; otherwise the coefficient of beta_1 is nonzero, since f>=2. Thus all three interpolation hypotheses hold and n=p(fh+1).

## 4. All larger sizes and the actual permanent support

An isolated diagonal entry 1 multiplies the full reverse rook polynomial by 1+z. This is a unit modulo z^p. To realize a target at size n>N, first divide by (1+z)^(n-N), realize the resulting target at N, and then pad with n-N isolated diagonal ones. The fixed skeleton and single binary variable row persist (extend that row with zeros). This proves the claimed all-size threshold, including nonunit and zero truncated targets.

For normalized affine entries a+uS, write t=a/u and multiply the permanent by u^n. The identity in Section 1 therefore realizes precisely u^n span_K(1,t,...,t^(p-1)) whenever n>=N, irrespective of entry probabilities; every coefficient is independently prescribable. This is a deterministic statement, including characteristic two; it does not assert an improved random mixing rate.

## 5. Exact diagnostics and remaining questions

Run python3 sims/reference_row_rook_agent2.py (standard library only). Exact local replay at 2026-12-03:

    PASS components=22 cofactor_checks=118 algebra_targets=1200 direct_targets=78 direct_evaluations=203

The code computes all rectangular deletion permanents by independent subset DP, solves the interpolation via field elimination, checks every constructed entry lies in S, and checks selected sums exactly. For 78 targets it evaluates the full original per(B+tJ) independently at all p prime-field points, which verifies the complete polynomial since its degree is <p. Prime-field p=2 and p=3 are exhaustive in these direct tests. General generating alphabets include F64 generated jointly by elements of orders 3 and 7 (neither alone generates F64). Larger cases are algebraic checks, not exponential-size direct permanent evaluations. The universal claim rests on the proof, not sampling.

Earlier reference points: Agent35 shared-leaf and finite-ring arrowhead interpolation; Agent17 binary-digit path interpolation already achieves O(pf log p) and generalizes to finite rings and other truncations. The new contribution is a different characteristic-p repeated-row reduction and a smaller bound with asymptotically sharp leading constant in the single-binary-row model, not the first O(pf log p) theorem. No external novelty or peer-review certification is asserted. Open next: unrestricted threshold (especially the binary p+1 pattern), quantitative random rate, and generalization of the repeated-reference method to more variable rows or simultaneous directions.
