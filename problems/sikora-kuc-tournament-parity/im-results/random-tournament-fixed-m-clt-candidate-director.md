# Fixed-m central limit theorem for successful sets in a random tournament

**Status:** earlier single-size proof candidate, superseded in scope by Agent 35's stronger joint CLT/cumulant/rooted-concentration manuscript at problems/sikora-kuc-tournament-parity/im-results/cut-cumulant-clt-agent35.md. Retained as an independent derivation and supporting proof. Novelty is not established. This is a random-model companion to the open deterministic Sikora–Kuc Conjecture 9.1 and does not count as an original-problem solution.

## Theorem

Fix an odd integer m>=3. Let T_N be a uniformly random tournament on [N]. For each m-set S, let I_S be the indicator that all vertices of T_N[S] have indegrees of the same parity, and put
\[
X_m=\sum_{S\in\binom{[N]}m}I_S,\qquad p=2^{-(m-1)}.
\]
Then the proposed theorem is
\[
\frac{X_m-\binom Nm p}{\sqrt{\binom Nm p(1-p)}}\ \xrightarrow{\ d\ }\ \mathcal N(0,1)
\quad\text{as }N\to\infty.
\]

The exact mean and variance, including pairwise independence for all distinct m-sets, are proved separately in **random-tournament-pairwise-independence-director.md**.

## Cut-space representation

Encode the orientation of every edge of K_N by an independent uniform bit relative to a fixed reference orientation. For an m-set S, let C_S be the row space over F_2 of the unoriented incidence matrix of K_S, embedded in the edge-coordinate space of K_N. Thus C_S is the cut space of K_S and has dimension m-1. The event I_S=1 is a single affine fiber of the m-1 independent linear forms from any basis of C_S.

Two facts will be used.

**Pairwise directness.** If S and T are distinct m-sets, then C_S∩C_T={0}. Indeed, their common edge coordinates are exactly E(K_{S∩T}), where S∩T is a proper subset of S. Every nonzero vector of C_S is a nontrivial cut of K_S and has a crossing edge incident to every vertex of S. In particular it has an edge incident to a vertex outside S∩T, so it cannot be supported on E(K_{S∩T}). Thus the two cut spaces are disjoint. In particular, the indicators I_S and I_T are independent.

**Direct-sum independence.** For any disjoint index sets A,B of m-sets, if
\[
\left(\sum_{i\in A}C_{S_i}\right)\cap
\left(\sum_{j\in B}C_{S_j}\right)=\{0\},
\]
then the two families of indicators are independent. To see this, choose bases for the two sums. Their union is linearly independent, so the corresponding linear forms of the uniform edge-bit vector are jointly uniform and independent. Each indicator in one family is a function only of the forms from that family's sum.

## Connected relation hypergraph

For distinct m-sets S_1,...,S_r, form a hypergraph R on [r]. A subset J is a hyperedge if there are nonzero vectors c_i in C_{S_i}, one for every i in J, such that
\[
\sum_{i\in J}c_i=0.
\]
Every such hyperedge has size at least three, by pairwise directness.

If R is disconnected, partition its vertices into two nonempty unions of components A and B. The two sums of cut spaces must be direct: otherwise a nonzero vector in their intersection could be written both as a sum of vectors from A and as a sum from B, yielding a relation hyperedge crossing the component partition. By direct-sum independence, the indicator families on A and B are independent. Since a joint cumulant vanishes whenever its variables split into two independent nonempty groups, a nonzero joint cumulant
\[
\kappa(I_{S_1},\ldots,I_{S_r})
\]
therefore forces R to be connected.

## Incidence bound for a connected relation family

Assume r>=3 and R is connected. Every index i belongs to some hyperedge J and hence to a relation
\[
\sum_{j\in J}c_j=0,\qquad 0\ne c_j\in C_{S_j}.
\]
Every nonzero c_i is a nontrivial cut \(\delta_{S_i}(U_i)\) of the complete graph on S_i. For each vertex v in S_i, choose an edge vu crossing this cut. Since the relation sums to zero, that edge must also occur in some c_j with j!=i; hence v belongs to another set S_j. Thus every vertex in the union belongs to at least two of the r sets.

In fact, some vertex belongs to at least three sets. Suppose instead that every vertex has incidence degree exactly two. Fix i and a relation containing i. Each vertex v of S_i then has a unique partner set S_{j(v)} other than S_i. For every edge uv crossing the nontrivial cut c_i, cancellation in the relation requires that u and v lie together in some other S_j. Uniqueness forces j(u)=j(v). The crossing graph between U_i and S_i\\U_i is a connected complete bipartite graph, so j(v) is constant over all v in S_i. Hence S_i is contained in one other set S_j. Since both sets have size m, S_i=S_j, contradicting distinctness.

If v is the size of the union, the incidence degrees therefore satisfy
\[
rm=\sum_x d(x)\ge 2v+1,
\qquad\text{so}\qquad
v\le (rm-1)/2.
\]

## Cumulant estimate

Fix k>=3 and expand the k-th cumulant of X_m by multilinearity:
\[
\kappa_k(X_m)=
\sum_{(S_1,\ldots,S_k)}
\kappa(I_{S_1},\ldots,I_{S_k}),
\]
where the sum is over ordered k-tuples, allowing repetitions. Each joint cumulant is bounded in absolute value by a constant depending only on k, since the indicators are bounded.

For a tuple with r distinct sets:

- If r=1, there are O_m(N^m) choices.
- If r=2, the two distinct indicators are independent, so the joint cumulant is zero, even with repetitions within each independent group.
- If r>=3 and the joint cumulant is nonzero, the relation hypergraph on the r distinct sets is connected by the preceding argument. Their union therefore has at most (rm-1)/2 vertices. For fixed m,k, the number of such ordered tuples is O_{m,k}(N^{(rm-1)/2}), hence O_{m,k}(N^{(km-1)/2}).

For k>=3 and m>=3, the r=1 contribution O(N^m) is also O(N^{(km-1)/2}). Consequently,
\[
\kappa_k(X_m)=O_{m,k}\!\left(N^{(km-1)/2}\right)
\qquad(k\ge3).
\]

## Moment convergence

By pairwise independence,
\[
\mu_N=\mathbb E X_m=\binom Nm p,\qquad
\sigma_N^2=\operatorname{Var}(X_m)=\binom Nm p(1-p)
\asymp_m N^m.
\]
For \(Y_N=(X_m-\mu_N)/\sigma_N\), the first cumulant is zero, the second is one, and for every fixed k>=3,
\[
\kappa_k(Y_N)
=\frac{\kappa_k(X_m)}{\sigma_N^k}
=O_{m,k}(N^{-1/2})\longrightarrow0.
\]
The moment-cumulant formula now gives convergence of every moment of Y_N to the corresponding standard normal moment. The standard normal distribution is moment-determinate, so the method of moments yields the claimed convergence in distribution.

## Prior-art and verification gates

A direct prior-art lead is P. Andersson, “On the asymptotic distributions of subgraph counts in a random tournament,” *Random Structures & Algorithms* 13 (1998), 249–260, DOI 10.1002/(SICI)1098-2418(199810/12)13:3/4<249::AID-RSA4>3.0.CO;2-V. The count X_m is a finite linear combination of counts of fixed m-vertex tournament digraphs with the parity property. Determine whether Andersson's theorem or a joint/multivariate extension already implies this CLT. No novelty claim is made here.

The main independent-review obligations are: verify the relation-hypergraph connectedness criterion for nonzero cumulants; verify the all-degree-two contradiction for every nontrivial cut; check repeated-index tuples and the cumulant bound; and establish whether the cited prior work subsumes the conclusion. If any step fails, record the exact counterexample and repair or withdraw the theorem.