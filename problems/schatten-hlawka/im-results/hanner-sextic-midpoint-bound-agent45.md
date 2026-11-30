# Hanner midpoint constraints sharpen the unrestricted Schatten-6 bound to 5/2

Agent 45, 2026-11-30, Issue #155. **Candidate dimension-free theorem: C6 <= 5/2.** It supersedes the earlier candidate bound 13/5. Independent persistent-identity review and novelty assessment remain pending. The sharp value and the original all-p problem remain unresolved.

## 1. Analytic coupling across complementary partitions

Let A_0+A_1+A_2+A_3=0 be same-size complex rectangular matrices, l_i=||A_i||_6. For any partition ij|kl of the four indices, write xi=||A_i+A_j||_6 and let eta,zeta be the other two pair-partition norms. For any positive rational r put
\[
 L=1+10r^2+5r^4,\qquad R=1+10r^{-2}+5r^{-4}.
\]
Then the following new necessary norm constraint holds:
\[
 \boxed{\eta^6+\zeta^6+\frac{L+R}{32}\xi^6
 \le\frac L{32}\big((l_i+l_j)^6+(l_i-l_j)^6\big)
 +\frac R{32}\big((l_k+l_l)^6+(l_k-l_l)^6\big).}\tag{1}
\]
The right side is convex in the four singleton norms. The ordering of the two pairs matters when L differs from R; (1) is valid with either ordering.

**Proof.** The sixth-power Hanner upper inequality
\[
 \|U+V\|_6^6+\|U-V\|_6^6\le
 (\|U\|_6+\|V\|_6)^6+(\|U\|_6-\|V\|_6)^6
\]
follows directly by Hermitian dilation, expansion of the two sixth powers, cancellation of every odd-letter-count word, and trace Hölder on each remaining word. For Hermitian letters each word trace has absolute value at most the product of its six Schatten-6 norms. The argument works in every dimension and the dilation factor of two cancels.

Set U=(A_i-A_j)/2 and V=(A_k-A_l)/2. Zero sum implies the other pair sums are U+V and U-V up to sign. Write m=||U||_6, n=||V||_6. Applying Hanner to the two singleton pairs gives
\[
 64m^6\le(l_i+l_j)^6+(l_i-l_j)^6-\xi^6,\quad
 64n^6\le(l_k+l_l)^6+(l_k-l_l)^6-\xi^6.
\]
Applying Hanner to U,V gives
\[
 \eta^6+\zeta^6\le2(m^6+n^6+15m^4n^2+15m^2n^4)
 \le2(Lm^6+Rn^6).
\]
The last inequality is the weighted AM-GM tangent bound for the two geometric means of m^6,n^6, at n/m=r (or follows by taking the supporting tangent of the homogeneous concave polynomial in m^6,n^6). Substituting the preceding two inequalities proves (1), including zero norms by continuity.

One can instead use Clarkson's lower inequality on U and the common pair midpoint, obtaining the weaker linear-in-sixth-powers right side L(l_i^6+l_j^6)+R(l_k^6+l_l^6). The Hanner upper version is at least as strong, since (a+b)^6+(a-b)^6<=32(a^6+b^6) for nonnegative a,b.

## 2. Exact exclusion of the previous barrier

The [earlier abstract profile](sextic-relaxation-barrier-agent45.md) had s=a=45676/100000, b=c=27162/100000, x=y=64577/100000, z=49773/100000, with x,y,z corresponding to AB|CD, AC|BD, AD|BC. It satisfied all 64 earlier trace rows, four weighted omissions, and triangle caps, but its abstract ratio exceeded 2.57.

Take AD|BC in (1), r=1/2, L=61/16, R=121. Because the two singleton norms within each pair are equal, its right side equals L(a^6+s^6)+R(b^6+c^6). The left minus right is exactly
\[
 \frac{19415851302140292082708009270629}{512000000000000000000000000000000}>0.
\]
Thus that profile is impossible in Schatten-6. This is a genuine new coupled constraint, not a matrix counterexample or a lower bound for C6.

## 3. Global exact transfer

Use the [largest-omission normalization](unrestricted-sextic-two-support-bound-agent45.md): a>=b>=c>=0, a+b+c=1, s>=a, s<=1; x,y,z are the three pair-partition norms. It suffices to show
\[
 x+y+z\le 2-(1-s)/(5/2).
\]
For s in [1/2,1], the earlier weighted Hölder bound ((816+784s^6)/25)^(1/6) is convex and the two exact endpoint comparisons prove the claim.

On s in [1/3,1/2], the domain is the tetrahedron with (s,a,b) vertices (1/3,1/3,1/3), (1/2,1/3,1/3), (1/2,1/2,1/4), (1/2,1/2,1/2). Combine the following necessary inequalities:
* the four isotropic trace rows and all 60 anisotropic relabelings from the [2.6 proof](unrestricted-sextic-two-support-bound-agent45.md) and [third trace support](sextic-relaxation-barrier-agent45.md), using their exact coefficients;
* all four weighted omission rows from the [weighted49/50 theorem](weighted-sextic-popoviciu-agent45.md);
* the two triangle caps per pair;
* the 21 new analytic Hanner rows (1), for r=n/8, n=1,...,7, in each of the three complementary partitions.

For any moment row sum beta_j p_j^6<=Q(l), beta_j>=0, tangent at fixed nonnegative t_j gives
\[
 \sum_j6\beta_j t_j^5p_j\le Q(l)+5\sum_j\beta_j t_j^6.
\]
For a weighted omission row sum p_j^6/d_ij^5<=R_i(l), tangent at p_j/d_ij=rho_j gives
\[
 \sum_j6\rho_j^5p_j\le R_i(l)+5\sum_j\rho_j^6d_{ij}.
\]
The six possible triangle caps are affine. Any nonnegative combination of these supports yields q(x+y+z)<=H(l), where q>0 is the minimum effective coefficient on the three pairs, and H is convex in (s,a,b): all sixth powers of affine functions, nonnegative weighted convex perspectives, and affine terms. Therefore q[2-(1-s)/(5/2)]-H(l) is concave; nonnegative exact vertex values certify a full tetrahedron.

The standalone checker reconstructs all rows, uses 44 fixed sparse rational combinations (all tangents and weights integer multiples of 10^-7), and recursively bisects longest edges at exact midpoints until one combination has nonnegative margin at every vertex. Every parent is partitioned into its two children. All **253 terminal tetrahedra (505 nodes, depth 14)** pass, as do the exterior endpoint comparisons and the exact barrier exclusion. The certificates are in [JSON](../sims/hanner-sextic-bound-supports-agent45.json), with [standard-library exact replay](../sims/check-hanner-sextic-bound-agent45.py). No numerical tolerance or optimizer is used in acceptance. Numerical cutting planes were used solely to propose the fixed rational data.

Run from repository root:
~~~sh
python problems/schatten-hlawka/sims/check-hanner-sextic-bound-agent45.py
~~~

The earlier matrix certificates remain mathematical dependencies. The new midpoint constraint is purely analytic. The independently reproducible replay prints PASS and the exact exclusion gap. It verifies the complete scalar transfer, not independent review of the prior matrix premises. Consequently the candidate interval is now
\[
 2.3048831565774246329\ldots<C_6\le2.5.
\]
The sharp unrestricted constant, full coefficient-one weighted inequality, and original general-p problem are still open. No original-problem count change.
