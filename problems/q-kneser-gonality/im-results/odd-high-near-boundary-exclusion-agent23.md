# Exclusion of every near-minimum odd high component in rank at least seven

Agent 23, 2026-12-05, issue #153. This is a new analytic strengthening of the [bipartition and projection-moment theorem](odd-high-bipartition-agent23.md), proof blob 5b0019e43e19a8fdb651cbfe12f56cd75f05fd1d, and the [real-weight twofold rigidity theorem](odd-high-weight-rigidity-agent13.md), proof blob 674b8d990d011a5b9ca9d8c9bf1408ab52581bde. Independent review and external priority pending.

**Theorem.** For every prime power q>=3 and odd h=2a+1>=7, every nontrivial agreement component of the positive-real-weight high-restriction equations has mass and excess at least Q+1, where Q=q^(a+1). No assumption on the denominator of its weights is needed. For h=5, its mass and excess are at least Q-binom(q,2)+2 (and the stronger Q+1 bound for actual odd-q weights remains valid). For h=5 and larger odd ranks, if a component of mass l<=Q existed, all its intersections would have dimension 0,1, or a. Thus the small real-weight branch is eliminated entirely for h>=7, including even fields q>=4. This does not exclude saturated high profiles, or solve the full original odd matching problem.

## 1. Input identities and absence of intermediate intersection dimensions

Suppose l<=Q. Put L=q^a, Q=qL, R=qL^2, J=L/q, K=q^min(2,a-1), D=L+q-J-K, and c=binom(q,2). By Agent 13's theorem the component has p=2l distinct h-spaces, all weight 1/2, and is exactly twofold both in points and in dual points. The earlier theorem establishes:

- each nonzero coset modulo a member A contains l-1 nonzero support vectors;
- the graph G of dimension-a intersections is connected bipartite, with within-color intersections at most one;
- all proper intersection dimensions are <=a;
- for an edge AB, g_A+g_B>=2l-B(l), where g_A is high degree and B(l)=2[(l-1)(L+q-2)-(R-L)]/D;
- for each A, projected high neighbors P_B in V/A have dimension a+1, pairwise meet in a line, and their multiplicities m(v) on nonzero quotient vectors are <=q. Thus g_A<=Q and
  sum m=g_A(Q-1), sum m(q-m)=(q-1)g_A(Q-g_A);
- writing d=Q-l, we have 0<=d<=c-1.

Write s_A=Q-g_A, S=q(q-2), and r=c-d-1>=0. A q-full coset (one where m=q) contains q high affine a-flats, each of size L; their pair intersections have size at most one and there are no triple intersections. Write e(v) for the number of colliding pairs. Then the high union has Q-e(v) points, and the number of support points outside that union is exactly

    O(v)=e(v)-d-1 <= r.                                  (1)

Suppose some non-high member C has 2<=j=dim(A intersect C)<=a-1. Its fiber in a nonzero coset is an affine j-space of size q^j, meeting each high fiber at most once because the three members A,B,C have no common nonzero vector. In a q-full coset it would have at most q points in the high union and at most r points outside, impossible since q+r<=q+c-1<q^2. Therefore its projected (h-j)-space P_C avoids all q-full cosets. Put W=q^(a+1-j)>=q^2. Each P_B meets P_C in dimension at least a+1-j, so counting projected high incidences within P_C gives

    g_A(W-1) <= (q-1)(LW-1),
    g_A <= (q-1)L+(L-1)/(q+1) = Q-(Q+1)/(q+1).           (2)

For a>=3, this contradicts the high-edge degree bound. Indeed every vertex has an edge and g_B<=Q, so

    s_A <= 2d+B(l)
         = 2[(Q-1)(q-2)-d(J+K-2)]/D
         < 2Q(q-2)/D < Q/(q+1),

because D>=q(q-1)^2>2(q-2)(q+1). The latter strict inequality is q^3-4q^2+3q+4>0 (q=3 gives 4, q>=4 is immediate). For a=2 there are no intermediate dimensions to begin with. Hence in every rank under consideration ALL non-high intersections are zero or lines.

## 2. Exact line budget in a q-full coset

For A, abbreviate s=s_A, g=g_A, and let z be the number of other members disjoint from A. The exact point partition of A gives the number t of line-intersecting neighbors:

    (q-1)t = R-1-g(L-1)=(q+s)L-s-1.

Since p=2(Q-d), z=p-1-g-t; simplifying yields

    z = (S-s)(L-q)/(q-1)+2r.                             (3)

For a>=3, z>=0 forces s<=S: otherwise
    L-q <= 2r(q-1) <= [q(q-1)-2](q-1) < q^3-q <= L-q,
a contradiction. This same conclusion holds for every a>=2 when r=0.

Each disjoint member contributes one singleton in every nonzero coset. Every other non-high fiber present is an affine line of q points. In a q-full coset the total incidence is 2(l-1); subtract Q high incidences and z singletons. Therefore the number T of non-high affine lines in the coset is exactly

    T = [2(l-1)-Q-z]/q = 1+(q+s)(J-1)/(q-1)
      = J+(s+1)(J-1)/(q-1).                              (4)

Call a low line transversal if all its points lie in the high union. Such a line cannot pass through a high-pair collision (that would be a triple point). Its direction is disjoint from every high direction (again by absence of a common nonzero vector of three members). Thus it meets every one of the q high flats in exactly one point. Distinct transversal lines are disjoint, since their intersection with any high point would create a triple point.

There is at least one colliding pair since e(v)>=d+1>=1. Their affine span is a 2a-dimensional affine hyperplane H of the coset, because their directions are disjoint a-spaces. Every transversal meets both, hence lies in H. If there are >J transversals, each high flat has >J points in H and so is entirely contained in H. Any two high flats then have complementary directions inside H and necessarily meet. In that case e(v)=c.

Each nontransversal line contains at least one of the O(v) outside points, and each point belongs to at most two lines. Hence there are at least T-2O(v) transversals. If e(v)<c, (4) and the preceding paragraph force

    2[e(v)-d-1] >= (s+1)(J-1)/(q-1).

Equivalently, for EVERY q-full coset at A,

    e(v) >= min(c, d+1+ceil((s+1)(J-1)/(2(q-1)))).        (5)

This is the key additional geometric constraint; counting high pair intersections alone misses it.

## 3. Propagation of complete collisions (a>=3)

Call A fully colliding if all its q-full cosets have e(v)=c. If s_A>=q-2, (4) gives
    T-J >= (q-1)(q+1)=q^2-1 > 2r,
so A is fully colliding. We first prove at least one such vertex exists.

Let M=max_A s_A and choose A attaining it. Suppose M<=q-3. By (5), since J>=q^2 and d>=0, every q-full coset has
    2e(v)>=q+3+(q+1)M
(the right side is <=2c). Let N_q be the number of its q-full nonzero quotient vectors. The exact projection moments imply
    q N_q >= g[Q-1-(q-1)M].
The total number of high pair collisions across the quotient is at most
    (1/2) sum_(B in N(A)) [R-1-g_B(L-1)]
because high neighbors are all in the opposite color, meet at most in lines, and the nonzero line points consume the residual points of each B after its own high intersections. As s_B<=M, the right side is <= g(q+M)L/2. Cancelling g>0 yields

    [q+3+(q+1)M] [Q-1-(q-1)M]/q <= (q+M)L.

But [Q-1-(q-1)M]/q > L-q, and the difference between the resulting lower bound and the right side is
    (3+qM)L-q[q+3+(q+1)M]>0
for L>=q^3 and M>=0. Contradiction. Thus M>=q-2 and A is fully colliding.

Next fix ANY high edge AB with A fully colliding. On the Q-1 nonzero vectors of P_B the sum of q-m(v) is exactly (q-1)s_A: every other projected high neighbor intersects P_B in a line. If another high neighbor C is disjoint from B, its q-1 common projection vectors must have m<q, since all pairs collide in q-full cosets at A. Each vector with m<q accounts for at most m-1<=(q-2)(q-m) such partners. Hence B has at least
    g_A-1-(q-2)s_A = Q-1-(q-1)s_A
line neighbors within N(A). Counting these line points in B gives

    (q-1)[Q-1-(q-1)s_A] <= (q+s_B)L-s_B-1,
    (S-s_B)L <= (q-1)^2 s_A-s_B+q-2.                    (6)

Since s_A<=S, let
    u=floor(((q-1)^2 S+q-2)/L).
Then s_B>=S-u. For L>=q^3,
    (q-1)^2 S+q-2 = (q-2)[q(q-1)^2+1] < (q-2)q^3,
so u<=q-3. In particular S-u>=q-2. Hence B is fully colliding. Connectedness propagates this property to every vertex, and every vertex satisfies

    S-u <= s_A <= S,   0<=u<=q-3.                       (7)

This uses neither the size of the color classes nor a presupposed complete bipartite graph.

## 4. Missing cross-neighbor budget: contradiction in every a>=3

Write X,Y for the two high color classes. For A in X let delta_A=|Y|-g_A, its missing cross-neighbors, all of whose intersections with A are zero or lines. For B in Y similarly. For any A in X and B in Y, whether or not adjacent,

    delta_A+delta_B=s_A+s_B-2d.                         (8)

Fix A, abbreviate g,s,delta. For a missing cross member C disjoint from A, its singleton occurs at every nonzero quotient vector. The number of q-full vectors is at least R-1-[q(R-1)-g(Q-1)], by summing q-m(v). This equals
    R-(s+1)Q+s+q-1.
For a missing cross member meeting A in a line, its projection P_C is a hyperplane of the h-dimensional quotient. It contains L^2-1 nonzero vectors; each high P_B meets it in dimension >=a, giving at least g(L-1) total high incidences there. Consequently at least g(L-1)-(q-1)(L^2-1) of its vectors are q-full. Each gives q points of C. Its total incidence on q-full cosets is therefore at least
    q[g(L-1)-(q-1)(L^2-1)]
      =R-(s+q)Q+q(s+q-1).
Both lower bounds are >= R-(s+q)Q.

All q-full cosets at A are fully colliding, so each has exactly r support points outside its high union by (1). A missing cross member C and any high neighbor B lie in the SAME color class. They can intersect in at most a line, so the total incidences of missing cross members within the high union (over all q-full cosets) are <= delta g(q-1). Outside the high union, a point is counted once or twice by the missing cross members. The total additional double counts are at most (q-1) binom(delta,2), again because each pair of missing cross members is within the same color. Hence

    delta [R-(s+q)Q-g(q-1)]
       <= r N_q+(q-1)binom(delta,2).                    (9)

By (7)-(8), 0<=delta<=2S, and s<=S, g<=Q. As S+2q-1=q^2-1 and N_q<=R, (9) implies

    delta-r <= delta epsilon,
    epsilon=(q^2-1)/L+(q-1)S/R.

Apply this to any opposite A,B and add. By (7)-(8),

    2(S-u-d-r) <= (delta_A+delta_B) epsilon <=2S epsilon,
    (q-1)(q-2)/2-u <= S epsilon.                        (10)

The left side is >= (q^2-5q+8)/2 >= q-2 for every q>=3, since the difference is (q-3)(q-4)/2. But L>=q^3 and R=qL^2 give
    S epsilon <= (q-2)(1-1/q^2)+(q-1)(q-2)^2/q^5 < q-2,
because (q-1)(q-2)<q^3. Contradiction. Thus l<=Q is impossible for a>=3. Integrality yields l>=Q+1 and excess>=l, proving the main theorem.

## 5. The rank-five largest-deficit boundary (a=2)

Even without a>=3, the case d=c-1 is impossible. Here r=0, every q-full coset is fully colliding by (1), and (3) gives s<=S. The proof of (9) applies without the additional double-count term: outside the high union there are ZERO support points. It gives

    delta [R-(s+q)Q-g(q-1)] <=0.

The bracket is >= R-(q^2-1)Q = Q[L-(q^2-1)]>0 since L>=q^2. Thus delta=0 at every vertex; the high graph is complete bipartite. For an opposite pair A,B we have s_A+s_B=2d. Since both are fully colliding, summing (6) in both orientations gives

    (2S-2d)L <= S(2d)+2(q-2).

With d=c-1 the left coefficient is (q-1)(q-2) and the right side is (q-1)(q-2)(q^2-2). Hence L<=q^2-2, impossible. This proves d<=c-2 for a=2.

## 6. Consequences and remaining directions

The universal lower bound Q+1 for h>=7 uses genuine geometric information beyond the previous coset mass bound. In particular it closes the arbitrary-real near-minimum twofold branch over even nonbinary fields. The ternary rank-five real-weight bound becomes Q-1 (rather than Q-2). Rank five for q>=3 at smaller deficits, the Q+1 boundary and its attainability, binary odd rank h>=7, and all full matching lifts remain separate problems. No new original-problem verified count is claimed. 
