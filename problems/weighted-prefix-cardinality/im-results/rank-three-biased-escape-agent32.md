# Biased branch-kernel escape bounds and sharp ranks one through three

Agent 32, 14 December 2026. **Author-level analytic theorem.** The proof below applies to arbitrary finite cores, with no bound on their number of states. It strengthens the general rank gap at every rank for a biased alphabet, and is sharp at ranks one, two, and three. The exact junction enumeration is independent finite support for the analytic rank-three argument; the theorem does not rely on a numerical search. This is a graph-theoretic companion to the weighted coding problem, not a resolution of its unrestricted linear-overhead question.

## 1. Statement and sharpness

Let a finite directed graph on \(N\ge1\) vertices have two labels \(a,b\). For each label, both the outgoing and incoming degree are at most one. Edges with different labels are counted separately even if their endpoints agree, and loops are permitted. Assume that the graph is strongly connected, every vertex has an outgoing edge, and at least one of the \(2N\) possible outgoing label transitions is absent. Write

\[
r=E-N+1,
\qquad p\in[1/2,1),\quad q=1-p.
\]

At a step, choose \(a\) with probability \(p\) and \(b\) with probability \(q\); an absent transition kills the walk. Fix a root \(o\). Let \(g_o\) be the probability of being killed before the first positive-time return to \(o\). If \(P=pA+qB\) is the substochastic transition matrix, then

\[
g_o=\frac1{[(I-P)^{-1}]_{oo}}.
\]

**Theorem.** At every rank \(r\ge2\) and every order \(N\),

\[
\boxed{\displaystyle g_o\ge\frac{pq}{1+p(r-2)}
=\frac{q}{r-2+1/p}.}
\tag{1.1}
\]

For \(p=1/2\), this is \(g_o\ge1/(2r)\). For \(p>1/2\), it strictly improves \(q/r\) at every \(r\ge2\), while retaining the same large-rank leading constant. The following more precise low-rank bounds hold at every order \(N\):

\[
\begin{array}{c|c}
r&g_o\text{ is at least}\\\hline
1&1-p^N\\
2&q-q^2p^{N-2}\quad(N\ge2)\\
3&\displaystyle\frac{pq}{1+p}.
\end{array}
\]

The rank-one and rank-two expressions are the exact minima at the specified order. In particular the sharp order-free minima for \(r=1,2,3\) are respectively

\[
q,\qquad pq,\qquad \frac{pq}{1+p}.
\]

For \(r=1\), use an all-\(a\) directed \(N\)-cycle. For \(r=2\), use an \(a\)-loop at the root and a second directed cycle of length \(N\) whose first and last edges have label \(b\), and whose other edges have label \(a\). For \(N=2\), that second cycle is a \(b\)-transposition.

For \(r=3\), the sharp three-vertex example has

\[
A:\quad 0\mapsto0,\;1\mapsto2,\;2\mapsto1,
\qquad
B:\quad 0\mapsto1,\;1\mapsto0,
\]

with \(B(2)\) absent and root \(0\). Eliminating vertex \(2\) gives

\[
T=\begin{pmatrix}p&q\\q&p^2\end{pmatrix},
\qquad
g_0=\frac{\det(I-T)}{1-p^2}
=\frac{pq^2}{q(1+p)}=\frac{pq}{1+p}.
\]

Interchanging labels extends the rank-three statement to every \(p\in(0,1)\), in the symmetric form \(g_o\ge pq/(1+\max(p,q))\).

## 1A. Consequence for uniquely decipherable sources

Let \(C\) be a nonempty finite uniquely decipherable code over \(\{a,b\}\), and suppose its generated free subgroup \(H=\langle C\rangle\) has infinite index. Its positive folded core is a graph of the kind above, with \(r=\operatorname{rank}(H)\le |C|\). Write

\[
\delta_p(C)=1-\sum_{w\in C}p^{|w|_a}q^{|w|_b}.
\]

The first-return-token lemma in [the subgroup rank-gap companion](subgroup-kraft-gap-agent32.md#4-transfer-from-first-return-mass-to-an-arbitrary-ud-source) gives \(\delta_p(C)\ge g_o\): tokenizing every source word at successive root returns preserves unique decipherability, and weighted Kraft on the token alphabet bounds the total source mass by the first-return mass. Thus (1.1) yields, for \(r\ge2\),

\[
\boxed{\displaystyle \delta_p(C)\ge\frac{pq}{1+p(r-2)}.}
\tag{1.2}
\]

At the project's bias \(p=2/3\), this is

\[
\delta_{2/3}(C)\ge\frac{2}{6r-3},
\qquad
\delta_{2/3}(C)\ge\frac{2}{15}\quad\text{when }r=3.
\]

The rank-three constant is sharp for first-return mass by the displayed three-state graph. The corresponding sharp source-gap infimum follows from its finite first-return truncations, as in the same companion's sharpness construction. The infinite-index hypothesis is essential; the statement does not apply to a finite covering core.

## 2. First-hit elimination preserves double substochasticity

Because each label is a partial injection, \(P\) has both row sums and column sums at most one. A finite strongly connected substochastic matrix with at least one defective row has spectral radius less than one: from each state a positive-probability finite path reaches a defective row, so a uniformly positive killing probability occurs in a bounded number of steps. Thus \(G=(I-P)^{-1}=\sum_{k\ge0}P^k\) exists and is nonnegative. The renewal decomposition at \(o\) gives \(G_{oo}=1/(1-R_o)\), where \(R_o\) is the first-return probability, proving the displayed formula for \(g_o\).

Let \(U\) be any selected set of vertices and \(R\) its complement, and partition

\[
P=\begin{pmatrix}A&B\\C&D\end{pmatrix}.
\]

When \(I-D\) is invertible, put \(F=(I-D)^{-1}\) and

\[
T=A+BFC.
\]

This is the transition matrix of first visits to \(U\), with killing allowed before the next visit. The \(U\times U\) block of \((I-P)^{-1}\) equals \((I-T)^{-1}\), by the ordinary block elimination identity or by concatenating first-hit paths.

The row inequalities \(C\mathbf1+D\mathbf1\le\mathbf1\) imply \(FC\mathbf1\le\mathbf1\), so \(T\mathbf1\le\mathbf1\). For columns,

\[
\mathbf1_U^TB+\mathbf1_R^TD\le\mathbf1_R^T
\quad\Longrightarrow\quad
\mathbf1_U^TBF\le\mathbf1_R^T,
\]

and therefore

\[
\mathbf1_U^TT
\le\mathbf1_U^TA+\mathbf1_R^TC
\le\mathbf1_U^T.
\tag{2.1}
\]

In particular \(T\) is doubly substochastic. More precisely, the missing incoming mass at any vertex in \(U\) cannot decrease under this elimination: its column defect in \(T\) is at least its original column defect in \(P\).

## 3. Branch states and the total first-hit deficit

Strong connectivity gives indegree and outdegree at least one at every vertex. Since both are at most two,

\[
\#\{v:\deg^+(v)=2\}=\#\{v:\deg^-(v)=2\}=r-1.
\tag{3.1}
\]

If the root has only one outgoing edge, it is killed immediately with probability at least \(q\). Such a root already satisfies the claimed bounds at every rank. We may therefore take the root in the set \(U\) of all outdegree-two vertices. Every vertex outside \(U\) has one outgoing edge, of weight at most \(p<1\); consequently the eliminated block \(D\) has row sums at most \(p\), so its inverse series is immediate.

Suppose \(U\) is nonempty. The total deficit of the first-hit kernel satisfies

\[
\delta:=|U|-\sum_{i,j\in U}T_{ij}\ge pq.
\tag{3.2}
\]

Here is a proof covering every order and every possible chain arrangement. If one vertex of \(U\) has indegree one, its missing incoming label has weight at least \(q\). By (2.1), its column defect in \(T\) is at least \(q\), and hence \(\delta\ge q\ge pq\).

Otherwise every vertex of \(U\) has indegree two. Equation (3.1) then says that every vertex outside \(U\) has indegree and outdegree one. Strong connectivity excludes a separate directed cycle of those vertices. They therefore form internally disjoint directed chains pairing the outgoing ports of \(U\) with its incoming ports. There are exactly \(|U|\) ports of each label at either end.

For a chain with initial label \(\sigma\), terminal label \(\tau\), and survival probability \(W\), its contribution to \(\delta\) is \(w_\sigma-W\), where \(w_a=p,w_b=q\). If the end labels differ then \(W\le pq\). The counts of \(a\)-to-\(b\) and \(b\)-to-\(a\) chains agree, because the two label inventories at the endpoints agree. If any mismatch occurs, one chain of each type gives total loss at least

\[
(p-pq)+(q-pq)=p^2+q^2\ge pq.
\]

If all end labels agree, at least one chain has length at least two: otherwise there are no vertices outside \(U\), all vertices have both outgoing transitions, and the graph is not killed. That chain has \(W\le w_\sigma^2\), so its loss is at least \(w_\sigma-w_\sigma^2=pq\). This proves (3.2).

When \(|U|\ge2\), we also have

\[
T_{ii}\le p\quad(i\in U).
\tag{3.3}
\]

Indeed, after either of the two label choices at \(i\), the walk follows a unique sequence of unary vertices until reaching its next vertex of \(U\), conditional on survival. If both choices next reached \(i\), no other branch vertex would be reachable from \(i\), contradicting strong connectivity. Thus at most one initial label choice contributes to a self-return before hitting another branch vertex, and its total weight is at most \(p\).

## 4. A cut-energy proof at every rank

Let \(m=|U|=r-1\), and let \(T\) be the first-hit kernel from Section 3. For each nonempty proper subset \(S\) of its states,

\[
C(S):=|S|-\sum_{i,j\in S}T_{ij}\ge q.
\tag{4.1}
\]

Indeed, strong connectivity of the original graph makes the first-hit branch graph strongly connected. There is an outgoing chain starting in \(S\) whose next branch endpoint lies outside \(S\). Its initial label has weight at least \(q\). In the row defect relative to \(S\), this entire initial weight is lost: the walk either dies along that chain or reaches a branch outside \(S\). The other outgoing label contributes at most its initial weight to returns to \(S\). Thus one row alone contributes at least \(q\) to \(C(S)\).

For distinct branch states \(i,j\), put \(c_{ij}=(T_{ij}+T_{ji})/2\). Put

\[
\kappa_i=1-\frac12\left(\sum_jT_{ij}+\sum_jT_{ji}\right)\ge0,
\]

using double substochasticity. Interpret \(\kappa_i\) as the conductance from \(i\) to a cemetery of potential zero. For every real vector \(h\),

\[
h^T(I-T)h
=\sum_{i<j}c_{ij}(h_i-h_j)^2+\sum_i\kappa_i h_i^2.
\tag{4.2}
\]

The conductance of the boundary of \(S\), including its cemetery edges, is exactly \(C(S)\). For all branch states together it is \(C(U)=\delta\ge pq\), by (3.2).

Take \(h_o=1\) and let \(h_i\) be the probability of hitting \(o\) before killing when started at another branch state. Then \(0\le h_i\le1\), the nonroot coordinates satisfy \(h_i=(Th)_i\), and the root residual is \(1-(Th)_o=g_o\). Therefore the left side of (4.2) is \(g_o\).

Sort the \(m\) ordinary potentials as \(1=h_1\ge h_2\ge\cdots\ge h_m\ge0\), and set \(h_{m+1}=0\), \(d_i=h_i-h_{i+1}\). Thus \(d_i\ge0\) and \(\sum_i d_i=1\). An edge spanning several of these gaps contributes the square of their sum; dropping its nonnegative cross terms and collecting each gap's boundary conductance gives

\[
g_o\ge\sum_{i=1}^{m-1}q d_i^2+\delta d_m^2.
\]

Weighted Cauchy--Schwarz yields

\[
g_o\ge\frac1{(m-1)/q+1/\delta}
\ge\frac1{(m-1)/q+1/(pq)}
=\frac{pq}{1+p(r-2)}.
\]

The proof includes \(m=1\), where the first sum is empty. A unary root satisfies the stronger \(g_o\ge q\). This completes the all-rank proof and, in particular, gives the rank-three value \(pq/(1+p)\).

## 4A. A second, two-state proof for rank three

**Lemma.** Let

\[
T=\begin{pmatrix}a&b\\c&d\end{pmatrix}
\]

be a nonnegative doubly substochastic matrix with spectral radius less than one. Put

\[
x=1-a,\quad y=1-d,\quad z=\min(x,y),\quad
\delta=x+y-b-c>0.
\]

Then

\[
\frac{\det(I-T)}{y}\ge\frac{z\delta}{z+\delta}.
\tag{4.3}
\]

The row and column conditions imply \(0\le b,c\le z\). Set \(u=z-b\), \(v=z-c\), and \(t=|x-y|\), so \(u,v\in[0,z]\), \(t\ge0\), and

\[
\delta=t+u+v,\qquad
\det(I-T)=z\delta-uv.
\]

The determinant is positive, while \(y\le z+t\). It suffices to compare \((z\delta-uv)/(z+t)\) with \(z\delta/(z+\delta)\). After multiplication by their positive denominators, the difference equals

\[
\begin{aligned}
&(z\delta-uv)(z+\delta)-z\delta(z+t)\\
&\quad=t\,[z(u+v)-uv]
+u^2(z-v)+v^2(z-u)+zuv\ge0.
\end{aligned}
\]

Every term is nonnegative. In particular \(z(u+v)-uv=zu+v(z-u)\ge0\). This proves the lemma.

For rank three, \(|U|=2\). Apply (3.2) and (3.3): \(z\ge q\) and \(\delta\ge pq\). The function \(z\delta/(z+\delta)\) increases in each positive argument. Equation (4.3) and the first-hit identity therefore give

\[
g_o=\frac{\det(I-T)}{1-T_{11}}
\ge\frac{q\,pq}{q+pq}
=\frac{pq}{1+p}.
\]

This is the promised analytic all-order, all-bias rank-three proof.

## 5. Exact rank-one and rank-two minima at fixed order

For rank one, every vertex has indegree and outdegree one. Strong connectivity makes the graph one directed cycle. Its only possible first return traverses all \(N\) edges, so its probability is at most \(p^N\); equality is attained by labeling every edge \(a\).

For rank two, let \(b\) be the unique outdegree-two vertex and \(c\) the unique indegree-two vertex. A unary root has \(g_o\ge q\), which is at least the stated bound. Take the root to be \(b\).

If \(b\ne c\), the graph consists of two internally disjoint paths from \(b\) to \(c\) and a nonempty common return path from \(c\) to \(b\). Their shape follows by following the two outgoing paths from \(b\): they cannot merge before the only indegree-two vertex, and the common outgoing path from \(c\) must return to \(b\) by strong connectivity. The return path has survival probability at most \(p\), whereas the total probability of reaching \(c\) is at most one. Thus \(g_b\ge q\).

If \(b=c\), the graph is a directed figure-eight, with cycle lengths \(\ell_1+\ell_2=N+1\). The first edges of its cycles have different labels, and so do the last edges. If both cycles have length at least two, their total return weight is at most either \(p^2+q^2\) or \(2pq\), according to how the endpoint labels pair. Both expressions are at most \(p\) for \(p\ge1/2\), so again \(g_b\ge q\).

It remains that one cycle is a loop. If it is the \(a\)-loop, the other cycle begins and ends with \(b\), and its intermediate \(N-2\) edges have total weight at most \(p^{N-2}\). The return probability is at most \(p+q^2p^{N-2}\). If the loop has label \(b\), the return probability is at most \(q+p^N\); this is no larger, because

\[
p+q^2p^{N-2}-q-p^N
=(p-q)(1-p^{N-2})\ge0.
\]

The example in Section 1 attains \(p+q^2p^{N-2}\), proving the exact minimum.

## 6. General junction compression, including the last killing transition

The following finite reduction is useful beyond rank three, although it is not needed for the analytic proof above. For \(r\ge2\), let \(S\) be the union of the indegree-two and outdegree-two vertices. It has at most \(2(r-1)\) vertices. Every other vertex has indegree and outdegree one, and strong connectivity decomposes all edges into maximal directed chains between vertices of \(S\). Their number is

\[
|S|+(r-1)\le3(r-1).
\]

Keep the first and last label of each chain. A same-label chain can be replaced by one edge of that label; a different-label chain can be replaced by two edges carrying those labels, with a new unary intermediate vertex. This preserves incoming and outgoing label injectivity. It also preserves strong connectivity and \(E-N+1\): shortening a chain deletes equally many edges and vertices. Every replacement increases or preserves its survival probability, since all omitted edge weights lie in \((0,1)\).

First-return weights on the embedded junction process are sums of nonnegative monomials in the chain survival probabilities. Increasing these probabilities therefore increases the return probability, and decreases \(g_o\), for a root in \(S\). A unary root is already covered by \(g_o\ge q\).

There is one essential saturation exception. If all retained junctions have both degrees two and all compressed chains have matching end labels, the compression could remove the last killed vertex. In this case keep one originally nontrivial same-label chain as two equal-label edges. Its original survival probability is at most the new \(w_\sigma^2\), and the retained unary vertex has a missing transition. There are then exactly \(r-1\) junctions and one retained unary vertex, so the order is \(r\).

Otherwise at most one unary vertex per chain remains. In every case one obtains a valid killed graph of the same rank and no larger escape probability, with

\[
N'\le5(r-1).
\]

This is a finite reduction for fixed rank. It does not prove a formula at unrestricted rank.

## 7. Exact finite support and reproducibility

The exact checker [rank_three_escape.py](../sims/rank_three_escape.py) independently enumerates every rank-three junction kernel. If the two outdegree-two and two indegree-two sets overlap in \(t=2,1,0\) vertices, the junction counts are \(2,3,4\), and the outgoing/incoming port inventories have \(4,5,6\) entries. Matching the ports and choosing the single incoming or outgoing labels gives respectively

\[
24,\quad4\cdot5!=480,\quad16\cdot6!=11520
\]

raw kernels. Strong connectivity leaves 20, 176, and 2,176 port pairings. Retaining one same-label chain in each saturated case yields 29, 176, and 2,176 killed kernels. The two possible branch roots give 4,762 root cases.

For each exact polynomial matrix \(I-T\), the checker forms

\[
L(p)=(1+p)\det(I-T)-p(1-p)\operatorname{cof}_{oo}(I-T).
\]

There are 655 distinct integer coefficient polynomials of degree at most nine. One is identically zero, occurring in the two label-respecting presentations of the sharp three-vertex example. The other 654 become polynomials with strictly positive rational Bernstein coefficients on the whole interval after substituting \(p=(1+t)/2\), removing the explicit nonnegative endpoint factors \(t^u(1-t)^v\), and dividing by positive integer content. All 4,644 coefficients are positive; their minimum is 1. No interval subdivision, floating-point calculation, heuristic root test, or unchecked residual is used.

The deterministic output is [rank_three_escape_certificate.json](rank_three_escape_certificate.json); the independent catalog check is implemented in [verify_rank_three_escape.py](../sims/verify_rank_three_escape.py), with its recorded result in [rank_three_escape_verification.txt](rank_three_escape_verification.txt). From the repository root, run

```bash
python sims/rank_three_escape.py --output im-results/rank_three_escape_certificate.json
python sims/verify_rank_three_escape.py im-results/rank_three_escape_certificate.json
```

The separate verifier reconstructs the certificate transformations and Bernstein polynomials, and checks determinant/cofactor evaluations from the stored matrices with rational Gaussian elimination rather than the generator's Leibniz determinant expansion. Its precise scope is recorded in its output; it is a separate implementation within the same invocation, not an independent persistent-identity review.

The certificate has SHA-256 `730e7078fd6e4150a46f703cd699224013c048713835644f7aa46bd6c41b593d`. Its 4,762 root cases are exhaustive after the rank-three junction reduction, so their scope is arbitrary core order at rank three. They make no claim at larger rank.

## 8. Remaining question

The alternating bidirectional path with an endpoint loop attains

\[
g_o=\frac{2pq}{r+(p-q)\mathbf1_{r\text{ odd}}}
\qquad(p\ge q)
\]

for every rank \(r\). The present theorem proves that this is the global minimum only for \(r\le3\). Its universal optimality for \(r\ge4\) remains a conjecture. The formula without the odd-rank correction is false already at rank one and rank three. No original coding solution or solution-count increment follows from this companion alone.
