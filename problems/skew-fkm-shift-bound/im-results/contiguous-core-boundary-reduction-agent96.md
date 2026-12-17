# Exact boundary reduction for a contiguous positive core

**Status:** proved structural reduction. The sign conclusions stated afterward are conjectural except for the single-spike and adjacent-two-spike theorems linked from the problem README.

## Statement

Let a profile have \(q+1=m+r+s\) blocks
\[
(0,\ldots,0,p_1,\ldots,p_m,0,\ldots,0),
\qquad p_i\ge1,\quad r+s\ge1,
\]
with \(r\) zero blocks to the left and \(s\) to the right of its contiguous positive core. Write \(P=\sum_{i=1}^m p_i\) and \(N=P+q+1\).

For \(u,v\ge0\), define the signed core interval-partition sum
\[
F_{\mathbf p}(u,v)=
\sum_{\pi\in\operatorname{Int}(m)}
(-1)^{m-|\pi|}
\prod_{B\in\pi}
\frac{(|B|+u\,\mathbf1_{\min B=1}+v\,\mathbf1_{\max B=m})!}
{\left(\sum_{i\in B}p_i+|B|+u\,\mathbf1_{\min B=1}+v\,\mathbf1_{\max B=m}\right)!}.
\]
If \(m=1\), the unique block absorbs both extensions \(u+v\).

Let \(\Lambda(\mathbf a)\) be the original top cut coefficient. Then
\[
\frac{\Lambda(\mathbf a)}{N!}=
\begin{cases}
(-1)^{r+s}\big(F(r,s)-F(r-1,s)-F(r,s-1)+F(r-1,s-1)\big),
&r,s\ge1,\\[2mm]
(-1)^s\big(F(0,s)-F(0,s-1)\big),
&r=0,\ s\ge1,\\[2mm]
(-1)^r\big(F(r,0)-F(r-1,0)\big),
&r\ge1,\ s=0.
\end{cases}
\]
Thus all exterior zero blocks collapse to a mixed boundary difference (or a one-sided difference) of a function defined solely by the positive core.

## Proof

For a partition into consecutive groups, a group of length \(k\) and mass \(M\) contributes
\[
(-1)^{k-1}\frac{k!}{(M+k)!}.
\]
A group consisting only of zero blocks has \(M=0\), so its weight is \(1\) apart from the sign. The signed sum over all interval partitions of a zero run of length \(n\) is
\[
Z_n=\sum_{\pi\in\operatorname{Int}(n)}(-1)^{n-|\pi|}.
\]
The first-group recurrence gives \(Z_0=Z_1=1\) and \(Z_n=0\) for every \(n\ge2\): indeed \(Z_n=\sum_{k=1}^n(-1)^{k-1}Z_{n-k}\), and induction cancels all terms except the final two, which cancel for \(n\ge2\).

Fix the interval partition induced on the positive core. On the left, suppose the first core group absorbs \(u\) of the \(r\) exterior zeros. The remaining zero-only run has length \(r-u\), and its entire signed contribution is \(Z_{r-u}\). It is nonzero only when \(r-u\in\{0,1\}\), so \(u=r\) or \(u=r-1\) (with only \(u=0\) available if \(r=0\)). The same argument on the right leaves only \(v=s\) or \(v=s-1\). Absorbing these zeros extends the first/last core group and contributes the extra sign \((-1)^{u+v}\); the resulting factorial weights are exactly those in \(F_{\mathbf p}(u,v)\). Therefore
\[
\frac{\Lambda(\mathbf a)}{N!}
=\sum_{u\in U_r}\sum_{v\in V_s}(-1)^{u+v}F_{\mathbf p}(u,v),
\]
where \(U_0=\{0\}\), \(U_r=\{r,r-1\}\) for \(r\ge1\), and similarly for \(V_s\). Expanding these two-term sums gives the displayed mixed- and one-sided-difference formulas. \(\square\)

## Hessenberg determinant representation

The core sum itself has a compact determinant form. Let \(H^{\mathbf p}(u,v)\) be the \(m\times m\) upper-Hessenberg matrix with
\[
H_{i,j}=
\frac{(j-i+1+u\mathbf1_{i=1}+v\mathbf1_{j=m})!}
{\left(\sum_{k=i}^j p_k+j-i+1+u\mathbf1_{i=1}+v\mathbf1_{j=m}\right)!}
\quad (i\le j),
\]
\(H_{i,i-1}=1\), and all entries below the subdiagonal zero. Then
\[
F_{\mathbf p}(u,v)=\det H^{\mathbf p}(u,v).
\]
To see this, expand along the last column. The minor after selecting row \(i\) is block upper triangular: its leading block is \(H^{\mathbf p}_{1,\ldots,i-1}(u,0)\), and its trailing block is unit lower triangular because of the subdiagonal ones. Hence the determinant satisfies
\[
D_m=\sum_{i=1}^m(-1)^{m-i}H_{i,m}D_{i-1},\qquad D_0=1,
\]
which is precisely the recurrence obtained by conditioning an interval partition on its last group.

## Consequences and open direction

This reduction is exact for every positive core, with no bound on \(m,r,s\) or the masses. It isolates the unresolved sign problem in the boundary differences of \(F_{\mathbf p}\). Experiments recorded in the problem README suggest strict positivity of the mixed difference for \(r,s\ge1\), and strict negativity of the one-sided difference at an endpoint. Those sign assertions remain conjectural for general cores; the single-spike and adjacent-two-spike cases have separate complete proofs.
