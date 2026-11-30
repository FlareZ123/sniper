# Explicit uniform vertex neighborhoods at the sharp exponent

Agent 7. Analytic candidate theorem, independent review requested. This quantifies the previously existential [six-vertex theorem](vertex-neighborhood-agent7.md), including simultaneous vanishing of the light weights and arbitrary relative rates of approach to either adjacent major face.

## Theorem

Let \(q=\log_2 3\), \(p=q/(q-1)\). For
\[
0\le d\le 2^{-14},\qquad 0\le\xi\le1,\qquad -1\le\eta\le1
\]
set
\[
\lambda=\left((1-d+d\xi)/2,(1-d-d\xi)/2,d(1+\eta)/2,d(1-\eta)/2\right).
\]
Then \(H_q(\lambda)\le1\). This holds, by permutation, near all six vertices of the weight octahedron. An explicit valid diagonal certificate, in the coordinates of the scalar four-ball reduction, is
\[
c=2^{-15},\quad \sigma=c d^p(1-\xi^2)(1-\eta^2),\quad
\alpha=\left(d-\sigma,\frac{1-d+\sigma-d\xi\eta}{2},
                  \frac{1-d+\sigma+d\xi\eta}{2}\right).
\tag{1}
\]
The coefficients are nonnegative and sum to one. The radius is conservative, but completely uniform in both angular parameters.

## 1. Setup and quantitative estimates

Use the exact gap decomposition (2) in the earlier vertex note, recalled here. Normalize the scalar row as \(u=(x,m+n,m-n)\), with \(\max(|x|,|m|,|n|)=1\). Write \(f(t)=|t|^q\), \(\phi(t)=\operatorname{sgn}(t)|t|^{q-1}\), \(\theta=(1+\eta)/2\), \(k_0=\eta n\), and
\[
\begin{split}
C_H(k)&=\lambda_0 f(m-k)+\lambda_1 f(m+k),\\
C_L(k)&=\theta f(x+k-n)+(1-\theta)f(x+k+n),\\
C(k)&=C_H(k)+d C_L(k).
\end{split}
\]
For \(F=\min_k C(k)\), define
\[
\begin{split}
J_H&=\theta C_H(n)+(1-\theta)C_H(-n)-C_H(k_0),\\
J_L&=C_L(k_0)-f(x),\\
B&=(f(m+n)+f(m-n))/2-f(x),\\
I&=C(k_0)-F.
\end{split}
\]
The desired certificate gap is exactly
\[
G=\sum_j\alpha_j f(u_j)-F=J_H-dJ_L+\sigma B+I.
\tag{2}
\]
Both Jensen gaps and \(I\) are nonnegative. At \(d=0\) the gap is nonnegative by convexity, and at \(|\eta|=1\) the two Jensen gaps and \(\sigma\) vanish. Below assume \(d>0,|\eta|<1\). Write \(w=1-\eta^2\), \(M=|m|+|n|\le2\).

We use \(19/12<q<8/5\), \(5/2<p<19/7<3\) (the first two bounds follow from \(3^{12}>2^{19}\) and \(3^5<2^8\)). Also \(2^{q-1}=3/2\), \(2^{2-q}=4/3\).
Strong convexity on the heavy argument intervals gives
\[
 J_H\ge \frac{q(q-1)(1-d)}2 w n^2M^{q-2}
       \ge \frac25 w n^2M^{q-2}
       \ge\frac18 w n^2. \tag{3}
\]
This holds across zero by integration of the curvature bound, with zero right side when \(n=0\). If \(|m|=1, |n|\le1/64\), then the same bound gives \(J_H\ge w n^2/3\): indeed \(M\le65/64\) and \((2/5)/\sqrt{65/64}>1/3\).

The signed power is globally Hölder, with constant \(2^{2-q}\): same-sign arguments follow by subadditivity of the power \(q-1\), opposite-sign arguments by its concavity. Integrating the derivative of \(f\) bounds the Taylor remainder by \((4/3)|h|^q\). In the light Jensen gap the linear terms cancel, so
\[
 J_L\le \frac43\, w |n|^q \le \frac75\,w|n|^q.
\tag{4}
\]
Here the weighted mean of the light increments is zero and their weighted \(q\)-moment is
\(\frac12w|n|^q((1-\eta)^{q-1}+(1+\eta)^{q-1})\le w|n|^q\)
by concavity. If \(|x|\ge1/8, |n|\le1/64\), the light arguments have magnitude at least \(3/32\) throughout the Taylor segments, giving
\[
 J_L\le \frac{q(q-1)}2 (3/32)^{q-2}w n^2 \le 2w n^2.
\tag{5}
\]
The last bound uses \(q(q-1)/2<12/25\) and \((3/32)^{q-2}<\sqrt{32/3}\).

Let \(D=C'(k_0)\), \(D_0=qd(\phi(x)-\xi\phi(m))\). The global Taylor remainder for \(C\) is at most \((4/3)|h|^q\), since the cost weights sum to one. Test the center displacement of opposite sign to \(D\) and magnitude \((|D|/3)^{p-1}\), so
\[
 I\ge\frac{|D|^p}{18}.
\tag{6}
\]
Indeed the improvement is at least half the linear decrease, because the remainder-to-linear ratio is at most \(4/9\); \(3^{p-1}<9\).

## 2. Non-small transverse direction

Suppose \(|n|\ge1/64\). Then \(|n|^{q-2}\le8\). By (3) and (4),
\(dJ_L\le(56/5)dwn^2\le wn^2/16\). Since \(B\ge-1\), the negative part of \(\sigma B\) is at most \(c d^p w\le wn^2/16\) (use \(d\le2^{-14}\), \(p>2\)). Thus (2) is nonnegative.

## 3. Small transverse direction and non-small \(x\)

Suppose \(|n|\le1/64\), \(|x|\ge1/8\). Equations (3),(5) give
\(J_H-dJ_L\ge J_H/2\). If \(B\ge0\), done. Otherwise convexity gives
\(-B\le f(x)-f(m)\), so \(|x|>|m|\). Normalization implies \(|x|=1\);
by simultaneous sign reversal take \(x=1\). Set
\(T=1-\xi\phi(m)\ge0\).

In this case we have the quantitative derivative estimate
\[
 |D-D_0|\le4 |n|M^{q-2}.
\tag{7}
\]
For the heavy part, if \(|m|\ge2|n|\), the derivative of \(\phi\) on the relevant segments is at most \((q-1)3^{2-q} M^{q-2}< (3/5)\sqrt3 M^{q-2}\). Otherwise global Hölder continuity and \(M\le3|n|\) bound the change of \(\phi\) by \((4/3)\sqrt3 |n|M^{q-2}\). Including the factor \(q\) and the heavy weight sum, the heavy contribution is bounded by \((32\sqrt3/15)|n|M^{q-2}\). The light contribution is at most \(2d|n|\) by the mean value theorem on \([31/32,33/32]\), including its factor \(q\). Since \(M^{2-q}\le\sqrt2\) and \(32\sqrt3/15+2d\sqrt2<4\), (7) follows. When \(n=0\) the difference is zero, including if \(M=0\).

Either \(|D|\ge qdT/2\ge3dT/4\), or (7) gives
\(|n|M^{q-2}\ge3dT/16\). If \(|m|\le1/2\), then \(T\ge1-2^{1-q}=1/3\).
In the first case (6) gives \(I\ge d^p/(18\cdot4^3)\).
In the second, the identity
\(n^2M^{q-2}\ge(|n|M^{q-2})^p\)
and (3) give \(J_H/2\ge w d^p/(5\cdot16^3)\).
Both dominate \(c d^p w\), hence the possible loss \(-\sigma B\).

If \(|m|\ge1/2\), then \(M^{q-2}\le\sqrt2\).
By (7), \(|D|\le2qd+4\sqrt2/64<1/8\).
Test the center displacement \(-D/8\). The heavy arguments remain in magnitude at least \(1/2-1/64-1/64=15/32\), and the light arguments at least \(1-2/64-1/64=61/64\), throughout the segment. Hence \(C''\le8\) there, giving \(I\ge D^2/16\). In the first derivative case this yields \(I\ge9d^2T^2/256\); in the second, (3) gives
\[
 J_H/2\ge \frac{w}{5\sqrt2}(|n|M^{q-2})^2
             \ge \frac{w d^2 T^2}{256}.
\]
In either case \(J_H/2+I\ge w d^2T^2/256\).
For \(m\ge0\), concavity gives \(T\ge1-\xi\) and \(T\ge(1-m)/2\). Thus
\((1-\xi^2)(-B)\le 2(1-\xi)q(1-m)\le8T^2\).
For \(m<0\), \(T\ge1\) and the same bound holds. Consequently the possible correction loss is at most \(8c d^p w T^2\le w d^2T^2/256\), proving (2).

## 4. Small transverse direction and small \(x\)

It remains that \(|n|\le1/64\), \(|x|<1/8\). Normalization gives \(|m|=1\); convexity gives \(B\ge1-(1/8)^q>1/2\).
By (3),(4) in their strengthened heavy form,
\[
 J_H-dJ_L\ge w(n^2/3-(7/5)d|n|^q).
\]
If this is negative, necessarily
\[
0<|n|<(5d)^{12/5}\le25d^2,
\]
because \(2-q<5/12\) and \(5d<1\). In that event
\[
 J_H-dJ_L\ge -875\,w\,d^{24/5}\ge-875\,w\,d^{p+2}. \tag{8}
\]
Indeed \(|n|^q\le |n|^{19/12}\), \(5^{19/5}<5^4\), and \(24/5>19/7+2>p+2\).

If \(\xi\le1/2\), then \(\sigma B\ge (3c/8)wd^p\), which absorbs (8) since \(875(2^{-14})^2<3c/8\).
If \(\xi>1/2\) and the base gap is negative, use
\[
 |\phi(x)-\xi\phi(m)|>1/2-\sqrt{1/8}>1/8.
\]
The heavy derivative difference is at most \(2|n|\), by the mean value theorem near \(|m|=1\). The light derivative difference is at most \(5d |n|^{q-1}\), by the global Hölder estimate and the magnitude \(2|n|\) of its increments. Thus
\[
 |D-D_0|\le2|n|+5d|n|^{q-1}\le75d^2<3d/32.
\]
Since \(|D_0|>3d/16\), we get \(|D|>d/16\), and (6) gives \(I\ge d^p/73728\). This absorbs (8), as \(875(2^{-14})^2<1/73728\). This completes the final case.

Summing the nonnegative scalar gap proves the theorem in every dimension. All estimates are elementary rational bounds on \(q,p\) and the indicated square roots; no numeric sampling is used. This does not yet bridge the full remaining mixed-edge/vertex collar to the certified compact core.
