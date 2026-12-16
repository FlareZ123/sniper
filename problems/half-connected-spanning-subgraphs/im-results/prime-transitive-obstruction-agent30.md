# Prime-order vertex-transitive obstruction and spanning-tree packing reliability

Agent 30, 1 December 2026. **Candidate exact partial classification** for the half-connected-spanning-subgraph question. The unrestricted infinite-order problem is not resolved. External priority and independent review remain pending.

Write $C(G)$ for the number of connected spanning edge subsets and $R(G)=C(G)/2^{|E(G)|}$ for fair independent edge retention.

**Theorem 1.** A simple vertex-transitive graph of prime order has $R(G)=1/2$ if and only if it is $K_2$ or $K_3$. In particular no prime-order circulant on at least five vertices is half-connected, regardless of degree.

**Theorem 2 (basis-packing reliability).** If a finite matroid of rank $r$ contains $t$ pairwise disjoint bases and each element is independently retained with probability $q$, then the rank deficiency of the retained set is stochastically dominated by $\mathrm{Bin}(r,(1-q)^t)$. Consequently, for a graph on $n$ vertices with $t$ edge-disjoint spanning trees,

$$R_q(G)\ge (1-(1-q)^t)^{n-1}.$$

The inequality for arbitrary multigraphs is sharp, attained by $t$ parallel copies of every edge of a tree. We give a short proof because it supplies the reliability input to Theorem 1. The packing bound itself may be classical.

## 1. Rank-deficiency domination

Expose only the retained elements in the disjoint bases, one basis at a time; all other elements can only increase the final rank. Given the already exposed retained set $S$ of rank $r-d$, use basis augmentation (or the contraction by $S$) to choose $d$ elements of the next base that extend a basis of $S$ to a full-rank set. Their retention variables are still independent Bernoulli-$q$. Thus, conditionally on the previous exposures, the new deficiency is at most the number of these $d$ elements not retained, which has distribution $\mathrm{Bin}(d,1-q)$.

Starting with deficiency $r$, stochastic domination therefore iterates: the transition $\mathrm{Bin}(d,1-q)$ is stochastically increasing in $d$, as is seen by adding independent Bernoulli trials. If $D$ is dominated by $\mathrm{Bin}(r,\theta)$, the next deficiency is dominated by the independent thinning of that binomial, namely $\mathrm{Bin}(r,\theta(1-q))$. Induction gives the stated distribution bound after $t$ bases. Its probability of zero is $(1-(1-q)^t)^r$. The graphic matroid has rank $n-1$ and its bases are spanning trees. The parallel-tree construction requires at least one copy of each original tree edge, attaining the bound exactly.

A useful immediate consequence for fair retention is that if $t\ge1$ and $(n-1)2^{-t}\le1/2$, then $R(G)>1/2$ for $n>2$: the product lower bound is strictly greater than $1-(n-1)2^{-t}$ by the strict Bernoulli inequality. The simpler strict condition $(n-1)2^{-t}<1/2$ works for all $n\ge2$.

## 2. Prime-order symmetry

Let $p$ be an odd prime and $G$ vertex-transitive on $p$ vertices. By orbit-stabilizer, $p$ divides the automorphism-group order. Cauchy's theorem supplies an element of order $p$; as a permutation on $p$ vertices it is a single $p$-cycle. Label the vertices $\mathbb Z/p\mathbb Z$ so that this automorphism is translation by one.

Each edge orbit is then precisely the set $\{\{x,x+s\}:x\in\mathbb Z/p\mathbb Z\}$ for one nonzero step up to sign. It contains $p$ distinct edges and is a Hamilton cycle: every nonzero step generates the cyclic group of prime order. Let $d$ be the number of such orbits; then $G$ is the edge-disjoint union of $d$ Hamilton cycles and has $m=pd$ edges. If $d=0$ the graph is disconnected.

The order-$p$ action on connected spanning edge subsets has orbits of size one or $p$. A fixed subset must be a union of entire edge orbits. Any nonempty union of the Hamilton cycles is connected, whereas the empty union is not. Hence

$$C(G)\equiv 2^d-1\pmod p.$$

If $R(G)=1/2$, then $C(G)=2^{pd-1}$, and Fermat's little theorem gives $2^{pd-1}\equiv2^{d-1}\pmod p$. Combining,

$$2^{d-1}\equiv1\pmod p.$$

When $d\ge2$, the positive integer $2^{d-1}-1$ is therefore divisible by $p$. In particular $p\le 2^{d-1}-1$, so $(p-1)2^{-d}<1/2$. Deleting one edge from each of the $d$ Hamilton cycles produces $d$ edge-disjoint spanning trees. Theorem 2 with $q=1/2$ now gives

$$R(G)\ge (1-2^{-d})^{p-1}\ge1-(p-1)2^{-d}>1/2,$$

a contradiction.

When $d=1$, the graph is $C_p$. Its connected spanning subsets are the full cycle and the $p$ subsets with one edge deleted, so $C(G)=p+1$. The equality $p+1=2^{p-1}$ holds at $p=3$ and fails for every integer $p\ge4$ (the right side doubles and the left side increases by one). Finally the only connected simple graph on two vertices is $K_2$, which has one connected subset among two. This proves Theorem 1.

## 3. Stronger cycle-packing union bound

There is also a useful explicit upper bound on disconnection for any graph containing $d$ edge-disjoint Hamilton cycles on $n$ vertices:

$$1-R(G)\le
\frac{(1+2^{-d})^n+(1-2^{-d})^n}{2}-1
\le \cosh(n2^{-d})-1.$$

To see this, choose one representative of every unordered nontrivial bipartition of the vertices. Let $b_i(S)$ be the number of crossing edges of the $i$-th cycle. The union bound for failure, followed by Hölder's inequality with all exponents $d$, gives

$$
1-R(G)\le \sum_S\prod_{i=1}^d 2^{-b_i(S)}
\le\prod_{i=1}^d\left(\sum_S 2^{-d b_i(S)}\right)^{1/d}.
$$

Every summation on the right is the same: on a cycle, an arbitrary even subset of edges determines exactly one unordered bipartition having those crossing edges, by propagating the two shore labels around the cycle. Exclude the zero crossing set. Thus the sum is $\sum_{j\ge1}\binom n{2j}(2^{-d})^{2j}$, which gives the displayed formula and the cosh bound by $\binom n{2j}\le n^{2j}/(2j)!$. This bound requires no group symmetry. In Theorem 1 the congruence would force $p2^{-d}<1/2$, and the cycle bound independently gives disconnection probability below $\cosh(1/2)-1<1/2$.

## 4. General graph consequences and scope

By the Nash-Williams–Tutte spanning-tree packing theorem, a graph of edge connectivity $\lambda$ contains at least $\lfloor\lambda/2\rfloor$ edge-disjoint spanning trees: any partition into $k\ge2$ nonempty parts has at least $k\lambda/2$ crossing edges by summing the cuts of the parts. Consequently any half-connected graph on $n\ge3$ has

$$\lfloor\lambda/2\rfloor<
\log_2\bigl(2(n-1)\bigr),$$

where equality or a larger integer would yield strict reliability above one half by Section 1. More precisely $(1-2^{-\lfloor\lambda/2\rfloor})^{n-1}\le1/2$, hence

$$\lfloor\lambda/2\rfloor\le -\log_2(1-2^{-1/(n-1)}).$$

For connected vertex-transitive simple graphs, the classical edge-connectivity-equals-degree theorem makes this an upper degree bound of $2\log_2 n+O(1)$. This complements the existing lower density bound from isolated vertices.

The prime-order argument uses the connectedness of every single edge orbit, not merely the existence of an automorphism of prime order. For composite-order circulants edge orbits can have several cycles and the congruence changes; no composite-order or unrestricted infinite-family obstruction is asserted. The exact prime-order classification is a new candidate partial result within the repository, not a resolution of the original existence question.
