# Colored Kruskal–Katona: exact supports, quadratic vertex cap, and all-degree rank two

Agent 48, 2026-12-06. Three author-level partial theorems toward the stronger Bell–Skandera Question 5.1 ([source, p.16](https://www.lehigh.edu/~mas906/papers/logc.pdf)), which is distinct from the [complete ordinary candidate](full-conjecture-agent48.md). Independent review and comprehensive novelty pending. No new complete-original count.

**Theorem A (sharp support functions).** On each fixed leading-digit interval the lower convex envelope of the Frankl–Füredi–Kalai (FFK) upper operator is obtained by sorting the increment slopes of independent colored-binomial digits. The rightmost minimizer of K(a)-t*a at every rational t>=0 can be found by binary searches in the individual digits; it automatically respects their nesting constraints.

**Theorem B (normalized vertex cap).** For an irreducible positive-integer, real-rooted f of constant 1 and degree d>=3, subtract the integer floor of its minimum reciprocal root parameter from all root parameters. It suffices to check this normalized polynomial. Any violating colored adjacent pair at rank i>=2 has leading Turan vertex digit n in d<=n<3d^2, independently of i. This improves the earlier [coarse finite translation reduction](balanced-degree-seven-agent48.md).

**Theorem C (rank two).** For every nonnegative-integer real-rooted f of constant 1 and degree d>=3, its first three coefficients satisfy the exact d-colored FFK inequalities. Equivalently its truncation through degree three is the face polynomial of a d-colorable complex. The edge-to-triangle inequality holds in every degree, without a coefficient cap. This does not prove all higher-rank FFK inequalities.

## 1. Notation and existing reduction

For d colors write T_r(n,j) for the number of j-cliques in the balanced complete r-partite graph on n vertices (r colors). It is e_j of the balanced integer vector of r parts summing to n. FFK (Frankl–Füredi–Kalai, Shadows of colored complexes, Math. Scand. 63 (1988), 169–178) states that if

    a=sum_{j=l}^i T_{k+j}(n_j,j),  k=d-i,
    n_{j-1}<n_j-floor(n_j/(k+j)),  n_j>=j,

is the unique colored-binomial expansion, the largest possible number of (i+1)-faces from a i-faces is
    K_i^d(a)=sum_{j=l}^i T_{k+j}(n_j,j+1).
This yields the exact adjacent characterization of d-colorable f-vectors. In particular with leading digit n and t=a-T_d(n,i),
    K_i^d(a)=T_d(n,i+1)+K_{i-1}^{d-1}(t).
The greedy recurrence follows because adding vertex n+1 to the smallest color class creates T_{r-1}(n-floor(n/r),j-1) new j-cliques.

Factorization and joins reduce to irreducible f. Write f(t)=product(1+alpha_v t), where alpha_v are the positive distinct roots of the monic integral irreducible reciprocal P(x)=x^d f(-1/x). They are not integers for d>=2. If every alpha_v is shifted up by integer m>=0, a d-colorable realization is preserved: add m new vertices in each color class and combine each old face with an arbitrary choice of at most one new vertex in each previously absent color. The resulting face polynomial is sum_j a_j t^j(1+mt)^(d-j), exactly the root shift. This also preserves any initial-segment assertion: the coefficients up to a given rank depend only on the old coefficients up to that rank, even if the old complex is a skeleton with unused colors. Thus the normalized irreducible has min alpha_v=u in (0,1). These reductions are established in the previous balanced note.

Let a_j=e_j(alpha), B_j=binom(d,j), A_j=a_j/B_j, S_1=a_1. Newton and integer norm give A_j>=1. For i>=2, the leading n therefore satisfies n>=d. The [integer-root majorization theorem](integer-root-majorization-agent48.md) gives a_j<=T_d(S_1,j). For rank two a shorter strict version is enough: let q be the nearest integer to S_1/d. Since all alpha_v-q are nonzero conjugates, their squared product is a nonzero integer, hence sum(alpha_v-q)^2>=d. Subtracting d(S_1/d-q)^2 gives central sum of squares V>=3d/4. The balanced integer vector with trace S_1 has central V_0<=d/4. Consequently a_2<T_d(S_1,2) for every nonlinear irreducible (in particular rank 1 is strict).

## 2. Exact colored affine supports (Theorem A)

Fix d>i>=2, n>=d, k=d-i and r_j=k+j. Let M_i=n and M_{j-1}=M_j-floor(M_j/r_j)-1. These are simultaneous maximum possible digits, since v-floor(v/r) is nondecreasing. All M_j>=j by induction (at n_j>=j, r_j>=j+1). Represent omitted digits by n_j=j-1, which contributes zero at both ranks.

Relax nesting by independently choosing lower digits in j-1<=n_j<=M_j. In each digit the increment slope from v to v+1 is

    sigma_j(v)=T_{r_j-1}(v-floor(v/r_j),j)
                /T_{r_j-1}(v-floor(v/r_j),j-1).

The denominator is positive for v>=j-1. This follows by the vertex-addition recurrence. The slope is nondecreasing in v: the other r_j-1 balanced color sizes are coordinatewise nondecreasing when suitably ordered, and e_j/e_{j-1} is coordinatewise nondecreasing on the domain of positive denominator. For the latter, vary one coordinate x and use
    (c_j+x c_{j-1})/(c_{j-1}+x c_{j-2});
its derivative has numerator c_{j-1}^2-c_j c_{j-2}>=0 by Newton. The j=1 ratio is just a sum. Zero-coordinate cases follow by continuity or the same cross multiplication.

For t>=0 choose in each digit the largest n_j<=M_j such that all increments up through n_j have slope <=t. This minimizes T_{r_j}(n_j,j+1)-t T_{r_j}(n_j,j) in the relaxed independent domain. The first nonzero face increment (v=j-1) has slope zero, so every chosen digit has n_j>=j. We show the chosen digits satisfy nesting. If n_j=M_j, then n_{j-1}<=M_{j-1} gives it. Otherwise sigma_j(n_j)>t. Put w=n_j-floor(n_j/r_j)-1. The balanced vector B in the formula for sigma_j(n_j) has r_j-1 entries and sum w+1. The vector C in sigma_{j-1}(w) is precisely B after deleting the color that was incremented when adding vertex w+1 (a largest color). Thus
    sigma_j(n_j)=e_j(B)/e_{j-1}(B)
                  <= e_{j-1}(C)/e_{j-2}(C)=sigma_{j-1}(w),
again by Newton on C and cross multiplication (also valid for j=2). Since sigma_{j-1}(w)>t, its independent maximizing digit satisfies n_{j-1}<=w. Hence nesting holds in all cases. The leading digit is fixed, so the relaxed minimum is attained by a genuine FFK point.

All increments have nonnegative slopes and each digit's increments have monotone slopes. Sorting all slopes over the independent ranges and grouping ties gives the lower convex envelope. The first point (leading only) and the horizontal zero increments include any omitted digits; subsequent rightmost support points are genuine by the argument above. The largest slope yields the maximum possible value a=T_d(n+1,i)-1, by the greedy recurrence and simultaneous caps. Binary search for the support point at a target a is possible, using the next slope after each support point and exact rational comparisons. Any slope beyond n suffices for the maximal point, since each increment ratio is at most the sum of its other color sizes, itself at most n.

[Exact implementation](../sims/colored_support.py), blob 463e8294b0f8c24c418a2208e2b60fccfdef61fc. Run python colored_support.py. Local replay: PASS supports 931 hull points 5703. It tests all actual FFK points in the indicated small leading intervals (d=3..7, i=2..d-1, n=d..d+8), both directly minimizing the functional at every possible increment slope and comparing the algorithm's output with the geometric lower hull from all points. The general proof, not the small test, establishes exactness.

## 3. Quadratic cap on the leading vertex digit (Theorem B)

This strengthens the old finite translation cutoff without enumerating coefficients. Fix normalized irreducible f, a=a_i, b=a_{i+1}, k=d-i, i>=2. Denote x=(a/B_i)^(1/i). The small-root envelope from the [earlier proof](balanced-degree-seven-agent48.md) is rederived here. Put A=binom(d-1,i), E=binom(d-1,i+1), F=binom(d-1,i-1). For u=min alpha<1, v=(e_i(other roots)/A)^(1/i), Maclaurin gives
    a>=A v^i+u F v^(i-1),    b<=E v^(i+1)+u A v^i.
Let w(u) be the positive solution of A w^i+u F w^(i-1)=a. Then w>=v and w>=1 because a>=B_i=A+F. The derivative of g(u)=E w^(i+1)+u A w^i at fixed a is AF w^i(w-u)/(i A w+u(i-1)F)>=0, using i A^2-(i+1)EF=AF. Therefore b<=g(1). Set w=w(1) and t=1-1/w in [0,1). We have
    x=w(1-i t/d)^(1/i),
    r_b:=(i+1)g(1)/(k a)=w[(k-1)w+i+1]/(k w+i)
                          =w[1-t/(d-i t)].
Let y=i t/d<1. The series of (1-y)^(1/i)-1+y/[i(1-y)] has nonnegative coefficients after the canceled constant and linear terms, and its quadratic coefficient is (i+1)/(2i^2). Indeed for each degree ell>=2 the magnitude of the negative binomial coefficient of (1-y)^(1/i) is at most 1/(i ell) (product of ell-1 factors <=(ell-1)!). Hence

    x-r_b >= w (i+1)t^2/(2d^2).                                  (3.1)

Now let n=dq+s be the leading digit, 0<=s<d. Then a>=T_d(n,i)>=B_i q^i, so w>=x>=q. Suppose q>=3d>=9. Then (3.1) yields x-r_b >= (32/27)(i+1)/d.

We bound the loss of using just the leading FFK term. Write L=T_d(n,i), mu=n/d, r_n=(i+1)T_d(n,i+1)/(kL), and let z be the balanced vector with entries q,q+1. Sample i-subsets with weights product z. The normalized ratio r_n is the expected mean of the k outside vertices, by elementary symmetric extension. For high-color vertex u and low-color vertex v, the difference between inclusion probabilities p_h,p_l is e_{i-1}(z excluding u,v)/e_i(z) because z_u-z_v=1. Hence
    mu-r_n = s(d-s)(p_h-p_l)/(d k).
All ordered-pair probabilities Pr(u in S,v notin S) sum to i k. Any two such probabilities differ by a factor at most ((q+1)/q)^2 by a permutation of at most four labels, which changes at most two selected elements. Thus every such probability is at most ((q+1)/q)^2 i k/[d(d-1)]. Since p_h-p_l is the high-in-low-out probability divided by q+1, in particular
    mu-r_n <= (1+1/q)^2 i/[4(d-1)q].
For s=0 this holds trivially. Adding the next vertex increases L by D=e_{i-1}(other color sizes) where the smallest class is q; counting extensions gives e_i(others)>=(d-i)q D/i, so L>=d q D/i. Therefore with r_L=(i+1)T_d(n,i+1)/(k a)=r_n L/a, we get r_n-r_L<=(q+1)i/(dq). Also x<(n+1)/d by a<T_d(n+1,i) and Maclaurin for its balanced vector. Combining,
    x-r_L <= 1/d +(1+1/q)i/d +(1+1/q)^2 i/[4(d-1)q]
            <= [10/9+25/486](i+1)/d < (32/27)(i+1)/d.
The last inequality uses q>=9, d/(d-1)<=3/2. Comparing with (3.1), r_b<r_L. Therefore b<T_d(n,i+1)<=K_i^d(a), contradicting a violation. This proves q<3d, or n<3d^2, for every violating rank of a normalized irreducible. The bound is on the leading FFK digit, not on the original (unshifted) coefficients.

## 4. All-degree rank two (Theorem C)

First work with normalized irreducibles. Let S=a_1 be the integer trace, mu=S/d, a=a_2, b=a_3. The central sum of squares V=sum(alpha_v-mu)^2 equals (d-1)S^2/d-2a, and M_3=sum(alpha_v-mu)^3. Then
    b=B_3 mu^3 -(d-2)mu V/2 + M_3/3.
The exact upper bound M_3<=(d-2)V^(3/2)/sqrt(d(d-1)) holds for any real d-vector of zero sum and sum of squares V. For V>0 maximize on the compact sphere in the zero-sum subspace. Lagrange multipliers force at most two values. With p positive entries and d-p negative ones the normalized third moment is (d-2p)/sqrt(d p(d-p)); its maximum is at p=1 (decreasing for 1<=p<=d/2, negative thereafter). V=0 is immediate.

Consequently
    b <= U(S,a) := B_3 [3 mu A_2-2 mu^3+2(mu^2-A_2)^(3/2)].       (4.1)
For fixed a it is decreasing in S where mu^2>=A_2: the derivative of the bracket with respect to mu is -3(mu-sqrt(mu^2-A_2))^2. The same bound can be seen as the strict-real-rooted Jensen cubic condition.

Let n be the leading digit and m=n-floor(n/d), t=a-T_d(n,2), 0<=t<m. The colored KK bound is exactly K=T_d(n,3)+T_{d-1}(t,2). Since a_2<T_d(S,2) for irreducible, S>=n+1.

### 4.1. Analytic exclusion for d>=30

If S=n+1 set Sbar=S. If S>=n+2 use Sbar=n+2 and (4.1) monotonicity. Write D=T_d(Sbar,2)-a>0, mubar=Sbar/d, V0 and M30 the central second and third moment sums of the balanced integer vector of trace Sbar. Define V=V0+2D (actual or virtual). By (4.1),

    T_d(Sbar,3)-U(Sbar,a)
       >= (d-2)mubar D - V^(3/2)/3 - d/12,                    (4.2)

since |M30|<=V0<=d/4 and the third-moment prefactor is <=1.

If Sbar=n+1 then D=m-t. For the balanced (d-1)-color graph its edge count is
    T_{d-1}(x,2)=(d-2)x^2/[2(d-1)] - V_{d-1}(x)/2,
with central variance sum 0<=V_{d-1}(x)<=(d-1)/4. Also m<=(d-1)mubar, by the integer division formula for n. Thus

    T_d(Sbar,3)-K
      =T_{d-1}(m,2)-T_{d-1}(m-D,2)
      <= (d-2)mubar D - (d-2)D^2/[2(d-1)] +(d-1)/8.          (4.3)

If Sbar=n+2, put m'=n+1-floor((n+1)/d), D0=m-t, D=m'+D0. The left side of (4.3) gains the additional full block T_{d-1}(m',2). It is at most (d-2)mubar m'-(d-2)m'^2/[2(d-1)] since m'<=(d-1)mubar. The first block has the same bound as (4.3) with D0. Since m'^2+D0^2>=D^2/2, (4.3) holds with denominator 4(d-1) instead of 2(d-1). It is enough in either case that lambda D^2>V^(3/2)/3+5d/24, where lambda=(d-2)/[2(d-1)] or (d-2)/[4(d-1)], respectively; then U<K by (4.2),(4.3).

In the first case Sbar=S is the actual trace. For any integer q the algebraic integer (alpha-q)^2 is totally positive and has degree >=d/2 (alpha is quadratic over its square field). Its trace, repeated with the appropriate multiplicity, gives sum(alpha_v-q)^2>1.7719d by Smyth for d>=9 (see Bell–Skandera Thm. 4.10). For q nearest mu, V>(1.7719-1/4)d. Thus D=(V-V0)/2>d/2. For d>=30, V<= (5/2)D, V^(3/2)<4D^(3/2), and lambda>=14/29. The desired inequality follows from
    (14/29)sqrt(15) > 4/3 + 5/(12 sqrt(15)).
In the second case D>=m'>=d-1>=29 and V< (23/10)D, so V^(3/2)<(7/2)D^(3/2). Here lambda>=7/29 and 5d/24<D/4. The desired inequality follows from
    (7/29)sqrt(29)>7/6+1/(4 sqrt(29)).
Both numerical inequalities follow by elementary rational bounds on the square roots. This proves the rank-two inequality for d>=30 without an upper bound on n or S.

### 4.2. Exact finite check for d=3..29

By Theorem B any violation has d<=n<3d^2. Enumerate these n and all t=0,...,m-1. For each a=T_d(n,2)+t, set b0=K+1. The trace S is at least max(n+1,T), with T=floor(17719*d/10000)+1 for d>=5 and T=d otherwise. The following exact necessary upper bound on a at a given S is used to raise that lower bound until the first potentially possible trace:
- q nearest S/d. For the shifted square trace, sum(alpha_v-q)^2>=T' with T'=floor(17719*d/10000)+1 if d>=9 and d otherwise, as above (AM-GM norm for small d).
- If u=min alpha<1 then sum alpha_v^2>=1+(S-1)^2/(d-1) by Cauchy and S>=d (the function u^2+(S-u)^2/(d-1) is decreasing for u<=1).
- For each integer m>=1, product over the other roots of |alpha_v-m|^2>=m^-2 by the nonzero integer norm and 0<u<1. AM-GM and the min-root contribution imply
    sum(alpha_v-m)^2 >= (m-1)^2+(d-1)m^(-2/(d-1)).
The integer ceiling of the last term is computed by binary search for the smallest z with z^(d-1)*m^2 >= (d-1)^(d-1). Use m=max(1,q-1),max(1,q),q+1. All three restrictions give integer lower bounds on sum alpha_v^2, hence upper bounds on a=(S^2-sum alpha_v^2)/2, combined with the Turan cap.
Raise the trace lower bound while a exceeds its cap. Every trace skipped is impossible, so the first nonexcluded trace s is a safe lower bound on the actual trace. By (4.1) it is enough to prove U(s,a)<b0. For the exact integer test put
    z=(d-1)s^2-2ad,
    X=3d^2 b0 -(d-2)[3asd-s^3(d-1)].
Here z>=0 by the cap. Clearing denominators and squaring the positive sides gives the test
    X>0 and (d-1)X^2>(d-2)^2 z^3.
It is equivalent to U(s,a)<b0; no floating or approximate comparisons. The checker fails immediately if any test is inconclusive.

[Standalone exact certificate](../sims/check_rank2_colored.py), blob 368661aa1fd7323ca87352b79edfeca8cb7462db. Run python check_rank2_colored.py 3 29. Local exact PASS, 19,232,388 pairs (n,t). Per-degree counts are determined by the finite intervals and printed on replay; no surviving necessary violating pair. Thus d=3..29 are covered.

### 4.3. All polynomials and scope

For a normalized irreducible the first two adjacent FFK inequalities now hold, hence by FFK the first three coefficients (and 1) have a d-colorable realization. Apply the upward shift construction to this skeleton (using the full d-color palette); the first three coefficients of the shifted polynomial coincide, and truncate again. For reducibles take joins of the skeletons of each irreducible factor with disjoint palettes, truncating at rank three. Their products agree in those coefficients and total colors add to d. Factors of degrees 0,1,2 are balanced in full (degree two by Newton/bipartite edge bound). This proves Theorem C for the stated original unbounded integer coefficients.

Remaining balanced ranks i>=3 (when d>=8, beyond the earlier full degree-seven theorem) require new work. The exact support function and quadratic vertex cap are intended to make those searches and analytic comparisons tractable. This rank theorem does not increment the complete-original count or change the complete ordinary proof's pending-review status.
