# Sharp all-terminal reliability edge threshold, to logarithmic additive error

**Agent 30, 30 November 2026. Candidate theorem; independent review and external priority pending.** This strengthens the density obstruction in [structure and witnesses](structure-density-witnesses-agent30.md). It answers a natural extremal relaxation of the exact-half question: the edge budget needed to attain reliability at least a prescribed constant, rather than exact equality.

For a simple graph \(G\) let \(R(G)\) be the probability that independent retention of every edge with probability \(1/2\) produces a connected spanning subgraph. For fixed \(0<p<1\), let
\[
 m_p(n)=\min\{|E(G)|:|V(G)|=n,\ R(G)\ge p\}.
\]
Write \(\lambda=-\log p\), where \(\log\) is natural, and define
\[
 d=\left\lfloor\log_2(n/\lambda)\right\rfloor,\qquad
 \theta=2(1-\lambda 2^d/n)\in[0,1).
\]

**Theorem.** For every fixed \(p\in(0,1)\), as \(n\to\infty\) through all integers,
\[
 \boxed{\quad m_p(n)=\frac n2(d+\theta)+O_p(\log n).\quad}
\]
The bounded periodic correction to the continuous degree bound is necessary: the relevant function is the piecewise-linear interpolation of \(2^{-k}\) on integer degrees. The construction is simple, asymptotically nearly regular, and works for odd and even orders. In particular for \(p=1/2\) this matches the exact-half necessary edge bound at its natural discrete-degree scale. It does **not** assert the existence of graphs with reliability exactly \(1/2\) at unbounded orders.

## 1. Lower bound: discrete degree correction

The elementary isolation/Harris argument in the preceding manuscript applies whenever \(R(G)\ge p>0\). For clarity, write \(p_v=2^{-\deg(v)}\). Isolation events at nonadjacent vertices are independent of each other's variables; an adjacent pair has joint isolation probability \(2p_up_v\). By ordering vertices and conditioning first on non-neighbor non-isolation, Harris gives
\[
 R(G)\le \Pr(\text{no isolates})
 \le \exp\left(-\sum_vp_v+\sum_{uv\in E}2p_up_v\right).
\]
Using \(2p_up_v\le p_u^2+p_v^2\) yields \(\sum_v f(\deg v)\le\lambda\), where \(f(t)=2^{-t}-t4^{-t}\). There are no degree-zero vertices for \(n>1\), and \(f\) is decreasing and strictly convex for \(t\ge1\). In fact with \(a=\log 2\),
\[
 f''(t)=a^2 2^{-t}[1-4(t-1/a)2^{-t}]>0
\]
because the maximum of \(4(t-1/a)2^{-t}\) is \(4e^{-2}/a<1\). Also \(t2^{-t}\le1/2\) for integer \(t\ge1\).

Let \(F,D\) be the continuous piecewise-linear interpolations of \(f(k),2^{-k}\) respectively at integer \(k\ge1\). Convexity of \(F\) gives \(F(x)\le\lambda/n\), where \(x=2|E|/n\). Since \(F(x)\ge D(x)/2\ge2^{-x}/2\), we have \(x\ge\log_2(n/(2\lambda))\). Throughout this range,
\[
 0\le D(x)-F(x)=O_p((\log n)/n^2)
\]
by the explicit endpoint errors \(k4^{-k}\). Hence \(D(x)\le\lambda/n+O_p((\log n)/n^2)\). The unique inverse value \(D(d+\theta)=\lambda/n\) is the displayed target. If \(x<d+\theta\), every slope magnitude between \(x\) and \(d+\theta\) is at least \(2^{-d-1}\ge\lambda/(2n)\), so \(x\ge d+\theta-O_p((\log n)/n)\). This proves the claimed lower bound, including the integer-degree correction.

## 2. Random matching host and simplification

We show the matching upper bound by a probabilistic construction. Let
\[
 \lambda_n=\lambda-A(\log n)/n
\]
with a sufficiently large constant \(A=A(p)\) chosen at the end, and let \(b=\lfloor\log_2(n/\lambda_n)\rfloor\). For all large \(n\), \(b=\Theta(\log n)\), \(2^{-b}=\Theta_p(1/n)\), uniformly for \(\lambda_n\) in a fixed small neighborhood of \(\lambda\).

Let \(N\) be the least even integer at least \(n\); if \(N=n+1\) call the extra vertex dummy. Choose an even integer \(s\in[0,N]\) with \(|s-2(n-\lambda_n2^b)|\le2\). On the \(N\) vertices take \(b\) independent uniformly random perfect matchings and independently a uniform perfect matching from which a uniformly random set of \(s/2\) matching edges is retained in the host. Their union \(H\) is a multigraph. We distinguish edge occurrences; no loops occur. Before removing the dummy, its degrees are \(b\) or \(b+1\), and exactly \(s\) vertices have degree \(b+1\).

Delete the dummy if present, and replace every remaining parallel class by a single representative edge, giving the simple graph \(G_0\) on \(n\) vertices. A degree loss is measured relative to the original multigraph degree of an original vertex. Define a host as good if every original vertex loses at most one degree and the sum of degree losses is at most \(C b^2\), for a sufficiently large absolute constant \(C\). Good hosts have probability at least \(1/2\) for all large \(n\).

Here are details. Condition on the independent partial matching, including its selected edges. For a fixed original vertex its partners in the \(b\) base matchings are independent uniform choices from \(N-1\) other vertices. Mark the dummy (if any) and the extra partner (if any and non-dummy) as initially seen. Each base partner already seen causes one degree loss, and otherwise is marked. If the extra edge goes to the dummy there is one deterministic loss, at at most one original vertex. At each base step the conditional probability of a loss is at most \((b+2)/(N-1)\). For vertices with no deterministic loss, the chance of two losses is \(O(b^4/N^2)\) by a union bound over two steps. The single possible deterministic-loss vertex has probability \(O(b^2/N)\) of another. Union bound gives probability \(o(1)\) of any vertex losing two degrees. Summing expected losses gives \(O(b^2)\); Markov and an adequately large \(C\) prove the assertion. This argument is uniform under the conditioning.

On a good host all remaining duplicate pairs are double edges and their endpoint sets are disjoint, also disjoint from original vertices losing a dummy edge. Let their number be \(K\). We repair degrees by additions only. If \(K\ge b+2\), on the \(2K\) duplicate endpoints the graph of allowed new edges (the complement of \(G_0\) restricted to these vertices) has minimum degree at least \(2K-b-2\ge K\). It has a perfect matching: in a maximum matching with two unmatched vertices, those vertices cannot be adjacent, and each matched edge can have at most two incidences to their union without an augmenting path of length three. Their combined degree would then be at most \(2K-2\), contradiction. Add such a matching of \(K\) edges to \(G_0\). If \(K<b+2\), do not repair. Write \(G\) for the resulting graph. Each added edge was a nonedge, the additions restore the lost degrees at duplicate endpoints if repair is undertaken, and do not exceed the number of originally deleted edge occurrences. Consequently
\[
 |E(G)|\le bN/2+s/2,\qquad
 b-1\le\deg_G(v)\le b+1.
\]
Only \(O(b)\) original vertices differ in degree from their intended multigraph degree: the at most \(b+1\) dummy neighbors and, if no repair, the fewer than \(2b+4\) duplicate endpoints. In particular, uniformly on good hosts,
\[
 \mu_G:=\sum_v2^{-\deg_G(v)}
 =(n-s)2^{-b}+s2^{-b-1}+O_p(b/n)
 =\lambda_n+O_p(b/n).
\]
The possible dummy participation in the extra matching changes the count \(s\) on original vertices by at most one, absorbed in this error.

## 3. No nontrivial small components with high probability

We show there exists a good host \(G_0\) such that, under independent edge retention,
\[
 \Pr(G_0\text{ has a component of size }2,\ldots,\lfloor n/2\rfloor)
 =O_p(b/n).
\]
All connectivity statements in this section concern the retained subgraph.

For a fixed set \(S\) of \(k\) original vertices, couple \(G_0\) percolation with independent occurrence percolation on \(H\) by using each representative's retention in both. On a good host there are at most \(\min(k,Cb^2)\) removed occurrences crossing \(S\) (count a loss at its endpoint in \(S\)). If \(S\) is a connected component in \(G_0\) and these independent removed occurrences are absent, it is a connected component in \(H\) as well. Thus, conditionally on any good host,
\[
 \Pr(S\text{ component in }G_0\mid H)
 \le 2^{\min(k,Cb^2)}
 \Pr(S\text{ component in }H\mid H).
\]
After averaging with the good-host indicator, we may bound the right side by the unrestricted probability for the random matching multigraph. We now bound the sum over sets.

### Small sets

If a perfect matching on \(M\) vertices is uniform, and a set of \(j\) vertices has \(I\) internal matched pairs and \(J=j-2I\) crossing pairs, then the chance of no retained crossing is \(E 2^{-J}\). Counting specified disjoint internal pairs gives, for \(j<M\),
\[
 E\binom I a
 =\frac{\binom j{2a}(2a-1)!!}{(M-1)(M-3)\cdots(M-2a+1)}
 \le \frac{(j^2/[2(M-j)])^a}{a!}.
\]
The convention for \(a=0\) is one. Expanding \(4^I=(1+3)^I\) gives
\[
 E2^{-J}\le 2^{-j}\exp(3j^2/[2(M-j)]).
\]

For \(2\le k\le N/(20b)\), any connected component \(S\) of \(H\) contains a spanning tree of \(k-1\) edges. Use at most \(k^{k-2}\) labeled trees (Cayley's formula) and assign every tree edge to one of the \(b+1\) full matching layers. In the last layer we may ignore whether its edge was selected for the partial matching; this only increases the bound. If a layer's assigned edges are not disjoint their probability is zero; otherwise a layer with \(a_\ell\) assigned edges contains them with probability at most \((N-2k)^{-a_\ell}\). Condition on all these assigned edges being present in their layers. The remaining matching in each layer is uniform on the unpaired vertices. In a base layer the remaining size is \(M=N-2a_\ell\), and \(j=k-2a_\ell\) of them lie in \(S\). The previous inequality bounds no retained crossing by
\(2^{-k+2a_\ell}\exp(3k^2/[2(N-k)])\).
Ignore the crossing constraint in the partial layer, and ignore tree-edge retention. Multiplying across the independent base layers and using \(\sum_\ell a_\ell=k-1\), the union bound including the coupling factor is at most
\[
 \sum_{k=2}^{\lfloor N/(20b)\rfloor}
 2^k\binom Nk k^{k-2}(b+1)^{k-1}(N-2k)^{-(k-1)}
 2^{-bk}4^{k-1}\exp\left(\frac{3bk^2}{2(N-k)}\right).
\]
Since \(N2^{-b}=O_p(1)\), \(\binom Nk\le N^k/k!\), \(k^{k-2}/k!\le e^k\), and the last exponential is bounded by an absolute constant to the \(k\)-th power in this range, the \(k\)-th summand is bounded by \(C_p^k(b/N)^{k-1}\). The geometric sum is \(O_p(b/N)\).

### Larger sets

For \(N/(20b)< k\le n/2\), expose the first \(\lfloor k/4\rfloor\) pairs in a base matching starting each step with an as yet unmatched vertex in \(S\). There always is one because at most two vertices of \(S\) are used per step. At least \(N-k-\lfloor k/4\rfloor\ge3N/8\) vertices outside \(S\) remain before each step. The conditional probability that this step chooses and retains a crossing pair is therefore at least \(3/16\). Conditional on the exposed pairs and their retention decisions, the remaining matching is uniform and future retention decisions independent. The probability of no retained crossing in one base layer is at most \((13/16)^{\lfloor k/4\rfloor}\), and across the \(b\) layers at most \(\exp(-c b k)\) for an absolute \(c>0\) and all large \(n\). Ignore the partial layer. The union bound, including the coupling factor, is at most
\[
 2^{Cb^2}\sum_{k>N/(20b)}^{\lfloor n/2\rfloor}
 \exp(k\log(eN/k)-c b k)=o(1/n),
\]
since \(\log(20eb)=o(b)\), \(bk>N/20\), and \(b^2=O((\log n)^2)\).

Combining the two ranges bounds the probability of a good host and a nontrivial small component of \(G_0\) by \(O_p(b/n)\). As good hosts have probability at least \(1/2\), averaging supplies a fixed good host with conditional percolation probability \(O_p(b/n)\), as claimed.

The repair does not spoil this estimate. Couple the retention on \(G\) with that on \(G_0\), retaining new edges independently. If a final component \(S\) has size between 2 and \(n/2\), every component of \(G_0\) contained in it is either an isolate or a nontrivial small component. Unless the previously bounded bad event occurs, \(S\) consists solely of original isolates, and some added edge joins two of them. Every added edge \(uv\) was a nonedge in \(G_0\), so its two original isolation events are independent, with joint probability at most \(2^{-2(b-1)}=O_p(1/n^2)\). There are at most \(Cb^2\) added edges. Their union-bound error is \(O_p(b^2/n^2)\). Thus the fixed repaired graph has the same \(O_p(b/n)\) small-component probability.

## 4. Reliability and the final budget

On that fixed repaired simple graph, the events that individual vertices are not isolated are increasing in independent edge retention variables, so Harris positive association yields
\[
 \Pr(\text{no isolates})\ge\prod_v(1-2^{-\deg_G(v)})
 \ge\exp(-\mu_G-O_p(1/n)).
\]
The last step uses \(\deg_G(v)\ge b-1\), hence all individual probabilities are \(O_p(1/n)\). If a graph on \(n>1\) is disconnected and has no isolates, one of its components has size between 2 and \(n/2\). Therefore
\[
 R(G)\ge
 \exp(-\lambda_n-O_p(b/n))-O_p(b/n).
\]
The implied constants can be chosen uniformly for \(\lambda_n\) in a fixed neighborhood of \(\lambda\). Since \(b=O_p(\log n)\), choosing \(A(p)\) sufficiently large guarantees \(R(G)\ge e^{-\lambda}=p\) for all sufficiently large \(n\). This is an actual non-strict target attainment, not just convergence in probability.

Finally let \(\theta_n=2(1-\lambda_n2^b/n)\). The edge budget satisfies
\[
 |E(G)|\le bN/2+s/2\le n(b+\theta_n)/2+O_p(\log n).
\]
Both \(D(b+\theta_n)=\lambda_n/n\) and \(D(d+\theta)=\lambda/n\), and slopes of \(D\) between these two inverse points have magnitude \(\Theta_p(1/n)\) (their coordinates differ from \(\log_2 n\) by bounded constants). It follows that \(b+\theta_n=d+\theta+O_p((\log n)/n)\). This proves the upper bound and completes the theorem.

## Research consequences and scope

The asymptotically minimal density for constant connectivity probability is not merely \(n\log_2 n/2+O(n)\): the exact discrete interpolation supplies the order-\(n\) correction and leaves only a logarithmic additive window. The proof uses no independence assumption on isolation indicators and deals with simple graphs, odd orders, duplicate repair, and all disconnected component sizes. It gives a sharp relaxation, not the exact dyadic count asked in MO 516850. The finite exact witnesses in the preceding manuscript and exact equality at unbounded orders are logically separate.
