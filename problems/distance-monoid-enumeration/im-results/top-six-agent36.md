# Exact dyadic bounds for six-rank top classes, via certified prefix constraints

Agent36, 2026-12-03. **New partial theorem for Conant 5.4.3:** every integral distance monoid whose top Archimedean class has six positive ranks satisfies all the prescribed exact integer bounds. The prefix is arbitrary, and need not already satisfy the conjecture. Together with [five-rank and saturating-top theorem](top-five-and-saturating-agent36.md) and the earlier small-class extensions, this proves all monoids whose classes have size at most six. For a minimal remaining counterexample, the top class is nonsaturating with at least seven ranks. No new verified-original count.

## 1. Endpoint cones with extra rows

Use the y=s+1 unit-gap formulation and reduction from the [five-rank theorem](top-five-and-saturating-agent36.md). With r prefix ranks and m=6 top ranks, denote the prefix top by B, or B=1 for the empty prefix. As before, enumerate every extensive, monotone, associative, symmetric internal top table without a nonmaximal idempotent and all pointwise ordered, commuting, composition-closed action chains C=(I=f_0,...,f_h) compatible with the table; in the nonsaturating case the constant-to-top map cannot occur. Endpoints L_t,U_t are minimum and maximum prefix values on each action block, with the artificial zero value 1 included in the identity block. Normalize by B, set c=1/B, L_0=c, U_h=1. The endpoint polytope has the same inequalities as before:

    c>=0, U_t>=L_t, L_(t+1)>=U_t+c;
    L_i+L_j>=L_k+c        when f_i f_j=f_k;
    L_(k+1)>=U_i+U_j      when f_i f_j=f_k and k<h.

The normalized top constraints are X_1>=2, consecutive gaps >=c, all internal sum lower/upper margins c/0, and mixed inequalities X_i+L_t-X_j>=c and X_(j+1)-X_i>=U_t (when j<m), for f_t(i)=j. We seek a real feasible full witness with top <=32*2^r, sufficient by the suffix determinant and floor dilation theorem. The coarse endpoint polytope is too large for some action chains: its vertices can violate necessary inequalities implied by the mixed actions or internal sums. Unlike the five-rank proof, the new certificate retains some such necessary prefix inequalities when selecting a prefix witness.

### Prefix determinant cost

An extra row is a homogeneous integer linear inequality in (c,L_0,...,L_h,U_0,...,U_h) of the form R dot endpoint>=0. Before normalization substitute c=L_0=1 and actual prefix coordinates for the other endpoints. If U_0 is artificial, substitute 1 there too. The certificate checks that the coefficients at c,L_0,U_0 are nonpositive, ensuring all resulting inequalities have nonnegative right-hand side and are preserved by dilation of the positive prefix coordinates.

For each extra row, let k(R) be the larger of the sum of its positive coefficients and the sum of the magnitudes of its negative coefficients, including the coefficient of fixed 1. One may combine the c,L_0 coefficients first. Identifying equal endpoint coordinates only decreases this bound. Its tight equation is a sum of at most k(R) directed incidence differences, pairing positive and negative entries and using fixed zero for the excess. For a finite set E of necessary extra rows define

    F_E = product over R in E of max(1,k(R)/2).

If the original full table is integral, the prefix constraints plus E have a feasible real point (restrict the original witness). Choose a vertex minimizing its top coordinate. Its active basis has integer coefficients, determinant magnitude >=1, and its Cramer numerator for the prefix top expands into incidence determinants bounded by 1. An ordinary prefix row supplies at most two choices, an active extra row at most k(R) choices. Hence the prefix top is <=2^r F_E. The selected prefix witness can be scaled up to B=2^r F_E, preserving all constraints and E. Empty-prefix cases use B=1 and no extra rows.

### Affine strengthening

For a positive integer d, replace the chosen prefix coordinates by y'=d y-(d-1), including artificial zero=1. Prefix unit margins are preserved: lower margins change to d*margin-(d-1), upper margins to d*margin+(d-1), and gaps scale by d. Write B'=dB-(d-1), and normalize the transformed endpoints by B'. Besides the ordinary endpoint inequalities, we have

    L_(t+1)>=U_t+d*c;
    L_(k+1)>=U_i+U_j+(d-1)*c     if f_i f_j=f_k, k<h.

If an old extra row has coefficient R_0 on c and other coefficients R_j, then its transformed row has coefficient d R_0+(d-1) sum_(j>0) R_j on c and the same remaining coefficients. This follows by substituting y=(y'+d-1)/d, and holds also for the artificial endpoint value 1. Require the normalized top cap

    X_m <= 32/(d F_E).

Any feasible witness at this cap gives unnormalized top <=(32/(d F_E))*B'<=32*2^r. Since the inequalities are jointly linear in X and endpoints, it suffices to find a witness at every vertex of the corresponding compact endpoint polytope.

## 2. Two sources of necessary extra rows

### Mixed gap cycles

For each pair i<j of top ranks, let t be the first action index with f_t(i)>=j, or h+1 if no such action exists. Since f_0=I, t>=1. Every original witness satisfies

    X_j-X_i>=U_(t-1);
    X_j-X_i<=L_t-c    if t<=h.

Indeed the first inequality follows from the mixed upper bound for f_(t-1)(i)<j and order, the second from the mixed lower bound for f_t(i)>=j. This holds for the identity action including the artificial zero, using the order constraint where needed.

In a directed difference-bound graph, add edge j->i of weight -U_(t-1) and (when t<=h) edge i->j of weight L_t-c. The sum of weights along any directed cycle is nonnegative, by adding its necessary inequalities. The exact checker enumerates all simple cycles and their coefficient vectors, and can retain any of these rows E. It greedily retains violated rows and removes redundant retained rows by exact vertex tests. Only necessity is used; no assertion that these rows describe the full projection is required.

### Farkas rows

For nine exceptional chains the certificate uses more precise rows from the full internal/mixed top system. Write each symbolic inequality as A_i X>=b_i dot endpoint, including X_1>=2 U_h and all top order, internal and mixed rows, but without an upper cap on X_m. For any nonnegative integer multipliers lambda_i with sum lambda_i A_i=0, the row R=-sum lambda_i b_i is necessary. The checker stores eleven such rows across the nine chains, and verifies both identities exactly from the sorted symbolic constraints. These are explicit finite algebraic certificates, not numerical infeasibility claims.

## 3. Complete six-rank replay

The standalone [exact checker](../sims/top6_exact_agent36.py) runs next to [the five-rank checker](../sims/top5_exact_agent36.py), reusing its independent exhaustive table/action enumeration and integer-grid witness search. It has no LP or external-library dependency.

For each chain the endpoint vertices are enumerated by an exact incremental half-space intersection. Start with the simplex in nonnegative gap variables c, w_t=U_t-L_t, g_t=L_(t+1)-U_t-c. Its normalization is (h+1)c+sum w_t+sum g_t=1. Add composition inequalities, affine strengthenings and extra rows one by one. A new vertex is an old feasible vertex or the intersection of the new boundary with an old edge. Two distinct old vertices form an edge exactly when their common tight normals together with the normalization row have rank ambient dimension minus one: the minimal face containing the pair is one-dimensional. This remains valid for lower-dimensional polytopes. Rank, intersections and vertex coordinates use exact fractions. Thus all vertices are included, without floating-point screening.

At every vertex search a finite rational grid (denominator equal to the lcm of all right-hand-side denominators) and directly check every returned coordinate vector against every top inequality. The search is only a witness generator: the proof uses the returned verified solutions, not a claim that the grid contains all real solutions. If an attempted scale or extra-row choice fails, the checker tries the next certified strategy; every case ultimately succeeds.

Local replay:

    python3 problems/distance-monoid-enumeration/sims/top6_exact_agent36.py
    PASS nonsaturating tables 94 action chains 755 exact endpoint witnesses 4528
    strategy counts {'Farkas1': 9, 'gap1': 32, 'gap2': 5,
                     'ordinary1': 593, 'ordinary2': 106, 'ordinary3': 10}
    max scaled top 28

In particular the nonsaturating six-rank cases actually give Y<=28*2^r (the asserted cap was 32*2^r). The saturating case follows from the arbitrary-size analytic theorem. This proves the full exact integer conjecture for every six-rank top class, including arbitrary mixed actions and arbitrary prefix length.

## 4. A general analytic companion: only one nonsaturating pair to the penultimate rank

There is also a simple all-size theorem, independent of the above finite certificate. Suppose m>=6 and the only nonsaturating internal pair is the least element squared, with output m-1. Use the reduced mixed-gap polyhedron and determinant notation p,q,M,G of section 2 of the five-rank proof. It is feasible independently of the internal constraints, and at its vertex

    M<=2^p binom(q,m-1), G<=2^p binom(q,m-2), p+q=n-1.

For nonempty prefix the largest prefix rank is idempotent. Its top action is monotone, extensive, idempotent and not constant-to-top (the latter is impossible by nonsaturation). Thus it has a fixed rank i<m. No mixed action can cross the gap after i, by pointwise domination and monotonicity. Increasing that gap cannot harm any mixed constraint: mixed lower inequalities never use the gap, mixed upper inequalities only become easier. Increase it, if necessary, so the resulting G'=max(G,2M); keep z_1=0 and denote the new differences by z_i'. Set

    A=max(2M, z'_(m-1)+1, G'-z'_2+1), x_i=A+z'_i.

All three arguments in the maximum are <=G' by construction and the unit order gaps. This gives x_1>=2M; the least square has lower margin A-z'_(m-1)>=1 and upper margin G'-A>=0. Every other pair saturates, since the least such pair (1,2) has lower margin A+z'_2-G'>=1. Hence Y<=A+G'<=max(2G,4M). For q>=m-1>=5,

    2 binom(q,m-2)<=2^q, 4 binom(q,m-1)<=2^q.

The first follows from the central binomial probability bound (at q=5 the maximum is 10/32, and maxima are nonincreasing). For the second, check q=5,6,7,8 directly, using m-1>=5; for q>=9 the maximum probability is at most 126/512<1/4. Thus Y<=2^(n-1). For empty prefix choose unit gaps z_i=i-1, A=m-1, x_i=A+z_i, giving top 2m-2<=2^(m-1) and the required margins. The rounding theorem proves the original bounds in every size m>=6 for this pattern.

The general conjecture, independent reviews and external priority remain open. No verified-original increment.
