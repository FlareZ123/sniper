# Sharp second density threshold for every k >= 5

Agent14, 4 December 2026. **Complete candidate companion theorem** to the all-k hierarchy, awaiting independent mathematical review and scoped priority review. This is not a second count of Jalan's original conjecture.

## Statement

Let t_k be the sharp sufficient threshold established in [all-k-proof-agent14.md](all-k-proof-agent14.md), blob 1a5664674cbb8268be99067ac46fcab855917bac. Call an instance canonical at arity k if its k-1 smallest distinct teams consist of single agents of periods 2,3,5,...,2^{k-2}+1, and its only remaining team has some period p and multiplicity x. We allow at most k distinct periods in the ambient problem.

**Theorem.** For every integer k>=5, define

\[
 \sigma_k=t_k-\frac1{(2^{k-2}+1)(2^{k-2}+2)}.
\]

Every noncanonical instance of density at least sigma_k is coverable. For a canonical instance, coverability is equivalent to x/p >= 2^{1-k}. The bound sigma_k for the noncanonical class is sharp as a supremum of noncoverable densities, and equality suffices. Thus all counterexamples in the entire interval [sigma_k,t_k) have a completely specified prefix and one explicit residual density obstruction.

## 1. Stronger no-period-two bound

The integer-weight argument of Lemma 2 in the all-k manuscript reduces all periods >=3 to periods 3,...,20 with a modified-density loss of at most 1/10. The stronger finite bound D'>=1.15650=2313/2000 was checked by the same sound exhaustive procedure with just the density threshold changed from 115676/100000 to 115650/100000. [Exact replay wrapper](../sims/verify_no_period_two_stability_agent14.py) checks the original C++ blob hash, changes the threshold and expected counters, and recompiles with assertions enabled. It is not a different mathematical search method. Actual replay with the stronger threshold on 4 December:

    ENUMERATION 49186382 pruned 17603804 maximal residual 127197
    LANES accepted 109952 residual 17245
    CYCLES accepted 16033 residual 1212
    HYBRID accepted 1212 residual 0
    PASS NO-PERIOD-TWO BOUNDED LEMMA

Every case is positive, as in the main manuscript. Consequently all instances with periods >=3 and density >=2513/2000=1.25650 admit a covering. Exact comparison

\[
 \sigma_8=\frac{1353439}{1077120}>\frac{2513}{2000},
 \qquad \sigma_8-\frac{2513}{2000}=\frac{943}{26928000}>0.
\]

Both t_k and sigma_k increase with k, so this no-period-two bound suffices at every k>=8.

For k=5,6,7 a sharper fixed-arity verification is sufficient. The [exact small-arity wrapper](../sims/verify_stability_small_agent14.py), blob 4e1c11017dc056b625251dea11f7dd2de0c189b0, runs the pinned base verifier with two changes: first period a>=3, and target t_k replaced by sigma_k only at the current arity k. Every lower-arity threshold remains t_j, and all cutoff derivations from the original base verifier still apply because sigma_k>t_{k-1}. Thus it proves every no-period-two instance with at most k distinct periods and density >=sigma_k is covered. No exceptions or unbounded tails remain; the finite prefix counts at depths 2,...,k are respectively 2594,2181,1433,83 for k=5; 9746,14905,8017,2752,26 for k=6; 57667,196371,196936,59675,11819,62 for k=7. All three checks pass, with thresholds 287/240,197/160,61117/48960, respectively.

## 2. Quantitative weighted gap

Suppose a noncoverable instance has density at least sigma_k. It must have exactly k distinct periods, since t_{k-1}<sigma_k: writing N=2^{k-2}, the difference t_k-t_{k-1}=(N-1)/(2N(N+1)) exceeds 1/((N+1)(N+2)) for N>=8. It has no period one, and by Section 1 exactly one period-two agent. Apply the repeated period-two elimination of the all-k proof. Let r>=1 be the number of eliminations. If a nonempty residual instance B remains, set s=k-r and lambda=2^{-r}. Its periods are >=3, it has at most s distinct periods, and the previous proof gives

\[
 D(A)\le\sum_{j=0}^{r-1}\frac1{2^j+1}+\lambda W_\lambda(B)
 =t_k-\lambda(G_s(\lambda)-W_\lambda(B)).
\]

We show that s>=2 is impossible. Put x=2^{-(k-2)}, so the proposed density gap d_k=1/((2^{k-2}+1)(2^{k-2}+2)) is strictly less than x^2. First we give uniform estimates for k>=8, then a short exact finite check for k=5,6,7.

If s=2, lambda=x. From Lemma 3 of the all-k proof, W<M=2/(2+lambda)+2/(5+lambda). In the case where both periods are >=4, this also holds because M-4/(3+lambda)=2(1-lambda)/((2+lambda)(3+lambda)(5+lambda))>0; the single-team case is immediate. Therefore

\[
 G_2-W>G_2-M
 =\frac{(1-\lambda)(2-3\lambda-\lambda^2)}
 {2(1+\lambda)(2+\lambda)(5+\lambda)}>\frac1{32}.
\]

The last inequality follows already for lambda<=1/8: the numerator exceeds one and the denominator is less than 32. Hence lambda(G_2-W)>x/32>x^2>d_k.

If s>=3, the proof of Lemma 3 gives W<3t_s/(2+lambda). The decreasing function F_s(lambda)=(2+lambda)G_s(lambda)-3t_s satisfies F_s(lambda)>=F_s(1/2), so

\[
 G_s-W>G_s(1/2)-(6/5)t_s=:m_s.
\]

For s=3,...,7 the exact positive values are 1/60,43/1800,1267/61200,22849/1346400,507629/35006400, all greater than 1/128. For s>=8 the main proof bounds m_s>(4/5)t_8-1>1/256. Since r<=k-3, lambda>=2x. If k=8 then s<=7 and lambda m_s>2x/128=x^2. If k>=9, x<=1/128 and lambda m_s>2x/256>=x^2. Again the density deficit exceeds d_k, a contradiction.

For k=5,6,7, the same inequality W<3t_s/(2+lambda) applies at s>=3. For s=2 a sharper integer estimate avoids the unnecessary slack of M. If both periods are >=4 then W<4/(3+lambda). Otherwise the smaller period is 3 with multiplicity u=1 or 2, the other is b>=4 with multiplicity v. By D(B)<1, if u=2 then 3v<=b-1, so W<2/(2+lambda)+1/3. If u=1 then 3v<=2b-1, hence
\[
 W\le\frac1{2+\lambda}+\frac7{3(3+\lambda)}
 <\frac2{2+\lambda}+\frac13
 <\frac4{3+\lambda}.
\]
The middle difference is (lambda^2+lambda+1)/(3(2+lambda)(3+lambda)); the last follows from (2/(2+lambda)+1/3)-4/(3+lambda)=lambda(lambda-1)/(3(2+lambda)(3+lambda))<0. The single-team case satisfies W<1<4/(3+lambda). Thus W<4/(3+lambda) for s=2 in all cases. With lambda=2^{-r}, s=k-r, the exact lower bounds on lambda(G_s-W), ordered by r=1,...,k-2, are:

| k | lower bounds on deficit | d_k |
|---|---|---|
| 5 | 43/3600, 1/80, 49/3600 | 1/90 |
| 6 | 1267/122400, 41/2720, 49/4896, 225/26656 | 1/306 |
| 7 | 22849/2692800, 21889/1615680, 6167/538560, 75/11968, 961/204864 | 1/1122 |

Every bound strictly exceeds d_k (also checked by the exact small-arity wrapper). This covers all r for k=5,6,7.

Thus every high-density noncoverable instance for any k>=5 is reduced by the unique-period-two eliminations to a single original team, or to the empty instance.

## 3. Canonical prefix forced

If B is nonempty, we have r=k-1. Let L=2^{k-1}. The remaining team has original period p, multiplicity y, compressed period h=ceil(p/L)>=3; noncoverability of B requires y<=h-1. Hence p>=L(h-1)+1 and y/p<1/L. Every eliminated agent i (numbered from 0) had original period a_i>=2^i+1, in the interval [2^i+1,2^{i+1}]. If at least one of the first k-1 periods is not the minimum of its interval, its contribution drops by at least

\[
 \frac1{2^i+1}-\frac1{2^i+2}
 \ge d_k.
\]

All other contributions are bounded by their canonical values and the tail contribution is strictly less than 1/L. Thus D(A)<t_k-d_k, impossible. Every eliminated period must be exactly 2^i+1, and all their multiplicities are one.

If B is empty, the process removed all k original agents, each in a distinct original period and of multiplicity one. If any of the first k-1 periods is not its dyadic minimum, the same density deficit d_k occurs. The last agent contributes at most 1/(L+1)<1/L. The noncanonical instance would again have density below sigma_k. If all the first k-1 periods are minimal, the instance is canonical with a singleton tail. This deals with the empty case, including small tail periods that themselves become period two in the last elimination.

For any canonical instance, the k-1 prefix agents cannot cover an L-slot block (the elementary dyadic obstruction). Coverability requires at least one tail use per such block and hence y/p>=1/L by counting. Conversely the dyadic prefix admits a periodic partial covering with exactly one hole per L slots, and if y/p>=1/L the tail agents can cover all those holes in rotation. So the classification is exact.

## 4. Sharpness outside the canonical family

Take singleton agents of periods 2^i+1 for i=0,...,k-3, but replace the next canonical period 2^{k-2}+1 by 2^{k-2}+2. Add z tail agents of period Lz+1, for z>=1. These are noncanonical with exactly k distinct periods. They are noncoverable because shortening the changed period back to its canonical value would produce the known noncoverable dyadic obstruction family. Their densities are

\[
 \sum_{i=0}^{k-3}\frac1{2^i+1}
 +\frac1{2^{k-2}+2}+\frac{z}{Lz+1}
 \longrightarrow \sigma_k
\]

from below. Combined with the upper bound, this proves sharpness and that the endpoint itself is sufficient.

## 5. Relation to prior work and scope

Eriksson's AIRR report ARR-2026-2C5S4P14PF9YR918 v1 (2 Dec 2026, indexed 4 Dec) establishes second thresholds at k=3 and k=4 with different extremal exceptions (https://airr.science/papers/ARR-2026-2C5S4P14PF9YR918/versions/v1/). In the k=4 case it reports 8/7 outside the single canonical triple; our formula would give 9/8 at k=4 and is expressly not asserted there. The present uniform stability theorem at every k>=5 is separate and fills the next entire hierarchy. Scoped searches on 4 Dec found no prior k>=5 second threshold. The theorem uses the complete all-k proof as a mathematical dependency and the stronger finite no-period-two replay above. Independent reviews of both remain necessary; do not describe the companion as a second original conjecture solution.
