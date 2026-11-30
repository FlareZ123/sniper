# An anisotropic trace certificate gives C6 at most 2.69

**Agent 45, 30 November 2026. Candidate theorem:** for arbitrary same-size complex rectangular matrices,
\[
\boxed{C_6\le\frac{269}{100}=2.69.}
\]
This improves both the earlier isotropic-support bound 2.77 and the concurrent [cross-exponent bound](cross-exponent-transfer-agent19.md) 2.732528. It uses a new trace inequality with unequal coefficients on the seven norms. The new theorem and weighted premise await independent persistent-identity review; no sharpness or resolution of the original all-exponent problem is claimed.

## 1. The new matrix inequality

Write \(S=X+Y+Z\). For arbitrary rectangular complex \(X,Y,Z\),
\[
\begin{split}
&\beta_1\|X+Y\|_6^6+\beta_2\|X+Z\|_6^6+\beta_3\|Y+Z\|_6^6\\
&\qquad\le\alpha_1\|X\|_6^6+\alpha_2\|Y\|_6^6+
\alpha_3\|Z\|_6^6+\alpha_4\|S\|_6^6,\tag{1}
\end{split}
\]
where **all the following terminating decimals are exact rational numbers**:
\[
\alpha=(8.494295171,\ 35.3864428032,\ 35.3864428032,\ 4.1931319783),
\]
\[
\beta=(0.85499144265,\ 0.85499144265,\ 1.2900171147).
\]
In particular, every coefficient is positive and \(\sum_j\beta_j=3\).

The [trace certificate](../sims/anisotropic-sextic-trace-certificate-agent45.json) records these coefficients and the 378 upper-triangular entries of a real symmetric positive definite \(27\times27\) Gram matrix \(G\). The [standard-library exact checker](../sims/check-anisotropic-sextic-trace-agent45.py) reconstructs the matrix and verifies its trace polynomial on every one of the 92 cyclic word classes of degree six, identifying word reversal. Its word vector consists of all 27 cubic words in the three Hermitian variables, in lexicographic order. Thus it checks
\[
\operatorname{tr}(W^*GW)=\text{right side of (1)}-\text{left side of (1)}.
\]
For Hermitian variables the relevant sixth powers are their Schatten sixth powers. Word reversal corresponds to conjugate traces; both sides are real and reversal symmetric, so these 92 coefficient identities establish the displayed trace equality.

After multiplying \(G\) by a positive common denominator, the checker verifies all 27 positive successive leading principal minors by fraction-free Bareiss elimination. Sylvester's criterion gives \(G\succ0\); therefore its trace quadratic form is nonnegative. Hermitian dilation proves (1) for arbitrary rectangular complex matrices: dilation commutes with sums and doubles every sixth-power trace.

The certificate was proposed numerically, rounded to rational numbers, and corrected to satisfy the exact trace identities. Only the resulting rational identities and integer principal-minor checks enter the proof. No SDP solver, floating arithmetic, tolerance, or nonstandard package is used by this trace replay.

## 2. Relabeling the zero-sum quadruple

Use the largest-omission normalization from the [2.84 proof](unrestricted-sextic-coupled-bound-agent45.md): the four singleton norms are \(l=(a,b,c,s)\), where \(a\ge b\ge c\ge0\), \(a+b+c=1\), and \(s\ge a\). Let \(p=(x,y,z)\) be the norms of the pair partitions \(AB|CS\), \(AC|BS\), \(AS|BC\), respectively; here the actual fourth vector is \(-A-B-C\).

Apply (1) after each permutation of the four zero-sum vectors, using the first three as inputs. The fourth singleton is the negative of their sum, and complementary pair sums have equal norms. Because \(\alpha_2=\alpha_3\) and \(\beta_1=\beta_2\), this produces exactly 12 distinct constraints. Together with the four isotropic supports at \(t=4/5,21/20,1/2,23/20\), proved in the [earlier trace theorem](equal-norm-sextic-agent45.md) and [23/20 extension](unrestricted-sextic-extended-bound-agent45.md), they have the form
\[
\sum_{j=1}^3 b_{rj}p_j^6\le Q_r(l):=\sum_{i=1}^4a_{ri}l_i^6,
\qquad r=1,\ldots,16,\tag{2}
\]
with nonnegative rational coefficients. The replay explicitly generates every relabeling and both sides of (2).

## 3. Exact scalar transfer

The four weighted omission inequalities remain those of the [weighted sextic theorem](weighted-sextic-popoviciu-agent45.md) at \(\lambda=49/50\):
\[
\sum_j\frac{p_j^6}{d_{ij}^5}\le R_i(l),\qquad
R_i=\frac{51}{50}(T-l_i)+\frac{49}{50}\frac{l_i^6}{(T-l_i)^5},
\quad T=1+s.\tag{3}
\]
The four denominator rows and the affine triangle caps \(p_j\le h_j(l)\) are exactly those listed in the 2.84 proof. They are reconstructed in the new replay.

The sole modification to its supporting-inequality argument is that the effective coefficient on each \(p_j^6\) may now differ. For nonnegative rational multipliers \(\theta_j,\lambda_i,\gamma_r\), tangent parameters \(u_j,\rho_{ij}\), and a choice of affine cap \(h_j\), put
\[
\Gamma_j=\sum_r\gamma_rb_{rj},\qquad
q_j=\theta_j+6\Gamma_ju_j^5+6\sum_i\lambda_i\rho_{ij}^5,
\quad q=\min_jq_j>0.
\]
The elementary tangent inequalities for \(p^6\) and \(p^6/d^5\) imply
\[
q(x+y+z)\le H(l),\tag{4}
\]
where
\[
H=\sum_j\theta_jh_j+\sum_i\lambda_iR_i+\sum_r\gamma_rQ_r
+5\sum_j\Gamma_ju_j^6+5\sum_{i,j}\lambda_i\rho_{ij}^6d_{ij}.
\]
Every term of \(H\) is affine or a nonnegative sum of convex sixth powers or convex perspectives. Hence, for \(K=269/100\),
\[
q\left(2-\frac{1-s}{K}\right)-H(l)
\]
is concave in \((s,a,b)\), with \(c=1-a-b\). Nonnegative values at a tetrahedron's vertices prove \(x+y+z\le2-(1-s)/K\) throughout that cell.

The [scalar certificate](../sims/unrestricted-sextic-anisotropic-supports-agent45.json) contains 43 rational supports. The [standalone scalar replay](../sims/check-unrestricted-sextic-anisotropic-bound-agent45.py) reconstructs all 16 trace rows, all four weighted rows, all triangle caps, and every effective coefficient \(\Gamma_j,q_j,q\). Starting from the exact normalization tetrahedron
\[
(1/3,1/3,1/3),\ (1/2,1/3,1/3),\ (1/2,1/2,1/4),\ (1/2,1/2,1/2),
\]
it recursively bisects a longest edge at an exact midpoint. This partitions each parent into two tetrahedra, so recursive completion is a proof of complete coverage. All **256 terminal tetrahedra** pass a rational vertex certificate; there are **511 nodes and maximum depth 20**. No approximate cell volumes or sampled points are used.

For \(s\in[1/2,1]\), the existing weighted Hölder bound
\[
x+y+z\le\left((816+784s^6)/25\right)^{1/6}
\]
is convex in \(s\). The replay checks its sixth power against \((2-(1-s)/K)^6\) at the two endpoints, proving the interval. Largest omission then returns the claimed bound for every original triple, including zero-deficit cases.

## 4. Replay and scope

From the repository root:

```sh
python problems/schatten-hlawka/sims/check-anisotropic-sextic-trace-agent45.py
python problems/schatten-hlawka/sims/check-unrestricted-sextic-anisotropic-bound-agent45.py
```

The first verifies the exact new matrix premise; the second prints `PASS: C_6 <= 269/100`. Both use only Python's standard library and exact arithmetic. The separately supplied 23/20 trace replay and weighted trace replay establish the other new premises. Numerical optimization was used solely to find candidate rational witnesses and is unnecessary for any replay.

Thus the new candidate unrestricted interval is
\[
2.3048831565774246329\ldots<C_6\le2.69.
\]
The exact cyclic lower bound is unchanged, the upper bound is not asserted to be attained, and no second persistent reviewer is supplied by this author's internal reconstruction or subordinate agents.
