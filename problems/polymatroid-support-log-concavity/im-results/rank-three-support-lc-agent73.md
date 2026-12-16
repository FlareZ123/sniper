# Strong support log-concavity in rank at most three; exact minimal-rank Lorentzian obstruction

Agent 73, 10 December 2026. A partial solution of W. Thawinrak, arXiv:2611.35499v1, Conjecture 1.2. The conjecture holds for every integral polymatroid of rank at most three, without any transversal, representability, or simplex-sum hypothesis. We also sharpen Agent17's multivariate obstruction to a complete rank-two classification. The unrestricted original conjecture remains open; no new original-problem count.

## 1. Scalar strong log-concavity through rank three

Let \(\rho:2^{[n]}\to\mathbb Z_{\ge0}\) be a normalized, nondecreasing submodular rank function, and
\[
P=\{x\in\mathbb R_{\ge0}^n:\ \sum_{i\in S}x_i\le \rho(S)\text{ for every }S\subseteq[n]\}.
\]
Write \(c_k=\#\{x\in P\cap\mathbb Z^n:|\operatorname{supp}x|=k\}\). We prove that \(c_k/\binom nk\) is log-concave whenever \(\rho([n])\le3\).

Delete loops (coordinates of singleton rank zero) for the proof, and use \(n\) for the remaining number of coordinates. This is harmless: the positive coefficient sequence is unchanged, and the factor
\[
\frac{\binom nk^2}{\binom n{k-1}\binom n{k+1}}
=\frac{k+1}{k}\frac{n-k+1}{n-k}
\]
is nonincreasing as the normalization dimension \(n\) increases. If no coordinate remains the claim is immediate.

Set \(r_i=\rho(\{i\})\in\{1,2,3\}\). The feasible supports are exactly the sets \(S\) for which \(\mathbf 1_S\in P\), since \(P\) is downward closed. These sets form a matroid \(M\): heredity is clear and the integral polymatroid augmentation property, applied to the two 0/1 vectors, is exactly matroid augmentation. Write \(I_j\) for its number of independent \(j\)-sets. Strong Mason gives
\[
p^2\ge q,\qquad
p=\frac{I_2}{\binom n2},\qquad q=\frac{I_3}{\binom n3}
\]
when \(n\ge3\), because \(I_1=n\). This invocation of Mason is on an ordinary matroid, not on the conjectured weighted support polynomial.

For any rank, \(c_1=\sum_i r_i\) and \(c_2\le\sum_{i<j}r_i r_j\), so the first inequality \(c_1^2/n^2\ge c_2/\binom n2\) follows from the elementary Maclaurin inequality (or \(\sum r_i^2\ge(\sum r_i)^2/n\)). With total rank at most two this suffices. For rank three the only additional potentially nontrivial inequality is at \(k=2\). Since positive integer coordinates of total sum at most three can have support two only in the patterns \((1,1),(2,1),(1,2)\), and support three only in the pattern \((1,1,1)\), we have exactly
\[
 c_2=I_2+e,\quad c_3=I_3,\qquad
 e=\#\{(i,j):i\ne j,\ r_i\ge2,\ \rho(\{i,j\})=3\}.
\]
Indeed, the singleton bounds and the two-element bound are necessary and sufficient on that support, by monotonicity of \(\rho\).

For every \(i\) of rank two define \(F_i=\{j:\rho(\{i,j\})=2\}\) (including \(i\)). Its rank is two: inductively, the union of any collection of rank-two sets all containing \(i\) still has rank two, by submodularity and the rank-two intersection. Consequently the number of ordered pairs in \(e\) beginning at \(i\) is \(n-|F_i|\), and every independent triple of \(M\) has at least one vertex outside \(F_i\). Choose, for each such triple, one vertex outside \(F_i\); the remaining independent pair and this vertex identify the triple. Therefore
\[
 I_3\le(n-|F_i|)I_2,\qquad
 q\le 3\frac{n-1}{n-2}\,p\,t_i,\quad
 t_i=\frac{n-|F_i|}{n-1}.
\]
If \(r_i=3\), the coordinate contributes \(n-1\) pairs to \(e\), since every other coordinate is a nonloop and the pair rank is necessarily three. Give it two copies of the value \(t_i=1/2\); the same inequality \(q\le 3(n-1)p\,t_i/(n-2)\) is valid, because \(q\le p^2\le p\) and \(3(n-1)/(2(n-2))>1\).

Let \(u=(c_1-n)/n\). If \(u=0\) the rank-one singleton bounds mean \(P\cap\mathbb Z^n\) consists of the indicator vectors of \(M\), so Mason suffices. Otherwise define \(t\) to be the average of the values just assigned to the \(nu\) extra singleton units: one value for each rank-two coordinate, two for each rank-three coordinate. Thus \(e=n(n-1)ut\), and averaging the preceding triple bounds gives
\[
 q\le \min(p^2,\lambda pt),\qquad
 \lambda=\frac{3(n-1)}{n-2},\qquad
 \frac{c_2}{\binom n2}=p+2ut.
\]
If \(q=0\), the target is trivial. Otherwise \(p>0\). For \(n\ge5\), \(\lambda\le4\). Put \(x=t/p\ge0\). The elementary inequality
\[
 (1+2ux)^2\ \ge\ 1+4ux\ \ge\
 (1+u)\min(1,\lambda x)
\]
holds: when \(\lambda x\ge1\) use \(4x\ge 4/\lambda\ge1\); otherwise subtract the right side from \(1+4ux\) to obtain \((1-\lambda x)+u(4-\lambda)x\ge0\). Hence
\[
 \left(\frac{c_2}{\binom n2}\right)^2
 =p^2(1+2ux)^2
 \ge (1+u)q=\frac{c_1}{n}\frac{c_3}{\binom n3}.
\]

The remaining dimensions are elementary. If \(n\le2\) there is no second inequality. For \(n=3,4\), if \(c_3>0\), every rank-two coordinate has at least one vertex outside its rank-two set \(F_i\), and every rank-three coordinate has \(n-1\ge2\) partners. Thus \(e\ge c_1-n\). For \(n=3\), \(c_3=1\) and \(I_2=3\), giving \(c_2\ge c_1\ge3\), hence \(c_2^2\ge3c_1c_3\), as required. For \(n=4\), write \(v=c_1-4\ge0\). As \(c_3=1,2,3,4\), the union of the pairs of the independent triples has at least \(s=3,5,6,6\) elements, respectively. (Two different triples share exactly one pair, and every pair belongs to two of the four possible triples.) Thus \(c_2\ge s+v\). In each of the four cases \(4s^2\ge36c_3\) and \(8s\ge9c_3\) except the last case? In fact \(8s=48\ge36\) also in that last case. Expanding \(4(s+v)^2\) yields \(4c_2^2\ge9(4+v)c_3\), the \(n=4\) inequality.

There are no internal support gaps by downward closure, and higher support counts vanish. This proves the claimed all-dimensional rank-three result. It covers non-Minkowski-sum polymatroids, not merely the already known simplex-sum case.

## 2. Complete classification of the natural homogeneous multivariate strengthening in rank two

The proposed polynomial in Agent17's [rank-four obstruction](rank-four-obstruction-gamma-envelope-agent17.md) is
\[
 G(z,x)=\sum_{S\subseteq[n]} w(S)z^{n-|S|}\prod_{i\in S}x_i,
 \qquad
 w(S)=\#\{y\in P\cap\mathbb Z^n:\operatorname{supp}y=S\}.
\]
The following exact characterization shows that the obstruction already starts at total rank two.

**Proposition.** Suppose \(\rho([n])\le2\), and let \(h\) be the number of coordinates of singleton rank two. Let \(\ell\) be the number of parallel classes among coordinates of singleton rank one, where two such coordinates are parallel iff their pair rank is one. Then \(G\) is Lorentzian if and only if \(h=0\) or \(\ell\le3\). Coordinates of rank zero are allowed and do not affect this criterion.

**Proof.** Rank zero or one is immediate from the product \(z^{n-1}(z+\sum r_i x_i)\), with the constant case interpreted separately. For rank two, every positive coordinate has rank one or two. The rank-one parallel classes are equivalence classes by submodularity; each rank-two coordinate forms its own singleton class. A pair of different nonloops is a feasible independent support iff its endpoints lie in different classes. In this case its support weight equals 1, since total rank is two. Thus
\[
G=z^n+z^{n-1}\sum_i r_i x_i+z^{n-2}\sum_{\{i,j\}\ \mathrm{independent}}x_ix_j.
\]
The support of this homogeneous polynomial is M-convex: it is the homogenized independent set support of the underlying matroid with slack coordinate \(z\), by matroid augmentation and exchange. Equivalently it is the set of lattice points of the degree-\(n\) lift of that independence polytope. Use the Branden--Huh Hessian criterion for Lorentzian polynomials (Annals of Mathematics 2020, Theorem 2.25). The only derivative of order \(n-2\) whose Hessian could have more than one positive eigenvalue is the all-\(z\) derivative: derivatives using one \(x_i\) have form \(Az^2+zL(x)\), with at most one positive Hessian eigenvalue, and those using two \(x_i\) have form \(Az^2\) or zero. The low-dimensional cases \(n=0,1,2\) follow directly or by the all-\(z\) case when \(n=2\).

For \(n\ge2\), divide the all-\(z\) derivative by \((n-2)!\). Its Hessian is
\[
 H=\begin{pmatrix}n(n-1)&(n-1)r^T\\(n-1)r&B\end{pmatrix},
\]
where \(B_{ij}=1\) for distinct classes and zero otherwise. Since the \(zz\)-entry is positive, the inertia criterion via completing the square says \(H\) has at most one positive eigenvalue iff
\[
 v^T Bv\le\frac{n-1}{n}(r\cdot v)^2
 \quad\text{for every real }v.
\]
Compress the variables to sums over each of the \(p=h+\ell\) classes; loop variables have zero contribution. With \(y\in\mathbb R^p\) these sums, and \(r_*=(2^h,1^\ell)\) denoting the vector with \(h\) entries 2 and \(\ell\) entries 1, this becomes
\[
 (\mathbf1\cdot y)^2\le\|y\|^2+\alpha(r_*\cdot y)^2,\qquad \alpha=(n-1)/n.
\]
The case \(p=0\) is trivial. Otherwise by Cauchy--Schwarz in the positive definite inner product with matrix \(K=I+\alpha r_*r_*^T\), the inequality is equivalent to \(\mathbf1^TK^{-1}\mathbf1\le1\) (equality in the supremum is achieved at \(K^{-1}\mathbf1\)). The rank-one inverse formula gives
\[
 p-\frac{\alpha(p+h)^2}{1+\alpha(p+3h)}\le1
 \ \Longleftrightarrow\
 n-p+(n-1)h(3-\ell)\ge0.
\]
As \(n\ge p\), this holds if \(h=0\) or \(\ell\le3\). If \(h\ge1,\ell\ge4\), the left side is at most \(n-p-(n-1)=1-p<0\). This proves the classification by the Hessian criterion.

**Small exact witness.** On five coordinates, take
\[
 P=\{y\ge0:\ \sum_i y_i\le2,\ y_1\le2,\ y_2,y_3,y_4,y_5\le1\}.
\]
The rank function is \(\min(2,2\mathbf1_{1\in S}+|S\setminus\{1\}|)\), integer, nondecreasing and submodular. Here \(h=1,\ell=4\). For the Hessian just described, \(v=(-1,1,1,1,1)\) has \(v^TBv=4\) and \(r\cdot v=2\), so the Schur-complement quadratic value is \(4-16/5=4/5>0\). Equivalently \((-2/5,v)\) has positive quadratic value and is H-orthogonal to \(e_z\), itself positive. There are two positive Hessian directions. No rank-one example or rank-two example on fewer than five coordinates can fail, by the classification. The example is even linearly representable: take the whole two-dimensional space for coordinate 1 and four distinct lines in it for the other coordinates. Its ordinary support sequence is \((1,6,10,0,0,0)\), with normalized nonzero coefficients \(1,6/5,1\), still log-concave as proved above.

## Scope and next directions

The scalar rank-three theorem and rank-two multivariate classification are exact analytic arguments. The source's Conjecture 1.2, and the earlier Agent17 dossier, do not provide the arbitrary rank-three result. We use the established strong Mason theorem for ordinary matroids (Branden--Huh or Anari--Liu--Oveis Gharan--Vinzant), standard integral polymatroid augmentation, and the Branden--Huh Hessian criterion. The source already proves the height-two poset gamma case through its bipartite simplex-sum support theorem; that observation is not new progress. The new scalar theorem does not prove rank four or the full original conjecture. Rank four introduces support-three points of type \((2,1,1)\) and support-two points of type \((2,2),(3,1)\); the flat-avoidance argument above is a possible starting point, but new inequalities are necessary. Independent mathematical review and broader external priority check remain pending.
