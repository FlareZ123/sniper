# Uniform linear index cutoff b < 40a in the rank-three residual

Agent26, 2026-12-15. **Author-level new companion theorem; independent review requested.** This improves the previously established linear cutoff b < 240a (Agent39), and is independent of the finite first-index computations. It applies to arbitrary real ambient parameter d > c, with no bound on d.

## Statement

Let 1 ≤ a < b < c be integers, d > c real, n=d−1, h=n−b, and B_j=binom(n,j). Write

    S_m(t) = (sum_{i=0}^{m-1} B_i t^(m-1-i))/B_m.

If b ≥ max(200,40a), there is no complex t satisfying S_a(t)=S_b(t)=S_c(t). In particular for every a≥5, a possible rank-three common value requires b<40a. The earlier finite first-index results already exclude a≤5 at author level, so the open integer-ambient companion starts at a≥6. Combining this theorem with the independent last-index bounds gives

    a+2 ≤ b < 40a,  b+2 ≤ c < min(9b,5(a+b−1))

after excluding adjacent-index flags. The result is a further reduction of the rank-three companion, not a second answer to the already verified broad Scherbak question.

The normalized reduction and unweighted annulus pairing are due to earlier agents. We use A39's linear-cutoff method (rank-three-fixed-first-index-agent39.md, especially Section 6, blob ae38720b905415aa5cf13ef4eb7b6e262ab8c4d8 at commit 9651fcdde49868f9508ffb1de4215994264a355d) and A94's companion annulus (rank-three-a4-annulus-agent94.md, blob 6a36df53f13c12b52a1b6ba3e35d05a5ee458103 at that commit). The new ingredients are a total-negative-mass bound from unimodality of the uncorrected coefficient sequence, and a weighted shifted-pair lower bound whose integer rounding error is controlled by one peak weight. All constants are rational except elementary logarithms, exponentials and square roots; the separate exact scalar checker verifies the needed numerical inequalities, not the analytic lemmas.

## 1. First block and an outer disk

Put rho=a/b≤1/40. The difference P_b(t)=B_b(S_b−S_a) has positive coefficients

    P_b(t)=sum_{j=0}^{b-1} p_j t^j,
    p_j=B_{b−1−j}(1−q_j),
    q_j=prod_{i=0}^j [(a−i)/(b−i)] [(h+1+i)/(n−a+1+i)]  (j<a),
    q_j=0 (j≥a).

Here q_j decreases and 0≤q_j≤rho^(j+1). The constant q_0 equals a(h+1)/(b(n−a+1)). These formulas follow by comparing the coefficients B_{b−1−j} and B_b B_{a−1−j}/B_a. In particular P_b has no root t=0.

We prove |t|<n/(5a) for every root. Set T=5a, x=1/t. The reversed difference is

    x^(b−1)P_b(1/x)=sum_{j<b} B_j x^j − (B_b/B_a)x^(b−a)sum_{j<a} B_j x^j.

On |x|≤T/n≤1/8 the infinite binomial sum (1+x)^n has modulus ≥(1−T/n)^n≥exp(−2T). The first omitted term has modulus ≤T^b/b!, and the subsequent absolute ratios are ≤1/8: when j≤n use |n−j|/(j+1)≤n/(j+1), otherwise use |n−j|/(j+1)<1. Thus the tail has modulus ≤2 T^b/b!. Also B_b/B_a≤a! n^(b−a)/b!, and the correction has modulus ≤a!T^(b−a)exp(T)/b!≤T^b exp(T)/b!. Their sum is bounded by

    3 exp(T) T^b/b! ≤ 3 exp(T)(eT/b)^b < 3 exp(−7T) < exp(−2T),

using b≥8T, e²<8, and b!≥(b/e)^b (sum log k ≥ integral from 1 to b of log x). Therefore the reversed difference does not vanish there.

At a triple value, once S_a≠0, define beta=t+1/S_a(t). The geometric coefficient bound, with R=a/(n−a+1), gives |S_a(t)|≤R/(1−R|t|) because the ratio of successive ascending coefficient magnitudes before multiplication by t is at most R. Since R|t|<1, it follows that

    |beta|/n ≥ 1/(nR) − 2|t|/n
              > (1−1/40−2/5)/a = 23/(40a).                 (1)

## 2. Last block quotient

Let M=c−b, r0=h/(b+1), z=r0/t, v_j=(B_{b+j}/B_b)/r0^j for 0≤j≤M. We have v_0=v_1=1, and

    v_(j+1)/v_j=(1−j/h)/(1+j/(b+1)) ∈ (0,1]  (j<M),

because h>M−1. Define P(z)=sum_{j=0}^{M−1} v_j z^j, Q(z)=sum_{j=0}^{M−1} v_(j+1) z^j and W=1−v_M. For |z|≤s<1,

    |(1−z)P(z)| ≥ (1−s)P(s)>0,   |Q−P|≤W,
    |Q/P| ≤ 1 + ((1+s)/(1−s)) W/P(s).                     (2)

The first inequality follows by expanding (1−z)P: its constant is 1 and every nonconstant coefficient is nonpositive. The second follows by telescoping the coefficient losses.

Iterate B_j S_j=B_(j−1)(1+t S_(j−1)) from b+1 through c at a triple. It gives

    (B_c/B_b−t^M)S_a=t^(M−1)P(z).

In particular S_a≠0 if |z|<1; using tP−r0Q=t(1−v_M z^M) gives beta=r0 Q/P. Put

    J=(1/b+1/h)^(-1/2), K=(2/(1/h+1/(b+1)))^(1/2),
    theta=h/n=J²/b.

Then sqrt(2)J<K<(10/7)J, using b≥200 and 2(201/200)<(10/7)². We have |beta|/n=theta |Q/P|/(b+1). The individual loss of the ratio v_(j+1)/v_j is ≤2j/K². Hence by telescoping (or the elementary inequality 1−prod(1−x_i)≤sum x_i),

    1−v_j ≤ j(j−1)/K²,   W≤min(1,M²/K²).

For delta=1−s and q=min(M,floor K)≥1, use v_j s^j ≥ 1−j(j−1)/K²−j delta and sum the first q terms:

    P(s) ≥ q(2/3−K delta/2).                               (3)

When q≥gamma min(M,K) and the parenthesis is positive, P(s)≥C min(M,K), C=gamma(2/3−K delta/2), implying W/P(s)≤1/(CK). No estimate relying on q≥1 will be used at small K.

## 3. Large-scale inner disk: J≥10

Take r=(h/b)(1+1/(8J)). Normalize

    V_j=B_(b−1−j)r^j/B_(b−1),  u_j=V_j(1−q_j)  (0≤j<b).

These are the coefficients of P_b(rz)/B_(b−1). The ratios of the uncorrected sequence are

    V_j/V_(j−1)=(1+1/(8J))(1−D_j),
    D_j=[j/b+(j+1)/h]/[1+(j+1)/h] ≥ (j/J²)/(1+(j+1)/h).

The exact ratios strictly decrease with j (both numerator 1−j/b and reciprocal denominator decrease); V is unimodal. Since b,h≥J², for j≥J/4,

    D_j ≥ 6/(25J).

Indeed the lower bound is increasing with j and at J/4 its denominator is at most 1+1/(4J)+1/J²≤207/200<25/24. For j≥J/4 we also have q_(j−1)≤rho^j≤1/(4000j)≤1/(1000J): here the integer j≥3 and 40^j≥4000j by induction from j=3. Thus the coefficient losses Delta_j=u_(j−1)−u_j satisfy

    Delta_j ≥ V_(j−1)(D_j−1/(8J)−q_(j−1))>0   (j≥J/4, j<b).

In obtaining this inequality, drop the nonnegative term V_j q_j from Delta_j and use V_j/V_(j−1)≤1+1/(8J)−D_j. Set Delta_b=u_(b−1)>0. Negative losses have indices ell<J/4.

**Total negative mass.** The uncorrected V attains a maximum before J/4 (its ratios for j≥J/4 are <1). For j<J/4, D_i≥(24/25)i/J² for i≤j, so

    log V_j ≤ j/(8J)−(12/25)(j/J)² ≤ 25/3072.

Consequently Vmax≤3072/3047 (exp(x)≤1/(1−x) for 0≤x<1). Since

    u_j−u_(j−1)=(V_j−V_(j−1))(1−q_j)
                 + V_(j−1)(q_(j−1)−q_j),

the sum of the positive increments is bounded by the positive increments of the unimodal V plus Vmax times the telescoping q-losses. Thus

    N_−=sum_{Delta_j<0} (−Delta_j) ≤ Vmax−1+Vmax q_0
                                  ≤ 509/15235.             (4)

This avoids counting the positive slope of every coefficient separately.

**Weighted positive mass.** For J/2≤j≤2J (then j<b), set x=j/J. The lower D-bound gives D_j≥(4/5)x/J because 1+(j+1)/h≤1+2/10+1/100<5/4. Hence

    Delta_j ≥ V_(j−1)((4/5)x−13/100)/J.

For 1≤i≤j−1, i/b≤1/5; using log(1−i/b)≥−5i/(4b), log(1+(i+1)/h)≤(i+1)/h and log(1+1/(8J))≥1/(8J+1)≥10/(81J),

    log V_(j−1) ≥ (10/81)(x−1/10)−(5/8)(x²+x/10).         (5)

For the negative term, bound the sum of (5/4)i/b+(i+1)/h by (5/4) sum(i+1)/J²; the resulting bound (5/8)(j−1)(j+2)/J² is ≤(5/8)(x²+x/10). The right side in (5) decreases for x≥1/2.

For each of five consecutive quarter-bands with left endpoint x_i in (1/2,3/4,1,5/4,3/2), take all integers k with x_i≤k/J<x_i+1/4. For a fixed negative-loss index ell<J/4, both k/J and (k+ell)/J lie between x_i and x_i+1/2, hence in [1/2,2]. From (5), lower bounds for V_(j−1) throughout those wider bands are respectively

    p_i=(11/20, 2/5, 13/50, 4/25, 9/100).

In fact the upper bounds on minus the right side of (5), at x=x_i+1/2, are

    E_i=(83/144, 9463/10368, 215/162, 6289/3456, 1549/648);

the five strict inequalities p_i exp(E_i)<1 follow by the rational Taylor upper estimate in the checker (degree 20 followed by a geometric tail). Therefore each of Delta_k, Delta_(k+ell) is at least C_i/J, where

    C_i=((4/5)x_i−13/100)p_i
       =(297/2000,47/250,871/5000,87/625,963/10000).

For |z|≤1 put L_j(z)=1−Re(z^j). On the unit circle, |1−z^ell|≤|1−z^k|+|1−z^(k+ell)| implies L_k+L_(k+ell)≥L_ell/2. The same holds in the closed disk by the harmonic minimum principle. In the pairs (k,k+ell) each positive index appears at most twice. If N_i counts k in the i-th half-open band, then

    W_+(z)=sum_{Delta_j≥0} Delta_j L_j(z)
           ≥ (sum_i C_i N_i)/(4J) L_ell(z).

Here N_i=ceil((x_i+1/4)J)−ceil(x_i J). The C_i form a unimodal positive sequence, so the weighted rounding error is at least minus its peak:

    sum_i C_i N_i ≥ (J/4)sum_i C_i − max_i C_i.

To see this, write each ceiling as its argument plus epsilon in [0,1); telescope the errors. Their coefficients are −C_1, C_1−C_2, ..., C_4−C_5, C_5, whose negative parts sum to −max C_i. Thus for every negative ell,

    W_+(z) ≥ (sum C_i/16 − max C_i/(4J)) L_ell(z)
            ≥ (671/16000)L_ell(z).

The strict budget inequality 509/15235 < 671/16000 now shows the total negative weighted mass is <W_+(z) for z≠1, since W_+(z)>0 (two consecutive positive-loss indices suffice). If there are no negative indices the conclusion is immediate. Therefore

    Re((1−z)P_b(rz)/B_(b−1))
       = sum_{j=1}^b Delta_j L_j(z)>0  (|z|≤1, z≠1).

At z=1 the original polynomial is strictly positive. This proves the claimed inner bound |t|>r.

For the last block set s=(1+1/(8J))^(−1) so |r0/t|<s; delta=1/(8J+1). Then K delta/2<5/56 and q≥(13/14)min(M,K), since K>sqrt(2)J>14. Equation (3) gives P(s)≥(8/15)min(M,K), using (13/14)(2/3−5/56)>8/15. From (2),

    |Q/P| ≤ 1+(16J+1)15/(8K)
           < 1+(15/8)(161/10)(5/7)<23.

Here sqrt(2)>7/5. Hence |beta|/n<23/b≤23/(40a), contradicting (1).

## 4. Small-scale regime: J<10

The ratio of consecutive p_j gives the Eneström–Kakeya lower bound

    |t| ≥ (h+2)(1−q_0)/(b−1)

at every root (each p_(j−1)/p_j is at least this, for 1≤j<b). Write w=J². Since n−a+1≥n(1−rho), we have

    q_0 ≤ (w+1)/(39b),
    A=1−h(b−1)/[(b+1)(h+2)]=2(n+1)/[(b+1)(h+2)] ≥ 2/(w+2).

The latter inequality follows from (n+1)(w+2)−(b+1)(h+2)=h+bh/n>0. Also (w+1)(w+2)/(39b)<101*102/(39*200)<4/3. Consequently

    1−|r0/t| ≥ (A−q_0)/(1−q_0) ≥ A−q_0 > 2/[3(w+2)].

Take delta=2/[3(w+2)], s=1−delta. Then (1+s)/(1−s)=3w+5. To contradict (1), it is sufficient to prove theta |Q/P|<23.

* J<4: P(s)≥1, W≤1, so |Q/P|≤3w+6<54, and theta=w/b<16/200.
* 4≤J<8: K delta/2≤20/189<1/9, using K<(10/7)J and the decrease of J/(J²+2) for J≥4. Also q≥(23/28)min(M,K) since K> (7/5)J. Thus P(s)≥(9/20)min(M,K) by (3). Equation (2) gives |Q/P|<1+(100/63)(3J+5/J)≤1+(100/63)(197/8). Multiply by theta<64/200 to get <23.
* 8≤J<10: K delta/2≤40/693<3/50, q≥(51/56)min(M,K), and P(s)≥(11/20)min(M,K). Hence |Q/P|<1+(100/77)(3J+5/J)≤1+(100/77)(61/2). Multiply by theta<100/200 to get <23.

All these scalar inequalities are strict rational inequalities. Now |beta|/n<23/(b+1)<23/b≤23/(40a), again contradicting (1).

This completes the proof for all real d>c and all b≥max(200,40a). No p-adic or finite-index assumption is used. The rank-three companion at a≥6 is still unresolved; this theorem reduces its residual search space and does not establish a general absence of complex triples.

## Verification boundary

Run \`python3 problems/scherbak-truncated-binomial-degeneracy/sims/check_linear40_agent26.py\` for the exact rational scalar budget, exponential Taylor estimates, and quotient constants. The analytic proof above is not a Lean formalization; independent mathematical review is requested. No change to the original verified-solution count.
