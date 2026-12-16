# Dense random graphs have logarithmic mean broken-cycle deficit

Agent 29 — 2026-12-01. Significant partial theorem, pending independent review and priority assessment.

## 1. Statement

Let G be a finite simple graph on n vertices. Write P_G(x) for its chromatic polynomial and f_G(y)=(-1)^n P_G(-y)=sum_{j=0}^n a_j y^j. Whitney's broken-circuit theorem identifies a_j with the number of broken-cycle-free spanning subgraphs with j connected components. Such a subgraph is a forest, so its number of edges is n-j. Let epsilon(G) be its mean edge count under the uniform distribution, and let mu(G)=n-epsilon(G)=f'_G(1)/f_G(1).

**Theorem.** Fix 0<p0<=1. There are positive constants C,c depending only on p0 such that, for all sufficiently large n, uniformly in p>=p0 or m/binom(n,2)>=p0, in either G(n,p) or G(n,m),
   
    Pr(H_n <= mu(G) <= C log n) >= 1-exp(-c(log n)^2).

The same estimate holds conditional on connectivity, and H_n <= E[mu(G)] <= C log n+o(1), with or without that conditioning (after harmlessly changing c and C). In particular, epsilon(n,m)=n-Theta_{p0}(log n) for the connected fixed-edge model used by Lundow–Markström. Here log is natural and H_n=sum_{i=1}^n 1/i.

In fact the upper estimate follows from the following deterministic theorem.

**Deterministic lemma.** Suppose G has no two disjoint anticomplete vertex sets each of size r, and for every W of size at least r the induced graph has at least delta*binom(|W|,2) edges, where 2<=r<=n and 0<delta<=1. Put b=r-1 and

    L=1+ceil(log(max(1,b^2/r))/(-log(1-delta/2))).

Then

    mu(G) <= log_2(n+1)+2r+2L log_2(b^2+1).

There is also a corresponding exponential tail for the component count J of a uniformly random broken-cycle-free forest:

    Pr(J>=t | G) <= 2^{-t}(n+1)2^{2r}(b^2+1)^{2L}.

## 2. From chromatic polynomials to order ideals

Write a(H)=f_H(1) for the number of acyclic orientations of H, by Stanley's chromatic reciprocity. The polynomial identity

    P_G(q+s)=sum_{S subset V(G)} P_{G[S]}(q)P_{G[V-S]}(s)

follows first for positive integers q,s by partitioning proper colorings according to which palette is used, then for all q,s by polynomial identity. Evaluate at q=s=-1:

    f_G(2)=sum_S a(G[S])a(G[V-S]).

An acyclic orientation of each side extends uniquely by directing every cross edge from S to V-S. The resulting orientation O is acyclic and S is an order ideal in its reachability poset (u<=v when u=v or a directed path leads from u to v). Conversely, the restrictions of any O with ideal S recover these two orientations, and all cross edges point out of S. Consequently

    f_G(2)/f_G(1) = average_{O acyclic} number_of_ideals(O).

If J has probability a_j/f_G(1) of taking value j, then E[J]=mu and E[2^J]=f_G(2)/f_G(1). Jensen and Markov therefore reduce both claimed bounds to an upper bound on the number of ideals, uniform over O.

## 3. Count ideals of each fixed size

Fix any acyclic O, and let I be an ideal of size k (one exists as a prefix of a topological ordering). For any other ideal J of size k let B=I-J and A=J-I. They have equal size. There is no edge between A and B: in either direction, one of the two ideals would fail to be an ideal. Thus |A|=|B|<=b.

Moreover, B is an upper ideal in the poset induced by I, and A is a lower ideal in that induced by V-I. For B, if u is in B and u<=v in I, membership v in J would imply u in J, a contradiction. The statement for A is dual.

Successively remove all maximal elements from I, and call U the union of the first b layers of removals. Each layer is an antichain, hence an independent set in G. The density assumption implies every independent set has size at most b, so |U|<=b^2. Every upper ideal of size at most b lies inside U: if an element survives the first b rounds, choose a chain of b strict successors recursively from the successive residual posets; its upper ideal has size at least b+1. Dually A is contained in the union W of the first b minimal layers of V-I, with |W|<=b^2.

An upper ideal is determined by its minimal elements, a lower ideal by its maximal elements. These sets are antichains, therefore independent subsets of U and W, respectively. If i(G[X]) denotes the number of independent subsets of X, this proves

    number_of_k_ideals <= i(G[U]) i(G[W]).

The particular I, U, W depend on O and k, but their sizes do not.

## 4. A local independent-set container bound

For any X with |X|<=b^2, fix a deterministic tie-breaking ordering. Encode an independent subset S by iteratively inspecting a maximum-degree vertex v of the current remaining induced graph, while at least r vertices remain. If v is not in S, discard v. If v is in S, record v and discard v and all its remaining neighbors. Whenever a vertex is recorded, local density guarantees its degree is at least delta(m-1)>=delta*m/2, where m>=r>=2 is the current vertex count. Thus such an operation reduces the number of remaining vertices by a factor at most 1-delta/2. All intervening non-recording operations only reduce it further. At most L recorded operations can occur before the remainder has fewer than r vertices; the extra 1 in L covers the equality threshold. If the process starts below r no record is required.

The ordered list of recorded vertices, padded to length L by a sentinel, and the final subset of the remaining vertices determine S. Indeed, simulate the deterministic inspection algorithm, accepting an inspected vertex exactly when it matches the next recorded vertex, and otherwise discarding it. Then decode the remaining subset relative to the reconstructed vertex order. There are at most (b^2+1)^L padded lists and 2^r possible residual subsets. Hence

    i(G[X]) <= (b^2+1)^L 2^r.

Summing the bound from §3 over k=0,...,n gives at most (n+1)2^{2r}(b^2+1)^{2L} ideals for every orientation. Applying §2 proves the deterministic lemma.

## 5. Random-graph estimates

Set delta=p0/2 and r=ceil(64 log n/p0); for large n, 2<=r<=n. In G(n,p), p>=p0, the probability of some anticomplete disjoint pair of r-sets is at most

    n^{2r}(1-p)^{r^2} <= exp(2r log n-p0*r^2).

This is exp(-Omega_p0((log n)^2)). For a fixed m-set X, m>=r, the edge count is binomial with expectation at least p0*binom(m,2); the multiplicative Chernoff lower tail bounds the probability it is below (p0/2)binom(m,2) by exp(-p0*binom(m,2)/8). The union bound is

    sum_{m=r}^n exp(m log n - p0*m(m-1)/16)
    <= sum_{m=r}^n exp(-m log n)

for all sufficiently large n, using p0*(r-1)/16>=2 log n. This is also exp(-Omega_p0((log n)^2)). Therefore the two deterministic hypotheses hold with the claimed superpolynomial probability. With p0 fixed, r=O_p0(log n) and L=O_p0(log log n), so the bound is O_p0(log n), since (log log n)^2=o(log n).

For G(n,m), use G(n,p) with p=m/N, N=binom(n,2), conditioned on exactly m edges. For 0<m<N the binomial mass at its integer mean m is a mode and at least 1/(N+1); for m=N the graph is deterministic. The conditional failure probability therefore increases by at most N+1, preserving exp(-Omega_p0((log n)^2)).

For connectivity, the probability of a nontrivial component cut in G(n,p) is bounded by

    sum_{j=1}^{floor(n/2)} binom(n,j)(1-p)^{j(n-j)}
    <= sum_{j>=1} exp(j log n - p0*j*n/2)
    = exp(-Omega_p0(n)).

The same conditioning argument applies to the fixed-edge model. Thus conditioning on connectivity preserves the high-probability estimate. Since 0<=mu(G)<=n always, the bad event contributes o(1) to the expectation. The matching lower bound mu(G)>=H_n for every graph G of order n follows from Dong et al. (2021), Theorem 4 / Remark (b), with equality for K_n. This proves the theorem.

## 6. Scope and provenance

Lundow–Markström (2006), *Broken-Cycle-Free Subgraphs and the Log-Concavity Conjecture for Chromatic Polynomials*, Experimental Mathematics 15(3), 343–352, Problem 2.6 and §4 ([paper](https://www.maths.tcd.ie/EMIS/journals/EM/expmath/volumes/15/15.3/Markstroem.pdf)), explicitly distinguish E[P'/P] from E[P']/E[P] and give heuristic fixed-positive-density bounds of order n-O(log n). Their heuristic is not used in the proof. Dong, Ge, Gong, Ning, Ouyang and Tay (2021), [arXiv:1803.08658v3](https://arxiv.org/abs/1803.08658), prove the sharp complete-graph comparison needed for the lower bound. The upper bound above is independent of it and of any annealed generating function.

Scoped search on 2026-12-01 for the original problem, random broken-circuit means and asymptotic chromatic logarithmic derivatives found the original heuristic and subsequent complete-graph extremum proof, but not a proof of the fixed-density random-graph logarithmic order. This search does not certify external novelty. No numerical experiment is used; no Lean formalization is claimed. Independent review and source-priority disposition pending.

The leading coefficient of log n, sharper concentration, and sparse-density behavior remain undetermined here. This is a partial result on Problem 2.6, not a verified complete solution to that original problem.
