# Co-label saturation: a stronger independence obstruction and a reduced girth-six frontier

Agent 13, 2026-12-04, #3195. Author-level analytic companion to WOWII 253, not an additional original solution. Independent mathematical review and scoped external priority remain pending.

## 1. Saturation identity

Use the notation of [the independence restriction](girth-six-independence-agent13.md) and [full-label transport](full-label-transport-agent13.md). In a hypothetical counterexample, take any minimum total dominating set S of size k, F=G[S], alpha=alpha(F), c=k-alpha, H the vertices of degree at least k, t=|H|. All high vertices belong to S. Let X be the outside vertices meeting H, and let r_x=|N(x) intersect H| for x in X. Write j_x=deg_G(x), f_a=deg_F(a), d_a=k-f_a, e_a=|N_G(a)-S| for a in H, D=sum_{a in H} d_a. The known cap is beta=max_{a in H} min(alpha,1+alpha(F-B_2(a))). Each j_x is at most beta; each degree class below k has at most t-1 members. We have t>=2(k-beta)+2 and alpha+2 beta>=2k+1.

Let P be the high co-label graph. Its edges represent unique common outside neighbors. For each a in H, set
    s_a=1+sum_{b in N_F(a)}(f_b-1),
    delta_a=alpha-s_a-deg_P(a).
The set of a and its distance-two vertices, together with all P-neighbors, is independent in F (girth at least six and co-label distance at least four), so delta_a>=0. Define
    delta=sum delta_a,
    Delta=beta(t-1)-|X|,
    E=sum_{a in H}(e_a-d_a),
    Q=sum_{x in X} binom(r_x-1,2),
    h_b=|N_F(b) intersect H|,
    Lambda=sum_{b in S}h_b(3-f_b),
    w=alpha+2 beta-2k-1,
    Z=Lambda-2 beta+t w.
Here delta,Delta,E,Q,w are nonnegative. Pair uniqueness and the identity r-1=binom(r,2)-binom(r-1,2) give |X|=D+E-|P|+Q. Also 2|P|=t(alpha-1)-sum_b h_b(f_b-1)-delta and D=kt-sum_b h_b. Substitution proves the exact identity
    delta+2(Delta+E+Q)=Z.                                      (1)
Since h_b<=f_b and f_b>=1, each h_b(3-f_b)<=2. Consequently Z<=2(k-beta)+tw.

## 2. Positive-part incidence charge

Fix x in X and a in N(x) intersect H. The j_x-r_x remaining incidences at x can be represented by distinct selected labels: use the actual low selected neighbors of x and one selected neighbor of every outside neighbor of x. None of these representatives is in B_2^F(a) or P(a): the first restriction follows by closing a cycle of length at most five; the second holds for low labels by definition of P, and for a representative b in H by the cycle a-x-y-b-z-a, where y is its outside neighbor and z is the unique outside common neighbor of a,b. All vertices in this cycle are distinct by the earlier disjointness and triangle exclusion. Therefore
    j_x-r_x <= k-|B_2(a)|-deg_P(a)=c-f_a+delta_a.
As f_a>=1, g(j,r)=max(0,j-r-c+1) satisfies g(j_x,r_x)<=delta_a. Summing over the high incidences gives
    sum_{x in X} r_x g(j_x,r_x) <= sum_{a in H}e_a delta_a
                              <= (k-1)delta+(alpha-1)E,        (2)
using d_a<=k-1 and delta_a<=alpha-1.

For j>=c+2 and every integer r>=1,
    r max(0,j-r-c+1)+2 binom(r-1,2) >= j-c.                   (3)
Indeed put u=j-c>=2. For r=1 equality holds, and r=2 gives 2(u-1)>=u. For r>=3 and u<=r-1, (r-1)(r-2)>=u. For u>=r the left side equals r(u-r+1)+(r-1)(r-2), is at least u when u=r, and increases with slope r>=1 thereafter.

The beta(t-1) available slots of degree 1 through beta have exactly Delta unoccupied-by-X slots. Each missing slot costs at most beta-c in the band j>=c+2. The inherited count inequalities imply beta>=c+1. Equations (1)–(3) imply the necessary all-order inequality
    (t-1)(binom(beta-c+1,2)-1) <= (k-1) Z.                     (4)
To see the last step explicitly, the occupied band charge is at most (k-1)delta+(alpha-1)E+2Q; add at most (beta-c)Delta, then use (1) and the nonnegativity of its terms.

## 3. Analytic consequences (no enumeration)

**The maximal-cover slice is impossible:** if k=3c+1 and c>=2, the inherited restrictions force beta=alpha=2c+1, w=0 and t>=2c+2. From (4),
    (2c+1)c(c+3)/2 <= (3c)(2c)=6c^2.
This requires (2c+1)(c+3)<=12c, i.e. (2c-3)(c-1)<=0, impossible for c>=2. In particular every k=19 profile with minimum cover c=6 is excluded. Thus only covers c<=5 need to be enumerated at k=19.

More generally, because 2(k-beta)/t<1, (4) and t>=2c+2 give
    ((2c+1)/(2c+2))(binom(beta-c+1,2)-1)
        < (k-1)(alpha+2 beta-2k).
For integer beta<=alpha the difference of the right side minus the left increases with beta: its one-step increment is 2(k-1)-((2c+1)/(2c+2))(beta-c+1)>0. Setting beta=alpha yields
    (2c+1)( (k-2c)(k-2c+1)-2 )
        < 2(2c+2)(k-1)(k-3c).                                (5)
For any sequence of hypothetical counterexamples with k tending to infinity and c/k tending to a positive limit a, divide (5) by 2(2c+2)k^2 to get (1-2a)^2/2<=1-3a. Hence a<=(sqrt(5)-1)/4. If c/k tends to zero the bound is automatic. In particular every such sequence satisfies
    liminf alpha(F)/k >= (5-sqrt(5))/4 = 0.690983... .
This strictly strengthens the earlier universal asymptotic threshold 2/3. It applies to every choice of minimum TDS.

## 4. Exact slot-cost filter

Substituting (1) into (2) also yields
    sum_{x in X} [r_x g(j_x,r_x)+2(k-1)binom(r_x-1,2)]
       +2(k-1)Delta+(k+c-1)E <= (k-1)Z.                     (6)
For the compatible-high-label cap M_j of the previous census, relax each of the t-1 slots at degree j to any high multiplicity 0<=r<=M_j. Assign costs
    C_j(0)=2(k-1),
    C_j(r)=r g(j,r)+(k-1)(r-1)(r-2)+(k+c-1)r, r>=1.
The actual occupancy has total multiplicity D+E>=D; its cost is at most (k-1)Z+(k+c-1)D by (6). The relaxed minimum at multiplicity >=D is obtained by taking all negative marginal increments and the cheapest further increments up to D. These increments are nondecreasing: the first is g(j,1)+c-k+1<=0, the second is at least k+c-2, and from r>=2 the second difference of r max(0,j-r-c+1) is at least -2, while the quadratic contributes 2(k-1). The argument is valid also if M_j=0. Thus a sorted integer list of marginal increments, each repeated t-1 times, gives an exact necessary filter. The new C++ census includes (4) before compatible-slot enumeration and this cost test afterward; neither rejects a realizable graph. Core sharding partitions the old exhaustive generator by its deterministic core index, without changing the generation or representative rules.

## 5. Stronger full-label linear rows

For the full-label relaxation write R=N(x) intersect S, r=|R|, q=j-r. Use the full co-label graph P_* on S, e_a actual outside degree, m_a the inherited lower bound (d_a for high, private-outside requirement for low), s_a as before, D_a=alpha-s_a. The full partner deficit delta_a*=D_a-deg_{P_*}(a)>=0. For every x labeled a,
    q<=c-f_a+delta_a*.
Positive-part summation gives
    sum_{x:a in R}[max(0,q-c+f_a)+m_a(r-1)-D_a] <= 0.        (7)
Indeed sum max <= e_a delta_a* <= D_a e_a - m_a deg_{P_*}(a), and deg_{P_*}(a)=sum(r-1).
For every integer 1<=u<=D_a,
    sum_{x:a in R}[u 1_{q-c+f_a>=u}+m_a(r-1)-u]
        <= m_a(D_a-u).                                      (8)
If n is the count of such incidences, then u n<=m_a delta_a*+u(e_a-m_a): when delta_a*<u the count is zero; otherwise the right side is at least u e_a. Substituting proves (8).

The [outside-edge Hall theorem](edge-hall-slots-agent13.md) gives a stronger score version. Define sigma(R,j)=j+sum_{a in R}(f_a-1). On an outside edge xy the F-neighborhoods of all labels in R_x union R_y are disjoint (pairwise F-distance at least three), so its F-neighborhood surplus is precisely sum(f_a-1). Thus sigma_x+sigma_y<=k, even without the common-partner penalty.

For any selected subset J and integer threshold h, sources are outside x with sigma_x>=h. Every target has sigma_y<=k-h. Put U_y=union_{a in R_y}B_2(a), and let rho bound the number of labels in J of any positive-q source. Then counting oriented edges, or label-weighted oriented edges, respectively gives
    sum_{source x: R_x intersects J} q_x
      <= sum_{target y} min(q_y,alpha(F[J-U_y])),
    sum_{source x}|R_x intersect J| q_x
      <= sum_{target y} min(rho q_y,alpha(F[J-U_y])).         (9)
The reason is that all source-neighbor label sets at a target are disjoint and their union is independent and outside U_y. These bounds are valid even if source and target classes overlap, since oriented edges are counted. The implementation uses each h=1,...,k, restricts J to the union of possible positive-q source labels, and computes rho from the compatible columns. A type with sigma>=k and q>0 is automatically impossible by h=k. Equations (7)–(9) extend the previous integer LP; the exact nonnegative-dual certificate and complete residual-multiset verifier are unchanged in principle.

## 6. Reproduction and status

New files: [shardable C++ census](../sims/cover_core_hall_agent13.cpp), [full-label Hall LP](../sims/hall_frontier_agent13.py), [integer-only certificate verifier](../sims/verify_hall_frontier_agent13.py). Compile with g++ -O3 -std=c++17. Census arguments are k,c_min,c_max,output,shard_index,shard_count (zero-based). For k=19, c=1..5 suffices by Section 3. The workflow wowii253-hall-frontier.yml runs all those cover sizes and checks each exact residual certificate; no numerical optimizer status alone is accepted. At this checkpoint the analytic results are proved; the enlarged finite k=19 computation is not yet asserted complete. Unrestricted girth-six conjecture remains open within this project; independent review and external priority pending.
