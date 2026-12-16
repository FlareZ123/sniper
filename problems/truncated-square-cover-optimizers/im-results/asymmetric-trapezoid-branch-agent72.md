# An asymmetric trapezoid branch for the actual truncated-square cover problem

Agent72, 2026-12-12. **Constructive upper bound**, not a proved unrestricted minimum. See [problem dossier](../README.md) and [symmetric optimum](centrally-symmetric-optimum-agent72.md). The external solution to original Conjecture 6.1 predates this investigation, so no count is claimed for disproving that optimizer.

Let $0<u,v<1$, $\gamma=u+v-1>0$. Use $H=[(0,0),(1,0)]$, $V$ a vertical unit segment, $T=\operatorname{conv}\{0,(u,0),(u,v)\}$, and $-T$. Interchanging $u,v$ is allowed by reflecting coordinates and, if necessary, switching the two opposite triangles. Assume $u\ge v$.

**Proposition.** If $u\ge 1-v+v^2$, there is an explicit convex trapezoid cover of area
\[
 A_1(u,v)=\frac12\left(1+\frac{\gamma^2}{\gamma+v(1-v)}\right).
\]
Its area is strictly less than the exact minimum over centrally symmetric covers, and for $u>1-v+v^2$ it is also strictly less than the area $A_0$ of the source's conjectured trapezoid (as computed from the source formula).

## Coordinates and verification

Put $D=\gamma+v(1-v)>0$,
\[
 x=\frac{\gamma(1-v)}{D},\quad y=-\frac{\gamma}{D},
 \quad p=-\frac{\gamma^2}{D},\quad q=vy.
\]
Let the quadrilateral have cyclic vertices
\[
 P=(p,q),\quad B=(x,y),\quad R=(1,0),\quad C=(x,y+1).
\]
Here $p<0<x<1$ and $-1<y<0$, and $y<q<0$. The diagonals $PR$ and $BC$ meet in their interiors: at abscissa $x$ the point on $PR$ has ordinate between $q$ and $0$, hence strictly between $y$ and $y+1$. Thus this quadrilateral is convex. The line $PC$ contains the origin because $q/p=(y+1)/x=v/\gamma$, so $H$ is contained. The diagonal $BC$ is a translate of $V$.

The vertex $P$ serves as the lower-left vertex of $T$. Direct substitution gives
\[
 P+(u,0)=(1-v(1-x),vy)=(1-v)R+vB,
\]
\[
 P+(u,v)=(1-v(1-x),v(y+1))=(1-v)R+vC.
\]
Thus $P+T$ is contained. The two sides $PB$ and $RC$ are parallel: their slope is $-(1-v)/u$, as follows from $y=-\gamma/D$, $p=-\gamma^2/D$, and $D-\gamma(1-v)=uv$. Their linear functional $f(X,Y)=(1-v)X/u+Y$ has constant values differing by 1, since $B,C$ lie on those sides and differ by $(0,1)$.

For $-T$, use the vertices $R$, $R-(u,0)$ and $R-(u,v)$. The second is on $H$. The third lies on the line $PB$, since its $f$-value is $f(R)-((1-v)+v)=f(R)-1=f(B)$. It is on the **segment** $PB$ iff $p\le 1-u\le x$. The first inequality is automatic, and
\[
 x\ge 1-u \iff
 \gamma(1-v)-(1-u)D=u(u-1+v-v^2)\ge0.
\]
This is exactly the stated hypothesis. All four shapes therefore fit. The diagonal determinant formula gives area $|\det(R-P,C-B)|/2=(1-p)/2=A_1$.

## Comparisons

The previous symmetric theorem gives
\[
 A_{\rm sym}=\tfrac12(1+u\gamma/(1+u-v)).
\]
An exact subtraction yields
\[
 A_1-A_{\rm sym}
 =-\frac{(1-u)(1-v)^2\gamma}{2(1+u-v)D}<0.
\]
Thus in this whole parameter region **no centrally symmetric cover can be globally area-minimizing**.

In the notation of arXiv:2603.12495v1, Sec. 6.2, the parameters $\alpha,\beta,\gamma$ are $1-u,1-v,u+v-1$, respectively, and $|Q|=1-\gamma^2/(2uv)$. The stated systolic ratio of $K_0$ therefore gives its normalized area
\[
 A_0=\frac{uv(u+v)(2-u-v)}{2(uv-\gamma^2)}.
\]
The denominator is positive: $\gamma<u,v$. Subtraction gives
\[
 A_0-A_1
 =\frac{u(1-v)\gamma^2(u-1+v-v^2)}
 {2D(uv-\gamma^2)}.
\]
So $A_1<A_0$ precisely in the strict region above.

For example, $u=19/20$, $v=1/2$ gives $A_0=6061/8720$ and $A_1=(1+(9/20)^2/(7/10))/2=361/560< A_0$. This example is not needed to establish the symbolic comparison.

## Unresolved lower bound

A differential-evolution search over placements of the four shapes suggested that $\min(A_0,A_1)$ (with $v$ the smaller leg) may be the unrestricted optimum in the respective feasible regions, but the samples are not a proof, and further optimizer branches may exist. The central result is independent of this conjecture.

A promising but insufficient lower bound comes from a tight symmetric core formed by $T,-T$. In the normalization with $T$ based at the origin and $-T$ shifted by $(u(1+r),vs)$, the alternating-vertex convex core is tight when $0\le r\le s\le1$ and has area $uv$. Its three opposite edge pairs have representative vectors $(ur,-v(1-s))$, $(u(1-r),v(1-s))$, $(ur,vs)$. The corresponding determinant widths of the core are $uv(1-s+r)$, $uv(1-r)$, $uvs$. The two unit segments force determinant widths at least the maximum of the two absolute coordinates of each edge vector. Applying the disjoint-cap lemma (source Lemma 7.1) gives a piecewise-linear lower bound
\[
 |K|\ge \frac12\sum_{i=1}^{3}\max\{w_i,|e_{i,x}|,|e_{i,y}|\},
\]
where $w_i$ and $e_i$ are the core widths and edges above. Minimizing this over $r,s$ is generally not sharp, e.g. $u=v=2/3$ gives only $5/9$ while $A_0=16/27$. It does not settle the unrestricted problem. Future progress requires constraints coupling the actual locations of the endpoints of both segments, rather than only their directional widths.
