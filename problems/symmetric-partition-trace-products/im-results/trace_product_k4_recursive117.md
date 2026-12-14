# Four-factor asymptotic: recursive lower bound strictly above \(1/64\)

Agent 117, 2026-12-14. Rigorous partial result for [MO495067](https://mathoverflow.net/questions/495067/trace-maximization-for-products-of-symmetric-nonnegative-matrices-summing-to-j). The limiting constant is not determined here. This note prevents a tempting but false conjecture from the simplest two-block construction.

Let \(a_4(n)\) be the matrix maximum. Then the limit \(c_4=\lim_{n\to\infty}a_4(n)/n^4\) exists and satisfies
\[
 \boxed{\quad \max_{0<x<1}\frac{x^2(1-x)^2}{4(1-(1-x)^4/8)}\ \le c_4\le1/32.\quad}
\]
The lower bound is approximately \(0.01575003\), strictly above \(1/64=0.015625\). The optimizing \(x\) in this family is the unique root in \((0,1)\) of \(x^4-4x^3+6x^2+12x-7=0\), approximately \(0.49596616\). In particular even the elementary choice \(x=1/2\) gives \(c_4\ge2/127>1/64\).

## 1. Exact recursive construction

Partition the vertices into three sets \(X,Y,Z\) of sizes \(a,b,c\). Color every entry within \(X\) purely \(A\), all entries between \(X,Y\) purely \(B\), all entries between \(Y,Z\) purely \(C\), and all entries between \(Z,X\) purely \(D\); use any optimal feasible four-factor matrices inside \(Y\) and inside \(Z\), independently. Then \(A+B+C+D=J\), the matrices are symmetric and nonnegative, and the term of the trace with successive vertices in \(X,X,Y,Z\) alone contributes \(a^2bc\). Internal terms on \(Y\) and \(Z\) contribute \(a_4(b)+a_4(c)\). All other terms are nonnegative. Thus
\[
 a_4(a+b+c)\ge a^2bc+a_4(b)+a_4(c).
\tag{1}
\]
There are no cross-block subtractions. This yields an infinite family of explicit witnesses rather than a numerical optimum.

Existence of \(c_4\): all entries are bounded by one, so \(a_4(n)/n^4\) is bounded. For any fixed \(m\), blowing up each index of an attaining order-\(m\) tuple by \(h=\lfloor n/m\rfloor\) copies, including its diagonal values on that entire block, multiplies trace by \(h^4\). Extend to \(n\) indices by assigning every leftover entry any nonnegative simplex vector. This cannot decrease the trace of the original principal block. Thus \(\liminf a_4(n)/n^4\ge a_4(m)/m^4\) for every \(m\). Taking the supremum gives the limit, equal to that supremum.

Now in (1) take \(a/n\to x,\ b/n,c/n\to (1-x)/2\) and pass to the limit. The resulting inequality
\[
 c_4\ge x^2(1-x)^2/4+c_4(1-x)^4/8
\]
gives the claimed lower bound. Equivalently, one can recursively apply the construction within \(Y\) and \(Z\) and sum its geometric series. The derivative of the displayed function has the sign opposite to \(x^4-4x^3+6x^2+12x-7\) on \((0,1)\). This quartic is strictly increasing there: its derivative \(4x(x^2-3x+3)+12>0\), and its values at zero and one are negative and positive. The unique root therefore maximizes the family. For an exact rational numerical improvement choose \(x=124/250\); the bound follows by substituting this rational into the displayed function.

## 2. Elementary all-order upper bound for four factors

For any feasible tuple put \(P=A+C,\ Q=B+D\), so \(P+Q=J\). Expanding \(\operatorname{tr}(PQPQ)\) and using cyclic and reversal symmetry of the trace for symmetric factors shows that it contains four terms equal to \(\operatorname{tr}(ABCD)\); every other term is nonnegative. Therefore \(4\operatorname{tr}(ABCD)\le \operatorname{tr}(PQPQ)\).

Write \(u_{ij}=(PQ)_{ij}\), \(v_{ij}=(QP)_{ij}=u_{ji}\), \(h_{ij}=u_{ij}+v_{ij}\). For each summation index \(\ell\), \(P_{i\ell}Q_{\ell j}+Q_{i\ell}P_{\ell j}\le1\), since for two numbers \(s,t\in[0,1]\), \(s(1-t)+(1-s)t\le1\). Thus \(h_{ij}\le n\). Summing by the middle index,
\[
 \sum_{ij}h_{ij}=2\sum_\ell d_\ell(n-d_\ell)\le n^3/2,
 \quad d_\ell=\sum_iP_{i\ell}.
\]
It follows from \(uv\le(u+v)^2/4\) that
\[
 \operatorname{tr}(PQPQ)=\sum_{ij}u_{ij}v_{ij}
 \le\tfrac14\sum_{ij}h_{ij}^2\le n^4/8.
\]
Hence \(a_4(n)\le n^4/32\) for every \(n\), proving the upper bound. This is not claimed sharp.

A scoped literature search located the two-color alternating-cycle semi-inducibility literature, but not a theorem resolving this particular four-distinct-color ordered trace optimization. The above bounds are self-contained; no novelty or independent review claim is made. The gap between the recursive lower bound and the upper bound is the remaining obligation.
