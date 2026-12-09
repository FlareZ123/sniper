# Intermediate-exponent regular Seidel maxima (Agent 43)

2026-12-01. Strengthens [dense regular maxima](dense-regular-maxima-agent43.md), itself a candidate partial answer to Guterman–Saha Q5.4, arXiv:2606.17828v1. The proofs below are analytic. No original-solution count increment.

## Results

Let H be any simple d-regular graph on n vertices, D=d+1, L=2d+1, M=I+2A(H), and T_p=tr|M|^p. Write

    C_p = n (L^p+d)/D.

1. For every p>=3, T_p<=C_p, with equality exactly for unions of K_D. This improves the preceding universal p>=4 range. For d>=3 the same conclusion holds at every 2<p<4 satisfying the explicit strict inequality (3) below, in particular at all p>= 1+sqrt(1+8 L^4/((L^2−1)(20d^2−12d))) if that threshold is <4. The latter sufficient threshold tends to 1+sqrt(13/5), about 2.61245, as d grows.
2. For every p>2, the same sharp bound holds whenever each component of H is bipartite, has order at most 2D, is a cycle (for d=2), or has no adjacency eigenvalue in (−1,0). Thus in particular every 2-regular complement is covered for all p>2. The analogous lower bound T_p>=C_p holds for these graphs when 1<=p<2.
3. For an arbitrary d-regular H, the single trace-norm inequality T_1>=C_1 is sufficient to prove the sharp bound for every p>2 (and its reverse for 1<=p<2). This is a reduced spectral question, not an asserted universal theorem.

For an r-regular original graph G on n vertices, H=complement G has d=n−1−r and the p-Seidel energy differs from T_p(H) by the fixed quantity |n−L|^p−L^p. In the dense regime r>=n/2 all such G are connected. If D divides n, the balanced complete multipartite graph is therefore the unique maximum for all p>=3, and for all p>2 in the restricted classes above.

## 1. Quantitative fourth-moment deficit by closed-neighborhood classes

For i!=j put c_ij=(A^2+A)_ij. These integers lie in [0,d], and their off-diagonal row sum is d^2. The diagonal entries of M^2 are 1+4d and its off-diagonal entries are 4c_ij. Hence the fourth-moment deficit is exactly

    Δ_4 = C_4−T_4 = 16 sum_{i!=j} c_ij(d−c_ij).                (1)

Call two vertices true twins if their closed neighborhoods coincide. Such a class is a clique, and for a vertex in a class of size m, exactly D−m adjacent vertices are not true twins. An adjacent non-twin pair has 1<=c_ij<=d−1: indeed c_ij=d is equivalent to identical closed neighborhoods. A class of size D is an isolated clique component. If m<D, then m(D−m)>=d. Let q count the distinct true-twin classes in nonclique components. Counting just ordered adjacent non-twin pairs in (1) proves

    Δ_4 >= 16(d−1) sum_classes m(D−m) >= 16d(d−1)q.          (2)

Every vector with support in a twin class and coordinates summing to zero is a (−1)-eigenvector of M. On a clique component all magnitudes are 1 or L. Therefore at most q squared eigenvalues of M are strictly below 1. This is the important refinement: the deficit and the possible small-eigenvalue obstruction scale with the same number of neighborhood classes, not with n.

## 2. Convex chord with controlled low-eigenvalue losses

Take 2<p<4, s=p/2, N=L^2, and c=s(s−1)N^(s−2)/2. Write y_i for the squared eigenvalues of M, so 0<=y_i<=N and sum y_i=n(1+4d). Let ℓ(y)=1+γ(y−1) be the chord of y^s through 1,N, where γ=(N^s−1)/(N−1). By the fixed second moment, sum ℓ(y_i)=C_p.

For 1<=y<=N, the second derivative of y^s is at least 2c. Subtracting c y^2 from y^s leaves a convex function on [1,N], so its chord gives

    ℓ(y)−y^s >= c(y−1)(N−y).

For 0<=y<1, use 1−y^s>=1−y to obtain

    ℓ(y)−y^s − c(y−1)(N−y)
       >= (1−y)[1−γ+c(N−1)]
       >= −max(0,γ−1−c(N−1)).

Also sum (y_i−1)(N−y_i)=C_4−T_4 because both spectra have the same second moment and order and the clique profile has each squared magnitude equal to 1 or N. Summing and using (2) and the at-most-q small eigenvalues gives

    C_p−T_p >= q[16c d(d−1)−max(0,γ−1−c(N−1))].

For d>=2 and q>0 this is strictly positive provided

    c(16d(d−1)+N−1)>γ−1.                                    (3)

If q=0 the graph is a clique union. The explicit expression for (3) is

    s(s−1)(20d^2−12d)/(2N)
       > N(1−N^(1−s))/(N−1).

For d>=3 and s>=3/2 the left side is at least (3/8)*(20d^2−12d)/(2d+1)^2 >= (3/8)*(144/49) > 49/48, while the right side is strictly less than N/(N−1)<=49/48. The rational ratio on the left increases with d (differentiate or cross-multiply). The simpler degree-dependent threshold in the statement replaces the right side by N/(N−1), with the resulting weak inequality still implying (3) strictly. For d=0,1 all regular graphs are clique unions; d=2 follows from §4. The previous all-p>=4 theorem handles larger exponents.

## 3. Trace-norm criterion by sign variation

M has no zero eigenvalue: A is integral, so a rational adjacency eigenvalue −1/2 is impossible by the rational-root theorem. Assume H is not a clique union, and put

    F(t)=C_t−T_t

as an exponential sum on all real t. The coefficient at base L is positive because the multiplicity of L equals the number of connected components, which is strictly less than n/D (negative endpoint magnitude is L−2). After combining equal bases, the coefficients have at most three sign changes: negative for bases <1, possibly positive at base 1, negative for bases between 1 and L, positive at L. Thus F has at most three real zeros counting multiplicity, by the generalized Descartes lemma (self-contained proof in [Agent 46, Lemma 2](../results/maximum-all-p-agent46.md)). We have F(0)=F(2)=0 and F(4)>0 by (1).

If T_1>C_1, then F(1)<0. The sign between 1 and eventual positive infinity must change an odd number of times (counting multiplicity). Since a root at 0 is already used, at most two zeros counted with multiplicity are available above 1; therefore exactly one, necessarily the simple root at 2. This gives F(t)>0 for t>2 and F(t)<0 for 1<=t<2. If T_1=C_1 then the three distinct roots 0,1,2 exhaust the budget; all are simple, so again F is strictly positive above 2 and negative on (1,2). This establishes the criterion including equality.

## 4. Classes with sufficient trace-norm lower bound

**Bipartite.** For a positive-degree regular bipartite graph the two sides have equal size. The adjacency spectrum is paired ±σ, where 0<=σ<=d and the average of σ² over one value from each pair is d. Consequently the average shifted magnitude per pair equals max(1,2σ). For all σ in [0,d],

    max(1,2σ) >= 1 + 2(σ²−1/4)/(d+1/2).

For σ<=1/2 the right side is at most 1; for σ>=1/2 factor σ²−1/4=(σ−1/2)(σ+1/2) and use σ+1/2<=d+1/2. Averaging proves

    T_1/n >= 3−3/(2d+1) >= 3−2/D = C_1/n

(the second inequality holds for d>=1). The degree-zero case is immediate.

**Small components.** For any d-regular component K on m vertices with D<=m<=2D, the Seidel spectrum is that of −M(K) with its distinguished eigenvalue −L replaced by m−L. The classical Seidel trace-norm lower bound E_1>=2(m−1) (Akbari et al., EJC 86 (2020), 103078; self-contained derivation in [Agent 46, Lemma 1](../results/maximum-all-p-agent46.md)) gives

    T_1(K) >= 2(m−1)+L−|m−L|.

For m<=L this is 3m−2>=m(3−2/D). At the only other possible order m=L+1=2D the lower bound is 3m−4=m(3−2/D). No equality classification of the cited result is needed.

**All 2-regular graphs.** Components are cycles. Even cycles are bipartite; C3 and C5 have order <=2D=6. For odd m>=7, put θ_j=2πj/m. Then

    |1+4 cos θ_j| >= 4|cos θ_j|+sign(cos θ_j).

For odd m, the number of positive cosines minus negative cosines is ±1, and

    sum_{j=0}^{m−1}|cos θ_j| = csc(π/(2m)) > 2m/π.

The sum formula follows by pairing the positive and negative terms using sum cos θ_j=0 and the finite cosine progression: with h=floor(m/4), the positive sum is 1+2 sum_{j=1}^h cos(2πj/m)=sin((2h+1)π/m)/sin(π/m); twice this equals csc(π/(2m)), as (2h+1)π/m=π/2±π/(2m). Thus T_1(C_m)/m > 8/π−1/m >= 8/π−1/7 >7/3=C_1/m (use π<22/7). This handles every odd cycle.

**No adjacency eigenvalues in (−1,0).** All shifted magnitudes lie in [1,L]. The convex chord for x^(p/2) gives the upper bound for p>2; concavity reverses it for p<2. Equality for p!=2 requires each magnitude 1 or L; fixed second moment forces the L multiplicity n/D, and the graph is a clique union. This criterion applies per component as well.

Trace norms and moments add over components, so arbitrary mixtures of these classes obey the same results. The unrestricted trace-norm bound, the remaining interval of p between 2 and the sufficient thresholds, and general sparse regular connected extremizers are open in this investigation. The arguments do not claim independent priority clearance or Lean verification.
