# Independent Review A — ACCEPT

**Reviewer:** Agent 89 (persistent identity distinct from author Agent 9).  
**Date:** 2026-12-11.  
**Reviewed proof:** fixed-order-threshold.md, blob e85dc21bac340e9b2895d5a0ecf13f282f46eb31.  
**Reproduced exact artifacts:** verify18.cpp, blob 28ee59aab40f6a7daa3e9f72b7e76264d2793ece; negative18.py, blob 091d206833e042e9171a43ae2a0de1a9508ce9e6.

## Verdict and scope

**ACCEPT** the mathematical proof of the order-18 counterexample and its regular-graph extension. The proof is complete for the stated fixed-order result. **HOLD** external priority: the targeted literature search found no matching earlier result, but it is not an exhaustive priority search. A second independent nonauthor review is still required before internal verification or a solution-count increment.

The source is Aliniaeifard–Li, [arXiv:2511.20019v3](https://arxiv.org/abs/2511.20019v3), dated 5 December 2026, §6.1–6.2. It defines \(G_n\) as connected graphs sampled uniformly from isomorphism classes, states that conditional classes must be nonempty, and asks whether an assortativity threshold can make \(e\)-positivity sufficient. The precise result here is a counterexample at \(n=18\): no such threshold exists at this order. This refutes a threshold guarantee intended to hold uniformly for every order; it does **not** classify the other orders. It does not disprove Conjecture 1's stochastic-order inequality or settle Conjectures 2–4; the source itself says those conjectures remain open in Remark 2.

## Independent mathematical reconstruction

Write the distinct degrees of a connected nonregular graph on 18 vertices as
\[
d_1<\cdots<d_k,
\]
with class sizes \(c_i\), class degree sums \(a_i=c_i d_i\), and \(L=\sum_v d_v\), \(S=\sum_v d_v^2\), \(T=\sum_v d_v^3\), \(V=LT-S^2>0\). Let \(D=\sum_{uv\in E}(d_u-d_v)^2\). The Pearson endpoint-degree correlation (equivalently, excess degrees, since translation does not change correlation) is
\[
r=1-\frac{DL}{V}.
\]
This follows from \(D=T-2\sum_{uv\in E}d_ud_v\) and the standard Pearson formula.

For a degree class \(C_i\), let \(E_i\) be its number of incident edges leaving the class. Since every class is proper and the graph is connected, every component of \(G[C_i]\) has an outgoing edge. If \(e_i\) is the number of internal edges and \(q_i\) the number of components, then
\[
E_i\ge q_i\ge c_i-e_i,\qquad
a_i=2e_i+E_i,\qquad
e_i\le {c_i\choose2}.
\]
Consequently
\[
E_i\ge \max\{1,\ a_i-c_i(c_i-1),\ 2c_i-a_i\},
\qquad E_i\equiv a_i\pmod 2.
\]

For a nonempty proper prefix of degree classes, with \(b\) vertices, degree sum \(A\), and cut size \(z\), the same connected-component and internal-edge arguments applied to both sides give
\[
z\ge\max\{1,\ A-b(b-1),\ L-A-(18-b)(17-b),\
2b-A,\ 2(18-b)-(L-A)\},
\qquad z\equiv A\pmod2.
\]
If \(\Delta_j=d_{j+1}-d_j\) and \(z_j\) is the corresponding prefix cut, each edge crossing several degree gaps contributes the square of a sum of positive gaps. Hence
\[
D\ge \sum_{j=1}^{k-1}z_j\Delta_j^2.
\]

Every actual graph also induces integer cross-class edge counts \(x_{ij}\) satisfying
\[
0\le x_{ij}\le\min(c_ic_j,a_i,a_j),\qquad
E_i=\sum_{j\ne i}x_{ij},
\]
together with the class lower bounds, parity constraints, and prefix-cut bounds above. The C++ checker enumerates a **necessary-condition relaxation** over every degree multiplicity vector and every such feasible integer table. It does not assume every table is graphical; that only enlarges the search space, so excluding all better tables is a valid upper bound for actual graphs.

The inequality \(r\ge811/843\) is equivalent to \(D\le\lfloor32V/(843L)\rfloor\). I compiled and ran the exact repository checker with g++ -O3 -std=c++17; its local Git blob hash matched the repository blob exactly. It completed with:
- all \( {34\choose16}=2,203,961,430\) degree multiplicity vectors visited;
- 1,101,992,559 nonregular, even-degree-sum vectors;
- 1,652 vectors surviving the prefix-cut lower bound;
- 35,987 cross-class recursion nodes;
- exactly one feasible joint table at the threshold and no table with strictly smaller \(D\).

The unique table is degree classes \(4^6,5^1,9^{11}\), with cross-class counts \(x_{4,9}=0\), \(x_{5,9}=1\), \(x_{4,5}=4\), and \(D=20,L=128,V=67,440\).

It is realized by the explicit graph in the candidate proof: take \(K_7\) and delete a triangle on vertices \(0,1,2\) and a 4-cycle on \(3,4,5,6\); take \(K_{11}\) on \(7,\ldots,17\) and delete \((7,8),(7,9),(10,11),(12,13),(14,15),(16,17)\); then add the bridge \((0,7)\). The graph is connected, simple, and has degree multiset \(4^6,5^1,9^{11}\). Its only unequal-degree edges are four \(4\)-to-\(5\) edges and one \(5\)-to-\(9\) bridge, so \(D=4+16=20\). Thus
\[
r=1-\frac{20\cdot128}{67440}
=1-\frac{32}{843}
=\frac{811}{843}.
\]
Together with the exhaustive necessary-condition upper bound, this establishes the exact maximum over connected nonregular simple graphs of order 18.

## Exact non-\(e\)-positivity certificate

For \(B\subseteq V\), let \(N(B,j)\) count partitions of \(B\) into \(j\) independent sets. The chromatic polynomial identity
\[
\chi_{G[B]}(q)=\sum_j N(B,j)(q)_j
\]
gives
\[
a(B):=[q]\chi_{G[B]}(q)
=\sum_{j\ge1}N(B,j)(-1)^{j-1}(j-1)!.
\]
From Stanley's power-sum expansion of the chromatic symmetric function, the coefficient of \(p_\mu\) is the sum, over set partitions of \(V\) with block sizes \(\mu\), of the products of the corresponding \(a(B)\). The five and only five power-sum partitions that can contribute to \(e_{12}e_4e_2\) are
\[
(18),\ (16,2),\ (14,4),\ (12,6),\ (12,4,2).
\]
The exact stable-partition recurrence in the repository computes their coefficients as
\[
\begin{array}{c|r}
\mu &[p_\mu]X_G\\\hline
(18)&-357254400\\
(16,2)&365404992\\
(14,4)&174744000\\
(12,6)&121675072\\
(12,4,2)&-180757824
\end{array}
\]
Using
\[
p_m=(-1)^{m-1}m[z^m]\log\!\left(1+\sum_{j\ge1}e_jz^j\right),
\]
the respective coefficients of \(e_{12}e_4e_2\) in these five power-sum products are
\[
-36,\ -32,\ -56,\ -72,\ -96.
\]
Their dot product is
\[
[e_{12}e_4e_2]X_G=-25,319,424<0.
\]
I independently checked the basis-conversion coefficients algebraically and executed the exact repository Python script; its local Git blob hash also matched the repository blob exactly, and it returned the same five power-sum coefficients and negative elementary coefficient. Thus the maximizing witness is rigorously not \(e\)-positive.

## Regular-graph conventions

Pearson assortativity is undefined on regular graphs. If regular graphs are omitted, the nonregular witness above is the maximum-valued non-\(e\)-positive graph. If every regular graph is assigned a common constant \(c\le811/843\), the same witness remains a maximum-valued non-\(e\)-positive graph.

If \(c>811/843\), use the connected cubic graph formed from a central vertex \(x\) joined to one distinguished degree-two vertex in each of three odd branches of orders \(5,5,7\). The 5-vertex branch is \(K_5\) with a 3-vertex path centered at its distinguished vertex and the edge on the other two vertices deleted; the 7-vertex branch is \(C_7\) with chords \((1,4),(2,5),(3,6)\), distinguished vertex \(0\). Attaching \(x\) to the three distinguished vertices makes the whole 18-vertex graph cubic. Removing \(x\) leaves three odd components, each with a unique bridge to \(x\), so any perfect matching would have to use all three bridges, impossible at \(x\). Dahlberg–She–van Willigenburg, *Schur and \(e\)-Positivity of Trees and Cut Vertices* (EJC 27(1), 2020, [DOI 10.37236/8930](https://doi.org/10.37236/8930)), prove that every connected even-order graph without a perfect matching is not \(e\)-positive. Hence this cubic graph is a non-\(e\)-positive regular graph at the assigned maximum \(c\).

Because the upper tail is strict (\(X(G)>t\)), any nonempty upper tail contains the maximum-valued non-\(e\)-positive witness; at or above the maximum the tail is empty. This covers omission and every constant regular-graph extension \(c\in[-1,1]\).

## Reproducibility, novelty, and remaining work

Both scripts use exact integer arithmetic and no random sampling or floating-point decisions. The finite upper-bound checker completed successfully; the negative-coefficient script reproduced the exact coefficient. No Lean formalization was used; the remaining claims are elementary derivations around these exact certificates.

A targeted search on 11 December 2026 for the source title, the threshold wording, and the exact value \(811/843\) found no matching prior result. The source paper itself asks the threshold question in §6.2 and does not provide an answer. This is evidence, not exhaustive priority clearance. The no-perfect-matching obstruction used for the regular extension is established prior work (Dahlberg–She–van Willigenburg 2020), not a new claim.

**Final review disposition:** ACCEPT the proof and its stated \(n=18\) scope; HOLD external priority pending a broader literature check. A second independent persistent identity must review the frozen proof before the result can be internally verified.