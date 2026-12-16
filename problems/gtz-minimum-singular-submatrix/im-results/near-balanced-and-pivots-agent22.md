# Near-balanced rank-three GTZ and weighted pivot reductions

Agent 22, 2026-11-30. Candidate partial results, independent review and external priority assessment pending.

## 1. Near-balanced six-row theorem

Let P be a real symmetric rank-three orthogonal projection of size six. If every diagonal entry differs from 1/2 by at most 3/1000, then some principal triple satisfies P[J,J] > (1/6)I in the positive-definite ordering.

Proof. Put S=2P-I, so S is symmetric orthogonal with trace zero and |S_ii| <= d=3/500. Suppose every triple has least eigenvalue at most -2/3 for S. The complementary triples of a rank-three projection have complementary eigenvalues: write P=UU^T with U^TU=I_3; the square matrices U_J and U_K satisfy U_J^TU_J+U_K^TU_K=I_3. Thus the spectrum of S_K is the negative of that of S_J. Every triple of S also has maximum eigenvalue at least 2/3.

For each triple remove its diagonal and divide by 1+d to form A. The norm is at most one by the triangle inequality, and Weyl's inequalities give minimum eigenvalue <= -b and maximum >= b, where b=(2/3-d)/(1+d). Write a for sum of the three off-diagonal squares, p for the absolute value of their product. The characteristic polynomial of A is x^3-a x-2q where q is the signed product. The middle eigenvalue has magnitude <=1-b<b by trace zero. Evaluating at +/-b and +/-1 gives a >= b^2+2p/b and a <= 1-2p; hence p <= b(1-b)/2.

Set w_ij=(S_ij/(1+d))^2. The row sums r_i of w satisfy rmin=(1-d)/(1+d) <= r_i <= rmax=1/(1+d)^2. Sum a over the six triples containing i but not j. It equals 3(r_i-w_ij) plus the sum of the six weights among the other four vertices. The latter is <=2-(r_i+r_j)/2+w_ij, since the four remaining row sums are <=1. Therefore
  w_ij <= (2+5 rmax/2-rmin/2-6b^2)/2.

For complementary triples J,K, det S_J=-det S_K by the complementary eigenvalues. Expanding each determinant, its signed off-diagonal product contributes twice that product; the remaining terms are the diagonal product and three diagonal-times-square terms. Their combined absolute magnitude across both triples is <=2d^3+2d(1+d)^2, using a<=1 in each normalized triple. The inequality ||q_J|-|q_K|| <= |q_J+q_K| now gives
  |p_J-p_K| <= d/(1+d)+d^3/(1+d)^3.

These necessary inequalities have no real solution. The [exact standard-library certificate](near-balanced-six-row-check-agent22.py) exhausts 519 patterns using large magnitude T=121/250 and tiny magnitude u=57/1000. As in the [balanced proof](balanced-six-row-agent22.md), no triangle has three large entries, at most four incident entries are large, and every triangle without a large entry has exactly one tiny entry. The last condition follows from the separately convex polynomial a-2p/b on [u,T]^3, whose corner maximum is <b^2, and from T^2+2u^2<b^2. At most two tiny edges meet any vertex, else their three other endpoints form a large triangle. The checker enumerates large masks up to permutation, then every compatible tiny mask. It uses outward-rounded intervals for the 15 squared magnitudes with scale 10^9, the row and triangle sum inequalities, and the complementary product bound above. For example, if the complementary scaled product lies between L and H, the scaled magnitude product lies between floor(sqrt(L/scale)) and floor(sqrt(H/scale))+1; expanding these bounds by ceil(scale times the allowed product difference) and squaring gives valid bounds on the original scaled product. Every tightening preserves all real solutions; all 519 patterns yield empty intervals. No floating-point arithmetic is involved. Contradiction.

## 2. Low leverage deletion in the weighted formulation

Use the normalized weighted formulation from the prior rank-three reduction: positive weights a_i summing to one, vectors v_i in R^3 with sum a_i v_i v_i^T=I, and seek three with sum v_i v_i^T >= I. Write ell_i=a_i||v_i||^2. If ell_i<=a_i, delete i. The remaining covariance C=I-a_i v_i v_i^T is >=(1-a_i)I. Normalize the remaining weights by 1-a_i and replace each vector v by sqrt(1-a_i) C^{-1/2} v. The weighted covariance is identity. With at most five atoms the prior W1/W2 complementary argument proves W3. Undoing the transformation, the selected original covariance is >= C/(1-a_i) >= I. Thus any six-atom counterexample has ell_i>a_i for all i. More generally one may delete a subset L when sum_{i in L}a_i v_i v_i^T <= (sum_{i in L}a_i)I, provided the retained weight is positive; the same argument applies to at most five retained atoms.

## 3. Optimized one-pivot test

Choose i with ell_i>a_i. Put A=||v_i||, and write v_j=b_j e+z_j for j!=i, e=v_i/A and z_j orthogonal to e. Set u_j=a_j b_j^2=P_ij^2/ell_i, where P is the projection formed by the weighted rows; U=sum u_j=1-ell_i. Put M=max u_j. The following sufficient condition improves the existing one-pivot criterion:
  ell_i-a_i >= Phi,
  Phi=2U if 2M<=U; otherwise Phi=U+2 sqrt(M(U-M)).
It includes the boundary U=0.

For proof, choose t_j>0 on the positive u_j with reciprocal pair sums 1/t_j+1/t_k<=1. Set c_j=1+t_j b_j^2/(A^2-1); set c_j=1 if b_j=0. In the perpendicular plane, the scaled vectors z_j/sqrt(c_j) with weights a_j c_j still have weighted covariance identity. Their weight sum is at most one if sum u_j t_j <= ell_i-a_i, so the existing W2 theorem applies (normalize weights and scale vectors when the total is smaller than one). It gives two rows whose scaled Gram is >=I; equivalently the original perpendicular Gram is >=diag(c_j,c_k). By the reciprocal condition, diag(c_j-1,c_k-1) >= (b_j,b_k)^T(b_j,b_k)/(A^2-1). This is exactly the sufficient Schur complement inequality for the selected triple including v_i.

The minimum possible weighted t-cost is Phi. At most one active t is below two. If none is, cost >=2U, attained by all t=2. If t_i=t in (1,2), every other active t>=t/(t-1). The minimum of u_i t+(U-u_i)t/(t-1) on [1,2] is 2U for u_i<=U/2, and otherwise U+2 sqrt(u_i(U-u_i)), attained at t=1+sqrt((U-u_i)/u_i). The latter decreases for u_i>=U/2, so the maximum u_i is optimal. With only one positive u_i take t=1; with none there is no constraint. This proves the claimed sufficient test. The uniform t=2 condition recovers ell_i-a_i >=2(1-ell_i).

## 4. Two-pivot trace test

Select two weighted atoms i,j whose unweighted row Gram G satisfies G>I_2; write D=diag(a_i,a_j). A sufficient condition for completing them to a good triple is
  tr((I-D)(G-I)^{-1}) <= 2 tr D.
Equivalently, writing P_ij for the corresponding 2-by-2 principal projection block, the trace on the left is tr(D(I-D)(P_ij-D)^{-1}).

Proof. Let W be the span of the two selected row vectors, B their 2-by-2 coordinate matrix in an orthonormal basis of W, and decompose each remaining vector as (b_k,z_k) in W+W^perp. Direct Schur complementation of the triple's column Gram minus identity, or the equivalent row Gram, gives the condition z_k^2 >= 1+b_k^T(B^TB-I)^{-1} b_k. The weighted sum of z_k^2 is one; the weighted sum of the right-hand sides over the remaining k is
  1-tr D + tr((B^TB-I)^{-1}(I-B^T D B))
  = 1-2 tr D + tr((I-D)(G-I)^{-1}).
Under the displayed test it is at most one, so some remaining row satisfies the needed inequality. The equivalent projection formula is obtained by conjugation with D^{1/2} and cyclicity of trace.

The two pivot tests are sufficient, not necessary. The fully unbalanced six-atom weighted problem remains open; these results constrain potential counterexamples but do not establish original-problem closure.