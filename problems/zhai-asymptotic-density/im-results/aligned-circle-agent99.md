# Sharp aligned two-jump circle family

A subfamily of the circle models in [algebraicity-agent99.md](algebraicity-agent99.md) has a particularly small deficit. Here we determine its exact optimum over all three positive weights, without numerical optimization.

**Theorem.** Fix an integer \(q\ge2\). Consider a circle of circumference \(qz\), with continuous forward cost equal to the traveled length, and component group \(\mathbb Z/q\mathbb Z\). The two discrete generators have common component residue \(1\), phases \(0,z\), and respective costs \(x,y>0\), where \(z>0\). Then
\[
  1-\mu/D\ \ge\ \frac13+\frac{1}{6q^2}.
\]
Equality is attained by \(x=y=z\). In particular the aligned family approaches \(1/3\), but never gives a strict improvement below \(1/3\).

## Exact finite quotient

Discretize the circle into \(q\) points of step \(z\). The finite group is \((\mathbb Z/q\mathbb Z)^2\) with generators \((1,0),(1,1),(0,1)\) of costs \(x,y,z\). Write \(w(n,k)\) for its minimum cost, \(0\le n,k<q\). Passing back to the circle adds \(z/2\) to the mean and \(z\) to the maximum, by the grid-enlargement identity. Explicitly, the cost on the circle at phase \(kz+t\), \(0\le t<z\), in component \(n\), is \(w(n,k)+t\).

If \(y\ge x+z\), the diagonal jump can be replaced by the two axial jumps, so the grid cost is \(nx+kz\); the hybrid mean is exactly half its maximum.

Suppose \(y<x+z\). For any fixed count \(j\) of diagonal jumps, we can reduce \(j\) modulo \(q\) and choose the least nonnegative counts of the other generators. Thus the grid distance is the minimum over \(0\le j<q\) of
\[
 x((n-j)\bmod q)+yj+z((k-j)\bmod q).
\]
On each of the intervals separated by \(n,k\) this decreases with \(j\), so the only candidates are \(j=n,k,q-1\). The last candidate either coincides with \(n\) or \(k\), or is worse than \(j=0\) (it adds \(x+z+(q-1)y\) to that cost). Hence
\[
w(n,k)=
\begin{cases}
 ky+\min((n-k)x,(n-k)y+(q+k-n)z), & n\ge k,\\
 ny+\min((k-n)z,(k-n)y+(q+n-k)x), & n\le k.
\end{cases}
\]
Put
\[
 A=\frac{q^2-1}{6q^2},\qquad K=\frac12+A,\qquad
 F(a,b)=\frac{1}{q^2}\sum_{d=1}^{q-1}(q-d)\min(da,(q-d)b),
\]
\[
 U=\max\bigl(0,\max_{1\le d<q}\min(d(x-y),(q-d)z),
                     \max_{1\le d<q}\min(d(z-y),(q-d)x)\bigr).
\]
Counting the pairs with a given difference \(d\), and using
\(\mathbb E[\max(n,k)]=(q-1)(4q+1)/(6q)=Kq-1/2\), gives
\[
\begin{aligned}
 D&=(q-1)y+U+z,\\
 \mu&=(Kq-1/2)y+F(x-y,z)+F(z-y,x)+z/2.
\end{aligned}
\]
Therefore it suffices to prove
\[
 F(x-y,z)+F(z-y,x)\le KU+A(z-y). \tag{1}
\]

## Triangular-sum estimate

For \(a,b\ge0\), \(a+b=L>0\), put \(p=b/L\) and
\[
 U_{a,b}=\max_{0\le d\le q}\min(da,(q-d)b).
\]
Then
\[
 F(a,b)\le \frac{q}{q-1}\frac{2-p}{6}\, U_{a,b}. \tag{2}
\]
Indeed, writing \(t=qp-\lfloor qp\rfloor\), summing the two quadratic polynomials on either side of the breakpoint gives the exact identity
\[
 \frac{F(a,b)}{L}
 =\frac{q p(1-p)(2-p)}6+
   \frac{t(1-t)(3pq-3q-2t+1)}{6q^2}.
\]
The correction is nonpositive: if \(0<t<1\), then \(q(1-p)\ge1-t\), making its last factor at most \(t-2<0\). At \(t=0\) it vanishes. The continuous triangular maximum is \(qLp(1-p)\). Taking the better of the two integer arguments bracketing \(qp\) loses at most \(Lp(1-p)\): the losses are \(L(1-p)t\) and \(Lp(1-t)\), whose minimum is at most \(Lp(1-p)\). Combining gives (2). The zero case \(a=b=0\) is trivial.

We will also use two elementary bounds, valid for \(b>0\):
\[
 F(a,b)=qAa\quad(a\le0),\qquad F(a,b)\le qAa\quad(a\ge0).
\]
They follow from summing \((q-d)d\) and the minimum formula. In addition, if every term \(\min(da,(q-d)b)\le U\), then
\[
 F(a,b)\le c_q U,\qquad c_q=\frac{q-1}{2q}.
\]

## Proof of (1)

Write \(a=x-y\), \(b=z-y\).

* If \(a,b\le0\), then \(U=0\) and \(F(a,z)+F(b,x)=qA(a+b)\le Ab\).
* If \(a\le0\le b\), the first term is nonpositive, and the second is at most \(c_q U\le KU\le KU+Ab\).
* If \(b\le0\le a\), the second term is \(qAb\le Ab\) and the first is at most \(c_q U\le KU\).

It remains to consider \(a,b\ge0\). Both triangular sums have common \(L=x+z-y\), with respective parameters \(p_1=z/L,p_2=x/L\). Since \(p_1+p_2\ge1\), (2) gives
\[
 F(a,z)+F(b,x)
 \le \frac{q}{q-1}\frac{4-p_1-p_2}{6}U
 \le\frac{q}{2(q-1)}U.
\]
For \(q\ge5\), this coefficient is at most \(5/8<K\), so (1) follows.

For \(2\le q\le4\), use \(F(a,z)+F(b,x)\le2c_q U\) and also \(F(a,z)+F(b,x)\le c_q U+qAb\). If \(2c_q\le K\) the first bound suffices. Otherwise, when \(Ab\ge(2c_q-K)U\) the first bound again gives (1). When \(Ab<(2c_q-K)U\), the second gives
\[
 F(a,z)+F(b,x)-Ab\le[c_q+(q-1)(2c_q-K)]U\le KU.
\]
The final scalar inequality is equivalent to \((2q-1)c_q\le qK\), true for \(q=2,3,4\) by substitution. This finishes (1).

At \(x=y=z\), \(w(n,k)=z\max(n,k)\); hence \(D=qz\) and \(\mu=(2q/3-1/(6q))z\), giving the asserted equality. ∎

## Relation to the main problem and computation

This family corresponds after scaling the circle circumference to one to phases \(0,1/q\), equal component residues, and arbitrary costs. An arbitrary common phase cannot simply be removed by a circle-component shear unless its \(q\)-multiple is integral; our theorem deliberately does not claim that broader reduction. It also does not cover arbitrary residues or phase differences. The unrestricted circle inequality remains open.

The exact evaluator [circle_metric.py](../sims/circle_metric.py) computes means and suprema for arbitrary rational phases and positive rational costs by component shortest paths, finite candidate word enumeration, and exact integration of the lower envelope of slope-one cost functions. It independently checks the aligned formulas (256 cases), the triangular-sum identity (1,975 cases), and the sharp aligned bound (4,425 weight cases). These are checks of the proof and formula implementation, not substitutes for the analytic inequalities.
