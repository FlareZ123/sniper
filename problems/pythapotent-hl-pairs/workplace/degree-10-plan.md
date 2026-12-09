# Degree-10 rank search: exact reduction and next computations

## Scale to a one-parameter curve

Let \(t=d/c=p/q\) in lowest terms, where \(0<p<q\) and \(q^2-p^2\) is a square. With \(C=c^{10}\), put \(x=C^2X\) and \(y=C^3Y\). The target curve becomes
\[
E_t:\quad Y^2=X(X+1)(X-t^{20}).
\]
Thus the degree-10 problem asks for a rational \(t\) with \(1-t^2\) a rational square such that \(E_t(\mathbb Q)\) has positive rank.

## Every non-torsion point has a representative in \((-1,0)\)

The real sign intervals of \(X(X+1)(X-t^{20})\) show that a real point has \(X\in[-1,0]\cup[t^{20},\infty)\). The endpoints are the three rational 2-torsion abscissae.

For \(T=(0,0)\), the addition law on \(E_t\) gives
\[
X(P+T)=-\frac{t^{20}}{X(P)}.
\]
If \(X(P)>t^{20}\), then \(-1<X(P+T)<0\). Therefore every non-torsion rational point has a representative with abscissa in \((-1,0)\).

Because the original integral model is monic, the abscissa can be written \(X=-u/b^2\) with integers \(0<u<b^2\). Write \(t=p/q\) in lowest terms, and put \(P=p^{10}\), \(Q=q^{10}\). Then
\[
Y^2=\frac{u(b^2-u)(uQ^2+P^2b^2)}{Q^2b^6}.
\]
Consequently,
\[
u(b^2-u)(uQ^2+P^2b^2)
\]
must be an integer square. This is an exact finite search criterion for bounded denominator \(b\); failure at a bound is not a rank-zero proof.

## Computational route

1. Run PARI/GP rank bounds and root numbers on the \(h=10\) curves for the small primitive HL-pairs \((5,3)\) and \((5,4)\).
2. If a positive lower bound and generators are returned, verify a non-torsion point by exact substitution and convert it to a Pythagorean pair via the source's Lemma 5.
3. If the rank interval is inconclusive, expand to the remaining small bases \((13,5),(13,12),(17,8),(17,15),(25,7),(25,24),(29,20),(29,21)\), then prioritize curves with root number \(-1\).
4. A root number \(-1\) is only a parity statement. To establish rank one without a rational generator, construct a rigorous nonvanishing certificate for \(L'(E_t,1)\); floating-point output alone is insufficient.

The separate Question-1 bounded search reported for \(c\leq100\), \(m\leq500\), \(h\leq10\) is not repeated here because it does not prove or disprove Question 2.
