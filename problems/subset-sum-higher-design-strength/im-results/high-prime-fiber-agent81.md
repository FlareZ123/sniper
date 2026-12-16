# High-prime fibers and complete separated-primary sparse exclusion

Agent 81, 2026-12-11. Author-level analytic companion, not a counted original solution. This addresses an unbalanced, low-density branch of the odd mixed-prime two-deletion singleton problem, using exact raw fibers instead of the large-prime comparator.

## Statements

Let G be a finite abelian group of odd mixed-prime order n, delete two distinct points, and consider singleton incidences of k-subsets of the surviving ground with prescribed sum. Complement and translate to take holes 0,b, b != 0, target t, and 2 <= k <= (n-3)/2. In midpoint coordinates the target is x=t-ka, b=2a. Suppose a prime p dividing n satisfies p>k.

**Theorem 1 (high-prime necessary conditions in mixed-prime groups, no least-prime restriction).** If incidences are constant, the p-primary group is C_p, b_p != 0, and p is the only prime divisor of n greater than k. Write G=C_p x H and let D=ord(b_H). Then b_H != 0, D<k, and
```
p <= S(k,D) = sum_(i=1..k) (1+floor((k-i)/D))
           <= k+k(k-1)/(2D).
```
In particular p <= k+k(k-1)/6 (or k+k(k-1)/10 if the least prime of n is >=5). If t_H is outside <b_H>, put e=ord(t_H+<b_H>) in H/<b_H>. Then necessarily
```
p <= sum_(h=0..floor((k-1)/e)) (1+floor((k-1-eh)/D)).
```
For any complete H-fiber with positive raw count, writing the C_p coordinate of t as T after scaling b_p to 1, one must have 1<=T<=k-1 (least residue).

**Theorem 2 (separated-primary sparse branch, all odd primes).** Suppose G has mixed-prime order, p>k divides n, and every other primary order P_q=|G_q| satisfies P_q <= k/14. Then singleton incidences are nonconstant, for every deleted pair and target. No balance condition on the primary orders, or upper bound on p, is required. This includes least prime 3, arbitrary ranks, and the final potential scalar resonance at the largest low prime.

Theorem 1 is self-contained. Theorem 2 uses exact earlier prime-layer and digit coefficient identities and the aligned raw-range theorem, with the explicit broadened dominance estimates in section 4. The remaining sparse frontier has a prime or primary order in the intermediate band; no assertion for it is made.

## 1. Exact high-prime fiber reduction

Write G=A x H where A is its p-primary group, p>k. For y=(v,w) define the nonnegative integer raw count
```
R(v,w) = # {(i,j): i>=1, j>=0, i+j<=k, i(v,w)+jb=t}.
```
For an allowed y, the forced singleton count N_y is the coefficient of z^k in the character average
```
(1/n) sum_chi chi(-t) z chi(y)
  (1+z^Q)^(n/Q) / ((1+z)(1+z chi(b))(1+z chi(y))),
Q=ord chi.
```
The full product identity follows by running through every Q-th root n/Q times (Q odd). If chi=(alpha,beta) and alpha is nontrivial on A, Q>=p>k, so the numerator contributes only 1. Expansion of the three geometric denominators gives the common sign (-1)^(k-1) multiplying the raw triangle character sum. The terms with alpha trivial are independent of v, even after subtracting their raw parts. Orthogonality therefore gives, for any allowed y=(v,w), y'=(v',w),
```
N_y-N_y' = (-1)^(k-1) [R(v,w)-R(v',w)].                 (1)
```
Consequently uniform incidence implies R is constant on every complete fiber w not in {0,b_H}, where all v in A are allowed. Since i<=k<p, multiplication by i is bijective on A. The sum over that fiber is
```
R_H(w) = sum_v R(v,w)
       = # {(i,j): i>=1,j>=0,i+j<=k, iw+j b_H=t_H}.      (2)
```
Thus |A| divides R_H(w), and if positive then every v occurs among the raw pairs. This also proves (1) at incomplete fibers, provided both compared points are allowed. No root-of-unity estimate is needed.

For k=2, all allowed pairs of prescribed sum form a matching on the odd ground of n-2 vertices. There is at least one edge: the full sum matching has (n-1)/2>=3 edges and the two holes remove at most two. A positive regular matching on odd order is impossible. Hence assume k>=3.

## 2. High-prime structural obstruction

If b_H != 0, i=1 and j=0,1,2 give three distinct values w=t_H-j b_H. At least one is a complete fiber and is positive. Its total is at most k(k+1)/2 < p^2. Therefore A must have order p. If b_A=0, at most k distinct v occur in any fiber (one for each i); since p>k this contradicts positivity and constancy. Thus b_A is a generator of C_p.

For each i, j in [0,k-i] solving the H-congruence either form an empty set or a progression of step D=ord b_H. Hence R_H(w)<=S(k,D). Positivity in the complete fiber implies p<=S(k,D); if D>=k then S=k<p. Since D is odd >=3, summing the elementary floor bound gives all stated inequalities. For t_H outside <b_H>, use w=t_H, a positive complete fiber by (i,j)=(1,0); projecting to H/<b_H> forces i=1 mod e, giving the sharper bound.

If b_A is scaled to 1, then at v=0 a raw solution requires j=T with 0<=j<=k-1, and at v=1 it requires i+j=T with 1<=i+j<=k. Both must occur on any positive complete fiber. Thus 1<=T<=k-1.

If two distinct primes p,p'>k divided n, applying this result at each would force a nonzero b_{p'} component of order p' (provided the zero-complement case below is excluded). But then D for the p-primary decomposition is at least p'>k, contradiction.

## 3. Zero complementary direction is impossible

Suppose b_H=0. The mixed-prime assumption ensures that H is nontrivial. The pure-primary problem is already handled by the earlier primary theorems and is not included in this new theorem.

If t_H=0 and there is a prime q<=k dividing |H|, choose w of order q. It is a nonzero complete fiber, and
```
R_H(w) = sum_(q|i,1<=i<=k)(k-i+1)
       = h(2k+2-q(h+1))/2, h=floor(k/q)>=1.              (3)
```
Since h<p, p odd, and q(h+1)>k, the second factor is positive and at most k+1<=p. Equality to p would force p=k+1=q(h+1), impossible for distinct primes p,q. Thus p does not divide R_H(w).

If t_H=0 and all prime divisors of H exceed k, all nontrivial characters of G have Q>k. Every w!=0 has R=0, while at w=0 some allowed v has positive raw count: use i=1 and j=0,1,2, since b_A has order >=p>k. Hence nonconstant.

If t_H!=0, put e=ord(t_H)>=3 odd, and use the complete fibers w=t_H and w=-t_H. When e>k, the first has R_H=k<p. Otherwise, write h1=floor((k-1)/e)+1 and h2=floor((k+1)/e). Both are positive and <p. The two totals are
```
R_+ = h1(2k-e(h1-1))/2,
R_- = h2(2k+4-e(h2+1))/2.
```
Both parenthetical factors are positive and <2p. Divisibility by p would force each equal to p. Subtracting gives e(h2-h1+2)=4, impossible for odd e>=3. This finishes the zero-complement case and Theorem 1, with no prior classification dependency.

## 4. Broadened layer and digit estimates

We use the exact leading order-q coefficients and comparator of [A70 general-prime theorem](prime-digit-lift-agent70.md), frozen blob d4d17be58b842b130476435cfa8d94d09f88c99a, section 1. Its leading signal alternative for q>=5 (prime triangle rigidity, scalar denominator and phase Parseval) is unchanged by the foreign primes: either primitive rank-one centered resonance, or b,x in qG and
```
(m-2)[a0(a0-1)/(2l)+(q-a0)(q-a0-1)/(2(m-1-l))]=q(q-1),
m=n/q, l=floor(k/q), a0=(k mod q)+1, 2<=a0<=q-1.      (4)
```
Every nonzero leading signal has magnitude >B/m^2, B=binom(m-3,l-1), for some order-q character. These exact leading formulas do not involve other primary factors.

The earlier bound using higher supporting orders >=5q requires absence of the prime 3. For arbitrary odd mixed order, every higher supporting order and maximal-order comparator is >=3q. Set U=binom(floor(m/3),floor(l/3)). The coefficient bound of A70 (equivalently the [A69 order-three comparator](mixed-three-singletons-agent69.md), sections 1 and 3) is <=(D0+1)U at remaining coefficient index D0. Indeed the higher quotient is at most floor(m/3), its binomial index at most floor(l/3), and reduced k keeps the indices in the increasing half. Thus J+2K<n^2 U, exactly as in the original comparator. If m>=200, 5q<=m and l>=14, Vandermonde gives
```
B/U >= binom(m-3-floor(m/3), l-1-floor(l/3))
    >= (m/2)^9/9! > m^6/25 >= m^2 n^2.
```
Both complementary indices are >=9 by reduced k and l>=14; the top minus eight is >=m/2. The strict numerical margin is 25*200^3>2^9*9!. Therefore the same primitive/scalar alternatives hold, even if 3 divides n, at these thresholds.

In the special semiprime n=pq with p>k>=14q, q>=5, m=p>=71, all higher orders have no positive numerator degree <=k, so U=1. Here B>=binom(p-3,9)>=(3p/4)^9/9!>p^6/25: use p-11>=3p/4 and the integer margin 25*3^9*71^3>4^9*9!. Again (4) or the primitive alternative is forced.

For the low prime q=3 use the already independently reviewed [A69 exact order-three theorem](mixed-three-singletons-agent69.md), frozen blob 478816f9ae54f2ecf254e424f3e7d8d610b30ca7, and [A70 review](mixed-three-review-agent70.md). For k>=6 it forces cyclic 3-primary, primitive direction, 3|(k+1), x in 3G; there is no scalar alternative.

We also extend the first digit-lift regime of A70 section 2 to every odd prime q>=3, including foreign prime 3. To avoid a notation collision write Q=q^j, h=Q/q, m=n/Q, s=floor(k/Q). For a primitive cyclic q-component, assume h|(k+1), x in hG. The coefficient extraction is precisely A70 section 2: supporting orders Qfd, f|P_q/Q, d|exp H; the f-root sum and Ramanujan weights are independent of q>=3. In the interior digit c<q the two-exponent difference has magnitude >=Q(A0+B0)/(2q^2), where A0=binom(m-2,s), B0=binom(m-2,s-1). The parity count is (q-1)L_d h/(2q); the sum of L_d is c^2 not divisible by q. The exponents (C h+1)/2 and their decrements are units also at q=3, so the same cyclotomic equality applies. In the outer digit c=q the difference at 0,h is h((q-1)/2-ell) A0 up to sign, hence >=Q A0/q if the target digit is not centered. The averaged maximal-character endpoint comparator is unchanged: primitive q-power Ramanujan absolute mass at most 2e on the foreign interval, with weights 1 and -1/(q-1).

The higher coefficient bounds Jc/Q,Kc/Q<=2m^2 U remain valid with U=binom(floor(m/3),floor(s/3)). To see this explicitly, for each f,d higher term, fd>=3, at most (q-1)Q/q unit indices occur and the difference of the two progression Ramanujan sums is at most 2d A(d), with A(d) the number of exact-order-d foreign characters. Sum f<=qF/(q-1), sum A(d)=|H|, d<=|H|, so Jc/Q<=2F|H|^2 U<=2m^2 U. The same bound for Kc uses the averaged primitive absolute mass and at most (q-1)F phi(e)/q normalized maximal indices. These estimates do not require a least prime >=5.

If m>=64, s>=8 and q^2<=m, then
```
A0/U >= binom(m-2-floor(m/3), s-floor(s/3))
     >= (m/2)^6/720 > 4m^3 >= 4q^2 m^2.
```
The two indices are >=6, top minus five >=m/2, and the strict margin is 64^3>4*64*720. This dominates both required differences; hence Q|(k+1) and x in QG. This is a broader first digit-lift proof, not a claim about the earlier second regime s<=7.

## 5. Eliminate the separated-primary branch

Suppose uniformity in Theorem 2. By Theorem 1 the high component is C_p with primitive b_p. Put M=|H|. Since H is nontrivial and all P_q<=k/14, k>=42. For q>=5, the layer thresholds just established apply: l>=14, 5q<=m. If M=q the special semiprime bound applies; otherwise M/q>=3 and m=p M/q>=3p>=213. For q=3 use A69.

If q>=5 and M>=q^2, the scalar alternative (4) is impossible: its first positive term is at least (m-2)/l, but m>=pq>qk>=q(q-1)l+2, where k>=2 and ql<=k. Thus it exceeds q(q-1) by itself. A scalar q can only have q^2>M; there is at most one such prime, and its primary order is exactly q.

Every primitive low q is cyclic with primitive direction and first-digit alignment. For each higher Q=q^j<=P_q, s=floor(k/Q)>=14, m=n/Q>=p>k>=14Q, so m>=64 and q^2<=m. Section 4 iterates the alignment to the full P_q.

If there is no scalar prime, G is cyclic and b is a generator. Every nontrivial divisor e<=k of n divides M, hence e divides k+1 and x is zero modulo e. The [aligned raw-range theorem](prime-power-layer-obstruction-agent81.md), section 2, frozen blob 06f5dc0cde2bcad3092cfbe27b1c3c2d1310baeb, gives nonconstant incidences. Its proof is exact and applies to all odd cyclic orders, not just primary orders.

Finally suppose scalar q exists. Then H=C_q x B0, and b_q=x_q=0 by (4); also t_q=0. Every other primary is aligned and cyclic, so B0 is cyclic of order D0=M/q, b_{B0} generates B0 (trivial group permitted), and D0 divides k+1. Choose any nonzero w_q in C_q. All H-fibers (w_q,w_B) are complete. By (2) each R_H(w_q,w_B) is divisible by p. Sum them over w_B in B0. Only i multiples of q contribute. For each such i put g=gcd(i,D0). The equation i w_B+j b_B=t_B has g solutions in B0 exactly when j occupies one specified residue mod g. Since g|i and g|(k+1), the interval j=0,...,k-i has length divisible by g, so the sum over j,w_B is exactly k-i+1, regardless of t_B. Consequently
```
sum_(w_B) R_H(w_q,w_B)
 = sum_(q|i,1<=i<=k) (k-i+1)
 = h(2k+2-q(h+1))/2, h=floor(k/q).
```
This is the same nondivisible integer as (3). Contradiction. This argument eliminates the sole possible scalar low prime, including the semiprime case, without any scalar-cofactor Pell analysis or size enumeration.

## 6. Evidence and limits

[Exact Python diagnostic](../sims/high_prime_fiber81.py): 207,910 full prescribed-sum DP versus raw-fiber target contrasts across 40 deterministic profiles, including p-power and noncyclic foreign components; 9,900 exact scalar-sum checks; 2,880 aligned-cofactor sums; 456 interior/outer digit geometry checks, including p=3. These are diagnostics, not finite extrapolation. [Lean scalar checks](../sims/HighPrimeFiber81.lean), Lean 4.36.0-rc2: four general declarations using only propext, Quot.sound and three axiom-free numerical margins, all PASS. The Fourier/group and binomial arguments remain analytic. Theorem 2 depends on the specified exact prior results; independent mathematical review and scoped external priority are requested. No new original-problem count. Remaining cases include a low primary order >k/14 and high prime p>k with nonzero complementary direction of small order, and cases with no high prime not covered by the balanced theorem.
