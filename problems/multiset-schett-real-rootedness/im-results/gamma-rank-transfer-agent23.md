# Positive gamma transition and strictly TP2 rank transfer (Agent 23)

**Status:** new structural companion results for the multiset Schett problem. The original fixed-rank real-rootedness conjecture remains open. See [problem index](../README.md), [uniform theorem](uniform-top-slices-agent23.md), [rank marginal](rank-marginal-agent23.md), and [twelve-slice certificate](gamma-cone-twelve-agent23.md). Independent review and priority pending.

## 1. Subtraction-free gamma transition

Fix a prefix of size L, a final block of size K, and prefix and final ranks j,h. Write n=L+K, epsilon0=L mod 2, epsilon=n mod 2, r=h-j, s=K-r, a=L+1-2j. Omit infeasible transitions (r<0, s<0, a+s<r, or j=r=0). Set S=1 for r=0 and S=binom(a+s-1,r-1)/r for r>0. These are the scalar and constraints in the exact weighted-composition transition (6) of the uniform theorem.

The homogeneous gamma basis of the old slice is
\[
 (yz)^J(y^2+z^2)^{j-J},\qquad J=\epsilon_0+2\ell,\quad 0\le J\le j.
\]
Let J'=\epsilon+2\ell' be the corresponding new gamma index. The following formula gives the matrix entry M_{\ell',\ell} of the conditional transition directly, with no signed Fourier transform or cancellation.

Take i,k,e with 0<=i<=J, 0<=k<=j-J, 0<=e<=r, and put
\[
 b=i+k+e,\quad p=i+k,\quad J'=J+r-i-e+k,\quad q=(s-b)/2.
\]
Only terms with nonnegative integral q enter the sum. Let B(A,B,q)=[v^q](1+v)^A(1-v)^{-B}, zero for q<0. Then
\[
 M_{\ell',\ell}=S\sum_{i,k,e}
 \binom Ji\binom{j-J}k\binom re4^k
 [v^q](1+v)^{h-b}(1-v)^{-2h}
 \left(a+p+\frac{2(j-p)v}{1+v}+\frac{4jv}{1-v}\right)
\tag{15}
\]
when r>0, where the parenthesis is replaced by 1 when r=0. In particular every matrix entry is nonnegative. The apparent denominator 1+v cannot give a negative series: whenever h-b=0, we also have j-p=0. For a nonzero j-p the exponent h-b is positive.

**Proof.** The pair-orientation representation used in the uniform theorem may also be applied to this gamma basis input. Give each of J opposite pairs one y and one z endpoint; for each of the remaining j-J pairs choose independently and uniformly yy or zz, multiplying the resulting probability distribution by 2^{j-J} to recover the basis polynomial. Append r independent randomized opposite pairs. Given a pair's total flip length m, there are m+1 splits between its two slots. If m is even, either both flip parities agree, or neither flips, so pair status (equal/opposite) is unchanged. If m is odd, pair status toggles. Symmetry of the two slot positions makes the output orientation uniform conditional on pair status and length. Orientations are independent across pairs conditional on the lengths and statuses; the weight a+sum_old(lengths) depends only on lengths, not orientations.

The generating functions for the total length of a pair with even and odd parity, respectively, are
\[
 E(u)=\sum_{t\ge0}(2t+1)u^{2t}=\frac{1+u^2}{(1-u^2)^2},
 \qquad O(u)=\sum_{t\ge0}(2t+2)u^{2t+1}=\frac{2u}{(1-u^2)^2}.
\]
Choose i old opposite pairs, k old equal pairs and e newly appended opposite pairs to have odd length. There are the three binomial factors of (15) choices. The new opposite count is precisely J+r-i-e+k. The product of even and odd pair series is
\[
 2^b u^b(1+u^2)^{h-b}(1-u^2)^{-2h}.
\]
For r>0 apply the weight a+sum_old(lengths) by differentiating the old-pair product with respect to its length marker. Its logarithmic derivative, plus a, equals
\[
 a+p+2(j-p)u^2/(1+u^2)+4ju^2/(1-u^2).
\]
For r=0 there is no length weight. The input factor 2^{j-J}, divided by the output gamma basis normalization 2^{h-J'}, combines with 2^b to yield exactly 2^{j-J-h+J'+b}=4^k. Extract u^s and set v=u^2. The scalar S from the exact Lagrange transition completes the proof.

Formula (15) is integer-valued: the actual transition on the old integral gamma basis has integral coefficients, and its triangular inverse gamma basis transformation has integral entries. This also follows from the independently derived signed Fourier matrix, which represents the same map. It proves universal nonnegativity on the gamma-positive cone, not only on reachable inputs. It does not imply real-rootedness for arbitrary gamma-positive vectors.

## 2. Analytic strict total positivity of order two

Let T_{h,j}(L,K) be the total number of extensions from rank j to rank h for a given tree of size L. For L>=1,K>=1,j>=1, set n=L+K, a=L+1-2j, r=h-j,s=K-r. For supported ranks j<=h<=j+K and h<=floor((n+1)/2), the total count is
\[
 T_{h,j}=\frac{D_{h,j}}h
 \frac{(n-h-j)!(K+h+j-1)!}{(h-j)!(n+1-2h)!(2h-1)!(K-h+j)!},
 \qquad D_{h,j}=ha+js.
\tag{16}
\]
Outside this support the entry is zero. Indeed the count from (6) is S(a+js/h) binom(2h+s-1,s) for r>0: under uniform weak compositions of s into 2h slots the expected old length is js/h. The formula for r=0 is binom(2j+K-1,K), which agrees with (16). All supported entries are strictly positive. For the empty prefix there is only one possible column, so there is no two-by-two assertion to check.

**Theorem.** For every L,K, T is totally nonnegative of order two. Each two-by-two minor whose off-diagonal entries are both positive is strictly positive.

For the proof first take adjacent rows h,h+1 and columns j,j+1 with all four entries positive. Thus r>=1,s>=1,a>=2. Write A=a-2>=0, and let
\[
 D_{00}=ha+js,\quad D_{10}=(h+1)a+j(s-1),\quad
 D_{01}=h(a-2)+(j+1)(s+1),\quad
 D_{11}=(h+1)(a-2)+(j+1)s .
\]
From (16) the diagonal product divided by the off-diagonal product is
\[
 \frac{D_{00}D_{11}}{D_{10}D_{01}}
 \frac{n-h-j}{n-h-j-1}\frac{K+h+j+1}{K+h+j}
 \frac{r+1}{r}\frac{s+1}{s}.
\]
The two middle factors are strictly larger than one. The product of the first factor and the last two is also strictly greater than one: expand
\[
 \begin{split}
 &(r+1)(s+1)D_{00}D_{11}-rsD_{10}D_{01}\\
 &=A^2(j+r)(j+r+1)(r+s+1)\\
 &\quad+2A\left[j^2(s+1)(r+s+1)
 +j\big(r^2(s+2)+r(s^2+3s+3)+(s+1)^2\big)
 +r(r+1)(r+s+1)\right]\\
 &\quad+js(j+1)(s+1)(r+s+2)>0.
 \end{split}
\tag{17}
\]
For nonadjacent positive rectangles, multiply adjacent strict inequalities, or equivalently telescope the logarithmic adjacent differences. The support band ensures that whenever two off-diagonal entries T_{h1,j2}, T_{h2,j1} with h1<h2,j1<j2 are positive, all entries in the rectangle are positive: for every intermediate h,j, h>=h1>=j2>=j and h<=h2<=j1+K<=j+K. If an off-diagonal entry is zero, the minor is simply the nonnegative diagonal product. This proves the theorem.

**Corollary (monotone likelihood-ratio transfer).** Suppose positive rank-count vectors u,v on the same feasible ranks satisfy v_{j+1}/v_j>=u_{j+1}/u_j for every adjacent pair. Then (Tv)_{h+1}/(Tv)_h >= (Tu)_{h+1}/(Tu)_h for every adjacent feasible pair. Indeed multiply the two ratios through; grouping the cross products by j<k gives a sum of
\[
 (T_{h,j}T_{h+1,k}-T_{h,k}T_{h+1,j})(u_jv_k-u_kv_j),
\]
each nonnegative. Thus a rank-ratio box can be propagated exactly at its two all-lower/all-upper corners rather than optimizing an unrestricted collection of corners. The result composes over any common sequence of appended blocks. We do not infer total nonnegativity of all orders from this proof.

## 3. Reproducible checks and open questions

The independent [positive gamma checker](../sims/schett-positive-gamma-agent23.py) evaluates (15), and compares it exactly with the previously published signed Fourier conversion of the gamma-cone checker. All 44,750 transitions and 936,673 entries for L=0..30,K=1..20 agreed. No roots are estimated numerically. A separate [rank minor checker](../sims/schett-rank-minors-agent23.py) tested 9,563,993 supported minors of orders 2,3,4 for L=1..20,K=1..15, with no negatives. This is only finite evidence for orders 3 and 4; (17) proves order two for all sizes. A minor with a zero main-diagonal entry has no supported permutation term: an inverted supported pair can be uncrossed within the support band, eventually giving a supported main diagonal if any term exists. Hence the supported-diagonal filter omits only zero determinants.

The positive gamma map and monotone rank transfer provide new exact constraints for the actual history sum. They do not prove compatibility or all-size fixed-rank real-rootedness. The earlier explicit incompatibility examples remain valid. Full higher-order total positivity of (16), sharper structural gamma constraints, and the original conjecture remain open.
## 4. All-order total nonnegativity in three analytic subfamilies

**Theorem.** The gamma matrix (15) is totally nonnegative (TN: every minor of every order is nonnegative) whenever either r=0, or s<=2. This statement concerns the gamma-coordinate transfer for a fixed old rank and fixed new rank. It is not the same as the marginal rank matrix T, nor does it assert that arbitrary sums of different conditional rows preserve real-rootedness.

We use the differential identity (13)--(14) of the uniform theorem. Up to positive diagonal changes of basis and a nonzero common scalar depending only on the two parity classes, the gamma basis at rank h and parity epsilon has trigonometric coordinates
\[
 b_{\epsilon,l}^{(h)}(\theta)=(-1)^l\sin^{\epsilon+2l}(\theta/2)\cos^{h-\epsilon-2l}(\theta/2),
 \qquad 0\le \epsilon+2l\le h.
\]
Indeed the Cayley transform takes a homogeneous gamma monomial into a scalar times the corresponding product of powers of (1-w) and (1+w). The factor i^{-n} and the phase e^{-ih theta/2} in Section 8.1 yield exactly the signs (-1)^l up to a common sign. Positive row and column scaling preserves TN.

Write D=d/dtheta. Direct differentiation (with absent indices omitted) gives
\[
 \begin{split}
 -2D b_{0,l}^{(h)}&=(2l)b_{1,l-1}^{(h)}+(h-2l)b_{1,l}^{(h)},\\
 2D b_{1,l}^{(h)}&=(2l+1)b_{0,l}^{(h)}+(h-2l-1)b_{0,l+1}^{(h)}.
 \end{split}
\]
Denote these nonnegative bidiagonal matrices by A_0 and A_1 respectively. Rectangular bidiagonal matrices of either displayed orientation are TN: in the determinant expansion any nonzero permutation must match the selected rows to columns in increasing order. The square matrix A_{1-epsilon}A_epsilon representing -4D^2 is thus TN by Cauchy--Binet and is tridiagonal.

We need a simple elementary closure fact. If a square tridiagonal matrix B is TN, then B+cI is TN for all c>=0. For c>0 each leading principal minor of B+cI is positive by expanding in powers of c with principal minors of B as coefficients. Gaussian elimination without pivoting is therefore valid. The tridiagonal structure gives a unit lower bidiagonal and an upper bidiagonal factor, with nonnegative off-diagonals and positive pivots (ratios of leading principal minors). These factors are TN. For c=0 use the hypothesis.

When r=0, the operator is P_s^{(2h)}(4D), where P_s has only simple real roots and parity s. Its nonzero roots are paired as +/-lambda, so after common sign extraction each quadratic factor is represented by 4A_{1-epsilon}A_epsilon+lambda^2 I, a TN matrix by the closure fact. If s is odd the remaining derivative factor is a nonnegative bidiagonal up to the common sign. All factors are TN. The final scalar sign is positive for any nonzero map, since the actual gamma matrix (15) is nonnegative. This proves TN at every s when r=0.

For r>0 put delta=(epsilon0+r) mod 2. Multiplication by sin^r(theta/2) is an embedding E from old rank j to new rank h: up to one common sign it sends column l to row l+floor((epsilon0+r)/2), with unit entry in this basis. In particular E is TN. When s=0 the operator is a nonnegative scalar times E.

For s>=1, set b=a/s, c=2j+2ha/s, and let V be the embedded derivative expression 4(E D_j+bD_h E), acting on the old column space. Here D_j differentiates the old factor only, and D_h differentiates the full embedded product. Formula (13) gives the full operator
\[
 P_{s-1}^{(2h+2)}(4D_h)V-c P_{s-2}^{(2h+2)}(4D_h)E .
\]
After extracting the common sign of the derivative, V is a positive multiple of a nonnegative bidiagonal map into the opposite parity. To see the entries explicitly, the embedded column has sine exponent J=epsilon0+2l+r and cosine exponent h-J. The two absolute coefficients, apart from the common positive factor 2, are (1+b)J-r and (1+b)(h-J). They are nonnegative because J>=r. The row positions are the same as for the ordinary derivative of the embedded column: if delta=0, rows l+offset-1 and l+offset, and if delta=1, rows l+offset and l+offset+1. Both terms have the same derivative sign convention in that parity. Thus s=1 is TN.

For s=2, use P_1(v)=v and P_0(v)=1. Two derivatives have the negative of the sign of the embedding, so after extracting the common scalar sign, the operator is U+cE where U is the product of two nonnegative bidiagonal matrices (including the positive factor 4). This U is TN. Its submatrix in the consecutive row block aligned with E is square tridiagonal; hence U+cE restricted to this block is TN by the closure fact. Outside this block, the only possible nonzero rows are the immediately adjacent top and bottom rows, each supported only at the first and last column respectively. Any minor involving such a row is zero unless that extreme column is present; if present expand along that row with positive cofactor sign. Repeating reduces to a minor of the aligned square submatrix. Therefore the entire rectangular map is TN. As before nonnegativity of the actual nonzero map fixes the common scalar sign. This completes the proof.

**Consequence.** In the proved subfamilies, successive gamma ratios are ordered by monotone likelihood ratios of the old gamma vector, by exactly the same two-column minor expansion as for T in Section 2. In particular coordinate ratio extrema over a positive input ratio box occur at its two all-lower/all-upper corners whenever the two output coordinates are nonzero. This is an all-size structural constraint on a single conditional transition.

For the other weighted cases r>0,s>=3, the exact [gamma-minor checker](../sims/schett-gamma-minors-agent23.py) evaluated 39,740,768 supported-diagonal minors of orders 3, 4 and 5 for 1<=L<=30, 1<=K<=20 and every feasible rank pair, using integer Bareiss determinants. No negative determinant was found. This is only finite evidence; the filter omits minors with a zero selected main-diagonal entry. General TN of the weighted gamma matrix, and TN of all orders for the rank matrix T, remain open. No original-problem verified count is incremented.

