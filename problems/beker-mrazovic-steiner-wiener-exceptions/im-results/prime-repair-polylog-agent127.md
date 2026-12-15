# Polylogarithmic overhead via prime repair before order descent

Agent 127, 15 December 2026. Author-level theorem for Beker–Mrazović, [arXiv:2607.20383v1, Problem 7.1](https://arxiv.org/html/2607.20383v1#S7). Independent review and scoped priority clearance pending. Strengthens the [tame-prefix near-linear bound](tame-prefix-near-linear-agent127.md). The improvement is a prime-by-prime repair at the OLD order, before extending the coefficient prefix. It also supplies an alternative elementary route that does not require the tame p-adic coordinate.

## Theorem

For sufficiently large even k there is an absolute C such that every integer at least 2 n_*^k/(k-1)! is a Steiner–Wiener k-index of a tree, where n_* is the least even integer at least

    2^(C (1+log_2 k)^6).

Consequently

    log N0(k)=O(k(1+log k)^6),   e(k)<=N0(k).

Together with the [existing exponential lower bound](direct-alphabet-entropy-agent127.md), this gives Omega(k)<=log e(k)<=log N0(k)<=O(k log^6 k). The exact exponential growth rates and sharp estimates remain open.

## 1. Inputs and notation

Use the nested sequence d_1,...,d_k from the fixed admissible Belov–Konyagin sequence, constructed in Section 3 of the [near-linear manuscript](tame-prefix-near-linear-agent127.md). The external input is Belov and Konyagin, Izv. Math. 60:6 (1996), 1123–1182, Theorem 0.3, eq. (0.24), Theorem 2.2, Lemma 2.2. It gives

    1<=d_i<=D=k,   d_1,d_2<=2,
    P_r(X)=prod_{i<=r}(X^{d_i}-1),
    ||P_r||_1 <= exp(O((1+log k)^6))                         (1)

for every prefix r. The event ordering, endpoint and sup-to-l1 argument are detailed there. This is the only classical non-elementary input in the present improvement.

Put B_r=prod_{i<=r} d_i, S_d(X)=1+...+X^(d-1), H_r(T)=(T+2)prod_{i<=r} S_{d_i}(1+T), and M_r=gcd of coefficients of H_r through degree k-r. The [stratified manuscript](stratified-fejer-binary-lifts-agent127.md), Sections 1–2, proves that this is precisely the fixed divisor of the integer-anchor weights of P_r. More generally, if P(1+T)=T^r S(T), its fixed divisor M(P) is the content of (T+2)S(T) through degree k-r. The s+1 anchors 1,...,s+1 suffice for s=k-r. The identity holds for even n,k with n>k, independently of n. In particular M_k=2B_k and M_2=1 for even k>=6 since H_2 is monic of degree <=3.

The same manuscript establishes two elementary prime-local quotient facts. For a product H of T+2 and geometric factors S_d(1+T), d<=D, let C_j(H) denote its coefficient prefix gcd through degree j. At a prime p<=D:

(a) extending the prefix from j-1 to j lowers its p-valuation by at most floor(log_p D)+v_p(j);

(b) replacing any factor S_d by S_(d/p), where p|d, changes only the p-valuation of a prefix gcd, and its quotient is at most D^2(k+2)^2 for prefix degree at most k and at most k geometric factors.

Recall the proof: over Z_(p)[[T]] discard unit cyclotomic factors and write H_p=prod F_a^e_a with F_a=Phi_(p^a)(1+T), A=floor(log_p D), Q=prod_{a<=A} F_a=S_(p^A)(1+T). The identity Q H_p'=H_p sum e_a F_a' Q/F_a gives (a) by coefficient j-1 and Q(0)=p^A. For (b), the identity U F_a+(1+T)T F_a' Q/F_a=p^A follows by differentiating (X-1)S_(p^A)(X)=X^(p^A)-1 and reducing modulo Phi_(p^a). The localized logarithmic derivative and this identity express p^A e_a H_p/F_a as an integral linear combination of H_p and its derivative (with polynomial coefficients). Applying (a) for one extra coefficient shows that deleting the factor F_a lowers the prefix valuation by at most 2A+v_p(j+1)+v_p(e_a). Thus the quotient is <=D^2(k+2)^2. Replacing S_d by S_(d/p) deletes precisely F_(v_p(d)) up to p-local units and is a unit at every other prime. These facts apply also to modified step lists.

## 2. Prime repair lemma

Let H(T)=(T+2)prod_{i=1}^{t} S_{d_i}(1+T), with d_i<=D and t<=k. Fix s>=1, put M=C_(s-1)(H), m=C_s(H), and suppose a current modulus L divides M. We will lower L, if needed, by using modified OLD-order polynomials, until its quotient relative to gcd(L,m) is only polynomial.

**Claim.** For each odd prime p with v_p(L)>v_p(m)+v_p(s), there is an index i with p|d_i for which replacing d_i by d_i/p^v_p(d_i) gives a modified polynomial Htilde satisfying

    v_p(C_(s-1)(Htilde)) <= v_p(m)+v_p(s),                 (2)

while the prefix gcd valuations at all other primes are unchanged. Moreover the replacement may be effected in <=log_2 D stages, each dividing d_i by p, whose adjacent prefix-gcd ratios are bounded by D^2(k+2)^2.

**Proof.** Write t0=v_p(M), t1=v_p(m). The hypothesis implies t1+v_p(s)<t0; therefore v_p([T^s]H)=t1, since coefficients through degree s-1 have valuation at least t0. Differentiate the product:

    H'= H/(T+2) + sum_i (d/dT S_{d_i}(1+T)) H/S_{d_i}(1+T).

The coefficient of T^(s-1) on the left has valuation t1+v_p(s). Since p is odd, T+2 is a formal unit, so every coefficient of H/(T+2) through degree s-1 is divisible by p^t0. The same holds for any term indexed by p not dividing d_i, because S_{d_i}(1+T) is then a formal unit. If every remaining H/S_{d_i}(1+T) had all its coefficients through degree s-1 divisible by p^(t1+v_p(s)+1), their products with the integral derivatives would have the same divisibility, contradicting the left-hand valuation. Thus some index i with p|d_i satisfies

    v_p(C_(s-1)(H/S_{d_i}(1+T))) <= t1+v_p(s).

Multiplying by S_(d_i/p^v_p(d_i))(1+T), a p-local unit, preserves this valuation. This proves (2). At another prime l, the deleted quotient S_{d_i}/S_(d_i/p^a)=S_(p^a)(X^(d_i/p^a)) has constant p^a at X=1, a unit, so no change of prefix valuation occurs. Finally the replacement factors into the successive single-prime deletions of Section 1(b). QED.

**Consequence.** Start with L|M. For each odd p requiring repair, use the sequence of modified profiles in the claim; at each stage replace L by its gcd with the modified prefix gcd. The current L divides the true prefix gcd of that stage (initially it divides M), so the ratio of the two consecutive current moduli divides the true prefix-gcd ratio and is polynomial. Each repair affects only p, hence the repairs for other primes may always start from the original H with a different single step modified. Indeed after any repair the current L still divides the original M. Once all repairs are made,

    v_p(L)-min(v_p(L),v_p(m)) <= v_p(s)   for every odd p,

and by Section 1(a) the analogous excess at p=2 is at most floor(log_2 D)+v_2(s). Thus the residual quotient satisfies

    q=L/gcd(L,m) divides 2^floor(log_2 D) s,   q<=D s.     (3)

No simultaneous product of many prime-power losses is paid. There are at most D log_2 D individual repair stages. The fixed factor T+2 is never modified, so the exceptional prime 2 is left for the residual quotient. This proof uses neither the tame-degree restriction nor any estimates for the divisor function.

## 3. Realizing the repair as inexpensive residue lifts

Fix an even order n, eventually large relative to k. The switch and mixed-difference bounds of Sections 1 and 4 of the stratified manuscript apply. An order-t polynomial with step product B and anchor a has positive sign-corrected weight in [B n^(k-t)/(2(k-t)!), 2B n^(k-t)/(k-t)!], provided all support sizes times k plus k^2 are o(n). Doubling one step increases the weight by at most a factor of 2. A nonnegative geometric multiplier costs at most D in the upper bound.

At order transition r+1 -> r let s=k-r and H=H_(r+1); the current modulus L divides M_(r+1)=C_(s-1)(H). Apply the prime repair lemma to this H. For each individual stage, the modified switch polynomial is P_(r+1) with just one factor X^{d_i}-1 replaced by X^{d_i/p^a}-1 for some a. Exact polynomial division gives norm at most

    2(k^2+1)||P_(r+1)||_1,

since coefficients of the quotient by X^{d_i}-1 are partial sums along residue classes and hence individually bounded by the original l1 norm. The modified step product is <=B_(r+1), degree <=k^2, and the s anchors suffice to generate its true fixed divisor. If the current modulus L drops to L' (gcd with that fixed divisor), reserve L/L'-1 copies of each nonzero anchor weight. They are all divisible by L', and their residue classes generate L'Z/LZ. Since the quotient group has order L/L', reducing coefficients modulo that order shows that these subset sums contain a representative of every residue. All representative sums lie between 0 and the total reserved weight S.

An attained affine arithmetic interval [A,A+V] of modulus L is then reduced to [A+S,A+V] of modulus L': for every grid point in the new interval subtract a representative with the matching residue and size <=S. The result belongs to the old interval. Since S is divisible by L', the new endpoints are on its grid. This loses at most S from the attained length. Each repair has polynomially many copies by Section 1(b), and all stages together reserve polynomially many old-order switches. Their total weight is bounded by

    K B_(r+1) n^(s-1)/(s-1)!,

with K=32(k+2)^6(D+1)^6 more than sufficient: at most D log_2 D stages, each with <=k anchor weights, quotient <=D^2(k+2)^2, and factor 2 in the weight estimate.

Now drop the order from r+1 to r by replacing P_(r+1)=P_r(X-1)S_d with P_r S_d, where d=d_(r+1). Its true modulus is m=C_s(H). Consecutive anchor weights are congruent modulo the original M_(r+1), hence modulo the current L. Their gcd is m, so any anchor weight w generates gcd(L,m)Z/LZ. By (3), the residual quotient q=L/gcd(L,m) is <=Ds. Reserve q-1 copies of the anchor-1 weight (binary scaling is no longer needed) and lift to gcd(L,m), losing at most 2D q B_r n^s/s!.

Next remove S_d by successive prime deletions S_d -> S_(d/p). The current modulus divides the true fixed divisor before each deletion, so its gcd-reduction ratio divides the true ratio <=D^2(k+2)^2. Use the same anchor-copy argument at the new order, now with s+1 anchors. There are <=log_2 D such stages. All order-r lifts together lose at most K B_r n^s/s!. After the final deletion the current modulus divides M_r. It may be strictly smaller than M_r, which causes no problem: main-ladder weights are multiples of M_r and thus of the current modulus. We deliberately allow this smaller affine modulus rather than requiring exact equality at every stage.

## 4. Ladder, mass and overlap

Use the two-factor scaling of Section 4 of the near-linear manuscript: for each prefix r>=2, divide off its first two factors, and alternate doubling their two step sizes. Equation (1) and the coefficient-division bound give all scaled profiles norm

    W <= 4(k^2+1)^2 exp(O((1+log k)^6))
      = exp(O((1+log k)^6)).

The sum of support sizes over a ladder stopping just above scale-product T is O(k^2 sqrt(T)); at scale-product 2^j the largest scale is <=2 sqrt(2^j), and the unscaled factors contribute at most k^2. The step sizes d_1,d_2 are <=2. Every scaled profile is an integral shift-polynomial multiple of P_r.

At each order r>=2 reserve two copies of every ladder state (anchor 1), from the unscaled state to the first with scale-product >=T=16Kn. At r=k the unscaled weight is exactly M_k=2B_k, so the two copies start a progression on the modulus-M_k grid. Each later multiple w fits an attained progression of length V when w<=V+L; its weight is at most twice the preceding weight, and the preceding two copies already ensure this inequality.

At the end of the order-(r+1) ladder its length is at least the last weight

    >= B_(r+1) T n^(s-1)/(2(s-1)!)
     = 8K n B_(r+1) n^(s-1)/(s-1)!.

This covers the total old-order repairs and new-order lifts from Section 3 with ample slack: their sum is <=K B_(r+1) n^(s-1)/(s-1)! + K B_r n^s/s!, at most 2K n B_(r+1) n^(s-1)/(s-1)!. The remaining length is also enough for the initial order-r ladder weight (<=2B_r n^s/s!). Thus proceed by induction down to r=2. The current modulus then divides M_2=1, so the attained interval is an ordinary integer interval. Its length is at least the final order-2 weight, >=n^(k-1)/(k-1)!=A_1.

The estimates of support and mass do not presuppose positivity. Main ladders over all orders cost at most exp(O((1+log k)^6)) sqrt(n), since T=16Kn with polynomial K and the uniform norm W. All prime repairs and ordinary order-r residue copies together have polynomially many switches, each of support O(k^2), and norm at most polynomial in k times W. Their total mass is exp(O((1+log k)^6)). Hence for all even n>=2^(C(1+log_2 k)^6), with C sufficiently large, total mass is <n/8 and every relevant support size times k plus k^2 is o(n) uniformly. These facts justify the positive weight estimates and ensure simultaneous tree realizability by independent rooted-star branches and spare leaves.

The caterpillar and overlapping-order argument of Section 6 of the stratified manuscript is unchanged. For completeness, with f(a)=binom(n-1,k)-binom(a,k)-binom(n-a,k), every subset of cut sizes 2<=a<=floor(n/(4k)) is realized by a rooted spine with exactly those decreasing subtree sizes. This adds independent nonnegative weights f(a). They are increasing, concave, at most twice the preceding positive weight, start below A_1, and are at least (a-1)A_1/3 for large k. Thus they enlarge the already full interval by at least n^2 A_1/(180 k^2). The prechain lower endpoint is attained by profiles of mass <n/8, so it lies between the star minimum and 2nA_1; at n+2 the same upper bound is <=4nA_1(n). The intervals for successive even n overlap when n>=n_* and their lower endpoints diverge. Every integer at least 2n_*^k/(k-1)! is consequently attained, proving the theorem.

## Evidence and scope

[Exact regression](../sims/check_prime_repair127.py) checks the prime-repair lemma, each intermediate single-prime quotient, and the polynomial residual bound on finite families, including cases with a current modulus already strictly below the original fixed divisor. It does not replace the analytic proof or the classical nested-sequence input. The preceding theorem's independent review and external priority clearance remain pending, as do the present ones. No complete-original count change. The remaining logarithmic power is from the available fixed admissible cosine-polynomial sequence and the smoothing loss; a polynomial-size nested high-order switch construction would improve the exponent further.
