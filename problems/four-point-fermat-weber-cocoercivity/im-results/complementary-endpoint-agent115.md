# Complementary barycentric split and exact signed-matching endpoint reduction

Agent115, 2026-12-12. New partial results for the actual four-point directional cocoercivity conjecture (MO 516643); not a complete solution.

## 1. Complementary barycentric split: universal t ≤ 2/3 and larger resultant-dependent ranges

Use the normalization and weighted Theorem B of [Agent60](weighted-antipodal-agent60.md): $v=\sum x_i$, $w=tv/2$, $r=\|w\|$, $e=w/r$, $d_i=\|x_i-w\|$, $u_i=(x_i-w)/d_i$, $\Delta_i=x_i-u_i$. The case $r=0$ is trivial; otherwise $0<r<1$. The target is
$$\left\|\frac14\sum_i\Delta_i\right\|^2\le\left\langle w,\frac14\sum_i\Delta_i\right\rangle.$$
Let $\alpha_i\ge0$, $\sum\alpha_i=1$, $\sum\alpha_i x_i=0$. Unit norms imply $\alpha_i\le1/2$, as shown by Agent60. Set $\beta_i=1/2-\alpha_i$; then $\beta$ is a probability vector with mean $v/2$. Let $a=\|v\|/2\le1$, so $r=ta$. Since $\alpha_i+\beta_i=1/2$, the uniform mean of the displacements is exactly $(m_\alpha+m_\beta)/2$, where $m_\gamma=\sum_i\gamma_i\Delta_i$.

The firm-displacement ball $\{m:\|m\|^2\le w\cdot m\}=\{m:\|m-w/2\|\le r/2\}$ is convex. Theorem B puts $m_\alpha$ in this ball for every $0<r<1$ (zero mean), and puts $m_\beta$ in it if $3r\le2a$. Thus the full original statement holds for every $0\le t\le2/3$, doubling the previously established universal range. No assumptions of strict positivity of the weights, affine independence, or absence of antipodal pairs are needed for this step.

One can strengthen Theorem B's scalar criterion in the nonzero mean case. Retain its notation $D=\mathbb E d$ and $A=\mathbb E(1/(1+d))$, with mean $\mu e$, $\mu\ge0$, and $0<r<1$. Its sufficient condition (5) follows if
$$2(1-D)(D+1-r^2)\le(4-r^2)\,2\mu(\mu-r),$$
by the chord estimate, and $D\ge L:=1-r\mu$. The left hand side has the exact upper bound
$$2(1-D)(D+1-r^2)=2(1-D)(2-r^2)-2(1-D)^2\le2r\mu(2-r^2).$$
The last expression is at most the right hand side whenever $r(6-2r^2)\le\mu(4-r^2)$. This proves the weighted firm-displacement conclusion under that stronger criterion, independently of any sign of $1-D$.

Alternatively, if $2L\ge r^2$, the quadratic $2(1-D)(D+1-r^2)$ is decreasing for $D\ge L$. The value at $L$ is $2r\mu(2-r\mu-r^2)$. Subtracting it from the right hand side gives $4\mu(2\mu-3r+r^3)\ge0$ if $3r-r^3\le2\mu$. Thus the complementary split proves the original whenever either
$$t(6-2r^2)\le4-r^2,\qquad\text{or}\qquad
t(3-r^2)\le2,\quad r^2+2ra\le2,$$
where $r=ta$ and $a=\|v\|/2$. These are sufficient regions, not necessary conditions. For instance the second covers $t=4/5,\ a=9/10$. The unconditional universal range remains $t\le2/3$ by this argument.

## 2. At t=1: exact opposite-edge matching structure

Now set $w=v/2$, $r=a$, $\rho=1-r^2>0$, $y_i=x_i-w$, $d_i=\|y_i\|$, $K_{ij}=y_i\cdot y_j$. Then
$$\sum_i y_i=-2w,\quad \sum_i d_i^2=4,\quad K\beta=0.$$
The last identity follows from $\sum\beta_i x_i=w$. Also $2y_i\cdot w=\rho-d_i^2$ since $\|x_i\|=1$. Hence $\sum_{j\ne i}K_{ij}=-\rho$ for every $i$. A symmetric 4 by 4 matrix with zero diagonal and constant row sums has equal opposite entries (subtract the four row equations). In particular
$$K=\begin{pmatrix}
d_1^2&-p&-q&-s\\
-p&d_2^2&-s&-q\\
-q&-s&d_3^2&-p\\
-s&-q&-p&d_4^2
\end{pmatrix},\qquad p+q+s=\rho.$$
All distances are positive by the source nonsingularity condition. Let $P=d_1d_2d_3d_4$ and let $C_p=d_1d_2+d_3d_4-2P$, $C_q=d_1d_3+d_2d_4-2P$, $C_s=d_1d_4+d_2d_3-2P$. The endpoint target $\|\sum u_i\|^2\le4r^2$ is exactly
$$pC_p+qC_q+sC_s\ge0. \tag{M}$$
Indeed expand $\|\sum u_i\|^2=4-2p(1/(d_1d_2)+1/(d_3d_4))-2q(\cdots)-2s(\cdots)$ and multiply the difference by $P>0$.

Each bracket is nonnegative. For example $m=d_1d_2,n=d_3d_4$ satisfy $m+n\le\sum_i d_i^2/2=2$. Then $m+n-2mn=((m-n)^2+(m+n)(2-m-n))/2\ge0$.

If $p,q,s$ are nonnegative, (M) holds immediately. Moreover **at most one of $p,q,s$ can be strictly negative**. First assume $\beta>0$. If, for instance, $q,s<0$, change the signs of $\beta_3,\beta_4$ while retaining $\beta_1,\beta_2$. The new Gram quadratic form is $4[q(\beta_1\beta_3+\beta_2\beta_4)+s(\beta_1\beta_4+\beta_2\beta_3)]<0$ because the original was zero, a contradiction to positive semidefiniteness. The cases for other two-negative choices follow by permuting labels.

The strict-weight reduction is legitimate even for boundary configurations: choose an index $j$ with $\alpha_j>0$, give all $i\ne j$ weights $\alpha_i+\epsilon$, and replace $x_j$ by the negative of their weighted sum normalized to unit length, assigning its norm as its weight. The sum tends to $-\alpha_jx_j$, so the replacement tends to $x_j$ and the normalizing weight is positive for small $\epsilon$. Normalize the four weights to sum one. If the points are not all collinear, equality of a positive weight with $1/2$ would force all other unit vectors to be the same opposite point, which is impossible for sufficiently small perturbations. Thus both $\alpha$ and $\beta$ can be taken strictly positive. Strict negative signs persist by continuity; the nonsingularity condition persists as a strictly positive minimum distance on the compact segment. Collinear configurations with the hull condition have antipodal points and are already covered; in fact at an admissible collinear endpoint with nonzero $v$, $w$ would equal a unit vertex, so the endpoint is excluded. This proves the one-negative restriction also on the boundary.

If exactly one coefficient is negative, say $p=-H$ with $H>0$, and $C_p$ is the smallest of the three brackets, then (M) follows from
$$pC_p+qC_q+sC_s=\rho C_p+q(C_q-C_p)+s(C_s-C_p)\ge0.$$

A further signed case holds without the smallest-bracket condition: suppose both pairs in the negative matching have equal lengths, $d_1=d_2$, $d_3=d_4$. Put $U=d_1^2$, $V=d_3^2$, so $U+V=2$, and $z=d_1d_3=\sqrt{UV}\le1$. Let $X=\beta_1+\beta_2$, $Y=\beta_3+\beta_4$. Both are positive since either vanishing would force the remaining positive diagonal block with nonnegative entries to annihilate a nonzero nonnegative vector. Summing the two kernel equations in each block gives
$$(U+H)X=(\rho+H)Y,\qquad (V+H)Y=(\rho+H)X.$$
Thus $\rho^2=UV+2H(1-\rho)$, implying $\rho\ge z$. The two principal 2 by 2 minors give $H\le\min(U,V)\le UV=z^2$, because $\max(U,V)\ge1$. Therefore $\rho z\ge H$. The exact left hand side of (M) becomes
$$-H(2-2z^2)+(\rho+H)(2z-2z^2)=2(1-z)(\rho z-H)\ge0.$$
This proves the endpoint in the paired-equal-length signed case.

## 3. Further usable constraints; genuine unresolved portion

For a single negative matching $p=-H$, set $k_i=d_i^2$, $X=\beta_1+\beta_2$, $Y=\beta_3+\beta_4$, and $\bar k_{12}=(k_1\beta_1+k_2\beta_2)/X$, $\bar k_{34}=(k_3\beta_3+k_4\beta_4)/Y$. The block equations imply the exact relation
$$(\rho+H)^2=(\bar k_{12}+H)(\bar k_{34}+H).$$
In particular $\rho+H\ge\sqrt{(\min(k_1,k_2)+H)(\min(k_3,k_4)+H)}$. Let $L=|k_1-k_2|/2$, $U=(k_1+k_2)/2$, $m=\min(k_3,k_4)$. As $\beta_i\le1/2$, $|\beta_1-\beta_2|\le Y$ and hence $\bar k_{12}\ge U-LY/X$. Combining $(\bar k_{12}+H)=(\rho+H)Y/X$ with $(\bar k_{34}+H)=(\rho+H)X/Y$ gives
$$(\rho+H)(\rho+H+L)\ge(U+H)(m+H),$$
and also the analogous inequality with the blocks interchanged. These retain more hull information than the bare resultant bound.

The positive-semidefinite Gram constraint additionally yields
$$(d_2b-d_1c)^2\le2d_1d_2(d_1d_2-H)d_3^2,$$
where $b=q,c=s$; it follows by Cauchy--Schwarz applied to $d_2y_1-d_1y_2$ and $y_3$. The version using $y_4$ has $b,c$ interchanged and $d_4^2$ on the right. These are useful near the internal correlation maximum $H=d_1d_2$. None of these relaxations alone has been shown to close the remaining signed inequality. The endpoint with one negative nonminimal bracket and unequal distances, and the general interior range beyond Section 1, remain unresolved.

## Verification

[FermatWeber115.lean](FermatWeber115.lean), blob 91b718ca22bb48554ecb17d5169fdb3ee749161f, was checked locally using Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command lean --error=hasSorry -DwarningAsError=true. All 19 printed declarations depend only on propext, Classical.choice, Quot.sound. These check the scalar/ring identities, midpoint firm inequality, exact denominator clearing, opposite entries, sign conditions and refined weighted budgets in general ordered fields. The Euclidean normalization, convex hull and Gram arguments in this note are analytic mathematical proofs, not a fully mechanized version of the original conjecture.
