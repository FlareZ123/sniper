# Full neighborhoods of the nonvertex major/zero-facet intersections

Agent 7. Analytic candidate theorem for weighted four-ball covering, requiring independent review. This handles the mixed boundary limit not covered by the separate major-facet and positive zero-facet neighborhood theorems.

## Statement

Fix \(q>1\) and a probability vector \(\lambda^*=(1/2,l_1^*,l_2^*,0)\), with \(l_1^*,l_2^*>0\) and \(l_1^*+l_2^*=1/2\). There is a relative neighborhood of \(\lambda^*\) in the probability simplex in which every \(\lambda\) with \(\max_i\lambda_i\le1/2\) satisfies \(H_q(\lambda)\le1\), where \(H_q\) is the dimension-free weighted four-ball constant of [scalar reduction](pair-symmetric-four-ball-agent7.md). This is a full neighborhood, with no restriction on the ratio between the zero-weight defect and the major-weight defect. The neighborhood can be chosen uniformly over compact nonvertex subsegments of these intersections and compact intervals of \(q>1\).

Write \(\lambda=(A,l_1,l_2,\epsilon)\), \(d=1/2-A\ge0\), \(L=l_1+l_2\), \(w_1=l_2/L,\ w_2=l_1/L\). Choose a fixed \(k>0\) satisfying
\[
w_1^*w_2^*(k/4-1)>(w_2^*-w_1^*)^2/4,
\]
for example \(k=4+2/(w_1^*w_2^*)\). Then the explicit diagonal certificate in a sufficiently small neighborhood is
\[
\alpha_1=l_2+\epsilon-\epsilon k d w_1,\qquad
\alpha_2=l_1+\epsilon-\epsilon k d w_2,\qquad
\alpha_3=A-\epsilon+\epsilon k d .
\tag{1}
\]
The three coefficients are nonnegative in that neighborhood and sum to one. The result holds for all coordinate triples (including arbitrary signs), hence arbitrary dimension.

## 1. Scalar center and the limiting equality set

As in the [major-facet formula](major-weight-and-three-equal-agent7.md), let \(f(u)=|u|^q\), \(\phi(u)=\operatorname{sgn}(u)|u|^{q-1}\), \(r_i=\sum_{j\ne i}u_j\). Write
\[
C_\lambda(t,u)=A f(t)+l_1 f(t-r_1)+l_2 f(t-r_2)+\epsilon f(t-r_3),\quad F_\lambda(u)=\min_t C_\lambda(t,u).
\]
Choose the trial center \(t=u_3\). Direct subtraction using (1) gives
\[
\sum_i\alpha_i f(u_i)-C_\lambda(u_3,u)=\epsilon(S+k d B),
\tag{2}
\]
where
\[
S=f(u_1)+f(u_2)-f(u_3)-f(u_1+u_2-u_3),\qquad
B=f(u_3)-w_1 f(u_1)-w_2 f(u_2).
\]
At \(\epsilon=0\) this already gives the exact zero-facet certificate, irrespective of \(d\). At the limiting profile \(\lambda^*\), the minimizing center is unique by strict convexity, so equality in the desired certificate occurs precisely when \(t=u_3\) minimizes the cost, i.e.
\[
\tfrac12\phi(u_3)=l_1^*\phi(u_2)+l_2^*\phi(u_1).
\tag{3}
\]
Since \(\phi\) is strictly increasing, either all \(u_i\) are equal or \(u_3\) lies strictly between \(u_1,u_2\). In the latter case \(S>0\): the two numbers \(u_3,u_1+u_2-u_3\) lie strictly between the two extremes and have the same sum, so strict convexity yields the assertion.

Suppose (1) failed arbitrarily close to \(\lambda^*\). By homogeneity normalize violating rows to the Euclidean unit sphere, pass to a limit, and use continuity of the minimized objective (minimizers lie between the smallest and largest of \(0,r_1,r_2,r_3\)). The limiting row must satisfy (3), because the limiting certificate is nonnegative. If it is not a common ray, then \(S>0\) at the limit, \(B\) stays bounded, and \(d\to0\); (2) proves the certificate for all sufficiently late rows since \(\epsilon\ge0\). Thus every possible violating sequence approaches the nonzero common ray. This reduces the problem to a uniform local estimate where all powers are smooth.

## 2. Two-scale local contradiction at the common ray

By simultaneous sign reversal and rescaling, arrange that the weighted mean \(w_1 u_1+w_2 u_2=1\), and write
\[
u_1=1+w_2 z,\qquad u_2=1-w_1 z,\qquad u_3=1+h.
\]
Then \(z,h\to0\). The derivative at the trial center is
\[
D=\partial_t C_\lambda(u_3,u)
=q[A\phi(u_3)-l_1\phi(u_2)-l_2\phi(u_1)-\epsilon\phi(u_1+u_2-u_3)].
\]
All arguments in this formula are near \(1\), and all residual arguments in \(C_\lambda\) near the trial center are near \(1\) or \(-1\). The second derivative in the center variable is bounded above by a finite positive \(K\), uniformly for these rows and weights. Also \(D\to0\). Testing \(t=u_3-D/K\), which remains in the same fixed smooth neighborhood for late rows, gives
\[
C_\lambda(u_3,u)-F_\lambda(u)\ge D^2/(2K).
\tag{4}
\]
By Taylor expansion about 1, uniformly in the converging weights,
\[
\begin{aligned}
S&=q(q-1)[w_1 w_2 z^2+(w_2-w_1)zh-h^2]+O((|z|+|h|)^3),\\
B&=q h+O(z^2+h^2),\\
D/q&=-2d+(q-1)(A+\epsilon)h-(q-1)\epsilon(w_2-w_1)z+O(z^2+h^2).
\end{aligned}
\tag{5}
\]
For the last identity use \(l_1+l_2+\epsilon=1-A\), and \(l_1\phi(u_2)+l_2\phi(u_1)=L+O(z^2)\); its linear term cancels by the weighted mean normalization. The linear terms of \(S\) also cancel identically.

If the proposed certificate were violated, \(\epsilon>0\) and by (2),(4),
\[
\epsilon(S+k d B)+D^2/(2K)<0.
\tag{6}
\]
Set \(\rho=\max(d,|h|,|z|)\to0\). If \(\rho=0\), the displayed violation is impossible. Otherwise \(S+k d B=O(\rho^2)\), so (6) forces \(D/\rho\to0\) because \(\epsilon\to0\). Pass to a subsequence so that \((d,h,z)/\rho\to(d',h',z')\) with maximum absolute coordinate one. The last line of (5), \(A\to1/2\), and \(\epsilon\to0\) imply
\[
h'=\frac{4d'}{q-1}.
\tag{7}
\]
The other lines of (5) now yield
\[
\lim\frac{S+k d B}{q(q-1)\rho^2}
=w_1^*w_2^* z'^2+(w_2^*-w_1^*)z'h'+(k/4-1)h'^2.
\tag{8}
\]
By our choice of \(k\) this quadratic form is positive definite in \((z',h')\); they cannot both vanish by (7) and the normalization of the scaled triple. Thus the limit in (8) is strictly positive, contradicting (6). This proves the certificate near every nonvertex intersection point.

The same contradiction argument works when \(\lambda^*\) varies in a compact nonvertex subsegment, using a single sufficiently large \(k\) since \(w_1^*w_2^*\) is bounded away from zero, and \(q\) varies in a compact subset of \((1,\infty)\), passing to its limit in (5)--(8). The strict convexity, uniform second derivative bounds on the indicated neighborhoods, and limiting positive definiteness are all retained.

## 3. Consequences and remaining obstruction

Sum the scalar diagonal certificate over the coordinates of the three unit-ball vectors. This proves \(H_q(\lambda)\le1\). Together with the [major-facet local formula](major-facet-interior-neighborhood-agent7.md), [uniform positive zero-facet gradient closure](uniform-exponent-gradient-agent7.md) and its inward compact-measure transfer, this eliminates every nonvertex boundary point of the four-weight octahedron (max weight at most 1/2) as an accumulation point of violations at the proposed sharp \(q_0=\log_2 3\). The only boundary points not covered are the six vertices, permutations of \((1/2,1/2,0,0)\), where the intersection equality set is larger and the positive-definiteness constant in (8) degenerates. The generic four-weight interior remains unresolved. This is not a proof of the full sharp exponent classification.

The new term \(\epsilon k d B\) is essential in the argument. Merely using the limiting median coefficients would leave a negative order-\(\epsilon d^2\) possibility near the common ray when the optimal trial-center derivative vanishes. The correction has zero coefficient sum and makes the limiting two-variable quadratic form positive definite, without requiring either defect to be small relative to the other.
