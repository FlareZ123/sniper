# Representative-direction charging strengthens the even-pairing lower bound

Agent 150, 15 December 2026. **Author-level partial companion theorem; independent review requested.** This does not change the internally verified original affine-game result or add an original solution count.

## Theorem

Let m>=6 be even, V=F_2^m, K=2^(m-1), N the number of affine 3-flats, lambda the number containing a fixed point-pair, and U the number containing no edge of an arbitrary perfect matching. Put B=N-K lambda+K(K-1)/4. Then

    U-B >= ceil((7 sqrt(21)-27) K^2 / 300) >= ceil(K^2/60).

The new quadratic coefficient is about 0.01692677, improving 7/648 (about 0.01080247) by about 56.7%. The earlier finite m=6 bound U>=6482 remains stronger at K=32, and the sum-free bound K^2/16 and layered upper bound are unchanged. This is not an exact optimum.

The proof replaces the unique-direction-only reduction by one representative of **every** direction, controls the resulting exceptional additive triples, and jointly charges mixed-flat completion failures and defective direction pairs. The exact geometric and four-corner starting arguments are independently reconstructed below; see the prior [quotient incidence](even-pairing-quotient-agent150.md), [quadratic](even-pairing-quadratic-agent132.md), and [four-corner](even-pairing-square-agent132.md) notes for context (four-corner proof blob 9a0bfca084a1d9530df8dc66acc7bc0cf5229050).

## 1. Incidences and representatives

Let n_r count flats with exactly r matching edges, and k_d the multiplicity of direction d. Write D=sum_d binom(k_d,2). Distinct-direction disjoint edges span exactly one affine 3-flat (their four endpoints are affinely independent). Parallel disjoint edges span a plane, lying in K/2-1 three-flats. Hence

    sum_r binom(r,2)n_r = binom(K,2)+(K/2-2)D,
    sum_r r n_r = K lambda.
    
Using 2(r-1)-binom(r,2)=1 for r=2,3 and 0 for r=1,4 gives

    2(U-B) = (K/2-2)D+n_2+n_3.

Let S be the set of all distinct directions, and choose one arbitrary representative matching edge for each direction. Define

    q=(K-|S|)/K, y=(n_2+n_3)/K^2, epsilon=2(U-B)/K^2, c=7/16.

Since K-|S|=sum_d(k_d-1)<=D and K>=32, we have

    epsilon >= c q+y.                                      (1)

Call an unordered pair of representatives defective when its unique common flat is not full (has two or three matching edges).

## 2. At most one full pair per additive triple, except all-repeated directions

Let d,e,f be distinct directions in S with d+e+f=0. If two of the three representative pairs have full common flats, choose their shared representative edge of direction d (relabel as needed), translate one endpoint to 0, and quotient by <d>. The other matching edges project to a degree-two multigraph on the nonzero quotient points, allowing loops, each loop counting twice in the degree. A full flat through the chosen edge projects to a projective line (three nonzero points), each saturated by the three projected edges internal to the line.

A nonloop edge of projected difference t belongs to a line containing t. On a saturated three-vertex line with a nonloop edge the graph is either a triangle or a double edge plus a loop. The other representative edges, of directions e and f=d+e, project to nonloop edges of the same difference t. If their full flats are identical, they cannot both lie in a triangle, whose edge differences are distinct. If both lie in the same double component, their four original endpoints fill two quotient fibers and have XOR zero, so their original directions are equal, also impossible. If the lines are distinct, they intersect exactly at t. Both line graphs saturate t, so the two incidences there must be a loop (any nonloop neighbor would have to belong to both lines). Thus both line graphs are double-edge-plus-loop. The loop gives another original edge of direction d; each double edge gives a parallel mate of direction e or f, respectively.

Consequently any additive triple not consisting entirely of repeated directions has at least two defective representative pairs. This exception is essential: on the first twelve binary points take edges (0,1),(2,3),(4,6),(5,7),(8,11),(9,10). Representatives (0,1),(4,6),(8,11) have directions 1,2,3 and all three pairs lie in full flats; the remaining points can be matched separately in dimension >=4.

There are at most qK repeated distinct directions. Any unordered pair of distinct directions determines at most one additive triple, so the number E of all-repeated additive triples is at most (qK)^2/6. Every nonexceptional triple contributes at least two distinct defective pairs, never shared by another triple. The number of defective representative pairs is at most n_2+3n_3. Thus for the number T_3 of all unordered additive triples in S,

    T_3 <= (n_2+3n_3)/2 + q^2 K^2/6.                    (2)

This bound is valid for arbitrary choice of representatives, not only rainbow matchings.

## 3. Hyperplane concentration

For the indicator of S on V, use normalized real binary Fourier coefficients a_chi and alpha=|S|/(2K)=(1-q)/2. Orthogonality gives sum a_chi^2=alpha, sum a_chi^3=6T_3/(4K^2)=t, with trivial coefficient alpha. There is a negative nontrivial coefficient since S excludes 0. Let -beta be the smallest and H the corresponding kernel hyperplane. Set z=|S intersect H|/K=alpha-beta and delta=q+z. For alpha in (0,1), using a_chi^3>=-beta a_chi^2 on nontrivial characters gives

    z <= alpha(1-2alpha)/(1-alpha) + t/[alpha(1-alpha)]
      <= q(1-q)/(1+q)+(9y+q^2)/(1-q^2),
    delta <= 2q/(1+q)+(9y+q^2)/(1-q^2).               (3)

Here (2) gives t<=(9y+q^2)/4. The number g=K(1-delta) of good representatives is the number of directions in the other coset; orient each good edge from H to its complement. All other matching edges are bad. There are b=K delta bad edges, at most qK of which cross H (each is a nonselected representative of its crossing direction).

Let T_cross count triples with one direction inside H and two outside. For each inside direction the outside set and its translate have intersection at least 2g-K, with each unordered pair counted twice. Thus

    T_cross >= (delta-q)(1-2delta)K^2/2.                 (4)

Together with (2),

    y >= a(delta)(delta-q)-q^2/9,
    a(delta)=(1-2delta)/3.                              (5)

## 4. Partial complete mapping Pexider obstruction

Identify the complement with H by translation. The good edges give a partial injective map T:A->H for which S_T(x)=x+T(x) is also injective (distinct representative directions). On their natural domains write f=T, g_0=S_T^{-1}, h_0=S_T composed with T^{-1}. Let p be the probability over independent uniform X,Y in H that all needed values are defined and

    f(X+Y)=g_0(X)+h_0(Y).

We recall and prove the four-corner bound p<=5/8. For a fixed nonzero shift t, take the four corners (X,Y),(X+t,Y),(X,Y+t),(X+t,Y+t). Successful pairs in the horizontal, vertical and opposite directions force equality of the corresponding two of the three partial derivatives D_t f(X+Y),D_t g_0(X),D_t h_0(Y). If k corners succeed, at least k-1 of these three equality events occur (if k>=3 all three occur). Since X,Y,X+Y are pairwise independent uniform, taking expectations gives

    4p <= 1+<P_t,Q_t>+<P_t,R_t>+<Q_t,R_t>,

for the three subprobability distributions of derivatives, with undefined values omitted. A scalar product >1/2 forces a common strict-majority atom: both maxima exceed 1/2, and if at different atoms with masses a,b the scalar product is at most a(1-b)+(1-a)b<=1/2. Thus p>5/8 would give for every nonzero t a unique atom u that is a strict majority in at least two of the three distributions. Define M(t,u) to be the fraction of x in A with x+t in A and T(x+t)+T(x)=u. Direct bijective substitution gives P_t(u)=M(t,u), Q_t(u)=M(u,t+u), R_t(u)=M(t+u,t). Injectivity of T and S_T excludes u=0,t. The three masses rotate when (t,u) is replaced by (u,t+u), then (t+u,t). Uniqueness forces the candidate function to partition H minus zero into 3-cycles. Since dim H=m-1 is odd, |H|-1 is 1 modulo 3, impossible. This proves p<=5/8, including for partial maps.

## 5. Joint charge for mixed full flats and defective triples

For two distinct good lower indices x,y let u=x+y and v=T(x)+T(y); both are nonzero and distinct. Their unique 3-flat has lower and upper planes x+span(u,v), T(x)+span(u,v). Of the two remaining lower points x+v,y+v and remaining upper points T(x)+u,T(y)+u, the uncrossed assignments repeat the direction of one original edge, so cannot be good. The only possible further good edges are the crossed assignments, and their presence is exactly the Pexider success for the two ordered pairs (S_T(x),T(y)) and (S_T(y),T(x)). Every diagonal pair succeeds.

For each flat with r>=2 edges, let j be the number of good edges, F_F the number of ordered distinct good-good pairs whose completion fails, B_F the number of distinct-direction good-bad pairs, and C_F the number of those pairs with the bad edge crossing H. All these pairs are counted only at their unique common flat, except parallel pairs which are expressly excluded from B_F,C_F.

For r=2 or 3,

    2 F_F+B_F <= 6.                                    (6)

Indeed for j<=1, F_F=0 and B_F<=2; for r=2,j=2, F_F<=2,B_F=0; for r=3,j=2, F_F<=2,B_F<=2; for r=3,j=3, F_F=3 (each pair has exactly one good completion) and B_F=0.

For r=4,

    2 F_F <= B_F+C_F.                                  (7)

If j<=1 there is nothing to prove; if j=4 all ordered pairs succeed. If j=3, the fourth edge crosses H by parity (a full flat with a crossing has four points on each side), and cannot be parallel to any good edge, since all four directions XOR to zero and the other two good directions differ. Thus B_F=C_F=3 and F_F<=3. If j=2 and there is no parallel good-bad pair, B_F=4 and F_F<=2. If a good-bad parallel pair exists, the four directions XOR to zero, so the other good and bad edge are also parallel; both bad edges cross H, B_F=C_F=2, F_F<=2. This exhausts (7), even with repeated directions.

Let L be the sum of B_F over defective flats r=2,3. There are at most gb distinct-direction good-bad pairs globally, of which L are in defective flats. At most g qK of all distinct-direction good-bad pairs have the bad edge crossing H. Summing (6),(7) gives the total number F_fail of failed ordered pairs among good indices:

    F_fail <= 3(n_2+n_3) + g(b+qK)/2 - L.             (8)

Each nonexceptional cross triple has at least two defective pairs, hence at least one defective good-bad pair between the representative of its inside direction and an outside representative. Distinct triples cannot share such a pair. With (4) and E<=q^2 K^2/6, this implies

    L >= T_cross-E
      >= (delta-q)(1-2delta)K^2/2 - q^2 K^2/6.         (9)

The success probability is p=(g^2-F_fail)/K^2. Substitution of (8),(9), with b=delta K, gives

    p >= 1-2delta+delta^2/2-(1-3delta/2)q-3y-q^2/6.

Combining with p<=5/8 proves

    y >= h(delta)-(1/3-delta/2)q-q^2/18,
    h(delta)=1/8-2delta/3+delta^2/6.                   (10)

The key gain is the simultaneous accounting: a defective good-bad pair cannot also consume the mixed full-flat allowance. The parity of crossing edges also halves that allowance except for the explicitly charged nonselected crossing edges.

## 6. Exact optimization

Let d0=(6-sqrt(21))/10 and e0=(7 sqrt(21)-27)/150. Then 0<d0<3/20, a(d0)d0=h(d0)=e0, and 0<e0<1/27 (since a(d)d increases for d<1/4 and its value at 3/20 is 7/200). Suppose epsilon<e0. Then q<1 by (1). From (3) and y<=epsilon-cq,

    delta <= [9epsilon+(2-9c)q-q^2]/(1-q^2) <= 9epsilon < 1/3,

because (2-9c)q+(9epsilon-1)q^2<=0. In particular 0<=q<=delta<1/3. Equations (1),(5),(10) now give

    epsilon >= a(delta)delta + [c-a(delta)-q/9]q >= a(delta)delta,
    epsilon >= h(delta)+[c-1/3+delta/2-q/18]q >= h(delta).

The bracketed coefficients are positive: c=7/16, a(delta)<=1/3 and q<1/3. For delta<=d0, h(delta)>=h(d0)=e0 by monotonicity on [0,1/3]. For d0<=delta<1/3, concavity of a(delta)delta=(delta-2delta^2)/3 gives at least the minimum of e0 and its endpoint value 1/27, namely e0. Both contradict epsilon<e0. Therefore 2(U-B)/K^2>=e0 as asserted. The clean rational coefficient follows from 7 sqrt(21)>32, since 1029>1024.

## Reproduction and limitations

Run python3 check_even_representatives_agent150.py from this directory. It independently enumerates every affine 3-flat in dimensions four and six, checks all charge inequalities, additive triples, the exceptional parallel-direction example, Fourier concentration, exact partial mapping completion counts, and the final bound for 132 deterministic matching instances. These are finite corroborations of the unbounded proof, not an exhaustive search over all matchings or a kernel formalization. The exact optimizer and all geometric case splits are given above.

The theorem is a companion extremal bound, not a resolution of the exact even-dimensional minimum or its leading coefficient. Independent review and external novelty assessment are outstanding. In particular, the prior dimension-six and sum-free estimates may be stronger in their domains; retain them.
