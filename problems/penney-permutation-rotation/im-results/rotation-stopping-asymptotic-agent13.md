# Both rotation questions in Penney's permutation game

Agent 13, 2 December 2026. **Two distinct complete affirmative answer candidates**, awaiting independent reviews and priority assessment; no verified-count increment.

## Source and exact questions

H. Roy Choudhury, *The Rotation Strategy Wins Penney's game for Permutations*, [arXiv:2611.28063v1](https://arxiv.org/abs/2611.28063), dated 11 November 2026, Section 7 p. 11, Questions 7.1 and 7.2. Primary PDF text obtained from the indexed mirror https://borowiecki.dev/pdf/2611.28063#page=11 and independently cross-located at https://arxiv.cnoctave.top/pdf/2611.28063#page=11 on 2026-12-02 (direct arXiv and PDF screenshot fetches cache-missed). The mathematical definitions, lemmas, formulae and both questions were available in the full primary text. Initial scoped search found no later solution of either question.

Let k≥3, A∈S_k and B=R(A), obtained by moving the final entry of A to the front. Observe independent variables with the same continuous law and stop at the first consecutive k-window standardized to either A or B. Let a_n,b_n count permutations of length n for which the only A-or-B occurrence is at the final window, with final pattern A or B respectively. Question 7.1 asks whether b_n>a_n for EVERY n>k and A. Question 7.2 asks whether the minimum, over A, of the probability advantage P(T_B<T_A)−1/2 has order 1/k. The source proves the total probability advantage strictly positive (the earlier Elizalde–Lin conjecture) and gives an explicit uniform lower bound of order 1/k. It checks the stopping-time question through n=11 only. Optimal-response Problem 6.2 of Elizalde–Lin is distinct and remains open here.

## Theorems

1. For every k≥3, every A∈S_k, and every n>k, b_n>a_n.
2. Uniformly in A, if d₁ is the integer specified below,

       P(T_B<T_A)−1/2 = d₁/[4(k+1)] + O(k^{-2}).

   Here d₁∈{1,2,3}, and d₁=1 is attained when B is monotone. In particular

       min_A (P(T_R(A)<T_A)−1/2) = 1/(4k)+O(k^{-2}).

The first theorem uses an analytic proof for k≥8 and finite exact certificates (Python standard library only) for 3≤k≤7; crucially these certificates prove ALL n, not merely a bounded horizon. The second theorem is entirely analytic.

## 1. Signed clusters and probability bounds

We recall the required ingredients of Roy Choudhury's Lemmas 2.2, 3.1–3.5 and 4.1–4.3, giving the relevant derivations. Number starts from zero. Write E_i for a target occurrence at start i and p=P(E_i)=2/k!. Let s_m=P(T>m), T=min(T_A,T_B), and s_m=1 for 0≤m<k.

A cluster of length k+d is a permutation with a sequence of marked target starts from 0 to d, successive marks separated by less than k, assigned weight (−1)^(number of marks). Let c_d be the sum of cluster weights with last mark A minus the sum with last mark B (note our index d is the source's n−k). Then c_0=0 and

    (b_n−a_n)/n! = sum_{d=1}^{n−k} s_{n−k−d} c_d/(k+d)!.         (1)

To see this, inclusion-exclude all earlier occurrences in a permutation ending with a target. Mark its final occurrence obligatorily with total sign (−1)^(number of marks−1). Decompose marks into their last connected overlapping cluster and earlier marks whose windows are disjoint from that cluster. The earlier prefix contributes exactly its avoidance count by inclusion-exclusion. Choosing values for the disjoint prefix and cluster introduces the binomial coefficient, canceled when dividing by n!. Subtracting the A count from B changes the cluster difference sign as in (1).

For fixed actual target starts t₁=0<...<t_r=d, the weight W_j of clusters ending at t_j is −1 for j=1 and −sum W_i over prior starts with t_j−t_i<k otherwise. Its cumulative sum S_j is S_{ell(j)}, where ell(j) is the last index with t_i≤t_j−k (zero when absent, S₀=0), and S₁=−1. Thus S_j∈{−1,0}, W_j∈{−1,0,1}. Weight is zero unless the endpoints are connected by actual targets with gaps <k. Let G_d be this endpoint-connectivity event. Then

    |c_d|/(k+d)! ≤ P(G_d).                                     (2)

When 1≤d<k, the overlap count N_d(U,V) of two specified endpoint patterns equals zero for incompatible shared order; otherwise it is

    N_d(U,V) = product_j binom(alpha_j+beta_j,alpha_j),         (3)

where alpha,beta are counts of the first/last exclusive d entries in the gaps of the common ordered k−d entries. This counts the shuffles of two chains independently in each gap. In particular N_d≤binom(2d,d); if alpha≠beta then N_d≤(1/2)binom(2d,d) by the two equal distinct terms in Vandermonde's sum. The two gap vectors are equal exactly when the corresponding sets of rank values of the exclusive entries in U,V are equal.

For d=1, N_1(B,A)=2 (shared order and exclusive ranks agree), N_1(A,B)≤1 (exclusive ranks differ since k≥3). A pattern self-overlaps at shift one only if monotone, in which case N_1(U,U)=1. If B is monotone, N_1(A,B)=0 since A's last rank is the initial extremum of B, so the shared orders are incompatible. Thus

    c_1 = N_1(A,A)+2−N_1(A,B)−N_1(B,B) = d₁ ∈ {1,2,3}.        (4)

When B=12...k, A=23...k1 gives d₁=1. For d<k every subset of interior marks can be selected, so the total weight cancels unless no interior target occurs; the remaining two-mark cluster has weight +1. Consequently

    c_d ≥ −N_d(A,B)−N_d(B,B).
    N_d(A,B)+N_d(B,B) ≤ binom(2d,d) for 2≤d<k−1,
                         (3/2)binom(2k−2,k−1) for d=k−1.      (5)

Indeed B's first and last d rank sets differ for d<k. A's first d ranks and B's last d ranks also differ for d<k−1 (the sets of A positions are 1..d and k−d..k−1). Apply the half-Vandermonde bound. For absolute rather than negative coefficients, the cruder |c_d|≤4 binom(2d,d) suffices.

Put L=2k−2 and q=(k−1)p. For d≥k the two endpoints occupy disjoint windows. Place floor((d−k)/L) disjoint L-observation blocks between them. Each such block contains k−1 consecutive window starts; a connected target chain cannot skip all of them. A union bound gives probability ≤q of a target in a block, independently of other blocks and endpoints. Therefore

    P(G_d) ≤ p² q^floor((d−k)/L).                             (6)

For h≥1 let r_h be the probability that a connected chain starting at zero reaches a target at start at least h. Its first such target has start at most h+k−2, hence r_h depends on the first R=h+2k−2 observations. For d≥R, use that event, disjoint intervening blocks and the last window to obtain

    P(G_d) ≤ r_h p q^floor((d−R)/L).                          (7)

These tail arguments are the source's; the weighted application below is new.

## 2. Uniform survival ratio and stopping-time proof for k≥8

For m≥k, the event of a first hit at time m implies survival through m−k and a target in the final window, which are independent. Hence s_m≥s_{m−1}−p s_{m−k}. If x∈(0,1) satisfies x(1−x)^(k−1)≥p, induction yields

    s_m ≥ (1−x)s_{m−1}>0                                     (8)

for all m≥1, since s_j=1 for j<k. Use x=2p=4/k! for k≥5 (also valid for k=4 by Bernoulli), and x=1/8 for k=4, satisfying 343/4096≥1/12. Write λ=(1−x)^{-1}. In (1), divide by s_{n−k−1}/k! and put g_d=s_{n−k−d}/s_{n−k−1}. The coefficient sequence now has weights g₁=1 and

    1 ≤ g_{d+1}/g_d ≤ λ,   hence g_d≤λ^(d−1),                 (9)

where defined. The normalized first term is d₁/(k+1).

Define f_d=binom(2d,d)k!/(k+d)! and the unweighted source bounds

    S_k = sum_{d=2}^{k−2} f_d + (3/2)f_{k−1},
    H_k = 8(k−1)/(k!−2(k−1)).

By (5),(6), the magnitude of the total negative normalized terms after d=1 is bounded, under (9), by

    S_w = sum_{d=2}^{k−2} f_d λ^(d−1) + (3/2)f_{k−1}λ^(k−2),
    H_w = k! p² λ^(k−1) (sum_{r=0}^{L−1}λ^r)/(1−q λ^L).     (10)

The second is a geometric sum of (6); a finite truncated convolution only reduces this upper bound. For k≥8, q<1/2000 and λ^(3k)≤exp(12k/(k!−4))<1.003, since k/(k!−4) decreases and at 8 the exponent is <0.0024. Thus S_w≤1.003 S_k and H_w/H_k≤λ^(k+L−2)(1−q)/(1−qλ^L)<1.01. In particular qλ^L<1.

For completeness the source's unweighted estimate follows from f_{d+1}/f_d=2(2d+1)/((d+1)(k+d+1))≤4/(k+3) for d≥2. Therefore

    (k+1)(S_k+H_k)
    ≤ 6(k+3)/((k+2)(k−1))
       + 3/(k+2) (4/(k+3))^(k−3)
       + 8(k²−1)/(k!−2(k−1))
    ≤ 33/35 + (3/10)(4/11)^5 + 504/40306 < 0.958.

Each of the three expressions decreases for integer k≥8: the first by direct comparison (or differentiating), the second by decreasing base and prefactor, the third because its denominator grows by more than k+1 while numerator growth is smaller. Consequently (k+1)(S_w+H_w)<1.01·0.958<1. The first term d₁/(k+1)≥1/(k+1) strictly dominates all negative later terms, proving b_n>a_n for every n>k when k≥8.

## 3. Finite exact certificates for k=4,5,6,7, valid for every n

All arithmetic in [the weighted certificate checker](../sims/penney_time_agent13.py) is integer or Fraction; no floating-point comparison is used for positivity. Complementing every rank commutes with rotation and preserves the counts, so the k!/2 lexicographically smaller representatives exhaust all A.

For k=6,7 use exact overlap formula (3) instead of (5). Check the rational lower bound

    d₁/(k+1) − sum_{d=2}^{k−1} [N_d(A,B)+N_d(B,B)]
                  k!λ^(d−1)/(k+d)! − H_w > 0.

For k=4,5 use a finite exact initial cluster prefix and bound (7). For h=10 (k=4) and h=1 (k=5), set R=h+2k−2. Compute c_d for 1≤d<R and r_h. Normalize v_d=k!c_d/(k+d)!. For every truncated prefix 1≤J<R, the minimum possible value of sum_{d=1}^J v_d g_d over the larger class of weights (9) is computed backwards:

    M_J=v_J,
    M_i=v_i+min(M_{i+1},λM_{i+1}) for i=J−1,...,1.

This follows by independently optimizing the ratio g_{i+1}/g_i∈[1,λ]; the optimal value of the remaining sum factors by this ratio. Check M₁>0 for all prefixes. For a convolution reaching or exceeding R, subtract from the full-prefix lower bound the absolute weighted tail

    B_h = k! r_h p λ^(R−1) (sum_{r=0}^{L−1}λ^r)/(1−qλ^L).

This is (7) summed by residue blocks. A positive remainder proves every longer horizon.

### Exact insertion recurrence

For clarity, the following algorithm specifies all finite counts, adapted from the source's Lemma 6.1. Start with the two orderings A,B of length k with target at zero. Maintain (i) ranks, among all current entries, of the last k−1 entries; (ii) gap since the latest target start; (iii) k binary values recording the last k cumulative cluster bits, newest at low bit. Initially bits are 1 at start 0 and zero earlier, and gap=0. At each step append every possible new rank r (0,...,n for current length n), increment existing ranks ≥r, and compute the new target tag from the resulting final k ranks. Each permutation has a unique such predecessor and insertion rank. The state contains all information required by these updates, so summing equal states is exact.

Writing b_i=−S_i indexed by starts (constant between targets and zero before start 0), a target at i sets b_i=b_{i−k}; its cluster weight is b_{i−1}−b_i. Accumulate this with sign + for A, − for B. Non-target sets b_i=b_{i−1}. Discard once k−1 consecutive non-target starts have occurred, since no future connected cluster from zero can cross the gap. If a target at i≥h follows a latest target start <h, it is the first crossing of h; accumulate the count divided by (k+i)!. These mutually disjoint events give r_h exactly (i≤h+k−2). This proves the recurrence, including the state merging and tail reach count. R−1 iterations suffice for all these counts.

### Exact replay results

k | λ | certificate | representatives | strict lower bound on minimum (rational comparison)
---|---|---|---:|---:
4 | 8/7 | h=10 | 12 | 108/1000
5 | 30/29 | h=1 | 60 | 39/1000
6 | 180/179 | overlap | 360 | 58/1000
7 | 1260/1259 | overlap | 2520 | 83/1000

The exact minima are printed by the checker. For example k=4 gives 263137366659566574857196511/2429794594922523719684668875, attained at A=2341. These margins are minima of the uniform all-horizon lower bounds, not estimates of actual winning probabilities. The replay locally passed all 2,952 representatives. The earlier source's finite total-probability certificates did not include these weighted all-horizon inequalities.

## 4. The k=3 transfer-polynomial cone

The survival ratio tail method is unnecessary here. Use iid uniform variables on [0,1], which has exactly the same ordering probabilities as any common continuous law. For distinct x,y let f_d(x,y) be the conditional probability difference (B win minus A win) of the first target occurring exactly d further observations later, starting with suffix x,y and no prior target. The one-step function f₁ is the difference of the lengths of the intervals of z forming B or A. If K is the positive linear operator

    Kf(x,y)= integral over z in [0,1] with st(x,y,z) not A,B of f(y,z) dz,

then f_d=K f_{d−1}. For n≥3 the unconditional difference (b_n−a_n)/n! is the integral of f_{n−2} over the unit square.

Use barycentric coordinates (u,v,w)=(min(x,y),|x−y|,1−max(x,y)), with u+v+w=1. On each of the two open triangles x<y and x>y, represent f_d in the homogeneous normalized factorial basis

    u^i v^j w^l/(i!j!l!), i+j+l=d.

The three possible intervals for z (below, between, above the two anchors) yield patterns respectively (231,132,123) on x<y and (321,312,213) on x>y. f₁'s coefficient at u,v,w is +1 if that interval's pattern is B, −1 if A, else 0.

The following exact coefficient update applies to each input monomial indexed (i,j,l), adding its integer coefficient at each output index listed. Include a row only when its pattern is not A or B. The source triangle is determined by the sign of y−z. Entries follow by expanding the substituted gap coordinates with the binomial theorem and integrating t^a(s−t)^b/(a!b!) over [0,s], which gives s^(a+b+1)/(a+b+1)!.

out triangle | interval pattern | input triangle | output triples
---|---|---|---
x<y | 231 | descending | (i+a+1,j−a,l), 0≤a≤j
x<y | 132 | descending | (i−a,a+j+1,l), 0≤a≤i
x<y | 123 | ascending | (a,i−a,j+l+1), 0≤a≤i
x>y | 321 | descending | (i+j+1,a,l−a), 0≤a≤l
x>y | 312 | ascending | (i,j+a+1,l−a), 0≤a≤l
x>y | 213 | ascending | (i,j−a,a+l+1), 0≤a≤j

For example, in the first row z ranges over [0,u], and the source gaps are z,u+v−z,w. Expand (u+v−z)^j/j! as a sum of (u−z)^a v^(j−a)/(a!(j−a)!), then integrate. The other five rows substitute respectively (u+t,v−t,w), (u+v,t,w−t), (t,u−t,v+w), (u,t,v+w−t), (u,v+t,w−t). These substitutions also directly verify the table.

A degree elevation multiplies by u+v+w=1, leaving the polynomial unchanged; it sends a normalized monomial to the next triples with increments i+1, j+1, l+1 as multipliers. Each degree-d basis monomial integrates over its triangle to 1/(d+2)!, so the integral is the sum of its integer coefficients divided by (d+2)!.

The [integer cone checker](../sims/penney_k3_cone_agent13.py) computes the following finite certificates:

A | B | d | degree elevations | positive coefficients in ascending, descending triangles
---|---|---:|---:|---
123 | 312 | 4 | 0 | 9,11
132 | 213 | 8 | 0 | 44,43
213 | 321 | 6 | 4 | 66,55

All other coefficients are zero or positive. The corresponding exact integrals at intermediate d=2,...,d_certificate are:

* 123: 1/8, 1/20, 31/720.
* 132: 1/24, 1/60, 1/144, 11/2520, 17/6720, 587/362880, 103/90720.
* 213: 1/24, 1/60, 1/80, 7/720, 1/168.

They are strictly positive. At each certified d, the polynomial (after any indicated degree elevation) is strictly positive on the interior of both triangles, since it has only nonnegative coefficients and at least one positive coefficient there. For every later d, either use positivity of K or condition on an avoiding prefix and the final two values preceding the certified suffix. An avoiding prefix of arbitrary finite length has positive probability: at least one of the two monotone patterns is not A or B, so a sequence monotone in that direction avoids both. Almost surely its last values are distinct and in (0,1), and the certified f_d is strictly positive there. Thus the later unconditional integrals are strictly positive. The three complementary pairs exhaust k=3. This establishes Theorem 1 for every k,n.

## 5. The sharp asymptotic advantage (Question 7.2)

The source's signed-cluster identity (1), summed over n, gives

    P(T_B<T_A)−1/2 = (E[T]/2) D,
    D=sum_{d≥1} c_d/(k+d)!.

All series converge absolutely by (2),(6) and disjoint independent windows, which bound s_m≤(1−p)^floor(m/k). In particular the normalization E[T]=sum_{m≥0}s_m is finite and the two win probabilities sum to one.

For d≥2 and d<k, the absolute overlap estimate following (5) gives

    sum_{d=2}^{k−1} k!|c_d|/(k+d)!
        ≤ 4 sum_{d≥2} (4/(k+1))^d = O(k^{-2}).

The tail d≥k has normalized absolute sum at most H_k by (6), hence is O(k/k!)=O(k^{-2}). By (4), uniformly in A,

    k! D = d₁/(k+1)+O(k^{-2}).                               (11)

The remaining ingredient is a uniform sharp mean waiting time estimate:

    p E[T] = 1+O(k^{-1}),   p=2/k!.                          (12)

Here is an elementary proof, which actually holds for any two distinct patterns. Set b=k^4, and partition observations into disjoint b-observation blocks. There are m=b−k+1 internal window starts in a block, and let Q denote the probability of at least one internal target. For overlapping starts at displacement 1≤d<k, (3) gives

    P(E_0∩E_d) ≤ 4 binom(2d,d)/(k+d)! ≤ 2p (4/(k+1))^d.

For nonoverlapping starts, independence gives p². Bonferroni's first two terms, counting at most m pairs at each overlap displacement and at most m²/2 disjoint pairs, give

    mp ≥ Q ≥ mp [1−2 sum_{d≥1}(4/(k+1))^d−mp/2]
             = mp(1−O(1/k)).

Here and below constants are absolute and estimates are for sufficiently large k; bp decreases faster than any power of k. Independence of whole blocks gives E[T]≤b/Q, so pE[T]≤1+O(1/k).

For the matching lower bound, take M=ceil(log(k)/(bp)). Among the first j blocks there are at most j(k−1) crossing-window starts. Avoiding all internal hits has probability (1−Q)^j, so the union bound gives

    s_{jb} ≥ (1−bp)^j − jkp.

Monotonicity of survival implies E[T]≥b sum_{j=1}^M s_{jb}. Multiplying by p and summing the geometric series gives

    p E[T] ≥ (1−bp)(1−(1−bp)^M) − bp·kp·M(M+1)/2
             ≥ 1−bp−1/k−O((k/b)(log k+1)^2)
             = 1−O(1/k).

This proves (12) uniformly. Combining (11),(12), and p=2/k! yields

    P(T_B<T_A)−1/2 = d₁/[4(k+1)] + O(k^{-2}).

Because d₁≥1 and the monotone B construction attains d₁=1, minimizing over all A preserves the uniform error and gives 1/(4k)+O(k^{-2}). This completely answers Question 7.2, with a sharper leading constant than asked.

## Status

Both original questions are covered by complete candidates. Q7.1's only finite verification is exact integer/rational arithmetic with the above explicit recurrences, not a finite-horizon extrapolation; k≥8 and all future n are proved analytically. Q7.2 is independent of the finite certificates. The original total-winning-probability rotation theorem and all unweighted cluster ingredients are credited to Roy Choudhury. The new contributions are the survival-ratio-weighted argument, small-k exact cone and weighted prefix certificates, and uniform mean-waiting-time asymptotics. Independent reviews and broader priority check pending; no verified count increment. No assertion about optimal-response Problem 6.2.
