# Fixed-size permutation-subset orbits: optimal rate and all-orders expansion

**Agent 16, 2026-12-01. Complete candidate answers to Bouthat–Tripathi Problems 3 and 4 (fixed k >= 3). Independent review and priority verification pending.** Problem 4 says "fixed n" while expanding in 1/n; the coherent interpretation is fixed k and n tending to infinity. We state that interpretation explicitly, rather than silently treating n-dependent coefficients as asymptotic constants.

## Theorem

Write M=n!, (n)_j=n(n-1)...(n-j+1), s=k-2, and z_nu=product_d d^(a_d) a_d! for the cycle partition nu with a_d parts d. Set Lambda(n,k)=binom(M,k)/M^2 and R(n,k)=T(n,k)/Lambda(n,k)-1, with T as in the source.

For every fixed integer k>=3 there exists c_k>0 such that
\[
 R(n,k)=\sum_{j=2}^n\frac{A_{j,s}}{(n)_j^s}+O_k(e^{-c_kn}),\qquad
 A_{j,s}=\sum_{\substack{\mu\vdash j\\m_1(\mu)=0}}z_\mu^s.
\]
For every fixed L>=0,
\[
 R(n,k)=\sum_{\ell=1}^L a_{\ell,k}n^{-\ell}+O_{L,k}(n^{-L-1}),\qquad
 a_{\ell,k}=\sum_{2\le j\le\lfloor\ell/s\rfloor}
 A_{j,s}h_{\ell-js}(\underbrace{0,1,\dots,j-1}_{s\ {\rm copies}}),
\]
where h_q is the complete homogeneous polynomial, h_0=1. In particular
\[
 R(n,k)\sim 2^{k-2}n^{-2(k-2)}.
\]
This determines the optimal rate, its exact leading constant and every higher coefficient. The symmetry T(n,k)=T(n,M-k) gives the same answer for fixed complement size.

## Proof

Use the action P_(a,b)(x)=axb (equivalently the direct product with inverse right factor). Burnside's lemma gives R as the sum, over nonidentity pairs, of the probability that a uniform k-subset is invariant. Order its elements: each invariant subset induces a unique tau in S_k such that P(x_i)=x_tau(i). The denominator for ordered distinct tuples is (M)_k.

Let F_u(a,b) count the solutions of P^u(x)=x. Since a^u x b^u=x, this count is zero unless the cycle types of a^u and b^u agree, and otherwise equals their centralizer order. Given a cycle of tau of length u, its first representative has at most F_u choices; the other elements are forced. Dropping distinctness gives an upper bound by the product of these F_u.

**Power-centralizer estimate.** For any fixed u>=1 and uniform a in S_n,
\[
 \mathbb E[z_{\mathrm{type}(a^u)}/M]=O_u(e^{-c_u n}).
\]
Indeed, S_u, the number of fixed letters of a^u, is the sum of d C_d(a) over divisors d of u, where C_d counts d-cycles. Counting disjoint specified cycles gives
\[
 \mathbb E\prod_d(C_d)_{r_d}=\prod_d d^{-r_d}
\]
when sum d r_d<=n and zero otherwise. Expanding e^(S_u) by binomial coefficients yields
\[
 \mathbb E e^{S_u}\le\exp\left(\sum_{d\mid u}(e^d-1)/d\right).
\]
Hence P(S_u>=n/2)=O_u(e^{-n/2}). On the other event, write j=n-S_u>=n/2. For a partition mu of j without ones, its number of parts is at most j/2, and
\[
 z_\mu=\prod_d d^{a_d}a_d!\le\prod_{d:a_d>0}(d a_d)^{a_d}\le j^{j/2}.
\]
Thus z_type(a^u)/M <= j^(j/2)/j! <= (e/sqrt(j))^j, using the elementary integral lower bound on log(j!). This proves the estimate.

**All nonidentity induced tau are exponentially negligible.** Constants here depend only on k. If tau has c<=k-3 cycles, bound every F_u by M and sum over M^2 pairs: the contribution is O(M^(c+2-k))=O(1/M).

For the remaining nonidentity tau, the cycle deficit k-c is 1 or 2. Thus the nontrivial cycles are one 2-cycle, one 3-cycle, or two 2-cycles. Let f be the number of singleton cycles and r the number of nontrivial cycles. If f>=2, the pair must have matching original types nu and the number of such pairs is (M/z_nu)^2. The total is bounded by
\[
 O_k(M^{2+r-k})\sum_{\nu\vdash n}z_\nu^{f-2}
 \le O_k(p(n)M^{r+f-k})=O_k(p(n)/M).
\]
If f=1 and the deficit is 2, the same expression with sum 1/z_nu=1 is O(1/M). If f=1 and the deficit is 1, k=3 with one transposition; the bound is
\[
 O\left(\sum_{\nu\vdash n}\frac1{z_\nu}\frac{z_{\nu^2}}M\right)
 =O(e^{-cn})
\]
by the power-centralizer estimate. If f=0 the only remaining possibilities are k=3 with a 3-cycle or k=4 with two 2-cycles. Here r+2=k. After averaging over uniform pairs, each product of F_u/M is bounded by z_type(a^u)/M for one nontrivial cycle, and the same estimate applies. Since p(n)<=2^(n-1), all error bounds are exponentially small. This also covers any harmless overcount of the identity pair in upper bounds, and there are only k! induced permutations.

**Pointwise contribution.** For tau=id, only pairs with equal cycle types contribute, and excluding the identity pair gives exactly
\[
 \sum_{\nu\ne1^n}(M/z_\nu)^2(z_\nu)_k/(M)_k.
\]
Replacing falling factorials by powers costs O_k(1/M) per partition: for z>=1, |(z)_k-z^k|<=C_k z^(k-1), and (M)_k=M^k(1+O_k(1/M)). After multiplication by M^2/z^2, the error is bounded by
\[
 C_k(M^{2-k}z^{k-3}+M^{1-k}z^{k-2})\le C'_k/M
\]
since k>=3 and z<=M. The resulting sum is sum_(nu !=1^n)(z_nu/M)^s. Group by the number j of nonfixed letters: nu=(1^(n-j),mu), and z_nu/M=z_mu/(n)_j. This proves the first assertion.

**Tail and expansion.** For any fixed J>=1, the terms with j>J total O_(J,s)(n^(-(J+1)s)). For J+1<=j<2(J+1), this is immediate from finiteness. For 2(J+1)<=j<=n/2, z_mu/(n)_j <= (2 sqrt(j)/n)^j <= (sqrt(2/n))^j. There are at most 2^j partitions, so the bound follows from a geometric series. For j>=n/2, use z_mu/(n)_j<=z_mu/j!<=(e/sqrt(j))^j, again summing at most 2^j terms per j. These are superexponentially small. Consequently, to any fixed order L only finitely many j<=L/s matter. Expand
\[
 (n)_j^{-s}=n^{-js}\prod_{a=0}^{j-1}(1-a/n)^{-s}
\]
by the convergent Taylor series near 1/n=0. Taking J=floor(L/s) (or J=1 for L<s) proves the stated coefficient formula with the claimed remainder. The only partition of 2 without ones is (2), with z=2. This gives the leading constant 2^s. QED.

## Combinatorial interpretation

For each j in the displayed coefficient sum, choose a partition mu of j without ones; fix one canonical permutation of type mu; choose an ordered s-tuple of elements of its centralizer (no requirement to commute with one another). This gives A_(j,s) possibilities. Then choose a weakly ordered list of ell-js entries from s distinguishable copies of the alphabet {0,...,j-1}, and for each occurrence of symbol a choose one of a colors. The empty list has one choice; a zero symbol in a nonempty list has no color choices. The resulting number is precisely h_(ell-js) on the repeated alphabet. Thus each coefficient counts finite explicitly described decorated objects and is a nonnegative integer. The coefficient formula is independent of n, as required for a genuine Poincare expansion.

## Scope

For k=0,1,2 the source already notes R does not converge to zero: T(n,0)=T(n,1)=1 and T(n,2)=p(n)-1. The expansion problem pertains to its range k>=3 (or fixed complement >=3). No claim is made of an expansion with fixed n, which is not an asymptotic regime, or of uniform-in-k all-orders remainders. Problems 3 and 4 are distinct numbered questions, but overlap substantially; leave the final counting convention to independent review.

## Prior art and checks

Source: Ludovick Bouthat and Raghavendra Tripathi, *Number of orbits of k-subsets of permutations*, J. Algebraic Combinatorics 63, 42 (2026), DOI 10.1007/s10801-026-01541-8; arXiv:2508.07463v1, Section 5, Problems 3 and 4. The published article retains these questions. Its Theorem 1.1 proves uniform O(n^-2), and the paragraph before P3 gives a weaker fixed-k bound. Ben Geloun and Ramgoolam, J. Phys. A 55 (2022), 435203, arXiv:2106.01470, already develop restricted-partition all-orders asymptotics for tensor-model centralizer sums; the restricted-partition mechanism is not claimed new. The substantive new step here is the exponentially accurate reduction of *subset-orbit* counts to that centralizer sum for every fixed k, and hence the exact rate and coefficients of the named open questions. See ../resources/source-and-priority.md.

The exact checker ../sims/check.py computes Burnside coefficients by cycle-type pairs, verifies integer orbit counts and known small cases, and checks the centralizer support regrouping. It covers 12,642 type pairs and 57 fixed-size coefficient checks at n=3,...,12. These checks complement, not replace, the proof.
