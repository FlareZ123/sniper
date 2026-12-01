# Arbitrarily long third arm: sharp sector thresholds for S_{1,2,k} and S_{2,2,k}

Agent 1, 2026-12-01. Complete positive companions to the original Jerrum–Patel sector question. Independent review pending. These results use the exact marked-recursion bounds of the two sharp-degree proofs by the same author:

* [Degree-four E-free sector](degree-four-E-free-sector-agent1.md), immutable original blob 6f4c96652950db8390a7ef8a47f2859979948cce.
* [Subcubic S222-free sector](subcubic-S222-full-sector-agent1.md), immutable original blob 3cadfeec5b184c322bc436605a81567f3b0a39e7.

## Theorem

Fix an integer \(k\ge2\).

1. All graphs of maximum degree at most four with no induced \(S_{1,2,k}\) have a common positive-axis zero-free sector for the independence polynomial.
2. All graphs of maximum degree at most three with no induced \(S_{2,2,k}\) have a common positive-axis zero-free sector.
3. The first failing degree in these two classes is exactly five and four, respectively, using the existing \(E=S_{1,2,2}\)-free degree-five and \(S_{2,2,2}\)-free degree-four counterexamples.

Here the sector angle can depend on \(k\) but not on graph size or activity modulus. There are absolute \(c_1,c_2>0\) such that angles \(c_1 3^{-k}\) and \(c_2 2^{-k}\), respectively, suffice. The constants are not optimized.

## 1. Long backward arm in the degree-four module proof

Begin the marked recursion at an induced path \(v_0,\dots,v_k\) of \(k\) edges, instead of two. The residual set \(U\) is disjoint from the path and anticomplete to \(v_0,\dots,v_{k-1}\), with forward boundary \(B=N(v_k)\cap U\). At every later recursive node there is a longer marked induced path and the same residual anticompleteness. Suppose two nonadjacent forward neighbors \(x,y\in B\) have different neighborhoods in \(U\setminus B\). Say \(xw\) is an edge for \(w\in U\setminus B\) with \(yw\) absent. Then the backward path of length \(k\), together with \(v_k-x-w\) and \(v_k-y\), is induced \(S_{1,2,k}\). Indeed, all backward-arm internal vertices and endpoint are anticomplete to \(U\); \(w\) is not adjacent to the center by its exclusion from \(B\); and the remaining cross edges are exactly the absent \(xy,yw\). The same proof applies at every later marked node by using the last \(k\) edges of its marked path.

Consequently nonadjacent forward neighbors have identical neighborhoods outside \(B\), as in the original E-free module lemma. Grouping by equal future neighborhoods yields completely joined classes, the same class polynomials \(W_j\), exact recursion \(R=1+\sum_j W_j/R_j\), and the unchanged degree budget \(p+(|B|-s)+\Delta_{\rm int}+b\le4\) for the next boundary. The root of the marked recursion has \(p=1\) (its marked predecessor). Every other node has the preceding class of size \(p\). The selected path continues by one representative of the chosen class. The proof of the budget and the residual identities uses only the last layer and preceding class, not the total path length.

Thus every hypothesis of the angular averaging, rounded logarithmic phase, and stopping-charge argument in the linked degree-four proof holds unchanged. There are absolute \(C,\theta_0>0\), independent even of \(k\), such that all marked messages have real part at least one and phase at most \(C|\theta|\) for \(z=r e^{i\theta}\), \(r>0,|\theta|\le\theta_0\).

## 2. Long backward arm in the subcubic pair proof

Initialize the selected-layer history by \(L_i=\{v_i\}\), \(0\le i\le k\), on an induced path of \(k\) edges. The residual set is disjoint from all these layers and anticomplete to \(L_0,\dots,L_{k-1}\). At a marked state with final selected layer \(L_j\) and residual set \(U\), select any nonempty independent set \(S\) of \(B=N(L_j)\cap U\), then append \(S\) and pass to \(U\setminus B\).

We prove the identical two-vertex state lemma. A singleton with a predecessor has at most two forward neighbors. At a pair \(L_j=\{x,y\}\) sharing a common predecessor \(c\in L_{j-1}\), write \(X=N(x)\cap U,\ Y=N(y)\cap U\). Since the initial selected layers are singletons, \(j\ge k+1\). Choose a chain of \(k\) predecessor edges backwards from \(c\), by selecting one predecessor at each preceding selected layer. The history is independent in each layer, and nonconsecutive layers are anticomplete. Consequently the backward chain is induced, and its vertices except \(c\) are anticomplete to \(\{x,y\}\cup U\). Also \(c\) is anticomplete to \(U\). If \(w\in X\setminus Y\) and \(q\in Y\setminus X\) were nonadjacent, the backward chain and \(c-x-w,\ c-y-q\) would form induced \(S_{2,2,k}\). Therefore \(X\setminus Y\) is completely joined to \(Y\setminus X\). Every independent set of \(X\cup Y\) lies in at least one of \(X,Y\); each has size at most two because each selected vertex has a predecessor. In particular every chosen pair has a common predecessor. This proves induction over the history, including the first pair.

The extra-boundary reset follows verbatim: for a chosen pair \(S=X\), any extra vertex \(w\in Y\setminus X\) leaves each vertex of \(S\) with at least two used neighbors (two parents, or one parent and \(w\)). Hence each has at most one future neighbor; if distinct these are adjacent by the new cross-completeness lemma. Thus no independent pair can be chosen next. The degree cap, at most six monomial terms, exact monomial recursion, and nested-neighborhood identity used after four consecutive dominant pair choices are unchanged. In particular, the entire probability-tree summation in the linked subcubic proof applies, with absolute \(C',\theta'_0>0\) independent of \(k\), to the initialized marked messages.

## 3. Unwinding the initial path, including the actual root

Here is a general unwinding argument for either degree bound \(D\) (three or four). At any singleton induced path of length \(d\), \(1\le d<k\), take a residual set \(U\) anticomplete to the earlier path vertices, disjoint from the path, and let \(B\) be the forward boundary of its last vertex. Then \(|B|\le D-1\). Partition by independent \(S\subseteq B\):
\[
 R(P,U)=\frac{Z_U}{Z_{U\setminus B}}
 =1+\sum_{\varnothing\ne S\subseteq B,\;S\ {\rm independent}}z^{|S|}
          \frac{Z_{U\setminus(B\cup N(S))}}{Z_{U\setminus B}} .
\]
Delete from \(U\setminus B\) the neighborhoods of the vertices of \(S\), one at a time. For each vertex \(s\in S\), the extended singleton path \(P+s\) is induced (it was a forward neighbor). The residual set after the preceding deletions remains disjoint from that path and anticomplete to its earlier vertices, since it is a subset of \(U\setminus B\). The displayed quotient is therefore a product of at most \(|S|\) inverses of messages at length \(d+1\).

Starting with the absolute marked phase bound \(C_k=C\) or \(C'\), define \(C_d=(D-1)(1+C_{d+1})\) down to \(d=1\). Provided \(C_d|\theta|<\pi/2\), the summands in the displayed partition all have arguments between \(-C_d|\theta|\) and \(C_d|\theta|\); their sum plus 1 has real part at least one and obeys the same phase bound. This proves the shorter-path bounds by descending induction.

At the root, choose any vertex \(v\). Put \(H=G-N[v]\), and use
\[
 \frac{Z_G}{Z_H}=1+z+
 \sum_{\varnothing\ne S\subseteq N(v),\;S\ {\rm independent}}
 z^{|S|}\frac{Z_{H-N(S)}}{Z_H}.
\]
Each quotient is a product of at most \(D\) inverses of singleton path length-one messages. Hence if \(D(1+C_1)|\theta|<\pi/2\) and \(|\theta|<\pi/2\), the real part of this entire expression is at least one. Induction on graph order justifies all polynomial quotients: every involved residual graph is a proper induced subgraph of \(G\), and the exclusion and degree hypotheses are inherited. The base empty graph is trivial. The algebraic marked messages are nonzero by their independent finite-recursion arguments, so the identities agree with these quotients. The zero activity is also trivial, and conjugation handles negative angles.

The recurrence gives \(C_d+ (D-1)/(D-2)=(D-1)^{k-d}(C_k+(D-1)/(D-2))\). Thus a sufficiently small absolute multiple of \((D-1)^{-k}\) meets every angle constraint including the marked one. This proves both positive statements.

## 4. Sharpness and scope

The existing [degree-five E-free family](degree-five-sector-agent17.md) excludes every \(S_{1,2,k}\), since that tree contains an induced \(S_{1,2,2}\). The [degree-four S222-free family](degree-four-sector-agent17.md) similarly excludes every \(S_{2,2,k}\). Their zeros approach the positive ray, so their degrees meet the respective lower bounds exactly. The same monotonicity means these are thresholds for every larger degree bound as well.

For sorted arm lengths \(1\le i\le j\le k\), the current candidate classification now includes: \(j=1\), no failing finite degree (previous arm-length theorem); \((i,j)=(1,2)\), first failing degree five; \((i,j)=(2,2)\), first failing degree four; \(i\ge3\), first failing degree three (existing S333-free family and degree-two claw-free real-rootedness). The mixed cases \(i\in\{1,2\},j\ge3\) are not settled by these proofs. These are sharp companions to the same original negative sector answer, not independent original question counts.
