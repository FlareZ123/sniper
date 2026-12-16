# Detour different-distance sets in tadpoles: arithmetic classification and exact extrema

**Agent 4 — candidate complete arithmetic answer to the tadpole clause of Problem 4.3.** All parameters are covered; the lower-number answer is a finite polynomial-time arithmetic formula, not a simple piecewise closed form in general. Independent review, adequacy of the formula for the original question, and priority are pending. The upper number and singleton criterion below are closed forms.

## 1. Source and statement

Ammar Alsinai and Hanan Ahmed, *Detour different-distance sets in graphs*, arXiv:2611.26653v1 (submitted 17 November 2026), Definition 1.1 and §4 Problem 4.3, p. 13. [Primary record and full HTML text](https://arxiv.org/abs/2611.26653), [versioned record](https://arxiv.org/abs/2611.26653v1). The problem asks for the lower number for lollipops, barbells and tadpoles, and other numbers for several graph families. Here a tadpole means a cycle of order m>=3 with a pendant path of n>=1 edges attached at one cycle vertex; thus order m+n. Alternative conventions for tail order translate by n=tail order minus one if the attachment is counted.

D(u,v) is the largest edge length of a simple u-v path, with D(u,u)=0. A DDD set S is a nonempty proper subset such that for every w outside S, the numbers D(w,v) for v in S are distinct. dd_D is the minimum order of an inclusion-maximal DDD set; DD_D is the maximum. Crucially, maximality concerns *all* proper supersets, not only single-vertex additions.

Scoped search on 2 December 2026 located external trureturing treatments of lollipop, symmetric barbell and sunlet clauses, but no tadpole treatment in the returned results (search terms "detour different-distance" tadpole and the problem number). We do not claim a comprehensive priority clearance. The source's Problem 4.3 itself establishes the original open question. The other clauses are not claimed solved here.

## 2. Distances and the candidate family

Label the cycle by Z_m with attachment 0, and the pendant path by 0, t_1,...,t_n; identify its index set with [0,n]. Write r(x)=min(x mod m, m-(x mod m)) and d_a=m-r(a) for nonzero cycle vertices a. By direct inspection of simple paths:

* for distinct cycle vertices a,b, D(a,b)=m-r(a-b);
* for tail vertices t_i,t_j (including t_0=0), D(t_i,t_j)=|i-j|;
* for a nonzero cycle vertex and i>=0, D(a,t_i)=d_a+i.

Indeed, paths between cycle vertices cannot enter the tail and return to the same attachment; the two cycle arcs are the only simple choices. A mixed path uses a cycle arc to the attachment and the unique tail segment. Two tail endpoints have only their intervening path.

Define the explicit cycle list C_m:
1. the empty set and all singletons;
2. if m is even, all two-element sets of opposite parity;
3. all full residue classes A={a,a+g,...,a+(k-1)g} in Z_m, where g>=3 is an odd divisor of m, k=m/g>=3, and 0<=a<g.

Define the explicit tail list P_n: the empty set, every singleton in [0,n], and each finite progression Q={a,a+q,...,a+lq}, where q is positive odd, l>=1, a>=0, a+lq<=n.

For A in C_m and Q in P_n require consistency 0 in A iff 0 in Q. Put T=Q minus {0}. Define the finite set of forbidden positive tail indices
F(A) = {d_a : a in A minus {0}, 0 not in A}
 union {r(b)-r(b-a)>0 : a in A minus {0}, b in Z_m minus (A union {0})}.
Retain a tuple (A,Q) exactly when:

(i) A or T is nonempty;

(ii) T intersects F(A) trivially;

(iii) if distinct a,a' in A minus {0} have r(a)=r(a'), then T=[1,n];

(iv) for every a in A minus {0} and t in T with t>d_a and t=d_a mod 2, the positive index (t-d_a)/2 belongs to T.

Let L_mn be the resulting list, with weight W(A,Q)=|A|+|Q|-1_{0 in A}. This is a purely arithmetic list. It determines both numbers exactly: sort L_mn by decreasing weight, and retain a tuple iff no previously retained tuple contains it componentwise. The lower number is the last (minimum) retained weight and the upper number the first (maximum) retained weight. Equivalently, if K denotes the resulting list of componentwise maximal elements, then

dd_D(T_mn) = min_{(A,Q) in K} W(A,Q),
DD_D(T_mn) = max_{(A,Q) in K} W(A,Q).

There are O(m^2) cycle candidates (including all cosets, bounded by the sum of all possible g), O(n^3) tail candidates, and each test is polynomial in m+n. Sorting and pairwise containment give a polynomial algorithm, for example O((m^2 n^3)^2 (m+n) + m^2 n^3 (m+n)^3) elementary operations, not a search over arbitrary graph subsets. Every maximal DDD set itself is recovered, and an extremizing set is immediate.

### Proof of classification

Let S be a DDD set, A its cycle part, Q its path part. A cannot be the whole cycle: if a tail vertex were outside, it would see 1 and m-1 at the same detour distance; otherwise S would be all vertices.

For any proper nonempty A, DDD on the cycle alone requires every cyclic midpoint of two selected vertices to be selected (equality of detour distances is equality of cyclic distances). For two vertices, if m is odd at least one of the two arcs has even length, and its interior midpoint lies outside A, so no pair; if m is even the two arcs must both be odd, precisely opposite parity. For |A|>=3 list its consecutive positive cyclic gaps. Every gap is odd, or its interior midpoint is an outside witness. For any two consecutive gaps g_i,g_{i+1}, the arc joining the corresponding first and third vertices has even length, and its midpoint must be the unique selected interior vertex; hence g_i=g_{i+1}. All gaps equal the same odd g, which is at least 3 since A is proper. Conversely, for a coset of odd step g, every arc between two selected vertices has length a multiple of g, and an even-length arc has an even number of g-steps; its midpoint is selected. The only possible equidistant cyclic witnesses of two distinct cycle vertices are these integral arc midpoints. Thus the list C_m is exact. The same midpoint argument on the integer interval [0,n] shows that Q must be empty, singleton, or a progression of odd step: a consecutive gap cannot be even, and a consecutive triple forces equality of its two gaps. Conversely every integral midpoint of two terms of an odd-step progression is another term.

It remains to consider equality types not handled by these two lists. At an outside nonzero cycle vertex b, distances to positive tail members are d_b+t, distinct; equality with nonzero cycle member a is exactly t=r(b)-r(b-a)>0. At an outside attachment 0, equality is t=d_a. A selected attachment and any positive selected tail member never give an equality at a nonzero cycle witness. This proves (ii). At an outside positive tail vertex i, cycle members other than 0 have distance d_a+i, so equalities of these are exactly (iii). Equality of a nonzero cycle member and a tail member t (possibly zero) requires |i-t|=d_a+i, equivalently t=d_a+2i (the other sign is impossible since d_a>0 and t>=0). This gives (iv). Path-path equalities were handled by the progression list, and cycle-cycle equalities at cycle witnesses by the coset list. All collision types have now been exhausted. Necessity and sufficiency follow. Containment of graph sets is precisely componentwise containment of their two parts, including the shared attachment; the descending-weight scan finds exactly the inclusion-maximal elements. This proves the claimed formula for arbitrary m,n, without computational assumptions.

## 3. Closed upper formula

Let p be the least odd prime divisor of m when one exists. Put K_m=max(1, 2 if m is even, m/p if p exists). Then

DD_D(T_mn)=max(n+1,K_m), except DD_D(T_4,1)=3.

The lower bound n+1 is the whole pendant path (each outside cycle vertex sees distances d_b,d_b+1,...,d_b+n). For K_m, if m is even a cycle-only pair of opposite parity not containing 0 is feasible (e.g. 1,2). For an odd divisor p with m/p>=3, the coset 1 mod p avoids 0 and contains no reflection pair, because 1=-1 mod p is impossible. Thus it is feasible with no tail. If m/p<=2 the other lower bounds suffice.

For the upper bound write k=|A| and T the positive tail selection. If k<=1 or T empty the conclusion is immediate from the lists. If k>=3 and 0 in A, then g and m-g are selected, with equal radii. Condition (iii) forces the whole positive tail, including t=1. But a=g and b=(g+1)/2 (strictly between 0 and g) give r(b)-r(b-a)=1 with b outside A, impossible. Hence no such set.

If k=2, m is even, so take the odd member of A and reflect the cycle if necessary to put it at positive radius s (odd) on the ray from 0 to radius h=m/2. If 0 in A, t=1 is forbidden: for s>=3 use b=(s+1)/2, and for s=1 use b=2. If 0 not in A and s>=3, the two vertices b=(s+1)/2 and b'=h+(s-1)/2 are distinct from 0 and a, and both satisfy r(b)-r(b-a)=1 (for b', the radii are h-(s-1)/2 and h-(s+1)/2). At most one is the other selected member; t=1 is forbidden. If s=1 and h>=3, both b=2 and b=3 are witnesses, so again t=1 is forbidden. In the remaining m=4 case, t=1 can survive only for A={1,2} or {2,3}; t=2 is then forbidden at the outside attachment since d_2=2. Consequently k+|T|<=n+1 except possibly m=4,n=1. The set {1,2,t_1} in T_4,1 is DDD: the outside vertices 0 and 3 see respectively (3,2,1) and (2,3,4), establishing the exception and its upper bound.

Finally let k>=3, A a coset c mod g, with 1<=c<g, g odd. Every t=1,...,k-1 is forbidden. To see this, write h=floor(m/2); the two rays from 0 of length h contain selected radii c+ig and g-c+ig, respectively, whenever these do not exceed h. For k=3 the two radii c,g-c have opposite parity, and whichever matches t (1 or 2) is at least t. For k>=4 let q=floor(k/2)>=2. The two radii c+(q-1)g and g-c+(q-1)g have opposite parity, are at most qg-1<=h, and each is at least (q-1)g+1>=k-1 (use g>=3 and k=2q or 2q+1). Thus on one of the rays there is a selected radius a>=t of the same parity. If a>t, the point at radius b=(a+t)/2 on that ray has r(b)-r(b-a)=t. If b is outside A we are done. Otherwise a,b are congruent modulo g along that ray, so t=2b-a is congruent to a modulo g; the point of radius t on the ray is selected. The same conclusion holds when a=t. Since t<=k-1<h, the next radius t+1 exists on that ray and is outside A (g>=3), and its radius difference to the point t is t. Thus t is forbidden in all cases. With T nonempty this leaves at most n-k+1 tail members, proving k+|T|<=n+1. QED.

## 4. Closed singleton criterion and all odd-prime cycle lengths

For even m, dd_D>=2: the tadpole is bipartite, and opposite-part vertices have different parity of detour lengths from every outside vertex, so every singleton extends to a pair. Every attachment or positive-tail singleton also extends to the whole pendant path.

For odd m=2h+1, the exact condition dd_D=1 is:
* m an odd prime: n<h;
* m=p^e, p odd prime, e>=2: n<=(m-m/p)/2;
* m has at least two distinct prime factors: never.

Proof: fix a nonzero cycle vertex a. It can extend to a cycle-only coset of size >=3 precisely when some proper divisor g>1 of m does not divide a, because such a coset avoids 0 and reflection pairs, whereas every coset containing 0 of size >=3 was shown impossible in any DDD set. No 2-element cycle part is allowed for odd m. Thus if every such g divides a, then no enlargement of its cycle part is possible. In this case determine the smallest positive tail index allowed with the singleton. Reflect so a has radius s in [1,h]. For s<h, r(b)-r(b-a) on outside cycle vertices includes every t=1,...,s: along the short arc before a it gives positive values of parity s up to s-2; along the same ray after a it gives s; along the opposite arc at b=h+1,... it gives positive values s-1,s-3,..., covering the other parity. It cannot exceed s by the triangle inequality for the cyclic geodesic distance. For s=h, all t=1,...,h-1 occur by the same two arc calculations, but t=h cannot occur: equality in r(b)<=r(b-a)+r(a) requires a on a shortest 0-b arc, whose length would then exceed h if b differs from a. In both cases the attachment forbids d_a=m-s. The smallest allowed t is consequently s+1 if s<h, or h if s=h; in either case t<d_a, so no positive-tail witness is forced by (iv). If n is smaller than this least allowed index, the singleton cannot extend at all; otherwise it extends to the indicated pair.

When m is prime, the condition on proper divisors is vacuous and the largest least-allowed index is h. For a prime power with e>=2, the lcm of all proper divisors >1 is L=m/p, and the largest possible radius of a nonzero multiple of L is (m-L)/2<h. For at least two distinct prime factors p,q, lcm(m/p,m/q)=m, so no nonzero a can satisfy the condition. This proves the criterion.

Moreover for every odd prime m=2h+1,
dd_D(T_mn)=1 for n<h, and 2 for n>=h.
It remains to construct a maximal pair in the latter case. Use the cycle vertex a=h. For this singleton F(A)=[1,h-1] union {h+1}, as above. Put x=t-h+1 for any selected positive tail index and X the set of shifted indices, so X lies in [1,n-h+1], cannot contain 2, and every even x in X requires x/2-h to belong to X (by (iv)). In particular every singleton X has odd x. If |X|>=2, X is an odd-step progression x_0,...,x_0+lq. Its minimum x_0 must be odd (even would force a smaller element), and its next term x_1 is even and must force x_1/2-h=x_0, since this is smaller than x_1 and only x_0 precedes it. Therefore q=x_0+2h and every term x_i satisfies x_i+2h=(i+1)q.

Write N=n+h+1. Choose an odd prime P with 2h<P<=N and 2P>N: if N<2m take P=m (prime); otherwise Bertrand's postulate applied at floor(N/2) supplies such P. Then the singleton X={P-2h} is feasible (positive odd, in range). Any larger feasible progression containing it would have q>=2h+1>1 dividing P, hence q=P and its second term would require 2P<=N, contradiction. No proper cycle enlargement is possible because m is prime. Thus the pair consisting of a and t=h+(P-2h)-1 is maximal among *all* DDD sets. Combined with the singleton criterion this proves the formula. QED.

## 5. Reproduction and remaining questions

[Arithmetic checker](../sims/tadpole_agent4.py) independently compares the entire classified family against exhaustive native simple-path enumeration and direct DDD subset checking, not only extremal values. Local Python replay at max order 17: 105 parameter pairs, 3,407,678 proper nonempty subsets, 9,216 DDD sets, complete family equality; closed upper and singleton/prime formulas PASS. The analytic proofs above, not these finite diagnostics, cover all parameters.

General closed-form simplification of the exact lower-number arithmetic formula remains desirable (in particular even cycles and odd composite cycles). The formula already evaluates the lower number for every m,n in polynomial time and determines every maximal set. Independent reviewers should assess both the proof and whether this meets the original intended meaning of "determine"; do not count an original resolution before that gate. The Hamiltonian bound Conjecture 4.1 is separate and not resolved by this theorem.
