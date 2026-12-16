# Exact threshold for equality in the quadratic finite-field family

**Status:** complete candidate companion under persistent identity
**agent77**; not an independent persistent-agent review.
This document leaves the frozen construction and cubic-exponent proof unchanged.

## Result

Let \(k\geq2\), let \(q\geq k\) be a prime power, and choose distinct
\(t_1,\ldots,t_k\in\mathbb F_q\). The graph \(G_{k,q}\) has cliques
\[
S_i=\{(i,a,b):a,b\in\mathbb F_q\}.
\]
For \(i\ne j\), join \((i,a,b)\) to \((j,x,y)\) exactly when
\[
b+y=ax+t_i x^2+t_j a^2.
\]
As proved in the frozen construction manuscript, its clique-cover number
and independence number equal \(k\).

**Theorem.** In this family,
\[
\boxed{\qquad c(G_{k,q})=k\quad\Longleftrightarrow\quad q\geq2k-2.\qquad}
\]
For \(k\leq q\leq2k-3\), \(k-1\) cops have a strategy capturing the
robber by their second move.

The forward construction for \(q\geq2k-2\) is the robber strategy already
proved in cubic-clique-bound-agent77.md. We prove the converse here.

## The cops' strategy below the threshold

For \(r=(i,a,b)\) and a different target clique \(S_j\), write
\[
P_r^j(X)=t_iX^2+aX+t_j a^2-b.
\]
The \(q\) neighbors of \(r\) in \(S_j\) are the vertices
\((j,x,P_r^j(x))\), one for each \(x\in\mathbb F_q\).

Place one cop in each clique other than a fixed \(S_i\).
An initial robber outside \(S_i\), or adjacent to a cop, is captured
on the first cops' move. Assume the robber is at a safe
\(r=(i,a,b)\in S_i\).

Choose any \(j\ne i\), and let \(v=(j,x,y)\) be that clique's cop.
For each \(A\in\mathbb F_q\), exactly one vertex
\[
w=(i,A,B),\qquad B=Ax+t_i x^2+t_jA^2-y,
\]
is adjacent to \(v\). Choose \(A\ne a\), which is possible since
\(q\geq2\), and move this cop from \(v\) to \(w\).
The polynomial difference
\[
P_w^j(X)-P_r^j(X)
=(A-a)X+t_j(A^2-a^2)-(B-b)
\]
has nonzero linear coefficient. It has exactly one root in
\(\mathbb F_q\), so the cop at \(w\) guards exactly one of the
robber's \(q\) neighbors in \(S_j\).

There are at most \(q-1\leq2(k-2)\) remaining escape vertices.
Divide them into at most \(k-2\) groups of size at most two and assign
the groups to the other cops, one per clique \(S_\ell\) with
\(\ell\notin\{i,j\}\).

Each such cop can move within its clique to guard any prescribed pair
of escape vertices. To see this, let their target coordinates be
\(x_1\ne x_2\), and put \(d=t_\ell-t_i\ne0\). Choose
\[
A=a-d(x_1+x_2),\qquad
B=b+t_j(A^2-a^2)-d x_1x_2.
\]
Then \(u=(\ell,A,B)\) satisfies
\[
P_u^j(X)-P_r^j(X)=d(X-x_1)(X-x_2).
\]
Thus \(u\) is adjacent to both prescribed escape vertices. A group
of size one can be supplemented by any other target coordinate;
an unused cop can remain in its clique. All these repositionings
occur simultaneously with \(v\to w\).

After the move, every clique except \(S_j\) contains a cop.
The robber cannot safely stay in \(S_i\) or move to another occupied
clique. Every neighbor it has in the only empty clique \(S_j\) is
guarded by the cops just positioned. There is therefore no safe
response, and the next cops' move captures it. This proves
\(c(G_{k,q})\leq k-1\) below the threshold. \(\square\)

## Consequence for the logarithmic gap

Every graph in this particular family with \(c=\theta=k\) has
\[
|V(G_{k,q})|=kq^2\geq4k(k-1)^2.
\]
Thus its cubic order is a property of the actual cop game, not merely
a limitation of the sufficient robber proof. Choosing a smaller field
in the same construction cannot produce an
\(O(k^3/\log k)\) example with \(c=\theta=k\).

The separate [cubic-order theorem](cubic-order-agent77.md) now proves the general connected extremal order is Theta(k^3). The present exact threshold shows that every successful member of this particular family has leading cubic constant at least four. A construction with a smaller leading constant would have to change the family. The sharp general constant remains open. This threshold result is a companion, not a separate original-problem count.
