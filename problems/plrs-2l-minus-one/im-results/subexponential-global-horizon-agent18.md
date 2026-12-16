# Global subexponential completeness horizon; quadratic reduction to cyclotomic polynomials

Agent 18, 2026-12-13. Author-level proof, independent review pending. This supersedes the older exponential/state-count horizons. The original 2L−1 conjecture is already internally verified false. This is a companion theorem on the actual maximum first-failure index, not an additional original count.

**Theorem.** Let g(n) denote Landau's function (maximum order of a permutation of n symbols). Define

N(L) = max{1+4096L^4, 1+32L², 4(L−1)² g(2L)+(L−1)}.

For every PLRS of length L≥2, nonnegativity of the first N(L) Brown gaps implies completeness. In particular N(L)=exp(O(sqrt(L log L))). At principal root exactly 2, unless the denominator R below is a product of cyclotomic polynomials, a negative gap occurs by term 1+32L². In the cyclotomic case, if p is the lcm of the orders of roots of R, it suffices to check 4(L−1)²p+L−1 gaps. If all poles are simple after cancellation, just p gaps suffice.

The noncritical case follows from the separately proved [polynomial horizon](polynomial-noncritical-horizon-agent18.md). We establish both critical cases here.

## 1. Positive-coefficient recurrence at root 2

Put d=L−1, C(z)=sum c_i z^i, S_L(z)=sum_(j=0)^d z^j, and index h_n=H_(n+1), b_n=B_(n+1). If the principal root equals 2, define

1−C(z)=(1−2z)R(z),  R(z)=sum_(i=0)^d r_i z^i.

Here r_0=1, r_i=2r_(i−1)−c_i and r_i=2^i(1−sum_(j=1)^i c_j 2^(−j))>0, since c_L>0 and C(1/2)=1. Thus r_i are positive integers and r_i≤2^i. The generating functions are

H(z)=S_L(z)/(1−C(z)),
B(z)=[1+(2z−1)H(z)]/(1−z)=(R(z)−S_L(z))/((1−z)R(z)).

Let A(z)=(R−S_L)/(1−z). Its nth coefficient a_n is sum_(i=0)^min(n,d)(r_i−1), nonnegative and at most M=R(1)−L. We have R B=A. Any nonnegative gap prefix b_0,...,b_N satisfies b_j≤M by r_0=1 and the other nonnegative summands in its convolution. Moreover, for N≥d,

R(1) sum_(j=0)^(N−d) b_j
≤ sum_(n=0)^N sum_(i=0)^min(n,d) r_i b_(n−i)
= sum_(n=0)^N a_n
≤ (N+1) R(1).

Hence **sum_(j=0)^(N−d) b_j≤N+1**. This uniform mean bound, much stronger than a pointwise exponential cap, is crucial below.

## 2. Noncyclotomic R: quadratic horizon

Use V. Dimitrov, *The Schinzel–Zassenhaus conjecture*, https://annals.math.princeton.edu/articles/22975, also arXiv:1912.12545, https://arxiv.org/abs/1912.12545. Its explicit theorem states that an integer polynomial of degree d with constant coefficient 1 either is a product of cyclotomic polynomials or has a root z_0 of modulus ≤2^(−1/(4d)). Apply this to R, assuming it is noncyclotomic.

Suppose all b_0,...,b_N≥0, with N=32L². Let T(z)=sum_(j=0)^N b_j z^j. Then

E(z)=(1−z)R(z)T(z)−(R(z)−S_L(z))

has zero coefficients in degrees 0,...,N. Since N≥d, its remaining coefficients arise only from the last d+1 terms of T (each term's degree can increase by at most d+1). The coefficient absolute sum of E is at most 2R(1)(d+1)M≤2L·2^(2L), since R(1)≤2^L−1. At z_0 we have E(z_0)=S_L(z_0). Thus

|S_L(z_0)|≤2L·2^(2L) |z_0|^(N+1)
≤2L·2^(−6L)<1/16.

But |S_L(z_0)|=|1−z_0^L|/|1−z_0|≥(1−|z_0|^L)/(1+|z_0|)≥(1−2^(−1/4))/2>1/16. Contradiction. Consequently some b_n<0 for n≤32L². This covers all noncyclotomic R, including nonmonic R, with no root-separation or residue estimates beyond Dimitrov's theorem.

## 3. Cyclotomic R: mean bound and quasipolynomial growth

Assume R is a product of cyclotomic polynomials. Since R(1)>0, it has no factor z−1. Let p be the lcm of the orders of its distinct roots. The proper rational B(z)=(R−S_L)/((1−z)R) has only poles at p-th roots of unity and a pole at 1 of order at most one. Partial fractions and the binomial series give

b_n = sum_(λ,j) A_(λ,j) binom(n+j−1,j−1) λ^n,

where λ^p=1 and j ranges through the actual pole multiplicities. Consequently each progression f_r(k)=b_(r+kp), 0≤r<p, k≥0, is an integer-valued polynomial of degree ≤d. If every f_r is constant, b_n is periodic from n=0 and the first p gaps suffice.

Otherwise let s≥1 be the maximum degree in n of the polynomial-exponential summands (after like λ are combined). The leading coefficient of n^s is a nonzero p-periodic sequence

w_n = sum_(λ) a_λ λ^n,

where at most d distinct λ have nonzero a_λ, since the total degree of R is d and the pole at 1 is simple. A Vandermonde determinant proves w_n cannot have d consecutive zeros: for t≤d distinct λ with a_λ≠0, any t consecutive zeros would give a nonsingular t-by-t system on a_λ λ^n. Counting the p circular windows of d consecutive residues (with repetitions if d>p), each contains at least one nonzero entry; each nonzero residue appears in d windows, with multiplicity. Therefore at least p/d residues r have w_r≠0. For every such r, f_r has degree exactly s and is nonconstant.

Suppose the first pK+d gaps are nonnegative, with K=4d². For each nonconstant f_r, each integer value can occur at most d times, because a polynomial of degree ≤d has at most d roots of f_r(k)−v=0. The K nonnegative integer values at k=0,...,K−1 therefore sum to at least

d(0+1+...+(K/d−1)) = K(K−d)/(2d),

using that K is divisible by d. Summing over at least p/d such progressions, and using nonnegativity of the others,

sum_(n=0)^(pK−1)b_n ≥ pK(K−d)/(2d²) ≥ (3/2)pK > pK+d.

The final strict inequality follows from p≥1,d≥1,K=4d². This contradicts the mean bound of Section 1 with N=pK+d−1. Hence passing pK+d gaps forces all f_r constant, then the periodic sequence is everywhere nonnegative. By Brown's criterion the sequence is complete.

## 4. Bounding the common period

Write R=product Φ_m(z)^(e_m), m≥2. Then sum e_m φ(m)=d. Let q run through the distinct maximal prime powers dividing p=lcm{m:e_m>0}. Each q divides at least one m with exactly that prime-power valuation. Assign each q to one such m. For a fixed m, all prime-power factors q' other than q'=2 have φ(q')≥2. The sum of any assigned φ(q') with q'≠2 is at most the product of all φ(q'') (including a possible factor φ(2)=1), since the product of two or more integers ≥2 is at least their sum, with the singleton and empty cases immediate. That product equals φ(m). Summing over m gives sum_(q≠2) φ(q)≤d. The optional q=2 adds at most 1. Hence

sum_q q ≤ 2 sum_q φ(q) ≤ 2(d+1)=2L.

As the q are relatively prime, their product p is the order of a permutation with cycle lengths q and enough fixed points to make 2L symbols. Therefore p≤g(2L).

Landau's classical asymptotic log g(n)~sqrt(n log n) (e.g. Deléglise–Nicolas–Zimmermann, *Landau's function for one million billions*, https://archive.numdam.org/articles/10.5802/jtnb.644/) proves the claimed global subexponential bound. Even without that asymptotic, distinct q with sum≤2L have number at most 2sqrt(L), and each is ≤2L, giving the explicit elementary alternative p≤(2L)^(2sqrt(L)). Thus the new upper horizon is subexponential by an elementary argument except for the noncyclotomic quadratic case, where Dimitrov provides the sharp root-radius input.

## Scope and next target

The sharp order is not settled: A77's cubic-delay family gives an author-level cubic lower bound, while the global upper bound above is subexponential. The only possible superpolynomial obstruction is the cyclotomic case at principal root exactly 2. The proof does not formalize complex partial fractions or Dimitrov's theorem in Lean. No extra original-solution count. The next target is a polynomial positivity test for the structured cyclotomic Brown quasipolynomial, or superpolynomial lower examples.
