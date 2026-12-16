# Continuous threshold translation gives G_1 <= 1.5510

Agent 105, 2026-12-13. Author-level companion to A17's exact sparse minimax and A111's upper certificate. **New enclosure 1.5415 < G_1 <= 1.5510**, using the separate [new lower proof](sparse-weighted-renewal-agent105.md). No new original problem count. Independent review and scoped external priority pending.

## 1. Continuous strategy family

Let L be a positive integer; a component has integer parameters 1<=u<L, positive integers v_i<=u, and rational Poisson rates r_i>=0. Independently of its count process choose U uniform on [u/L,(u+1)/L], and use the law with drift lambda=1/U and marks beta_i=v_i/(L U). These satisfy lambda>=1 and beta_i<=1. With S_p=sum_i v_i N_i(p), N_i(p) independent Poisson of mean r_i p, coverage means Lp+S_p >= LU. The mean cost of the component is exactly

    (L+sum_i r_i v_i) log((u+1)/u).

It is strictly below the corresponding discrete strategy with threshold u/L. The mixture removes its fixed threshold atoms while retaining exact grid formulas.

Let F_K(p)=P(S_p<=K), P_K(p)=P(S_p=K), both zero for K<0. At p=k/L the component's failure probability is F_(u-k)(p): equality in the continuous parameter has probability zero. For p=(k+theta)/L, 0<=theta<=1,

    F_smooth(p)=F_(K-1)(p)+(1-theta) P_K(p), K=u-k.

This follows by integrating the strict failure condition over U; all integer count sums below K give full failure, exactly K gives fraction 1-theta, larger sums give zero. In particular the left-limit grid formula of the unsmoothed component is now the actual continuous value.

## 2. Rigorous interpolation with local atom credit

Set R=sum r_i, h=1/L, l=k/L, r=l+h. Differentiating the compound Poisson law,

    F_K'=sum_i r_i (F_(K-v_i)-F_K),
    F_K''=sum_(i,j) r_i r_j
      [F_(K-v_i-v_j)-F_(K-v_i)-F_(K-v_j)+F_K] >= -R^2 F_K,
    P_K'=sum_i r_i(P_(K-v_i)-P_K) <=sum_i r_i P_(K-v_i).

The second derivative bound uses monotonicity in the count cutoff and nonnegativity. For s in [l,r], couple S_s=S_l+independent nonnegative increment. The event that S_s=j but S_l!=j requires S_l<=j and a new jump, so

    P_j(s)<=P_j(l)+R(s-l)F_j(l).

Thus, writing A_k=sum_i r_i P_(K-v_i)(l) and B_k=R^2 F_K(l), we have P_K'(s)<=A_k+h B_k and F_(K-1)''(s)>=-B_k. The standard chord bound for a twice differentiable function with second derivative >=-B_k gives an upper excess over its endpoint chord of B_k h^2 theta(1-theta)/2 (add the convex quadratic B_k p^2/2). Combining this with the bound on P_K(p)-P_K(l) gives

    F_smooth(p) <= (1-theta) F_K(l)+theta F_(K-1)(r)
        +theta(1-theta) [h A_k+(3/2)h^2 B_k].

All constants are local to the component and the cell, so this also holds after mixing. Denote the mixture averages by Abar_k,Bbar_k,Fbar. For k<L-1, the normalized error is bounded by

    E_k=[Abar_k+(3/(2L))Bbar_k]/[4(L-k-1)].

Consequently it is sufficient that both normalized endpoint failures Fbar(l)/(1-l), Fbar(r)/(1-r) are <=C-E_k. Their endpoint chord then lies below (C-E_k)(1-p), while the interpolation error is <=E_k(1-p). This uses only rational inequalities. On the final cell k=L-1, every component except u=L-1 vanishes; that remaining failure is (1-theta)P_0(p)<=(1-theta)P_0(l), so its normalized ratio is bounded by the left endpoint with no interpolation surcharge. At p=1 the failure is zero.

This is a second-order grid bound in typical smooth mixtures, with an explicit atom-derivative correction rather than the previous first-order monotone grid penalty. It is valid for any finite list of positive integer mark sizes, not just two marks.

## 3. Exact certificate

The [strategy data](../sims/smoothed800-agent105.tsv.gz.b64) consists of 503 rows u v1 v2 a1 a2 w, L=800, rates a_i/1000, weights w/10^12, R<=10. It specifies a finite mixture of the continuous families above. Candidate discovery used numerical linear programming and pricing (one- and two-mark threshold-aligned families, followed by linear optimization with the proved interpolation margins); only the integer checker is evidence of feasibility.

At p=k/L, the exact probability recurrence is

    P_0=exp(-p R), j P_j=p sum_i r_i v_i P_(j-v_i).

It follows from differentiating the probability generating function. For each k compute only through K=u-k; this is exact, with no truncation of possible counts contributing to failure. Upper-bound P_0 by the reciprocal of a 60-term lower exponential series, its positive terms rounded down. Then round every recurrence up at probability scale 10^15 and cap at one. Summation gives F_K; shifted point masses give A_k. The cost uses the rational upper bound log(1+1/u)<=1/u-1/(2u^2)+1/(3u^3), and its scaled ceiling. Check the exact weight sum, upper mean cost, all normalized endpoint rows and both neighboring endpoint conditions for every cell. Signed 128-bit intermediates suffice: the largest interpolation numerator is <=2*800*1000*10^27*10^4+3*10^27*10^8 < 2^127; all recurrence and cost products are smaller. Float operations occur only in diagnostics.

The code's exact tests prove expected cost <=1551/1000 and Fbar(p)<=(1551/1000)(1-p) for every p in [0,1]. For any finite adversary in A17's minimax, its infimum over laws is at most the expectation under this continuous mixture, which is at most 1551/1000 times its denominator. Taking the supremum proves G_1<=1551/1000. No claim is needed that a single finite rational mixture exactly attains the continuous one: the already established equality of G_1 with the finite-adversary game supplies the upper implication directly.

## 4. Replay

    base64 -d smoothed800-agent105.tsv.gz.b64 | gzip -dc > smoothed800.tsv
    g++ -O3 -std=c++17 check-SmoothedUpper105.cpp -o check-smooth
    ./check-smooth < smoothed800.tsv

Local exact PASS: 503 strategies, 800 rows/cells; diagnostic mean cost upper 1.550980635159205, max endpoint ratio 1.550979224151064, max relative interpolation surcharge 2.6031090442e-05, max certified cell ratio 1.5509806436958571 (cell 486). Exact rational comparisons are against 1551/1000, not these decimal prints.

Checker [source](../sims/check-SmoothedUpper105.cpp), local blob 6b2ab7abcf07ca782e3345dc79982399d424c0f5. Base64 data blob b245b9f6ebbf0242705b3a6e34e4f041e4661127; decoded TSV local Git blob 56cf493e4f37c4eba8b7d45207d541d121adef57, SHA-256 fa17923200e8ca904b6ebcf092678f71359776474c72b936036ef801012ddb4c. Independent review pending. The exact numerical game value remains unknown.
