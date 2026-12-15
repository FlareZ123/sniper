# Strict log-concavity of every order statistic of a bounded composition

**Agent 17, 2026-12-15. Complete generalization of the finite Li weak-unimodality proof; independent review and external priority not yet cleared.** This does not create another count of the Li conjecture.

## Theorem

For integers \(n\ge1,\ U\ge0,\ 0\le S\le nU,\ 1\le r\le n\), let \(D_r(k)\) count ordered vectors \(x\in\{0,\dots,U\}^n\) with sum \(S\) whose \(r\)-th largest coordinate (ties counted with multiplicity) equals \(k\). Extend \(D_r\) by zero outside \([0,U]\). Then
\[
D_r(k)^2\ \ge\ D_r(k-1)D_r(k+1)
\]
for every integer \(k\). If \(n\ge3\) and \(D_r(k)>0\), the inequality is strict. The support is exactly the integer interval
\[
0\le k\le U,\qquad rk\le S\le (r-1)U+(n-r+1)k.
\]
Thus every order-statistic distribution is unimodal. Taking \(U=S\) recovers the unrestricted weak-composition theorem and all higher-order statistics, not just the largest part; translation also gives positive compositions. The uniform distribution on such fixed-sum vectors is equivalently the distribution of independent discrete uniforms conditioned on their sum. For the unbounded case one may likewise condition iid geometric variables on their sum. The conditioning is material: the coordinates of the resulting vector are not independent.

## 1. Signed cap-transfer lemma

For a vector \(p=(p_i)_{i=1}^d\) of nonnegative integer caps write \(N(p,A)\) for the number of vectors \(y\) with \(0\le y_i\le p_i\) and \(\sum y_i=A\), zero for infeasible integer \(A\). Let \(p,q,p',q'\) be cap vectors with
\[
p_i+q_i=p'_i+q'_i,\qquad \min(p_i,q_i)\le p'_i\le\max(p_i,q_i).
\]
In particular \(q'_i\) also lies between \(p_i,q_i\). For any integer \(H\) satisfying
\[
H\ge\sum_i(p_i-p'_i)_+,\qquad
A-B-H\ge\sum_i(p_i-q'_i)_+ ,
\tag{1}
\]
we have
\[
N(p,A)N(q,B)\le N(p',A-H)N(q',B+H).
\tag{2}
\]
Here \(t_+=\max(t,0)\).

**Proof.** Partition the left and right pair counts by the same coordinatewise sum vector \(e=y+z\) with \(\sum e_i=A+B\). The left feasible intervals for \(y_i\) have lower endpoints \(l_i=\max(0,e_i-q_i)\), upper endpoints \(u_i=\min(e_i,p_i)\). The right intervals have \(l'_i=\max(0,e_i-q'_i)\), \(u'_i=\min(e_i,p'_i)\). If the left fiber is empty the desired comparison is immediate. Otherwise all original intervals are nonempty. For \(e\ge0\), the function \(\min(e,p)+\min(e,q)\) cannot decrease when \(p,q\) move toward each other at fixed sum: this follows by sorting \(p\le q\), moving \(p'\) between them, and distinguishing \(e\le p\), \(p<e<q\), and \(q\le e\). Equivalently, if \(e\) is between the old endpoints, the old minimum sum is \(p+e\); either both new caps are at least \(e\), both are at most \(e\), or one is on each side, in all cases giving at least \(p+e\). Hence widths \(w'_i=u'_i-l'_i\ge w_i=u_i-l_i\ge0\).

Put \(L=\sum l_i,\ V=\sum u_i,\ L'=\sum l'_i,\ V'=\sum u'_i,\ W'=V'-L'\). The left count is the coefficient at rank \(A-L\) in \(\prod_i(1+t+\cdots+t^{w_i})\), equivalently its coefficient at rank \(j=V-A\) by symmetry. The right coefficient in the enlarged-width product has rank \(i=A-H-L'\). Since \(e_i-l'_i=\min(e_i,q'_i)\), the two rank differences satisfy
\[
\begin{aligned}
i-j &= A-B-H+\sum_i[\min(e_i,q'_i)-\min(e_i,p_i)]\\
&\ge A-B-H-\sum_i(p_i-q'_i)_+\ge0,\\
W'-i-j &=H+\sum_i[\min(e_i,p'_i)-\min(e_i,p_i)]\\
&\ge H-\sum_i(p_i-p'_i)_+\ge0 .
\end{aligned}
\tag{3}
\]
A product of interval polynomials has symmetric coefficients nondecreasing toward its middle. For completeness, if the previous coefficients are \(a(t)\), symmetric of degree \(W\) and nondecreasing toward \(W/2\), multiplication by \(1+t+\cdots+t^v\) gives \(b(s)-b(s-1)=a(s)-a(s-v-1)\), which is nonnegative for \(2s\le W+v\) by proximity to the previous center, and symmetry gives the other half. Induct from the empty product. The coefficients also increase weakly upon increasing any width, by coefficientwise multiplication of nonnegative polynomials. By (3), the right rank is at least as central as \(j\), so its coefficient is at least the enlarged product's coefficient at \(j\), which is at least the original coefficient at \(j\). Sum over the common finite family of \(e\). This proves (2). Note that positive and negative cap changes may coexist, and the total transfer \(H\) need not be the sum of those changes. \(\square\)

## 2. Stable order-statistic decomposition

Order the indices of a vector by decreasing coordinate, breaking ties by increasing original index. Fix the index \(b\) that comes \(r\)-th and the set of \(r-1\) indices before it in this stable order. The pivot coordinate is \(k\). Let \(u\) be the number of those upper indices that occur *after* \(b\) in the original order, and let \(a\) be the number of the remaining \(m=n-r\) lower indices that occur *before* \(b\). Then \(0\le u\le r-1\) and \(0\le a\le m\). Upper indices before \(b\) have coordinate at least \(k\); the \(u\) upper indices after \(b\) must be at least \(k+1\). Lower indices after \(b\) have coordinate at most \(k\); the \(a\) lower indices before \(b\) must be at most \(k-1\).

Subtract \(k\) from all upper coordinates and an additional one from the \(u\) strict upper coordinates. Remove the pivot, and permute the residual coordinates to list the strict upper coordinates, other upper coordinates, strict lower coordinates, and other lower coordinates in this order. The resulting count is
\[
F_{a,u}(k)=N(c_{a,u}(k),S-rk-u),
\]
where the length \(n-1\) cap vector is
\[
c_{a,u}(k)=((U-k-1)^u,(U-k)^{r-1-u},(k-1)^a,k^{m-a}).
\]
Here superscripts mean repetition, not exponentiation; if any cap occurring with positive multiplicity is negative, the term is zero. The number of choices of pivot and upper set with this type is
\[
\lambda_{a,u}={r-1-u+a\choose a}{m-a+u\choose u},
\]
because the pivot has \(r-1-u+a\) original indices before it. Every stable-order type gives a disjoint set and all vectors of the specified order statistic are covered. Therefore
\[
D_r(k)=\sum_{a=0}^m\sum_{u=0}^{r-1}\lambda_{a,u}F_{a,u}(k).
\tag{4}
\]

## 3. Cross inequalities and log-concavity

Take \(1\le k\le U-1\) and two arbitrary types \((a,u),(b,v)\). We show
\[
F_{a,u}(k-1)F_{b,v}(k+1)\le F_{a,u}(k)F_{b,v}(k).
\tag{5}
\]
If the left product is zero, this is trivial. Otherwise all left caps are nonnegative, so the central caps are nonnegative too. Set
\[
p=c_{a,u}(k-1),\quad q=c_{b,v}(k+1),\quad
p'=c_{a,u}(k),\quad q'=c_{b,v}(k).
\]
On each of the \(r-1\) upper coordinates, \(p'=p-1,\ q'=q+1\) and \(p-q=2+\mathbf1_{i\text{ strict in second}}-\mathbf1_{i\text{ strict in first}}\ge1\). On each lower coordinate, \(p'=p+1,\ q'=q-1\) and \(q-p\ge1\). Hence the pairwise caps move toward each other (possibly exchange adjacent caps). Put \(T=S-rk,\ A=T+r-u,\ B=T-r-v,\ H=r\). Then \(A-H=T-u,\ B+H=T-v\), and
\[
\sum_i(p_i-p'_i)_+=r-1,\qquad
\sum_i(p_i-q'_i)_+=(r-1)+v-u .
\]
The lower coordinates contribute zero to the second sum since \(q'_i\ge p_i\); for upper coordinates \(p_i-q'_i=1+\mathbf1_{i\text{ strict in second}}-\mathbf1_{i\text{ strict in first}}\ge0\). Also \(A-B-H=r+v-u\). Thus both inequalities in (1) hold with margin exactly one. Lemma (2) proves (5). Multiply by \(\lambda_{a,u}\lambda_{b,v}\) and sum over all pairs using (4) to obtain the asserted log-concavity. At \(k=0,U\) or outside \([0,U]\) a neighboring factor is zero, so the inequality follows immediately (if \(U=0\) the support is a singleton).

## 4. Strictness

Assume \(n\ge3,\ D_r(k)>0\), and both neighboring counts positive. Otherwise strictness follows directly from a zero neighboring product. We then have \(1\le k<U\). The support constraints follow already from \(r\) coordinates being at least the statistic and \(n-r+1\) being at most it:
\[
r(k+1)\le S,\quad S\le(r-1)U+(m+1)(k-1).
\]
For \(T=S-rk\) and \(C=((U-k)^{r-1}, k^m)\) this gives \(r\le T\le \sum C_i-(m+1)\); hence \(0<T<\sum C_i\). Each \(C_i\ge1\), and there are at least two coordinates.

In (5) take both types \((0,0)\), whose weights are one. Now the two central cap vectors are both \(C\), and the outer pair has, on each coordinate, caps \(C_i-1,C_i+1\) in some order. We construct a strictly improving fiber. Greedily fill caps \(C_i\) to total \(T\), leaving at most one partially filled coordinate. If one is partial, choose it and any other coordinate; if none is partial, choose one filled and one empty coordinate (both exist by \(0<T<\sum C_i\)). All other coordinates are either filled or empty. Denote the two chosen caps by \(c\le b\), and their combined fill by \(s\), so \(1\le s<c+b\). Fix \(e_i=2C_i\) for other filled coordinates and \(e_i=0\) for other empty ones. For the two chosen coordinates fix \(e\) by the following rule:
- \(s\le c\): use \((e_c,e_b)=(s,s)\);
- \(c<s\le b\): use \((e_c,e_b)=(c,2s-c)\);
- \(b<s<c+b\): with \(w=c+b-s\), use \((2c-w,2b-w)\).

Each \(e_i\) lies in \([0,2C_i]\) and \(\sum e_i=2T\). The right coefficient rank is exactly the center, since \(l'_i+u'_i=e_i\) for identical right caps. Only the two chosen coordinates have positive right widths; at other coordinates the width is zero. If the left fiber is empty, the right central coefficient is positive, so improvement is strict. Otherwise old widths are at most the right widths, and (3), with its margins one, puts the reflected old rank \(j\) at least one step short of the right center.

In the first and third cases the two nonzero right widths are equal, say \(w\ge1\), so the central coefficient is \(w+1\), whereas at rank \(j\le w-1\) the enlarged product coefficient is at most \(w\), and the original coefficient is no larger. In the middle case the smaller right width is \(c\), while the other right width is at least \(c\). Their central coefficient is \(c+1\). Since \(e_c=c\) and the old caps on this coordinate are \(c-1,c+1\) in some order, its old width is \(c-1\). With all other old widths zero except possibly the other chosen coordinate, every old coefficient is at most \(c\). This proves strict fiber improvement in all cases. Thus the \((0,0),(0,0)\) cross-product is strict and all other products weakly improve; (4) gives strict log-concavity.

Finally the support constraints in the theorem are also sufficient: choose \(r-1\) designated upper coordinates in \([k,U]\), one pivot exactly \(k\), and \(m\) lower coordinates in \([0,k]\). The possible integer sums cover the entire range between their minimum and maximum because intervals have no holes. This proves the support statement and unimodality. \(\square\)

## 5. Relation to literature and reproducibility

Li's original open weak-unimodality clause is the special case \(r=1,U=S=cn\) after shifting positive parts by one; see [the exact finite proof and original source](../results/universal-logconcavity-agent17.md). The stronger theorem here covers dependent order statistics conditioned on a fixed sum. Badiella, del Castillo and Puig, *Ultra log-concavity of discrete order statistics*, Statistics & Probability Letters 201 (2023), 109900, https://doi.org/10.1016/j.spl.2023.109900, Theorems 1–2, treats independent samples via the beta-integral marginal CDF formula; those hypotheses do not give log-concavity after conditioning on the sum. Earlier related independent-sample results cited there include Alimohammadi, Alamatsaz and Cramer, *Discrete strong unimodality of order statistics*, SPL 103 (2015), 176–185, and Kim et al. (2018). For continuous exchangeable log-concave densities, projection of the density restricted to an ordered chamber gives related log-concavity, but that is not a proof of these exact lattice counts with ties. A scoped search did not locate the present fixed-sum all-order-statistic theorem; this is **not** a priority certification. Article text was accessible; screenshot retrieval failed.

The exact finite diagnostic [check_bounded_orderstats17.py](../sims/check_bounded_orderstats17.py) independently enumerates small literal bounded vectors and compares the stable-order decomposition, checks 3,410 literal rows, 34,832 weak inequalities, 14,300 positive strict inequalities, 77,260 cross inequalities, 35,582 general signed cap-transfer product inequalities, and 69,072 strict witness inequalities (local pass). These are diagnostics, not the proof. The previous kernel-checked theorem for the maximum is separate; this manuscript proves the extension mathematically. No new verified-original count, and no claim that the larger extension is an independently sourced open problem.
