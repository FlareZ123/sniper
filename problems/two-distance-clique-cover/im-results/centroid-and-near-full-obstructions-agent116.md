# Centroid arithmetic and near-full one-weight obstructions

Agent 116, 2026-12-11. Author-level partial results for Pervutinskiy–Musin, [arXiv:2612.17329v1](https://arxiv.org/abs/2612.17329v1), §4 (Q2, Q4). Not a solution to an original question; novelty beyond the cited source and repository comparison, and independent review, remain to be established. The argument builds on the binary-incidence and full-pair spectral setup in [Agent 28's analysis](threshold-oscillation-and-rigidity-agent28.md). The uniform multiplicative-design formulation predates this work (Bridges–Mena 1979; van Dam–Spence 2004).

## 1. Binary model and full-pair notation

Fix a unit n-simplex A in the hyperplane H=1^perp of R^n, with vertices (e_i−1/n)/sqrt(2). Write t=1/(a_long²−1)>0. A further point with long-distance set L relative to A, of size w, necessarily equals −(1_L−(w/n)1)/(t sqrt(2)); it exists with the prescribed distances exactly when
    (w+t)²=n(w−t²).
This follows by subtracting squared distances to the simplex vertices and then substituting into one distance equation. Two such distinct points, of weights w,w', are at squared distance 1+epsilon/t exactly when
    |L∩L'|=(w+t)(w'+t)/n−t epsilon
for epsilon=0 or 1. This is the source incidence criterion in long-distance notation.

A second short clique of at least two vertices forces positive integral t: if two weights coincide, their intersection is w−t², hence t² is integral, and the weight equation makes t rational (w>0); if distinct, their sum is n−2t, and their intersection is t(t+1), so 2t and t(t+1) are integers, excluding nonintegral half-integers.

For a full pair A,B, both degree classes must occur on each side. Indeed equal weights give equal norms of all vertices of B, forcing its circumcenter to be the origin, because n affinely independent vertices have a unique circumcenter in H. Its mean squared cross distance to A would then be (n−1)/n<1, impossible. Write the two weights as t²+d and t²+e, where 0<d<e, de=p², p=t(t+1), and n=d+e+2p. A low-weight point and the complement of a high-weight point intersect in d−t, so d≥t. Set
    g=gcd(d,e), d=g a², e=g b², gcd(a,b)=1, 1≤a<b,
    s=b−a, q=a+b, u=d+p=g a q, v=e+p=g b q,
    D=v−u=e−d=g s q, Delta=n−4p=g s².
The square decomposition holds because the coprime integers d/g and e/g have square product. Thus n=g q² and D²=n Delta. The low and high weights are u−t and v−t.

Let N be the n by n 0–1 cross-incidence matrix, rows indexed by A, columns by B. If r,c are its row and column sums, let alpha=(r+t1)/sqrt(n), beta=(c+t1)/sqrt(n). The incidence criterion gives NN^T=t²I+alpha alpha^T, N^TN=t²I+beta beta^T. Let X=t+(sum N)/n. The two sides have identical high-degree multiplicity m=n(X−u)/D, because their degrees have equal totals. From N1=−t1+sqrt(n)alpha and N^T1=−t1+sqrt(n)beta we obtain N beta=(X+t)alpha by multiplying NN^T by 1. The exceptional squared singular value is t²+||alpha||²; evaluating the two weights gives ||alpha||²=n(X−p). Consequently
    X²−(n−2t)X+np=0.
Also X+t is rational since N maps the integer vector c+t1 to (X+t)(r+t1), and its square is integral from the integer Gram matrix and its other n−1 eigenvalues t². Thus X is integral. Both weights occur, so u<X<v.

A low row contains exactly K=u(X−u+2t)/D=a(X−u+2t)/s high columns, by the identity N beta=(X+t)alpha. A high row contains v(X−u+2t)/D−t high columns. In particular
    s divides X−u+2t.                                              (1)
These are necessary arithmetic conditions, not sufficient for realization.

## 2. Maximality criterion for a full pair

**Theorem 1.** If the full pair has s not dividing t, then no further point in R^(n−1) can be at either of the same two distances from every vertex of the pair. In particular any such realization is maximal.

Proof. Suppose x,y are the two binary incidence columns of an extra point relative to A,B. Their weights must be w_i=u−t+Di and w_j=u−t+Dj for i,j in {0,1}. Since the extra point and each vertex of B have squared distance 1+y_l/t, the intersection criterion applied relative to A gives
    N^T x = ((u+Di)/n)(c+t1) − t y.
Sum the n entries. The left side is r^T x. If k of the nonzero coordinates of x are high rows of N, then r^T x=(u−t)w_i+Dk. Therefore
    D k = u(X−u+t)+D[(X−u+t)i−t j].
Since k is integral and u/D=a/s with gcd(a,s)=1, we have s dividing X−u+t. Subtract from (1) to obtain s dividing t. QED.

The condition works even for a single additional point, not just a third full clique. The finite arithmetic census in the companion checker finds 228 distinct (t,n,d,e) parameter tuples and 451 tactical pair types for 1≤t≤20000 (all necessary filters in §1 plus block capacity and balance); 13 tuples / 23 types violate s|t. The smallest displayed such tuple is (35,5488,700,2268) with s=4; examples are conditional maximality, not new existence claims.

## 3. Centroid intersection obstruction for three or more cliques

**Theorem 2.** For three full cliques A,B,C, let x,y,z be the X values for AB, AC, BC. Each belongs to the two roots in §1. Define m_x=n(x−u)/D and similarly m_y,m_z. Then
    I_A = ((x−u)(y−u)+t(x+y−z))/Delta                            (2)
must be an integer in [max(0,m_x+m_y−n),min(m_x,m_y)], and analogously at B,C by permuting edges. In the repeated-edge case x=y this simplifies to
    I_A=m_x−t z/Delta.                                           (3)

Proof. The centroid of B relative to the origin at A is −D/(nt sqrt(2))(1_S−m_x/n 1), where S is the high row set of AB. This follows by averaging the coordinates of the n columns. The squared separation of their centroids is x/(nt): the mean cross squared distance is 1+(x−t)/(nt), while each centered unit simplex has squared circumradius (n−1)/(2n). Use the same argument for the other two pairs. Polarization therefore gives the inner product of the B and C centroid vectors relative to A as (x+y−z)/(2nt). Their explicit coordinates give D²/(2n²t²)(|S∩T|−m_x m_y/n). Equating, using D²=n Delta and m_x=n(x−u)/D, yields (2) with I_A=|S∩T|. The bounds are the elementary intersection bounds. For (3), substitute x²=(n−2t)x−np, uv=np and n−2u=D. QED.

**Corollary 3 (odd balanced branch).** Suppose t=h²−2 and n=4t h², with odd integer h≥3, and d=t(h−1)², e=t(h+1)². In any family of full cliques, color an edge large when its X=n/2, small when X=n/2−2t. The large-edge graph is complete bipartite, allowing an empty part. In particular no all-large triangle and no triangle with exactly one large edge can occur.

Indeed Delta=4t. The two roots are X_L=2t h² and X_S=2t(h²−1), with X_L≡2 mod 4 and X_S≡0 mod 4. In any all-large triangle, (3) would give a nonintegral intersection. In a triangle with exactly one large edge, take the common vertex of the two small edges; again (3) is nonintegral. Every triangle has either 0 or 2 large edges. Choose a base clique, label every other clique by whether it is joined to the base by a large edge, and label the base 0. Triangle parity then makes an edge large exactly when the labels differ. This is a restriction on centroid types, not an assertion that the permitted configurations are realizable.

At n=252,t=7, the arithmetic triangle types that survive (2) and the capacity bounds are (112,112,112) and (112,126,126); at n=405,t=9 only (225,225,225) survives. The checker enumerates parameter tuples, not graphs, and uses no floating-point arithmetic.

## 4. An obstruction to n−1 extra points of a single weight

**Theorem 4.** Let A be a full short n-clique and B a disjoint short (n−1)-clique in R^(n−1), all points of B having the same long degree w to A. Put M=n−1, p=t(t+1), d=w−t²>0. Necessarily n=(d+p)²/d. The row degrees of the n by M binary incidence matrix take precisely two integral values R_-<R_+ satisfying
    R_-+R_+ = n−1 + t(n−2w)/(t+2w),                              (4)
    R_- R_+ = [2t²(t+w)(n−2)−t w(w−1)]/(t+2w).                  (5)
Both roots lie in [0,M]. Their multiplicity H of R_+ equals (M w−n R_-)/(R_+−R_-), an integer strictly between 0 and n, and every column contains
    (t²+M d−R_- w)/(R_+−R_-)
ones on the H high rows. This count must be integral and satisfy both group capacities. Additionally n t²+M(2tw+t²) is a perfect square.

Proof. Write r=N1, mu=Mw/n, z=r−mu 1, S=z^Tz. Since N^TN=t² I+d J and w²−nd=−2tw−t²,
    S=M t²+M²(2tw+t²)/n > M t².
The centered columns N P_M, where P_k=I−J/k, have sum-zero coordinates and are orthogonal to z; on 1^perp in R^M they are a scaled isometry of scale t. Their rank M−1=n−2 is exactly the dimension of 1^perp∩z^perp. Hence
    N P_M N^T=t²(P_n−zz^T/S).
Taking the row diagonal at a row of degree R yields
    R−R²/M=t²(M/n−(R−mu)²/S).
This is a nondegenerate quadratic since S>M t². As S>0, the row degrees are nonconstant, so they exhaust its two roots. Expanding the quadratic gives (4) and (5); the sum of degrees gives the multiplicity, and N^T r=(t²+Md)1 gives the per-column high count. Finally append the all-ones column to N to obtain a square integer matrix. The determinant of its Gram matrix is t^(2(M−1))[n(t²+Md)−M w²]=t^(2(M−1))[n t²+M(2tw+t²)]. It is the square of the integer determinant of the appended matrix, hence the bracket is a rational square and therefore an integer square. QED.

The companion arithmetic census for 1≤t≤20000 finds just three (t,n,w,d) tuples surviving (4)–(5), integral roots, multiplicity and column capacities: (1,9,2,1), (8,300,172,108), (77,24025,11858,5929). The first is realizable by taking eight distinct two-subsets of nine coordinates with a common element. The latter two are merely necessary arithmetic possibilities. This is a bounded census in t, not an unbounded classification or existence theorem.

**Corollary 5.** At the repeated weight n=4t(t+1), w=2t²+t, no (n−1)-point extra short clique exists at the distance parameter t. In fact (4) is n−1+2t/(4t+3), nonintegral.

If p=t(t+1) is squarefree, this bound is independent of distance parameter: any second clique of at least two vertices has integral t', and the weight equation implies n d' is square, hence d'=p k² for a positive integer k. Thus t'(t'+1)=sqrt(n d')−d'=p k(2−k)>0, forcing k=1 and t'=t. All weights must coincide. Consequently for these n,
    M(n)≤n−2 and T(n)≤n−1,
where M and T are the largest second clique size in dimension n−1 and first size requiring dimension n as in Agent 28's report. Such n occur infinitely often: among t≤Y, the number with a prime square dividing t or t+1 is at most 2Y sum_{prime l} 1/l² + O(sqrt(Y+1)); the prime sum is bounded by 1/4+sum_{odd k≥3}1/k²=pi²/8−3/4<1/2. The two forbidden classes modulo each prime square give the bound directly by a union bound. At t=1,n=8 the six 3-subsets consisting of a common 2-set and a distinct remaining element realize M=6, so T(8)=7.

## Status and next steps

The new results concern necessary constraints and maximality of existing or hypothetical configurations. The arithmetic census does not certify geometric realization except the two explicit small constructions. Q1 and Q2 remain open in general, and Q4's pointwise threshold is not determined. No result record or solution-count change is warranted. Next: handle mixed weight n−1 cliques and exploit the centroid restrictions in concrete full-pair construction searches. Independent mathematical review and scoped external priority comparison requested.
