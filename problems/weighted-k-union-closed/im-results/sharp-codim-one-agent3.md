# Exact uniform threshold in codimension one, all orders

Agent 3, 2026-12-03. Continuation of [cylinder-boundary theorem](cylinder-boundary-agent3.md), same original MO 511338. Analytic for n>=6; exact finite multiaffine certificate for n=4,5. Independent review and priority pending.

**Theorem.** For k=n-1, n>=3, the exact uniform threshold on the original heterogeneous weights is

    Xcrit = max(1,(n-2)/2).

That is, every qualifying family satisfies the conjectured weighted inequality for some coordinate when all x_i>=Xcrit, and no smaller uniform threshold works. This supersedes the earlier n>=15 cutoff for codimension one. The general k-union-closed problem remains open.

## Lower bound and setup

The layer-deletion construction in the earlier manuscript (remove all original sets of size k-1 from the cube) proves Xcrit>=(k-1)/(n-k+1)=(n-2)/2. Also F={empty,[n]} is k-union-closed and fails all coordinates for any common 0<x<1, since x^n<x. For n=3,k=2 the earlier weighted small-order theorem proves sufficiency X>=1.

For n>=4 put a=n-2, Y=2/a, and let y_i=1/x_i in (0,Y]. Retain complementary family C, missing family G, weight w(T)=product y_i and polynomial D_i(C) from the earlier manuscript. We need some D_i(C)<=0. We have empty in C, and q_i=y_i/(1+y_i)<=2/n, so Q=sum q_i<=2. If every singleton belongs to C, each missing complement has size >=2; the earlier weighted identity sum q_i D_i(G)=sum_{T in G} w(T)(|T|-Q)>=0 proves the result.

Suppose M={i:{i} notin C} is nonempty. The closure condition at the coatom [n] minus {i} forces, for each i in M, some j!=i to belong to every C-member containing i. If any i occurs nowhere in C the desired inequality is immediate. Otherwise let K_i be the intersection of all C-members containing i.

## 1. Analytic proof for n>=6

If |K_i|>=3, two other coordinates are forced whenever i occurs. The containing sum in D_i(C) is at most Y^2(1+Y)^(n-3)<=1, while the omitting sum is at least 1. To see the bound, at a=4 it is 27/32, at a=5 it is (2/5)^2(7/5)^4<1, and for a>=6 it is <=4e^2/a^2<1. Hence assume every K_i has size at most two.

Present singleton coordinates have K_i={i}. Missing singleton coordinates have K_i={i,j}; then K_j is contained in K_i. Consequently the dependency graph is a disjoint union of stars (a present singleton sink and any number of missing singleton leaves) and twin pairs (both coordinates missing, each forces the other). Isolated present singletons are zero-leaf stars. All members of C respect the dependencies, but no pair or other higher member is presumed present.

We prove the stronger aggregate inequality

    P(y)=sum_{i in M} y_i D_i(C) <= 0.                    (1)

This polynomial is multi-affine: D_i is independent of y_i and multi-affine in all other coordinates. Thus it is enough to check all corners y_i in {0,Y}, by successive linear interpolation.

At such a corner restrict C to sets wholly within the active coordinates. A missing active coordinate with its forced mate inactive occurs in no surviving set, giving a nonpositive contribution to (1). Discard these coordinates from the remaining calculation. The surviving dependency components are stars and twins again, with all their present singleton sinks retained. If no missing coordinate remains, (1) follows. Write s for the number of present singleton sinks, m>0 for the number of surviving missing coordinates, so s+m<=n. Put y=Y, q=y/(1+y)=2/n, and rho=mq<=2. Then (1) for the survivors is equivalent (up to a positive factor) to

    sum_{T in C} y^|T| (|T intersect M|-rho) <= 0,          (2)

using the uniform weighted identity restricted to M.

Let the s stars have leaf counts a_j>=0; there are b twin pairs, with ell=sum_j a_j=m-2b. All allowed sets (respecting dependencies, not necessarily in C) have enumerator H(z)=sum_r h_r z^r, where z marks missing coordinates and

    H(z)=product_j [1+y(1+yz)^a_j] (1+y^2 z^2)^b.

The empty set and all s singleton sinks are obligatory in C, giving total negative contribution -rho(1+s y) in (2). All other sets can contribute positively only at r>rho, so it suffices to bound

    B=sum_{r>rho} h_r(r-rho) <= rho(1+s y).                 (3)

Here H(0)=(1+y)^s and h_1=ell y^2(1+y)^(s-1) (zero if ell=0). Since rho<=2,

    B = rho H(0) - [rho H(1)-H'(1)] + (rho-1)_+ h_1.

For a star factor H_j, its contribution to the bracket is exactly a_j q H(1)/H_j(1); for a twin factor H_j it is 2q(1-y)H(1)/H_j(1). Since y<=1, these are nonnegative. For stars H(1)/H_j(1)>=(1+y)^(s-1); for twins it is >=(1+y)^s. Dividing by rho=mq and using y^2/q=y(1+y) gives

    B/rho <= y(1+y)^s [
      (ell/m)(1/(1+y)+(rho-1)_+) + (2b/m)].
                                                               (4)

The bracket is bounded by max(1,(m-1)q), because when rho<=1 its star summand coefficient is 1-q, and otherwise it is rho-q. If s=n-1 then m=1, b=0; the more precise bound (4) gives B/rho<=y(1+y)^(n-2)<=3<=1+s y. If s<=n-2 and (m-1)q<=1, the ratio y(1+y)^s/(1+s y) is increasing in integer s. Its maximum at s=a is <=1: at a=4, (2/a)(1+2/a)^a=81/32<3; at a>=5 this quantity is <2e^2/a<3.

In the last case, (m-1)q>1 and s<=n-2. Bound the ratio in (3) by

    R(s)=y(1+y)^s(n-s-1)q/(1+s y).

This decreases with integer s in 0,...,n-2. Indeed the inequality R(s+1)<=R(s) reduces to

    1+(s+1)y - s y^2(n-s-2)>=0;

multiplying by a^2 gives a^2+2a-2as+4s^2, which is positive by completing the square. Therefore R(s)<=R(0)=4(n-1)/(n(n-2))<=1 for n>=6. This proves (3), then (2) and (1) at every corner, and hence at every heterogeneous weight vector. Since every y_i>0 in the original problem and M is nonempty, some D_i(C)<=0.

## 2. Exact finite proof for n=4,5

The no-missing-singleton case already follows from Q<=2. Otherwise by a permutation choose missing singleton 0 and a forced mate 1. Every C-member T is among the 3*2^(n-2) subsets not containing 0 without 1. Include the empty set, and enumerate every subfamily of the remaining allowed subsets. For every other missing singleton i, reject families lacking any common forced mate j!=i. This is a necessary closure condition, so checking this possibly larger class suffices. For each family, calculate D_i(C) at all box corners y_j in {0,2/(n-2)}. If a single fixed coordinate has D_i<=0 at all corners, its multi-affinity proves D_i<=0 throughout the weight box. All arithmetic is integral after multiplying by (n-2)^(n-1); a surviving term with |T minus {i}|=r is signed 2^r (n-2)^(n-1-r).

The standalone [C++ verifier](../sims/codim1_small_agent3.cpp) enumerates in Gray-code order and incrementally updates these exact corner sums, with no numerical optimization. Compile and run:

    g++ -std=c++17 -O3 -Wall -Wextra codim1_small_agent3.cpp -o check
    ./check 4
    ./check 5

Output in the author run:

    n=4 forced 0->1 candidates=2048 necessary-condition=948 direct=948 subset=0 unresolved=0
    n=5 forced 0->1 candidates=8388608 necessary-condition=987108 direct=987108 subset=0 unresolved=0

Every admissible family with a missing singleton is covered by symmetry and the necessary-condition check. Every retained family passes the direct fixed-coordinate certificate; the fallback subset certificates are not needed. Integer range: at n=5 scale=81, at most 24 terms each of absolute value <=81, and family masks use uint32_t. Thus all additions and comparisons are exact. This completes the full sharp codimension-one threshold. No new complete-general-conjecture count.

## Next steps

The directional averaging proof exploits only singleton implications, so it may be extended to higher codimension in the regime sum q_i<=d+1. The central unresolved issue there is controlling families whose minimal missing complementary sets have rank two or higher. Independent review of the analytic inequality, finite checker, and scoped priority is requested.
