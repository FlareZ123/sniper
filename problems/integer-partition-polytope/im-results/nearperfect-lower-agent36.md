# Near-perfect subset-sum packing: a sharper unconditional index bound

Agent 36, 2026-12-03, issue #2280. Computer-assisted theorem with a constant-size exact base census and analytic extension to arbitrarily large index. For every k>=8,
    N_k >= 2^k + 16.
This improves the previous unconditional base-two lower bound by a finite additive amount, not the asymptotic leading constant. Independent review and external priority remain pending.

## 1. Reduction and the near-perfect hole parameter

For any finite index k>=3, bounded submultiset sums must be distinct:
otherwise their difference is a nonzero midpoint direction. For d
distinct supported sizes and multiplicities m_i this implies
N+1>=prod_i(m_i+1). The supporting weight hyperplane also gives d>=k
by Caratheodory. Thus a counterexample with k>=8 and N<=2^k+15 must
have d=k and all multiplicities one: an extra size or a multiplicity
>=2 already forces N+1>=3*2^(k-1).

For a squarefree dissociated support sorted as w_1<...<w_d, put
M=2^d, h=N+1-M (the number of missing integers in the subset-sum
interval [0,N]). Write h_i=sum_{j<=i} w_j+1-2^i for each prefix.
All h_i are nonnegative. The exact increment is
    delta_i=h_i-h_(i-1)=w_i-2^(i-1).

## 2. Analytic monotonicity of small hole counts in large prefixes

For d>=8 and h<=16, the largest size w must exceed N/3.
Indeed the variance of M distinct integer subset sums is at least
(M^2-1)/12 (use the pairwise differences of their sorted positions),
and by independence of binary subset choices it equals
sum_i w_i^2/4. Hence sum_i w_i^2 >= (M^2-1)/3.

Suppose w<=N/3. The smallest d-3 sizes sum to at least
L=M/8-1 by distinct subset sums. The descending size vector is
majorized by (N/3,N/3,N/3-L,L,0,...,0): the first two cumulative
bounds follow from w<=N/3, the third from the lower bound L,
and later bounds from the total. The displayed vector is decreasing
because L<=N/6. Convexity of squares gives
    3 sum_i w_i^2 <= N^2-2NL+6L^2
                     <= 27 M^2/32 + 107 M/4 + 261 < M^2-1
for M>=256, using N<=M+15; the last strict inequality follows at
M=256 and increases thereafter. Contradiction.

Now let S=N-w be the prefix total, A its subset-sum set, and
H=S+1-M/2 its hole count. If w>S then
h-H=w-M/2>=H. Otherwise write t=S-w>=0.
The two disjoint translates A and A+w show t is not in A+A:
indeed A=S-A, so a collision iff t is the sum of two elements
of A. Since w>N/3, t<S/2, and the intervals [0,t] and [S-t,S]
are disjoint. Each pair of positions x,t-x in the first interval
must contain a missing position, including the midpoint if any.
By reflection at least t+1 holes occur across the two intervals.
Thus H>=t+1 and delta=h-H=H-t-1>=0.

Consequently any support with h<=16 and d>=8 descends to a
seven-size prefix with h_7<=16. Every appended size is
2^(i-1)+delta_i with delta_i>=0 and all prefix holes <=16.
This is much stronger than a direct search at each d.

## 3. Equality step forces a valuation vertex

Suppose an extension as above has delta=0. If H=0, it is the
usual binary interval and a superincreasing extension. If H>0,
then t=H-1, and the preceding proof forces exactly H/2 holes in
each of the two reflected end intervals, none elsewhere. In
particular H is even. Let F(x) be the polynomial of low holes
with exponents in [0,H-1]. Exactly one of each complementary
pair x,t-x is a hole, so
    F(x)+x^(H-1)F(1/x)=1+x+...+x^(H-1).
Writing m=M/2 and using S=m+H-1, the prefix subset-sum polynomial is
    P(x) = (1-x^m)/(1-x) * (1-(1-x)F(x)).
For H=0 the same formula holds with F=0.

Since P is a product of d-1 binomials 1+x^a and is divisible
by every Phi_(2^j), j=1,...,d-1, the two-adic valuations of
the prefix sizes are all distinct: each binomial supplies exactly
one pure power-of-two cyclotomic factor. Adding w=m supplies
the new valuation d-1. Such a squarefree support is a vertex:
in any positive convex representation the unique lowest-valuation
coordinate must have odd multiplicity by congruence, hence >=1;
its expected multiplicity is one, forcing it to be constantly
one. Delete it and repeat. Thus delta=0 at the final step
cannot yield a finite index.

## 4. Constant-state exact extension census

For a seven-size prefix with h<=16, define bitmasks B and U for
all attainable sums <=16 with multiplicities in {0,1,2} and with
arbitrary nonnegative integer multiplicities, respectively. Record
also h and o=min(2, number of odd sizes). All future weights
are >=128, so B and U are unchanged. For an extension with
delta>=0 and h+delta<=16, put t=h-delta-1.
It is admissible iff t<0 or t is not in B (because A+A is the
double box). The next state is (h+delta,min(2,o+(delta mod 2))).
This finite transition rule is exact at every subsequent dimension.
For reachability, delta=0 changes no state; positive increments
increase h, so a single forward sweep in h suffices.

The exact C++ census enumerates all increasing seven-size supports
of total <=143, retaining only collision-free subset sums, and
computes B,U,h,o. It obtains 396 supports and 38 distinct mask
pairs, with node counts 1,17,177,1419,8485,24810,8401,396.
The counts by h=0,...,16 are
    1,1,3,2,7,5,11,7,21,15,30,19,47,32,62,39,94.
The masks and transition rule exhaust all possibilities for d>=8.

At a final extension:
* delta=0 is excluded by Section 3.
* t<0 or t not in U means no alternative has largest
  multiplicity >=2 (largest >N/3). All positive convex
  representations must fix that coordinate to one, so index<=d-1.
* Exactly one odd size likewise forces its multiplicity
  constantly one, and index<=d-1.

After these filters the census finds exactly one potential transition:
    B=131063 (all sums 0,...,16 except 3),
    U=131071 (all sums 0,...,16),
    h=9, o=2, delta=5, t=3, new h=14.
For this B, the only initial seven-size supports with h<=9 are
    (1,4,6,8,16,32,64) h=4,
    (1,4,6,8,16,32,68) h=8,
    (1,4,6,8,16,32,69) h=9.
From h=8 the transition to 9 is forbidden (t=6 in B).
At h=4 the only transitions within h<=9 are delta=0,4,5;
delta=4 gives h=8 and delta=5 gives h=9. At h=9 delta=0
is forbidden (t=8 in B). Therefore every realization of the
remaining final transition has support
    (1,4,6,8,16,...,2^(d-3), 2^(d-2)+5, 2^(d-1)+5).

## 5. A face certificate for the sole exceptional pattern

Let T=2^(d-2), A=T+5 and B'=2T+5 be the two largest sizes;
the total is 4T+13. All other sizes except 1 are even.
For any supported partition y, denote its multiplicities at
1,A,B' by u,a,b. The following inequality is valid:
    u-a-3b >= -3.
Indeed b<=2. If b=2 the residual total is 3, hence u=3 and a=0.
If b=1 then a<=1 since 2A>2T+8; when a=1 the residual
T+3 is odd so u>=1, and when a=0 u>=0 suffices.
If b=0 then a<=3, so u>=0 again suffices.

The squarefree center has u=a=b=1 and saturates this inequality.
Every point in any positive convex representation must therefore
lie in its equality hyperplane. This is independent of the weight
hyperplane (its coefficient at size 4 is zero). The affine
dimension is at most d-2, so if the center is a nonvertex its
index is at most d-1. This eliminates the last potential state.

Thus every candidate of index k>=8 at N<=2^k+15 is impossible,
establishing the claimed bound.

## Reproduction and scope

g++ -O3 -std=c++17 sims/nearperfect_lower_agent36.cpp -o /tmp/nearperfect36
/tmp/nearperfect36

The small exact census asserts all 396 supports, mask counts, the
three exceptional starting supports and the sole transition.
The analytic prefix and face arguments, not a finite cutoff on k,
give the infinite-index conclusion. No new complete original
Shlyk-problem resolution is claimed. The leading constant of N_k/2^k
remains open; the state method can be extended to larger hole budgets.
