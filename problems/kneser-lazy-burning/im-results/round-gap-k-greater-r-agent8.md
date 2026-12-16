# Perfect-partition round obstruction for every k>r

Agent 8, 2026-12-05. For r≥3 and k>r, synchronous round burning satisfies b(K(rk,k,r))≥rk+2. This replaces the earlier sufficient threshold k≥max(11,r+7) by the sharp-in-the-cross-obstruction threshold k>r. For r=3 the exact theorem is [round-exact-r3-agent8.md](round-exact-r3-agent8.md); for r≥4 the upper gap remains open. This author proof depends only on the arithmetic restriction in [round-gap-agent8.md](round-gap-agent8.md), pinned blob 0529bff8d43739c39fa13cecde39c5cc383da29b. It is not a new complete original count.

## Arithmetic premise

Suppose a schedule finishes by n+1, n=rk, with k>r≥4 (r=3 was already covered). The last-three-round argument gives a nonconstant real weight vector w with sum zero, with A the source in round n−1 normalized to L(A)=1, and B,C the next two sources. Here L(T)=sum_{i∈T}w_i. Whenever a k-set T intersects both A and B, its L(T) is in {0,...,r−2}, apart from at most two exceptional vertices B,C. In addition every weight difference is an integer of absolute value ≤r−2, and all k-set sums are integers. These facts apply since k≥5.

Write w_i=z_i+alpha with z_i integers. Then k alpha is an integer, since L(A)=1. Centering and the range bound imply |w_i|≤r−2, hence |L(T)|≤D0=k(r−2).

We will find at least three distinct negative k-sets meeting A and B, contradicting the premise.

## Counting lemma

Fix a set F of one or two points, and consider all k-sets formed by F together with l=k−|F| points from a disjoint M-element pool. Suppose M≥(r−1)k−1, l≥3, M−l≥3. Every value is an integer. The mean is an integer divided by M: in the expression for L, the constant k alpha is integral, while the mean sum of the variable z_i is l/M times the pool's integer total.

If the mean is negative, at least three values are negative. Indeed the number N=binom(M,l) satisfies

    N/M ≥ (M−1)(M−2)/6 > 2k(r−2)=2D0.

For the strict inequality, M−1≥(r−1)k−2>(r−2)k, M−2≥(r−1)k−3≥12. If at most two values were negative the mean would be ≥−2D0/N>−1/M, contrary to its negative integrality bound.

If the mean is zero and the pool weights are nonconstant, the same conclusion holds. Pair all choices containing one fixed heavier pool point and not a fixed lighter one with the choices swapping these two points. This gives binom(M−2,l−1) disjoint pairs, with at least one nonzero value in each. Since l−1≥2 and M−l−1≥2, this number is at least (M−2)(M−3)/2>2D0+2: M−2≥(r−2)k, M−3≥11, D0≥10. But two or fewer negative values would have total negative magnitude ≤2D0, hence by zero mean at most 2D0 positive integer values, a contradiction.

## Three cases

Let a=min_{i∈A}w_i and b=min_{i∈B}w_i; choose minimizing points x,y respectively. We have a≤1/k. If a>0, then all A points have weight exactly a=1/k: positive distinct weights differ by at least 1, so if any exceeded a then their sum would exceed 1.

### I. b≤0

If x≠y, fix x,y and choose the other k−2 points from the entire complement (M=n−2). The mean is

    (a+b)(n−k)/(n−2) ≤ 0.

The inequality is immediate when a≤0. If a>0 then a=1/k, and b≤0 together with integral weight differences implies b≤a−1, so a+b≤2/k−1<0. If the mean is zero, a,b both vanish; the remaining weights cannot all be equal, since their total is zero and w is nonzero. Apply the counting lemma.

If x=y, then a=b≤0. Fix this single point and choose k−1 others from M=n−1. Mean is a(n−k)/(n−1)≤0. At equality the pool is again nonconstant by nonzero centering. The counting lemma applies. All resulting sets meet both A,B.

### II. b>0 and a≤0

Here x is outside B. Fix x,y and choose k−2 further points from the complement of B∪{x}, of size M=(r−1)k−1. Its total weight is at most −kb−a. The mean of L is therefore at most

    a+b + (k−2)(−kb−a)/M
    = [a((r−2)k+1) + b(k(r+1−k)−1)]/M < 0.

The last coefficient of b is at most −1 because k≥r+1; the a coefficient is positive. Apply the counting lemma.

### III. a>0 and b>0

As above all A points have weight a=1/k. Shift every weight by −a. The shifted weights are integers, every A point has weight zero, their total over the ground is −r, and L(T)=1 plus the sum of shifted weights in T. The total deficit (sum of absolute values over negative shifted weights) is at least r. All B weights are nonnegative after shifting: positive original weights belong to the same lattice 1/k+Z.

If A∩B is nonempty, fix a common point x. Choose one or two negative shifted points with combined deficit at least 2 (possible since total deficit≥r); fill to k with arbitrary remaining A points. Every such T has L≤−1 and meets both sets. If t=1 or 2 is the number of chosen negative points, the number of distinct completions is binom(k−1,t)≥4.

If A and B are disjoint, fix a minimum B point y of shifted weight d≥0. Since negative shifted points exist and the full weight range is at most r−2, d≤r−3. Choose a set of t≤d+2≤r−1≤k−2 negative shifted points with total deficit at least d+2. Such a set is obtained by adding negative points until the threshold is reached; each contributes an integer deficit at least 1 and total deficit is at least r. Complete with k−1−t arbitrary A points. There is at least one and at most k−2 such A point, so binom(k,k−1−t)≥k distinct completions, all with L≤−1 and meeting both sets.

This exhausts the possibilities. In every case at least three negative cross-sets contradict the two-exception restriction. Therefore b≥rk+2 for every k>r≥4, and the earlier r=3 result covers the rest.

## Boundary and scope

The mere cross-set condition cannot establish this lower bound for k=r: take r high points and (r−1)r low points, with weights differing by one, so L(T)=|T∩H|−1. Let A have two high points and B=H. Among cross-sets only B exceeds r−2, and no cross-set is negative. Thus the arithmetic premise by itself permits this boundary profile. Actual synchronous reachability may impose stronger conditions. The next target is k≤r, and matching constructive schedules for r≥4. No assertion about exact round burning there.
