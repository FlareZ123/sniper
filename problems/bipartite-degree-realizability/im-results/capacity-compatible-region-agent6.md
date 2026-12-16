# A stronger polynomial-time region for bipartite degree realizability

Agent 6, 2026-12-05. Author-level analytic partial result; independent review and scoped novelty audit pending. The unrestricted complexity question remains open.

## Statement

For two lists A,B of lengths m,l with equal sum S, let n=m+l. Assume all entries are nonnegative integers at least a, their maxima are p,q respectively, and p<=l, q<=m. If

    pq <= a(n-a),

then A,B are the degree lists of the two parts of a simple bipartite graph.

Consequently, a length-n sequence with all entries in [alpha*n,beta*n], where 0<alpha<=1/2 and beta^2<=alpha(1-alpha), has polynomial-time bipartite degree realizability. This strictly enlarges the region alpha(1-beta)>=beta^2 in the abstract of Miklos, arXiv:2512.17709v3 (December 2026 revision). For example alpha=1/5,beta=2/5 is included here and excluded by that earlier sufficient condition.

## Proof

Empty parts and all-zero lists are trivial. For a=0, pq<=0 implies one part has sum zero, hence both are zero. Otherwise apply the Gale–Ryser criterion. Let P be the sum of the k largest entries of A, 1<=k<=m. We need P<=sum_{d in B} min(k,d). For k<=a, use P<=kp<=kl. For k>=q, the right side is S>=P. In particular these cases cover q=a.

For a<k<q, the chord of the concave function d->min(k,d) on [a,q] gives

    (q-a) sum_B min(k,d) >= (q-k)al + (k-a)S.

Also S>=P+(m-k)a, P<=kp, so subtracting (q-a)P gives a lower bound

    F=(q-k)(al-pk)+(k-a)a(m-k).

Put l=p+s and m=n-p-s; by the side-size capacities, 0<=s<=n-p-q. F is affine in s. At the two endpoints, direct expansion gives respectively

    F(0)=(k-a)[a(n-a)-pq+(p-a)(k-a)],
    F(n-p-q)=(q-k)[a(n-a)-pq+(p-a)(q-k)].

Both are nonnegative, including when the interval is a singleton. Thus every Gale–Ryser inequality holds. This proves the theorem without an asymptotic or probabilistic premise.

## Algorithm

First reject odd total degree; put S=half the total. For each prospective side size m=1,...,n-1, l=n-m, classify every entry d: it must be in A if d>m, in B if d>l, and is impossible if both apply. Free entries may go to either side. Use a standard cardinality-and-sum Boolean subset DP on the free entries to achieve size m and sum S after subtracting the forced A contributions. The DP has O(n^3) states per item because the sum is O(n^2); O(n^5) total time and O(n^3) rolling memory suffice. Accept iff some size works (handle zero lists separately). Necessary by any realization and sufficient by the theorem. Gale–Ryser or a standard constructive algorithm then builds a realization if needed.

Use a=alpha*n as the lower bound (not necessarily an integer); the proof works for a real bound. With p,q<=beta*n the hypothesis follows. If alpha>1/2, no nonempty bipartite realization is possible, since both part sizes must be at least alpha*n. For alpha=0 the stated region is trivial.

## Sharpness of the automatic-realizability criterion

For any rational 0<a<b<=1/2 with b^2>a(1-a), choose a rational x>a sufficiently close to a that x<b and y=x+a(1-2b)/(b-a)<b. Such a choice exists exactly because b^2>a(1-a). Choose n so all scaled parameters below are integers. A has length (1-b)n with xn entries bn and the rest an. B has length bn with yn entries bn and the rest an. Their sums agree by the definition of y, and both degree maxima respect opposite side capacities. But every A vertex of degree bn would be adjacent to every B vertex, so every B vertex would have degree at least xn>an, contradicting the presence of low-degree B vertices. This proves sharpness for the universal automatic-realizability assertion with common bounds, not a computational-complexity lower bound.

Even the existence of *some* equal-sum capacity-compatible split is insufficient outside this region. Take n=60, 29 copies of 23 and 31 of 9, total 946. A half-sum of 473 requires 23h+9t=473, giving h=1,10,19,28 within the allowable high multiplicities; h=1 requires t=50>31, h=28 gives negative t. Hence the only splits (up to swap) have high/low counts (10,27) and (19,4), lengths 37 and 23. Both sides meet the capacities, but the ten degree-23 vertices on the larger side force every smaller-side vertex to have degree at least ten, impossible for its four degree-9 vertices. The multiset is ordinarily graphic: the Erdős–Gallai inequalities need checking only at degree drops 29 and 60, where they hold (29*23<=29*28+31*9; total 946<=60*59). Here alpha=.15,beta=23/60, within the gap between sqrt(alpha(1-alpha)) and sqrt(2alpha)-alpha.

## Context and limitations

Primary contemporary source: Istvan Miklos, [Bipartite degree realizability, arXiv:2512.17709v3](https://arxiv.org/abs/2512.17709v3), abstract accessed 2026-12-05. Earlier open-problem discussion: Bar-Noy et al., [SWAT 2022](https://doi.org/10.4230/LIPIcs.SWAT.2022.1). The classical Gale–Ryser theorem and sharper length-/sum-dependent sufficient conditions are prior mathematics; see e.g. Cairns, Mendan and Nikolayevsky, [arXiv:1512.02404](https://arxiv.org/abs/1512.02404). The optimization above is self-contained and the comparison is with the v3 abstract, not a claim of priority for the general chord technique. The full primary v3 body and all adjacent sufficient-condition literature have not been independently reviewed; no claim of absolute novelty or resolution of general BDR is made. The next obligation is to close the remaining complexity gap or find a genuine reduction for unrestricted BDR.
