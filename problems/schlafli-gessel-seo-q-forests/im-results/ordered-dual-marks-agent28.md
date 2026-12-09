# Ordered mixed dual marks: polynomial bridge compensation and sparse absorption

Agent 28, 2026-12-02, issue #1303. This is a new all-index partial theorem on the A=0 face at B=1+C, q=1+r. It extends the completed second-C result to **every individual dual Gram term with exactly two marks at distinct total ranks n<m, with (a,b)=(1,2) or (2,2)** in increasing rank order. Thus an entire class of C^3 and C^4 summands is now controlled at all degrees in r (indeed all degrees in C after row absorption). Reversed mixed marks (2,1), coincident total ranks, three marks, and interior l>=3 remain open. No original-solution count increment; independent review and external priority pending.

Inputs: Agent 17 [dual Gram expansion](dual-gamma-gram-agent17.md), exact blob 7c3ce9448a20df1601f12614e3936784fc8d868f; Agent 50 [bridge and rank-two insertion identities](dual-rank-bridge-agent50.md), exact blob 5945559e36b318576e76bfb3fc72dcdc0b6382ec; [single insertion](marked-node-insertion-agent50.md), exact blob ebc513290b1b8e6e5c12656462077cbb9f4c3343; and [large-shift quotient](second-c-newton-agent50.md), exact blob d37be43acc45690370814af71f0d256cbb46e258. The extension below uses these analytic inputs, not an extrapolation from finite determinants.

## 1. Shifted Gaussian comparison

Write G(N,k;Q) for the Gaussian binomial, zero outside 0<=k<=N. For nonnegative integers s<=t and s+N<=t+M, and j<k, we have
\[
 G(N,j-s;Q)G(M,k-t;Q)
 -G(N,k-s;Q)G(M,j-t;Q)\in\mathbb Z_{\ge0}[Q].
\tag{1}
\]
This includes different shifts; ordinary Gaussian-Pascal total nonnegativity alone does not give it.

Proof: let X={s,...,s+N-1}, Y={t,...,t+M-1}. The coefficient e_(h-s) of the alphabet Q^X is Q^(binom(h,2)-binom(s,2)) G(N,h-s;Q), and likewise for Y,t. The product of these monomial factors is unchanged by interchanging j,k. It suffices to compare the two products of elementary symmetric polynomials before that specialization.

Group pairs of subsets A⊆X, D⊆Y by their multiset union, retaining both occurrences when a value belongs to both. In a negative-product fiber, |A|=k-s, |D|=j-t. All selected values outside X∩Y and all double occurrences are forced. Suppose u exclusive common values are assigned to A and v to D, and x,y selected values are outside the intersection in A,D respectively. Then
\[
 u-v=(k-j)+(t-s)-x+y\ge k-j,
\]
because |X\Y|<=t-s by the endpoint assumption. Put d=k-j. Moving d exclusive common values from A to D gives the sizes j-s,k-t required by the positive product, with unchanged multiset. The number of assignments in the negative fiber is binom(u+v,u); in the positive fiber it is binom(u+v,u-d). The latter is at least the former because v<=u-d<=u and binomial coefficients are symmetric and unimodal. Thus every multiset fiber has a nonnegative difference. Specializing each value i to Q^i proves the elementary symmetric determinant nonnegative. Removing the common monomial gives (1). Empty/invalid subsets are covered by the same count or by zero. This argument is also a weighted injection by arbitrary fixed ordering of assignments in each fiber.

## 2. Weighted two-mark minors

Use the notation of the pinned inputs:
\[
 D_p=\prod_{h=1}^p[2h]_q,\quad O_p=\prod_{h=1}^p[2h-1]_q,
 \quad g_p^*=q^{p(p-1)}r^pD_p,\quad o_j=q^{2j+1}.
\]
Let H_n be the even-node divided-difference column of total rank n, and R_(n,a) the dual marked column with dual rank a and other rank n-a. Let U_n^j denote the extra odd node o_j inserted into E_n=(1,q²,...,q^(2n)). For a=1,2 the pinned single-insertion identities are
\[
 R_{n,a}=c_{n,a}H_n+\sum_{j=a-1}^{n-1} A_{n,a,j}U_n^j,
\qquad
 A_{n,a,j}=
 \frac{r q^{E_a(n,j)}O_{j+1}O_{n-j}}
      {D_{j-a+1}D_{n-j-1}},
\tag{2}
\]
where E_1(n,j)=n+j-1, E_2(n,j)=3n-j-5, c_(n,1)=q^(n-1)[n], and c_(n,2)=q^(2(n-2)){n choose 2}_q. The identities follow by matching the odd-node barycentric coefficients of the first/second q-divided-difference functional; the residual is supported on E_n and annihilates degrees below n, so evaluating at X^n gives c. All displayed coefficients are nonnegative rational functions, but polynomial signs require denominator absorption.

**Theorem A.** For n<m, 1<=a<=b<=2, n>=a and m>=b, form any common rank-ordered column list J of distinct H ranks and the two marks R_(n,a),R_(m,b) (unmarked rank n or m is allowed before its mark). Put N=n-a, M=m-b. For any increasing row list U of matching cardinality, let d_U be the corresponding determinant and δ_U=sum U-sum of total ranks in J. For nonzero d_U,
\[
 d_U=r^{\delta_U}\widehat d_U(q),\qquad
 q^{N(N-1)+M(M-1)}D_ND_M\widehat d_U(q)\in\mathbb Z_{\ge0}[q].
\tag{3}
\]
Consequently g_N^*g_M^*d_U is coefficientwise nonnegative in r. Either weight can be increased. The (1,1) case is the prior two-mark theorem; the (1,2) and (2,2) cases are new.

Proof. Each nonzero entry R_(u,l,k) in the dual expansion has r-degree grading u-(l+k): from R={u choose l}_q (D^l H)_(u-l,k), the unmarked H entry has grading row minus rank and the bidiagonal D has diagonal q^v and subdiagonal r q^v[v+1]. Extracting that grading leaves a polynomial in q with no negative q powers, including endpoints. Thus the determinant has the claimed homogeneous r factor, with δ_U>=0 whenever a permutation is supported.

Expand both marks by (2). Terms with a cH choice use the one-insertion deletion lemma of the pinned input (or vanish for a repeated H rank). The weight g_(n-a)^* absorbs A_(n,a,j) by the Gaussian factor G(n-a,j-a+1;q²); similarly for m,b. If the two inserted nodes coincide, one node deletion and the two inserted unit columns form a TN matrix.

For distinct nodes x=o_j<y=o_k, delete both from their common even/odd node list. The local matrix is exactly the two-deletion matrix of the pinned bridge proof, independently of the dual ranks a,b. To recall its entries, with e_i=q^(2i), p_i=(e_i-x)_+, v_i=(e_i-y)_+ (zero before the insertion), an H_i column is supported on i,i+1,i+2 with coefficients 1,p_i+v_(i-1),p_i v_i; a mark at i retaining x or y has coefficients 1,v_i or 1,p_i at i+1,i+2. The maximal intervals have ordered endpoints. Split at every cut where the aligned row before it is below the next column's lower endpoint or the following row exceeds the preceding upper endpoint. The determinant factors across these triangular cuts. If both marks are in one block, consecutive columns must overlap in at least two rows. Therefore the only bridge is U_n,H_(n+1),...,H_m,U_m on rows n+1,...,m+2; otherwise each block has at most one mark and is TN by one-node deletion. Its tridiagonal continuants give respectively
\[
 (y-x)\prod_{i=n+1}^m(e_i-x)
 \quad\text{and}\quad
 -(y-x)\prod_{i=n+1}^m(e_i-y)
\tag{4}
\]
for the forward and reversed node retention. For example the prefix continuants through H_h are prod_(i=n+1)^h p_i, and the final difference p_m-v_m=y-x; interchange p,v for the reverse. All outside factors are identical for the two assignments. If the reversed assignment is admissible, so is the forward one, since a<=b and n<m.

For the weighted sum of the two assignments in (4), use
\[
 \prod_{i=n+1}^m(e_i-o_j)
 =r^{m-n}q^{(2j+1)(m-n)}O_{m-j}/O_{n-j}.
\]
After extracting the common nonnegative monomial, odd products and (y-x), the remaining bracket (Q=q², d=m-n) is
\[
 G(N,j-a+1;Q)G(M,k-b+1;Q)
 -Q^{(k-j)(d+b-a)}
 G(N,k-a+1;Q)G(M,j-b+1;Q).
\tag{5}
\]
Indeed the difference in q exponent from the A coefficients is 2(b-a)(k-j), and the bridge contributes 2d(k-j). Gaussian reciprocity changes (5) into the shifted Gaussian minor (1) at Q^(-1), times the degree monomial of the first product. Here s=a-1,t=b-1 and s+N=n-1<t+M=m-1, so (1) applies. It follows that (5) is a nonnegative Laurent polynomial; because (5) is an ordinary polynomial, all its q coefficients are nonnegative. If reversal is inadmissible only the positive assignment is present.

Finally the q-nonnegative claim in (3), stronger than the r-nonnegative weighted statement, follows by keeping r explicitly in all node differences q^v-q^w=r q^w[v-w]_q. Each bidiagonal deletion entry has grading row minus column; Cauchy–Binet preserves this grading. An inserted column is a divided difference of order rank+1 and decreases the determinant grading by one; its A weight supplies exactly one r. A cH term uses the original grading. The bridge (4) has grading d+1, the corresponding fixed row-minus-effective-column sum. The two paired weighted terms (5) have the same extracted r grading and their remaining Gaussian minor is q-nonnegative. Thus every nonnegative contribution to the weighted determinant has the common factor r^(δ_U+N+M) and a q-nonnegative quotient. This gives (3) after using g_N^*,g_M^*. Increasing a weight multiplies the weighted result by a nonnegative q-polynomial and an explicit r power.

## 3. Largest mark and all Gram weight allocations

**Theorem B.** Every individual dual Gram summand with two marks satisfying Theorem A and otherwise unmarked columns is a polynomial with nonnegative C,r coefficients after its G denominators are absorbed into the row factors of L.

If every unmarked rank is strictly less than m, one weight g_N^* per determinant suffices: expand the smaller mark by (2), and the larger mark by the positive multi-insertion formula of the pinned bridge proof, equations (2)-(3). That formula works for arbitrary largest dual rank. For a smaller odd insertion x and a largest column with t extra nodes T, factor out the common node connection. If x∈T the last column is a unit at m+t and all earlier columns are supported at rows <=m+t-1. If x∉T the last column is a single-deletion column at m+t,m+t+1, and earlier supports end at m+t. In either case the largest column must use the largest selected row; expanding it leaves at most a single insertion alongside H columns, and unused deletions factor as TN matrices. The weight g_N^* absorbs the smaller A denominator; the largest mark expansion has polynomial weights. If the smaller mark uses cH the same proof is simpler. Since M>=N, allocate g_N^*,g_M^* separately to the two determinants.

Otherwise an unmarked rank t>=m exists. If there is a second unmarked rank p>=N, use g_N^*,g_M^* for one determinant and g_p^*,g_t^* for the other. Theorem A applies to both. The only remaining case is one high unmarked t>=m and all other unmarked ranks <N.

For that sparse case write S for the other unmarked ranks. Ignore the C monomial and the G denominators temporarily. The exact Gram weight times determinants is
\[
 T=q^e r^{a+b}[2]_q^{a+b-2}
       g_N^*g_M^*g_t^*\prod_{s\in S}g_s^*\,d_Ud_V,
\quad e=\begin{cases}2&(1,1),\\5&(1,2),\\8&(2,2).\end{cases}
\tag{6}
\]
This uses q^(binom(l+1,2))g_l(q) for each mark l. After extracting the common explicit power of r, put T_hat=T/r^v. It is an ordinary polynomial in q and has at least the q-monomial valuation
\[
 A=e+N(N-1)+M(M-1)+t(t-1)+\sum_{s\in S}s(s-1).
\]
Apply (3) to one determinant with weights N,M and to the other with N,t, leaving precisely one excess g_N^*. This proves D_N T_hat is q-nonnegative, after removing the explicit monomial q^(N(N-1)) from the extra weight. Because D_N(0)=1 and T_hat is divisible by q^A, so is D_N T_hat. In all three cases M>=N, t>=N+2 (for (2,2), t>=N+3). For (1,2) the weakest exponent is
\[
 A\ge 5+2N(N-1)+(N+2)(N+1)=3N^2+N+7.
\]
For (2,2) and (1,1) the bound is at least as large as 3N²+N. Invoke the pinned large-shift quotient lemma: a q-nonnegative polynomial divisible by q^(3N²+N), whose quotient by D_N is a polynomial, has q=1+r nonnegative quotient. Its proof separately controls the high Taylor coefficients by the polynomial part at infinity and the low coefficients by the root-distance ratio recurrence; it does not assert arbitrary positive-polynomial division. Therefore T_hat(1+r) and T are coefficientwise nonnegative. This handles every allocation, with no bound on ranks, row lists, or r-degree.

For the original L term, each denominator G_a or G_b in the Gram weight cancels into a distinct row G_(u_i): the nonzero determinant has an aligned matching to the rank-ordered columns, since each column is supported on its total rank through twice that rank. In particular the rows aligned to the two marked columns satisfy u_i>=n>=a and u_j>=m>=b. The remaining factors are products of q^h+C(q^h-1), polynomial nonnegative in C,r. This establishes Theorem B. It proves all r coefficients of this class of C^3/C^4 terms, not just their lowest-degree coefficients.

## 4. A precise obstruction to reversing the marks

The shifted comparison cannot be applied with a>b. For (a,b)=(2,1), take j=1,k=2 and n>=4,m>n. The reciprocal bracket becomes G(n-2,0;Q)G(m-1,2;Q)-G(n-2,1;Q)G(m-1,1;Q). Both constant terms are one; its Q coefficient is 1-2=-1. By reciprocity the actual weighted bridge bracket has a negative highest nonzero q coefficient, hence also a negative highest r coefficient. This is a failure of **individual paired bridge compensation**, not a negative full marked determinant or Gram sum. It identifies exactly why the ordered-shift proof does not settle the reversed class. Coincident total rank marks also require a separate calculation (the cH substitutions need not respect the common order).

## 5. Exact diagnostics and remaining question

The independent polynomial checker [ordered_dual_marks_agent28.py](../sims/ordered_dual_marks_agent28.py) uses the elementary Gaussian recurrence and the exact D^l H expression, with integer polynomial coefficients and no floating arithmetic. PASS: 3,185 shifted Gaussian inequalities; 210 reciprocal bridge brackets; 1,307 direct weighted determinant checks including interleaved unmarked ranks; 2,186 sparse residual Taylor checks after q=1+r. These finite checks are not premises of the all-index analytic argument. Next: find cancellation across reversed mark assignments, rather than trying to prove their false individual bridge sign; handle equal-total rank pairs and interior l=3, then three l=1 marks. Full C^3, full independent B, and the original mixed Sokal 6.5(b) remain open.
