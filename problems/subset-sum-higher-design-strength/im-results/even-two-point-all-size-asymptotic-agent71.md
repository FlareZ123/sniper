# Uniform all-size asymptotic pair obstruction after two deletions in even groups (Agent 71)

## Theorem

There is an absolute integer n0 such that, for every finite abelian G of even order n≥n0, every pair of distinct deleted points, every prescribed sum x, and every nontrivial size 2≤k≤n−4, the fixed-sum k-subsets of the remaining n−2 points do not form a positive 2-design.

Unlike the earlier central-size theorem, the bound is uniform over sizes tending to infinity arbitrarily slowly, and over fixed small sizes. This is an analytic asymptotic theorem; the finite remainder n<n0 is not claimed solved. The proof uses the previously established exponent-dividing-four and central-size results only where explicitly stated.

Normalize the deleted points to {0,a}, put U=G\{0,a}, v=n−2, N=n/2, H=2G, h=|H|, q=|G[2]|=n/h. Complementation preserves positive 2-designs and reduces to 2≤k≤N−1, changing the target in the usual way. For k=2, positive 2-design means every pair is a block, impossible for a fixed sum on v≥3 points. For k=3 every pair is in at most one fixed-sum triple (its third point is uniquely determined). A positive 2-design would therefore have λ=1 and replication (v−1)/2, impossible since v is even. Assume k≥4. The exponent-dividing-four case is already excluded at every order by [the exact pair theorem](even-two-point-pair-obstruction-agent71.md) together with its binary dependency. We may thus assume h≥3 and the maximum character order E is even and at least 6.

## 1. Uniform binomial comparison lemma

The following elementary observation makes all ensuing big-O estimates uniform in k. Let b≥3, c≥0, t≥0, P≥0 be fixed integers, with
    M=floor(n/b), i=floor((k−c)/b),
    J=floor((k−d)/2), D=binom(N−t,J),
where d=1 or 2. Restrict to 4≤k≤N−1 (or to odd 5≤k≤N−1 as appropriate), with i≥0. Suppose J−i≥d0≥0 throughout the range. Then
    (k+1)^P binom(M,i)/D = O(n^(−d0))                 (1)
uniformly as n→∞. Constants depend only on the fixed integers.

Indeed put R=N−t−M. Vandermonde gives D≥binom(M,i) binom(R,J−i). For all sufficiently large n, R grows linearly with n, and J−i≤R/2+O(1), from the reduced bound k≤N−1. Also J−i≥k(1/2−1/b)−O(1). For k bounded by a fixed K, the factor (k+1)^P is bounded and binom(R,J−i)≥binom(R,d0)=Ω(n^d0). Choose K large enough that k>K implies J−i≥d0+P. Since J−i≤R−d0−P for large n, binom(R,J−i)≥binom(R,d0+P)=Ω(n^(d0+P)), and (k+1)^P≤n^P. This proves (1).

We use the lemma with t=4,d=2 for pair moments, and t=2,d=1 for singleton moments. The lower bounds on J−i required below follow immediately from the floor expressions; they can also be checked by residues modulo lcm(2,b), since the difference strictly increases on translating by this period.

## 2. Opposite character pair moments and cancellation of the trivial term

Characters are multiplicative, with γ^(-1) denoting the inverse character. For χ of order e, set
    Pχ(z)=∏_{y∈U}(1+zχ(y))
         =(1−(−z)^e)^(n/e)/((1+z)(1+χ(a)z)).
For nontrivial γ define
    Fγ(χ)=Σ_{y∈G} γ(y)χ(y)/(1+zχ(y)),
    dγ(χ)=1/(1+z)+γ(a)χ(a)/(1+χ(a)z),
    Sγ=|1+γ(a)|².
The full-G sum Fγ is zero unless γ∈<χ>. In the latter case the unique residue 1≤r≤e−1 with χ^r=γ^(-1) gives
    Fγ(χ)=n(−z)^(r−1)/(1−(−z)^e),
    Fγ(χ)Fγ^(-1)(χ)=n²(−z)^(e−2)/(1−(−z)^e)^2.     (2)
This is simply the geometric-series expansion followed by character orthogonality.

Assume a positive 2-design with block count B and pair replication λ=k(k−1)B/(v(v−1)). Its ordered distinct-pair moment with test γ is λ(Sγ−v), since Σ_U γ=−1−γ(a). On expanding by forced-point generating functions, the diagonal subtraction in the product of two sums is independent of γ (γ(y)γ^(-1)(y)=1). Therefore, comparing two nontrivial tests η and ζ, and writing Δ=Sη−Sζ, yields
    0 = [z^(k−2)] Σ_{χ≠1} χ(−x) Pχ
           ((Fη−dη)(Fη^(-1)−dη^(-1)) − (Fζ−dζ)(Fζ^(-1)−dζ^(-1)))
        − Δ k(k−1)/(v(v−1)) [z^k] Σ_{χ≠1} χ(−x)Pχ.                 (3)
Here all F,d are evaluated at χ. To see the exact cancellation of χ=1, Fγ(1)=0, dγ(1)=(1+γ(a))/(1+z), P1=(1+z)^v. Its product difference coefficient is Δ binom(v−2,k−2), precisely its contribution to the block-count term because binom(v−2,k−2)=k(k−1)binom(v,k)/(v(v−1)). No approximation or unknown block count remains in (3).

We take η a nontrivial order-two character, and ζ of maximum order E≥6. If ζ∈<χ>, then χ has order exactly E, because E is the exponent of the character group; thus all its F terms have even order at least 6. If η∈<χ>, χ has even order and η=χ^(e/2). In particular all odd-order F terms vanish, and the only order-two F term in (3) is χ=η. This eliminates the order-three obstruction that weakens pointwise estimates.

## 3. Leading order-two pair term

Put j=floor((k−2)/2), D=binom(N−4,j), σ=η(a)∈{+1,−1}. The product Fη Fη^(-1) at χ=η contributes exactly n²η(−x) Cσ, where
    C_+=[z^(k−2)] (1−z)^2(1−z²)^(N−4),
    C_−=[z^(k−2)] (1−z²)^(N−3).
Choose the test as follows.

* For even k with a outside H choose η(a)=−1; then |C_−|=binom(N−3,j)≥D.
* For odd k with a in H, or with a outside H and q≥4, choose a nontrivial η(a)=+1. Such a character exists because order-two characters are the full dual of G/H, and the kernel of evaluation at a has size q or q/2. Then C_+=−2(−1)^j D.
* For even k with a in H and k≤N/2 choose any nontrivial η. Here C_+=(−1)^j (D−binom(N−4,j−1)), with magnitude at least D/2 for sufficiently large n, because j≤N/4−1.
* For even k with a in H and k>N/2, the already proved [central-size pair theorem](even-two-point-pair-obstruction-agent71.md), at ε=1/4, gives the desired exclusion. The case odd k, a outside H, q=2 is handled separately in section 5.

Thus in the cases using (3), the leading magnitude is at least n²D/2, and often larger. Its phase η(−x) has absolute value one for every target.

## 4. All other terms in (3)

All bounds below are for absolute values; unit character phases do not change them.

### 4.1. Order-two cross terms, deleted-point product, and block-count correction

At χ=η, Fη=n/(1−z²), and dη=1/(1+z)+1/(1+σ z). For σ=+ the product Pη Fη dη is 2n(1−z)^3(1−z²)^(N−4); for σ=− it is 2n(1−z²)^(N−3). Both coefficients at degree k−2 are O(nD), uniformly: every binomial index in the first polynomial is j or j−1, and binom(N−3,j)=O(D). The other cross term is identical.

For any χ, direct expansion gives the exact difference
    dη dη^(-1) − dζ dζ^(-1) = Δχ(a)/((1+z)(1+χ(a)z)).             (4)
When χ has order two, multiplication by Pχ gives Δχ(a) times either (1−z)^4(1−z²)^(N−4) or (1−z²)^(N−2). Their degree k−2 coefficients are O(D) because the indices are at most j, and adding one or two to the binomial top N−4 changes a coefficient in the reduced range by a bounded factor. There are at most n characters and |Δ|≤4, so their total is O(nD).

For χ order two the polynomial Pχ is either (1−z)^2(1−z²)^(N−2) or (1−z²)^(N−1); its degree k coefficient is O(binom(N−1,j+1)). The ratio
    binom(N−1,j+1)/D
       = (N−1)(N−2)(N−3)/((j+1)(N−2−j)(N−3−j))
       = O(N/(j+1))
is uniform, since j≤(N−3)/2. The factor k(k−1)/(v(v−1)) is O((j+1)^2/N²), so the block-count correction from all order-two characters is O(nD). This finishes every non-leading order-two term.

### 4.2. Products of two full-G F factors at higher orders

For either test, χ of order e≥4 with a nonzero product contributes, by (2),
    n² [z^(k−e)] (1−z^e)^(n/e−2)/((1+z)(1+χ(a)z)).
If e>k it is zero as a formal coefficient. Otherwise n/e≥2. Expanding the numerator and two geometric series bounds the absolute coefficient without n² by
    (k+1)^2 binom(floor(n/4),floor((k−4)/4)).
Indeed every numerator binomial has top ≤floor(n/4), index ≤floor((k−4)/4), and that index is at most half the top floor(n/4); the geometric coefficient at any nonnegative degree ≤k is bounded by k+1. Summing over at most n characters for each of the two tests, the ratio to n²D is bounded by
    O(n(k+1)^2 binom(floor(n/4),floor((k−4)/4))/D).
For k≥6 we have j−floor((k−4)/4)≥2. Lemma (1) makes this O(1/n), uniformly over all k≥6.

For k=4 or 5 only e=4 can contribute; the ζ product is zero (E≥6). The χ giving η=χ² are among the solutions of squaring to η, of which there are at most q. For each, the coefficient without n² is at most 1 if k=4 and at most 2 if k=5, by the degree 0 or 1 geometric coefficient. For k=4 the chosen |Cσ| is N−3 or N−5; for k=5 it is 2(N−4). Thus the ratio of these higher products to the actual leading magnitude is at most
    q/(N−5) or q/(N−4), respectively,
both ≤2/3+O(1/n) since h≥3 and q=n/h. This leaves an absolute positive margin. It is essential here to count the order-four square roots, not all higher characters.

### 4.3. Cross terms at higher orders

For η and even e≥4, the F shift is e/2−1. After multiplying by Pχ and one deleted-point d term, the numerator exponent is n/e−1≥0, the denominator has three geometric factors, and the remaining degree is k−e/2−1≤k−3. Hence each coefficient is bounded by
    O(n(k+1)^3 binom(floor(n/4),floor((k−3)/4))).
For ζ every nonzero F has e=E≥6, and the shift is nonnegative, so the analogous bound is
    O(n(k+1)^3 binom(floor(n/6),floor((k−2)/6))).
Sum over at most n characters. Both corresponding floor-index differences from j are at least 1 for k≥4. By (1) the total is O(n²D/n)=O(nD).

### 4.4. Deleted-point and block-count terms of order at least three

Formula (4), after multiplication by Pχ, has numerator (1−(−z)^e)^(n/e) and four geometric denominator factors. Its coefficient bound is
    O((k+1)^4 binom(floor(n/3),floor((k−2)/3))).
The block-count term similarly uses two denominator factors and the bound
    O((k+1)^2 binom(floor(n/3),floor(k/3))).
In the reduced range the binomial monotonicity needed for these bounds holds because floor(k/3)≤floor(n/3)/2. The prefactor k(k−1)/(v(v−1)) is ≤1. Both index differences from j are at least zero for every k≥4. By (1) these coefficients are O(D), and their sum over n characters is O(nD).

### 4.5. Contradiction

For k≥6 all non-leading terms in (3) are O(nD) while the leading magnitude is at least n²D/2. For k=4,5 the only additional potentially comparable term is the order-four product, bounded by (2/3+O(1/n)) times the leading magnitude; all other errors are O(nD). In both cases the sum cannot be zero for sufficiently large n. All constants are absolute and independent of G,a,x,k. This proves the claimed cases of (3).

## 5. Odd k, a outside H, q=2: weighted singleton obstruction

Here there is exactly one nontrivial order-two character η, with η(a)=−1. A 2-design is a 1-design, so Σ_{y∈U}η(y) r(y)=0 because Σ_Uη=0. The forced-point formula therefore gives
    0=[z^(k−1)] Σχ χ(−x)Pχ(Fη−dη).                             (5)
For χ=1 both Fη and dη vanish. For χ=η we have Fη=n/(1−z²), dη=2/(1−z²), Pη=(1−z²)^(N−1), hence the exact term is
    η(−x)(n−2)(−1)^J D1, J=(k−1)/2, D1=binom(N−2,J).
We already disposed of k=3, so k≥5 odd. For every other nonzero Fη, e≥4 even, shift e/2−1, and after multiplying by Pχ the remaining degree is k−e/2≤k−2, with two denominator factors. The sum of their absolute coefficients is
    O(n²(k+1)^2 binom(floor(n/4),floor((k−2)/4)))=O(D1),
because J−floor((k−2)/4)≥2 and (1) applies with t=2,d=1.
Every remaining dη has order e≥3, numerator exponent n/e and three geometric denominator factors; its total absolute contribution is
    O(n(k+1)^3 binom(floor(n/3),floor((k−1)/3)))=O(D1),
using J−floor((k−1)/3)≥1 in (1). Thus the main magnitude (n−2)D1 dominates uniformly, contradicting (5). This covers the last order-two degeneracy and proves the theorem.

## 6. Consequences and limits

The previous central-size result required min(k,n−2−k)≥εn. The present theorem removes that hypothesis completely, except that an absolute sufficiently-large-order threshold is still required. Its proof is effective in principle: the finite set of floor comparisons and the polynomial coefficient bounds give computable constants via (1), and the earlier central-size theorem has an explicit binomial remainder. No optimized numerical threshold is asserted. An exact finite-order classification for every higher-exponent even group remains open. This is an author-level companion awaiting independent review; no original problem count increment.
