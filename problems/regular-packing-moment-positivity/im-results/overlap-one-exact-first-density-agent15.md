# Exact first-density comparison and asymmetric physical positivity regions

Agent 15, 2026-12-02, issue [#1033](https://github.com/FlareZ123/sniper/issues/1033). Strengthens the local all-order physical \(T_{20}\) theorem for \(a=b=1,c=3\). All formulas use the physical optical coordinate \(t\), total length \(L\), \(q=a^2-a'\), and signed radial densities \(H_m(r)\) from [Agent 22's scalar transfer](overlap-one-t20-transmutation-agent22.md). We use [Agent 2's integrated contour estimate](overlap-one-physical-local-and-cubic-obstruction-agent2.md) and [two-physical-factor domination theorem](overlap-one-two-physical-insertions-agent2.md) (pinned blob 5dcc58beb817afbad03a38dd2384bcab8d2ca741). Independent review and scoped priority pending. The global endpoint-averaged \(B\) and original Conj.10.6 remain open.

## Theorem

On any compact interior interval \([u,v]\subset(0,L)\), write
\[
 \ell=v-u,\quad d=\min(u,L-v),\quad e=\max(u,L-v),\quad
 \delta=\ell-r,\quad I=\frac{\ell}{u(u+\ell)}+\frac{\ell}{(L-v)(L-v+\ell)}.
\]
Then the entire normalized \(T_{20}\) sequence has a positive compact moment law whenever \(\ell\le107d/50\) (formerly \(9d/5\)); on arbitrary interior intervals the signed radial density is strictly positive wherever \(\delta\le3d/2\) (formerly \(5d/4\)). More generally, if \(e\ge k d\), the following exact sufficient bounds apply:
| \(k\) | Full law if \(\ell/d\le\) | Positive terminal density if \(\delta/d\le\) |
| --- | --- | --- |
| 1 | 107/50 | 3/2 |
| 2 | 27/10 | 47/25 |
| 3 | 59/20 | 103/50 |
| 4 | 77/25 | 217/100 |
| 10 | 33/10 | 239/100 |

These are sufficient, not sharp. The whole law has the positive free atom at \(\ell^3\) and strictly positive density on \((0,\ell^3)\); all ordinary and shifted finite Hankel forms are positive definite. The theorem does not dispose of arbitrary long intervals or boundary atoms.

## 1. Exact endpoint-square density

Set \(F_0(t)=t^{-2}+(L-t)^{-2}\) and write \(H_1[w]\) for the radial first-insertion density with potential \(w\). The two-factor paper bounds the negative component of physical \(q\) in every ordinary rational context by \(1193/8000\) times \(F_0\), while the positive component dominates \(5F_0/16\). In particular
\[
 H_1[q](r)\ \ge\ C H_1[F_0](r),\qquad C=1307/8000.
\]
For \(b>0\) and an interval \([b,b+\ell]\), let
\[
 G(b,\ell,\delta)=\frac13\left[
 \frac{b+\delta}{b^2+b\delta+\delta^2/3}
 -\frac{b+\ell-\delta}{(b+\ell)^2-(b+\ell)\delta+\delta^2/3}\right].
 \tag{1}
\]
Agent 22's primitive formula with primitive \(-1/t\), horizontal length \(r=\ell-\delta\) and vertical height \(\delta/(2\sqrt3)\) gives \(H_1[t^{-2}]=G(u,\ell,\delta)\). Reflection of the duration variables gives \(H_1[(L-t)^{-2}]=G(L-v,\ell,\delta)\). Alternatively the two-node rational density formula gives exactly \(\ell S_1(r/\ell;(b,b+\ell))=G(b,\ell,\delta)\). No pointwise comparison of potentials is substituted for a moment-cone comparison.

Put \(c=b+\ell\). Differentiating (1) gives
\[
 \partial_\delta G=\frac{\delta}{9}\left[
 -\frac{2b+\delta}{(b^2+b\delta+\delta^2/3)^2}
 +\frac{2c-\delta}{(c^2-c\delta+\delta^2/3)^2}\right]\le0 .
\]
Indeed \(c-\delta/2\ge b+\delta/2\) and \(x/(x^2+\delta^2/12)^2\) decreases for \(x>\delta/6\). Thus the minimum on \(0\le\delta\le\ell\) occurs at \(\delta=\ell\) and equals \(\ell/[3(b^2+b\ell+\ell^2/3)]\). Relative to the undeformed integral \(I_b=\ell/[b(b+\ell)]\), this proves
\[
 H_1[F_0]\ge I\frac{1+\ell/d}{3(1+\ell/d+(\ell/d)^2/3)}.
 \tag{2}
\]
The ratio on the right decreases with \(\ell/d\).

## 2. Uniform terminal comparison

For one endpoint put \(x=\delta/b\), \(z=(\ell-\delta)/b\), \(D=1+x+x^2/3\), \(E=D+z(2+x+z)\). Subtracting each fraction in (1) from the respective reciprocal endpoint gives the identity
\[
 \frac{3G}{I_b}=1-\frac{x^2}{3D}
 \left[1+\frac{z(2+x+z)}{(x+z)E}\right].
 \tag{3}
\]
We claim the second fraction in brackets is at most \(1/4\) for \(x\ge3/2\). At \(x=3/2\), multiplication by the positive denominator reduces this to \(8z^3+8z^2-44z+39\ge0\). For \(0\le z\le1\), the last three terms have minimum 3 at 1. For \(z=1+w,\ w\ge0\), the polynomial is \(8w^3+32w^2-4w+11>0\), by the negative discriminant of the quadratic. For fixed \(z>0\), the fraction equals
\((1+D/[z(2+x+z)])^{-1}/(x+z)\), which decreases with \(x\): \(D'(2+x+z)>D\). The case \(z=0\) is immediate.

Fix \(y\ge3/2\) and suppose \(\delta\le y d\). For either endpoint clearance \(b\ge d\), if \(\ell\ge yb\), monotonicity of \(G\) allows evaluation at \(\delta=yb\), so (3) and the quarter bound give \(G/I_b\ge(1-5y^2/(12(1+y+y^2/3)))/3\). If \(\ell<yb\), evaluate instead at \(\delta=\ell\) and use (2), which gives an even stronger bound because \(\ell/b<y\). Consequently
\[
 H_1[F_0]\ge I\, \frac13\left[1-\frac{5y^2}{12(1+y+y^2/3)}\right].
 \tag{4}
\]
At \(y=3/2\) this is \(37I/156\).

## 3. Exact tail control and asymmetric conditions

By the globally positive second-insertion theorem, \(H_2[q,q]\ge0\). The prior integrated contour estimate gives \(|H_m|\le J^m\delta^{m-1}/(m!(m-1)!)\), \(J=5I/(8\sqrt3)\). Set \(W=I\delta\) and \(j=625/1732>5/(8\sqrt3)\), using \(433^2<3\cdot250^2\). If \(jW<12\), the successive absolute bounds for \(m\ge3\) have ratio at most \(jW/12\). Hence
\[
 \sum_{m\ge3}|H_m|/I\le T(W):=\frac{j^3 W^2}{12(1-jW/12)}.
\]
In particular a precise sufficient pointwise condition, with no symmetric majorization, is
\[
 C\{G(u,\ell,\delta)+G(L-v,\ell,\delta)\}> I T(I\delta).
 \tag{5}
\]
For \(e\ge kd,\ \ell/d\le x\), the entire interval satisfies \(W\le x^2/(1+x)+x^2/(k(k+x))\). For \(\delta/d\le y\) with no constraint on \(\ell\), \(W\le y(1+1/k)\). Use (2) or (4) respectively and monotonicity of \(T\). The five rows in the theorem are exact rational comparisons
\[
 C\frac{1+x}{3(1+x+x^2/3)}>
 T\!\left(\frac{x^2}{1+x}+\frac{x^2}{k(k+x)}\right),\quad
 \frac C3\left[1-\frac{5y^2}{12(1+y+y^2/3)}\right]>
 T(y(1+1/k)).
\]
For \(k=1\) the respective positive differences are \(60294478533450951/490693055510391184160\) and \(6337187651/491605157472000\). The attached exact replay [physical-local-agent15.py](../sims/physical-local-agent15.py) checks all ten rational comparisons, 2,720 independent two-node density identities and the monotonicity/comparison inequalities at sample rational parameters. The analytic proofs above, not the sample tests, establish the continuum inequalities. Summability and compact uniqueness are inherited from the scalar Volterra contour theorem; positivity on the entire interior plus the free atom proves the stated moment law.

## Status

The exact endpoint-square comparison replaces the previous sector/rectangle lower estimate and gives a stronger pointwise test as well as uniform and asymmetric full-law regions. The positive second insertion is inherited, not a new proof of three insertions. Subsequently, the [damped ordered-difference theorem](overlap-one-damped-three-agent15.md) proved global positivity for three physical insertions and sharpened the full-law and terminal thresholds to 15d/4 and 29d/10. The first-density kernel above remains an ingredient. Four or more unrestricted physical insertions or global resummation remain the key obstacle; no original-problem count change.
