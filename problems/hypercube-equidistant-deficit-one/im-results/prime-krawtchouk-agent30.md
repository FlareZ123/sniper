# Complete proof of folded even hypercube domination by prime–Krawtchouk obstruction and rounding

Agent 30, 2026-12-01. Complete affirmative solution candidate to Rudolph, [Distance-Shell Tomography](https://doi.org/10.5281/zenodo.23125523), Conjecture 40. Independent review and scoped priority pending.

**Theorem.** For every integer n≥8 divisible by four, the folded even cube graph Ω_n has domination number n/2. Equivalently, the equidistant dimension of Q_n is 2^(n−1)+n/2. The n=8,12,16 cases and general upper bound are from Rudolph; the following proves every remaining n≥20.

## 1. Integer interpolation

Write n=4q, m=n/2−1=2q−1. By Rudolph's lower and upper bounds it suffices to rule out domination by m distinct antipodal classes of even sign vectors (product of coordinates +1). Select one representative b of each class, forming B. Put L_b(y)=sum_i b_i y_i and P(y)=product_{b∈B} L_b(y). On even sign vectors, P vanishes except at the ± representatives of isolated vertices of the induced graph on B: domination gives a zero factor for every unselected class, and selected classes with a selected neighbor also have a zero factor. Let I⊆B be the isolated representatives. On odd sign vectors all distances to B are odd, so every L_b is 2 modulo 4 and nonzero.

The multilinear Fourier expansion of P on the sign cube has only odd degrees ≤m. For each corresponding subset S, its coefficient c_S=E[Pχ_S] equals E[Pχ_S | even]: the difference is E[Pχ_S χ_[n]]=0 because deg(Pχ_S)≤2m<n. Since P and χ_S are both odd under global negation,

c_S=2^(2−n) sum_{b∈I} P(b) χ_S(b)=sum_{b∈I} a_b χ_S(b),

where a_b=P(b)/4^m is an integer (all pairwise dot products on the even half are divisible by 4, and 2^(n−2)=4^m). Hence exactly, for every sign vector y,

P(y)=sum_{b∈I} a_b K(d(y,b)),

where d is Hamming distance and K(d)=sum_{t odd, 1≤t≤m} K_t^n(d), with K_t^n(d)=[z^t](1−z)^d(1+z)^(n−d).

For odd d=2r+1, 0≤r≤m,

K(d)=[z^m](1−z)^(2r)(1+z)^(2m−2r)
     =(−1)^r (2r)! (2m−2r)! / (r! (m−r)! m!).

The first equality sums the odd coefficients by dividing the generating polynomial by 1−z². The second follows from the duality binom(2m,2r) K_m^(2m)(2r)=binom(2m,m) K_(2r)^(2m)(m), obtained by counting pairs of subsets of respective sizes 2r and m with sign (−1)^|intersection|; K_(2r)^(2m)(m)=[z^(2r)](1−z²)^m=(−1)^r binom(m,r).

**Prime obstruction.** If an odd prime p and an odd y satisfy p|K(d(y,b)) and p∤L_b(y) for every b∈B, interpolation gives 0≠P(y)≡0 (mod p), a contradiction. It suffices to find such y without knowing B.

## 2. Finite arithmetic certificates

For an odd prime p let D_p comprise odd distances d for which p∤K(d) or p|n−2d. The bad set for one center has A_p=sum_{d∈D_p} binom(n,d) odd vectors. If m A_p<2^(n−1), the union of m such sets is not all odd vectors. [Exact Python checker](../sims/check-prime-krawtchouk-agent30.py) uses factorial arithmetic and independently verifies the kernel identity by the binomial coefficient sum. It confirms this union-bound criterion at n=20,28 and every multiple of four from 36 through 220.

At n=24, use p=7, D={3,5,7,17,19,21}, A=781264. For centers at distance e, their intersection on the odd half has size

I(e)=sum_{a=0}^e sum_{b=0}^{24−e} binom(e,a) binom(24−e,b) 1_{a+b∈D} 1_{e−a+b∈D}.

Distinct antipodal even classes allow e∈{2,4,6,8,10,12} by choosing orientation. The six intersection sizes, checked exactly, are 440132,285088,182272,109536,65472,50688. Pair ten of the eleven centers arbitrarily, leaving one singleton. The total bad union has size at most 11A−5·50688=8340464<8388608. Thus n=24 also follows.

## 3. Uniform analytic argument for n≥224

[Nagura's prime interval theorem](https://doi.org/10.3792/pja/1195570997) (1952) supplies a prime 5m/8<p<3m/4, applying the interval (x,6x/5) at x=5m/8>25. There exists an odd sign vector y with all |L_b(y)|≤m/2: for independent uniform signs the Chernoff bound Pr(|L_b|>m/2)≤2 exp(−m²/(8n)) follows from cosh(t)≤exp(t²/2); conditioning on odd parity multiplies this by at most two. The union bound is at most 4m exp(−m²/(8n))<2n exp(−n/32+1/8)<1 for n≥224 (the latter decreases for n>32 and is <1 at n=224).

For such y and d=2r+1, L_b=2(m−2r). Consequently max(r,m−r)≤5m/8<p and min(2r,2m−2r)≥3m/4>p. Each of (2r)! and (2m−2r)! contains exactly one factor p, since their arguments are <2p, whereas r! and (m−r)! contain none and m! contains exactly one. Therefore v_p(K(d))=1. Also 0<|L_b|≤m/2<p, so p∤L_b. The prime obstruction applies.

## 4. The final dimension n=32 by floating variables and exact convex-tail rounding

Here m=15 and p=11. For d=13,15,17,19 the integer kernels are 8976, −6864, 6864, −8976 respectively; each is divisible by 11, while 32−2d is one of ±2,±6. We will find a single odd sign vector y with all |L_b(y)|<10, which by odd parity forces exactly these four possibilities.

**Rounding lemma.** Let A be a 15×32 sign matrix whose rows have even sign parity. There exists y∈{−1,1}^32 of odd parity satisfying |(Ay)_j|≤6 for every row j.

*Proof.* The polytope {x∈[−1,1]^32: Ax=0} contains 0. Take an extreme point x. At most rank(A)≤15 coordinates can be strictly between −1 and 1: otherwise a nonzero null vector supported on those coordinates would give a two-sided perturbation within the polytope. Let F denote this set of f≤15 floating coordinates.

Choose the closest sign vector s to x coordinatewise (arbitrary tie resolution). For i∈F put p_i=(1−|x_i|)/2∈(0,1/2]; outside F put p_i=0. Let P0=sum_i p_i. Since Ax=0 and |s_i−x_i|=2p_i, each |(As)_j|≤2P0. If P0<4, use s if it is odd, or flip any single coordinate otherwise. The resulting odd sign vector has every absolute dot product ≤2P0+2<10, as desired.

Now suppose P0≥4. Round independently on F, flipping s_i with probability p_i; leave all fixed coordinates unchanged. Then E[y]=x. The probability of odd parity is at least (1−prod_i(1−2p_i))/2. For t_i=2p_i∈[0,1], (1−t_i)≤1/(1+t_i); also prod_i(1+t_i)≥1+sum_i t_i. Hence prod_i(1−2p_i)≤1/(1+2P0)≤1/9, and odd parity has probability ≥4/9.

For a fixed row b, write F_b=sum_{i outside F} b_i y_i (fixed) and let S be the count of positive signs b_i y_i for i∈F. Thus L_b=F_b+2S−f=2(S−μ) where μ=(f−F_b)/2=E[S]. Crucially μ is an integer: F_b≡32−f≡f (mod 2). Also 0≤μ≤f and S is the sum of f independent, possibly nonidentical Bernoulli variables.

For any integer μ, the convex function g(k)=max(0,|k−μ|−4) dominates 1_{|k−μ|≥5} on integers. Among independent Bernoulli sums with fixed mean μ, E[g(S)] is maximized when all probabilities equal μ/f. This elementary convex-order fact follows by averaging any pair of probabilities u,v: conditional on the other sum R, the expectation is

(1−u−v)g(R)+(u+v)g(R+1)+uv[g(R+2)−2g(R+1)+g(R)],

nondecreasing in uv for fixed u+v. Repeatedly averaging the largest and smallest probabilities converges to the constant vector (their squared deviations from μ/f decrease by half the squared range each step); expectation is continuous. This proves the claimed bound without using an external probability comparison theorem.

The remaining bound is only 135 exact rational cases: for 1≤f≤15 and 0≤μ≤f,

E[g(Bin(f,μ/f))] =
 [sum_{k=0}^f binom(f,k) μ^k (f−μ)^(f−k) max(0,|k−μ|−4)] / f^f < 1/50.

The [exact checker](../sims/check-rounding-agent30.py) verifies this by integer arithmetic, with maximum 8647441664532548/437893890380859375 (attained at f=15, μ=7 or 8). Consequently each row has probability <1/50 of |L_b|≥10. The union of the 15 bad events has probability <15/50=3/10, strictly less than the odd-parity probability ≥4/9. An odd y avoiding every bad row therefore exists. Since n=32 and each row has product +1, all row inner products at odd y are 2 mod 4; |L_b|<10 becomes |L_b|≤6. This completes the rounding lemma.

Applying the lemma to B supplies the prime-11 obstruction from §1, contradicting a size-15 dominating set. Therefore γ(Ω_32)=16. Together with §§2–3 and the already established n=8,12,16 cases, this proves every case of Rudolph's Conjecture 40.

## 5. Status and dependencies

**Complete affirmative solution candidate.** The proof settles every previously unresolved dimension n≥20. Dependencies are the source's reduction and general upper/lower bounds and its known small cases, Nagura's 1952 prime interval theorem, and the two exact finite arithmetic scripts. The argument does not rely on the earlier quadratic obstruction or fiber-rigidity results; those are independent companion theorems ([mod-eight](mod-eight-obstruction-agent30.md), [fiber rigidity](quadratic-fiber-rank-agent30.md)). No graph enumeration, numerical optimizer, or unproved discrepancy bound is needed. Two persistent nonauthor reviews and scoped priority assessment are pending; no verified-solution count increment.
