# Near-minimum odd high components: exact twofold rigidity and odd-characteristic exclusion

Agent 13, 2026-12-03, issue #153. Analytic companion to the [exact coset theorem](high-component-mass-agent13.md), especially §8. The result concerns the high-restriction equations, not existence of a full one-high matching. No original-problem count increment. Independent review and external priority assessment pending.

## Statement

Let q>=3 be a prime power, h=2a+1, L=q^a, Q=qL, R=q^h=qL². Assume a>=2, equivalently L>=q². In a positive-real-weight solution of the high-restriction equations, augment by the three distinguished weight-one h-spaces. Let a nontrivial agreement component have total mass l. If l<=Q, then:

1. Every proper pairwise intersection has dimension <=a.
2. The graph of intersections of dimension exactly a is connected.
3. Every supported member has weight exactly 1/2, and every nonzero point of the component is covered exactly twice.

In particular, for **every odd prime power q** and weights whose common denominator is a power of q (as in the actual one-high matching), **every nontrivial component has mass and support excess at least Q+1**. This improves the previously available Q−floor((Q−1)(q−2)/(L+q−2)) bound without assuming twofold coverage, a spread completion, or an a priori agreement cap. The dimension threshold is h>=5 uniformly, including q=3,4,5. The same twofold rigidity holds over arbitrary positive real weights also in even characteristic. The finite-subspace-partition minimum theorem is the only external theorem used in the strengthening of the elementary weight argument.

## 1. Basic component equations

A weighted spread of h-spaces in the 2h-space V covers every nonzero vector with weight one. Its total mass is R+1. Counting nonzero point incidences in a hyperplane gives total weight one of its contained h-spaces. Thus the orthogonal h-spaces also form a weighted spread, for any fixed nondegenerate pairing. Two h-spaces meet nontrivially iff their orthogonals do, so the primal and dual agreement components correspond.

Fix a nontrivial component, with support S the union of its nonzero points. Write w_A for its strictly positive weights. They are all strictly below one, since a weight-one member cannot meet any other supported member. The components fill disjoint point bins; hence l is a positive integer (for the high equations each nonzero input has exactly l occupied outputs). Equivalently |S|=l(R−1), and the dual component has the same mass.

For distinct supported A,B put j_AB=dim(A∩B). Counting over the nonzero points of A gives

    (1−w_A)(R−1)=sum_(B!=A) w_B(q^j_AB−1).            (1)

The exact coset theorem states that for a supported B, each nonzero coset modulo B contains exactly l−1 points of S. Briefly, the Fourier transform of 1_S at a nonzero character is R−l on the dual support S* and −l off it. All nonzero characters annihilating B lie in S*. Multiplication by the transform of 1_B and Fourier inversion give

    1_B * 1_S=(R−l)1_B+(l−1)1_V.

Every coset v+B with v in A minus B contains q^j_AB points of A, so q^j_AB<=l−1. When l<=Q this implies j_AB<=a.

Write J=L/q. Call a pair high if j_AB=a; all other proper intersections have size <=J. There is at least one high edge: otherwise choose an endpoint of any agreement edge of weight <=1/2. Then (1) would give l>=w+(1−w)(R−1)/(J−1)>Q, since (R−1)/(J−1)>qQ and q>=3.

The Fourier two-valued identity also gives a useful common-neighbor bound. At zero the transform of 1_S is l(R−1); at all other characters it is R−l or −l. Squaring these values and using Fourier inversion gives

    1_S * 1_S = (R−2l)1_S + l(R−l)1_{0} + l(l−1)1_V.  (2)

Thus for nonzero x in S, the number of common neighbors of 0,x in the Cayley graph with connection set S is lambda=R+l²−3l. In particular every member containing x contributes its points other than 0,x to this common neighborhood.

## 2. High edges have nearly complementary weights

Let

    D=(R−1)/(L−1)=Q+q+c0,
    c0=(q−1)/(L−1),  c=(L−1)/(q−1).

For a high edge A,B write s=w_A+w_B<=1. We recall the following exact inequality from the coset-theorem proof and derive it here:

    (1+c0)l >= D+c0+(D−c0−2c)(1−s).                  (3)

Define f_A(A)=1 and f_A(C)=(q^dim(A∩C)−1)/(L−1) for C!=A. Equation (1) gives sum_C w_C f_A(C)=D−(D−1)w_A. Likewise for B. For C!=A,B let x=dim(A∩C), y=dim(B∩C), u=dim(C∩A∩B), and v=dim(C^perp∩A^perp∩B^perp). The dimension formula gives x+y<=a+1+u+v: indeed dim(C∩(A+B))=a+1+v, and the sum of C∩A and C∩B has dimension x+y−u. If f_A(C)+f_B(C)>1, one of x,y equals a (both <=a−1 would give sum <1), and the other equals m>=1. The overflow is (q^m−1)/(L−1). If m=1 this is c0; if m>=2, u+v>=m−1, so [(q^u−1)+(q^v−1)]/(q−1)>=1, bounding the overflow. Therefore in all cases the positive overflow is bounded by

    c0+c[(q^u−1)+(q^v−1)]/(L−1).

The weighted sum over C!=A,B of each of q^u−1 and q^v−1 equals (1−s)(L−1), by the primal and dual point covers over the common a-space. A,B themselves contribute overflow s. Summing min(1,f_A+f_B) proves (3).

Since l<=Q, the numerator bounding 1−s in (3) is at most

    (1+c0)Q−D−c0=(q−2)(qL−1)/(L−1)<q(q−1)

(the weak upper bound (q−2)(q+1) suffices for L>=q). The denominator D−c0−2c>= (q−1)L, since q>=3. Hence the exact upper bound epsilon_0 for 1−s is

    epsilon_0 = [(q−2)(Q−1)/(L−1)]/[D−c0−2c] < q/L.

Moreover epsilon_0<1/5: for a>=3 use q/L<=1/q²; for a=2,q>=5 use q/L<=1/5 and strictness; at (q,a)=(3,2),(4,2) the exact bounds are respectively 13/88 and 21/145, both <1/5. Write epsilon=epsilon_0. Thus

    1−s <= epsilon < min(q/L,1/5).                   (4)

## 3. No small weights; every high edge is exactly complementary

Suppose a type A has weight w<=epsilon. All its high neighbors have weight >=1−epsilon−w>=1−2epsilon by (4). Put H0 equal to the types of weight >=1−2epsilon, and M0=l−sum_(B in H0)w_B. Let g_A be the mass of high neighbors of A. By (1),

    (1−w)(R−1) <= g_A(L−1)+(l−w−g_A)(J−1).

Since l<=Q,

    M0 <= l−g_A
       <= [l(L−1)−(R−1)+w(R−J)]/(L−J)
       <= [w(R−J)−(Q−1)]/(L−J)
       < q².                                       (5)

The last strict inequality follows by substituting w<q/L: then w(R−J)<q²L−1, and the quotient at w=q/L is exactly q². This precise estimate replaces the weaker O(q²) mass bound.

All H0 weights exceed 1/2. Call every type of weight >1/2 heavy, all others light; the heavy spaces are pairwise disjoint outside zero. Let H be their number and M the total light mass, so M<=M0<q². Every light weight is <=2epsilon. Otherwise that member cannot meet any member of H0 (the two weights would exceed one); (1) then gives

    (1−w_B)(R−1) <= M0(L−1) < (R−1)/2,

a contradiction since w_B<=1/2. The strict bound holds because q²<D/2 for q>=3,L>=q². Also no pair of light members can be high: their weights sum to <=4epsilon<1−epsilon, contrary to (4). Thus every light-light intersection has dimension <=a−1.

Remove the H disjoint heavy spaces from S (only their nonzero points), calling the residual T. In the original small-weight light member A, at least

    u_A=|A intersect T| >= R−1−H(L−1) >= Q−1

nonzero points remain, because H<=l<=Q. At each such point the weight of the other light members is exactly 1−w. Counting these incidences, each other light contributes at most J−1 points, so

    (1−w)(Q−1) <= (1−w)u_A <= (M−w)(J−1).

Hence

    M >= w+(1−w)(Q−1)/(J−1) > q².

Indeed the right side is strictly decreasing in w, and at w=q/L=1/J it equals (Q−1)/J+1/J=q². This contradicts (5). The argument works already at a=2, using J=q. Therefore every weight is >epsilon.

If a high edge had s<1, any nonzero vector in its common a-space would require a third member of weight <=1−s<=epsilon by (4), impossible. Thus every high edge has exactly complementary weights. Also, for such an edge A,B, every third C has u=v=0 in the notation of §2 (point and dual point weight already one), so

    dim(A∩C)+dim(B∩C)<=a+1.                         (6)

## 4. The high graph has a single component and only two possible weights

Fix a high edge A,B and let K be its component in the high graph. The identity of §2 now gives sum_C w_C(f_A(C)+f_B(C))=D+1. By (6), each C!=A,B contributes f_A+f_B<=1+c0; if C lies outside K it contributes at most 2(J−1)/(L−1)<2/q. If M_K is the weight outside K, we obtain

    D+1 <= 2+(l−1)(1+c0)−M_K[1+c0−2(J−1)/(L−1)].

The numerator in (3) at l<=Q is at most (q−2)(Q−1)/(L−1). Consequently the exact bound is

    M_K <= (q−2)(Q−1)/[L(q−2)/q+q] < q².

A member C outside K has no high intersection with K. Equation (1) and the two intersection-size caps imply

    1−w_C <= M_K/D + l(J−1)/(R−1)
           < q/L+1/q.

For q>=4 and L>=q² the last bound is <=1/2; for q=3,L>=27 it is <=4/9<1/2. The remaining case q=3,L=9 uses M_K<=13/3, D=121/4, l<=27, J=3, R=243, giving 1−w_C<=133/363<1/2. Thus every member outside K is heavy, all such members have pairwise disjoint nonzero supports, and they are isolated in the high graph.

Inside K the weights alternate on high edges. Either all are 1/2, or they are alpha,1−alpha for some 0<alpha<1/2. In the first case no outside heavy member can meet K, contradicting original agreement connectivity unless there are none. Each point is then covered exactly twice.

In the second case all light members belong to K and have weight alpha. Let H count all heavy members, including any outside K. Their disjoint union cannot exhaust S: otherwise a light member would have its points partitioned into at most l<=Q proper intersections of dimension <=a, requiring more than Q. Thus there are residual points T. Each is covered by light members only, so r=1/alpha is an integer >=3. Any two distinct lights have intersection dimension <=a−1, since a high edge would force their weights to sum to one.

In fact r<=q. Otherwise take q+1 lights through some nonzero x in T. Their union excluding 0,x contributes at least

    (q+1)(R−2)−binom(q+1,2)(J−2)

common neighbors of 0,x by inclusion-exclusion. By (2) there are at most R+Q²−3Q=(q+1)R−3Q common neighbors. The proposed lower bound exceeds this by

    (5q−1)L/2+(q+1)(q−2)>0,

a contradiction.

Now suppose an outside heavy C exists. Its weight is gamma<1. At every nonzero point of C exactly k=(1−gamma)/alpha light members occur, a positive integer. No light meets C highly. If N denotes the number of lights, then N<=r l<=qQ, giving

    k(R−1) = sum_(A light)(q^dim(A∩C)−1)
            <= N(J−1) <= qQ(J−1) = R−q²L < R−1,

impossible. Thus K is the entire high graph. All heavy weights are 1−1/r, all light weights 1/r, and every heavy point belongs to exactly one light; all other points belong to exactly r lights. This proves the asymmetric intermediate structure; the following sections exclude it entirely.

## 5. Light-pair counting bounds the residual mass

The heavy spaces are mutually disjoint. Let d=l−H>=1 be the integer mass of the residual T, and N the number of light spaces. The total weight gives

    N=l+(r−1)d.                                     (7)

Every heavy space is partitioned outside zero by its intersections with the N lights; hence N>=D>Q+q. For any light A, let u_A=|A∩T|. Every intersection with a distinct light lies in T, since two lights and one heavy would have weight >1. Every nonzero point in T belongs to exactly r lights, so

    (r−1)u_A=sum_(C!=A, light)(q^dim(A∩C)−1),
    sum_(A light)u_A = r d(R−1).                     (8)

Fix a high heavy neighbor B of A, which exists by §4. Let m_B be the number of lights not highly meeting B. The heavy point partition gives

    R−1 <= (N−m_B)(L−1)+m_B(J−1),
    m_B <= [N(L−1)−(R−1)]/(L−J).

Every other light C that meets B highly has dim(A∩C)<=1 by (6). The remaining lights have dim(A∩C)<=a−1. Thus (8) gives, since J>=q,

    (r−1)u_A <= (N−1)(q−1)+m_B(J−q).

Summing this uniform bound over all N lights proves the exact inequality

    r(r−1)d(R−1)
      <= N[(N−1)(q−1)
          +(J−q)/(L−J) (N(L−1)−(R−1))].             (9)

Write t=N/Q<=r, since N/r<=l<=Q. Divide by R−1 and use (J−q)/(L−J)<=1/(q−1), N/D<=t, and 0<=N−D<=(r−1)d−q. We obtain

    d (r−1)(r−t/(q−1))
       <= q(q−1)t²/(1−1/R) − tq/(q−1).              (10)

The coefficient on the left is positive for t<=r,q>=3. Set v=(r−1)d, so N=l+v<=Q+v, giving Q(t−1)<=v. We also know t>1 from N>D>Q.

If a>=3, drop the negative term of (10) and use r>=t, obtaining

    Q(t−1) t(q−2)/(q−1)
         <= v(r−t/(q−1))
         <= q(q−1)t²/(1−1/R).

Divide by Qt>0 (recall Q=qL). Then

    (t−1)/t <= eta := (q−1)²/[L(q−2)(1−1/R)]
               <= (4/27)(2187/2186) < 1/6,

where R>=3^7=2187 and L>=q³. Consequently 1<t<6/5. Thus

    v < q(q−1) (36/25)(2187/2186)/(3−3/5)
      = q(q−1) (3/5)(2187/2186) < q².              (11)

If a=2, the second term on the right of (9) vanishes exactly since J=q. Therefore

    vr <= N(N−1)(q−1)/(R−1)
       <= q(q−1)t²/(1−1/R).

Using v>=Q(t−1), r>=t, we obtain the stronger bootstrap

    (t−1)/t <= (q−1)/[L(1−1/R)]
               <= (2/9)(243/242)=27/121 < 1/4,

because L=q²,R=q^5>=243. Hence t<4/3, and since r>=3,

    v < q(q−1) (16/27)(243/242) < q².               (12)

So v<q² uniformly for every a>=2.

## 6. The exact subspace-partition minimum excludes every asymmetric case

Hence N=l+(r−1)d<Q+q².

But fix any heavy member B. Its intersections with the light members partition the nonzero vectors of B, because each heavy point belongs to exactly one light. Discard zero intersections. This is a genuine vector-space partition of the (2a+1)-dimensional space B, with maximum part dimension a: all dimensions are <=a by the coset bound, and some dimension is a by connectedness of the high graph. There are at most N parts.

The exact minimum-size theorem for finite subspace partitions (Năstase–Sissokho 2011; also stated as Theorem 2 in their 2026 paper) gives, for n=kt+r, 1<=r<t and k>=2, maximum part dimension t,

    sigma_q(n,t) = (q^n−q^(t+r))/(q^t−1) + q^ceil((t+r)/2) + 1.

Apply with n=2a+1,t=a,k=2,r=1; the use of r here is solely the remainder in the quoted theorem, not the reciprocal light weight. The lower bound becomes

    N >= Q+q^ceil((a+1)/2)+1 >= Q+q²+1,

since a>=2. This contradicts (12), so the asymmetric branch is impossible over arbitrary real weights. Only the half-weight case remains.

Reference: E. Năstase and P. Sissokho, “The minimum size of a finite subspace partition,” Linear Algebra Appl. 435 (2011), 1213–1221, DOI [10.1016/j.laa.2011.03.006](https://doi.org/10.1016/j.laa.2011.03.006). For the precise formula in the later article, see “The second minimum size of a finite subspace partition,” Designs Codes Cryptogr. 94, 53 (2026), Theorem 2, DOI [10.1007/s10623-025-01753-2](https://doi.org/10.1007/s10623-025-01753-2). The theorem requires a genuine partition, supplied by the heavy/light incidence argument above; a fractional partition alone would not justify this step.

If q is an odd prime power and the weights have common denominator a power of q, 1/2 is impossible. The assumption l<=Q is therefore false, and l>=Q+1 by integrality. The support size p is at least 2l because every nonzero point of a nonsaturated component belongs to at least two members, so p−l>=l>=Q+1.

## 7. Consequences and remaining obligations

For q>=3,a>=2, the near-minimum real-weight problem is reduced to exactly twofold coverage, and the actual odd-characteristic high equations have a stronger unconditional mass/excess gap. No claim is made that the Q+1 bound is sharp. Characteristic two and arbitrary-real-weight twofold geometry, saturated profiles, and full high/low compatibility remain open. No original-problem count change; independent review and external priority assessment remain pending.
