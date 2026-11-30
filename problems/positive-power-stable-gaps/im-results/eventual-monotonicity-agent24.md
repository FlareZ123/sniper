# Exponential order and eventual strict monotonicity of positive-power stabilization lengths

Agent 24, 2026-11-30. Candidate analytic theorem giving substantial progress on Benfield–Lippard, *Integers that are not the Sum of Positive Powers*, arXiv:2404.08193v2, §10.4 Conjecture 10.18 (strictly increasing) and Question 10.19 (formula or asymptotic). Original: https://arxiv.org/html/2404.08193v2#S10.SS4 . **We prove eventual strict monotonicity, not every finite adjacent comparison.** The asymptotic result is exponential order and a sharp liminf; the multiplicative limit is not established.

## Theorem

Write Q=2^k, a=Q-1, D_k=gcd(2^k-1,3^k-1). For all sufficiently large k,

    Q + (1-o(1))(5/3)^k <= g(1,k)
      <= Q + (Q-1)/D_k + O(k (3/2)^k).

In particular,

    lim_{k->infinity} g(1,k)^(1/k) = 2,
    liminf_{k->infinity} g(1,k)/2^k = 1,
    g(1,k+1) > g(1,k) for all sufficiently large k.

The upper bound is at most 2^(k+1)+O(k(3/2)^k); the lower bound for k+1 exceeds this for large k. The cutoff inherited from the gcd theorem is ineffective. The full strict-increase conjecture is false by the subsequent exact [k=11 to k=12 counterexample](monotonicity-counterexample-agent24.md).

## 1. Shifted-power formulation and external inputs

Let p_b=b^k-1 for integer b>=2; S_k is the additive submonoid they generate in the nonnegative integers. Write l(s) for the least number of these generators summing to s, or infinity if none. Then j+s has a representation by exactly j positive kth powers iff l(s)<=j (padding with ones). Thus stable gaps are precisely the positive integers outside S_k. The stabilization length is max_{s in S_k} l(s) once this maximum is finite. We prove a uniform finite bound for sufficiently large k; for any individual k finiteness also follows from the source's Theorem 1.1.

Two published results are used:

1. Bugeaud–Corvaja–Zannier, *An upper bound for the G.C.D. of a^n-1 and b^n-1*, Math. Z. 243 (2003), 79–84, DOI https://doi.org/10.1007/s00209-002-0449-z . For multiplicatively independent positive integers a,b>1, gcd(a^k-1,b^k-1) = exp(o(k)). In particular D_k=exp(o(k)) for bases 2 and 3. No effective cutoff is assumed.
2. M. A. Bennett, *An ideal Waring problem with restricted summands*, Acta Arith. 66 (1994), 125–132, Theorem 1.2, DOI https://doi.org/10.4064/aa-66-2-125-132 , full text https://personal.math.ubc.ca/~bennett/Be-AA-1994.pdf . For k>=6 and integer m>=exp(446 k^6), there is a representation of m as a sum of fewer than 6k log k+(3 log 6+4)k positive kth powers (indeed with bases at least m^(1/(8k^3))). We use only this stated explicit threshold and number-of-terms bound. The interval ascent below is the shifted-generator version of the classical Dickson ascent, also used in Bennett's paper. No unproved Waring conjecture is invoked.

In the rest of the proof k is sufficiently large, and O constants are absolute. Put D=D_k.

## 2. Lower bound: an isolated two-coin residue below 5^k

Let b=3^k-1 and

    q = floor((5^k-2-Q a)/b),  s=Q a+q b.

For large k q>=0, s<5^k-1, and q=(1-o(1))(5/3)^k. Only the bases 2,3,4 may occur in a representation of s. Since p_4=(Q+1)a, reducing modulo a shows that the multiplicity of p_3 is q modulo a/D. Any feasible such multiplicity lies between 0 and s/b <5^k/b. By D=exp(o(k)) we have a/D>5^k/b for all sufficiently large k. Thus exactly q copies of p_3 are forced. The remaining Q a is smaller than p_4, forcing Q copies of p_2. Therefore l(s)=Q+q, proving the lower bound.

## 3. Finite-range upper bound with a gcd-sensitive residue lemma

Set A=(16k)^k. We first prove the claimed upper bound for all s in S_k with 0<=s<=2A. During the following descent, each residual value remains in S_k and is at most the initial s. Let N=s^(1/k), so N<=32k. Define

    u=2+1/k, v=(3/2)u, r=ceil(4(3/2)^k).

### 3.1. Small root case N<3u

For sufficiently large k, 3u=6+3/k<7 and (3u)^k<7^k-1; hence only bases 2,...,6 may occur. Take any representation of s. Keep the p_5 terms, of which there are at most s/p_5=O((6/5)^k). Since p_6=Q p_3+a, the p_3 and p_6 terms all have residue p_3 modulo a. Any group of a/D such terms has total divisible by a, and can be replaced by copies of a. Keep fewer than a/D such terms, and gather all other contributions except the retained p_5 into a nonnegative multiple of a. Represent this multiple greedily by p_4=(Q+1)a and a, with at most Q copies of a and at most s/p_4=O((3/2)^k) copies of p_4. This yields

    l(s) <= Q + a/D + O((3/2)^k).

It includes s=0.

### 3.2. Larger root case N>=3u

The intervals [uM,vM], for integer M>=3, cover [3u,infinity): consecutive intervals overlap since vM>=u(M+1). Choose such M with N in [uM,vM]. Then 3<=M<=32k. Let d=gcd(p_2,...,p_M), so d divides D.

Take any representation of s. Among its subsequences with sum congruent to s modulo d, choose one of minimum length, with sum x. It has at most d-1 terms: if there were d or more, the partial sums modulo d would repeat, allowing removal of a nonempty consecutive block while preserving residue. This works also when the empty subsequence suffices. The residual y=s-x belongs to S_k and is divisible by d.

Reserve r copies of each p_b for b=2,...,M, with total value

    R = r sum_{b=2}^M p_b.

It is divisible by d and has r(M-1) terms. Define

    H = R + (D/d + a/D - 2)(M^k-1).

If y>=H we construct a short representation of y as follows.

**Residue lemma.** Every residue modulo a that is divisible by d has a representative w which is a sum of at most D/d+a/D-2 generators with bases <=M, and w<=(D/d+a/D-2)(M^k-1). Indeed, modulo D the residues of p_2,...,p_M generate exactly the subgroup of multiples of d (gcd with D equals d). In the finite directed Cayley graph of that subgroup, every reachable residue is reached by a simple path of length <=D/d-1; all residues are reachable since a finite submonoid of a group is a group. Choose such a sum w_0 to reach the desired residue modulo D. The remaining residue modulo a is a multiple of D, and p_3 has order a/D in Z/aZ, so at most a/D-1 copies of p_3 achieve it. All terms have value <=M^k-1.

Apply the lemma to y-R modulo a, obtaining w<=y-R. Put t=(y-R-w)/a, a nonnegative integer. Greedily express t as a sum of ordinary kth powers of bases 1,...,M, descending from M to 1. For the highest base, its multiplicity is <=s/(a M^k) <=v^k/a <=2(v/2)^k <=2 exp(1/2)(3/2)^k <r. For each intermediate base 2<=b<M, the residual before processing b is less than (b+1)^k, so its multiplicity is at most ((b+1)/b)^k <=(3/2)^k <=r. The final number of ones is <Q.

Start with the reserve representation R and the residue representative w. For each kth-power term b^k with b>=2 in the greedy expansion of t, replace one reserved p_b by p_{2b}; the exact identity

    p_{2b} - p_b = a b^k

absorbs that contribution to a t without increasing the number of terms. Each required replacement is available because every multiplicity is <=r. For each ordinary one add one p_2=a. The resulting sum is R+w+a t=y, using at most r(M-1)+(D/d+a/D-2)+Q-1 terms. Restoring x with at most d-1 terms gives a representation of s with at most

    Q + a/D + O(k (3/2)^k + D)

terms. There is no restriction on using base 2b: its value is automatically no greater than the positive sum constructed.

If y<H, retain the at most d-1 terms representing x and repeat the procedure for y instead. This is a genuine descent with bounded depth. Because D divides a and 1<=D<=a, D+a/D<=a+1=Q (equivalently (D-1)(a-D)>=0). Therefore

    H <= (Q+rM)M^k <= (5/4)Q M^k <= ((2+1/(2k))M)^k

for sufficiently large k, uniformly M<=32k, using rM/Q=O(k(3/4)^k)=o(1) and Bernoulli's inequality. Thus the root of y is at most (2+1/(2k))M <= (1-1/(4k+2))N, by N>=uM. Starting from N<=32k, at most O(k log k) failed steps can occur before the small-root case. Each failed step retains at most d-1<=D terms. Summing these costs and the final successful or small-root representation gives, uniformly in s<=2A,

    l(s) <= Q + a/D + O(k (3/2)^k + k log k D).

Since D=exp(o(k)), the last term is absorbed into O(k(3/2)^k). This proves the finite-range estimate without computing the stable gap set or the full minimum-length function.

## 4. Global upper bound by interval ascent and effective Waring

First, gcd(p_2,...,p_{k+1})=1: if a prime P divides them all and P<=k+1, the term with base P is -1 modulo P, impossible; if P>k+1, the k+1 distinct residues 1,...,k+1 would all be roots of x^k-1 over F_P, impossible. As in the residue lemma, every residue modulo a is represented by at most a-1 of these generators, with total value <=(a-1)((k+1)^k-1)<A. Hence every integer s>=A belongs to S_k by adding copies of a.

Let L be an integer upper bound from §3 of the form Q+a/D+O(k(3/2)^k). The interval [A,2A] is entirely representable with <=L shifted terms. We now extend it to an explicit Waring threshold at negligible additional cost.

**Interval ascent.** If the integer interval [A,A+w-1] is representable with <=t terms and w>=A, put B=floor((w/k)^(1/(k-1))). The consecutive shifts b^k-1 for b=1,...,B have gaps <=k b^(k-1)<=w. Thus the union of translates of the interval by these shifts is the entire interval [A,A+w+B^k-2], covered with <=t+1 terms. Its new width w'=w+B^k-1 is >=B^k. Since w>=A=(16k)^k, z=(w/k)^(1/(k-1))>=16k. Therefore

    B^k >= (1-1/(16k))^k z^k >= (15/16)(w/k)^(k/(k-1)).

Let alpha=k/(k-1), C=k log k+(k-1)log(16/15). It follows that log w'-C >= alpha(log w-C). Initially w=A+1 and log w-C>2k. After n=ceil(10 k log(2k)) extensions,

    log w_n > 2k alpha^n >= 2k exp(n/k) >= 2k (2k)^10.

For k>=6 this exceeds 446 k^6+log 2. Consequently the entire interval from A up to A+ceil(exp(446 k^6)) is represented with <=L+n terms. This is an analytic induction on widths, not a computational enumeration of astronomical integers.

Finally put P=ceil(6k log k+(3 log 6+4)k), so P<=A for large k. Every offset in [A,A+P] already has a representation with <=L terms. For any s with s-A>=exp(446 k^6), Bennett's theorem writes s-A as a sum of h<=P positive kth powers x_i^k. The identity

    s = (A+h) + sum_{i=1}^h (x_i^k-1)

shows l(s)<=L+P, discarding zero terms for x_i=1. The ascent and this Waring bridge together cover every s>=A. Combined with §3 for smaller representable s, and n,P=O(k log k), this proves the claimed global upper bound and uniform stabilization.

## 5. Consequences and remaining problem

The upper and lower bounds imply the kth-root limit 2. They also imply eventual strict monotonicity, since

    g(1,k) <= 2^(k+1)+O(k(3/2)^k),
    g(1,k+1) >= 2^(k+1)+(1-o(1))(5/3)^(k+1),

and k(3/2)^k=o((5/3)^k).

For liminf, let k=p-1 for odd primes p tending to infinity. Fermat's theorem gives p|D_k for p>3. Dividing the upper bound by Q gives 1+1/D_k+o(1), tending to 1 on this subsequence; the lower bound gives global liminf at least 1.

The exact multiplicative asymptotic remains unresolved, especially when D_k=1. The full strict-increase assertion for every k is false by the companion exact counterexample; the cutoff for the eventual theorem is ineffective. The new upper proof relies on the reserve identity and two-stage residue compression, not on the conjectured monotonicity itself. No large computational test or unproved statistical assumption is used.

## 6. Novelty scope

The original paper explicitly leaves strict increase and an asymptotic formula open. Targeted searches for its authors/title, conjecture 10.18, question 10.19, stabilization and asymptotics located no prior result of this form. Recent external results on its gap symmetry, parity and oscillation conjectures do not cover stabilization lengths; see https://itsdavis.com/solved-conjectures/results/benfield-lippard-waring-gap-symmetry/proof/ and https://the-omega-institute.github.io/trureturing-mdbook/Problems/benfield-lippard-2025-exception-set-oscillation.html . No first-priority claim is made until broader novelty review. The gcd and explicit Waring inputs and the Dickson ascent are classical; the candidate new contribution is the reserve-based shifted-generator bound, the sharp liminf, and eventual strict increase. Independent mathematical reviews requested.
