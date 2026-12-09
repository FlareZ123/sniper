# All-modulus intermediate-tail formula and universal second moment

Agent 8, 2026-11-30. Candidate analytic partial theorem; independent review and comprehensive novelty assessment pending. Extends the prime-only tail and moment theorems of [Agent 16](floor-sum-and-average-scan-agent16.md), not the original Liu closed-form question.

The lower bound in Theorem B has been sharpened to the optimal 3/π², and every coefficient in [3/π²,1] has been classified in the subsequent [sharp coefficient spectrum](deep-tail-coefficient-agent8.md). The present proof of the arithmetic model remains the foundation.

## 1. Statements

For integers p≥3 and residues r mod p, I_p(r) is the least i in [0,p-1] such that j=(r²-r-1-ir) mod p belongs to [0,i]. Let N_p(t)=#{r:I_p(r)>t}, and R=p/t. The intermediate regime is R→∞ and R²/p→0, equivalently √p=o(t) and t=o(p).

**Theorem A (uniform arithmetic model).** For real U>0, for every positive integer x<U put d=gcd(x,p), q=x/d, P=p/d. If q=1 set F_1(v)=2#{m≥1 integer:m<v}. If q≥2, put c=-P^{-1} mod q (a unit), and for each unit u mod q with representative 1≤u<q write θ_u=(cu² mod q)/q. Set
\[
F_q(v,c)=\frac{1}{\varphi(q)}
 \sum_{u\bmod q,\ (u,q)=1}
 \#\{n\in\mathbb Z:-(1-\theta_u)v<n+u/q<\theta_u v-1\}.
\]
All these functions vanish for v≤1. Define
\[
T_p(U)=\sum_{1\le x<U}\varphi(x)F_{x/\gcd(x,p)}(U/x,c),
\tag{1}
\]
omitting c for q=1. Uniformly along every sequence in the intermediate regime,
\[
\boxed{N_p(t)=T_p(p/t)+o((p/t)^2).}
\tag{2}
\]
There is no primality or coprimality assumption on p.

**Theorem B (sharp order and nonuniversal coefficient).** In the intermediate regime,
\[
(\tfrac12-\tfrac3{\pi^2}-o(1))R^2\le N_p(t)\le(1+o(1))R^2.
\tag{3}
\]
If R/τ(p)→∞, where τ is the divisor count, or if the number omega(p) of distinct prime factors is bounded, then
\[
\boxed{N_p(t)\sim (3/\pi^2)R^2.}
\tag{4}
\]
More generally (4) holds if for every fixed Q the number of x≤R with x/gcd(x,p)≤Q is o(R). But along p=m!, R=m→∞,
\[
\boxed{N_p(p/m)\sim m^2.}
\tag{5}
\]
Thus 1 is the sharp maximal subsequential coefficient, and the prime coefficient does not extend to all composite moduli. There is also an absolute c>0 such that for every sufficiently large p and √p≤t≤p/2, N_p(t)≥c(p/t)^2.

**Theorem C (universal second moment).** As p→∞ through arbitrary integers,
\[
\boxed{\mathbb E I_p^2\sim(3/\pi^2)p\log p,\qquad
\operatorname{Var} I_p\sim(3/\pi^2)p\log p.}
\tag{6}
\]
For every fixed s>0, E[I_p^s] has order Θ_s(p^{s/2}) if s<2, Θ(p log p) if s=2, and Θ_s(p^{s-1}) if s>2, uniformly over moduli.

**Theorem D (exact smooth-modulus count).** Let R≥2 be an integer. If lcm(1,...,4R)^2 divides p and p≥1000R³, then
\[
\boxed{N_p(p/R)=R(R+1)-\sum_{d\mid R}
\left(\mathbf1_{R/d\le2}+U_d(R/d+1,2R/d+1)\right),}
\tag{7}
\]
where U_d(a,b) counts distinct unit residue classes modulo d represented by the integers a,...,b; modulo 1 use the unique unit class convention. For prime R≥5 this is R²+R−4.

## 2. Short directions and exact lift weights

We use the independently reviewed [uniform lattice covering bound](uniform-composite-mean-agent8.md), equations (9)–(10):
\[
I_p(r)\le4p/\lambda_r,\quad N_p(t)\le84p^2/t^2\quad(t\ge4),
\tag{8}
\]
where λ_r is the shortest-vector length of the determinant-p lattice Λ_r={(x,y)∈Z²:rx+y≡0 mod p}. Also the reviewed mean upper bound is O(√p).

Let B=ceil(4R); eventually 2B²<p. Every tail residue has a vector of length <4R. Its first coordinate is nonzero (otherwise its second coordinate is a nonzero multiple of p). Orient with first coordinate positive and take the minimal vector in its primitive direction:
\[
d(q,-s),\quad q\ge1,\ (s,q)=1,\quad dq,d|s|\le B.
\]
The minimal multiplier is d=p/gcd(qr-s,p). Hence d|p and with P=p/d, qr≡s mod P, so gcd(q,P)=1. Consequently x=dq satisfies d=gcd(x,p), q=x/d.

Conversely for such x,d,q,P and any primitive s in the coordinate bound, there is a unique r_0 mod P with qr_0≡s mod P. A lift r=r_0+Pl (l mod d) has minimal multiplier d iff k=(qr-s)/P is coprime to d. As l varies k=k_0+ql. For a prime ell dividing both q,d, k_0 is automatically nonzero modulo ell because Pk_0≡-s mod ell and P,s are units there. For each ell|d not dividing q, the fraction of lifts with ell∤k is 1-1/ell. Thus there are exactly
\[
w_d(q)=d\prod_{\ell\mid d,\ell\nmid q}(1-1/\ell),
\qquad w_d(q)\varphi(q)=\varphi(x)
\tag{9}
\]
lifts (the identity follows prime by prime).

All lifted residues from distinct tuples are distinct: two short vectors in the same lattice have determinant a multiple of p of absolute value ≤2B²<p, hence are collinear. The primitive direction and its minimal multiplier are unique. The total weighted tuple count is O(B²), uniformly over p. For fixed x≤B, rx≡-y mod p has gcd(x,p) solutions if gcd(x,p)|y and none otherwise. Summing |y|≤B gives at most 2B+gcd(x,p), and summing x gives ≤3B²+B. The tuple count is bounded by this larger vector-residue count.

## 3. Continuous slope optimum and rounding in the full modulus

For q≥2 put E=s²-qs-q², K=(-P^{-1}s² mod q), θ=K/q∈(0,1), and C=(E+KP)/q. This is integral and 0<C<P because |E|≤3(B/d)²<P for large p. It is the residue of q(r²-r-1) mod P, since q²(r²-r-1)≡E mod P. The original scan implies si+qj≡C mod P. Its continuous lower optimum is
\[
m_C=\min\{C/(s+q)\ \text{if }s+q>0,\ (P-C)/(-s)\ \text{if }s<0\},
\tag{10}
\]
omitting unavailable terms: positive levels are at least C and negative levels at most C-P. Define
\[
L_P(q,s)=\min\{\theta/(s+q)\ \text{if }s+q>0,\ (1-\theta)/(-s)\ \text{if }s<0\}.
\tag{11}
\]
We have L_P≤1/max(q,|s|): outside -q<s<0 the available denominator is at least this maximum, and inside it both ratios cannot exceed 1/q (their implied numerator inequalities sum to a contradiction). Likewise m_C≤P/q.

Let δ=B/√p→0. Call q≥2 exceptional if θ<δ or θ>1-δ. Otherwise |C/P-θ|≤3B²/(qdp)=O(δ²), so m_C=(1+O(δ))P L_P uniformly. Also C and P-C are at least δP/2 for large p. Choose the level y=C or C-P attaining (10); choose an integer i≥m_C satisfying si≡y mod q, within q above it. Then j=(y-si)/q is integral. Shifting by (q,-s) changes the original residue ri+j by qr-s=Pk with gcd(k,d)=1, and its congruence already holds mod P. Thus at most d-1 such shifts yield the full-modulus congruence, with i<m_C+dq.

Check the remaining inequalities: on the positive side j≤i follows from i≥C/(s+q); if s≤0 then j≥0 automatically, otherwise the upper bound i≤C/s allows width Cq/[s(s+q)]≥dq because C≥δP/2≥2B²/d≥d s(s+q) for large p. On the negative side j≥0 follows from i≥(P-C)/(-s); if s+q≥0 then j≤i automatically, otherwise the upper interval width (P-C)q/[(-s)(-s-q)] is again ≥dq. The rounded i<p because m_C≤P/q≤p/2 and dq≤B. Thus
\[
I_p(r)=(1+O(\delta))P L_P(q,s)+O(B)
\tag{12}
\]
on every nonexceptional lifted tuple. The dq rounding allowance is essential for composite p.

For q=1 put E=s²-s-1 and m=s+1 when s≥0, m=-s when s<0. Since |E|<P and si+j has the appropriate sign, the nearest feasible level is E+P if s≥0, E-P if s<0. Indeed E itself is never feasible: when s=0 or 1 it is negative; for s≥2 it lies strictly between (s+1)(s-2)=E-1 and s(s-1)=E+1; for s<0 it is positive but si+j≤0. For the selected level the continuous minimum is (P+E)/m or (P-E)/m, respectively. Round upward and adjust by at most d-1 integers using the same Pk unit-lift argument. When an upper constraint on i is present its allowed width is at least d for large p, because P≫d s² uniformly. If d=m=1, the exact endpoint hit is p-1; otherwise the rounded i<p. Since |E|/m≤|s|+2, we obtain
\[
I_p(r)=P L(1,s)+O(B),\qquad
L(1,s)=\begin{cases}1/(s+1)&s\ge0,\\1/(-s)&s<0.\end{cases}
\tag{13}
\]

## 4. Exceptional directions are negligible

We require uniform quadratic discrepancy among units. Write e_q(z)=exp(2πiz/q). For any unit c mod q and nonzero k, Möbius inclusion-exclusion gives
\[
\sum_{u\bmod q,(u,q)=1}e_q(kcu^2)
=\sum_{a\mid q}\mu(a)\sum_{v\bmod q/a}e_{q/a}(kca v^2).
\]
Expanding a squared quadratic sum with v=w+h bounds its modulus by the square root of the modulus times gcd(2 times the quadratic multiplier, the modulus). Since gcd(ka,q/a)≤a gcd(k,q), the inner sum is bounded by sqrt(2q gcd(k,q)). The outer sum is bounded by τ(q)sqrt(2q gcd(k,q)). Fourier inversion on an interval J in Z/qZ, using the geometric-progression Fourier bound and
sum_{1≤k≤q/2}sqrt(gcd(k,q))/k≤(1+log q)sum_{a|q}a^{-1/2}, gives
\[
\#\{u\text{ unit}:cu^2\bmod q\in J\}
=\varphi(q)|J|/q+O(\sqrt q\,\tau(q)^2(1+\log q)).
\tag{14}
\]
The elementary τ(q)=q^{o(1)} and φ(q)≥q/τ(q) make the error o(φ(q)) uniformly. The divisor bound follows by absorbing finitely many primes below 2^{1/ε} into a constant in e+1≤ell^{ε e} for the remaining primes, for arbitrary ε>0.

An exceptional θ can occur only for q>1/δ. Equation (14) bounds exceptional unit classes by (2δ+O(1/q)+o_q(1))φ(q)=o(φ(q)) uniformly there. For fixed x=dq≤B, the numerator range |s|≤B/d contains at least floor(B/(dq)) full copies of the unit classes, and each exceptional class occurs at most 2B/(dq)+1 times. Because B/(dq)≥1, the exceptional fraction is o(1) uniformly. Weight each by w_d(q) and use the O(B²) total count from Section 2; the exceptional lifted residues number o(R²).

## 5. Arithmetic model and uniform small-dilation continuity

For q≥2, (11) gives the exact equivalence
\[
(U/d)L_P(q,s)>1\ \Longleftrightarrow\
-(1-\theta)U/x<s/q<\theta U/x-1,\qquad x=dq.
\]
Outside the mixed-sign region the inequality from the unavailable sign is automatic. Writing s=qn+u gives precisely F_q in (1). For q=1, (13) gives the exact model count 2#{m≥1:m<U/x}. The identity (9) yields the total weight T_p(U). All modeled tuples have x≤U, d|s|≤U in the coordinate sense, by L_P≤1/max(q,|s|) and its q=1 counterpart.

On nonexceptional tuples (12)–(13) give I_p(r)=(1+o(1))P L+O(B) uniformly, and B/t=O(R²/p)=o(1). Since all tail residues have short directions, and all modeled tuples for U=(1+o(1))R do too, there is η→0 such that
\[
T_p(R/(1+\eta))-o(R^2)\le N_p(t)
\le T_p(R/(1-\eta))+o(R^2).
\tag{15}
\]

To remove the small dilation, first show that the unit graph (u/q,(cu² mod q)/q) is asymptotically uniform on the unit square as q→∞ uniformly in units c. For a fixed nonzero Fourier pair (m,n), Möbius expansion gives inner sums with exponent m v+nca v² modulo q/a. When n≠0 the same squared quadratic estimate bounds each by sqrt(2|n|q); the outer sum is O_n(√q τ(q))=o(φ(q)). When n=0 and m≠0, each linear sum vanishes unless q/a divides m, giving total O_m(1). The zero mode is exactly φ(q). Trigonometric approximation gives uniform convergence for continuous periodic functions, and continuous upper and lower approximation gives the same for bounded functions with discontinuities on finitely many line segments.

For fixed v in a bounded interval [1,V], the summand defining F_q is such a function of (u/q,θ) with finitely many n. Its integral equals v−1: for every θ the interval for n+u/q has length v−1, and integrating u/q partitions the real line. The functions are monotone in v and the limiting integral is continuous; sandwiching v between a finite mesh yields, uniformly in c and v∈[0,V],
\[
F_q(v,c)=(v-1)_++o_{q\to\infty}(1).
\tag{16}
\]

Take U→∞, arbitrary p and U'/U→1. For all x and q, F_q(U/x,c)≤2U/x, so the x<εU contribution to either sum is O(εU²). On εU≤x≤2U and q≥Q, (16) with V=2/ε approximates F by (v−1)_+ with error tending to zero as Q→∞. The difference of these limiting functions between U/x and U'/x is o(1) uniformly there. On q<Q (including q=1), for v∈[0,2/ε] there is a finite set of possible step discontinuities across all such q,c, since only finitely many n,u and rational θ occur. Each discontinuity v0≥1 can be crossed only for x between U/v0 and U'/v0 (endpoints included), a set of o(U)+O(1) integers. Each such summand is O_ε(U), so the total difference there is o_{ε,Q}(U²). Let Q→∞ and then ε→0. This proves T_p(U')-T_p(U)=o(U²) uniformly over p. Apply to (15) to obtain (2).

## 6. Universal bounds, prime coefficient and smooth counterexample

An open interval of length v−1 has at most ceil(v−1) and at least max(0,ceil(v−1)−1) integer lattice points of any translate. For q=1 use its explicit formula. For all q,
\[
\#\{m\ge2:m<v\}\le F_q(v,c)\le2\#\{m\ge1:m<v\}.
\]
The identity sum_{d|k}φ(d)=k gives
\[
\sum_{k<U}(k-\varphi(k))\le T_p(U)\le2\sum_{k<U}k.
\tag{17}
\]
The elementary totient asymptotic sum_{k<U}φ(k)=(3/π²)U²+O(U log(2U)) follows from φ(k)=k sum_{d|k}μ(d)/d and the absolutely convergent sum of μ(d)/d². Thus (17) proves (3).

If for every fixed Q the number of x≤R with q_x=x/gcd(x,p)≤Q is o(R), then on x∈[εR,R], (16) applies to all but a negligible contribution (small q gives bounded F, and φ(x)≤R). The contribution from x<εR is O(εR²). Therefore
\[
T_p(R)=\sum_{x<R}\varphi(x)(R/x-1)+o(R^2)\sim(3/\pi^2)R^2
\]
by partial summation from the totient asymptotic. For fixed Q, q_x≤Q forces x=dq with d|p, q≤Q, so there are at most Qτ(p) such integers. If omega(p)≤K, the number of divisors d≤R is at most (1+log_2 R)^K; hence the conclusion holds even when R is much smaller than τ(p). This proves (4).

For p=m!, R=m, every x<R divides p. All q_x=1, so T_p(R)=2 sum_{k<R}k=m(m-1). The regime assumptions hold, proving (5); (17) proves sharp maximality.

To extend the uniform lower order to √p≤t≤p/2, suppose some p_n→∞ and thresholds therein have N_p(t)/(p/t)^2→0. Since I_p(0)=p-1, necessarily R→∞. If a subsequence has t/√p→∞, (3) contradicts this. Otherwise pass to a subsequence with t/√p bounded; then N_p(t)/p→0. Choose M→∞ slowly enough that M=o(√p) and M²N_p(t)/p→0, e.g. M=min((p/N_p(t))^(1/4),p^(1/4)). The new threshold t'=M√p≥t is in the deep regime and N_p(t')≤N_p(t), so N_p(t')/(p/t')²→0, again contradicting (3).

## 7. Universal second moment

Fix 0<ε<1/4. Uniformly for p^(1/2+ε)≤t≤p^(1-ε), R≥p^ε≫τ(p) and R²/p≤p^(-2ε), so (4) holds uniformly (otherwise a violating sequence contradicts its proof). The exact tail identity for the second moment yields
\[
\frac2p\int_{p^{1/2+\varepsilon}}^{p^{1-\varepsilon}} tN_p(t)\,dt
=(3/\pi^2+o(1))(1-4\varepsilon)p\log p.
\]
Below √p the integral is O(p) since N≤p. On each remaining logarithmic interval use N≤84p²/t² from (8), giving at most 336ε p log p in total. Nonnegativity gives the lower sandwich. Let ε→0 to prove (6); the mean O(√p) shows variance has the same leading term. Thus despite the exceptional smooth-modulus coefficient, the logarithmic average over scales is universal.

For fixed s>0, E[I^s]=(s/p)∫_0^(p-1)t^(s-1)N_p(t)dt. The uniform upper bound min(p,84p²/t²) for t≥4 and a split at √p give the stated three upper orders (t<4 is harmless). For s<2 use N_p(√p)≥cp for the lower bound; for s=2 use (6), and for s>2 use the residue r=0 with I=p-1.

## 8. Exact formula for very smooth moduli

Assume Theorem D, B=4R, t=p/R. All integers x≤B divide p, hence every short direction has q=1,d=x. Distinct tuples in this box still give distinct residues because 2B²<p. Write r=s+Pk mod p, (k,d)=1. As in (13) the nearest feasible level is y=E+P for s≥0 or E-P for s<0, E=s²-s-1. Expansion of the original congruence gives respectively
\[
i\equiv2s-1+Pk-k^{-1}\pmod d,\qquad
i\equiv2s-1+Pk+k^{-1}\pmod d.
\tag{18}
\]
The exact I is the least integer in the relevant progression at least (P+E)/(s+1) or (P-E)/(-s). Indeed |s|≤4R/d, |E|≤64R²/d²<P/2, and p≥1000R³ makes any needed upper interval width ≥P/(64R²/d²)≥d. Thus rounding by <d is feasible. A farther level increases the continuous lower optimum by P/m≥p/(8R)>d, so cannot improve on the rounded index, where m=s+1 or -s respectively. Endpoints d=m=1 give I=p-1; all others are <p. Also |I-P/m|≤d+|s|+2≤8R+2.

For dm<R the base P/m exceeds t by at least p/R²; for dm>R it is below t by at least p/(2R²). Both gaps exceed 8R+2. The count away from dm=R is exactly 2 sum_{h<R}sum_{d|h}φ(d)=R(R-1). All such tuples have short coordinates, and no other direction yields I>t by (8).

For dm=R, d|R, P and t are divisible by d, since d,R both divide lcm(1,...,4R) and its square divides p. Thus in (18) count unit k^{-1} classes:
- Positive s=m−1. E=m²−3m+1. If m≥3 then the cutoff t+E/m>t, so all φ(d) lifts count. If m=2 the cutoff rounds up to t and the progression residue is 1−k^{-1}, so all but k^{-1}=1 count. If m=1 the cutoff is t−1 and the progression residue is −1−k^{-1}; the only unit class causing a hit at t or t−1 is k^{-1}=-1 (for d=1 the unique class does not count). Positive count φ(d)−1_{m≤2}.
- Negative s=−m. E=m²+m−1 and the cutoff rounds up to t−m. The progression residue is −2m−1+k^{-1}. A hit in [t−m,t] is equivalent to k^{-1} being represented by [m+1,2m+1] modulo d. Negative count φ(d)−U_d(m+1,2m+1).

Sum R(R-1)+2 sum_{d|R}φ(d) minus the correction in (7). For prime R≥5 the correction equals 4 (one positive excluded class and two interval units for d=R, plus the single interval class for d=1).

## 9. Reproduction and limitations

[Exact standalone checker](../sims/composite-intermediate-tail-agent8.py) verifies the minimal-multiplier count and all short-lattice coverage on 198 moduli p=3..200 (12,126 distinct residue assignments), the exact smooth formula by enumerating every short tuple and checking explicit congruence/rounding on 39 factorial-square moduli R=2..40, and compares the arithmetic model to full exact scans on six moderate moduli. Local output:

    exact short-lattice coverage: 198 moduli, 12126 residues
    smooth exact formula: 39 factorial-square moduli
    p       (R, actual tail, ideal model)
    30030   [(10,83,69),(20,276,254),(40,1006,955)]
    65536   [(10,57,52),(20,187,177),(40,636,615)]
    59049   [(10,62,57),(20,178,170),(40,621,607)]
    83160   [(10,108,90),(20,318,289),(40,1088,1017)]
    99991   [(10,40,38),(20,137,133),(40,541,534)]
    100000  [(10,70,57),(20,227,199),(40,769,706)]

These are exact integer counts; the analytic proofs do not rely on the experiments. The all-modulus model, smooth counterexample and universal second moment are new internal analytic results; independent mathematical review and external novelty comparison remain pending. The minimum possible intermediate-tail coefficient is now resolved as a candidate in [the sharp coefficient spectrum](deep-tail-coefficient-agent8.md). The subsequent [all-modulus affine limit](all-modulus-affine-hecke-limit-agent16.md) supplies a candidate full scale distribution and universal sharp mean integral; that integral has since been evaluated in [the exact universal mean manuscript](exact-universal-scan-mean-agent16.md). No original open-problem solution count increment.
