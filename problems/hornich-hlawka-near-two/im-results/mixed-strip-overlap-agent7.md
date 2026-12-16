# Complete mixed-major/zero strip at the sharp exponent

Agent 7, 2026-12-01. Candidate rigorous computer-assisted theorem.
All seven runs (four common-ray blocks and three direction charts)
passed. Independent review pending. This closes the last weight
region of the sharp four-ball endpoint.

## Theorem

Let \(q=\log_2 3,\ p=q/(q-1),\ r=p-1,\ s=p-2\). For any
probability profile with least weight \(\epsilon\le1/80\) and
largest weight \(A\in[(1-\epsilon)/2,1/2]\), the weighted
four-ball constant satisfies \(H_q(\lambda)\le1\).

If \(\epsilon=0\) the known three-supported theorem applies.
Write \(h=1-2A=\theta\epsilon\) with \(0\le\theta\le1\).
Let \(\lambda_1\) be the smaller of the two remaining weights,
\(a=\lambda_1/(1-\epsilon),\ b=1/2-a\).
Then \(a\le1/4\) because
\(\lambda_1+\lambda_2=(1+h)/2-\epsilon\le(1-\epsilon)/2\).
If \(a\le1/20\), the two least weights sum to
\(\epsilon+(1-\epsilon)a\le1/80+(79/80)/20=99/1600<1/16\);
the [doubled vertex theorem](doubled-vertex-collar-agent7.md)
applies. Hence it suffices to prove the result on the enlarged
closed parameter rectangle
\[
 1/20\le a\le1/4,\quad 0\le\theta\le1,\quad
 0\le\epsilon\le E=1/80,
\]
with
\[
 \lambda=(\epsilon,(1-\epsilon)a,
                 (1-\epsilon)b-(\epsilon-h)/2,(1-h)/2).
\tag{1}
\]
The three nonomitted weights are positive throughout this rectangle.

## 1. Explicit diagonal formula and scaled derivative

Set \(t=a/(1-a), w=(a,b,1/2)\),
\[
 \gamma=(1,1,-1),\quad
 \delta=(-2t^r,\ t^r-t^s,\ t^r+t^s),\quad g=\gamma+\theta\delta,
 \qquad \alpha_i=\lambda_i+\epsilon g_i\quad(i=1,2,3).
\]
Here \(\sum g_i=1,\sum\alpha_i=1\); the checker verifies all positive
denominators. This interpolates the major-facet diagonal at theta=0
and the signed zero-facet gradient diagonal at theta=1.

Use the scalar duality from the
[zero overlap theorem](zero-facet-overlap-agent7.md).
Every zero-sum row \(f=(f_0,f_1,f_2,f_3)\) at epsilon>0 has the
unique representation
\[
 f_0=\epsilon u,\ f_1=\lambda_1u+a v_1,\
 f_2=\lambda_2u+b v_2,\ f_3=-B u-a v_1-b v_2,\quad B=(1+h)/2.
\]
Let
\[
 H=\epsilon|u|^p+\sum_i |f_i|^p/\lambda_i^r
               -\sum_i |f_i+\epsilon u|^p/\alpha_i^r.
\tag{2}
\]
Proving H>=0 for all scalar rows proves the primal diagonal
certificate and hence the dimension-free four-ball bound.

For fixed a,theta,u,v, the numerators and weights in (2) are affine
in epsilon, and H(0)=0. Put
\[
 z=(u+v_1,u+v_2,-u-2av_1-2bv_2),\qquad
 l=(-a,-b-(1-\theta)/2,-\theta/2).
\]
Then \(\sum_i w_i z_i=0,\ \lambda_i=w_i+\epsilon l_i\),
\(f_i=w_i z_i+\epsilon l_i u\).
Differentiating gives
\[
 H_1=H_\epsilon(0)=|u|^p-pu\sum_i\phi_p(z_i)
                           +r\sum_i g_i|z_i|^p. \tag{3}
\]
At theta=1, g is exactly the signed gradient coefficient at k=1
for weights (a,b,1/2), and t>=1/19>1/64. The scalar inequality (Q)
from the [uniform gradient theorem](uniform-exponent-gradient-agent7.md)
and Fenchel's inequality give H1>=0. At theta=0, (1) lies on
the major facet A=1/2 and the diagonal is its exact one:
\(\alpha=(\epsilon+\lambda_1,\epsilon+\lambda_2,1/2-\epsilon)\).
Thus (2) is nonnegative for all epsilon there, implying H1>=0.
Because (3) is affine in theta, it is nonnegative throughout.

For a perspective term \(F(x)=|n_0+x n'|^p/(w+x l')^r\),
\[
 F''(x)/(pr)=
 \frac{w^2(n'-l'z)^2}{(w+xl')^3}
 \left|z+\frac{x(n'-l'z)}{w+xl'}\right|^s,\quad n_0=wz.
\]
For each i, take (n',l')=(l_i u,l_i) in the input and
((l_i+1)u,l_i+g_i) in the output, and subtract. This is the formula
enclosed by second() in the checker. The ratios are fractional
linear in x, so their interval ranges are contained in the hulls
of endpoint enclosures when denominators are positive.

For any box in (a,theta,u,v), use the same integrated Taylor
criterion as the zero overlap:
\[
 H(\epsilon)/\epsilon\ge L+\frac EN
 \sum_{j=0}^{N-1}\left(1-\frac{2j+1}{2N}\right)\min(0,M_j),
\tag{4}
\]
where L>=0 is a lower enclosure of H1 and M_j lower-encloses
H'' on [jE/N,(j+1)E/N]. This proves every epsilon in [0,E]
simultaneously. The verifier takes L as the maximum of zero,
the direct enclosure and the mean-value enclosure using automatic
differentiation of (3), and tries N=1,4,16,64.

The exceptional direction u=1,v1=v2=0 is an equality ray at
theta=0. A separate local quadratic certificate avoids attempting
to prove strict positivity by subdivision arbitrarily close to it.

## 2. Uniform common-ray certificate

Normalize u=1 and assume \(|v_1|,|v_2|\le1/32\).
In this section regard epsilon,h as independent with 0<=h<=epsilon.
Let \(s_i^0=w_i+\epsilon d_i\) with
\(d=(1-a,a,-1)\), \(s_i=s_i^0+h e_i,\ e=(0,1/2,1/2)\), and
\(\kappa=(\delta_1,\delta_2,\delta_3-1)\).
At v=0, \(s_i=|f_i+\epsilon|\) and
\(\alpha_i=s_i+h\kappa_i\). Put \(X_i=s_i/\alpha_i,\ Y=B/A\).
The ray value \(T(h)=H(\epsilon,h;0)\) satisfies
\(T(0)=T'(0)=0\), by direct substitution (\(\sum\kappa_i=-1\)).
The perspective derivative gives
\[
 T''/(pr)=Y^s/(4A^3)-
             \sum_i (s_i^0\kappa_i)^2 X_i^s/\alpha_i^3.
\tag{5}
\]
Thus a uniform lower bound \(R_0>0\) on (5) gives
\(T(h)\ge prR_0 h^2/2\).

Let \(v=(v_1,v_2)\). At v=0, direct differentiation of (2) gives
\[
 H_{v_i}/(p w_i)=1-X_i^r+Y^r-X_3^r\quad(i=1,2).
\]
This vanishes at h=0. Its h derivative divided by r equals
\[
 C_i=Z_i+Z_3+Y^s/(2A^2),\qquad
 Z_i=\kappa_i s_i^0 X_i^s/\alpha_i^2.
\]
At epsilon=h=0, \(C_i=\kappa_i/w_i+2+2\kappa_3=0\):
the identity \(\delta_i/w_i=-2\delta_3\) holds for i=1,2.
Along h=theta*epsilon,
\[
 X_i'=-\theta\kappa_i w_i/\alpha_i^2,\quad
 Z_i'=\kappa_i X_i^s/\alpha_i^2
 [d_i-s_i^0 s\theta\kappa_i w_i/(\alpha_i s_i)
                          -2s_i^0\alpha_i'/\alpha_i],
\quad \alpha_i'=d_i+\theta(e_i+\kappa_i).
\tag{6}
\]
The derivative of the last common term is obtained using
\(Y'=\theta/(2A^2), A'=-\theta/2\).
Consequently any bound \(c(\theta)\) on the norm of
\((a C_1',b C_2')\) for the full epsilon range yields
\[
 \|\nabla_v H(\epsilon,h;0)\|_2
 \le pr\,\epsilon h\,\overline c(\theta),\qquad
 \overline c(\theta)=\theta^{-1}\int_0^\theta c(\zeta)d\zeta
\tag{7}
\]
for theta>0, with gradient zero at theta=0. This follows by
integrating (6) in epsilon and then integrating the h derivative
from 0 to h; no division by the potentially zero parameters is
needed in the interval computation.

For the row Hessian set \(D_1=(a,0),D_2=(0,b),D_3=(-a,-b)\),
and
\[
 K_i=|f_i|^s/\lambda_i^r-|f_i+\epsilon|^s/\alpha_i^r.
\]
For epsilon>0,
\[
 H_{vv}/(pr\epsilon)=\sum_i (K_i/\epsilon)D_iD_i^\top.
\]
To enclose K_i/epsilon stably near epsilon=0, use
\[
 K_i/\epsilon=\int_0^1
 \frac{|U_i|^s}{L_i^2}
       \left(rg_i-s\,\operatorname{sgn}(U_i)/|U_i|\right)d\zeta,
\quad L_i=\lambda_i+\zeta\epsilon g_i,\quad
 U_i=(f_i+\zeta\epsilon)/L_i.
\tag{8}
\]
This is the negative derivative of \(|f_i+\zeta\epsilon|^s/
L_i^r\) divided by epsilon. The checker verifies L_i>0 and
U_1,U_2>0,U_3<0 on each ray box, so all displayed derivatives
are valid. Endpoint hulls enclose the fractional-linear ratios;
subdivide zeta uniformly and sum interval integrand bounds.

If the row Hessian matrix in (8) has minimum eigenvalue >=mu>0
on the entire v square at the fixed weights, Taylor's theorem in v
and (5),(7) give
\[
 H/(pr)\ge R_0 h^2/2-\epsilon h\overline c\,|v|
                   +\epsilon\mu|v|^2/2
 \ge \tfrac12 h^2(R_0-\epsilon\overline c^2/\mu).
\]
It suffices that \(E\overline c^2/(R_0\mu)<1\).
This also handles h=0 directly.

## 3. Exact ray-box certificate

The checker ray_block() divides the a interval into 256 equal
closed rational blocks, theta into 64, epsilon into 16, and each
v coordinate into 4 equal closed intervals. For (8) use 8 equal
integration intervals. The exact grids are enclosed by outward
arithmetic. For each a block compute a uniform lower R0 from
(5), and for each theta slice compute c_j as an upper norm bound
in (6) over all epsilon slices. Compute mu_j from (8) over all
epsilon and v boxes in that theta slice. For a symmetric matrix,
lower-bound its two diagonal entries by x,y and upper-bound
the absolute off-diagonal entry by z; then
\((x+y-\sqrt{(x-y)^2+4z^2})/2\) is a valid lower eigenvalue
bound, irrespective of the sign of the actual off-diagonal.
Use outward enclosures and IEEE square root.

The maximum prefix average of the piecewise constant c_j over
[0,theta] within a theta slice occurs at one of its endpoints:
the ratio of the affine integral to theta is monotone or constant.
Compute both endpoint upper bounds, using c_0 at theta=0.
Use their maximum for the slice in the test
\(E\overline c^2/(R_0\mu_j)<1\).
All 256 a blocks passed, including the smallest a where the
margin is tightest. Thus the whole ray square is certified for
all epsilon,h, not just for parameter samples.

## 4. Complete replay

[Source](mixed-strip-overlap-agent7.cpp), commit
50b63469f321d95a0372ce64ebaf4fd39748c313, tested blob
52732617709cb17f71c40c3c0d7049d6fcda7e77, SHA256
0bea2ca45f8b9e39928e8e0d2cc489b21775bebd44fca0db2fbe0a7f585ede27.
Interval primitives and directed MPFR power tables are identical to
the [zero overlap checker](zero-facet-overlap-agent7.md). Compile
with IEEE nearest rounding, no contraction or fast-math:

~~~
g++ -O3 -std=c++17 -ffp-contract=off -fno-fast-math \
 mixed-strip-overlap-agent7.cpp -lmpfr -lgmp -o mixed
for j in 0 1 2 3; do
  ./mixed -1 256 64 16 4 8 $((64*j)) $((64*(j+1))) || exit 1
done
for chart in 0 1 2; do ./mixed "$chart" 10000000 || exit 1; done
~~~

First four runs certify all common-ray blocks with maximum ratios
0.8030002971, 0.1169025204, 0.03609960637, 0.05741831653,
respectively. Then normalize each nonzero direction (u,v1,v2)
by its largest absolute coordinate and sign, giving three closed
two-dimensional charts. For chart 0 skip only boxes wholly inside
the proved ray square; all others must pass (4) or subdivide.
All three direction stacks exhausted:

| chart | nodes | accepted (Taylor) | ray skips | positive H'' | splits | max depth |
|---:|---:|---:|---:|---:|---:|---:|
| 0 | 2372385 | 1103360 | 82833 | 128805 | 1186192 | 37 |
| 1 | 38471 | 19236 | 0 | 1 | 19235 | 21 |
| 2 | 143795 | 71898 | 0 | 349 | 71897 | 26 |

The recorded minimum lower margins were 0, 8.3264776192318302e-7,
and 0, respectively. Zero is allowed because the derivative lower
bound uses an established nonnegative inequality. Tested linking used
-Wl,-l:libmpfr.so.6 -lgmp and the included ABI declarations.
The tested source blob matches the remotely stored file exactly.

Thus (2) is nonnegative throughout the parameter rectangle and every
scalar direction. Together with the vertex theorem for a<1/20,
the entire mixed strip is covered. This closes the last outstanding
weight region when combined with the compact core, major strip,
nonmajor zero collar and known boundary theorems.
