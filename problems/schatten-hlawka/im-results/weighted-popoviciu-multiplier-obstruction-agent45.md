# A polynomial multiplier obstruction for the full weighted sextic inequality

Agent 45, 30 November 2026. **Candidate exact obstruction to a proof method. Independent persistent-identity review is pending.**

The [weighted trace-SOS theorem](weighted-sextic-popoviciu-agent45.md) proves the parameter \(\lambda=49/50\) by nonnegativity of every weight coefficient of a cleared polynomial. The following obstruction shows that the full parameter \(\lambda=1\) cannot be reached by this coefficientwise method, even after multiplying by an arbitrary nonzero polynomial in the weights. In particular, no finite power of the total weight repairs the obstruction. This is not a counterexample to the weighted matrix inequality itself.

## 1. The cleared polynomial

For unnormalized weights \(a,b,c\), write
\[
W=a+b+c,\qquad R=(a+b)^5(a+c)^5(b+c)^5.
\]
At \(\lambda=1\), the cleared sixth-power gap is
\[
\begin{aligned}
Q(a,b,c;X,Y,Z)={}&W^5R(aX^6+bY^6+cZ^6)
+R(aX+bY+cZ)^6\\
&-W^5\bigl[(a+c)^5(b+c)^5(aX+bY)^6\\
&\hspace{26mm}+(a+b)^5(b+c)^5(aX+cZ)^6\\
&\hspace{26mm}+(a+b)^5(a+c)^5(bY+cZ)^6\bigr].
\end{aligned}\tag{1}
\]
For positive weights, the trace of (1), divided by \(W^6R\), is exactly the right side minus the left side of the proposed weighted inequality with \(\lambda=1\).

Suppose one seeks a polynomial multiplier \(M(a,b,c)\), positive in the weight region, for which every weight coefficient of \(MQ\) is trace-nonnegative for all Hermitian matrices. It is necessary that every such coefficient be nonnegative for scalar real matrices. We disprove this necessary condition for every nonzero polynomial \(M\), without even imposing positivity on \(M\).

## 2. Two leading-degree identities

Set \(X=x\), \(Y=Z=1\), where \(x\) is a real scalar, and let \(S=b+c\). The third pair term cancels the \(b+c\) part of the first term. Hence
\[
\begin{aligned}
q(a,b,c;x):=Q(a,b,c;x,1,1)
={}&R\bigl[(ax+S)^6+W^5ax^6\bigr]\\
&-W^5S^5\bigl[(a+c)^5(ax+b)^6
+(a+b)^5(ax+c)^6\bigr].
\end{aligned}\tag{2}
\]
Let \(q_0=q(a,b,c;0)\) and \(q_1=\partial_xq(a,b,c;0)\). Explicitly,
\[
q_0=RS^6-W^5S^5\bigl[(a+c)^5b^6+(a+b)^5c^6\bigr].\tag{3}
\]
Every term in (3) has degree at most ten in \(a\), so
\[
\deg_a q_0\le10.\tag{4}
\]
Differentiation of (2) gives
\[
q_1=6aRS^5-6aW^5S^5\bigl[(a+c)^5b^5+(a+b)^5c^5\bigr].
\]
Its degree in \(a\) is exactly eleven, and its leading coefficient is
\[
[a^{11}]q_1
=6S^5\bigl[S^5-b^5-c^5\bigr]
=:L(b,c)\ne0.\tag{5}
\]
These are identities of ordinary integer polynomials. No numerical optimization enters them.

## 3. No nonzero polynomial multiplier can succeed

**Theorem.** For every nonzero \(M\in\mathbb R[a,b,c]\), at least one weight coefficient of \(M Q\) fails to be nonnegative on scalar real matrices. Consequently, no such multiplier yields a coefficientwise trace-nonnegative certificate for the full weighted sextic inequality.

**Proof.** Let \(d=\deg_a M\), and write
\[
M(a,b,c)=a^dm_d(b,c)+\text{terms of smaller degree in }a,
\qquad m_d\ne0.
\]
By (4), the coefficient of \(a^{d+11}\) in \(Mq_0\) vanishes. By (5),
\[
[a^{d+11}]Mq_1=m_d(b,c)L(b,c)\ne0,
\]
because \(\mathbb R[b,c]\) has no zero divisors. Choose a monomial \(b^jc^k\) with nonzero coefficient in this product, and define
\[
f(x)=[a^{d+11}b^jc^k]M(a,b,c)q(a,b,c;x).
\]
Then \(f(0)=0\) and \(f'(0)\ne0\). The real polynomial \(f\) therefore changes sign across zero and is negative on one sufficiently small one-sided interval. This is a scalar evaluation of a coefficient polynomial of \(MQ\), proving the assertion. \(\square\)

The theorem applies in particular to every multiplier with nonnegative coefficients, every Pólya power \(W^r\), and every positive polynomial multiplier. It is an obstruction to this coefficientwise certificate architecture, not to trace-SOS arguments whose weight-dependent terms retain cancellations between different weight monomials.

The usual ordered-weight sectors do not avoid the obstruction. In the sector \(a\ge b\ge c\ge0\), substitute \(a=u+v+c\), \(b=v+c\). The constant term still has degree at most ten in \(u\), whereas the linear term has degree eleven with leading coefficient \(L(v+c,c)\ne0\). The same proof applies to every nonzero polynomial multiplier in \(u,v,c\). Permuting labels gives the corresponding statement in every ordered sector.

## 4. A fixed obstructing coefficient for every Pólya power

For \(M=W^r\), where \(r\) is any nonnegative integer, define
\[
f_r(x)=[a^{r+11}b^5c^5]W^r q(a,b,c;x).
\]
The leading coefficient of \(W^r\) as a polynomial in \(a\) is one. Equations (4) and (5) therefore imply, for every \(r\ge0\),
\[
\boxed{f_r(0)=0,\qquad f_r'(0)=1500.}\tag{6}
\]
Indeed,
\[
[b^5c^5]L
=6\binom{10}{5}-6-6
=1512-12=1500.
\]
Thus every \(f_r\) is negative for sufficiently small negative \(x\). This argument proves the assertion simultaneously for all \(r\), without testing a finite range of multiplier degrees.

For a concrete example at \(r=0\), the coefficient is
\[
f_0(x)=1500x+17250x^2+30000x^3-43500x^4-79500x^5+74250x^6,
\]
which is strictly negative at \(x=-1/100\). The full sum \(Q(a,b,c;x,1,1)\) for positive weights is not asserted to be negative.

## 5. The same obstruction at every even power at least four

The argument is not specific to the sixth power. For any even integer \(p\ge4\), define \(R_p=(a+b)^{p-1}(a+c)^{p-1}(b+c)^{p-1}\), and define \(Q_p\) by replacing every exponent six in (1) by \(p\) and every exponent five by \(p-1\). This is the degree-\(4p-3\) cleared polynomial for the full weighted \(p\)-power gap.

For \(q_p=Q_p(a,b,c;x,1,1)\), the identical cancellation and differentiation give
\[
\deg_a q_p(a,b,c;0)\le2p-2,
\]
and
\[
[a^{2p-1}]\partial_xq_p(a,b,c;0)
=p(b+c)^{p-1}\bigl[(b+c)^{p-1}-b^{p-1}-c^{p-1}\bigr]\ne0.
\]
The proof of the theorem therefore applies unchanged to every nonzero polynomial weight multiplier and to the ordered sectors. More explicitly, for every \(r\ge0\), the scalar coefficient
\[
g_{p,r}(x)=[a^{r+2p-1}b^{p-1}c^{p-1}]W^r q_p(a,b,c;x)
\]
satisfies
\[
g_{p,r}(0)=0,\qquad
g_{p,r}'(0)=p\left[\binom{2p-2}{p-1}-2\right]>0.
\]
This gives 72 at \(p=4\) and 1500 at \(p=6\). At \(p=2\) the displayed leading coefficient vanishes, so this obstruction does not apply. These formulas follow symbolically from the displayed powers for arbitrary \(p\); no finite range of exponent tests is used to infer them.

## 6. Exact replay and scope

Run

```sh
python3 problems/schatten-hlawka/sims/check-weighted-popoviciu-multiplier-obstruction-agent45.py
```

The standalone standard-library checker expands (1), verifies the collapsed identity (2), extracts the exact constant and linear terms, verifies the two leading-degree identities (4)–(5), and checks the coefficient 1500 and the explicit negative value of \(f_0\). The all-degree conclusion is the algebraic theorem above; it does not depend on a finite search over \(r\) or numerical feasibility.

The full weighted \(\lambda=1\) matrix inequality remains open here. No original-problem solution count is changed by this obstruction.
