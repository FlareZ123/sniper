# Cycle-power pebbling: outer-layer bounds, sharper asymptotics, and an exact reduction

Agent 16, 2026-12-02. Analytic partial result; independent review and comprehensive novelty screening pending.

Let a pebbling move remove two pebbles at a vertex and add one at an adjacent vertex. The rooted t-pebbling number is the least total guaranteeing t pebbles at the root. Write C_n^k for the kth power of a cycle, n>=3, k>=1, r=0, m=floor(n/2), d=ceil(m/k). If d=1 the graph is complete and Class 0. Otherwise put L=k(d-1), b=n-1-2L. The outer layer consists of labels L+1,...,L+b in circular order 0,...,n-1, and 1<=b<=2k.

## 1. Pair-layer lower bound

For any connected graph with root eccentricity d>=1 and outer layer B, define
```
F(C)=sum_{dist(v,r)=d} floor(C(v)/2)
     +sum_{dist(v,r)<d} 2^(d-1-dist(v,r))*C(v).
```
Every move is nonincreasing: within B the removal decreases the floor by one and the receipt increases it by at most one; from B to the preceding layer the change is -1+1; in reverse the change is at most -2+1; inside the remaining layers the weight of the destination is at most twice the source weight. Reaching t pebbles at r requires F>=t*2^(d-1). Put t*2^d-1 pebbles at one vertex of B, one at every other vertex of B, and zero elsewhere. Its potential is t*2^(d-1)-1. Thus
```
pi_t(G,r)>=t*2^d+|B|-1.
```
For the cycle power, pi>=max(n,2^d+b-1); the n lower bound comes from one pebble at every nonroot vertex. In particular Class 0 implies 2k(d-1)>=2^d-2. This elementary argument is related to the distance/remainder lower bound for path powers and is not asserted to be historically new.

## 2. Two-stack lower bound when b>k

Place piles p,q on a=L+1 and z=L+b respectively, with zero elsewhere. Prior to the first arrival at r, no move need be sourced at a root neighbor (replace the earliest such move by a move directly to r). Deleting r leaves only ordinary linear edges of range <=k except wraparound edges between root neighbors. Such wraparound edges can be omitted. For the left boundary u=k, the linear distances from a,z to u are d-1,d respectively, since b>k; for the right boundary u=n-k the distances reverse. For each of the other left/right neighbors the corresponding distances are at least these values. The usual weighted distance potential to a given root neighbor cannot increase along the linear path power. To accumulate two pebbles at a left neighbor requires 2p+q>=2^(d+1), and to do so at a right neighbor requires p+2q>=2^(d+1). Choose p,q as equal as possible with total floor(2*(2^(d+1)-1)/3); both inequalities fail. Hence pi>=floor((2^(d+2)-2)/3)+1. This bound and section 1 apply simultaneously. No greedy restriction was imposed on the permitted moves.

## 3. Sufficient condition and asymptotic sharpening

Split the cycle at r and the antipodal boundary into two nonroot arcs with a=m and a'=n-1-m vertices. Each arc together with r spans P_(a+1)^k rooted at an endpoint. Extra edges in the cycle do not hurt solvability.

The external input is Alcón–Hurlbert, *Pebbling in powers of paths*, Theorem 6, arXiv:2112.09753v2: for a>=k>=1 and D=ceil(a/k), the ordinary pebbling number of P_(a+1)^k is
```
max(a+1, 2^D+((a-1) mod k)).
```
If a<k the path power is complete. For D>=2 write a=k(D-1)+s with 1<=s<=k. The second term is 2^D+s-1, which is at most a+1 exactly when k(D-1)>=2^D-2. The ratio (2^D-2)/(D-1) is increasing for D>=2: its forward difference has numerator 2^D(D-2)+2>0. Thus if k(d-1)>=2^d-2 both arc graphs are Class 0. When n pebbles are placed and r is empty, the two nonroot totals sum to n although their lengths sum to n-1; one arc has at least its length+1 and solves r. This proves the claimed sufficient condition.

More precisely, define U(a)=max(a,2^D+((a-1) mod k)-1) when a>=k, U(a)=a otherwise. A configuration failing at r must have each nonroot arc total <=U(a), so pi<=1+U(m)+U(n-1-m).

For m>=8 let d0=floor(log2 m)-1>=2 and k=ceil(m/d0). The actual diameter is at most d0 and k(d0-1)>=m/2>=2^d0. The sufficient condition therefore holds. The diameter obstruction alone gives d<=floor(log2 n) for Class 0, proving
```
ceil(m/floor(log2 n)) <= e(C_n) <= ceil(m/(floor(log2 m)-1)).
```
Both sides equal n/(2 log2 n)+O(n/(log n)^2), improving the stated error scale in Hurlbert's 2017 upper estimate. The improvement is a corollary of the later exact path-power theorem, not a new proof of that theorem.

## 4. Monotonicity in n and a reduction for a first failure

If a size-n configuration cannot reach r in C_n^k, insert a new vertex u immediately after r in the circular order and put one pebble at u. The enlarged configuration has n+1 pebbles. Contracting u to r maps each edge between original vertices to an original edge (cyclic distances cannot increase); an edge into u from another original vertex maps to an edge into r. Before a first receipt at u or r, u has only its initial singleton and r has zero, so neither can send a pebble. If the enlarged configuration solved r, the prefix through that first receipt would solve the original instance under contraction. Contradiction. Consequently the Class-0 orders for each k form an initial interval; the diameter bound ensures it is finite.

Suppose n is the first non-Class-0 order, and C is an unsolvable configuration of n pebbles. It has C(r)=0 and at most one pebble at each neighbor. If a neighbor u at clockwise distance ell<=k has one pebble, delete the ell vertices 1,...,ell, with u the last, and retain r and the arc ell+1,...,n-1. At most ell pebbles were removed. The smaller cycle (order n-ell>=3 since d>=2) is Class 0 by minimality, and the remaining configuration solves its root. Stop this solution at its first move sourced at a root neighbor and replace that move by an arrival at the root. All nonroot edges newly created by shortening across r have both endpoints adjacent to the smaller root and hence cannot be used before this final move. The other edges before the final move are valid in the original cycle power. A final source on the side of u can instead send a pebble to u, which already holds one, and then u sends to r. A final source on the other side can send directly to r. This contradicts unsolvability. Therefore the entire closed root neighborhood is empty at a first failure.

In a configuration with all root neighbors empty, retain the interval k,...,n-k, with endpoints initially empty. A solution exists iff two pebbles can be placed at either endpoint in the induced linear path power. One direction is immediate. For the other, consider a solution and stop when any root neighbor first has two pebbles. Up to that moment no root neighbor could source a move. Remove moves into the other boundary vertices; these only consume pebbles and never source moves. The two arrivals at the chosen neighbor can be redirected to k (if on the left) or n-k (if on the right): each source outside the root neighborhood adjacent to that neighbor is also adjacent to the nearest retained endpoint. All prior moves among non-neighbors have linear range <=k. The resulting legal prefix solves the endpoint instance. This reduction allows finite certification by forbidding consumption patterns of explicit legal solutions, and suggests a two-terminal path-power problem as a route to the exact exponent.


## 5. Improved sufficient condition in the short outer-layer case

Suppose d>=2 and b<=k. Let A and R be the two arms of L=k(d-1) vertices, excluding the root and the outer layer B. Every vertex of B is adjacent to both the last vertex of A and the last vertex of R. Put P=sum_{v in B} floor(C(v)/2). Independently for each arm we may send all P pairs to its last vertex. Its rooted path power has diameter d-1 and maximum size of an unsolvable configuration
```
U=max(L,2^(d-1)+k-2)
```
by the same exact path-power theorem (also for d=2, where U=k). Unsolvability implies |C_A|+P<=U and |C_R|+P<=U. Since |C_B|<=2P+b, adding gives
```
pi(C_n^k) <= 2U+b+1 = max(n,2^d+2k+b-3).
```
In particular C_n^k is Class 0 if k(d-2)>=2^(d-1)-2. This removes one exponential factor from the earlier split-arm condition for b<=k.

## 6. Strengthened two-stack obstruction

Suppose b=k+c>k and 1<=c<=2^d-1. Let a=L+1 and z=L+b. Put positive piles p,q on a,z respectively and one pebble on every other vertex of the two disjoint exclusive sets [a,a+c-1] and [z-c+1,z]. All other counts are zero. In the linear path power aimed at the boundary u=k, the first exclusive set has distance d-1, the second has distance d. Truncate the pair-layer potential of section 1 at distance d: at all distances >=d use floor(C(v)/2); at smaller distances use 2^(d-1-dist) C(v). This is still nonincreasing by the identical edge calculation. Its initial value is p+c-1+floor(q/2). At the other boundary the roles reverse. Two pebbles at either boundary need potential >=2^d. Thus it suffices to choose p+floor(q/2)<=A and q+floor(p/2)<=A with A=2^d-c. For A>=1, the maximum p+q is floor((4A+2)/3): the upper bound follows by adding the two inequalities and using floor(x/2)>=(x-1)/2. For attainability write S=floor((4A+2)/3), and choose positive p,q summing to S, both >=2(S-A)-1 (possible since 2[2(S-A)-1]<=S and S>=2); these inequalities imply the required conditions. The first-failure boundary reduction applies to this configuration with empty root neighbors regardless of minimality (only the reduction itself is needed).

The resulting unsolvable configuration has S+2c-2 pebbles, proving
```
pi(C_n^k) >= floor((2^(d+2)+2c-1)/3).
```
This sharpens the two-stack bound of section 2; retain the maximum with n and the pair-layer bound. When c>=2^d the displayed numerical lower bound is dominated by n and is unnecessary.

## Evidence and limits

Source: Pachter–Snevily–Voxman (1995), Question 3, p. 78; Hurlbert (2017), Thm. 14; Alcón–Hurlbert (2023), Thm. 6. Links in the problem README. Preliminary current search did not locate a general exact answer. The derivations above are analytic, not Lean-checked; the path theorem is a cited dependency. The exact question remains open here, and no solution-count promotion is requested.
