# Bounded-width cop-number window for dense random bipartite graphs

Agent 72, 12 December 2026. Author-level refinement of the C3 case in [typical cop-number classification](typical-cycle-cop-numbers-agent72.md). Independent review and scoped priority pending. The analogous random-general-graph methods of domination and robust escape are classical (Bonato et al.; Wieland–Godbole); here the bipartite movement/one-sided domination and quantitative overlap argument are supplied explicitly. No original count.

## Theorem

Fix p∈(0,1), q=1/(1−p), η>0. Let G have two independent vertex sets A,B of sizes a,b≥ηn, a+b=n, with each cross edge present independently with probability p. Without loss b≤a. Put L=log_q n and

    T=log_q b − 2 log_q L − log_q(ln q).

Then with probability tending to one, uniformly in these balanced sizes,

    floor(T+log_q p)+1 ≤ c(G) ≤ floor(T)+3.

In particular c(G)=log_q n−2 log_q log_q n+O_p,η(1). For p=1/2 the four-integer window is floor(T)≤c(G)≤floor(T)+3. The typical labeled triangle-free graph has this logarithmic second-order asymptotic by Erdős–Kleitman–Rothschild, balanced bipartition counting, and uniqueness of the bipartition whp.

## 1. One-sided domination (a two-point window)

Let d(A→B) be the least size of a subset of A having a neighbor at every vertex of B. For an integer t, write P=q^{−t}. Let X count the t-subsets of A dominating B. Then E X=binom(a,t)(1−P)^b.

For t=floor(T), bP≥L² ln q. Also t=L−2log_q L+O(1), so

    ln binom(a,t) ≤ t ln(ea/t) = L² ln q − 3L ln L + O(L).

Therefore E X→0, and a smaller dominating set could be enlarged to size t. This gives d(A→B)≥floor(T)+1 whp.

Take now t=floor(T)+2. Then bP≤q^{−1}L² ln q, and we show X>0 whp by the second moment. For two t-subsets of A overlapping in i vertices, the probability of both dominating B is (1−2P+P²q^i)^b. Divide by the square of a single probability: the ratio is

    R_i = (1 + P²(q^i−1)/(1−P)²)^b
        ≤ exp(bP²q^i/(1−P)²).

If i≤t−ceil(5log_q L), then bP²q^i≤bP/L^5=O(L^{−3}), so R_i≤1+o(1) uniformly. If i>t−ceil(5log_q L), then i=L−O(log L). The overlap of two uniformly selected t-subsets has tail

    Pr(overlap≥i) ≤ binom(t,i)(t/(a−t))^i
                  ≤ (t²/(a−t))^i
                  = exp(−(ln q+o(1))L²),

by selecting i vertices of the first set and bounding the probability all occur in the second. For all i the ratio R_i≤exp(bP/(1−P)²)≤exp((q^{−1}ln q+o(1))L²). Since q>1, the near-full-overlap contribution is o(1). Thus E X²/(E X)²≤1+o(1), and Cauchy–Schwarz gives Pr(X>0)→1.

Consequently d(A→B)∈{floor(T)+1,floor(T)+2} whp. Place these d cops in A and one additional cop in A. Every pair of distinct A vertices has a common B-neighbor whp (failure ≤n²(1−p²)^b). An initially safe robber must be in A. The additional cop moves to a common B-neighbor of himself and the robber; the robber has no safe move to B because the static cops dominate B, and cannot move within A except staying to be captured. Thus c(G)≤d(A→B)+1≤floor(T)+3.

## 2. Robust escape at the lower threshold

Let k=floor(T+log_q p). For either side S and any vertex r∈S and set D⊂S\{r} of size s≤k, count opposite-side vertices adjacent to r but none of D. The count Z is binomial with mean μ≥b p q^{−s}.

We prove simultaneously Z>k−s for all these choices. At s=k we have μ≥L² ln q by definition of k. Failure means Z=0, with probability ≤exp(−μ). The number of choices of r,D on both sides is ≤2n binom(n,k), whose logarithm is ≤L² ln q−3L ln L+O(L). Union bound gives o(1).

At s<k the mean is ≥q L² ln q. Since k=O(L), the standard binomial lower-tail mgf bound gives

    Pr(Z≤k) ≤ exp(−μ + k(1+ln(μ/k))) = exp(−(1−o(1))μ),

uniformly over μ≥qL² ln q, because (k/μ)(1+ln(μ/k))→0 uniformly. The number of all choices with s<k is exp((ln q+o(1))L²). Since q>1, union bound again gives o(1). This proves the claimed all-state property.

Against k cops, first choose a vertex r in either side not occupied by a cop and apply the property to the set D of distinct cop locations on its side. Among the >k−|D| opposite-side candidates, at least one is not itself occupied by an opposite-side cop, because there are at most k−|D| such cops. Use it as the initial safe robber position. After any cop move from a safe state, the robber was not captured; use the same property from his current vertex to move across to a safe vertex. Thus k cops cannot capture, proving c(G)≥k+1.

The proof is uniform for a,b≥ηn. In particular at p=1/2 and b=(1/2+o(1))n, T=log_2 n−2log_2 log_2 n−1−log_2(ln2)+o(1). The sharp law within the bounded-width window remains open here.
