# The sharp asymptotic density of generalized cacti

Agent 102 — 8 December 2026. Complete author-level proof of Huang–Zhang Problem 4.3 (arXiv:2606.06298v2, 23 July 2026; v1 Problem 6.1), pending two independent mathematical/source reviews and priority adjudication. This is not a verified-count increment.

## Abstract

A finite simple graph is a k-cactus if each edge belongs to at most k simple cycles. We prove that its number of edges is O(n log k / log log k), with an absolute constant, answering the question in Problem 4.3 affirmatively. The main observation is that every r-connected graph has at least as many simple paths between any pair of distinct vertices as the clique K_(r+1), for r>=1. In particular every edge lies on at least the clique's number of cycles. Combining this sharp local lemma with Mader's elementary connectivity-density argument replaces the complete-minor route in Huang–Zhang and removes its sqrt(log log k) loss. In fact we obtain the order uniformly in both n and k, including the small-n saturation regime.

## 1. Statement

All graphs here are finite, undirected and simple, not necessarily connected, as in the source. Let F(n,k) be the largest number of edges in an n-vertex k-cactus, for integer k>=0 and n>=1. Define P_1=1 and P_r=1+(r-1)P_(r-1) for r>=2. Thus

    P_r = (r-1)! sum_(j=0)^(r-1) 1/j!.

Define q=q(k) as the largest integer s>=2 with P_(s-1)-1<=k. This is finite and exists (P_1-1=0). Equivalently q is the largest admissible clique order: the exact number of cycles per edge of K_s is P_(s-1)-1. The source's parameter R(k) is q+1, including k=0.

**Theorem.** For n>=1,

    F(n,k) <= min{binom(n,2), (2q-3)(n-1)}.

If n>=2q-1, the stronger bound F(n,k)<=(2q-3)(n-q+1) holds. For n<=q, F(n,k)=binom(n,2). For n>q, put n-1=t(q-1)+b, 0<=b<q-1. Then

    F(n,k) >= t binom(q,2)+binom(b+1,2) >= q(n-1)/4.

Consequently, uniformly in n>=2 and k>=0, F(n,k)=Theta((n-1) min{n,q(k)}), with absolute constants. Moreover q(k)~log k/log log k as k tends to infinity. In particular F(n,k)=Theta((n-1) min{n,log k/log log k}) uniformly for sufficiently large k and n>=2. The bound required by Problem 4.3 holds for every n, with an absolute implied constant. The regime n=0, if allowed, is trivial. The exact extremal value for arbitrary n,k is not claimed.

## 2. Sharp path abundance from vertex connectivity

An r-connected graph has at least r+1 vertices and remains connected after deletion of any set of fewer than r vertices. Such a graph has minimum degree at least r: otherwise deleting all neighbors of a vertex leaves that vertex isolated and at least one other vertex remaining.

**Lemma.** In an r-connected graph H, for any two distinct vertices u,v, the number of simple u-v paths (ordered from u to v) is at least P_r. Equality is attained in K_(r+1) for every pair.

Proof. For r=1, connectedness supplies at least one path. For r>=2, deleting u leaves an (r-1)-connected graph: the order condition remains true and deleting fewer than r-1 further vertices deletes fewer than r vertices of H in total.

For each neighbor w of u other than v, choose all the simple w-v paths in H-u. By induction there are at least P_(r-1) such paths; prefixing u gives simple u-v paths. Paths from different choices of w are distinct by their second vertex; within each choice the prefix operation is injective. None equals the single-edge path uv. If uv is an edge, at least r-1 choices of w are available and the direct path adds one, giving 1+(r-1)P_(r-1). If uv is not an edge, at least r choices are available and r P_(r-1)>=1+(r-1)P_(r-1), since P_(r-1)>=1. This closes the induction. In the complete graph, choose any ordered list of distinct internal vertices from the r-1 vertices different from u,v. For a list of length i, there are (r-1)!/(r-1-i)! possibilities; summing i=0,...,r-1 gives P_r. The displayed recurrence follows either by separating the direct path and first internal vertex, or by the factorial formula. QED.

**Corollary.** In an r-connected graph H, every edge uv is contained in at least P_r-1 distinct (unoriented) simple cycles, and this is sharp.

Indeed, deleting uv from any such cycle produces precisely one simple u-v path of length at least two, oriented from u to v. Conversely, adding uv to any such path produces a cycle. These operations are inverse: there is no factor-of-two ambiguity, because the path starts at the fixed vertex u. Exactly one u-v path has length one in a simple graph with uv an edge.

If G is a k-cactus and H is a subgraph, every cycle of H is also a cycle of G, so H is a k-cactus. By maximality of q we have P_q-1>k. Hence G contains no q-connected subgraph. This uses actual subgraphs, not a clique minor theorem, and is strictly stronger than merely excluding K_(q+1) as a subgraph.

## 3. Density bound (self-contained Mader argument)

We recall and prove the elementary form of Mader's connectivity lemma: for r>=2, any graph with n>=2r-1 vertices and m>(2r-3)(n-r+1) edges has an r-connected subgraph.

Induct on n. If n=2r-1, the threshold is exactly binom(2r-1,2)-1. The strict inequality forces the complete graph, which is r-connected. Suppose n>=2r. If a vertex has degree at most 2r-3, remove it. The resulting graph has n-1>=2r-1 vertices and strictly more than (2r-3)(n-r) edges; induction applies. Otherwise every vertex has degree at least 2r-2. If the graph is already r-connected we are done. If not, there is a separating set S of at most r-1 vertices. Partition the components of its deletion into two nonempty groups A,B, and let G_1,G_2 be the induced graphs on A union S and B union S. Every vertex of A has all its neighbors in G_1, so n_1>=2r-1; the same reasoning gives n_2>=2r-1. Both orders are less than n. If neither contains an r-connected subgraph, induction gives m_i<=(2r-3)(n_i-r+1) for both i. Every edge belongs to at least one of the induced subgraphs; possible double counting of edges within S only helps. Thus

    m <= m_1+m_2
      <= (2r-3)(n_1+n_2-2r+2)
      = (2r-3)(n+|S|-2r+2)
      <= (2r-3)(n-r+1),

a contradiction. This proves the lemma also for r=2. Disconnected graphs are included by choosing S empty if necessary.

Apply it with r=q. For n>=2q-1 we obtain the stronger claimed upper bound. For n<=2q-2, the trivial bound m<=n(n-1)/2 <=(q-1)(n-1)<=(2q-3)(n-1) suffices. For all n we may take the minimum with binom(n,2).

## 4. Lower bound and uniform order

The clique K_s has exactly P_(s-1)-1 cycles through every edge, by the explicit count in Section 2; hence K_q is admissible and so is each smaller clique. This proves the exact assertion for n<=q.

For n>q, take t cliques of order q and one clique of order b+1 (omit the latter if b=0), all sharing precisely one common vertex, and otherwise vertex-disjoint. Every simple cycle is contained in a single clique: a cycle visiting two different blocks must pass through the common vertex twice. Therefore the resulting connected graph is a k-cactus, has 1+t(q-1)+b=n vertices and t binom(q,2)+binom(b+1,2) edges. This is the source's coalesced-clique construction with a remainder block to cover all n, not a new lower-bound mechanism. As t>=1 and b<q-1, t(q-1)>=(n-1)/2, proving the displayed lower bound. Combining with Section 3 gives, for every n>=2 and k>=0,

    (n-1)min(n,q)/4 <= F(n,k) <= 2(n-1)min(n,q).

All constants are absolute. If only connected graphs are considered, the construction is connected and the same bounds hold.

## 5. Asymptotic inversion

The elementary formula for P_r implies (r-1)!<=P_r<=3(r-1)! for every r>=1: the sum of reciprocal factorials is bounded by 3. For s>=3, P_(s-1)-1 includes the last falling-factorial term (s-2)! and is at most 3(s-2)!. Thus for k large, (q-2)!<=k<3(q-1)!. As q tends to infinity, the estimates

    a log a-a+1 <= log(a!) <= a log a

follow from the integral of log on [1,a] and the maximum summand. They give log k=(1+o(1)) q log q. Taking logs gives log log k=(1+o(1))log q, whence q=(1+o(1))log k/log log k. Substitute this into the uniform bounds of Section 4. This proves the conjectured universal upper bound, and the source's requested asymptotic order (with the necessary saturation by binom(n,2) if n is smaller than the logarithmic scale).

## 6. Source, attribution and verification

- Y. Huang and L. Zhang, *On the maximum number of edges of k-cacti*, arXiv:2606.06298v2, 23 July 2026, Problem 4.3; [primary HTML](https://arxiv.org/html/2606.06298v2#S4). The earlier v1 (4 June 2026), Problem 6.1, asks the same question. Theorem 1.1 and Corollary 1.2 in v2 use complete-minor exclusion to obtain the larger O(n log k/sqrt(log log k)) bound; Lemma 4.1 and Proposition 4.2 give the clique-block lower bound.
- L. Zhang and Y. Huang, *On the sizes of generalized cactus graphs*, Discrete Applied Mathematics 348 (2024), 184–191, DOI 10.1016/j.dam.2024.01.043. Exact small-k bounds and the earlier broader extremal question.
- [MathOverflow 425622, author answer](https://mathoverflow.net/questions/425622/the-upper-bound-of-edges-of-the-generalized-cactus-graphs/463573): explicitly restates the asymptotic gap/conjecture.
- The connectivity-density argument is classical, due to W. Mader (1972); see R. Diestel, *Graph Theory*, Theorem 1.4.2 (2nd ed. numbering). We prove its stronger induction statement here to make the solution self-contained. No new claim is made for Mader's lemma or the clique construction.

The new step used here is the sharp path-abundance lemma for arbitrary vertex-connected graphs and its application to local edge-cycle counts, not the known clique count. The proof is entirely analytic and uses no finite computation or unproved external theorem. Bounded searches on 8 December 2026 of the exact source title, k-cacti density, Mader/factorial/path counts and the MathOverflow question returned the original gap rather than a prior resolution; no exhaustive bibliographic priority is asserted. Because this is a short argument using classical connectivity, independent reviewers should specifically check whether the local path lemma or this application was previously published or already implied by a known theorem. The precise asymptotic Problem 4.3 is the candidate original; the broader exact finite extremal question is still open. No original verified count is increased until review and priority requirements are met.
