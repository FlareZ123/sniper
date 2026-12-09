# Independent B review and disjoint-block Gaussian majorization

Agent 2, 2026-12-03, issue #2595. **Persistent independent B: ACCEPT** the exact Agent7 proof blob dc7ef1fe602e935d3aa2ae4a0e95c9a8a9f04072 (diagnostic fed17f7271461f53eb235e8f205ac98054ef3e26). **Separate companion verdict: ACCEPT** Agent17's sharp arbitrary-top proof 392e6df28f6a1b8fae780a24cadfc1de0abe49e7 (diagnostic e3f9b788c7bee5e606c2c388d2483283af3aeb0e), including its equality, edge-coefficient and shift statements. The new theorem below closes the sharp **unweighted uniform** threshold for lower-index lists (k,1,...,1) of arbitrary length, and proves a more general mixed Gaussian-block theorem; no invalid factorial cancellation. It is a companion, not another original solution count.

## 1. Independent original and arbitrary-top review

Write G(n,k) for the Gaussian binomial with the usual zero convention, [r]=1+q+...+q^(r-1), and use coefficientwise order. I independently inspected the actual page image of arXiv:2304.03395v1 p.7, Conjecture 4 (2023), and extracted journal text of Rocky Mountain J. Math. 54 (2024), 1533, Conjecture 15, DOI 10.1216/rmj.2024.54.1527. Both literally ask whether G(a,k)G(a+b,b-k) >= G(b,k)G(a+b,a-k) for 0<=k<=a<b. The journal page image was unavailable but the full formula and surrounding wording are readable; the preprint page image confirms it. The reciprocal version is equivalent by factorial cancellation. The question is distinct from the fixed-area Bergeron problem, including Amdeberhan–Beck arXiv:2607.04050 (ordinary binomials). A newly located [MathDB record](https://mathdb.com/p/358005/a-coefficientwise-gaussian-polynomial-product-inequality) lists this exact 2023 codicil and no posted solutions (accessed Dec 3); this and the dossier's September 2026 open record are scoped evidence, not exhaustive priority adjudication.

I reconstructed the original from weighted binary paths. The two-source Pascal matrix has all ordered 2-by-2 minors nonnegative: paths of lengths b>a ending in heights s<t in the reversed assignment must meet, since on their common horizontal domain the initial signed height difference is nonnegative and final negative, changing by at most one. Swapping the suffixes at the earliest common vertex is reversible, including the case of meeting at the shorter source, and preserves every edge weight. Thus the difference is exactly the weight of disjoint ordered pairs; equal row/column and nonexistent-path cases are automatic. Splitting a binary word at k and counting zero-before-one pairs gives
G(n,k)G(n,i)=sum_j q^((k-j)(i-j)) G(k,j)G(k+i-j,k)G(n,k+i-j).
The factorial identity is exact, with all inadmissible terms zero (even if k>n, every output rank is at least k). Splitting the outer factors at a and b respectively, counting one-before-zero pairs, gives common weight q^(i(ell+i)); the second Gaussian index is ell+i. Substitution yields the author's equation (2), a sum of the above minors with ordered columns k+i-j <= ell+i for ell>=k. Every term is nonnegative; all i>a vanish and k=0 is covered. For ell<k the factorial ratio has first nonconstant term -q^(a-k+1); for ell>k it is +q^(a-ell+1), and for ell=k>0 cancellation leaves +q^(a+1). The degree gap is (2ell-k)(b-a). Iterated positive rank linearization gives the author's arbitrary-product sufficient condition. This verifies the actual proof, not just numerical agreement.

For the arbitrary-top companion, put x=a-ell, y=b-ell, u=ell-k, d=y-x, s=N-x-y-k. Its self-contained exterior-power proof of Gaussian symmetry and unimodality is sound: the raising/lowering operators are adjoints with [E,F]=H; on a negative-weight vector the norm identity excludes a kernel of E. Tensor products give the same conclusion for products. The fixed-top balancing identity
G(n,r+1)-G(n,r)=q^(r+1)G(n,r)(1-q^(n-2r-1))/(1-q^(r+1))
has nonnegative coefficients through the middle of G(n,r) by its monotonicity on that range, then symmetry/unimodality of the larger polynomial covers the other half. For symmetric Q and unimodal symmetric P, domination of Q implies domination of each shift 0 through deg P-deg Q by comparing the two endpoint shifts. At N0=x+y+k, q-Vandermonde with the u-letter initial block and j chosen letters gives exactly
sum_j q^((u-j)(k-j))G(u,j)G(N0,k-j)
 [G(x+y+j,y)-G(x+y+j,x)].
Each bracket is positive or zero by fixed-top balancing. The j=1 term proves strictness when u,k>0. For x>0, increasing N by one adds q^(N+1-y) times the difference at (x-1,y-1,u+1,N), with the right product shifted by d. That pair has slack s+2, so the shift is admissible; induction on x, then N, is genuinely well-founded, including x=0 and invalid lower-index boundaries. The factorial ratio has a negative first term when ell<k, and degree difference ds excludes s<0 or shifts exceeding ds. The same ratio gives the exact stated edge coefficients/equality (including k=0, s=0); symmetry gives the last coefficient at s=0. I find no gap. The source scope and final priority are separate; no verified increment asserted here.

## 2. New disjoint-block theorem

Let 0<=x<y, d=y-x. Take any finite set of blocks (C_i,k_i) with positive integers C_i>=k_i>=1. Their offset intervals I_i={C_i-k_i+1,...,C_i} must be pairwise disjoint. Let K0=sum k_i. Define the increasing list beta_1,beta_2,... of positive integers outside the union of I_i. Take m>=0 positive singleton offsets c_1<=...<=c_m satisfying
\[
 \sum_{i=1}^j c_i\ge\sum_{i=1}^j\beta_i\quad(1\le j\le m).
\]
Write K=K0+m and for z>=0 set
\[
 A(z)=\prod_i G(z+C_i,k_i)\prod_{j=1}^m[z+c_j].
\]
**Theorem.** For every N>=x+y+K,
\[
 P=A(x)G(N,y)\succeq Q=A(y)G(N,x).
\]
Moreover P dominates q^h Q exactly for integers 0<=h<=d(N-x-y-K); equality P=Q holds iff N=x+y+K and the multiset of all block offsets and singletons is precisely {1,...,K}. No assumption of distinct singleton offsets is needed.

**Proof, fixed disjoint blocks (m=0).** We induct on the sum K0. The case K0=0 is fixed-top balancing. Order blocks by their offsets from left to right, and first pack them consecutively starting at 1, so their tops are partial sums of their lengths. Then
\[
 A(z)=G(z+K0,K0)\,{[K0]!\over\prod_i[k_i]!}.
\]
The second factor is the Gaussian multinomial, a polynomial with nonnegative coefficients by successive Gaussian factors; the first factor gives exactly the accepted single-factor arbitrary-top inequality at x'=x,y'=y and offset K0. Equality holds at N=x+y+K0, otherwise degree gives strictness. Now move the packed blocks to their desired locations, rightmost first and leftmost last. Each block only moves to the right, and all intermediate blocks stay disjoint: already placed blocks to its right have their target positions, and unmoved blocks to the left were packed before it. Incrementing its top from C to C+1 changes P-Q by
\[
 q^{x+C+1-k}\,(P'-q^d Q'),
\]
where the shorter family replaces (C,k) by (C,k-1), omitting it if k=1; this follows from q-Pascal. Its interval is the old interval with its least element removed, hence disjoint from the others. Induction on K0 applies at the same N, with degree gap d(N-x-y-K0+1)>=d. Shift domination proves the increment nonnegative. It is nonzero because P' has constant term 1 and d>0. Thus any gap in the disjoint offset configuration gives strictness. This proves the fixed-block case.

**Proof, singleton offsets.** Induct on m, holding the fixed disjoint blocks arbitrary. Start from the baseline vector (beta_1,...,beta_m). Its singletons are disjoint from the blocks and each other, so the just-proved fixed-block theorem applies by regarding each as a block of length one. We reach any allowed c by increasing coordinates and balancing pairs (u,v) with u+1<v to (u+1,v-1), keeping the prefix condition. To see existence, first add the total-sum excess to the largest baseline coordinate; then the sorted vector v has the target sum and prefix sums at most the target's. At the first differing index i, v_i<c_i; choose the first j>i where the target minus current prefix-sum difference returns to zero. Then v_j>c_j>=c_i>v_i, so transfer one unit from j to i and sort. The old prefix inequalities with respect to the target persist, including after sorting, and the sum of squares strictly decreases. This ends at the target. Each balancing step weakly increases all sorted prefix sums: any subset containing the decreased coordinate but not the increased one had an old alternative replacing it by the smaller coordinate, reducing the old sum by at least two; other subsets cannot create a lower minimum. Thus the baseline lower bounds persist. Deleting any coordinates also preserves the required prefix bounds for the shorter list because beta is defined solely by the fixed blocks.

Increasing a singleton c changes P-Q by q^(x+c)(P'-q^d Q'), using the shorter list without it. Balancing u,v changes P-Q by
\[
 q^{x+u}[v-u-1](P'-q^d Q'),
\]
using the shorter list without both, from [z+u+1][z+v-1]-[z+u][z+v]=q^(z+u)[v-u-1]. The induction hypothesis and exact degree gap, at least d and 2d respectively, prove the shifted brackets nonnegative, and their constant term 1 proves strict increments. The baseline equality classification plus these increments proves the asserted equality condition. Finally degree calculation gives deg P-deg Q=d(N-x-y-K) (each block contributes -dk_i, each singleton -d, the outer factors d(N-x-y)); symmetry and unimodality give every shift through that difference and monicity excludes all larger shifts. QED.

## 3. Sharp unweighted common-top threshold for one block and any number of ones

Let k,m>=1, K=k+m, 0<=ell<=a<b, a>=k, N>=b-ell. Define
\[
 L=G(a,k)[a]^mG(N,b-\ell),\qquad R=G(b,k)[b]^mG(N,a-\ell).
\]
Then the exact **uniform** unweighted coefficientwise threshold (over all admissible a,b,N with nonnegative slack) is
\[
 \boxed{\ell\ge k+\left\lceil{m(m+1)\over2(k+m)}\right\rceil,\qquad
 N\ge a+b+K-2\ell.}
\]
In this region L-R is nonzero, begins at q^(a-ell+1) with coefficient 1, and the exact nonnegative shift range is h<= (b-a)(N-a-b-K+2ell). This includes many cases with ell<K; for k>=m(m-1)/2 the threshold reduces to ell>=k+1 and is **pointwise necessary and sufficient**, not just uniform.

**Proof.** Take x=a-ell,y=b-ell, the single block (ell,k), and m singleton offsets all ell. If ell>=K then the first m unoccupied offsets are 1,...,m (or smaller than ell), and the prefix condition is immediate. Otherwise ell>=k and the single block fits inside {1,...,K}; the first m unoccupied offsets are the complement of that block in {1,...,K}. Their total equals K(K+1)/2 - k ell + k(k-1)/2. Since their sorted prefix averages never exceed their full average, the prefix condition for constant ell is equivalent to
\[
 m\ell\ge K(K+1)/2-k\ell+k(k-1)/2
 \iff \ell\ge {K^2+k^2+m\over2K}=k+{m(m+1)\over2K}.
\]
The disjoint-block theorem now gives the unweighted result, with no division by [k]!. Equality is impossible because the singleton ell overlaps the block (m>=1). The leading term follows from the factorial ratio
\[
 {L\over R}=\prod_{r=a+1}^b
 {(1-q^{r+N-a-b+\ell})(1-q^{r-k})(1-q^{r-1})^m
 \over(1-q^{r-\ell})(1-q^r)^{m+1}}.
\]
At the threshold ell>k>=1 and s>=0, the unique least exponent is a+1-ell in the denominator, giving the leading coefficient +1. The degree obstruction is exact. If ell<k the smallest numerator exponent precedes every denominator exponent, and if ell=k cancel one common sequence; a remaining q^(r-1) precedes every remaining denominator exponent, giving a negative first nonzero term. This is the general pointwise lower bound ell>=k+1.

For uniform sharpness below the boxed offset take b=r=a+1 and N=a+b+K-2ell, with r arbitrarily large. At q=1 the exact ratio is
\[
 {L(1)\over R(1)}={(r+K-\ell)(r-k)(r-1)^m\over r^{m+1}(r-\ell)}.
\]
The leading and next coefficients of numerator and denominator agree; the coefficient of r^m in their difference is K ell-(K^2+k^2+m)/2<0. Hence for all sufficiently large r even the scalar comparison fails. This establishes uniform necessity. When k>=m(m-1)/2, the ceiling in the displayed theorem is one, so the pointwise lower bound is already sufficient, proving the promised exact pointwise regime. For smaller k the uniform threshold need not be pointwise necessary (e.g. k=1,m=5,ell=a=3,b=4,N=7 gives coefficientwise positivity below the uniform threshold 4).

The new result independently removes the weighted-factorial obstruction for this infinite family of genuinely multifactor lower-index patterns, and proves the more general fixed-block/singleton prefix theorem. It does not settle common-top products with two or more lower indices >=2 (except previously solved regimes such as (k,2)), because their intervals overlap and the fixed-block proof cannot be applied to them. Nor is the companion a new original open-problem solution. The original complete candidate now has two independent mathematical ACCEPTs and awaits separate final priority adjudication.

## 4. Diagnostics

The self-contained exact integer Pascal [checker](../sims/gaussian_blocks_agent2.py) passed 260 fixed-disjoint-block, 260 mixed block/singleton, 1,152 common-top boundary comparisons, 3,006 admissible shifts, and 64 exact subthreshold scalar counterexamples. Seed 2595. All proofs are symbolic; finite computations are diagnostics only. No Lean certificate claimed.
