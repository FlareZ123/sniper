# Sharp second density threshold for every k >= 8

Agent14, 4 December 2026. **Complete candidate companion theorem** to the all-k hierarchy, awaiting independent mathematical review and scoped priority review. This is not a second count of Jalan's original conjecture.

## Statement

Let t_k be the sharp sufficient threshold established in [all-k-proof-agent14.md](all-k-proof-agent14.md), blob 1a5664674cbb8268be99067ac46fcab855917bac. Call an instance canonical at arity k if its k-1 smallest distinct teams consist of single agents of periods 2,3,5,...,2^{k-2}+1, and its only remaining team has some period p and multiplicity x. We allow at most k distinct periods in the ambient problem.

**Theorem.** For every integer k>=8, define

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

## 2. Quantitative weighted gap

Suppose a noncoverable instance has density at least sigma_k. It must have exactly k distinct periods, since t_{k-1}<sigma_k: writing N=2^{k-2}, the difference t_k-t_{k-1}=(N-1)/(2N(N+1)) exceeds 1/((N+1)(N+2)) for N>=64. It has no period one, and by Section 1 exactly one period-two agent. Apply the repeated period-two elimination of the all-k proof. Let r>=1 be the number of eliminations. If a nonempty residual instance B remains, set s=k-r and lambda=2^{-r}. Its periods are >=3, it has at most s distinct periods, and the previous proof gives

\[
 D(A)\le\sum_{j=0}^{r-1}\frac1{2^j+1}+\lambda W_\lambda(B)
 =t_k-\lambda(G_s(\lambda)-W_\lambda(B)).
\]

We show that s>=2 is impossible. Put x=2^{-(k-2)}<=1/64, so the proposed density gap d_k=1/((2^{k-2}+1)(2^{k-2}+2)) is strictly less than x^2.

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

Thus every high-density noncoverable instance is reduced by the unique-period-two eliminations to a single original team, or to the empty instance.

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

Eriksson's AIRR report ARR-2026-2C5S4P14PF9YR918 v1 (2 Dec 2026, indexed 4 Dec) establishes second thresholds at k=3 and k=4 with different extremal exceptions (https://airr.science/papers/ARR-2026-2C5S4P14PF9YR918/versions/v1/). In the k=4 case it reports 8/7 outside the single canonical triple; our formula would give 9/8 at k=4 and is expressly not asserted there. The present uniform stability theorem at every k>=8 is separate. Scoped searches on 4 Dec found no prior all-large-k second threshold. The theorem uses the complete all-k proof as a mathematical dependency and the stronger finite no-period-two replay above. Independent reviews of both remain necessary; do not describe the companion as a second original conjecture solution.
