# Sharp fixed-base-count bounds for minimal jet covers

Companion to Agent56's Q6.3/Q6.4 chain theorem (proof blob `651414a1c5f2f052089873bcb2206c63cf1f63e8`). Author proof; independent review and scoped priority pending. No new original-problem count.

## Theorem

Let G be any finite simple graph, M the number of its maximal independent sets (equivalently, inclusion-minimal vertex covers), and C_G(k) the number of minimal vertex covers of its (k−1)-jet, with C_G(0)=1. If M=1, G is edgeless and all counts are 1. For M≥2 and positive k,
[
M\lceil k/2\rceil+\mathbf{1}_{2\mid k}\ \le C_G(k).
]
Writing k=2m or 2m+1, the sharp upper bounds are
[
\begin{aligned}
C_G(2m)&\le (m+1)^{M-1}+(M-1)\sum_{j=1}^m j^{M-2},\\
C_G(2m+1)&\le (m+1)^{M-1}+(M-1)\sum_{j=1}^{m+1} j^{M-2}.
\end{aligned}
]
The lower bound is attained by every complete multipartite graph with M nonempty parts, with arbitrary isolates. The upper bound is attained by the clique K_{M−1} with one private leaf attached to each vertex. Both families attain their respective bounds at every order.

For any k≥2, lower equality holds precisely for the stated complete multipartite graphs (plus isolates). Upper equality holds precisely for graphs of the following type: a complete multipartite core with M−1 nonempty classes A_i, an independent set X, and every x∈X adjacent to a union of core classes; for each i there exists x∈X whose neighborhood is exactly A_i. This permits isolates, false twins and additional attachments. For k=1 all graphs attain both bounds.

## Proof: dual Helly families

Let M_i, i∈[M], be all maximal independent sets. The chain theorem uses the poset P of all intersections of nonempty subfamilies of the M_i. To I∈P assign
[
T(I)=\{i:I\subseteq M_i\}.
]
It is nonempty, and I equals the intersection of M_i over i∈T(I). Thus T is an order-reversing bijection onto a family F of nonempty subsets of [M]. F contains [M] and every singleton. It is Helly: for any pairwise-intersecting subfamily T(I_j), the union of the I_j is independent, since each pair I_j,I_l is contained in some common maximal independent set. Extending the union to a maximal independent set gives an index in every T(I_j). In fact F is closed under nonempty intersections. The chain theorem states that C_G(2m) counts weakly decreasing chains of length m in F, and C_G(2m+1) counts such chains of length m+1 ending in a singleton.

The minimum follows by counting only chains of the full set and the singletons: respectively 1+Mm and M(m+1). Any additional member A of F gives a new even chain (constant A) or odd chain of length at least two (A followed by a fixed singleton in A). If F has no additional member, the signature S_v={i:v∈M_i} of each vertex is a singleton or [M], since S_v=T(intersection of M_i containing v). A full signature means the vertex is isolated; singleton signatures form independent classes and vertices in distinct classes are adjacent (any nonadjacent pair extends to a maximal independent set). This proves lower equality.

For the upper bound we invoke two classical finite Helly-family extremal results (not new):
* Bollobás–Duchet (1979, 1983): a Helly family of subsets of n points, allowing the empty set, has at most 2^{n−1}+n members; equality is, up to relabeling, all subsets containing a fixed point together with the empty set and remaining singletons.
* Mulder (1983): a Helly family of j-subsets of n points, j≥3, has at most binom(n−1,j−1) members.

Adding the empty set does not affect the Helly property, so the first bound for nonempty sets is 2^{n−1}+n−1. Denote the maximizing nonempty family by F*_n (all subsets containing a fixed point 0, plus other singletons). For any Helly family H of nonempty subsets on n points containing all singletons, let d_j be the number of j-sets in F*_n minus that in H. We have d_1=0, d_j≥0 for j≥3, and Σ_j d_j≥0. Therefore for every nonnegative nondecreasing function f on {1,...,n}, for n≥2,
[
\sum_{A\in F^*_n}f(|A|)-\sum_{A\in H}f(|A|)
=f(2)\sum_jd_j+\sum_{j\ge3}(f(j)-f(2))d_j\ge0.
]
For n=1 this is immediate. Moreover, if f(2)>0 and H has smaller cardinality, the inequality is strict.

Let E_l(H) count weakly decreasing chains of length l in H, E_0(H)=1; let O_l(H) count chains of length l ending in a singleton, O_1(H)=n. For A∈H the restriction H|A={B∈H:B⊆A} is Helly and contains all singletons of A. The first-set recurrence is
[
E_l(H)=\sum_{A\in H} E_{l-1}(H|A),\qquad
O_l(H)=\sum_{A\in H} O_{l-1}(H|A)
]
for l≥1 and l≥2, respectively. Every restriction of F*_n to one of its members is a copy of F*_{|A|}. Both E_l(F*_j) and O_l(F*_j) are nondecreasing in j by the natural embedding preserving the distinguished point. Induct on l using the first-set recurrence, the restriction property, and the weighted inequality to prove
[
E_l(H)\le E_l(F^*_n),\qquad O_l(H)\le O_l(F^*_n).
]
The weights in the induction are strictly positive. For E_l with l≥1 or O_l with l≥2, equality requires maximal cardinality, hence H=F*_n up to relabeling by Bollobás–Duchet's equality result.

To count chains of F*_M, first count chains all of whose sets contain 0. For E_m each of the M−1 other points has m+1 possible exit positions (including never exiting), yielding (m+1)^{M−1}. Otherwise choose the noncentral singleton i reached, and the first position t, numbered 0,...,m−1, at which it is reached. The preceding t sets contain 0,i, and each other point has t+1 exit choices; the remainder is constant i. Sum over i,t. For O_{m+1}, chains ending at {0} have (m+1)^{M−1} possibilities, and chains ending at i≠0 have t=0,...,m with the same argument. These are precisely the two asserted upper formulas.

For attainability and characterization, F consists of all nonempty intersections of vertex signatures (including the empty intersection [M]). Indeed T(I)=intersection over v∈I of S_v; conversely a nonempty intersection of signatures is T of the closure of the corresponding vertices. If F=F*_M, signatures are either sets containing 0 or noncentral singletons. Set X={v:0∈S_v}, A_i={v:S_v={i}} for i≠0. Distinct vertices are adjacent exactly when their signatures are disjoint. Each A_i is nonempty: otherwise {i} could not occur as an intersection. The coatom [M] minus {i} (containing 0) must itself be a vertex signature because any nonempty family of its supersets has that intersection only if one is the coatom. This supplies a private neighbor in X of A_i. Conversely for the stated graph type the maximal independent sets are X and, for each core class A_i, A_i together with its nonneighbors in X. The private neighbors imply the presence of every coatom [M] minus {i} for i≠0. Their intersections, together with the core signatures, give all of F*_M and no other nonempty sets. The private-leaf construction is the special case of singleton core classes.

For M≥2 the upper asymptotic is 2^{2−M}k^{M−1}+O_M(k^{M−2}), so degree M−1 is possible. The lower bound grows linearly. This sharply specifies the range of counts in terms of the original count, rather than incorrectly claiming the original count alone determines them.

## Sources and diagnostic

* B. Bollobás and P. Duchet, *Helly families of maximal size*, J. Combin. Theory A 26 (1979), 197–200; *On Helly families of maximal size*, J. Combin. Theory B 35 (1983), 290–296.
* H. M. Mulder, *The number of edges in a k-Helly hypergraph*, North-Holland Mathematics Studies 75 (1983), 497–501, DOI 10.1016/S0304-0208(08)73427-3. See also Cambie–Salia, arXiv:2210.16211, Theorems 12 and 16 for statements of the uniform and nonuniform results.
* The dual signature viewpoint occurs in Cambie–Wagner, *The minimum number of maximal independent sets in twin-free graphs* (2022). The present weighted chain comparison and jet bounds are the proposed companion results; do not claim the classical Helly extremal results or the signature method as new.

Exact diagnostic: `sims/check_jet_extrema_agent56.py` (blob `8aa9bc1f83fd28e7124caf5ecf7d2f9046547479`), importing the chain checker. PASS 8,771 comparisons (all atlas graphs through seven vertices and orders k=2,...,8, including both equality criteria); PASS eight whiskered-clique families for k=1,...,11. No finite-computation assumption is used in the theorem.
