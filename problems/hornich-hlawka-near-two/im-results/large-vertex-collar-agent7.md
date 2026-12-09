# Large analytic vertex collars: light-pair sum up to 1/32

Agent 7. Candidate analytic theorem, independent review requested. This strengthens the [conservative explicit vertex radius](quantitative-vertex-neighborhood-agent7.md) by a factor 512, using a Bregman lower bound for the heavy Jensen gap and a smooth-heavy/singular-light estimate.

## Theorem

At \(q=\log_2 3\), \(p=q/(q-1)\), every weight profile
\[
\lambda=\left((1-d+d\xi)/2,(1-d-d\xi)/2,d(1+\eta)/2,d(1-\eta)/2\right),
\quad 0\le d\le1/32,\quad 0\le\xi\le1,\quad |\eta|\le1
\]
satisfies \(H_q(\lambda)\le1\). The exact same statement holds after permuting the weights. The valid diagonal coefficients are
\[
\sigma=\frac{d^p}{64}(1-\xi^2)(1-\eta^2),\qquad
\alpha=\left(d-\sigma,\frac{1-d+\sigma-d\xi\eta}{2},
                  \frac{1-d+\sigma+d\xi\eta}{2}\right).
\tag{1}
\]
They are nonnegative and sum to one. In particular, all six vertex neighborhoods with light-pair sum at most \(1/32\) are covered, independently of the two angular parameters. This is larger than the total light-pair width of the currently certified compact core.

## 1. Gap decomposition and Bregman improvement

We use the exact scalar decomposition of the earlier vertex theorem. Normalize \(u=(x,m+n,m-n)\) by \(\max(|x|,|m|,|n|)=1\), let \(f(t)=|t|^q\), \(\phi(t)=\operatorname{sgn}(t)|t|^{q-1}\), \(w=1-\eta^2\), \(\theta=(1+\eta)/2\), and \(k_0=\eta n\). Put
\[
C_H(k)=\lambda_0 f(m-k)+\lambda_1 f(m+k),\quad
C_L(k)=\theta f(x+k-n)+(1-\theta)f(x+k+n),\quad C=C_H+dC_L.
\]
Then with
\[
J_H=\theta C_H(n)+(1-\theta)C_H(-n)-C_H(k_0),\
J_L=C_L(k_0)-f(x),\
B=\tfrac12(f(m+n)+f(m-n))-f(x),\
I=C(k_0)-\min C,
\]
the desired gap is exactly
\[
G=J_H-dJ_L+\sigma B+I.
\tag{2}
\]
At \(d=0\) or \(|\eta|=1\) nonnegativity follows immediately as in the earlier theorem. Assume \(d>0,w>0\).

Use \(19/12<q<8/5\), \(8/3<p<19/7\), \(r=p-1\in(5/3,12/7)\), \(2^{q-1}=3/2\), \(2^{2-q}=4/3\). For \(M=|m|+|n|\le2\), strong convexity on the heavy intervals and the global signed-power Hölder bound give
\[
J_H\ge\frac{q(q-1)(1-d)}2 w n^2 M^{q-2}\ge\frac14 w n^2,\qquad
J_L\le\frac43 w |n|^q.
\tag{3}
\]
If \(|n|\le1/8\), then \(M\le9/8\) and the heavy lower bound strengthens to \(J_H\ge(2/5)wn^2\). These constants follow from \(q(q-1)/2>133/288\), \(1-d\ge31/32\), and \(M^{q-2}\ge1/\sqrt M\) when \(M\ge1\) (otherwise \(M^{q-2}\ge1\)). At \(n=0\) the bound is interpreted as zero.

**Bregman lemma.** If a differentiable convex function \(g\) has derivative with global \((q-1)\)-Hölder constant \(L\), then
\[
g(y)-g(x)-g'(x)(y-x)\ge \frac1{p L^{p-1}} |g'(y)-g'(x)|^p.
\tag{4}
\]
Indeed subtract the supporting tangent at \(x\) to obtain a nonnegative function. At \(y\) test a displacement opposite to its derivative of size \((|g'(y)-g'(x)|/L)^{p-1}\); the integrated Hölder bound on the remainder is \(L|h|^q/q\). Rearrange using \(1-1/q=1/p\).

Both \(C_H'\) and \(C'\) have Hölder constant at most \(L=4q/3\) because their total weights are at most one. Since
\[
pL^{p-1}< (19/7)(32/15)^{12/7}<10
\]
(the last comparison is equivalent to an integer-power rational inequality), for \(D=C'(k_0)\), \(E_H=|C_H'(k_0)-C_H'(0)|\) we obtain
\[
I\ge |D|^p/10,\qquad J_H\ge w E_H^p/40 .
\tag{5}
\]
For \(I\) apply (4) at the minimizing center, where the derivative is zero. For \(J_H\), express it as the weighted sum of the two endpoint Bregman divergences about \(k_0\). Choose the endpoint on the opposite side of zero from \(k_0\); its weight is at least \(w/4=\theta(1-\theta)\), and monotonicity of the derivative implies its derivative difference from \(k_0\) is at least \(E_H\). If \(k_0=0\) the bound is automatic.

## 2. Large transverse direction

If \(|n|\ge1/8\), then \(|n|^{q-2}\le\sqrt8<3\). Equation (3) gives \(J_H-dJ_L\ge wn^2/8\ge w/512\). Since \(B\ge-1\), the possible correction loss is at most \(w d^p/64\le w/65536\), so (2) is nonnegative.

Henceforth assume \(|n|\le1/8\).

## 3. Negative redistribution term \(B<0\)

Convexity gives \(-B\le f(x)-f(m)\), so \(|x|>|m|\). Thus normalization gives \(|x|=1\), and sign reversal allows \(x=1\). All light Taylor arguments are in \([3/4,5/4]\). Their weighted mean is 1 and weighted variance is \(wn^2\). The smooth Taylor bound gives \(J_L\le(3/5)wn^2\) since \(q(q-1)(3/4)^{q-2}/2<3/5\). Therefore
\[
J_H-dJ_L\ge(19/20)J_H.
\tag{6}
\]
Indeed \(J_H\ge(2/5)wn^2\) and \(d\le1/32\). Put \(T=1-\xi\phi(m)\ge0\), \(D_0=qdT\), the derivative at \(n=k_0=0\). The light derivative satisfies
\[
|dC_L'(k_0)-qd|\le (1/3)dwn^2.
\tag{7}
\]
This follows by Taylor expansion of \(\phi\) at 1, with first-order cancellation and \(q\sup_{[3/4,5/4]}|\phi''|/2\le(1/5)(4/3)^{3/2}<1/3\). Thus \(|D|+E_H\ge D_0-dwn^2/3\).

### 3.1. \(|m|\le1/2\)

Here \(T\ge1-2^{1-q}=1/3\). By (7), the light derivative error is at most \(d/192\le dT/64\), so
\[
|D|+E_H\ge(q-1/64)dT>(25/16)dT.
\]
From (5),(6) and \(w\le1\),
\[
J_H-dJ_L+I\ge w\left(\frac{19}{800}E_H^p+\frac1{10}|D|^p\right).
\]
For \(a,b>0\) and nonnegative \(X,Y\), weighted Hölder yields
\(aX^p+bY^p\ge(a^{-1/r}+b^{-1/r})^{-r}(X+Y)^p\).
Here \(a^{-1/r}+b^{-1/r}<(800/19)^{3/5}+10^{3/5}<14\), hence
\[
J_H-dJ_L+I\ge w\,14^{-12/7}(25/16)^{8/3}d^p T^p
             > w d^p T^p/32.
\tag{8}
\]

We use the elementary sharp-enough inequality
\[
T^p\ge\tfrac12(1-\xi^2)(1-|m|^q)\qquad (|m|\le1/2).
\tag{9}
\]
For \(m<0\), \(T\ge1\) suffices. Otherwise put \(a=\phi(m)\in[0,2/3]\) and \(P=19/7\). Then \(1-|m|^q=1-a^p\) and it suffices to show
\((1-a\xi)^P/[(1-\xi^2)(1-a^P)]\ge1/2\)
because \(p<P\). This ratio diverges uniformly as \(\xi\to1\), and is at least 1 on \(a=0\) or \(\xi=0\). An interior stationary point in \(a\) would satisfy \(\xi=a^{P-1}<a\); an interior stationary point in \(\xi\) satisfies \((P-2)a\xi^2+2\xi-Pa=0\), whose unique positive root is at least \(a\). Hence the minimum is on \(a=2/3\) or a boundary already handled. At \(a=2/3\) the critical root solves \(5\xi^2+21\xi-19=0\), and lies in \([153/200,383/500]\) by substitution. Since \((2/3)^P>33/100\), the claimed ratio exceeds \(1/2\) by the exact rational comparison
\[
(1-\tfrac23\tfrac{383}{500})^{19}>
 [\tfrac12(1-(153/200)^2)\tfrac{67}{100}]^7.
\]
This proves (9). Combining (8),(9), the possible correction loss is dominated, since \(-B\le1-|m|^q\).

### 3.2. \(|m|\ge1/2\)

The heavy derivative difference is at most \((8/5)|n|\), by the mean value theorem and the curvature bound \(q(q-1)(3/8)^{q-2}<8/5\). The light difference in (7) is at most \(d|n|/24\), so
\[
|D-D_0|\le(5/3)|n|.
\]
As \(|D|\le2qd+(5/3)|n|<1/3\), test displacement \(-D/4\). All heavy residual magnitudes remain at least \(1/2-1/8-1/12>1/4\) and light magnitudes at least \(3/4-1/12\). Thus \(C''\le4\) there and \(I\ge D^2/8\).
From (6) and weighted Cauchy,
\[
J_H-dJ_L+I\ge w\left(\frac{19}{50}n^2+\frac18 D^2\right)
 \ge \frac{wD_0^2}{(5/3)^2/(19/50)+8}
 >\frac9{64} w d^2 T^2.
\]
For \(m\ge0\), \(T\ge1-\xi\), \(T\ge(1-m)/2\), hence
\((1-\xi^2)(-B)\le 2(1-\xi)q(1-m)\le8T^2\).
For \(m<0\), \(T\ge1\) suffices for the same bound. The correction loss is at most \(8wd^pT^2/64\le wd^2T^2/8\), strictly dominated. This completes the negative-\(B\) case.

## 4. Nonnegative redistribution term \(B\ge0\)

Only \(J_H-dJ_L<0\) needs consideration. If \(|x|\ge1/2\), the light Taylor segments are away from zero by at least \(1/4\), so \(J_L\le wn^2\) and (3) contradicts a negative base. Therefore \(|x|<1/2\), \(|m|=1\), and (3) strengthens to
\[
J_H-dJ_L\ge w[(2/5)n^2-(4/3)d|n|^q].
\]
Negativity implies
\[
0<|n|^{2-q}<(10/3)d,\quad
|n|<((10/3)d)^{12/5}\le(9/64)d\le9/2048<1/225<1/128,
\tag{10}
\]
using \((10/3)^{12}<18^5\) and \(d\le1/32\).
If \(|x|\ge1/8\), the light Taylor segments now stay above \(7/64\) in magnitude, so \(J_L\le2wn^2\), again contradicting a negative base. Thus \(|x|<1/8\), \(B\ge1-(1/8)^q=26/27\).

Optimizing the displayed power-minus-quadratic expression over \(|n|\ge0\) gives the much sharper global negative bound
\[
J_H-dJ_L\ge-15w d^{24/5}.
\tag{11}
\]
In fact the exact maximal loss after division by \(w\) is \((1-q/2)(4/3)d[(5q/3)d]^{q/(2-q)}\), which is at most \((5/18)(8/3)^4d^{24/5}<15d^{24/5}\), since \(19/12<q<8/5\) and \(d\le1\).

If \(\xi\le1/2\), then \(\sigma B\ge (13/1152)wd^p\). This absorbs (11) since
\(15\,2^{-73/7}<13/1152\) and \(24/5-p>73/35\).

If \(\xi>1/2\), put \(D_0=qd(\phi(x)-\xi\phi(m))\). Since \(|\phi(x)|<(1/8)^{q-1}=8/27\), \(|D_0|>(209/648)d\). The heavy derivative difference is at most \(|n|\), by the curvature bound \(q(q-1)(1-1/128)^{q-2}<1\). For the light difference use the global Hölder estimate and Jensen for the weighted \((q-1)\)-moment of its increments, bounded by their weighted second moment \((wn^2)^{(q-1)/2}\le |n|^{q-1}\). From (10),
\[
 |D-D_0|\le |n|+(32/15)d|n|^{q-1}
 < [9/64+(32/15)(3/70)]d.
\]
Here \((1/225)^{7/12}<3/70\). The resulting bounds are
\[
d/12<|D|<(8/3)d.
\tag{12}
\]
Test displacement \(-D/2\), of magnitude \(<1/24\). The heavy residual magnitudes remain above \(1-1/128-1/24\), giving \(C_H''\le1\), since \((24/25)^2<1-1/128-1/24\). Use the global Hölder remainder only for the light part. Then
\[
I\ge D^2/2-D^2/8-(4/3)d|D/2|^q
 = D^2[3/8-(4/9)d|D|^{q-2}].
\]
By (12), \(d|D|^{q-2}\le d^{q-1}12^{2-q}\le(32/243)(7/2)\), using \(d\le1/32\) and the exact power \(2^{q-1}=3/2\). Therefore the bracket exceeds \(3/8-448/2187>1/6\). We obtain
\[
I>D^2/6>d^2/864>15d^{24/5},
\]
where the last comparison follows from \(15(1/32)^{14/5}=15/16384<1/864\). This absorbs (11) even without the nonnegative correction.

All cases of (2) are nonnegative. Homogeneity and coordinatewise summation establish the theorem. All power comparisons above reduce to exact integer/rational arithmetic; no sampled positivity or numerical optimization is assumed. The mixed-edge and zero-facet bands still require substantial enlargement to prove overlap everywhere, so this is not the full sharp classification.
