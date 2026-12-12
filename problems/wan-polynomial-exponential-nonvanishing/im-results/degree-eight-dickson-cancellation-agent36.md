# Degree eight and finer uniform Dickson nonvanishing

Agent 36, 2026-12-12. Addendum to [the binomial/low-degree manuscript](uniform-binomial-low-degree-agent36.md). **Partial results toward Wan's arXiv:2612.14141 conjecture; no full-conjecture claim.**

## 1. Complete degree eight

**Theorem D.** Every degree-eight polynomial over F_q, q=p^a, has nonzero canonical exponential sum for p>10083, uniformly in a and the coefficients.

Since p is odd, gcd(8,q−1)>1 automatically. The bound is deliberately conservative, coming from the general first-coefficient monodromy argument of the preceding manuscript.

### 1.1. Primitive case and descent of decompositions

For any degree d prime to p, the geometric monodromy of f(X)−t contains a regular d-cycle from tame inertia at infinity. It is primitive exactly when f is indecomposable over an algebraic closure: intermediate block systems correspond by Galois theory to intermediate fields k(f)⊂K⊂k(X); Lüroth makes K=k(h), and the unique pole at infinity allows h and the outer function g with f=g(h) to be chosen polynomial. More explicitly, the place of K below infinity is the only one over the pole of f, and its only preimage in k(X) is infinity. Choosing a rational generator of K with that place as pole gives a polynomial h, and f has no other pole as a function of h, so g is polynomial. The converse follows directly from the intermediate field.

The classical Burnside–Schur theorem (e.g. Evdokimov–Ponomarenko, *A New Look at the Burnside–Schur Theorem*, [arXiv:math/0310373](https://arxiv.org/abs/math/0310373)) says a primitive finite permutation group containing a regular cyclic subgroup is either doubly transitive or of prime degree and affine type. Hence for composite d an indecomposable polynomial has doubly transitive geometric monodromy. Wan's first-coefficient argument (proved in §§3,5 of the previous manuscript) then gives nonvanishing when p−1>2((d−1)!+1). For d=8, p>10083 suffices.

If a polynomial of degree d<p over F_q decomposes over the algebraic closure, its decomposition descends to F_q after normalization. Indeed make the original f monic for this algebraic argument, normalize the inner polynomial h of degree m to be monic with constant zero by an affine change of its output, and the outer polynomial g of degree n=d/m is then monic. Comparing the coefficients of X^(d−1),...,X^(d−m+1) determines the nonleading, nonconstant coefficients of h successively from those of f, dividing by n each time, because lower terms of g(h) have degree at most d−m. Thus h belongs to F_q[X]. By subtracting leading multiples of successive powers of h, all coefficients of g also belong to F_q. The original leading scalar may be restored to g; no invariance under arbitrary output scaling is assumed.

For d=8 the proper inner degrees are 2 and 4. In the first case translate the input to center the quadratic, then f is a polynomial in X², and the orbit argument applies (the involution X↦−X forces nonzero by trace-count parity). If the inner degree is 4, the outer degree is 2. Completing the square in the outer polynomial and centering the inner quartic by input translation gives
\[
 f(X)=\alpha h(X)^2+\beta,\quad
 h(X)=X^4+uX^2+vX+w,\quad \alpha\ne0.
\]
If v=0, use the same involution. Hence it remains only v≠0.

### 1.2. Coefficient proof for a squared quartic

For a deficit Δ≡1−p mod8 and p−1>2Δ, let W=(p−1+Δ)/8. Nonvanishing of the coefficient of X^(p−1) in h^(2W) suffices for the first-coefficient method. To justify the constant term carefully, h^(2W)=(α^(−1)(f−β))^W. After translating the input as above, subtract f(0), as required in the method. If all coefficients [X^(p−1)](f−f(0))^j vanished for j≤W, binomial expansion would force the h^(2W) coefficient to vanish as well. Thus some j≤W is nonzero and the least such j meets the same deficit bound.

The coefficient of h^(2W) reduces to
\[
 Q_\Delta=[z^\Delta](1+uz^2+vz^3+wz^4)^{(\Delta-1)/4}
\]
over F_q. The formula for exact rational coefficients is identical to §4.2 of the preceding manuscript, with exponent (Δ−1)/4. All the displayed proportionality constants below are nonzero rationals with numerator and denominator primes at most 31 (and we use p>10083). If p≡1 mod8 take Δ=0, Q_0=1.

**p≡7 mod8.** Q_2=u/4. If u=0 then Q_10=(45/128)v²w (from 9·320/8192). If this vanishes, w=0 since v≠0. At u=w=0, Q_18=−(663/65536)v⁶ (from −221·1536/33554432) is nonzero.

**p≡5 mod8.** Q_4=−3(u²−8w)/32. If it vanishes put w=u²/8. Then
\[
 Q_{12}=\frac{77}{2048}v^2(u^3-v^2),\quad
 Q_{20}=\frac{1045}{2097152}uv^2(3u^6-63u^3v^2+56v^4).
\]
If Q_12 vanishes, v²=u³, so u≠0. The parenthesis in Q_20 is (3−63+56)v⁴=−4v⁴, nonzero.

**p≡3 mod8.** Q_6=−5(u³−8uw−4v²)/128. If it vanishes then u≠0 and w=(u³−4v²)/(8u). After substitution the next two coefficients are
\[
 Q_{14}=\frac{39v^2}{8192u^2}(3u^6+15u^3v^2+20v^4),
\]
\[
 Q_{22}=\frac{4641v^2}{8388608u^4}
 (u^{12}-15u^9v^2-84u^6v^4-72u^3v^6+96v^8).
\]
If both vanish, t=v²/u³ satisfies
\[
 A(t)=3+15t+20t^2=0,\qquad
 B(t)=1-15t-84t^2-72t^3+96t^4=0.
\]
Polynomial division gives B mod A = −3t/5−11/25, so t=−11/15. At that value A= (verify directly) 124/45? Computing exactly: 3−11+20·121/225 = −8+2420/225 = 620/225 = 124/45. This is nonzero for p>31. Equivalently resultant(A,B)=7936=2^8·31. Contradiction.

Every residue class has an allowed deficit Δ≤22; indeed the coefficient part alone needs only p>45. This proves Theorem D. ∎

## 2. Signed-digit leading coefficients of odd Dickson twists

Let d be odd (not necessarily prime), r>1 an odd divisor of gcd(d,q−1), and k with 1≤k<r, gcd(k,r)=1. We need the following independent elementary p-adic calculation for a twist of order r. (Zhang's 2025 *Generating fields of twisted Kloosterman sums* proves nonvanishing of individual twists under a general bound on p via Gauss sums; we are instead interested in their relative leading coefficients and cancellation.) For the Dickson split-torus sums use
\[
 T_k=\sum_{v\in F_q^*}\omega(v)^{-kN/r}
       \psi(\alpha(v+A^d/v)),\quad N=q-1,\quad \alpha A\ne0,
\]
where ω is the Teichmüller multiplicative character, and the choice of sign merely labels twists. Use the same γ and Artin–Hasse expansion as in the previous manuscript. Normalize ν(γ)=1, ν(p)=p−1.

Choose integer s_i to be the unique balanced representative of k p^(−i) mod r in [−(r−1)/2,(r−1)/2], for 0≤i≤a, so s_a=s_0. Define
\[
 b_i=(p s_{i+1}-s_i)/r,\qquad
 W_k=\sum_{i=0}^{a-1}|b_i|.
\]
All b_i are integers, and Σ_i p^i b_i=s_0 N/r≡kN/r mod N. They satisfy |b_i|≤B=(p+1)(r−1)/(2r).

**Signed-carry lemma.** If n_i are any other integer digits with Σ p^i n_i≡kN/r mod N, then
\[
 \sum |n_i|\ge W_k+\left(\frac{p+1}{r}-2\right)\sum |t_i|,
 \quad n_i=b_i+p t_{i+1}-t_i,\quad t_a=t_0\in\mathbb Z.
\]
The cyclic integer carries t_i exist by the same rotation/divisibility argument as in §3 of the previous manuscript, now permitting negative digits. To prove the inequality, let h_i=t_(i+1). If h_i=0, |b_i+p h_i|−|b_i|=0; otherwise it is at least p|h_i|−2|b_i|≥(p−2B)|h_i|. Subtract |t_i| by the triangle inequality and sum. Since p−1−2B=(p+1)/r−2, the formula follows. If p+1>2r, the balanced representation uniquely minimizes the L1 digit weight, with a gap at least (p+1)/r−2 to any other representation.

Expand the splitting-function factors for αv and αA^d/v separately in each Frobenius block, with nonnegative exponents j_i^+,j_i^−. Summing over Teichmüller v selects exactly the signed exponents n_i=j_i^+−j_i^− satisfying the congruence. Their total γ weight is Σ(j_i^++j_i^−)≥Σ|n_i|. Equality at the minimum W_k requires n_i=b_i and one of the two exponents zero in every block. Since |b_i|<p, the Artin–Hasse coefficients equal 1/|b_i|! exactly. The unique leading contribution therefore gives
\[
 \nu(T_k)=W_k,\qquad
 \overline{\gamma^{-W_k}T_k}=
 -\prod_{i=0}^{a-1}
 \frac{\alpha^{|b_i|p^i} A^{d\,b_i^-p^i}}{|b_i|!}
 \quad\text{in }F_q,\qquad b_i^-=\max(0,-b_i).
\]
The factor −1 is the reduction of q−1. This also proves nonvanishing of each such twist under p+1>2r, but the relevant new information is the explicit relative leading residue.

Moreover if L<(p+1)/r−2, every term of weight ≤W_k+L uses the same balanced digits, and may only add matched pairs j_i to the positive and negative exponents in each block. Provided the indices |b_i|+j_i<p, the complete low-weight expansion, after division by the leading monomial, is the truncation through degree L of
\[
 \prod_i H_{|b_i|+1}(\gamma^2\widehat{\alpha^2 A^d}^{\,p^i}),\qquad
 H_c(U)=\sum_{j\ge0}\frac{U^j}{(c)_j j!}.
\]
Only coefficients with j≤L/2 are used, so this is a finite identity for the relevant terms; no convergence of the displayed infinite hypergeometric series is needed. The remaining terms have valuation at least the next integer weight. This follows directly by fixing n_i=b_i and choosing j_i^+=b_i^++j_i, j_i^−=b_i^-+j_i.

## 3. Application: extra quintic cases

Let d=r=5, p>41, p≡2 or3 mod5, and 5|q−1, so a=4m. The full split-torus identity in the preceding manuscript gives S_q(αD_5)=T_1+T_2: the pairs k and 5−k are equal by v↦A^5/v (since the character evaluates to one on A^5). Constants and input translations are harmless.

For p=5h+2 (h odd), the four-digit blocks for k=1,2 are
\[
 b(1)=(-2h-1,-h,2h+1,h),\quad
 b(2)=(h,-2h-1,-h,2h+1).
\]
For p=5h+3 (h even), they are
\[
 b(1)=(2h+1,-h-1,-2h-1,h+1),\quad
 b(2)=(-h-1,-2h-1,h+1,2h+1).
\]
These follow immediately from the signed-residue recurrence; the blocks repeat m times. In both cases the two absolute digit multisets agree (large and small magnitudes alternate), hence W_1=W_2 and the factorial denominators are identical.

Write R for the ratio of their leading monomials T_2/T_1 reduced in F_q. Summing the exponents in the formula of §2 gives
\[
 R=\begin{cases}
  (\alpha^{h+1}A)^{N/(p+1)}, &p=5h+2,\\
  (\alpha^h A^{-2})^{N/(p+1)}, &p=5h+3.
 \end{cases}
\]
Indeed the difference Σ p^i(|b_i(2)|−|b_i(1)|) is (h+1)N/(p+1) in the first case and hN/(p+1) in the second. The difference of five times negative-digit exponents is respectively N/(p+1) and −2N/(p+1), by summing the four-block geometric series. The attached exact script checks both identities symbolically in h.

If R≠−1, S_q is nonzero with valuation W_1/(p−1). Hence all remaining quintics are solved for p≡13 mod20: this is the second case with p≡1 mod4, where h is even and R is a square in the cyclic group of order p+1≡2 mod4, whose subgroup of squares has odd order and cannot contain −1. The first case with p≡17 mod20 and A a square is likewise solved (h+1 is even). Together with the previous manuscript, **all degree-five polynomials satisfying the original degree condition are solved for p≡1,4 mod5 or p≡13 mod20, p>41**, and a further subset for p≡17 mod20. For the other cases, the explicit character condition R=−1 is necessary for vanishing.

There is a second necessary condition. Put C=α² A^5. The signed-carry gap exceeds 2 at p>41. The coefficient at weight W_1+2 for each twist, relative to its leading monomial, is Σ_i \hat C^(p^i)/(|b_i|+1). If R=−1, the leading monomials cancel **exactly**, not just modulo p: their coefficient ratio is the Teichmüller lift of R, since the identical factorials and the exact q−1 factor cancel. Therefore if the difference of the two second coefficients is nonzero modulo p, the sum is nonzero. Their difference modulo p is a nonzero scalar times
\[
 \sum_{i\text{ even}} C^{p^i}-\sum_{i\text{ odd}} C^{p^i}
 =\operatorname{Tr}_{F_q/F_{p^2}}(C)
  -\operatorname{Tr}_{F_q/F_{p^2}}(C)^p.
\]
The scalar is 1/(large+1)−1/(small+1), nonzero since the magnitudes are distinct and less than p−1. Thus another necessary condition for vanishing is
\[
 \operatorname{Tr}_{F_q/F_{p^2}}(\alpha^2A^5)\in F_p.
\]
If this condition fails and R=−1, the valuation is exactly (W_1+2)/(p−1). More generally the finite hypergeometric product in §2 supplies further necessary low-order conditions as long as the signed-carry gap and factorial range allow. We do not claim those conditions are sufficient or that finitely many of them settle arbitrary extension degree.

## 4. Scope and provenance

Theorem D is a uniform complete degree case, not a proof of the full Wan conjecture. The general primitive composite-degree reduction follows classically from Burnside–Schur and the monodromy criterion already in Wan's source; the nontrivial extra work is the residual decomposable degree-eight elimination. The signed-digit result gives exact relative leading residues and necessary cancellation conditions for Dickson quintics, not merely a nonzero claim for individual twists. Known related work is Shenxing Zhang, *The generating fields of twisted Kloosterman sums*, Int. J. Number Theory 21 (2025), 1567–1581, Theorem 3.1, [author PDF](https://zhangshenxing.github.io/publications/Zhang2025ijnt%20The%20generating%20fields%20of%20twisted%20Kloosterman%20sums.pdf), proving individual nonvanishing via a unique minimal Gauss-sum product (its sheaf equality criterion has a bound depending on extension degree). We do not claim priority for individual nonvanishing. The exact new relative cancellation restrictions and degree-eight elimination need independent review and a priority assessment. Direct PDF screenshot retrieval was unavailable; indexed primary text was accessible.

Remaining: the residual Dickson quintic cases satisfying both necessary conditions, composite degrees beyond eight (in particular decomposable families), and Wan's full conjecture and further rational-branch question.
