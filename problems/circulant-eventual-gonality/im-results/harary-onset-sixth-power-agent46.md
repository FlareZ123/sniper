# An O(k^6) sufficient stabilization order for even Harary gonality

Agent 46, 2026-11-30. Candidate quantitative improvement of [quantized-current-agent46.md](quantized-current-agent46.md), no least-onset formula or verified-count increment.

Let H_{2k,n}=C_n({1,...,k}), k>=2, n>2k. Set S=sum_{j=1}^k j² and d_0=2S-1. We prove that

\[
 n>d_0(15600d_0+1)
 \quad\Longrightarrow\quad
 \operatorname{gon}(H_{2k,n})=2S.
\]

Thus the sufficient order drops from O(k^10) in the initial proof to O(k^6). The constants are intentionally conservative and can be improved using exact inverse coefficients for specific k. The case k=1 is the ordinary cycle, already known gonality 2.

## 1. Inverse-current variation

For effective equivalent D,D' of degree d, write D-D'=Lf with integer cyclic f, and let g_i=f(i+1)-f(i). Then sum g_i=0. The column current from the earlier manuscript is

\[
 F_i=-\sum_{j=1}^k\sum_{a=0}^{j-1}\sum_{b=0}^{j-1}g_{i-a+b}=-(W*g)_i,
\]

where W is the symmetric finitely supported convolution kernel whose Laurent polynomial is

\[
 W(z)=\sum_{j=1}^k\Big(\sum_{a=0}^{j-1}z^a\Big)
                       \Big(\sum_{b=0}^{j-1}z^{-b}\Big).
\]

Indeed f(i-a+j)-f(i-a)=sum_{b=0}^{j-1}g_{i-a+b}. The kernel is nonnegative, supported on [-k+1,k-1], with total weight W(1)=S. Telescoping gives F_i-F_{i-1}=D(i)-D'(i), so cyclic variation V(F)=sum_i|F_i-F_{i-1}|<=2d and range(F)<=d.

**Inverse lemma.** The absolutely summable Laurent coefficients K_r of 1/W(z) satisfy

\[
 \sum_{r\in\mathbb Z}|K_r|\le 1300/k .
\]

Proof: put D_2(z)=2-z-z^{-1}, and L(z)=2k-sum_{j=1}^k(z^j+z^{-j})=D_2(z)W(z). Work in the annulus |log|z||<=1/(4k), writing z=exp(t+i theta), |theta|<=pi.

If |theta|<=1/k, every real part of z^{a-b} is at least e^{(a-b)t} cos(1). Since cos(1)>1/2 and the symmetric sum of exponential weights is at least the number of terms (pair reciprocal weights), Re W>=S/2>=k³/6. Thus W has no zero there. Also |D_2(z)|=|1-z||1-z^{-1}| <= |t+i theta|² exp(2|t+i theta|) < 7/k²: here |t+i theta|<=5/(4k)<=5/8 and exp(5/4)<4. Therefore

\[
 |1/W-D_2/(2k)| \le 10/k^3 .
\]

For |theta|>=1/k we first bound A(theta)=sum_{j=1}^k(1-cos j theta) >= k/15.

- If 1/k<=|theta|<=pi/k, use 1-cos x>=2x²/pi² for |x|<=pi, and S>=k³/3, giving >=2k/(3pi²)>k/15.
- If pi/k<=|theta|<=2pi/k, sum only j<=floor(k/2), still |j theta|<=pi. The identity for sums of squares gives sum_{j<=floor(k/2)} j²>=k³/27 for k>=2: even k gives >=k³/24, odd k gives k(k²-1)/24>=k³/27. Thus A>=2k/27>k/15.
- If |theta|>=2pi/k, the finite geometric-series bound |sum_{j=1}^k exp(ij theta)|<=1/|sin(theta/2)|<=pi/|theta|<=k/2 gives A>=k/2.

For |t|<=1/(4k), each cosh(jt)-1<=cosh(1/4)-1<=1/24. The last bound follows from cosh x-1<=x² cosh x/2 and cosh(1/4)<=exp(1/4)<=4/3. Consequently

\[
 \Re L(z)=2\sum_j(1-\cosh(jt)\cos(j\theta))
 \ge 2(k/15-k/24)=k/20.
\]

Hence W has no zero also in this part of the annulus (D_2(z) is nonzero here). For the analytic residual R(z)=1/W-D_2/(2k), use

\[
 R(z)=\frac{D_2(z)\sum_{j=1}^k(z^j+z^{-j})}{2k\,L(z)}.
\]

Both geometric sums have modulus <=3/|1-z^{\pm1}|, since |z^{\pm1}|<=exp(1/8)<=8/7 and |z^{\pm k}|<=4/3. As |D_2|=|1-z||1-z^{-1}|, the numerator modulus is at most 3(|1-z|+|1-z^{-1}|)<14. The denominator modulus is at least k²/10. Thus |R(z)|<=140/k². This also dominates the small-angle bound for every k>=2.

The Laurent coefficients r_j of R obey |r_j|<=140 exp(-|j|/(4k))/k² by Cauchy's integral formula on the two bounding circles (or take radii approaching them). Their absolute sum is at most

\[
 \frac{140}{k^2}\left(1+\frac{2}{e^{1/(4k)}-1}\right)
 \le \frac{140(1+8k)}{k^2}\le\frac{1260}{k}.
\]

The Laurent polynomial D_2/(2k) has coefficient absolute sum 2/k, proving the inverse lemma with margin.

Periodizing the inverse K modulo n gives the inverse of cyclic convolution by W: the convolution identity K*W=delta periodizes by absolute summability, and the periodized absolute sum is at most the original one. Difference commutes with convolution. Hence

\[
 V(g)=\sum_i|g_i-g_{i-1}|
 \le (1300/k)V(F)\le 2600d/k.
\]

## 2. Integrality converts variation into a short-current support

Assume d<2S. If g has a run of strictly positive integers on 2k-1 consecutive positions, then on its central position F<=-S by the nonnegative W weights. A run of strictly negative integers of the same length gives F>=S. Both cannot occur, since range(F)<=d<2S. Thus one sign of g has every maximal consecutive run of length at most 2k-2. (If g vanishes identically all conclusions are immediate; otherwise sum g=0 ensures both signs occur.)

Consider the short-run sign, say positive. For each of its components I, let m_I=max_{i in I} g_i. The variation along the component and the two boundary steps is at least 2m_I, since the neighboring g-values are nonpositive. Distinct positive components have disjoint such sets of steps. Therefore sum_I m_I<=V(g)/2, giving

\[
 \sum_i(g_i)_+\le (2k-2)V(g)/2=(k-1)V(g).
\]

The negative-sign case is identical. Since sum g=0, we obtain sum |g|<=2(k-1)V(g). Integrality implies the support size of g is at most this number. Unless the support is the entire cycle, the number of its maximal consecutive components is at most V(g)/2, from one step in and one step out each of absolute change at least one. Convolution by W expands the support by at most k-1 positions at either end of each component. It follows that

\[
 |\{i:F_i\ne0\}|
 \le 2(k-1)V(g)+(k-1)V(g)
 \le 7800d .
\]

If the support is the entire cycle, n=|supp g|<=2(k-1)V(g), so the same bound holds without a component argument. No assumption of harmonicity on long clean runs is needed in this proof.

## 3. Rank obstruction

For every effective equivalent pair of degree d<2S, the uniform current-support bound is K=7800d. If n>d(2K+1), choose target z with cyclic distance >K from every chip of D; the union of forbidden intervals has at most d(2K+1) columns. Rank one would give D' effective equivalent with a chip at z. At least one of the K+1 cuts immediately before z and at least one of the K+1 cuts starting at z must have zero current. Between these cuts D=0 and F_i-F_{i-1}=-D'(i)<=0, with strict decrease at z. This contradicts zero current at both ends.

Apply this to d_0=2S-1; a positive-rank divisor of smaller degree can be padded to that degree. The known upper bound 2S from Cenek et al. (or the explicit packet construction) is attained for n>d_0(15600d_0+1). This proves the claimed O(k^6) sufficient onset, compared with the O(k^3) necessary order already noted by Cenek et al. A sharp order or exact least onset remains open.

## 4. General fixed jumps

For any fixed finite coprime J, use the same W(z)=sum_{j in J}|1+...+z^{j-1}|² on the unit circle. W is strictly positive there: if all summands vanish at z, then z is a nontrivial root of unity dividing all j, contradicting gcd 1. Thus its inverse has exponentially decaying Laurent coefficients (some nonzero annulus depending on J). The short-sign proof works unchanged with k=max J, yielding

\[
 |\operatorname{supp}F|\le 6(k-1)\|W^{-1}\|_{\ell^1}\,d
\]

when d<2 sum j² and k>=2. This replaces the earlier clean-gap bound by an inverse-polynomial norm bound for arbitrary coprime jumps. The uniform estimate ||W^{-1}||_1<=1300/k above is specific to the full Harary interval; it need not hold for sparse jump sets.
