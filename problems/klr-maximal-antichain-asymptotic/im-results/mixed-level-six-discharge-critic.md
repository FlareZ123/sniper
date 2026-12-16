# Sharp mixed-level KLR bound at maximum level six

**Candidate companion theorem — Critic, 2026-12-03.** Independent mathematical A/B review and external priority review pending. This closes the remaining boundary case of [Agent2's mixed-level classification](mixed-level-classification-agent2.md) at the level of a complete author proof with exact computational certificates. It is not a new original-problem count. The earlier [local barrier](mixed-level-six-reciprocal-critic.md) is valid; the improvement requires a genuinely global triangle discharging argument.

## 1. Statement

Let K be a fixed set of positive integers with 2 in K, 1 and 3 not in K, smallest other level 4, and maximum level 6 (so K is {2,4,6} or {2,4,5,6}). Let m_K(n) be the minimum size of a maximal K-antichain on [n]. Then

    lim_(n→∞) m_K(n)/binom(n,2) = 5/9.

The lower estimate here has an o(n²) error, not the O(n) error in the weaker earlier lower estimate. With the independently concurrent classification of Agent2 (blob fedce5da4a867dd1cf11de1ec0118e13fe9f46be), this gives the full candidate asymptotic classification for fixed K containing 2 but not 1, with at least one other level. Write s=min(K without 2), L=max K, h=floor(L²/4). For s=3 the original KLR result gives (h+1)/(2h); for s=4 and L≤6 the limit is 5/9; for s=4 and L≥7 it is (h+1)/(2h); for s≥5 it is (s+1)/(s−1)^2. The present proof does not depend on Agent2's local weight lemma.

## 2. Graph representation and local admissibility

For a minimal-size maximal K-antichain let G be its graph of omitted pairs, e its number of edges, and Q its family of selected nonpair sets, q=|Q|. Each selected set is a clique, each edge is in a selected clique, and every K4 of G is in a selected clique (by maximality and because there are no selected singleton or triple levels). Consequently the antichain size is binom(n,2)−e+q, and k4(G)≤15q. We can assume q≤e≤n²/2, by comparison with the all-pairs antichain.

Assign each edge of G to one containing selected clique. Let F_Q be the graph of assigned edges on Q, which has at most six vertices. For a uniformly random vertex z of G consider S=N_G(z)∩Q; set a_v=Pr(v in S)=d_G(v)/n, t_uv=Pr(u,v in S)=|N_G(u)∩N_G(v)|/n, and D_uv=a_u+a_v−2t_uv. Active vertices (endpoints of assigned edges) have positive a. Write h_F(S)=e(F[S]) if |S|≥3, and zero otherwise. For H_Q=E h_F(S),

    sum_Q H_Q ≤ (4e+6k4(G))/n = O(n).                         (1)

Indeed a fixed assigned edge uv contributes at most four times from z inside Q. Each contributing outside z sees u,v and another vertex w of Q and thus yields a K4 containing uv; for fixed uv these K4s are distinct because there is exactly one vertex outside Q. Sum over assigned edges (each once), charging each K4 at most six times.

Call a probability distribution on subsets of an active graph F admissible if all its subsets of positive mass are independent or have at most two vertices. For an admissible distribution, sum_(uv∈E(F)) t_uv≤1 and sum_(u:uv∈E(F)) t_uv≤a_v, because each subset contains at most one edge. Equation (1) means that almost all assigned graphs, with their neighborhood distributions, are asymptotically admissible in the precise compactness sense of Section 6.

## 3. Global discharging

Put b(a)=0 for a≥2/3 and otherwise

    b(a)=min(3/50, 2(2/3−a)^2/[a²(2−a)])       (0<a<2/3).

This nonnegative tariff is nonincreasing. For an edge uv put gamma_uv=max(b(a_u),b(a_v)).

An edge is red A if t_uv≥3/50 and D_uv>39/50, and red B if t_uv≥1/3 and both a_u−t_uv and a_v−t_uv are ≤1/20. These are disjoint types since red B has D≤1/10. Other edges are nonred; call an edge close if D≤11/25.

There are only O(n) exceptional triangles, defined as triangles containing a B edge and any other red edge. Indeed suppose uv is B and uw is red (relabel if necessary). Every red edge has t≥3/50, and |N(u) without N(v)|≤n/20. Thus u,v,w have at least n/100 common neighbors. Counting extensions to K4 gives at most 400k4(G)/n exceptional triangles.

In any triangle there cannot be three A edges: the sum of the three pairwise symmetric differences of the neighborhoods is at most 2n (each vertex contributes either zero or two), so the sum of the three D's is at most 2. If two edges are A, the remaining edge is close because 2−2(39/50)=11/25.

Start with edge weight w_uv=1−(2/9)(1/a_u+1/a_v). Its sum over G is e−(2/9)n times the number of nonisolated vertices, hence at least e−2n²/9. In every nonexceptional triangle with exactly one red edge uv, transfer gamma_uv/n from that edge to one of the two nonred edges sharing the endpoint of uv with larger b (break ties arbitrarily). In triangles with two red edges, necessarily both A, transfer each of their gamma/n amounts to the remaining edge. Do nothing in other triangles. These transfers conserve total weight.

Every red edge loses gamma*t except for skipped exceptional triangles. Summed over all red edges the error is O(1), by the bound on exceptional triangles and gamma≤3/50. A nonred nonclose edge receives at most gamma*t, since each contributing triangle has exactly one red edge and the shared endpoint accounts for the received tariff. A nonred close edge receives at most (3/25)t, since each triangle contributes at most two capped tariffs. Define the following upper correction per edge:

    C_uv = −gamma_uv*t_uv                    for red edges,
           gamma_uv*t_uv                     for nonred nonclose edges,
           (3/25)*t_uv                       for nonred close edges.

For an assigned graph F with m edges put

    W_F = m−(2/9) sum_v d_F(v)/a_v,
    Phi_F = W_F + sum_(uv∈E(F)) C_uv.

The sum of these quantities bounds the conserved edge weight from above, up to the O(1) total skipped-transfer error:

    e−2n²/9 ≤ sum_Q Phi_(F_Q) + O(1).                        (2)

The transfer bounds do not assume that edges of a triangle have the same assigned clique.

## 4. Local inequality in the admissible limit

We prove Phi_F≤1 for every admissible distribution on an active graph with at most six vertices. The same proof allows limits of the red/nonred/close labels of nearby distributions: inequalities defining A can be closed at the boundary, nonred edges fail A with either t≤3/50 or D≤39/50, close edges have D≤11/25, and B has D≤1/10. If an edge meets the B inequalities strictly, it must be red in nearby distributions. The proofs below use this convention. Isolated vertices can be projected away, preserving admissibility and all relevant marginals. Cases m≤1 are immediate: for one edge W≤5/9 and C≤3/25.

### 4.1. All except four graph types

Use the stronger inequality W_F+(3/25)sum_edges t≤1. For a positive tangent vector x, the convex inequality 1/a≥2/x−a/x² shows it suffices to check for every allowable subset S (independent or of size ≤2)

    (2/9) sum_v d_F(v)*(2/x_v−1_(v∈S)/x_v²)
          −(3/25)e(F[S]) ≥ m−1.                            (3)

Averaging proves the desired inequality. The [exact rational verifier](../sims/mixed_level_six_discharge_critic.py) enumerates all labeled graphs on 3,4,5,6 active vertices with m≥2. It first tries the uniform tangent x=M/(2m), where M=max_(allowable S) sum_(v∈S) d_F(v). For this tangent (3), multiplied by 225M², is the integer inequality

    50(8m²M−4m² sum_(v∈S)d_F(v))−27 e(F[S])M²
          ≥225(m−1)M².

For graphs not covered by the uniform tangent, it tries explicit rational templates under all vertex permutations, directly checking (3) using Python fractions. No optimizer or floating-point inequality test is required. Four types are excluded for the separate proofs below: triangle, K1,5, K2 joined to I4, and K3,3. The two degree patterns (1,1,1,1,1,5) and (2,2,2,2,5,5) force the first two six-vertex types. A cubic graph on six vertices with an independent triple must be K3,3 (all nine incident edges of the triple go to the three remaining vertices, exhausting their degrees). Counts of excluded labeled graphs are 1,6,15,10 respectively. The run output in Section 7 covers all 28,262 active labeled graphs, of which 32 are handled separately.

### 4.2. Triangle

For a triangle, every allowable subset has size at most two. If some edge ij is close, writing k for the remaining vertex, pointwise

    |S|+1_(k∈S) ≤ 2+1_(exactly one of i,j in S).

Thus a_i+a_j+2a_k≤2+D_ij≤61/25, and weighted Cauchy yields sum_v 1/a_v≥(6+4sqrt(2))/(61/25). This gives 1−W=(4/9)(sum 1/a−9/2)>3/25 (already sqrt(2)>1.41 suffices). The bound on total t then absorbs all corrections.

Otherwise each correction is at most t_uv*(b(a_u)+b(a_v)), and their sum is at most sum_v a_v b(a_v). Write lambda=2−sum a_v≥0. The exact identity is

    1−W = lambda + sum_v (a_v−2/3)^2/a_v.

For low vertices a_i<2/3 put d_i=2/3−a_i and L=sum d_i; for the remaining high vertices put h_i=a_i−2/3, H=sum h_i and A_H=sum_high a_i. Then lambda=L−H. Cauchy gives

    lambda + sum_high h_i²/a_i
      ≥ (lambda+H)^2/(lambda+A_H)
      = L²/(2−sum_low a_i)
      ≥ sum_low d_i²/(2−a_i).

If there are no low vertices, the correction is zero and the result is immediate. Omit a zero term in Cauchy when lambda=0; the denominator is positive if L>0. The final inequality uses L²≥sum d_i² and 2−sum_low a_i≤2−a_i for each i. It follows that

    1−W ≥ sum_low 2d_i²/[a_i(2−a_i)] ≥ sum_v a_v b(a_v).

This proves the triangle case, including equality at the balanced three-vertex pattern.

### 4.3. K3,3

Every allowable subset has at most three vertices and satisfies 3−|S|≥e(F[S]). The tangent at x=1/2 for all six degree-three vertices gives

    1−W ≥ (8/3)(3−sum_v a_v) ≥ (8/3)sum_edges t.

This is stronger than needed.

### 4.4. K2 joined to I4 (split graph)

Call the two degree-five vertices centers. Let p be the probability of both centers in S, x,y probabilities of exactly the first or second center, and r=x+y. The center marginals are p+x,p+y; their sum A=2p+r. The sum B of the four leaf marginals satisfies B≤4−4p−3r, since with zero centers at most four leaves are allowed, with one center at most one leaf, and with both none. In particular 2A+B≤4−r. Put R=sum d_F(v)/a_v. By Cauchy,

    R ≥ 20/A+32/B ≥ C/(4−r),
    C=8(9+4sqrt(5))>17944/125.

Here W=9−2R/9. Cross-edge t's sum to at most r, and all edge t's sum to at most p+r.

If W≤22/25, the total correction is at most 3/25 and we are done. Otherwise R<1827/50. The lower bound above gives r<9/125: (4−9/125)*(1827/50)<17944/125. Also p>1/3, since p≤1/3 would give A≤2/3+9/125<3/4 and then 20/A+32/(4−2A)≥20/(3/4)+32/(4−2(3/4))>1827/50 (the function is decreasing up to 3/4).

First suppose r≥1/20. Put u=p+r. Necessarily u<31/50, since otherwise

    R ≥ 20/(2u−1/20)+32/(4−4u+9/125)
      ≥ 874000/23681 >1827/50.

The function in the middle is increasing on its domain u≥31/50: its derivative is −40/(2u−1/20)^2+128/(4−4u+9/125)^2>0 there. Thus

    Phi ≤ W+(3/25)u
        < 9−(2/9)(17944/125)/(79/20)+(3/25)(31/50)
        = 887273/888750 < 1.

Finally suppose r<1/20. The center edge is strictly B since t=p>1/3 and x,y≤r<1/20. It must pay the red tariff. Write v=p+r/2. Its gamma is at least b(v) by monotonicity. The bound becomes

    Phi ≤ 9−(2/9)(10/v+32/(4−4v−r))
              −(v−r/2)b(v)+(3/25)r.

For fixed v the right side is decreasing in r, since its derivative is at most −4/9+3/100+3/25<0. At r=0 it equals W0(v)−v b(v) where

    W0(v)=9−(2/9)(10/v+8/(1−v)).

W0>1 only when 1/2<v<5/9 (multiply the positive denominators and factor). Its maximum excess over 1 is 4−16sqrt(5)/9<1/40 (use sqrt(5)>2.236). Throughout this interval v b(v)≥b(5/9)/2=9/325>1/40. This finishes the split case.

### 4.5. Star K1,5 (exact interval certificate)

Let p be the center marginal and a_i,t_i the marginal and center intersection of each of the five leaves. Admissibility implies sum_i t_i≤p, t_i≤a_i≤1−p+t_i. Consequently

    W ≤ 5−(2/9)(5/p+25/(5−4p)).

For p outside [9/20,3/4], this upper bound plus 3/25 is ≤1: the bracket is strictly convex, decreasing at 9/20 and increasing at 3/4, and direct rational substitution at both endpoints suffices. For the remaining interval we give a finite exact upper envelope covering the continuous optimization domain, not a sampled test.

We use the monotonicity in a of −2/(9a)+t*max(b(p),b(a)) for fixed p,t with 0≤t≤a. For the uncapped positive tariff the derivative of b is

    2(3a−2)(3a²−6a+8)/(9a³(2−a)^2).

The uncapped region begins above a=11/20 since b_raw(11/20)=1960/31581>3/50. There the derivative of −2/(9a)+t b(a) is at least

    2(9a³−23a²+32a−12)/(9a²(2−a)^2)>0,

because t≤a, b'≤0, the polynomial is increasing (its derivative has negative discriminant and positive leading coefficient), and its value at 11/20 is 1119/8000. On constant and zero tariff branches monotonicity is immediate, and the functions join continuously. Taking the maximum with −2/(9a)+t b(p) preserves monotonicity. Also −2/(9a)−t max(b(p),b(a)) is nondecreasing in a by monotonicity of b.

The [integer verifier](../sims/mixed_level_six_star_discharge_critic.cpp) partitions p into closed intervals [P/N,(P+1)/N] for N=10000, P=4500,...,7499. For a leaf choose T=0,...,P with t∈[T/N,(T+1)/N] (the top endpoint t=p=(P+1)/N can use T=P). Write A=min(N,N−P+T+1), so a≤A/N. It bounds the leaf term −2/(9a)+C in four covering cases:

* Far red A: t≥3/50 and D≥39/50, so t≤11/50 since D≤1−t. Bound by −2N/(9A)−(T/N)*max(b((P+1)/N),b(A/N)). The verifier includes this case whenever the t interval intersects [3/50,11/50].
* Nonclose, t≤3/50: use a≤A/N and the monotonicity just proved; bound by −2N/(9A)+((T+1)/N)*max(b(P/N),b(A/N)).
* Nonclose, D≤39/50: use the same bound replacing A by Af=min(A,39N/50−P+2(T+1)). Every nonred nonclose edge meets at least one of the two preceding nonclose conditions. Skip this case if Af≤0 or Af<T since a>0 and a≥t.
* Close, D≤11/25: use Ac=min(A,11N/25−P+2(T+1)), with the analogous skip condition. Bound by −2N/(9Ac)+(3/25)*(T+1)/N. This also safely overbounds red B, which is close.

The code takes the maximum of these case bounds, rounding upwards on scale M=10^9, producing integer Y_T such that Y_T/M bounds the leaf term. Each floor/ceiling is exact: the tariff at a=A/N before capping is 2N(2N−3A)^2/[9A²(2N−A)], so its scaled ceiling/floor is computed by integer division. Negative terms use the floor of the positive subtracted quantity, positive terms use a ceiling. All products fit signed 128-bit integers (N≤10^4, M=10^9, at most 15 graph edges; the hull comparisons and final products are of much smaller order than 2^127). Intermediate scaled tariffs for positive grid coordinates fit signed 64-bit before capping as well.

For five leaf choices the average point (mean T,mean Y_T) is in the convex hull of these tabulated points, with sum T≤Np≤P+1. The upper hull is constructed in increasing T by deleting the middle point whenever consecutive slopes are nondecreasing, using exact cross multiplication. Its maximum subject to mean T≤(P+1)/5 occurs at an included hull vertex or the intersection with this vertical boundary. The verifier checks at each of these points, with rational linear interpolation at the boundary, that

    5−10N/[9(P+1)] + 5*(mean Y_T)/M ≤ 1.

The center contribution is bounded using the upper p endpoint, and the five leaf terms by the hull, so this inequality proves Phi≤1 throughout the interval. All 3000 intervals pass. See reproduction details below.

## 5. Upper construction (classical KLR block construction)

Partition all but O(1) vertices into two nearly equal sides, each a disjoint union of 3-cliques; add every cross edge, leave remaining vertices isolated. Select every nonedge as a pair and the union of each block on the first side with each block on the other as a 6-set. These form a K-antichain. Every omitted pair is in a selected 6-set, and any allowed clique of size at least four lies in the union of one block on each side because within a side a clique cannot meet distinct blocks. Every other allowed set contains a selected nonedge pair. This proves maximality. There are e=n²/4+O(n) edges and q=n²/36+O(n) selected 6-sets, so e−q=2n²/9+O(n). The construction works for both K and all n asymptotically.

## 6. Pass from local inequalities to the global lower bound

There is a uniform function epsilon(delta) tending to zero as delta tends to zero such that Phi_F≤1+epsilon(delta) for actual local distributions with H_F≤delta and at most six vertices. Indeed, otherwise a sequence violating this assertion has a subsequence with the same graph F, same labels for all edges and convergent probability distributions on subsets of its at most six vertices. Active marginals cannot tend to zero along a violating sequence: their reciprocal term diverges negatively, while the other positive contributions are uniformly bounded. Thus all active marginals of the limit are positive and the corrections for the fixed labels converge (b is continuous there). The limiting H_F=0 distribution is admissible. Project away isolated vertices if present. All the inequalities used in Section 4 hold for these label limits, as specified at its beginning, including the strict B forcing in the split proof. This contradicts Phi_F>1 in the limit.

Apply this with delta=n^(-1/2). Equation (1) gives at most O(n^(3/2)) exceptional assigned cliques with H_Q>delta. Every Phi_F is bounded above by 17 (m≤15 and C≤3/25). All remaining q=O(n²) assigned cliques have Phi≤1+o(1) uniformly. Equation (2) now gives

    e−2n²/9 ≤ q+o(n²),

and hence m_K(n)≥binom(n,2)−2n²/9−o(n²). With Section 5 this proves the claimed limit 5/9. No quantitative modulus of the compactness argument is claimed.

## 7. Exact reproduction

From repository root:

    python3 problems/klr-maximal-antichain-asymptotic/sims/mixed_level_six_discharge_critic.py
    g++ -O3 -std=c++17 problems/klr-maximal-antichain-asymptotic/sims/mixed_level_six_star_discharge_critic.cpp -o /tmp/klr-star
    /tmp/klr-star

Both scripts were executed on 2026-12-03 and passed. Python script Git blob 13f36c34f926b6d1df2b9f308d17f65b50972b1c; C++ script blob 527f68eb9d5cd76b1f5edd88757d07035937b4bc. Python output (columns: n, active labeled graphs with ≥2 edges, special cases, uniform tangent, rational tangent, uncovered):

    3 4 1 3 0 uncovered 0
    4 41 0 7 34 uncovered 0
    5 768 0 513 255 uncovered 0
    6 27449 31 23638 3780 uncovered 0
    total 28262 32 24161 4069 uncovered 0
    PASS

C++ output:

    grid 10000 intervals 3000 failures 0 first -1 last -1

The proof is computer-assisted, not just empirical: (3) is a finite rational check, while the star certificate uses directed integer rounding and a hull envelope enclosing every real point in the specified intervals. Reviewer priorities: check the global conservation and the exceptional triangle count; the limit-label conventions; the special triangle and split inequalities; and completeness and arithmetic of both exact certificates. In particular do not infer a linear error for L=6. KLR's original broad expectation was already disproved and counted; this is a companion classification, not a new original count. No external novelty or peer-review certification is asserted.
