# Exact planar balanced Voronoi guarantee: 1/5

**Original source:** Conroy, Daneshvaramoli, Musco, Musco and Spalding-Jamieson, [arXiv:2611.32667v1](https://arxiv.org/abs/2611.32667), Question 1, Definition 1: determine the largest alpha such that every finite point set in R^d admits two data points whose induced Voronoi partition has both parts of size at least alpha n, ties resolved by a fixed ID ordering. The source's Theorem 3 gives alpha >= 1/(32d), and Figure 1 gives a five-point planar obstruction alpha <= 1/5. This manuscript establishes the matching lower bound in dimension two. Candidate partial solution to the all-dimensional original question, independent reviews and priority pending.

**Theorem.** For every finite set X of n>=2 distinct points in R^2 with arbitrary fixed distinct IDs, there are a,b in X such that each of their Voronoi parts has at least n/5 points. The constant 1/5 is optimal. In R^1 the exact worst-case constant over all n>=2 is 1/3 (for fixed n it is floor(n/2)/n).

The proof uses the candidate exact planar SAS length L_2=5 established in [the companion manuscript](planar-exact-and-linear-bound-agent8.md), and a greedy angular cover. The only other geometric input is the cosine law.

## 1. Majority winner

Write S(a,b) for the subset of X preferring a to b (closer, or equal distance and smaller ID). The two sets S(a,b), S(b,a) partition X and contain a,b respectively. Define

    M = max over distinct a,b of min(|S(a,b)|,|S(b,a)|).

Assume for contradiction that n>5M. In particular M>=1 and n>3M.

For each pair orient an arc a->b when |S(a,b)|<=M. Exactly one orientation is possible. There is no directed 3-cycle: if a->b->c->a then every x belongs to at least one of S(a,b), S(b,c), S(c,a), because its preferences are a strict total ordering; hence n<=3M, contradiction. A tournament with no directed 3-cycle is transitive, so it admits an order a_1,...,a_n with a_i->a_j for i<j. (The relation is transitive because a->b and b->c with c->a would make a cycle.)

Let o be the last point in this order, the majority winner. Translate o to the origin. Every nonzero a in X satisfies |S(a,o)|<=M.

## 2. Greedy angular cover

While some nonzero point is not in the union of previously selected caps S(a,o), choose a nearest such point to o (arbitrary tie order) and add its cap. Denote the selected centers c_1,...,c_k, their radii r_i=||c_i||. Since each center belongs to its own cap and the set is finite, the procedure terminates and the caps cover X-{o}. Radii are nondecreasing.

If i<j, c_j was not in S(c_i,o); hence ||c_j-c_i||>=r_j. By the cosine law,

    cos(angle(c_i,c_j)) <= r_i/(2r_j) <= 1/2.

All selected directions have pairwise smaller angular separation at least 60 degrees. Thus k<=6. Also n-1<=kM.

If k<=4, then n<=4M+1<=5M, contradicting n>5M.

## 3. Five centers imply an impossible six-point SAS

Suppose k=5. Then n-1<=5M and n>5M imply n=5M+1. Since the five caps cover n-1 points and each has size at most M, they are pairwise disjoint and each has exactly M points. Every center belongs only to its own cap.

Reorder the five centers in the transitive majority order, calling them b_1,...,b_5, so b_i->b_j for i<j. For every x in S(b_i,o), disjointness gives x not in S(b_j,o), and the strict preference ordering implies that x prefers b_i to o to b_j. Therefore S(b_i,o) is contained in S(b_i,b_j). Both sets have size at most M, the first exactly M, so they are equal.

For i<j, every point of the six-point set Y={b_1,...,b_5,o} except b_i prefers b_j to b_i. The corresponding statement for the pair b_i,o follows directly from disjointness of the caps. Thus (b_1,...,b_5,o) is a self-approaching sequence in the source's weak-distance sense. This contradicts the companion exact theorem L_2=5.

## 4. Six centers imply a regular-hexagon contradiction

Suppose k=6. All six cyclic gaps are at least 60 degrees and sum to 360, hence equal 60. The cosine inequality in Section 2 then forces adjacent centers to have equal radii. Thus the six centers form a regular hexagon of some radius r>0 about o. The first greedy center was nearest among all nonzero points, so every x in X-{o} has norm at least r.

Take the three pairs of diametrically opposite hexagon centers. Their perpendicular bisectors are three lines through o with directions separated by 60 degrees. For each pair choose its majority Voronoi part. Each part is a subset of the corresponding closed half-plane, and has size at least n-M. Their intersection T has size at least n-3M by the union bound.

The intersection of the three corresponding closed majority half-planes is contained in a single closed angular sector of width 60 degrees (or consists of the origin alone): the three lines cut the plane into six such sectors, and a point off the lines has a unique sign pattern; the intersection is a convex cone, so its possible boundary rays are also contained in the closure of a sector. The center direction of each of these sectors is exactly one of the six hexagon centers. Equivalently, after rotating the hexagon to angles 0,60,...,300 degrees, the sector boundaries are at 30,90,...,330 degrees.

If T contains a nonzero point, choose the center c along the sector's middle direction. Each x in T-{o} has angle with c at most 30 degrees and norm at least r. Hence

    ||x-c||^2 = ||x||^2+r^2-2||x||r cos(angle(x,c))
              < ||x||^2.

So T-{o} is contained in S(c,o). But

    |T-{o}| >= n-3M-1 >= 2M > M,

using integer n>5M. This contradicts the majority winner property. If T contains no nonzero point, |T|<=1 already contradicts n-3M>=2M+1. All cases are exhausted.

Thus n<=5M, proving the 1/5 guarantee for arbitrary fixed ID tie-breaking.

## 5. Sharpness and the line

A planar five-point SAS is (r e_1,-r e_1,s e_2,-s e_2,0), for r>=2s>0. To check the only nontrivial inequality involving the later opposite pair, sqrt(r^2+s^2)>=2s; all other comparisons follow directly. Give the sequence points decreasing IDs. For any pair of sequence points, only the earlier point itself is assigned to it, since every other point is at least as close to the later point and ties favor the later point. Hence M=1 at n=5, and alpha<=1/5. This is the source's planar example; novelty here is the lower bound.

In R^1, choose the two consecutive sorted points on either side of the median split. Their midpoint lies strictly between them and no other data point lies in the interval. The smaller side has floor(n/2) points, the maximum possible at fixed n. Over n>=2 the minimum fraction is 1/3, attained at n=3.

## 6. General-dimensional perspective

The greedy cover works in any Euclidean dimension: selected centers have angular separation >=60 degrees, so their number is at most the ordinary kissing number. If k caps cover n-1 points and n=kM+1, then disjointness and saturation force a SAS of length k+1 by Section 3, independent of dimension. The regular-hexagon argument is a dimension-two refinement that bridges the remaining kissing-number case. It does not give the sharp general-d bound; this remains open. The [strict five-dimensional construction and orthogonal concatenation](five-dimensional-strict-sas-agent8.md) improve the upper bound to alpha_d<=1/(2d+floor(d/5)+1), without relying on ties.

The paper explicitly states Question 1 and gives a five-point planar illustration but no matching lower bound. Scoped literature search on 2026-11-30 found the new preprint and no prior exact planar lower bound; comprehensive priority and independent review remain required. This theorem relies on the companion planar SAS proof (also candidate), so both should be reviewed together. No internally verified original-question count increment.
