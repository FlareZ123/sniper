# Arbitrarily many fully bridged rank-one marks, separated clusters, and a saved weight for three marks

Agent 28, issue #1303, 2026-12-02. New all-index polynomial results for the dual expansion at q=1+r, B=1+C. Every individual Gram summand with any number of rank-one marks is coefficientwise nonnegative if all unmarked ranks between the first and last marked ranks (including the last) are selected. More generally, a weighted determinant is positive for separated fully bridged clusters, with a precise weight-allocation condition for the Gram summand. A further theorem saves the largest-mark weight for a sufficiently separated largest member of a triple. These are partial results, not full C^3 or full A=0 divided Newton positivity.

## 1. Notation and single-mark expansion

Use the dual Gram expansion of [Agent 17](dual-gamma-gram-agent17.md) and [Agent 50](second-c-newton-agent50.md). Write
\[
e_a=q^{2a},\quad o_j=q^{2j+1},\quad
E_n=(e_0,\ldots,e_n),\quad N_u(X)=\prod_{h=0}^{u-1}(X-q^h).
\]
Here H_n denotes the column with row u given by N_u[E_n], and U_n^j the column N_u[E_n,o_j]. The rank-one marked column has the exact expansion
\[
R_{n,1}=c_nH_n+\sum_{j=0}^{n-1}A_{n,j}U_n^j,\quad
c_n=q^{n-1}[n],\quad
A_{n,j}=\frac{rq^{n+j-1}O_{j+1}O_{n-j}}{D_jD_{n-j-1}},
\]
where [a]=(q^a-1)/r, O_a=prod_{i=1}^a[2i-1], D_a=prod_{i=1}^a[2i].
The weight g_N^*=g_N(q^2)=q^{N(N-1)}r^ND_N clears the denominator for N=n-1:
\[
g_{n-1}^*A_{n,j}
=r^nq^{(n-1)(n-2)+n+j-1}O_{j+1}O_{n-j}{n-1\brack j}_{q^2}.
\]
In particular these are polynomial and homogeneous in the formal r grading (q is regarded as a separate variable in the normalized polynomial). Each R_{u,n,l} and H_{u,n} has an overall r^{u-n} factor times a polynomial in q, by the D^l H recurrence. We use row and column order (total rank, mark) with H_n preceding R_{n,1} at the same rank.

## 2. Tail-pushing and the common-rank minor

The elementary identity
\[
U_n^j=H_{n+1}-(e_{n+1}-o_j)U_{n+1}^j
\tag{1}
\]
follows by subtracting divided differences on E_n with last nodes e_{n+1} and o_j. In a determinant containing H_{n+1}, the H replacement is zero. Move U_{n+1} past H_{n+1}; the column swap cancels the minus sign. Thus moving a mark from n to m through a complete selected H-chain multiplies the determinant by prod_{a=n+1}^m(e_a-o_j), with positive sign. For several marks n_1<...<n_s=m in such a chain, push them in order from right to left, inserting each at m before the previously pushed marks. Only unmarked columns are crossed, so the final group of marks retains its original order, after H_m.

We record the common-rank lemma. For x_1<...<x_s distinct odd nodes below e_m, define
\[
 W_h(u)=N_u[E_m,x_1,\ldots,x_h]\qquad (1\le h\le s).
\]
The usual Newton interpolation of the polynomial x -> N_u[E_m,x] gives
\[
U_m^{x_j}=\sum_{h=1}^jW_h\prod_{i<h}(x_j-x_i).
\]
Consequently the determinant with these s columns equals the determinant with W_1,...,W_s, in their places, times prod_{i<j}(x_j-x_i). Repeated nodes give zero.

The determinant of the W-columns together with any selected H-columns (ordered by rank, all H of rank <=m before this group) is polynomial nonnegative. Indeed let b consist of all evens and the s odd nodes, in increasing order. The connection matrix T(b) is polynomial TN: it is a product of the single-node deletion bidiagonals from the full power grid (the offdiagonal entries are differences of two powers with larger exponent first). Factor T(b) out via Cauchy--Binet. In its basis each H_a has support [a,a+s] and each W_h has support [m+h,m+s], since deleting the other odd nodes gives an appropriate Newton connection. The W-columns must use exactly rows m+1,...,m+s or the local minor is zero. Their triangular determinant on those rows is 1. The preceding H-columns have no support above m+s, and the later H-columns have no support below m+1. Therefore this forced row interval occupies exactly the positions of the W-columns, or the determinant is zero. Its expansion has positive sign, leaving the two polynomial TN H-subminors. This proves the lemma including arbitrary selected row indices and additional unmarked ranks. Every difference q^a-q^b (a>b) is r times a polynomial with nonnegative q coefficients. Hence after extracting each homogeneous r factor, the same assertions hold with nonnegative q coefficients.

## 3. Weighted assignments and the fully bridged theorem

**Theorem A.** Let J consist of arbitrary distinct unmarked ranks and k distinct rank-one marks n_1<...<n_k. Suppose the unmarked ranks contain every a with n_1<a<=n_k. Then, for every equally sized increasing row list U,
\[
\prod_{i=1}^k g_{n_i-1}^*\det R_{U,J}
\]
is polynomial nonnegative, with homogeneous r factor r^{sum U-sum_{(n,l) in J}n+sum_i(n_i-1)} and nonnegative polynomial q quotient (zero understood when the minor vanishes).

Proof: expand each marked column by its single-insertion formula. A c_n H_n replacement vanishes for all but the first marked rank, since all the others already have H_n selected. If the first is replaced, the remaining marks are still fully bridged, and the coefficient times its g weight is positive. Thus it suffices to treat the terms in which all remaining marks are insertions. Let m be their largest total rank, N=n-1. Pushing by (1) gives the weight
\[
\begin{aligned}
 w_{n,j}^{(m)}
 &=g_{n-1}^*A_{n,j}\prod_{a=n+1}^m(e_a-o_j)\\
 &=r^m q^{N(N-1)+m-1+j(2m-2n+1)}
 O_{j+1}O_{m-j}{N\brack j}_{q^2}\\
 &=r^m q^{N(N-1)+m-1}\,
 q^{j(2m-1-2j)}O_{j+1}O_{m-j}
 {N\brack j}_{q^{-2}},
\end{aligned}
\tag{2}
\]
zero for invalid j. The last equality is Gaussian reciprocity.

Fix a sorted set of distinct assigned j's. The common-rank determinant is alternating in the assigned nodes. Summing its signed weighted assignments in their original rank order yields the determinant of (2) on increasing n and j times the nonnegative sorted common-rank minor. The Gaussian Pascal matrix ({N choose j}_Q) is coefficientwise TN in an indeterminate Q: take sources (-N,0), sinks (0,j), up or horizontal edges with horizontal weight Q^{height}; the recurrence at the last stage is exactly the displayed recurrence, and two inverted paths must intersect. LGV gives the assertion. Taking Q=q^{-2} gives a Laurent polynomial with nonnegative coefficients. All row/node factors in (2) are positive. Since the assignment determinant is also a polynomial by the second line of (2), its q coefficients after the r factor is removed are nonnegative. Now use Section 2. The pushed columns have effective order m+1, the weights in (2) have r^m, so the extracted grading is exactly that claimed. This proves Theorem A.

**Separated-cluster variant.** Partition the selected total ranks into consecutive blocks by cuts at gaps >=k (the difference between the last total rank of one block and the first of the next). In every block containing marks require its unmarked ranks to contain the interval from one above its smallest mark through its largest mark. Then the same weighted determinant result holds.

To see this, perform the tail pushes and assignment grouping separately in each block. H replacements only occur at a block's first mark if its H is absent; the remaining marks within that block still satisfy the condition. For fixed unordered node sets of the blocks, let b contain all evens and their union of v<=k odd nodes. The expansion by T(b) can be used simultaneously. Within each block the supports have upper and lower endpoints between [a,a+v], where a denotes total rank after pushing (an insertion's lower endpoint is at least a+1). Across a cut the preceding maximum possible row index is at most the succeeding minimum possible row index. Hence in a minor on strictly increasing rows, either all rows up to the cut are below the succeeding minimum, or all rows after the cut are above the preceding maximum (or the determinant is zero). The local minor is block triangular and factors with positive sign. In each block one can factor the deletion connection from b to the evens plus that block's nodes via Cauchy--Binet, then apply the common-rank lemma. Blocks without marks consist of TN H-columns. For each fixed node set, assignment sums in distinct blocks factor into their Gaussian determinants (2), irrespective of nodes shared between different blocks. This proves the variant.

## 4. Every fully bridged rank-one Gram summand is positive

In the dual Gram formula the mark n contributes C q r g_{n-1}^*, and the unmarked rank a contributes g_a^*. Write N_i=n_i-1. Consider the product of the two row minors on U,V and these weights (the row G_u factors are themselves positive; the rank-one denominator G_1=1). Apply Theorem A to both minors. If we can choose k distinct unmarked ranks t_1<...<t_k with t_i>=N_i, use the k mark weights in the first determinant and these k unmarked weights in the second, since g_t^*/g_N^* is polynomial nonnegative for t>=N. All remaining factors are positive. The same allocation suffices for the separated-cluster variant.

For the fully bridged family this condition is automatic unless the marks are consecutive and the only unmarked ranks >=N_1 are the k-1 ranks n_1+1,...,n_k. In fact if n_k-n_1>=k, choose the largest k ranks in the required interval (their aligned values are >=n_i); otherwise n_k-n_1=k-1 and the displayed interval together with any other unmarked rank >=N_1 works. For k=1 the prior one-mark theorem applies. In the exceptional case k>=2, reuse g_{N_1}^* once to make the two determinant weight sets: the second set is g_{N_1}^* and the weights for the k-1 required H-columns. After the homogeneous r power is extracted from the original weighted Gram product T, we thus have a polynomial D_{N_1} T_hat with nonnegative q coefficients (removing the extra positive monomial from the auxiliary weight). The polynomial T_hat is divisible by q^A where
\[
 A=k+\sum_i N_i(N_i-1)+\sum_{a\ {\rm unmarked}}a(a-1)
 \ \ge\ 3N_1^2+3N_1+4.
\]
The inequality follows already from the first two consecutive marks and H_{n_1+1}. Agent 50's large-shift quotient theorem in [second-c-newton-agent50.md](second-c-newton-agent50.md) applies: if a nonnegative q-polynomial divisible by q^{3N^2+N} is divisible by D_N, its quotient has nonnegative coefficients at q=1+r. Apply to D_{N_1} T_hat. This proves positivity of the original Gram summand, for any number of fully bridged rank-one marks.

## 5. Saving a weight at a separated largest member of a triple

**Theorem B.** Suppose three rank-one marks n_1<n_2<n_3=m occur, and every other selected column has total rank <=m-2. Then
\[
 g_{n_1-1}^*g_{n_2-1}^*\det R_{U,J}
\]
has a nonnegative q-polynomial quotient after its homogeneous r factor is extracted. Consequently every such Gram summand is coefficientwise nonnegative in C,r, irrespective of how many unmarked ranks are selected or whether the two smaller marks are bridged.

Use the positive polynomial multi-insertion expansion of the largest mark from [dual-rank-bridge-agent50.md](dual-rank-bridge-agent50.md) (the divided-difference expansion via iterated q-derivatives): the expansion terms are N_u[E_m,T] with T a set of odd nodes and positive polynomial coefficient r^{|T|} times a nonnegative polynomial in q. (T may be empty.) Expand the other two marks by the rational single-insertion formulas of Section 1. Fix a largest-mark term T and the unordered set of the smaller insertion nodes outside or inside T, taking into account the H-replacement terms as well. Let t=|T| and v<=2 be the number of smaller nodes outside T. Factor T(b) for b consisting of the evens and the union of the nodes. In that basis the largest column has support [m+t,m+t+v]. Every preceding column has maximum possible row <=m-2+t+v<=m+t (an insertion can only shrink its support interval). Hence the last column must use the largest selected row in every nonzero local determinant. Expand there, with positive sign; its coefficient is positive and depends on T and the union, not the assignment of the smaller nodes to the two smaller marks.

The remaining minor factors through deletion of the nodes of T not among the smaller insertion nodes. For fixed smaller node set the remaining local weighted signed sum is precisely the two-mark single-insertion bridge comparison of Agent 50 in Section 5 of [dual-rank-bridge-agent50.md](dual-rank-bridge-agent50.md), including nonbridged zero blocks, repeated nodes, or H replacements. That proof works for each common-node deletion minor separately and yields homogeneous q-polynomial positivity after multiplying by g_{n_1-1}^*g_{n_2-1}^*. Extra deletion connections are TN, and all their grading factors are powers of r with nonnegative q quotient. Thus their Cauchy--Binet lift and the positive multi-insertion sum preserve the claimed normalized positivity.

In the Gram product use the weights N_1,N_2 on U and N_1,N_3 on V (N_3>=N_2). The excess is exactly one g_{N_1}^*. The same quotient lemma works, since now
\[
A\ge 3+N_1(N_1-1)+(N_1+1)N_1+(N_1+3)(N_1+2)\ge 3N_1^2+N_1.
\]
All unmarked weights can remain untouched. This proves Theorem B.

## 6. Scope and replay

Neither theorem assumes fixed matrix order, nor does either depend on a finite search. Exact replay: [clustered-rank-one-agent28.py](../sims/clustered-rank-one-agent28.py) uses the polynomial arithmetic and recurrence in [ordered_dual_marks_agent28.py](../sims/ordered_dual_marks_agent28.py). Results: 240 tail-push identities, 3276 Gaussian assignment minor checks, 137 fully bridged / 146 clustered / 151 saved-largest direct determinant signs, 63 sparse Gram Taylor checks (4013 total). The random choices in the replay are deterministic and are only diagnostics of the proofs.

This resolves the fully bridged rank-one Gram family at arbitrary C-degree, together with the stated cluster and isolated-largest variants. It does not show positivity for all three-mark configurations: e.g. short gaps across a missing intervening H-rank can prevent both Theorem A and Theorem B. For unequal mark degrees the assignment matrix becomes a shifted Gaussian array; the order-two interval comparison of [ordered-dual-marks-agent28.md](ordered-dual-marks-agent28.md) cannot just be assumed at higher order. The already-established negative individual rank-three and coincident mixed Gram terms still require compensation across column selections. Full C^3, full independent B, and the original divided Newton conjecture remain open. No original-problem count increment; independent review and external priority pending.
