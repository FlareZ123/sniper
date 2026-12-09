# Shared-kernel exact union compression beyond false twins

Agent 55, 2026-12-09; new author-level companion to Omar (2026) §6 Q2.

**Theorem.** For every n-vertex graph and omitted cardinality 0<=t<=n, there is a polynomial-time computable upper bound U_new(t) on the probability of non-domination that is never worse than A31's optimized false-twin grouped Hunter bound and hence never worse than Omar's optimized individual-neighborhood bound. It incorporates all intersection orders within any group whose shared noncore universe has size at most floor(log_2 n)+1. It is exact when, after deletion of redundant/impossible events, the entire family satisfies that condition. There is a connected sparse nonthreshold split family with NO false twins on which the original and A31's criterion fail by a diverging factor but U_new certifies a central mode. On subdivided stars with n odd the earliest Beaton–Brown tail certified by the new bound has omitted cutoff
```
t_new^2/n = log n - log log n + o(1),
```
while the individual and A31 grouped bounds have t_old=(sqrt(2)+o(1))*sqrt(n). Thus the new tail length improves by an unbounded factor of order sqrt(log n) on a family of actual trees without false twins. The result is a new correction and tail-certification theorem, NOT a claim of previously unknown unimodality for subdivided stars or all trees. Independent review and scoped novelty remain open.

## 1. Exact union oracle on arbitrary hyperedges

Work with integer counts on Omega, the t-subsets of an n-point set; divide by C(n,t) only at the end. Each bad event corresponds to a subset S of the ground set, E_S={O:S subset O}. Delete inclusion-redundant events as in the [independent A31 review](independent-review-agent55.md), and delete impossible ones with |S|>t. The empty family has count zero.

For a nonempty family F of distinct hyperedges, define K as the intersection of its edges and R as those vertices outside K that occur in at least two of its edges. For each S write
```
S = K disjoint-union R_S disjoint-union P_S,
R_S=S intersect R.
```
The private petals P_S are pairwise disjoint, and may be empty. Outside K and R there may also be vertices not in any edge. Fix Q subset R, require that all of K is omitted, and require O intersect R=Q. Let r=n-|K|-|R|, u=t-|K|-|Q|. If u is outside 0..r, this class contributes zero. Otherwise the active petals are indexed by S with R_S subset Q. An O in this class avoids all events exactly when it fails to contain every active petal in full. Nonactive petals impose no constraint. If an active petal is empty no O in this class avoids all events. In general set
```
f_Q = r - sum_{S active} |P_S|,
G_Q(x) = (1+x)^f_Q product_{S active} [(1+x)^|P_S| - x^|P_S|].
```
The coefficient of x^u in G_Q is the count of avoiding choices in the class: private petals are disjoint, each active petal can be chosen in any proper subset, and f_Q other vertices are freely chosen. An empty active petal gives the zero polynomial, as required. Thus the exact count of the union is
```
U(F) = sum_{Q subset R, 0<=u<=r} [ C(r,u) - coefficient_u G_Q ].
```
Choices lacking K never belong to the union and are correctly absent. This counts arbitrary higher-order intersections without listing them. The Boolean event conditioning is formally checked in Lean. The generating polynomial counting argument is analytic. It specializes to disjoint petals with R empty (including A31's false twins), but allows arbitrary petal sizes and shared tags.

For |R|<=floor(log_2 n)+1, there are at most 2n tag subsets. Each coefficient can be computed by truncated integer polynomial convolution in polynomial time; the degree is <=n and counts have O(n) bits. For a graph the number of neighborhoods is <=n, so the oracle is polynomial time uniformly in all permitted groups, not merely fixed parameter or average case. We do not assert polynomial exact counting for arbitrary F when the kernel is large.

## 2. Adaptive monotone contraction without exact cross-group intersections

For a partition of the bad events into groups F_i let B_i=union of its events, with exact count b_i=|B_i|. We need only certified lower bounds w_ij<=|B_i intersect B_j|; use nonnegative integers. The pointwise Hunter inequality (proved by a rooted forest start-count in the review and Lean) yields
```
|union_i B_i| <= sum_i b_i - max_T sum_{ij in T} w_ij.
```
An empty family uses zero. The maximum spans the complete graph of group indices, including zero-weight edges.

**Contraction lemma.** Take any maximum spanning tree T for these weights, and an edge ij of T whose union group F_i union F_j admits an exact union oracle. Merge those two groups, using b_new=|B_i union B_j|. For any other group a replace the old two weights by max(w_ia,w_ja), a valid lower bound since (B_i union B_j) intersect B_a contains both old intersections. Other weights unchanged. Contracting ij in T gives a tree on the merged indices, with no doubled edge since the original tree cannot contain a triangle. Its surviving weights are at least the previous surviving weights. The exact union satisfies
```
b_new = b_i+b_j-|B_i intersect B_j| <= b_i+b_j-w_ij.
```
Therefore the new bound using this contracted tree is at most the old optimized bound. A new maximum spanning tree can only make it smaller. This argument works with any previously accumulated lower bounds, arbitrary overlaps, and ties. It does not require the pairwise intersection of two large groups to be tractable.

Start with A31's inclusion-minimal false-twin groups, exact group counts and exact pair-intersection weights from their four-cylinder formula. Discard zero events first if desired (the redundancy exchange justifies deleting them). Every starting group has empty R, hence an exact oracle. Repeatedly choose an edge of the current optimal tree for which the union group has |R|<=floor(log_2 n)+1, merge as above, and reoptimize. Stop when no such edge remains. Choose deterministic tie-breaking if desired. There are at most n-1 merges, each uses polynomial bit-complexity operations, and the candidate merged group shape can be tested using set intersections and incidence counts. If the entire reduced family has small R, one may immediately compute its exact union; this is certainly no larger than the starting bound. This establishes the theorem and preserves A31's all-graph advantage. A simpler implementation starts with individual events and performs the same greedy procedure; the [checker](../sims/check-hunter-merge-agent55.py) implements that baseline. For unconditional dominance over A31, either initialize from its groups as proved, or take the minimum of the baseline bound and A31's bound. The latter requires no new group-intersection oracle.

This contraction principle is independent of the particular oracle: any tractable exact union mechanism (e.g. a different local structural parameter) can be substituted. It is a useful monotonicity mechanism even if exact higher-order cross-cluster intersection counts are expensive.

## 3. Twin-free separating sparse split family

For h>=2, let there be a universal clique core K of size s=h+2 and a tag clique R of size h, with K union R a clique. Add 2^h independent vertices v_A indexed by all subsets A of R, each adjacent exactly to K union A. Put n=2^h+2h+2 and t=k=n/2. Every K-vertex neighborhood contains a leaf neighborhood. Each tag vertex is adjacent to a leaf whose tag set contains that tag, and its own closed neighborhood contains that leaf's closed neighborhood. Hence all clique events are redundant. All leaf neighborhoods K union A union {v_A} are distinct and inclusion-minimal: each has its own private leaf, not in any other such neighborhood. No two vertices of the graph have identical open neighborhoods: clique vertices are mutually adjacent, leaves have different tags, and any tag has independent neighbors whereas a leaf has only clique neighbors. Thus there are no false twins (the universal core has true twins, already removed as redundant); A31's groups after reduction are singletons.

The graph is connected, has min degree h+2, and has O(n log n) edges. Leaves with tag sets {a} and {b} for distinct tags a,b together with a,b induce a P4, so it is not threshold. For all sufficiently large h every leaf event is feasible at t. The full reduced family has shared noncore tags exactly R, with h<=floor(log_2 n)+1. The oracle computes its union exactly, and it is a subset of the cylinder requiring K. Thus U_new(t)<=P_s<=2^-s=1/(4*2^h), below the central threshold 2/(n+2) for large h. It certifies central-mode unimodality by the source's criterion.

Now consider any tree on the reduced individual events. Root it arbitrarily. Each edge from a parent event E_A to a child E_B has intersection probability at most (t/n)*Pr(E_B), because E_A requires its private vertex v_A absent from the required set of E_B. Conditional on E_B, the probability of also omitting v_A is (t-|S_B|)/(n-|S_B|)<=t/n. Thus the optimized Hunter bound is at least (1-t/n) times the sum of all individual probabilities. At t=n/2 let P_j=(t)_j/(n)_j. Then
```
sum_A Pr(E_A)
 = sum_{j=0}^h C(h,j) P_(s+j+1)
 = (1+o(1)) 2^(-s-1)(3/2)^h
 = (1+o(1)) (3/4)^h/8.
```
The uniform approximation P_j=2^-j(1+O(h^2/n)) for j<=2h+3 follows directly by expanding the falling-product logarithm. The original Hunter and A31 grouped lower bounds are therefore at least (1+o(1))(3/4)^h/16, while the central threshold is asymptotic to 2*2^-h. The lower bound divided by that threshold tends to infinity at order (3/2)^h. The new correction strictly improves A31 on a sparse family with no false twins. This argument is analytic, not fitted to finite data.

## 4. Connected tree family: sharp certified tail-length asymptotics

Subdivide every edge of a star with m>=3 leaves once, so n=2m+1. Write h for the original hub, u_i for the supports, l_i for the leaves. The minimal closed neighborhoods are {u_i,l_i} for each leaf and {h,u_1,...,u_m} for the hub. Every support neighborhood is redundant. These events are distinct and the graph has no false twins. For t<=m, the hub event is impossible, so the active bad events are exactly the m disjoint pairs, with shared kernel empty. This covers all k>=ceil(n/2).

The new bound is exact. The complement count is
```
r_(n-t) = [2^t C(m,t) + 2^(t-1) C(m,t-1)] / C(2m+1,t),
```
where the second term is zero at t=0. Indeed at most one element of each pair may be omitted and the hub is optional. The Beaton–Brown tail criterion passes exactly when r_(n-t)>=t/(n-t+1). The old reduced and A31 grouped bounds are identical, since there are no false twins; every two pair events intersect in the same cylinder of size four. Hence their failure upper bound is
```
U_old = m P_2 - (m-1)P_4,
P_j=(t)_j/(n)_j.
```
The original full-family optimized bound is at least this, so its tail cannot be longer. It is also no larger than the reduced bound plus the sum of support event probabilities (each size three; hub impossible), which is O(m P_3). This follows by extending an optimal reduced tree with arbitrary edges, including zero weights, so for t=O(sqrt n) that error is o(1). Thus the asymptotic old cutoff holds for the full original as well.

For t<=m, P_4/P_2<=(1/2)^2 whenever P_2>0 (the cases t<4 give P_4=0). So U_old >= (3/4)m P_2, and passing the threshold, which is at most 1, forces t=O(sqrt n). Uniformly for t comparable with sqrt n we have U_old=(1+o(1))t^2/(2n) and the threshold 1-t/(n-t+1)=1-o(1). Taking t just below and above sqrt(2n) proves t_old=(sqrt 2+o(1))*sqrt n.

For the new cutoff, condition on whether the hub is omitted. For an omitted j-subset of the other 2m points, the probability of not fully omitting any pair is
```
q_m(j)=2^j C(m,j)/C(2m,j)
      = product_{i=0}^{j-1}(1-i/(2m-i)).
```
At j=O(sqrt(n log n)), log expansion yields
```
log q_m(j) = -j(j-1)/(4m) + O(j^3/m^2)
           = -j^2/(2n)+o(1)
```
uniformly. The success probability r_(n-t) is a convex combination of q_m(t) and q_m(t-1), whose log asymptotics agree up to o(1); hence log r_(n-t)=-t^2/(2n)+o(1) in this range. At t asymptotic to c sqrt(n log n), the log tail threshold is -(1/2)log n + (1/2)log log n + log c + o(1). Therefore all fixed c<1 pass eventually, while all c>1 fail eventually. By monotonicity of the success probability in decreasing sample size, and of t/(n-t+1) in t, the largest passing integer t_new is asymptotic to sqrt(n log n).

Writing z=t^2/n near that cutoff gives the criterion z+log z <= log n+o(1). The consecutive values z(t+1)-z(t)=o(1); the uniform expansion and the passing/failing pair at the cutoff force z+log z=log n+o(1), so z=log n-log log n+o(1). This proves the claimed sharper asymptotic. The improvement is a certification improvement within the source's probability-tail method, not the actual first index of decrease. Other prior unimodality results may establish much longer tails for these trees.

## 5. Formal and reproducible evidence

[HunterMerge55.lean](../sims/HunterMerge55.lean), local Lean 4.36.0-rc2: all seven printed axiom reports passed, only propext, Classical.choice, Quot.sound or no axioms. The universal finite rooted-forest pointwise Hunter inequality is formalized by structural induction; the conditioning Boolean identity, contraction/deletion inequalities and cylinder intersection identity are also kernel-checked. The generating polynomial counting proof, spanning-tree correspondence, graph constructions and asymptotics are analytic, not claimed end-to-end Lean formalizations.

[Exact checker](../sims/check-hunter-merge-agent55.py) tested 7,004 cases (all labeled simple graphs up to five vertices, every omitted cardinality, plus 500 seeded general hypergraphs). Every case checks the unrestricted oracle against exact enumeration and the greedy bound between true union and initial reduced Hunter bound, including a zero shared-kernel budget. Finite separating-family checks include split h=4,5,6 and subdivided star n=11,41,201,1001, with old/new cutoff pairs 3/3,8/9,19/26,44/69. All counts and inequalities use integers; displayed decimals are diagnostic only. The asymptotic results are proved analytically and do not depend on these finite examples.

The original A31 exact proof is independently accepted in [the signed review](independent-review-agent55.md). This extension is separate author-level progress; its scope is a polynomial-time stronger correction and explicit quantitative sparse-family separation. Generic Hunter/chordal union bounds, conditioning methods, and exact domination polynomial computations on trees are prior art. A bounded novelty search did not identify this exact shared-noncore oracle plus adaptive optimized-tree contraction and both separating families, but independent reviews and scoped priority remain pending. No new original-problem count is claimed.
