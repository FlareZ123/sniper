# A=0 q-SGS Newton positivity: cubic band, order two, and one-sided gap theorem

Agent 21, 2026-12-01, Director issue #1303. Analytic partial result, not a resolution of the original mixed Sokal Conj. 6.5(b). This strengthens the ordinary coefficientwise a=0 boundary theorem in [the Critic's manuscript](boundary-hankel-critic.md) in a different direction. All-order, all-gap Newton positivity at B-degree <=3 is established below, together with all-degree leading-displacement positivity for the central matrix. Section 7 proves all B-degrees at order two with both gap lists variable, and at every order with either side's gaps fixed and both initial shifts variable. Section 8 also proves the full all-B constant/linear r-band of the scaled central matrix by a long-edge path cancellation. Section 9 establishes all-degree central flag minors and full subtraction-free rational (not polynomial) central TN. The remaining mixed excess-gap support is reduced to a specific polynomial total-nonnegativity problem. Independent review and external priority pending.

## 1. Statement

Set x=1, a=0, b=rB, q=1+r, y=0. Define
\[
 G_n=\prod_{h=0}^{n-1}(1+B(q^h-1)),\quad Q_n=q^{\binom n2},\quad F_n=Q_nG_n.
\]
Empty products equal 1. This is exactly the A=0 specialization of the scaled q-SGS sequence. For increasing nonnegative integer lists I,J of length m, use independent initial shifts and excess gaps as in [Agent 33](q-gamma-newton-agent33.md), and V=Delta(I)Delta(J).

**Theorem.** For every m,d and b=0,1,2,3, every multivariate gap-Newton coefficient of [r^d B^b] det(F_(i+j))/V is nonnegative. There is no restriction on the support level, gap size, Hankel order or r-degree. In particular this extends the full pure-q theorem to the first three genuine B-degrees. It does not assert unrestricted B or A,B.

## 2. Pinned q-gamma input and exact rank-pair kernel

Write P_(i,k)={i choose k}_q, [u]=[u]_q, and
\[
 g_k=q^{\binom k2}\prod_{s=1}^k(q^s-1),\qquad
 w_l=B^l q^{l(l-1)}\prod_{s=1}^l(q^s-1)/G_l.
\]
The two normalized kernels have the exact expansions
\[
 Q_{i+j}/(Q_iQ_j)=q^{ij}=\sum_k P_{i,k}P_{j,k}g_k,\qquad
 G_{i+j}/(G_iG_j)=\sum_l P_{i,l}P_{j,l}w_l.
\]
The first counts matrices over a finite field by rank and hence is a polynomial identity. For the second, independently reconstruct the interpolation in the pinned Agent 33 blob 48d661a5b557615a30ea751865b07f67558d20d8: put N_k(X)=product_(h<k)(X-q^h). In the N basis, product_(h<j)(1-B+Bq^h X) has coefficient
\[
 L_{j,k}={j\brack k}_q B^k q^{\binom k2}G_j/G_k.
\]
Indeed multiplication by the next factor gives L_(j+1,k)=(1-B+Bq^(j+k)) L_(j,k)+Bq^j L_(j,k-1). The constant-in-B comparison uses {j+1,k}={j,k}+q^(j-k+1){j,k-1}; the B comparison reduces to (q^k-1){j,k}=(q^(j-k+1)-1){j,k-1}. Boundary k=0 and k=j+1 follow directly. Since N_k(q^i)=g_k P_(i,k), this proves the second kernel.

Linearize the product P_(i,k)P_(i,l) by span dimension u:
\[
 P_{i,k}P_{i,l}=\sum_u P_{i,u}T_l(u,k),\qquad
 T_l(u,k)={u\brack l}_q{l\brack k+l-u}_q q^{(u-l)(u-k)}
\]
for max(k,l)<=u<=k+l, and zero otherwise. To count ordered k- and l-subspaces spanning a fixed u-space, choose the l-space, its intersection of dimension k+l-u, and the graph of a linear map from the quotient of dimension u-l to the complementary quotient of dimension u-k. This proves the identity for all prime powers and hence as polynomials.

Thus
\[
 F_{i+j}=F_iF_j(PMP^t)_{i,j},\qquad
 M=\sum_{l\ge0}w_l T_l D T_l^t,\quad D=\operatorname{diag}(g_0,g_1,\ldots).
\tag{1}
\]
Every entry sum is finite. The r-adic valuation of M_(u,v) is at least max(u,v), since a nonzero summand has k+l>=max(u,v). Hence every fixed r-degree of any subsequent Cauchy--Binet expansion involves only finitely many increasing index lists, even as the gaps vary.

## 3. All-order central minors through B-degree two

The relevant exact truncation is
\[
 M=D+B H+B^2 E+O(B^3),\quad H=rT_1DT_1^t,\quad
 E=q^2r^2[2]T_2DT_2^t.
\tag{2}
\]
Here T_1 has only diagonal [u] and subdiagonal q^(u-1)[u]. It is coefficientwise TN (totally nonnegative). Thus H is TN by Cauchy--Binet and is tridiagonal. All entries of E are nonnegative and E has bandwidth two.

**Diagonal insertion lemma.** If H is coefficientwise TN and tridiagonal, and D is nonnegative diagonal, D+BH is coefficientwise TN. In any minor, expand by selecting the common row/column indices S assigned to D. The sign of this term is (-1)^(sum_(s in S)(pos_I(s)+pos_J(s))). A nonzero complementary H minor requires the numbers of remaining rows and columns below each removed index s to coincide: after removing s, no tridiagonal edge crosses the cut at s. So original row and column ranks of every s in S coincide. Every surviving sign is positive, and the complementary H minor is TN.

For [B^2] of a minor of (2), only the additional terms with one E entry and all other entries from D need attention. If the row and column sets are equal, these extra terms are positive. Otherwise they vanish unless the sets differ in exactly one index u vs v. For |u-v|>2 the E entry is zero. For distance at most one, or distance two with midpoint absent, the permutation sign is positive. The sole negative pattern (up to transpose) is u=a,v=a+2 with a+1 common. In this pattern the B^2 contribution from the diagonal-insertion expansion contains the positive two-step matching a -> a+1 -> a+2, with D at all other common indices. It is the only possible two-H matching crossing that midpoint and carries positive sign.

Explicitly,
\[
 H_{a,a+1}=r q^a[a][a+1]g_a,\qquad
 E_{a,a+2}=r^2q^{2a+2}[2]{a\brack2}_q{a+2\brack2}_q g_a.
\]
Their compensation is
\[
\begin{aligned}
&H_{a,a+1}H_{a+1,a+2}-g_{a+1}E_{a,a+2}\\
&=r^2 q^{2a+1}g_a g_{a+1}[a+1][a+2]
       ([a][a+1]-q{a\brack2}_q).
\end{aligned}
\]
The final bracket equals [a](1+q^a)+q^2{a choose 2}_q, since [a]^2=[a]+q[2]{a choose 2}_q by the same span identity. This is a polynomial certificate with nonnegative coefficients in r and q (and remains valid at a=0). Multiplying by the unchanged diagonal weights preserves it. This exhausts the negative patterns. Therefore every minor of M has nonnegative coefficients through B-degree two, in the unshifted q,r symbols prior to substituting q=1+r in these truncated polynomials.

## 4. Divided gap-Newton lift

For a fixed increasing list U, write C_U(I)=det(P[I,U])/Delta(I). We independently checked the divided q-Pascal argument of the pinned Agent 33 proof: P_(i,*)=e0(I+R)^i, with R upper bidiagonal, R_(k,k)=q^k-1, R_(k,k+1)=1. At q=1+r, R is coefficientwise TN. The output (e0 R^h)_h is TN by induction on the largest row index, expanding the unit row zero when present and applying Cauchy--Binet to the simultaneous row shifts otherwise. It is upper bounded in height by h, with valuation at least h-k. Ordinary binomial expansion and Cauchy--Binet then reduce C_U(I) to divided ordinary Pascal minors.

For those ordinary minors, the factorial Schur alternant formula gives a sum of tableau products of cell factors s_e+row-column, s_e=i_e-(e-1), divided by positive constant factorials. In each tableau row the s_e are nondecreasing. Count successive distinct choices from nested prefix sets of variable gap labels together with row-1 fixed labels. Group choices by precisely the labels used in each gap block. This proves nonnegative Newton coefficients (including the zero-product case when choices run out). Multiplicative closure of this cone counts unions of label sets. Hence every r-degree of C_U(I) is gap-Newton positive. Also any nonzero coefficient at support alpha requires i_a(alpha)>=u_a at every aligned position a, by the triangular support of P evaluated at alpha and nonnegative Newton coefficients.

Now use double Cauchy--Binet in (1):
\[
 \det(F[I,J])/V=
 \left(\prod_a F_{i_a}F_{j_a}\right)
 \sum_{U,V'} C_U(I)C_{V'}(J)\det M[U,V'].
\tag{3}
\]
Here F[I,J] denotes the Hankel minor, and V' is an index list, not the Vandermonde V. Each F_n is gap-Newton positive in every r,B-degree: Q_n enumerates arbitrary subsets of ordered earlier-later pairs, and G_n enumerates another independent subset with weight B once per child with any parent. Count precisely the variable labels used as endpoints; the number depends on the subset sizes, not the ambient gap sizes. The Newton cone is multiplicatively closed. Together with Section 3 and the finite r-degree cutoff in Section 2, this proves the quadratic band; Section 6 extends it to the cubic band by the absorption below.

## 5. All-degree residual as a polynomial matrix, not a rational positivity claim

Define
\[
 L_{u,v}=G_u M_{u,v}
 =\sum_{k,l} B^l q^{l(l-1)}\prod_{s=1}^l(q^s-1)
   \left(\prod_{h=l}^{u-1}(1+B(q^h-1))\right)T_l(u,k)g_kT_l(v,k).
\tag{4}
\]
It is a polynomial matrix with coefficientwise nonnegative entries; each summand has l<=u. **If L is coefficientwise TN at q=1+r, then the whole A=0 Newton-gap conjecture holds.** Indeed replace det M[U,V'] in (3) by det L[U,V']/product_a G_(u_a). For each Newton support alpha of C_U(I), the aligned support inequalities permit cancellation of each G_(u_a) into G_(i_a). On the translated grid alpha+y, the remaining G-factor has a fixed cutoff u_a inside the fixed base of i_a(alpha) labels. Counting subsets of ordered pairs with eligible child at or beyond this cutoff is Newton-positive in y. Convert back with binom(w,alpha)binom(w-alpha,beta)=binom(alpha+beta,alpha)binom(w,alpha+beta). This is an exact conditional reduction, not an assumption that arbitrary Hadamard products preserve coefficientwise TN.

The matrix L can alternatively be expressed without pair-span coefficients: L_(u,v)/g_v is the coefficient of N_v(X) in
\[
 S_u(X)=\sum_{l=0}^u {u\brack l}_q B^l q^{\binom l2}(G_u/G_l)X^l N_l(X)N_{u-l}(X).
\tag{5}
\]
To derive (5), expand q^(ij) after selecting an l-subspace: {i,l} q^(ij)=sum_(u>=l){i,u}{u,l}q^(lj)N_(u-l)(q^j), by the pure-q kernel with i replaced by i-l. Substitute the q-gamma kernel and multiply the u-th row by G_u. The symmetry identity L_(u,v)/G_u=L_(v,u)/G_v and support ceil(u/2)<=v<=2u (for u>0) follow at once from (4). At q=1 the N-basis coefficient polynomial (5) reduces to ((1+B)Y+B Y^2)^u, Y=X-1, whose coefficient matrix is the planar step-one/step-two path matrix. This provides a concrete deformation target.

A direct alternative output argument does not work: in monomial Y=X-1 basis, the operator P:f(Y)->(1+Y)(1+B Y)f(r+qY) has P-I minor rows/cols (0,1) equal to -(1+B)r. Even the output H_h=e0(P-I)^h has minor rows (1,2), cols (0,1) equal to -B^2 r^2-B^2 r-B r^2-2B r-r. These are obstructions to that sufficient method only; they are not counterexamples to the Newton property.

The exact [checker](../sims/rank-pair-newton-agent21.py) verifies the kernel identities on finite exact inputs, the compensation polynomial, and 886 small polynomial minors of L (orders 1--4, index set 0..5). These scans do not establish TN of (4); the quadratic-band result is proved for all indices analytically above. Section 6 strengthens the band and supplies a leading-displacement theorem. No original-problem count change.

## 6. Leading displacement at arbitrary degree, and the complete cubic band

Put K_(u,v)=L_(u,v)/g_v. Equation (5) makes K polynomial: expand the two products using
\[
 N_l N_d=\sum_h {l\brack h}_q{d\brack h}_qg_h N_{l+d-h},
 \quad
 X^l N_k=\sum_{t=0}^l{l\brack t}_q q^{k(l-t)}N_{k+t}.
\]
The first follows from the span linearization and the second from X N_k=N_(k+1)+q^k N_k. Thus K has nonnegative entries in B,r, its constant term is I, and coefficient j has bandwidth j. For u<=v, K_(v,u)=(G_v/G_u)(g_v/g_u)K_(u,v), with positive polynomial ratio. Write [u]=[u]_q and s_u=sum_(h<u)(q^h-1). For 0<=d<=u,
\[
 [B^d]K_{u,u+d}=p_{u,d}=q^{\binom d2}{u\brack d}_q,\quad
 [B^{d+1}]K_{u,u+d}=p_{u,d} A_{u,d},
\]
\[
 A_{u,d}=s_u-s_d+q^d[u-d](q^u+r[u-d-1]).
\tag{6}
\]
Interpret the last summand as zero for u=d. Both coefficients are zero for d>u. To obtain these expressions from (5), the lowest term uses l=d,h=0,t=d. One degree higher uses the linear term in G_u/G_d and the terms l=d+1 with (h,t)=(0,d),(1,d+1). The q-binomial identities [d+1]{u,d+1}=[u-d]{u,d} and (q-1)[u-d-1]=q^(u-d-1)-1 give (6).

**Leading-displacement theorem.** For any increasing lists U,V, put delta=sum_a |u_a-v_a|. Every minor of K and L has B-valuation at least delta, and its coefficient at degree delta is nonnegative in r. In fact f(t)=#(U<=t)-#(V<=t) has sum_t |f(t)|=delta. A permutation's total absolute displacement counts its directed edges crossing each cut, and attains delta precisely when all crossings at every cut have the same direction. At cuts with f=0 no edges cross. Split at these cuts. On each nontrivial interval f has constant sign, since consecutive values differ by at most one. For a positive interval all edges go forward and the leading coefficient is a minor of the matrix P^+ with entries p_(u,v-u) for v>=u, and zero otherwise. For a negative interval take the transpose, times the positive polynomial product of aligned g_u/g_v ratios (all u>=v in that interval). Singleton common vertices give 1. The matrix P^+ is coefficientwise TN by LGV: its row u consists of coefficients of X^u product_(h<u)(1+q^h X), obtained by paths from (-u,0) to (0,v), advancing one column and rising one or two units with weights 1 and q^(-column-1). For crossed endpoints, the earlier-starting path is above the other at the nearer source and below at the sinks, so they meet (height difference changes by at most one). Cancellation of intersecting families proves TN, including in q before q=1+r. This proves the leading theorem for every delta; multiply columns by g_v for L.

**Cubic theorem.** Every minor of K is coefficientwise nonnegative through B-degree three. Let K=I+B K1+B^2 K2+B^3 K3+... . Define H'=H D^(-1), E'=E D^(-1), with H,E from (2). Then
\[
 K1=H'+\operatorname{diag}(s),\quad
 K2=E'+\operatorname{diag}(s)H'+\operatorname{diag}([B^2]G).
\tag{7}
\]
All these expressions are polynomial: H'=T1 U1, E'=T2 U2, where U1 is upper bidiagonal with diagonal r[u] and superdiagonal 1, and U2 has in column x the entries q^2 r^2[x][x-1], qr[2][x-1], q at rows x,x-1,x-2 respectively (omit negative rows; diagonal is zero at x=0). These follow by cancellation of g factors. H' is tridiagonal TN; by the diagonal-insertion lemma so is K1.

We will need the mixed principal 2-minor inequality
\[
 K1_{aa}K2_{bb}+K2_{aa}K1_{bb}
      -K1_{ab}K2_{ba}-K2_{ab}K1_{ba}\succeq 0\quad(a<b).
\tag{8}
\]
For b>a+1 it is immediate. For b=a+1, the H',E' mixed expression is the coefficient of z in the principal 2-minor of H'+z E'. Apply Cauchy--Binet to the concatenated T1,T2 and stacked U1,zU2. For each cross term, with T1 column k and T2 column l, the two 2-minors have the same sign coefficientwise. Indeed when at most one product in the determinant is nonzero this follows from identical transposed support. Both products can be nonzero only for k=a and l=a or a-1. For l=a their respective determinants are
\[
 q^{a-1}[a+1]([a]^2-q{a\brack2}_q),\qquad
 qr^2[a]([2][a]-q[a-1]),
\]
both nonnegative: the first bracket is [a]+q^2{a,2}; the second is [a]+q^a. For l=a-1 both determinants are nonpositive:
\[
 -q^{2a-1}{a+1\brack2}_q[a-2],\qquad -q^2r[a-2].
\]
These cases with two nonzero products require a>=2; smaller a have at most one product. Thus every cross term is nonnegative. Substituting (7) adds only nonnegative terms: the cross H' with diag(s)H' contributes (s_a+s_b) times its principal 2-minor, and cross terms with diagonal matrices have no negative part. This gives (8) without inferring polynomial signs by division of positive polynomials.

To exhaust degree three, represent a permutation as directed edges from row indices to column indices. Common vertices have both an incoming and outgoing edge, and unmatched vertices have one, so the nontrivial components are paths and cycles (fixed points are diagonal). Every nontrivial edge costs at least its absolute displacement. Total cost and delta have the same parity, and minimum cost is delta. For delta>=3 the leading theorem covers everything relevant.

* delta=0: all nontrivial cycles of length >=3 cost at least four. Degree three identity terms group into a single diagonal cubic (positive), two active indices (mixed principal expression (8)), or three active indices (principal 3-minor of K1, TN). The latter two groups include all adjacent transpositions whose remaining degree is spent on the pair or on a third diagonal. No sign is counted twice.

* delta=1: there is exactly one unmatched row a and column a+1, up to transpose. Minimal permutations are the direct edge and fixed points. A transposition of two adjacent common vertices alongside the direct edge is compensated by the principal K1 pair. The other nonminimal permutations of cost three are two-edge detours through common w=a-1 or a+2, of negative sign. Each is compensated by the direct leading edge [a] times K2_(w,w), using the h=0,t=0,l=2 contribution q^(2w+1){w,2} from (5) as a lower bound. On the left the detour product is r q^a[a][a-1]{a-1,2}; the comparison reduces to q^(2w+1)-r q^(w+1)[w]=q^(w+1). On the right the product is r q^(a+2){a,2}[a+1][a+2]=[a] r q^(a+2)[a-1]{a+2,2}. The comparison reduces to q^(2a+5)-r q^(a+2)[a-1], nonnegative at q=1+r. Cases a=0,1 with an absent or impossible edge contribute zero. The two compensating identity products concern distinct diagonal indices; all other direct-edge coefficients are positive. Reversing the orientation multiplies the minor by G_(a+1)g_(a+1)/(G_a g_a), a positive polynomial, so the transpose case follows as well.

* delta=2: only minimal permutations can occur through degree three. The zero-cut blocks are either two independent displacement-one edges, or a displacement-two path from a to a+2 (up to transpose). When midpoint a+1 is absent there is no sign. When present it suffices to show nonnegativity at B^3 of the 2-minor of rows (a,a+1), columns (a+1,a+2). By (6), this coefficient is
\[
 [a][a+1](A_{a,1}+A_{a+1,1})
   -q{a\brack2}_q(A_{a,2}+A_{a+1,0}).
\tag{9}
\]
For a<2 the negative product vanishes. For a>=2, [a][a+1]-[2]q{a,2}=[a](1+q^a) is nonnegative. Also A_(u,1)>=A_(u,2) coefficientwise for u>=2: the adjacent difference from (6) at d=1 equals q^(u+1)+q^(u-1)-1+r q^(u-3)([u]-[2]), interpreting the last term as zero for u=2. Finally [2] A_(u,1)>=A_(u,0) for u>=2. Their difference equals
\[
 q s_u+(q^2[u-1]-1)(q^u+q^{u-2}-1)-[u]r q^{u-2}.
\]
Bound the parenthetical q^u+q^(u-2)-1 below by q^u in the coefficient order at q=1+r. The last two terms then give at least q^(u-2)([u-1](q^4-qr)-q^2-r). Its bracket is (q^2-1)^2+([u-1]-1)(q^4-qr), positive in r. Together these inequalities prove (9). The reverse block is a transpose times G_(a+2)g_(a+2)/(G_a g_a), positive, and its degree-two coefficient is already covered by the leading theorem. Products with other minimal blocks use only nonnegative coefficients.

All unused terms have positive sign or vanish. This completes the cubic central theorem for arbitrary minor order. Multiplication by g_v gives the cubic band of L, and the support-dependent denominator absorption of Section 5 works coefficient by coefficient through B^3, since all other factors have nonnegative B-valuation. Therefore the divided gap-Newton theorem holds through B-degree three, with no bound on r-degree or order. The stronger leading-displacement theorem concerns central minors, not an unrestricted claim for all Newton coefficients of the full mixed Hankel. Higher B-degrees beyond these results remain open.

## 7. Unrestricted B for all order-two minors and arbitrary-order one-sided gap support

These are complementary all-degree results, not just numerical tests. In fact they hold for the more general family
\[
 F_n=q^{c\binom n2}\prod_{\ell=1}^p G_n(B_\ell),
 \qquad G_n(b)=\prod_{h=0}^{n-1}(1+b(q^h-1)),
 \quad c,p\in\mathbb Z_{\ge0}.
\tag{10}
\]
The problem here has c=p=1. Newton positivity always means every fixed r-degree coefficient in the nonnegative ordinary Newton basis of shifts and excess gaps, with polynomial weights in the independent B parameters. The arguments below use no assertion about central total nonnegativity.

**Order-two theorem.** For every n>=0 and s,t>=1,
\[
 \frac{F_nF_{n+s+t}-F_{n+s}F_{n+t}}{st}
\tag{11}
\]
is jointly Newton-positive in n,s-1,t-1 at every r-degree and all B-degrees. To prove this let f_h=F_(h+1)/F_h be the product of c factors q^h and p factors 1+B_l(q^h-1); these are explicit polynomials, not rational divisions in the argument. Write the numerator as
\[
 F_n F_{n+t}\left(\prod_{k=0}^{s-1}f_{n+t+k}-\prod_{k=0}^{s-1}f_{n+k}\right).
\]
Use ordered blocks of n,t,s labels, in that order. Each unrestricted factor q^h counts an arbitrary subset of h earlier labels with weight r per chosen pair; each G-factor counts either no pair or a nonempty subset of earlier labels with weight B_l once and r per pair. For each of the s last-block children the first product in parentheses counts these choices among earlier labels in all three blocks, the second is precisely its subfamily with no parent from the t-block. The difference is therefore the positive enumerator of choices having at least one pair from a t-block parent to an s-block child. Multiply by independent choices on the first n and first n+t labels, as prescribed by the prefactors. All choices use only finitely many labels as endpoints of marked pairs at fixed r-degree. Group by exactly the subset of labels used in each block (deletion and ordered relabeling preserve every rule and the witness crossing). This gives a positive sum of binom(n,a)binom(s,b)binom(t,d) with b,d>=1, since the crossing uses both blocks. Dividing by st changes the latter factors to binom(s-1,b-1)/b and binom(t-1,d-1)/d. This proves (11) in the required excess gaps. For two independent initial index shifts i,j replace n by i+j and apply ordinary binomial Vandermonde; all coefficients remain nonnegative. The theorem covers all Newton support for order two, beyond the previous finite degree and top-support bands.

**One-sided all-order theorem.** Fix any increasing column list J (arbitrary gaps). Then the full divided Hankel minor det(F_(i_a+j_b))/(Delta(I)Delta(J)) is Newton-positive in *all* row gap and shift coordinates at every r-degree, jointly in all B parameters. In addition the initial shift of J may vary jointly with them (proved next). Only mixed Newton support involving genuine excess gaps on both sides remains.

For the first assertion set Z_i=q^i-1 and Q_j=q^(c binom(j,2)). The exact factorization is
\[
 F_{i+j}=F_i Q_j \sum_{k\ge0} Z_i^k C_{j,k},
 \qquad
 C_{j,k}=[Z^k]\prod_{h=0}^{j-1}(1+Z)^c
   \prod_{\ell=1}^p(1+B_\ell(q^h-1)+B_\ell q^h Z).
\tag{12}
\]
Flatten the factors in a fixed order within each stage h. The coefficient array C is TN by the Critic's nested-factor LGV proof: paths from a source at the left of the first j blocks to a sink at column zero, with each linear factor giving a horizontal or rise-one edge. Any reversed endpoints force an intersection. All edge weights are nonnegative in r,B. Thus every selected C minor for the fixed J is a nonnegative polynomial, and division by Delta(J)>0 is harmless.

For the other matrix E_(i,k)=Z_i^k, its minor for increasing K divided by Delta(I) is the Schur polynomial s_lambda(Z_(i_a)) times
\[
 \frac{\Delta(Z_I)}{\Delta(I)}
 =\prod_{a<b}q^{i_a}\frac{q^{i_b-i_a}-1}{i_b-i_a}.
\]
The ordinary alternant formula gives s_lambda with nonnegative coefficients. Every Z_i and q^i is Newton-positive in row coordinates; every difference quotient is too because for integer h>=1,
\[
 \frac{(1+r)^h-1}{h}=\sum_{d\ge1}\frac{r^d}{d}\binom{h-1}{d-1}.
\]
Here h-1=b-a-1+sum_(a<=k<b)g_k is a nonnegative constant plus row excess gaps. Expand ordinary binomials by disjoint label choices. Multiplicative closure of the Newton cone now proves the divided E-minor assertion. F_i is Newton-positive by the same label enumeration as above, and Q_j is fixed. Apply Cauchy--Binet to (12). The sum has finite support at each r-degree since every Z_i has valuation >=1 and each chosen column list K contributes valuation >=sum K. This establishes all orders and all B-degrees on one variable side, without relying on K of Section 6.

**Joint initial-shift extension.** Let J have fixed gaps and minimum zero, and let its shift s vary independently. Let I have arbitrary variable shift and gaps, and write S=sum I+sum J. Put a_l(s)=1+B_l(q^s-1) and B'_l=B_l q^s/a_l(s). From (10) the exact shift covariance is
\[
 F_{n+s}(\boldsymbol B)=F_s(\boldsymbol B)\,q^{csn}
       \prod_\ell a_\ell(s)^n\,F_n(\boldsymbol B').
\]
Indeed each shifted factor with index s+h is a_l(s)(1+B'_l(q^h-1)). The denominators disappear in the finite product. Write D(I,J) for the divided minor. Consequently
\[
 D(I,J+s)=F_s^m\sum_{\mathbf k}\boldsymbol B^{\mathbf k}
       q^{s(cS+\sum k_\ell)}\prod_\ell a_\ell(s)^{S-k_\ell}
       [\boldsymbol B^{\mathbf k}]D(I,J).
\tag{13}
\]
For fixed I,J the B_l-degree of D is at most S, by the product formula for F_n and the equal sum of indices in every determinant term. For a nonzero Newton support alpha in the row coordinates of [r^d B^k]D(I,J), the one-sided theorem implies a positive value at I(alpha); hence k_l<=S(I(alpha),J) for all l. On the translated grid w=alpha+y each S-k_l is therefore a nonnegative constant plus a linear form in y with nonnegative integer coefficients. The same holds for cS+sum k_l. The powers in (13) are jointly Newton-positive in (s,y): q^(sM) counts arbitrary subsets of pairs between s labels and M labels, and a_l(s)^M counts a nonempty subset of the s labels per activated M-label, with B_l per activation. If M=C+sum d_p y_p, use C fixed labels and d_p distinguished copies of each variable label; grouping by the underlying variable labels used gives Newton positivity. F_s^m has the earlier-parent count. Multiply these factors and translate back using the binomial support identity of Section 5. All sums are coefficientwise finite, since F_n has B_l-degree <=r-degree for each monomial, and all shift factors in (13) have nonnegative valuations. The equality extends to w outside the support by the vanishing binomial factor, exactly as in Section 5. This proves the joint statement.

The combination gives full Newton positivity when either side's genuine-gap support is empty (with both initial shifts arbitrary), or for order <=2 with all gaps variable, and Section 6 gives every support through B-degree three for c=p=1. The unrestricted mixed excess-gap support at order >=3 and B-degree >=4 is still open; the all-order central TN criterion is one possible way to close it. These proofs also cover any finite product of q-gammas times a nonnegative integral power of the pure-q sequence in (10), for the one-sided and order-two assertions. No original-problem count change.

The finite [shift and order-two checker](../sims/rank-pair-shifts-agent21.py) performs 672 exact rational shift evaluations and 64 divided order-two Newton checks through r^7. The unbounded assertions above are analytic.

## 8. All B-degrees at the first two r-levels of the scaled central matrix

**Theorem.** For every minor of K=L diag(1/g_v), both [r^0] and [r^1] are coefficientwise nonnegative polynomials in B. This is a different all-order central band from the B-cubic result; it is not an assertion about unrestricted r.

### Exact first variation

Put c=1+B, Y=X-1, f(Y)=Y(c+B Y), z=B(1+Y), and A=1+z. For the polynomial of row u in the Newton coefficient basis (i.e. sum_v K_(u,v)Y^v, not S_u(1+Y)), write
\[
 R_u(Y)=[r^0]\sum_v K_{uv}Y^v=f^u,
 \quad W_u(Y)=[r^1]\sum_v K_{uv}Y^v.
\]
Then
\[
 W_u=u B Y f^{u-1}+\binom u2 Y f^{u-2} H(Y),
 \quad H(Y)=2B+(6B+5B^2)Y+(B+7B^2)Y^2+B^2Y^3.
\tag{14}
\]
Terms with zero prefactor are omitted, including u=0. For a direct derivation, differentiate (5) at r=0, using
\[
 {u\brack l}_{1+r}=\binom ul(1+\tfrac12 l(u-l)r+O(r^2)),\quad
 N_l(1+Y)=Y^l-r\binom l2Y^{l-1}+O(r^2).
\]
The product G_u/G_l has derivative B(binomial(u,2)-binomial(l,2)), and q^binomial(l,2) supplies the remaining scalar derivative. Summing the binomial moments in l gives
\[
 [r]S_u(1+Y)=\binom u2Y^u A^{u-2}(zA+B(A^2-z^2))
       -\binom u2Y^{u-1} A^{u-2}(z^2+1).
\]
Conversion back to the coefficient basis adds (Y/2)(f^u)''. Thus (14) follows by expansion, including u=1 directly.

### Path cofactors and a long-edge inequality

Fix lists U,V of equal size. Let P_(u,v)=binom(u,v-u), extended by zero off its support, and use P[U,V] in all cofactor sums. Define d=v-u, s=2u-v for an entry, and D=det(P[U,V]). Write X_g=sum_(i,j) cof_(i,j) P_(u_i,v_j) g(u_i,v_j) for the indicated weighting function g. Use the abbreviations X_s, X_ds, X_ss=X_(binom(s,2)), X_dd=X_(binom(d,2)). Finally set
\[
 X_*=\sum_{i,j}\operatorname{cof}_{ij}\binom{u_i}{2}\binom{u_i-2}{v_j-u_i+1},
\]
with zero when u_i<2. Define A_2=X_dd+X_ds/2 and A_1=X_ss+X_ds/2. Then
\[
 D,A_1,A_2,X_s,X_{ds},X_*+2A_1\ge0.
\tag{15}
\]
The inequalities are over integers or rationals, without assumptions on whether D vanishes. For D use the usual step-one/step-two lattice from sources (-u,0) to sinks (0,v). The numbers A_1,A_2 count nonintersecting ordinary families with one marked step of rise 1 or 2 respectively, weighted by h=-t-1 for an edge from column t to t+1. Indeed assigning q^h to that step type gives the entry q^binom(s,2){u,d}_q or q^binom(d,2){u,d}_q; differentiating gives the stated cofactor sums. For X_s, row and column cofactor identities give X_s=(2 sum U-sum V)D, nonnegative since a feasible ordinary matching requires each s>=0.

For X_ds insert one additional kind of edge from (t,y) to (t+2,y+3) of weight epsilon h, h=-t-1, with t<=-2. An entry's coefficient of epsilon is binom(u,2)binom(u-2,d-1)=ds P_(u,v)/2: the ordinary steps and their rise counts are determined, and sum_(h=1)^(u-1) h=binom(u,2). LGV cancels families intersecting at vertices. In a vertex-disjoint family with one such long edge no path can reverse its order relative to that edge: a normal path below at t rises by at most 4 over the next two columns, ending at most at the long edge's endpoint; a path above rises by at least 2, ending at least at that endpoint. Equality would be a vertex intersection. A new source during the long edge starts at height zero and cannot overtake. Thus all surviving families have positive sign, proving X_ds/2>=0.

For X_* use instead a long edge from (t,y) to (t+2,y+1), also of weight epsilon h. The coefficient is binom(u,2)binom(u-2,d+1). Only vertex-disjoint families with exactly one long edge contribute to its determinant derivative. Any negative family has exactly one ordinary path overtaking the long edge. Indeed the only possible overtakers already present at t start one or two units below y, or a new source starts at t+1 when y=0. At most two overtake, and the negative sign requires an odd number. Paths above cannot be overtaken by the long edge. All ordinary pairs retain order. The single overtaker is the immediate path below at t (if one started at t+1 and y=0 it is the new source). A path between it and the long-edge path would have started at y-1 and risen at least 2, hence would have to overtake as well, since equality at the endpoint is forbidden.

Exchange the two tails at column t+2 and replace the two segments by ordinary steps, retaining the long-edge path A as the upper path. If the overtaker was d0 units below and rose R over the two columns, the only cases are (d0,R)=(1,3),(1,4),(2,4). The new rise of A is R-d0, that of the lower path is d0+1. Choose intermediate height y+1 for A and y for the lower path. These give rises (1,1) and (1,1) in the first case, (1,2) and (1,1) in the second, and (1,1) and (2,1) in the third. Other paths above have intermediate height >=y+2. Paths below the overtaker have intermediate height <y: for d0=2 this follows from the maximum rise, and for d0=1 reaching y would force a second overtaking or a collision at t+2. New sources at t+1 are at height zero and cannot collide (y>=1 in these cases). In the remaining source case y=0, A starts at t, the overtaker starts at t+1 and takes rise 2, and the new segments are A's two rise-1 steps and the new source's single rise-1 step. These are disjoint from all other paths.

We have thus produced an ordinary vertex-disjoint family with sorted endpoints. Mark A's rise-1 edge at t, of weight h. From the marked family, the lower path is determined (the immediate path below at t, or the new source at t+1 when y=0). The start and end heights determine the case; swap tails back and restore the long edge. The original overtaker's intermediate height has at most two possibilities (only R=3 has two orders). Thus at most two negative families map to any marked family, with equal h weight. This proves X_*>=-2A_1 after ignoring the positive long-edge families, and establishes (15).

### Complete sign certificate for the derivative

Let S=2 sum U-sum V and T=sum V-sum U. At r=0 the entry is c^s B^d P_(u,v); all nonzero permutation products have the common factor c^S B^T. The same coefficient extraction in (14) gives the exact Laurent notation identity
\[
 [r]\det K[U,V]=c^S B^T\left[
 A_2+\frac{B(6+5B)}{c^2}A_1+\frac{B^2}{2c^2}X_{ds}
      +\frac{B}{c}X_s+\frac{2B^2}{c^3}X_*
 \right].
\tag{16}
\]
For clarity, the four pair coefficients before regrouping are respectively 2B X_* B/c^3, (6B+5B^2)X_ss/c^2, (1+7B)X_ds/(2c), X_dd; the single mark contributes B X_s/c. The regrouping uses A_1,A_2.

If S>=3 and T>=0, combine the potentially negative last term with A_1:
\[
 \frac{B(6+5B)}{c^2}A_1+\frac{2B^2}{c^3}X_*
 =\frac{B(6+7B+5B^2)}{c^3}A_1+
      \frac{2B^2}{c^3}(X_*+2A_1).
\]
All resulting coefficients are nonnegative by (15), and multiplying by c^S B^T clears every denominator as a monomial power. If S<0 there are no contributing permutation products, because all entries have v<=2u. If S=0,1,2 then X_*=0 (any such contributing entry requires s>=3). For S=2 all remaining denominators have exponent at most 2. For S=1, X_ss=0, so the bracket is A_2+3B X_ds/c+B X_s/c; for S=0 it is just A_2. Again no negative power remains. If T<0 then every base or ordinary-pair contribution vanishes, and only X_* can contribute; this requires T>=-1, S>=3. For T=-1 equation (16) gives 2B c^(S-3) X_*>=0 by (15) with A_1=0. The coefficient at r^0 follows from the ordinary path matrix and its monomial scaling. This proves the claimed all-order r-band with a constructive sign cancellation, not a division of a positive polynomial by an arbitrary positive denominator.

The [exact replay](../sims/rank-pair-r1-agent21.py) checks 25 entries of (14) and 9141 small minors for all inequalities (15) and the cleared derivative formula. The finite checks are supplementary to the arbitrary-order path proof. The first-variation technique suggests studying higher r-degree long-edge configurations and their multiple crossings; no higher-r claim is made here.


## 9. All-degree flag minors and subtraction-free rational central TN

There is a second exact factorization which does not establish coefficientwise TN of the full central matrix, but does establish **all flag minors at every degree** and full TN over the subtraction-free rational-function semifield. It is also a useful structural test for any proposed polynomial factorization.

Write \(p_j(X)=\prod_{h=0}^{j-1}(1-B+Bq^hX)\), \(D_j(X)=X^j p_j(X)\), and let \(C^{N}_{j,v}=[N_v]D_j\), where the brackets denote the coefficient in the Newton polynomial basis \(N_v(X)=\prod_{h<v}(X-q^h)\). The exact kernel (1), evaluated at \(X=q^i\), gives
\[
  \frac{D_j(X)}{G_j}=\sum_{u=0}^{j}P_{j,u}\frac{S_u(X)}{G_u},
  \qquad C^N=A K,\qquad A=\operatorname{diag}(G_j)P\operatorname{diag}(G_u^{-1}).
  \tag{19}
\]
Indeed \(F_{i+j}/(F_iF_j)=q^{ij}p_j(q^i)/G_j\) on the one hand; on the other, (1) and \(N_v(q^i)=g_vP_{i,v}\) give the right side. Equality at infinitely many distinct \(q^i\) over the rational-function field proves the polynomial identity. Here \(A\) is unit lower triangular; (19) is a rational identity with polynomial \(C^N,K\).

Multiplication by \(X\) in the \(N\)-basis is upper bidiagonal with diagonal \(q^v\), superdiagonal 1, since \(XN_v=N_{v+1}+q^vN_v\). Multiplication by \(1-B+Bq^h X\) is upper bidiagonal with diagonal \(1+B(q^{h+v}-1)\) and superdiagonal \(Bq^h\). Both have entries in \(\mathbb Z_{\ge0}[B,r]\) for \(q=1+r\), and commute as polynomials in the multiplication-by-\(X\) operator. For row \(j\), apply the two factors for each stage \(h=j-1,j-2,\ldots,0\), in the same fixed order within each stage. This produces a common directed path network from source \((-2j,0)\) to sink \((0,v)\): at each step the height stays or increases by one, with the indicated coefficient as edge weight, and stage \(h\) uses the same two horizontal columns for every source. Two paths connecting inverted source/sink order intersect: at the later source column the earlier path has nonnegative height, and at the right boundary their order is reversed, so their integer height difference, changing by at most one, passes through zero. The weighted Lindström–Gessel–Viennot cancellation therefore proves coefficientwise TN of \(C^N\), including arbitrary gaps in both index lists.

For a minor of \(K\) with row list \(I=(0,1,\ldots,m-1)\) and any increasing column list \(J\), (19) restricts to \(C^N[I,J]=A[I,I]K[I,J]\). Since \(\det A[I,I]=1\),
\[
 \det K[I,J]=\det C^N[I,J]\in\mathbb Z_{\ge0}[B,r].
 \tag{20}
\]
Likewise let \(J=(0,1,\ldots,m-1)\) and \(I\) be arbitrary. The symmetrizer \(W=\operatorname{diag}(G_u g_u)\) satisfies \(K=W K^t W^{-1}\), from \(M=M^t\) and \(K_{uv}=G_uM_{uv}/g_v\). Thus
\[
 \det K[I,J]=\left(\prod_{a=1}^m
  \frac{G_{i_a}g_{i_a}}{G_{a-1}g_{a-1}}\right)\det K[J,I].
\]
Since \(i_a\ge a-1\), every ratio here is a polynomial with nonnegative coefficients: the \(G\)-ratios are products of \(1+B(q^h-1)\), and the \(g\)-ratios are products of \(q^h(q^{h+1}-1)\). This proves (20) for initial consecutive columns as well. In particular every leading principal minor of \(K\) is a nonzero polynomial with constant term 1 in \(B\), because \(K|_{B=0}=I\). All corresponding flag minors of \(L\) are also coefficientwise nonnegative, by the column scaling \(L=K\operatorname{diag}(g_v)\).

**Subtraction-free rational theorem.** Every finite minor of \(K\) or \(L\) is a quotient of two polynomials with nonnegative coefficients in \(B,r\), with nonzero denominator. In particular both matrices are numerically TN for all \(B,r\ge0\). This is stronger than numerical TN as an algebraic certificate but strictly weaker than coefficientwise polynomial TN.

Proof: let \(\mathcal R_+\) be the semifield consisting of zero and ratios of nonzero polynomials in \(\mathbb Q_{\ge0}[B,r]\); it is closed under addition, multiplication, and inversion of nonzero elements. Fix a leading \(n\times n\) square, using indices \(0,\ldots,n-1\); all leading principal determinants of \(C^N\) and \(K\) are nonzero. Denote the unit-lower, diagonal, unit-upper factorization of \(K\) by \(K=L_0 D_0 U_0\) (the subscript distinguishes these from the original \(L,D\)). Then (19) says \(C^N=(A L_0)D_0 U_0\), so the latter matrix has exactly the same \(D_0,U_0\). The pivots in \(D_0\) are ratios of successive leading principal determinants and belong to \(\mathcal R_+\).

We show that every minor of \(U_0\) belongs to \(\mathcal R_+\). The standard Neville elimination argument is included to distinguish a rational certificate from a polynomial one. For a finite matrix \(H\) all of whose minors are nonzero elements of a subtraction-free rational semifield, eliminate column \(j\) in descending row order \(i=n,n-1,\ldots,j+1\) (indices 1-based). If \(H^{(j)}\) denotes the entries after elimination of columns \(1,\ldots,j-1\), then for \(i,k\ge j\)
\[
 H^{(j)}_{i,k}
 =\frac{\det H[i-j+1,\ldots,i;\,1,\ldots,j-1,k]}
 {\det H[i-j+1,\ldots,i-1;\,1,\ldots,j-1]} .
\]
This follows by induction: the next row subtraction with multiplier \(H^{(j)}_{i,j}/H^{(j)}_{i-1,j}\) gives the formula at \(j+1\) by the two-border determinantal identity (common \(j-1\) rows and \(j-1\) columns, the two distinct boundary rows and columns). Empty denominator is 1. In particular every multiplier is in the positive semifield. Reversing the row subtractions expresses the unit-lower factor as a product of elementary lower bidiagonal matrices with those nonnegative multipliers; each has all minors in the semifield, hence so does the product by Cauchy–Binet. Applying this argument to the transpose of \(H\) gives the assertion for its unit-upper factor.

To handle zeros in \(C^N\), introduce an independent indeterminate \(\epsilon\), let \(T_{ij}=\binom{i}{j}\epsilon^{i-j}\) for \(i\ge j\) and 0 otherwise, and let \(R=T T^t\). The ordinary Pascal matrix is TN by the binomial path model (equivalently, the divided-Pascal proof in Section 3), and its minors with initial consecutive columns are strictly positive at distinct increasing rows, since the determinant is the Vandermonde divided by \(\prod_{k=0}^{m-1}k!\). Row/column monomial scaling proves that every minor of \(T\) is nonnegative in \(\epsilon\); Cauchy–Binet choosing the initial intermediate list shows every minor of \(R\) is nonzero and coefficientwise nonnegative. Now \(H_\epsilon=R C^N R\) has every minor a nonzero polynomial in the nonnegative cone of \(\epsilon,B,r\): choose both intermediate lists initial, so the middle minor is a nonzero leading principal determinant. By Neville elimination applied to \(H_\epsilon^t\), the unit-upper factor has every minor in the subtraction-free rational semifield with \(\epsilon\) adjoined. At \(\epsilon=0\), \(R=I\), and the unit-upper factor specializes to \(U_0\) regularly over \(\mathbb Q(B,r)\), since the ordinary LDU formulas have denominators only products of nonzero leading principal determinants. For a ratio of nonnegative polynomials in \(\epsilon,B,r\) regular at \(\epsilon=0\), its value there is either zero or the ratio of the first nonzero \(\epsilon\)-coefficients of the numerator and denominator. Thus every minor of \(U_0\) belongs to \(\mathcal R_+\).

Finally \(K=W K^t W^{-1}\) and uniqueness of the LDU factorization imply \(L_0=W U_0^t W^{-1}\), since conjugating by a nonsingular diagonal preserves the unit triangular form and the diagonal pivots. The diagonal entries of \(W\) and their inverses belong to \(\mathcal R_+\). Therefore \(L_0,D_0,U_0\) all have minors in \(\mathcal R_+\), and Cauchy–Binet proves the claim for \(K\), and then \(L\). Any fixed minor is contained in some such leading square. At \(B,r>0\) the denominator is strictly positive, and the polynomial entries of \(K,L\) give TN at the boundary by continuity.

**Limitation.** A subtraction-free ratio which happens to be a polynomial need not have nonnegative coefficients; e.g. \((1+B^3)/(1+B)=1-B+B^2\). The denominators from Neville elimination are not just \(G_u\)-factors known to absorb into the Hankel row products. Consequently this theorem does not prove full coefficientwise central TN or close the unrestricted two-sided Newton conjecture. It isolates the unresolved step as polynomial cancellation beyond a fully positive path model for flags and subtraction-free rational network for all minors.
