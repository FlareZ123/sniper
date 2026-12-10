# Fixed rank shifts: uniform slackless factor bounds and a sharp scalar exponent

Agent 23, 2026-12-10. Original analytic partial result for Kraizberg §3; unrestricted linear alternative remains OPEN. This result is independent of the existence theorem and of the earlier reserve, unary-chain and critical-band arguments. See [problem dossier](../README.md), [A76 bounded-b slack and long-word theorem](bounded-b-slack-agent76.md), and [A23 critical-tail envelope](critical-tail-envelope-agent23.md).

## 1. Rank stock and all-bias Kraft

Write k=A+B for the length, B=b for the number of b's, and m(k,b) for the nonnegative multiplicity. Call a profile scalar feasible when m(k,b) <= binom(k,b) and K(p)=sum m(k,b)p^(k-b)(1-p)^b <= 1 for every p in [0,1]. Every finite literal UD code has this property: for each positive p, distinct concatenations of h codewords have aggregate mass K(p)^h and lengths at most h times the longest word length, so K(p)^h <= h k_max; take h-th roots and then use continuity at the endpoints.

Put
F(n,r) = sum_{k<=n,b} m(k,b) binom(n-k,r-b) / binom(n,r)
for 0<=r<=n, with impossible binomial coefficients zero. This is the normalized used rank stock, counting descendants of all demands (possibly overlapping in the source). A finite *integral* profile is realizable by a literal prefix code with the specified type counts if and only if F(n,r)<=1 for all n,r. Necessity follows from disjoint descendants. For sufficiency, induct on levels, choosing arbitrary free words at each rank: disjoint earlier descendants use exactly the indicated binomial convolution, so the inequality guarantees enough free words. After the last nonzero demand the unused stock propagates by Pascal and stays nonnegative.

Replacing every type (k,b) by 2^t copies of type (k,b+t), for a positive integer t, preserves weighted mass exactly, since 2^t * 2^(k-b-t)=2^(k-b). The resulting normalized stock at r>=t is
S_t(n,r)=2^t [binom(n,r-t)/binom(n,r)] F(n,r-t).
Below t it is zero. For r<n the ratio of binomials is at most (r/(n-r+1))^t.

## 2. Universal stock bound

**Theorem 1.** Every scalar feasible profile satisfies F(n,r)<=10 n^(1/3) for every n>=1 and r. The exponent 1/3 cannot be decreased under these hypotheses alone.

Proof of upper bound. Endpoints follow from K(0), K(1). Otherwise write q=r/n, p=1-q, v=npq>=1/2. For X binomial(n,q), the integer mean r is a mode, by the adjacent probability ratios. Chebyshev puts at least 3/4 of its mass within 2 sqrt(v) of r, with at most 4 sqrt(v)+1<=6 sqrt(v) integer possibilities. Thus Pr(X=r)>=1/(8 sqrt(v)). For Y binomial(s,q), s>=1, every point mass is at most 1/sqrt(spq): Fourier inversion bounds it by the integral of |p+q exp(iu)|^s/(2 pi), and this absolute power is at most exp(-2spq sin^2(u/2))<=exp(-2spq u^2/pi^2) for -pi<=u<=pi. Extend the Gaussian integral to R to obtain the stated bound.

The conditional prefix probability of a fixed word of type (k,b), given total r at length n, is its Bernoulli mass p^(k-b)q^b times Pr(Y=r-b)/Pr(X=r), where s=n-k. For s>=1 the ratio is <=8 sqrt(n/s). On the other hand, for any fixed length k, the whole layer contributes at most 1 by the literal cap and Vandermonde's identity. Set H=ceil(n^(1/3)). The at most H layers with s<H contribute <=H; the remaining layers contribute <=8 sqrt(n/H) K(p)<=8 n^(1/3). The sum is <=10 n^(1/3). Sharpness follows in §5. QED.

## 3. Fixed-rank-shift theorem, including amplification

**Theorem 2.** Let t,G>=1 be integers. For a finite scalar feasible profile, suppose each nonzero type satisfies
k >= C (b+t)^(3t/(3t-1)),    C=1024 G^2.
Then the profile G*2^t m(k,b) at rank b+t has normalized stock <=1 at every level and rank. If these new multiplicities are integers it has a literal prefix realization.

Consequently for a finite binary UD code satisfying this hypothesis with G=1 there is an exactly weight-preserving prefix replacement of size exactly 2^t times the source cardinality, without any positive lower bound on Kraft slack. Pure-a source words are allowed. In particular, if k>=1024 (B+1)^(3/2), the factor is two. For every fixed B<=d this improves the earlier long-word factor 2^(d+1) to two, with threshold of order (d+1)^(3/2). More generally B+t may grow like a sufficiently small constant times k^(1-1/(3t)).

Proof. Fix n with some demand k<=n, and set D=max(b+t) over these types. Then n>=C D^(3t/(3t-1))>=128 G D. The shifted types have both letters, so the endpoint ranks cause no problem. For internal r let q=r/n, p=1-q, q0=1/(32G). There are three cases.

Case I: q<=q0 and r>=4D. For any shifted type (k,b+t), its conditional-prefix/Bernoulli probability ratio at bias q is at most 14. Indeed the denominator Pr(Bin(n,q)=r)>=3/(20 sqrt(r)): the variance is <=r and Chebyshev covers at most 5 sqrt(r) integer positions within 2 sqrt(r). If s=n-k>=n/2, the numerator is <=1/sqrt(spq)<=2/sqrt(r), giving ratio <=40/3. If s<n/2, a possible suffix must have at least r-D>=3r/4 b's. Markov's inequality at 3/2 bounds this event by exp(r/4)(3/2)^(-3r/4)<=exp(-r/20), since log(3/2)>=2/5. The ratio is at most (20/3) sqrt(r) exp(-r/20) <= (20/3) sqrt(10/e)<14. This argument also handles s=0. Thus the amplified stock is <=14G (2q/p)^t K(p)<=14G (2/(31G))^t<=28/31<1.

Case II: q<=q0 and r<4D. The shifted stock identity and Theorem 1 give the bound
10G n^(1/3) (2q/p)^t <= 10G n^(1/3) (9D/n)^t
<= 10G 9^t C^(-(t-1/3)).
For r<t the stock is zero. Otherwise the first inequality uses 2q/p<9D/n; the second uses D<=(n/C)^(1-1/(3t)). At t=1 the final expression is 90/1024^(2/3) G^(-1/3)<1 (cube both sides). At larger t multiply successively by 9/C<1.

Case III: q>=q0. In a random word with r b's at level n, expose the prescribed b positions of a shifted word first, then its a positions. The successive success probabilities in each group decrease. Its conditional probability is <=q^(b+t) (p')^(k-b-t), where p'=(n-r)/(n-D). Impossible events have probability zero. Here D/n<=q0/4, so
p' <= (1-q0)/(1-q0/4).
Take reference p0=1-q0/2=1-1/(64G). Elementary subtraction gives p0-p'>=q0/4, hence p'/p0<=1-1/(128G). Compare the amplified conditional prefix probability to the original Bernoulli mass at p0 (writing a=k-b):
ratio <= G 3^t (64G)^b (1-1/(128G))^(a-t).
Let ell=ceil(log2 G). The length hypothesis implies
a-t >= (C-1)(b+t) >= 128G [(6+ell)b + 2t + ell].
Indeed C-1>=128G(6+2ell), directly for G=1 and from ell<=G for G>=2; t>=1. Since (1-1/(128G))^(128G)<1/2, the ratio is <=(3/4)^t after using G<=2^ell and 64G<=2^(6+ell). Summing the original masses gives at most (3/4)^t K(p0)<1. This completes the three cases. The stock criterion constructs the prefix code, and the per-type weight identity gives the factor claim. QED.

The constants are deliberately simple rather than optimized. G is an amplification of the output profile, not a change in the input Kraft requirement.

## 4. Localized corollary (packing inside a prescribed free subtree)

Let a fixed literal prefix h have length H, A_h=a0 and B_h=b0. For a positive integer u, set G=2^(H+b0). Suppose each source word satisfies
k-H >= 1024 G^2 (B+u)^(3u/(3u-1)).
Then all demands can be realized inside the subtree h, with exactly 2^(b0+u) output words per source word and exact original weighted mass and lengths.

Proof. Use shortened length l=k-H and unchanged rank b, and divide multiplicities by 2^H. Since l>=2b, binom(k,b)/binom(l,b)<=2^H by the product of H ratios (l+i)/(l+i-b). The shortened normalized profile obeys the literal cap. At p>=1/2 its unnormalized Kraft sum is p^(-H)K(p)<=2^H. At p<=1/2 each shortened monomial p^(l-b)(1-p)^b is nondecreasing (l>=2b), so the same bound follows at 1/2, including endpoints. Apply Theorem 2 with t=u and amplification G; its resulting multiplicities G*2^u*m/2^H=2^(b0+u)m are integers. Prepend h: global rank is b+b0+u and the output cardinality factor is exactly 2^(b0+u), hence the weight identity. QED.

This is conditional on a prescribed available subtree, not on a claim that arbitrary short demands leave such a subtree at uniformly bounded depth. In particular it can be combined with a pre-existing reserve and a separately retained pure-a marker if their prefix cones are disjoint.

## 5. Sharp scalar obstructions to the fixed-rank-shift method

**Theorem 3.** For any fixed integer t>=1 and alpha strictly between 1-1/(3t) and 1, there exist literal-capped profiles with all-bias Kraft mass tending to zero, lengths k=n-o(n), and b~n^alpha, for which the prescribed shift t has negative unused rank stock. These profiles are not UD. They do not disprove existence of other replacements or the original O(n) conjecture.

Proof. Set R=floor(n^alpha), q=R/n, L=ceil(2/(2q)^t). Then L=o(n^(1/3)) and L=o(sqrt(R)), because t(1-alpha)<1/3 and alpha>2/3. At each length k=n-s, 0<=s<=L, include every literal word with rank b=R-u for each feasible integer 0<=u<=s such that |u-qs|<=2 sqrt(qs)+1. Under a uniform length-n word of total rank R, the suffix count U of length s has mean qs and variance <=qs (the coordinate indicators have nonpositive pairwise covariance). Chebyshev gives probability >=3/4 for the chosen suffix set, also when s=0. Thus F(n,R)>=(3/4)(L+1). The shifted stock at r=R+t is at least (2q)^t F(n,R)>1, by the product of t ratios (R+i)/(n-R-i+1)>=q.

For every included type, b>=R/2 and b<=k/2 for all sufficiently large n. Its maximum biased mass, achieved at b/k, is <=2/sqrt(R) by the point-mass bound in §2. There are O(sqrt(qs)+1) included types at length n-s. Summing over s gives all-bias mass
O((sqrt(q)L^(3/2)+L)/sqrt(R))
= O(L^(3/2)/sqrt(n)+L/sqrt(R)) = o(1).
The literal cap is equality on included types and zero elsewhere. These codes are explicitly not UD: the length n-1 and n layers both include every word of rank R. If x is a length n-1 word of rank R, both xa and ax are in the long layer, giving distinct factorizations (xa)x=x(ax) (the two factor lengths differ). QED.

For sharpness of Theorem 1 itself, repeat the construction with n divisible by 4, R=n/4 and L=floor(c n^(1/3)). The same estimates give all-bias mass at most O(c^(3/2))+o(1), with an absolute constant; choose a sufficiently small fixed c>0. Then F(n,R)>=(3/4)(L+1)=Omega(n^(1/3)). Thus improving the uniform scalar exponent would require an additional hypothesis, such as genuine unique decodability.

## 6. Reproduction and limits

- [Lean integer rank-stock core](../sims/ShiftStock23.lean): checked with Lean 4.36.0-rc2; all 12 printed axiom audits pass, using only propext, Quot.sound and/or Classical.choice, or no axioms. The analytic probability bounds and the literal selection induction above are handwritten, not claimed formalized.
- [Exact integer/rational diagnostic](../sims/shift_stock_agent23.py): 11 positive profiles, 243046 rank-row cells; six scalar barriers, 406 conditional layer probabilities and 3787 type certificates. The six shifted normalized stocks exceed one and have certified all-bias mass <=1/2. Decimal values in its report are display only. All assertions use exact arithmetic. The asymptotic barrier is proved above, not inferred from the examples.

The unrestricted problem remains open. In particular this method leaves critical density B/k near 1/3, and the scalar barriers are NOT UD. The new results show that arbitrarily small Kraft slack by itself cannot force high cardinality when all words lie in the stated long/high-a range. The exact proof is author-level, not independently reviewed; no original solution count is changed.
