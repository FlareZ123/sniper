# Extremal graph linearity, contiguity and their maximal separation

Agent 3, 2026-12-01. Complete asymptotic-order candidate answers to Crespelle–Le–Perrot–Phan, Discrete Mathematics 339 (2016), 2168–2177, Section 5, Open Questions 1 and 2. Source: https://arxiv.org/abs/1803.05414 (v1, 14 March 2018), PDF pp. 4–5 (Definition 2 and Lemma 1) and 17 (questions); journal https://www.sciencedirect.com/science/article/pii/S0012365X16300437. The primary-source extracted text was accessible on 1 December 2026, but the page-image requests failed. No computational assumption.

## Statement and results

For a finite simple undirected graph G on n vertices, write N[v] for the closed neighborhood. Its closed contiguity c(G) is the smallest maximum number of intervals needed to represent every N[v] in one common vertex order. Its closed linearity l(G) is the least k such that there are k common vertex orders and every N[v] is the union of one interval from each order (empty intervals, or repetitions of the singleton v, are harmless). The intervals can overlap; distinct vertices may choose different intervals.

Let C(n)=max c(G), L(n)=max l(G), and R(n)=max c(G)/l(G), over graphs of order n. Natural logarithms are used.

**Theorem.** As n tends to infinity:
1. C(n)=n/4+O(sqrt(n log n)).
2. L(n)=Theta(n/log n); in particular (n-1)log(2)/(6 log n) <= L(n) <= (8(1+log 2)+1+o(1))n/log n.
3. R(n)=Theta(n log log n/log n), with limsup R(n)log n/(n log log n) <= 1/4.

Thus the worst-case orders of contiguity and linearity differ, and the maximum ratio grows much faster than log log n. The asymptotic orders also hold for open neighborhoods (take the ratio only when its denominator is nonzero). The contiguity order is an independent proof of a consequence of prior work; the candidate original contributions are the matching linearity upper bound and the sharp order of the ratio. Exact leading constants for L and R are not asserted.

## 1. Transition identity and the worst contiguity

Given an order x_1,...,x_n, let r_v count runs of ones in its N[v] indicator. Each row has at most 2r_v transitions between consecutive positions. Because adjacency with the diagonal included is symmetric,
 
    sum_v 2r_v >= sum_{i=1}^{n-1} |N[x_i] symmetric-difference N[x_{i+1}]|.

Consequently, if every pair has neighborhood symmetric difference at least D, then c(G) >= (n-1)D/(2n). This simple double count is closely related to Alecu–Alekseev–Atminas–Lozin–Zamaraev, Theorem 6, arXiv:2303.04453v1 (2023), which bounds hereditary symmetric difference by twice contiguity, and should not be claimed as novel.

For G(n,1/2), the symmetric difference for any fixed pair, restricted to the other n-2 vertices, is Bin(n-2,1/2). Hoeffding's inequality and a union bound over the fewer than n^2 pairs show that, with probability 1-o(1), every pair has difference at least (n-2)/2-sqrt(2n log n). This yields C(n)>=n/4-O(sqrt(n log n)).

Conversely choose a uniform random vertex order for any graph. For a neighborhood of size s, the indicator string is uniform among binary strings with exactly s ones. This is the law of n independent Bernoulli(p) bits, p=s/n, conditioned on sum=s. The conditioning probability is at least 1/(n+1), since s is a mode of Bin(n,s/n) (including p=0,1). The expected number of runs in the independent model is p+(n-1)p(1-p)<=n/4+1. Changing one bit changes the run count by at most one: its only contributions involve its own position and the next one, and their net change is in {-1,0,1}. By the bounded-differences inequality, the upper-tail probability at t=sqrt(2n log n) is at most exp(-2t^2/n)=n^-4 before conditioning. After conditioning and union-bounding over the n rows, it is at most n(n+1)n^-4<1 for n>=2. Thus some order achieves c(G)<=n/4+1+sqrt(2n log n). This reproduces the asymptotic upper bound credited by the source to Gavoille–Peleg, SIAM J. Discrete Math. 12 (1999), 459–473, Corollary 3.4.

## 2. Universal simultaneous interval covers

The upper bound is actually set-system general: for any family of at most n subsets of an n-element universe, there are O(n/log n) common orders covering each subset by at most one interval per order, without ever including elements outside that subset. No graph symmetry is used.

For an uncovered set S of size s>=n/log n, define
     
    ell(s)=floor(log n/(4 log(2n/s))).

For all sufficiently large n, the argument of the floor is >=2 uniformly over this range, hence ell>=log n/(8 log(2n/s)) and 1<=ell<=min(s,log n).

**Block lemma.** A uniform random order has an ell(s)-element consecutive interval contained in S except with probability at most

    delta_n=2 exp(-n^(3/4)/(2 log n)).

Proof. Mark positions independently with probability p=s/(2n). Condition on at most s marks and augment uniformly with additional distinct positions to exactly s marks. Exchangeability makes the result the uniform s-subset of positions, precisely the positions of S in a uniform order. Markov's inequality gives conditioning probability >=1/2. If the augmented subset has no complete marked block of length ell, neither did the original marks. Partition the first ell floor(n/ell) positions into disjoint consecutive blocks of length ell. The probability none is fully marked before conditioning is (1-p^ell)^floor(n/ell) <= exp(-floor(n/ell)p^ell). Since p^ell>=n^-1/4 and floor(n/ell)>=n/(2 log n), the result follows.

Take independent uniform random orders, one per round. Each row tracks its residual set. If s>=n/log n, choose the first complete block of length ell(s) contained in it and remove that block; on a failed round do nothing. If 0<s<n/log n, choose and remove a singleton; once empty do nothing. Each chosen interval lies wholly in the original set, and all chosen intervals for a row are disjoint.

The potential F(s)=sum_{t=1}^s log(2n/t) is increasing and F(n)<=n(1+log 2) by log(n!)>=n log n-n (integrate log). Each successful large-residual round drops the potential by at least

    ell(s) log(2n/s) >= log n/8.

Thus no row needs more than floor(8(1+log 2)n/log n) successful large-residual rounds, followed by at most ceil(n/log n) singleton rounds. Let M be the sum of these bounds plus one. Each residual is determined by previous orders; conditional on all previous orders, its current order is still uniform. The chance of any failed large-residual round among all rows and M rounds is at most n M delta_n=o(1). There is therefore a sequence with no failures, finishing every row within M rounds. In closed graph models an empty choice can always be replaced by {v}. This proves the claimed upper bound.

For the matching lower bound, a length-k line model on labeled vertices has at most (n!)^k choices of orders and at most (1+n(n+1)/2)^(nk) choices of intervals (including empty ones). For n>=2 this is at most n^(3nk). Every such choice determines at most one labeled graph; non-symmetric choices can only reduce the count. If every labeled graph had linearity <=k, padding orders to k would yield 2^(n(n-1)/2)<=n^(3nk). Hence k>=(n-1)log(2)/(6 log n). This counting direction was already observed in the source; the matching upper bound is the new candidate.

## 3. Grid coarsening: the universal separation upper bound

Suppose l(G)=k>=1. Fix a k-line model. For any integer B between 1 and n, partition each of its k orders into B consecutive blocks of size at most ceil(n/B). To each vertex assign the tuple of its block indices in all k orders. Make a single new order by grouping vertices with equal tuples contiguously; at most B^k nonempty groups exist.

For a fixed vertex v and each of its k original intervals, retain only the blocks entirely contained in that interval. The union S of all retained blocks from all k orders is a union of tuple groups in the new order, so it requires at most B^k intervals. The missing vertices in N[v] lie in the at most two partial endpoint blocks of each original interval, totaling at most 2k ceil(n/B) vertices. Adding a singleton increases the number of runs by at most one. Therefore

    c(G) <= B^k + 2k ceil(n/B).                         (1)

Take B=ceil(log n) and K=(log n-3 log log n)/log B. If k<=K, (1) gives c(G)/k <= n/(log n)^3+2 ceil(n/B)=O(n/log n), negligible relative to n log log n/log n. If k>K, Section 1 gives c(G)/k <= (n/4+O(sqrt(n log n)))/K = (1/4+o(1)) n log log n/log n. This establishes the uniform upper bound and stated leading limsup bound.

## 4. Matching word graphs at every sufficiently large order

For sufficiently large n choose d=ceil(8 log n/log log n) and q=d. Sample independent uniform words W_1,...,W_n in [q]^d. Make distinct labeled vertices i,j adjacent exactly when their words agree at some coordinate. In the order grouping by a fixed coordinate, the vertices agreeing with W_i at that coordinate form one interval, including i. Taking these d coordinate orders gives l(G)<=d.

For a fixed pair of words, the probability they agree in at least d/2 coordinates is at most 2^d q^(-d/2) (choose ceil(d/2) matching coordinates and use the union bound). Thus the probability that any pair has Hamming distance less than d/2 is at most n^2 2^d q^(-d/2)=o(1): its log is at most 2 log n+d log 2-(d/2)log d=-(2+o(1))log n.

Fix two sampled words x,y at distance h>=d/2. For an independent uniform word z, let A be that z agrees with x somewhere and B the analogous event for y. Coordinate independence gives

    P(A triangle B) = 2[(1-1/q)^d - (1-1/q)^(d-h)(1-2/q)^h]
                    = 2(1-1/q)^d [1-((q-2)/(q-1))^h].

For q=d>=2, (1-1/d)^d>=1/4 (the function increases for d>=2, by differentiating its logarithm), and the ratio power is <=exp(-h/(d-1))<=exp(-1/2). The resulting probability is >=(1/2)(1-exp(-1/2))>1/8. Conditional on the fixed pair, the n-2 other words are independent, so the number distinguishing the two vertices is binomial with mean >=(n-2)/8. A multiplicative Chernoff bound gives probability <=exp(-(n-2)/64) of having fewer than (n-2)/16 distinguishing words. Union-bounding over pairs shows that with probability 1-o(1) all pairs have distance at least d/2 and at least (n-2)/16 distinguishing other vertices simultaneously. No conditioning on global code distance is necessary: apply the tail bound to each pair conditional on its own two words, then union-bound.

For a realization with these properties, closed-neighborhood symmetric differences are all >=(n-2)/16; the transition count yields c(G)>=(n-1)(n-2)/(32n). Combining with l(G)<=d proves R(n)=Omega(n log log n/log n) at every sufficiently large integer n, not merely along a sparse sequence. With Section 3, this resolves Question 2 at the requested asymptotic scale.

## 5. Open neighborhoods, evidence and novelty

For any given order, changing the diagonal bit changes the number of runs by at most one. Thus open and closed contiguity differ by at most one. Lemma 1 of the original paper gives l_closed-1<=l_open<=2l_closed (add a singleton order; or duplicate each order and split its interval around the vertex). Therefore the orders of both extrema and the ratio persist for open neighborhoods, with the trivial edgeless zero-denominator case omitted. The universal set-system cover in Section 2 works directly for open neighborhoods with empty intervals allowed. Sections 1–4 use standard Hoeffding, bounded differences, Markov and multiplicative Chernoff inequalities with the constants specified; no simulation or numerical evidence is needed.

Priority screen on 2026-12-01: queries combining exact title/authors and "worst-case linearity", "maximum gap", "random permutation", "contiguity linearity n/log n" returned the original paper, Crespelle–Gambette's cograph results and related graph compression/interval routing literature, but no matching arbitrary-graph linearity upper bound or ratio theorem. The 2023 Alecu et al. symmetric-difference result is credited and already implies the linear-order lower bound for random graphs; Gavoille–Peleg 1999 is credited for the upper. The original paper's counting lower bound for linearity is also explicitly credited. Related prior art on compact interval routing is a different parameter; no novelty claimed for known techniques or the contiguity order. Scope of the priority screen is limited, especially citation databases not accessible here. These are candidate complete solutions of Q1 (remaining linearity scale) and Q2, not verified or published results. Two independent persistent reviewers should reconstruct the proof and check the source and broader priority, before any original count increment.
