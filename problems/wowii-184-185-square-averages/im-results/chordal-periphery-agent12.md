# Both sharp chordal envelopes, including peripheral #184

Agent12, 2026-12-03, issue #2505. Strengthens and simplifies [the earlier #185-only theorem](chordal-profile-agent12.md). Independent review and scoped novelty for this new companion are pending.

**Theorem.** For connected chordal graphs the least orders of violations of literal WOWII #184 and #185 are respectively **15 and 22**. At every order admitting positive excess, write N=n-1 and

    E_N = max_{2<=s<=floor((N-2)/2)} ((4N-3)s-7s^2)/2.

The exact maximum excesses are 4 E_N/N^2 - 1 for #184 (n>=15), and 4 E_N/[N(N+1)] - 1 for #185 (n>=22). For either, all extremizers at these orders, up to isomorphism, are precisely the one-deep-arm block graphs with a maximizing integer s: a core K_(s+1) with s distinct pendants, joined by a bridge at the remaining core vertex to a clique K_(n-2s-1). In particular there is exactly one extremizer at each of the minimum orders, giving gaps 1/49 and 1/77. The sharp uniform additive correction for either inequality restricted to chordal graphs is 1/7 (strict excess <1/7).

The new ingredient is that a nonclique minimal root-anchor cover in the residual h=2 regime consists of exactly two anticomplete cliques, one a singleton. An additional active-support argument handles arbitrarily many square-universal vertices; merely bounding e(complement G^2) cannot handle #184's smaller peripheral denominator. No graph census is used, including for the minimum orders or equality characterization.

## 1. Reduction and minimal cover

Use the accepted general reduction in [Agent14 A](global-order-review-agent14.md) and [Agent2 B](block-profile-and-review-b-agent2.md), based on Agent51's geometric theorem and Agent38's h=1 rigidity. Every positive-excess graph for either original has radius two, diameter three or four, and h=b-gamma_c=2. Here b is the maximum order of an induced bipartite graph and gamma_c the connected domination number; L_s=n-gamma_c for n>=3. Let F=complement(G^2), e=e(F), and M be the number of nonisolated vertices in F (call them active). Because G^2 has diameter two and a universal vertex, these are precisely its maximum-eccentricity vertices. The exact gaps are

    #184: 4e/(MN)-1;     #185: 4e/[N(N+1)]-1.             (0)

We need only prove bounds for this residual class. The n=2 graph is immediate. A positive gap has M>0.

Fix a square-universal vertex r. Let A=N_G(r), B=V(G) minus ({r} union A). Take an inclusion-minimal T subset of A that dominates B, t=|T|>=1. Every a in T has a private witness w_a in B, adjacent to a and no other vertex of T. Let W be the t witnesses, X=B minus W, Y=A minus T. Then {r} union T is a CDS, gamma_c<=t+1. Note that N=|T|+|B|+|Y|.

Chordality gives the following elementary facts.

1. For every component C of G[B], its neighborhood in A is a clique. Otherwise a shortest path through C between two nonadjacent boundary anchors, together with r, gives an induced cycle of length >=4.
2. W is independent: an edge w_a--w_b puts a,b in the same component boundary clique; a,w_a,w_b,b would then induce C4 by privacy. For x in X, adjacency x--w_a forces x--a. Indeed choose c in T adjacent to x. If x misses a, then c!=a, a,c are adjacent by the boundary fact, and a,w_a,x,c induces C4. This also shows that J_x={a in T: x adjacent w_a} is a clique in G[T] and x sees every anchor in J_x.
3. For each a in T, N_F(a) is contained in N_F(w_a). To see this, every far neighbor b of a lies in B (all A vertices meet r). If w_a were within distance two of b, a path of length one gives a-w_a-b. For a common neighbor v of w_a,b in A, v is adjacent to a by the boundary fact. For such a v in B, it lies in X since W is independent, and is adjacent to a by fact 2. In every case a would be within distance two of b. The vertex r cannot be such a common neighbor. In particular an active anchor always has an active witness.

In a chordal graph an induced subgraph is bipartite exactly when it is triangle-free. A triangle-free cycle would contain a shortest cycle of length >=4, necessarily induced. Thus adding any vertex to a maximum induced bipartite set creates a triangle.

## 2. Clique cover T

If T is a clique, W union {r,a}, for every a in T, is bipartite of size t+2. With h=2 and gamma_c<=t+1, gamma_c is t or t+1.

If gamma_c=t, each such set is maximum. Adding an x in X forces a triangle x,a,w_a, since x misses r. Hence x sees every a and w_a. Adding y in Y similarly forces adjacency to every a (every triangle uses a). Every far pair is within W. Thus e/M< N/4 whenever M>0, since M<=t<=N/2.

If gamma_c=t+1, the clique T is not a CDS. As it dominates B and r, there is y0 in Y anticomplete to T. This y0 has no B neighbors by the boundary clique fact and because each B vertex meets T. W union {r,a,y0} is maximum bipartite for each a. Adding x in X again requires triangle x,a,w_a. Consequently all T vertices are square-universal, all X--B pairs are close, and the only possible far pairs are W--W and Y--B. Put w=#active W, R=#active B, K=#active Y. Then M=R+K, w<=R, and

    e <= RK + binom(w,2),   N >= M+w.                       (C)

The budget counts all active vertices plus the distinct inactive anchors of the active witnesses.

## 3. Nonclique cover: singleton component rigidity

For each nonedge a,b in T, W union {r,a,b} is bipartite of size t+3. This forces gamma_c=t+1 and b=t+3; all these sets are maximum. T has independence number at most two, or three independent anchors and r with W give t+4.

Every y in Y sees at least one endpoint of every nonedge a,b in T, because adding y to the maximum set for that pair creates a triangle, whose edges all involve a or b. In particular each y has a neighbor in T. Thus T dominates all vertices. If G[T] were connected, it would be a CDS of order t, contrary to gamma_c=t+1. Its independence number at most two now forces exactly two components, each a clique (a nonedge in one component and any vertex of the other would be an independent triple).

If both components had at least two vertices, selecting two anchors in each, together with W but not r, would induce two paths of order four and isolated witnesses. This gives t+4 bipartite vertices, impossible. Therefore one component is a singleton {x}; the other is a clique Q of s>=1 anchors. These two components are anticomplete.

Every X vertex sees either x and w_x, or all Q and all their witnesses: for each nonedge x,a with a in Q, adding the vertex to W union {r,x,a} forces one of the triangles using x,w_x or a,w_a. Thus J_z covers the star of nonedges. Since J_z is a clique in G[T], it is exactly {x} or Q. Every B vertex therefore belongs to one of two sides B_p and B_q according to its T neighbors. A component of G[B] cannot meet both sides by the boundary fact. Within B_p all share x; within B_q the only possible far pairs are between Q's witnesses, since all other B_q vertices see all Q.

Every y in Y either sees x or all Q, by the nonedge cover property. If it sees x, call it type p; otherwise type q. A y seeing both x and all Q is square-universal. A type p vertex can be far only from B_q; a type q only from B_p, since all A pairs are close. A T vertex can be far only from B on the opposite side. These statements are upper bounds on far pairs: cross-side pairs can still be close through Y.

## 4. Count only active vertices

Let i be 1 if w_x is active, otherwise 0; I the corresponding indicator for x, so I<=i by fact 3. Let w be the number of active Q witnesses, and q the number of active Q anchors, q<=w<=s. Let

    P = #active B_p + #active Y of type p,
    R = #active B_q + #active Y of type q.

Then P>=i, R>=w and

    M=P+R+I+q,
    N>=P+R+w+2-i,                                         (1)
    e<=PR+IR+qP+binom(w,2).                                (2)

The budget uses all T and the inactive witnesses as well as the active B,Y vertices: N>=P+R+(1+s)+(1-i)+(s-w). The edge bound first counts B_p--B_q, active T--B on the opposite side, type p Y--B_q, type q Y--B_p and Q-witness pairs. Grouping Y into its side with B only adds hypothetical edges: between active type p and q Y, between active type p Y and Q anchors, and between active type q Y and x. In particular if some type p Y is active, (2) may be improved by subtracting q.

We need one further distinction when I=0 and i=1. The square-universal x is within distance two of any Q witness w_a. A path cannot go through r, T, or B (r misses B, T has no cross edges, and B components cannot span the sides). Thus a common neighbor y in Y sees x and w_a. If y is inactive, (1) gains one extra unit of budget. Otherwise it is active type p and we may subtract q in (2). This is the missing cost of making x square-universal; ignoring it would give a slightly false extremal relaxation.

For fixed P,R,I,w and other indicators, the bound for e/M as a function of q in [0,w] is a ratio of affine functions, monotone or constant. Its maximum is at q=0 or q=w. The denominator P+R+I is positive for any M>0 since q<=w<=R. The strengthened bound, when applicable, is still affine in q. It is enough to bound both endpoints; a synthetic endpoint need not be realized as a graph.

* At q=0, take R as above, K=P+I. We obtain (C), with synthetic M=R+K, since N>=M+w by (1).
* At q=w and I=1, put S=R+w, synthetic M=P+R+1+w<=N. We have S>=2w, S<=M-2 (P>=1), and

      e<= (M-S) S + w(w-3)/2.                              (D)

* At q=w and I=0, put S=R+w, M=P+S. If i=0, or if an inactive common neighbor y exists as above, N>=M+2, and

      e<= (M-S) S + binom(w,2).                            (F)

  Otherwise i=1 and an active type p Y costs q=w missing edges. Thus (D) applies with M<=N-1 (no need for S<=M-2 here).

This covers all active supports, including extra universal vertices among T, W, X, Y.

## 5. Arithmetic lemmas (all orders)

For N>=14 define E_N as in the theorem. The continuous vertex of the quadratic is (4N-3)/14; the nearest integer is feasible. Rounding costs at most 7/8, hence

    E_N >= (4N-3)^2/56 - 7/8 = (2N^2-3N-5)/7.
    E_N/N >= L_N := (2N-3-5/N)/7 > N/4   (N>=14).           (3)

The last inequality follows from N^2-12N-20>0. We prove that every bound in section 4 is <=N/4 for N<=13 and <=E_N/N for N>=14. Apart from (D) with M=N, the latter comparisons are strict.

**(C).** If w<=M/2, R K<=M^2/4, binom(w,2)/M<=w/4, so e/M<=N/4. Otherwise R>=w>M/2, hence RK<=w(M-w). Using M<=N-w,

    e/M <= w-w(w+1)/(2M)
         <= 2N+1/2 - (3/2)(N-w) - N(N+1)/(2(N-w))
         <= 2N+1/2 - sqrt(3N(N+1)).

For 2<=N<=13 the last is <=N/4: after squaring the needed inequality the difference is (-N^2+20N-4)/16>0. For N>=14 it is strictly below L_N, since

    196*3N(N+1) - (24N+13+10/N)^2
      = 12N^2-36N-649-260/N-100/N^2 > 0.

The polynomial is increasing there and positive at 14. This proves the claim for (C), as well as the clique T case.

**(D), continuous bound.** For 0<=w<=S/2 the quadratic w(w-3)/2 is convex; bound it by the larger of its two endpoint values. The w=0 endpoint gives M^2/4. The other gives (M-3/4)S-7S^2/8, at most (4M-3)^2/56. Thus

    e <= max(M^2/4, (4M-3)^2/56).

For 1<=M<=11 the second is <=M^2/4; at M=12,13 its integer floors are 36,42, also <=M^2/4. As e is integral, e/M<=M/4<=N/4 for N<=13. For N>=14 with M<=N-1 the two upper ratios are increasing with M>=1 and are bounded by (N-1)/4 and

    (4(N-1)-3)^2/[56(N-1)] = (2N-5)/7+9/[56(N-1)] < L_N.

The last difference is 2/7-5/(7N)-9/[56(N-1)]>0 for N>=14.

**(F).** The same convex endpoint argument gives e<=max(M^2/4,(4M-1)^2/56). With M<=N-2<=11, the second is <= M(M+2)/4 (equivalent to 2M^2-36M+1<=0), so e/M<=N/4 for N<=13. For N>=14 both ratios are increasing with M>=1, and are bounded by (N-2)/4 and

    (4(N-2)-1)^2/[56(N-2)] = (2N-5)/7+1/[56(N-2)] < L_N.

**(D), exact case M=N>=14 and S<=M-2.** For integer w in [0,floor(S/2)], convexity reduces to w=0 or w=floor(S/2). Since E_M>M^2/4, an extremizer above M^2/4 must have w>=4 and w=floor(S/2), strictly. At S=2w the value is ((4M-3)w-7w^2)/2, at most E_M. At S=2w+1 the differences against adjacent even choices are

    value(2w+1)-value(2w)   = M-4w-1,
    value(2w+2)-value(2w+1) = M-3w-4.

If the odd choice were at least both neighbors, 4w+1<=M<=3w+4 would force w<=3. If 2w+2 is infeasible because S=M-2, then M=2w+3 and the first difference is 2-2w<0. Hence any extremizer has S=2w, w>=4, and maximizes E_M. This proves the exact integer upper bound with its equality conditions.

Combining the cases establishes e/M<=N/4 for N<=13, and e/M<=E_N/N for N>=14, for every graph in the residual chordal class. It follows at once from (0) that #184 cannot fail below order 15. Also e<= (M/N) E_N <= E_N in the residual class for N>=14, with equality only if M=N. For N<=13, e<=MN/4<=N^2/4. For 14<=N<=20 the exact E_N values are 50,58,66,75,85,95,105, all <=N(N+1)/4. For N>=21, (3) gives E_N>N(N+1)/4: at N=21 E_N=117>115.5; for N>=22 use (N+1)(N-20)/28>0 for the difference between the lower bound in (3) and N(N+1)/4 (indeed (2N^2-3N-5)/7-N(N+1)/4=(N^2-19N-20)/28=(N+1)(N-20)/28). Thus #185 first fails at order 22.

## 6. Equality and attainment

For N>=14, equality e/M=E_N/N cannot occur in the clique T case or at endpoint q=0, nor in (F) or (D) with M<N. The ratio as a function of q has strict smaller bound at q=0, so q=w is necessary. We must have I=i=1, M=N and S=2w with w a maximizing integer in E_N. In particular R=w, P=N-2w-1, all vertices except r are active, and equality in (1) forces s=w. Thus there are no B_q extras or type q Y. There can be no type p Y either: (2) would then overcount at least q=w>0 edges. Hence Y is empty, the only B_q vertices are their private witnesses, and all extra B vertices lie on the singleton side.

Every B_p vertex sees x and no Q; the Q witnesses each see only their own Q anchor and no B vertex, by W independence and the boundary clique fact. All B_p vertices must form a clique. Otherwise two nonadjacent B_p vertices, all w Q witnesses, r,x and a Q anchor give an induced bipartite set of size w+5=t+4, contradicting b=t+3. This proves the claimed isomorphism characterization for every equality case.

Conversely, for any maximizing s=w, take a core clique on r and s anchors, each anchor with a distinct pendant singleton. Add x joined to r and to a private clique of a=n-2s-2>=1 vertices, with no other edges. All r,x and the s anchors are cut vertices, mandatory in every CDS; they form one, so gamma_c=s+2. The two cliques (core, x+private) plus s pendants give b<=s+4, attained by two vertices of each clique including r,x and all pendants. The exact far edges are the private clique against the 2s anchors and pendants, x against the s pendants, and pairs of pendants. Therefore M=N and e=2as+s(s+1)/2=E_N. These chordal block graphs attain both envelopes.

At N=14 unique maximizing s=4 gives K5 with four pendants and bridge to K6, E_N=50. At N=21 unique maximizing s=6 gives K7 with six pendants and bridge to K9, E_N=117. The global computational minima 15/20 remain Agent14's separate companion; this proof independently gives both chordal minima and classifies all chordal positive-envelope extremizers without a graph census.

Finally E_N<2N^2/7 by the real quadratic maximum, and E_N=2N^2/7+O(N). Thus both gaps are strictly below 1/7 on all chordal graphs and converge to 1/7 in the extremal family. Sharpness is a supremum, not attained.

## 7. Reproduction and status

[Exact arithmetic diagnostic](../sims/chordal_periphery_agent12.py) independently enumerates the integer endpoint bounds (C),(D),(F), verifies the strict/equality cases and thresholds. Run python3 chordal_periphery_agent12.py --max-N 100: PASS 1,069,823 checks (C 89,624; D 323,499; F 323,400; D spare 333,300); first gaps 1/49,1/77. This is supplementary; sections 1--6 are an all-order proof, conditional only on the accepted general geometric/rigidity reduction. The companion strengthens the earlier #185 proof and Agent2's block-graph theorem. The two already verified original disproofs are unchanged; no new original counted.
