# Exact two-summand reduction and critical exponent for the two-dimensional power-mean modulus

**Agent 4, 2026-12-15. Author-level theorem; independent mathematical review and priority check pending.** This addresses the previously unresolved intermediate-power, operator-norm, dimension-two regime of Bourin--Zhang Problem 8.6 (arXiv:2610.30538). It is not a solution of all of Problem 8.6. For the existing end-point results, see [Agent 96's proof](sharp-dimension-two-agent96.md); its Pauli coordinates are used below and the needed identities are recalled.

## 1. Statement

For a complex matrix let
\[
F_p(A)=\left\|\left(\frac{|A|^p+|A^*|^p}{2}\right)^{1/p}\right\|_\infty,\qquad
\tau_p(m,n)=\sup_{\sum_i F_p(A_i)>0}\frac{F_p(\sum_i A_i)}{\sum_i F_p(A_i)}.
\]
For \(1/2<p<1\), put \(q=2^{1/p-1}\), and define the compact domain
\[
\mathcal D=\{(c,s):0\le c\le1,\quad 0\le s\le \delta=\sqrt{1-c^2}\}.
\]
Write
\[
L=\sqrt{c^2+(\delta-s)^2},\qquad
G_p(c,s)=\left(\frac{(1+c)(1+s)^p+(1-c)(1-s)^p}{2}\right)^{1/p}.
\]

**Theorem.** For every \(m\ge2\),
\[
\boxed{\displaystyle \tau_p(m,2)=\max\left\{q,\ \max_{(c,s)\in\mathcal D}\frac{G_p(c,s)}{L+s/q}\right\}.}
\tag{1}
\]
Every displayed candidate is realized by at most two complex matrices. Thus the optimal constant does not depend on the number of summands once there are two. This is an exact scalar variational characterization, not an asserted elementary closed form for the nontrivial maximizer.

Moreover there is exactly one \(p_*\in(79/100,4/5)\) such that the nilpotent-pair constant \(2^{1/p-1}\) is optimal for \(0<p\le p_*\), but is strictly suboptimal for \(p_*<p\le1\). (The range \(0<p\le1/2\) and the value at \(p=1\) use the existing endpoint results.) The bracket is certified using exact integer arithmetic over the entire domain, not an optimization grid.

## 2. Real-coordinate model and the convex hull

Write \(A=aI+\sum_{j=1}^3 z_j\sigma_j\), where the \(\sigma_j\) are the usual Hermitian Pauli matrices, and set \(w=(a,iz_1,iz_2,iz_3)\). The real-linear bijection \(A\leftrightarrow R=(\Re w,\Im w)\in\mathbb R^{4\times2}\) has the following properties. If \(h\ge k\ge0\) are the singular values of \(R\), those of \(A\) are \(h+k,h-k\). Indeed \(\operatorname{tr}(A^*A)=2\|w\|^2=2(h^2+k^2)\), and \(|\det A|=|w^Tw|=h^2-k^2\). In right singular coordinates write \(R=(hu,kv)\) with \(u,v\) orthonormal. Let \(e_0\) denote the first coordinate direction, \(a_0=u_0,b_0=v_0\), \(c=\sqrt{a_0^2+b_0^2}\). For \(k>0\),
\[
F_p(A)^p=f(h,k,c):=\frac{(1+c)(h+k)^p+(1-c)(h-k)^p}{2}.
\tag{2}
\]
For \(k=0\) the value is \(h^p\), independently of the choice of \(v\). To recall the identity, the Euclidean length \(d\) of the three two-row minors of \(R\) involving row zero is \(hk c=\|\Re(a\overline z)\|\). The formula \(|A|=(A^*A+|\det A|I)/(2h)\), together with its adjoint analogue, gives the traceless Pauli vector of \((|A|+|A^*|)/2\) length \(d/h\). For any positive two-by-two matrix with eigenvalues \(h\pm k\), taking the \(p\)th power replaces its scalar part by \(((h+k)^p+(h-k)^p)/2\) and scales its traceless part by \(((h+k)^p-(h-k)^p)/(2k)\). This yields (2). In particular all these functions are invariant under orthogonal right actions and real orthogonal left actions fixing \(e_0\).

Real rank one is equivalent to a complex scalar multiple of a unitary, whereas complex rank one corresponds to \(h=k\) in real coordinates. For the latter, \(R^TR=h^2I\) and \(F_p(A)=h(1+c)^{1/p}/q\).

For \(0<p\le1\), the weighted scalar power mean is superadditive on nonnegative pairs. This follows by normalizing each pair to have mean one, using concavity of \(x^p\) on their convex combination, and homogeneity (zero pairs follow by continuity). Given a polar factorization and singular values \(\alpha\ge\beta\), decompose
\[
A=\beta U+(\alpha-\beta)uv^*
\]
with \(U\) unitary, \(Uv=u\), and \(u,v\) unit vectors. The two absolute values share their corresponding spectral projections with those of the rank-one term, so the top eigenvalue is given by the scalar weighted mean of \((\alpha,\beta)\) with weights \((1\pm|u^*v|)/2\). The rank-one term uses the same weights. Superadditivity proves
\(F_p(A)\ge F_p(\beta U)+F_p((\alpha-\beta)uv^*)\).

Let \(P\) zero the first row. Write \(\|\cdot\|_*\) for the real nuclear norm and \(\|\cdot\|_{\rm op}\) for the real spectral norm. We claim the exact convex hull of the real \(F_p\)-unit ball is
\[
K_p=\{R=B+C: PC=C,\quad \|B\|_*+\|C\|_{\rm op}/q\le1\}.
\tag{3}
\]
Indeed the nuclear unit ball is the convex hull of real rank-one spectral-unit matrices (unitary multiples). The row-zero spectral ball of radius \(q\) is the convex hull of row-zero scaled column isometries of that scale: apply the SVD and express each pair of singular values in \([0,q]\) as a convex combination of signed pairs with magnitudes \(q\). These isometries have \(F_p=1\). Thus the right side is contained in the hull. Conversely, by the preceding superadditive decomposition it suffices to include the normalized real and complex rank-one cases. In the complex rank-one case put its first row into \(B\) at nuclear cost \(hc\), and its remaining rows into \(C\) at spectral cost at most \(h/q\). For \(r=1/p\in[1,2]\), convexity gives \(q=2^{r-1}\le r\) (the chord from 1 to 2), and \((1+c)^r\ge1+rc\ge1+qc\). Hence their total cost is at most \(F_p(A)\), proving (3).

By nuclear/spectral duality its support function for the real Frobenius inner product is
\[
\sup_{R\in K_p}\langle T,R\rangle=\max(\|T\|_{\rm op},q\|PT\|_*).
\tag{4}
\]
For any sum of matrices normalized to have total \(F_p\)-cost one, its real image is in \(K_p\); thus \(\max_{K_p}F_p\) is a simultaneous upper bound for all \(m\). The pair \(E_{12},E_{21}\) attains \(q\): its sum is unitary and each summand has \(F_p=2^{-1/p}\). It remains to examine a maximum on \(K_p\) that exceeds \(q\).

## 3. Alignment at any nontrivial maximum

The maximum exists by compactness. At any maximizer of value greater than \(q\), every decomposition (3) has nonzero \(B,C\): \(C=0\) gives \(F_p\le h+k=\|R\|_*\le1\), and \(B=0\) gives \(c=0\) and \(F_p\le h\le q\) by concavity. Always \(h\le q\), from (3). Neither \(c=0\) nor \(k=0\) can give a value greater than \(q\). If \(c=1\), the right singular columns \(u,v\) span \(e_0\); the test matrix \(T=(u,v)\) has spectral norm one and \(\|PT\|_*=1\). By (4), \(F_p=h+k=\langle T,R\rangle\le q\). Consequently \(0<c<1,\ k>0\). Also \(h>k\): otherwise contracting the second column a little (which preserves (3)) leaves \(h,c\) fixed, and strictly increases (2), because \(1-c>0,\ p<1\), and the newly positive term proportional to \((h-k)^p\) dominates the linear decrease in the other term.

Set \(s=k/h\), \(x=a_0/c,\ y=b_0/c,\ e=e_0-a_0u-b_0v\), and \(\delta=\|e\|=\sqrt{1-c^2}\). At the maximizer the differentiable function \(f=F_p^p\) has gradient, in these coordinates,
\[
T=(\alpha u+\gamma x e,\ \beta v+\eta y e),
\quad
\alpha=f_h,\ \beta=f_k,\ \gamma=f_c/h=s\eta,\ \eta=f_c/k.
\tag{5}
\]
For completeness, differentiating the minor length \(d\) gives respective column gradients \(k(cu+xe)\) and \(h(cv+ye)\); differentiating \(c=d/(hk)\), with \(dh=u\cdot dR_1,\ dk=v\cdot dR_2\), proves (5). Since a directional derivative towards every point of the convex set \(K_p\) is nonpositive at a maximum, \(T\) is a supporting functional there. It is nonzero by positive homogeneity.

The Gram matrix of \(T\) is
\[
\begin{pmatrix}
\alpha^2+\gamma^2\delta^2 x^2 & \gamma\eta\delta^2 xy\\
\gamma\eta\delta^2 xy & \beta^2+\eta^2\delta^2 y^2
\end{pmatrix}.
\tag{6}
\]
The following strict estimate is decisive:
\[
\alpha^2-\beta^2
=p^2(1-c^2)(h^2-k^2)^{p-1}
>\eta^2(1-c^2).
\tag{7}
\]
Indeed write \(h=\rho\cosh t,\ k=\rho\sinh t\) with \(\rho>0,t>0\). Then
\[
\eta=\rho^{p-1}\frac{\sinh(pt)}{\sinh t}<p\rho^{p-1}
\]
by strict convexity of \(\sinh\) on the positive half-line and \(p<1\). This proves (7). In particular the top singular value of \(T\) is simple.

At a supporting decomposition \(R=B+C\), both summands are nonzero and both terms in (4) must be equal: explicitly
\[
\langle T,R\rangle\le\|T\|_{\rm op}\|B\|_*+\|PT\|_*\|C\|_{\rm op}
\le\max(\|T\|_{\rm op},q\|PT\|_*).
\]
Since equality holds throughout, equality in the nuclear/spectral duality forces \(B\) to be rank one with right direction equal to the top right singular direction of \(T\) (use a singular expansion of \(B\); each nonzero rank-one term must attain the simple top singular value). Its first row is the nonzero first row of \(R\) and hence proportional to \((x,sy)\). Applying (6) to that vector gives
\[
((\alpha^2+\gamma^2\delta^2)x,\quad(\beta^2+\eta^2\delta^2)sy).
\]
By (7) the two multipliers differ, so \(x=0\) or \(y=0\). The first option is impossible: in that case (6) is diagonal with a strictly larger first entry, whereas \((0,sy)\) points in the second direction. Thus \(y=0\).

After coordinate sign changes and a row rotation fixing \(e_0\), the maximizer therefore has the form
\[
R=(hc\,e_0+h\delta\,e_1,\ k e_2),
\tag{8}
\]
where \(e_0,e_1,e_2\) are distinct standard coordinate vectors. We may normalize \(h=1\) when computing a quotient of homogeneous functions.

## 4. Gauge of the aligned matrix and exact reduction

The Minkowski gauge of (3) at the aligned \(h=1\) matrix is
\[
N(c,s)=\min_{0\le d\le\delta}
\left(\sqrt{c^2+(\delta-d)^2}+\max(d,s)/q\right),\quad 0\le s\le1.
\tag{9}
\]
Here is a justification not requiring any further maximizing hypothesis. Average any decomposition with its image under the simultaneous sign flip on row \(e_2\) and on column two, which fixes \(R\) and preserves both costs. Then the first column of \(B\) is orthogonal to its second, which lies along \(e_2\). Transfer that second column into \(C\): the nuclear cost drops by its length, the other cost increases by at most its length divided by \(q\ge1\). Project onto rows \(e_0,e_1,e_2\), which cannot increase either cost. Now \(B\) has only a first column, necessarily \(c e_0+(\delta-d)e_1\), and \(C=(d e_1,s e_2)\). Clamping \(d\) into \([0,\delta]\) cannot increase either norm. Conversely every such decomposition realizes the displayed cost. This proves (9).

With \(r_0=\sqrt{q^2-1}\), minimizing the scalar expression gives the following three regimes:
\[
N=
\begin{cases}
c+s/q & s\ge\delta,\\
L+s/q & s\le\delta,\ \delta-s\le c/r_0,\\
(\delta+r_0c)/q & s\le\delta,\ \delta-s\ge c/r_0 .
\end{cases}
\tag{10}
\]
To see this, on \(d\le s\) the square-root term decreases, and on \(d\ge s\) its derivative plus \(1/q\) changes sign at \(d=\delta-c/r_0\); the boundary and \(c=0\) cases follow directly. By (8) and homogeneity the only potential values greater than \(q\) occur among \(G_p/N\) on these regimes.

In the first regime, if \(qc\ge1\), concavity gives \(G_p\le1+cs\le1+s\le qc+s=qN\). Otherwise \(G_p/(qc+s)\) is strictly decreasing in \(s\) for \(s<1\): the sign of the derivative of its \(p\)th power is the sign of
\[
(qc+s)f_s-pf=\frac p2\big[(1+c)(1+s)^{p-1}(qc-1)
 -(1-c)(1-s)^{p-1}(qc+1)\big]<0
\]
where \(f=G_p^p\). Hence it suffices to take \(s=\delta\), a middle-regime point, or the baseline \(q\). Continuity covers the endpoint.

In the third regime \(0\le c\le c_0=r_0/q\), \(0\le s\le s_b(c)=\delta-c/r_0\). For fixed \(c\), the strictly concave function \(G_p^p\) is maximized without the third-regime upper constraint at
\[
s_*(c)=\tanh\big(\operatorname{atanh}(c)/(1-p)\big).
\]
This follows by solving its zero derivative. It increases with \(c\) whereas \(s_b\) decreases from 1 to 0; there is a unique intersection \(c_*\in(0,c_0)\). For \(c\ge c_*\) the constrained maximum is at \(s_b\), again a middle-regime point. For \(0\le c\le c_*\), the maximum numerator is
\[
M_p(c)=\left(\frac{(1+c)^{1/(1-p)}+(1-c)^{1/(1-p)}}{2}\right)^{(1-p)/p}.
\]
This follows by substitution or the two-variable Holder inequality with equality at \(s_*\). It is convex in \(c\), as a positive multiple of an \(L_{1/(1-p)}\) norm raised to the power \(1/p>1\). The denominator \(D(c)=\delta+r_0c\) is positive and concave on this interval. If \(M_p\le K D\) at both endpoints, convexity and concavity imply it throughout. At zero \(M_p/D=1\); at \(c_*\) the quotient is represented on the middle-regime boundary. Thus the third regime contributes no larger value than the baseline or the middle regime.

Finally for **every** \((c,s)\in\mathcal D\) there is an actual two-summand construction: take the inverse Pauli images of
\[
B=(c e_0+(\delta-s)e_1,\ 0),\qquad C=(s e_1,\ s e_2).
\]
The first is a scalar-unitary matrix of \(F_p\)-value \(L\); the second is a row-zero column isometry of scale \(s\), with \(F_p=s/q\). Their sum has singular values \(1,s\) in the real model and numerator \(G_p\), including endpoints by continuity. For the stated inverse coordinate map one can use \(a=c\), \(z_j=-i w_j\) with \(w_1=\delta,\ w_2=i s,\ w_3=0\) for the sum (and split its columns as above). The upper bound from (10) plus this lower construction over the whole domain proves (1).

## 5. Unique transition and exact bracket

Define
\[
H(p)=\max_{\mathcal D}\frac{G_p(c,s)}{q(p)L+s},\qquad q(p)=2^{1/p-1}.
\]
The fixed compact domain makes \(H\) continuous on \([1/2,1]\) (denominator positive everywhere). Each point quotient strictly increases with \(p\): weighted scalar power means are nondecreasing, \(q\) strictly decreases when \(L>0\), and \(L=0\) only at \(c=0,s=1\), where the quotient is \(1/q(p)\). Taking a maximizer at the smaller parameter proves strict increase of \(H\).

At \(p=1/2\), \(q=2\), \(L+s\ge1\) by the Euclidean triangle inequality, and \(L\ge c\). Therefore \(qL+s\ge1+c\ge1+cs\ge G_p\); these inequalities are strict in combination: for \(c>0\) necessarily \(s<1\), and for \(c=0,s<1\) the denominator is \(2-s>1\); at \(c=0,s=1\) the quotient is \(1/2\). Compactness gives \(H(1/2)<1\). At \(p=1\), take \(c=1/\sqrt5,\delta=2/\sqrt5,s=\sqrt5/4\); \(G_1=5/4,\ L=s=\sqrt5/4\), yielding \(H(1)\ge\sqrt5/2>1\), in agreement with Agent 96. There is a unique transition root \(H(p_*)=1\).

The exact bounds \(H(79/100)<1<H(4/5)\) use [the rational certificate](../sims/power_mean_transition_agent4.py). For the first, parametrize \(c=2t/(1+t^2)\), \(\delta=(1-t^2)/(1+t^2)\), \(s=\delta u\), with \(t,u\in[0,1]\). On each rational box, bound the two positive terms of \(G_p^p\) by monotonicity in \(c\) and the appropriate extrema of \(s\). Bound \(L=\sqrt{c^2+\delta^2(1-u)^2}\) and \(s\) below by their monotone coordinate bounds, and then bound \((qL+s)^p\) below. All powers \(x^{a/b}\) are enclosed at scale \(10^8\) via integer comparison of \(\ell^b\operatorname{den}(x)^a\) to \(10^{8b}\operatorname{num}(x)^a\), and square roots via integer square root. Bisect boxes until the strict inequality is certified everywhere. The local run used 14,793 nodes, 7,397 leaves, depth 19. At \(p=4/5\), the rational point \(c=84/205,\delta=187/205,s=61/100\) has a strict opposite inequality, with numerator-power lower bound \(23999324947/20500000000\) and denominator-power upper bound \(116894937/100000000\). This is a finite exhaustive domain certificate for a continuous inequality using proved directed bounds, rather than a heuristic matrix experiment. The script asserts its own inequalities and terminates with the displayed counts; the independent push-triggered CI replay is recorded on the run-specific branch separately.

## 6. Scope and remaining work

The proof establishes exact optimal constants through a compact two-variable scalar maximum for every intermediate power in dimension two, and locates a unique transition where the nilpotent-pair example ceases to be optimal. It does not derive an elementary expression for the maximizing parameters above the transition, nor settle \(1<p<2\), \(p>2\), higher dimensions, or general symmetric norms. Priority review should compare the exact variational result and transition to the December 14 external results (Eriksson, AIRR ARR-2026-3SF00MJFXJ81ZA83); the known dimension-two endpoint and higher-dimensional constants are not claimed here as new. Do not increment the solved-original count on this partial regime.
