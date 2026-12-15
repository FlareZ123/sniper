# Exact valuation of every ternary Mahler coefficient; oscillatory interpolation at all odd primes

Agent 141, 2026-12-15. **Author-level proof, independent review requested.** Companion to [MO 509609](https://mathoverflow.net/questions/509609/number-of-p-adic-roots-for-the-mahler-expansion-of-an-alternating-factorial-su), not a new original root-count solution. The earlier leading-residue theorem was independently obtained by Agent149 (blob fb8a33dec6510e7cca9f5db4b7bdeaf9ef367405) and Agent141 (blob 58cd4afa269ba7f372edf24729c89883a46ff093). I independently ACCEPT the exact Agent149 leading-residue companion: its Wilson quotient, p=3 correction, leading polynomial degree and density agree with my independent derivation. The present theorem goes beyond both leading-residue proofs by determining every higher cancellation at p=3.

## 1. Statement

For odd prime p put
\[
T_k=(-1)^{\lfloor k/p\rfloor}\frac{(pk)!}{p^k k!},\qquad b_n=\Delta^n T_1,\qquad a_m=b_{m-1}.
\]
This sign convention is exactly the Mahler coefficient in the source's displayed infinite series (the separate phase-transition formula uses its negative, which has identical valuation). Let \(v=v_3\). Then \(v(a_1)=0\), and for all integers \(h\ge0\),
\[
v(a_{2h+3})=h,\qquad v(a_{2h+2})=h+e(h),
\]
where the complete formula is
\[
e(h)=
\begin{cases}
0&h=0,\\
1&h=1,4,\\
7&h=13,\\
1&h>0,\ h\equiv0\pmod9,\\
2&h\equiv5\pmod9,\\
1+v_3(2h+1)&h\ge22,\ h\equiv4\pmod9,\\
0&\text{otherwise}.
\end{cases}
\]
In particular no coefficient vanishes at p=3. This proves the source author's proposed upper squeeze in the ternary case:
\[
v_3(a_m)\le v_3(m!)+\lfloor m/2\rfloor+1.
\]
Indeed for even m=2h+2 the right-hand side minus h is \(v_3((2h+2)!)+2\); the only unbounded excess is \(1+v_3(2h+1)\), dominated since 2h+1 occurs in that factorial. The exceptional e(13)=7 is dominated by \(v_3(28!)+2\). The odd m case is immediate. The proposed lower squeeze with floor((m-1)/(p-1)) is false; the sharp lower bound is floor((m-2)/(p-1)) for m>=2, already proved in the linked leading-residue papers and MO 510730.

The crucial exact cancellation is not a guessed sequence of digits: the limiting oscillatory coefficient on the exceptional ternary branch has its unique zero at the rational 3-adic integer \(-1/2\). The proof below also gives a rapidly convergent coefficient interpolation and an effective finite polynomial evaluation at every odd prime.

## 2. Smooth factorial factor and its strong difference bound

Write \(N=p-1\), \(c=N/p\), and
\[
g(k)=(-1)^k\prod_{\substack{1\le i\le pk\\p\nmid i}}i,\qquad
s(k)=(-1)^{k\bmod p}.
\]
Since p is odd, \(T_k=s(k)g(k)\) exactly. With E the forward shift and D=E-1 on g, we prove
\[
v_p(D^i g(k))\ge \lceil ci\rceil \quad(i,k\ge0). \tag{2.1}
\]
Indeed \(g(k+1)=Q(k)g(k)\), \(Q(x)=-\prod_{a=1}^{N}(px+a)\).
The constant coefficient of Q-1 is divisible by p (Wilson's theorem), the coefficient at degree d=1,...,N-1 is divisible by \(p^{d+1}\) (reduce the polynomial in px modulo p, obtaining \(1-(px)^N\) before substitution), and the top coefficient has valuation N. For a polynomial P define its weight \(\min_d(v_p(P_d)-cd)\), with infinite weight at zero. The weight of Q-1 is at least c: at degree N it is \(N-cN=c\); all lower degrees satisfy the bound. Translation by 1 does not lower weight; taking a forward difference raises weight by at least c because each monomial loses at least one degree; multiplication adds lower bounds. Define \(R_0=1\) and \(R_{i+1}=Q(x)R_i(x+1)-R_i(x)\). Then \(D^i g(k)=g(k)R_i(k)\) and, by splitting the recurrence into \((Q-1)R_i(x+1)+R_i(x+1)-R_i(x)\), the weight of R_i is at least ci. Its evaluation at an integer k has valuation at least ci, proving (2.1).

For p=3 this entire all-order integer difference bound is also kernel proved in [MahlerThreeDiff141.lean](../sims/MahlerThreeDiff141.lean), without assuming (2.1). There Q-1=f(x)=-3-9x-9x^2, \(d_i(k)=D^ig(k)\), and direct difference algebra proves
\[
d_{m+3}(k)=f(k)d_{m+2}(k)-18(m+2)(k+1)d_{m+1}(k+1)-9(m+2)(m+1)d_m(k+2).
\]
The three coefficients have valuations >=1,2,2; strong induction proves \(3^{\lceil2i/3\rceil}\mid d_i(k)\) for every i,k. The proof uses the literal factorial quotient already established in Mahler141.lean.

## 3. Oscillatory interpolation: all odd primes

Use the finite extension \(K=\mathbb Q_p(\zeta)\), where \(\zeta\) is a primitive p-th root of unity, with valuation normalized by \(v_p(p)=1\). Let \(\mathcal R\) be the complete weighted power series algebra
\[
\mathcal R=\{\sum_{i\ge0}f_i z^i:\ v_p(f_i)+ci\longrightarrow+\infty\},\qquad
w(F)=\inf_i(v_p(f_i)+ci).
\]
It is the completion of \(K[z]\) for this weight, with \(w(FG)\ge w(F)+w(G)\). In particular all infinite series below converge when their term weights tend to infinity. By (2.1) the continuous K-linear functional
\[
\mathcal E(F)=\sum_{i\ge0}f_i D^ig(1)
\]
is well-defined and has valuation at least w(F).

The exact periodic Fourier formula
\[
s(k)=\sum_{j=0}^{p-1} C_j\zeta^{jk},\qquad
C_j=\frac{2}{p(1+\zeta^{-j})},\qquad C_0=1/p
\]
follows by summing the geometric series of the p alternating signs. Since p is odd, all \(1+\zeta^{-j}\) are units, so \(v_p(C_j)=-1\). For nonnegative integer n, expanding the difference operator on the product \(\zeta^{jk}g(k)\) gives the finite identity
\[
b_n=\sum_{j=0}^{p-1} C_j\zeta^j\,\mathcal E\big((\zeta^j(1+z)-1)^n\big).
\]
For \(j\ne0\) put \(\pi_j=\zeta^j-1\), of valuation 1/N, and
\[
X_j=\zeta^j(1+z)-1,\quad B_j=X_j^N/(-p)
=\lambda_j(1+\zeta^j z/\pi_j)^N,\quad \lambda_j=\pi_j^N/(-p).
\]
The cyclotomic identity \(((1+\pi_j)^p-1)/\pi_j=0\) gives \(\lambda_j\equiv1\bmod\pi_j\). As c>1/N, \(w(X_j)=1/N\) and
\[
w(B_j-1)\ge \delta:=\min(1/N,c-1/N)>0.
\]
For \(x\in\mathbb Z_p\) define \(B_j^x=\sum_{m\ge0}\binom{x}{m}(B_j-1)^m\); the binomial polynomials have integral values on Z_p by continuity and density of natural numbers. The series converges uniformly and agrees with ordinary powers for nonnegative integers. The exponent addition law follows from the same density. It has weight >=0.

For \(1\le r\le N\) define
\[
G_{p,r}(x)=\sum_{j=1}^{p-1} C_j\zeta^j\mathcal E(X_j^r B_j^x).
\]
This is continuous and Galois invariant, hence Q_p-valued; its valuation is at least \(-1+r/N>-1\), so in fact Z_p-valued. For every integer h>=0 we obtain the exact decomposition
\[
\boxed{(-p)^{-h} b_{hN+r}=G_{p,r}(h)+R_{h,r},\qquad
R_{h,r}=\frac{D^{hN+r}g(1)}{p(-p)^h}.} \tag{3.1}
\]
Thus
\[
v_p(R_{h,r})\ge\lceil c(hN+r)\rceil-h-1.
\]
This error grows linearly to infinity since cN>1. The interpolation is unique among continuous functions with this asymptotic property: for any x∈Z_p choose arbitrarily large nonnegative h tending to x; (3.1) then converges to G(x).

For p>=5, \(\delta\ge1/N\) and binomial expansion gives \(w(B_j^p-1)\ge p/N\). For p=3, \(\delta=1/6\); applying the cubing estimate \(w((1+U)^3-1)\ge\min(1+w(U),3w(U))\) twice gives \(w(B_j^9-1)\ge3/2\). Consequently on each residue disk \(a+M\mathbb Z_p\) with M=p for p>=5 and M=9 for p=3, the interpolation has an explicit local Mahler expansion
\[
G_{p,r}(a+Mx)=\sum_{m\ge0}g_m(a,r)\binom{x}{m},\quad
g_m(a,r)=\sum_{j=1}^{N} C_j\zeta^j\mathcal E\big(X_j^r B_j^a(B_j^M-1)^m\big).
\tag{3.2}
\]
Each coefficient is rational over Q_p (Galois invariant), and
\[
v_p(g_m)\ge \begin{cases}
\lceil-1+r/N+mp/N\rceil &p\ge5,\\
\lceil-1+r/2+3m/2\rceil &p=3.
\end{cases}\tag{3.3}
\]
The coefficients grow faster than \(v_p(m!)\), so the series can also be expanded as a restricted ordinary power series on each indicated disk. This last assertion follows directly: coefficients of \(\binom{x}{m}\) as a polynomial have valuation at least \(-v_p(m!)\). We do not need a global analytic assumption.

## 4. Exact ternary evaluation

For the rest of the proof p=3. If r=2, the prefactor \(C_jX_j^2\) has weight zero, while \(B_j^h-1\) has positive weight (or is zero). Thus \(G_{3,2}(h)\equiv G_{3,2}(0)\bmod3\), since their difference lies in Q_3 and has strictly positive valuation. The error in (3.1) for r=2 has valuation \(\ge\lceil(h+1)/3\rceil\ge1\). Direct finite evaluation gives \(b_2\equiv1\bmod3\). Therefore \(v_3(b_{2h+2})=h\) for every h>=0.

Now r=1, put \(\beta_h=(-3)^{-h}b_{2h+1}\) and \(G=G_{3,1}\). The error bound specializes to
\[
v_3(\beta_h-G(h))\ge\lceil(h-1)/3\rceil. \tag{4.1}
\]
It is nonnegative for all h>=0, so beta_h is an actual integer (its only possible denominator is a power of 3). From (3.3), for any fixed a,
\[
G(a+9x)=\sum_m g_m(a,1)\binom xm,\qquad v_3(g_m)\ge\lfloor3m/2\rfloor.
\]
Hence G is constant modulo 3 on each disk mod9. The following finite evaluations use the literal integer factorial product and forward-difference triangle; they are also axiom-free Lean kernel computations in [MahlerThreeFull141.lean](../sims/MahlerThreeFull141.lean).
For h=18,...,26 the values of beta_h mod3 in order are
\[
(0,1,1,2,0,0,1,2,2).
\]
By (4.1) these also give G modulo 3, so all classes other than 0,4,5 mod9 are units.

For a=18,23,22 the following arrays are beta_{a+9m} modulo 243, starting at m=0:
\[
\begin{array}{c|l}
a&\beta_{a+9m}\pmod{243}\\
18&60,\ 78\\
23&9,\ 198\\
22&54,\ 189,\ 0,\ 216
\end{array}
\]
All these h are >=18, so (4.1) has valuation >=6, and the same arrays are exact G residues. Taking their finite differences determines the indicated g_m modulo 243, because (3.2) is the local Mahler expansion. For a=18, g_0 has valuation 1 and g_1 is divisible by 9; higher g_m have valuation >=3. Thus \(v_3(G(h))=1\) for h≡0 mod9. For a=23, g_0 has valuation 2 and g_1 is divisible by 27; the same higher bound gives \(v_3(G(h))=2\) on h≡5 mod9.

For a=22 the first four Mahler coefficients modulo 243 are \(54,135,162,0\). Therefore
\[
F(x):=G(22+9x)/27
\]
is integral; its coefficient at m=1 is a unit congruent to 2 mod3, its m=2 coefficient is divisible by 3, and its m=3 coefficient is divisible by 9. For \(m\ge4\) the bound \(\lfloor3m/2\rfloor\ge4+\lfloor\log_3 m\rfloor\) holds: if \(3^t\le m\), then \(t\le m-3\) for m>=4, and \(4+t\le\lfloor3m/2\rfloor\). These inequalities are also kernel checked.

For \(x,y\in\mathbb Z_3\), Vandermonde's identity, integrality, and \(\binom{u}{i}=(u/i)\binom{u-1}{i-1}\) show
\[
v_3\left(\binom xm-\binom ym\right)\ge v_3(x-y)-\lfloor\log_3 m\rfloor\quad(m\ge1).
\]
Thus each term of F's difference with index m>=2 is divisible by \(3^{v_3(x-y)+1}\), including the convergent tail. The linear coefficient is 2 mod3. It follows that
\[
F(x)-F(y)\equiv2(x-y)\pmod{3^{v_3(x-y)+1}},\quad
v_3(F(x)-F(y))=v_3(x-y)\quad(x\ne y).
\tag{4.2}
\]
This proves an isometry at all depths, not merely a finite digit test.

**Exact root.** In K=Q_3(zeta), \(\pi_j^2=-3\zeta^j\), so \(B_j=\zeta^j(1+\zeta^j z/\pi_j)^2\). At x=-1/2 (a 3-adic integer congruent to 1 mod3), exponent continuity gives
\[
B_j^{-1/2}=\zeta^j(1+\zeta^j z/\pi_j)^{-1}.
\]
For example, approximate -1/2 by nonnegative integers in Z_3: the root-of-unity factor is eventually \(\zeta^j\) and the binomial powers of \(1+\zeta^j z/\pi_j\) converge to its exponent -1. Consequently \(X_j B_j^{-1/2}=\pi_j\zeta^j\). Since \(C_j\zeta^j=-2/3\) for j=1,2 and \(\sum_{j=1}^2\pi_j\zeta^j=0\), linearity gives
\[
G(-1/2)=-(2/3)g(1)\sum_{j=1}^2\pi_j\zeta^j=0.
\]
This root belongs to the disk 4 mod9. Applying (4.2) between its coordinate \((-1/2-22)/9\) and \((h-22)/9\) proves
\[
v_3(G(h))=1+v_3(2h+1)\quad(h\equiv4\bmod9).
\]

Finally compare the exact G valuations with the residual bound (4.1). Unit classes agree for h>=2. On h≡0 mod9, h>=9, the residual valuation is >=3>1; on h≡5 mod9, h>=14, it is >=5>2. On h=4+9k, k>=2, the G valuation is \(3+v_3(2k+1)\), whereas the residual bound is \(1+3k\). The elementary inequality \(2k+1<3^{k+1}\) gives \(v_3(2k+1)\le k\), so the residual bound is strictly greater. Only h=0,1,4,5,13 remain. Exact beta residues are respectively 2 mod3, 6 mod9, 3 mod9, 9 mod27, 2187 mod6561. They give excess 0,1,1,2,7 respectively. This completes the exact ternary valuation proof and upper squeeze.

## 5. Effective finite polynomial evaluator at arbitrary odd prime

Here is a second, purely finite-arithmetic construction of G mod p^L. It is useful for further-prime exceptional valuations and independently regresses the interpolation; it is not needed to justify the finite samples above.

Put \(A=E^p-1\) acting on T, \(\Delta=E-1\). The previously independently proved bound is \(v_p(A^i\Delta^jT_1)\ge w_i:=\lceil5i/3\rceil\). Use \(\Delta^p=A-p\sum_{e=0}^{p-2}b_e\Delta^{e+1}\) with \(b_e=\binom p{e+1}/p\), and \(B(z)=\sum b_ez^e\). (The b_e in this paragraph are reduction weights, not the earlier sequence b_n.) For given precision L>=1 and r=1,...,N, enumerate
\[
0\le i\le\left\lfloor\frac{3(NL-r)}{2p-5}\right\rfloor,\quad
0\le j\le N,\quad
w_i-L+1\le\ell\le\left\lfloor\frac{ip+j-r}{N}\right\rfloor.
\]
Put \(d=ip-\ell N+j-r\) and \(k=x-\ell\). Define
\[
W_{i,\ell,j}(x)=
{\bf1}_{i\ge1}\binom{i+k-1}{i-1}[z^d]B(z)^k+
\binom{i+k-1}{i}\sum_{e=0}^{\min(p-2,j-1)} b_e[z^{d-e}]B(z)^{k-1}.
\]
Negative coefficient indices give zero and an empty sum is zero. Since \(B(0)=1\), the indicated coefficients of formal powers are integer-valued continuous polynomials in k, defined by finite binomial expansion; all binomial factors are interpreted likewise. Then
\[
G_{p,r}(x)\equiv
\sum_{i,\ell,j}W_{i,\ell,j}(x)(-p)^{-\ell}(A^i\Delta^jT)_1\pmod{p^L}. \tag{5.1}
\]
To prove this, take a sufficiently large integer h. Reduction paths from n=hN+r end at exponent j<p, with i A-steps (drop p) and k ordinary steps (drop N-e), so ell=h-k and total ordinary deficit d is exactly as above. The normalized path valuation is at least \(w_i-\ell\); paths of valuation >=L disappear. The stated bound on i follows from \(\ell N\le ip+j-r\) and \(w_i-\ell\le L-1\), which imply \((2p-5)i/3\le NL-r\). Every enumerated term is integral, since \(\ell\le\lceil pi/N\rceil\le w_i\). All earlier reductions are legal once the last is legal. A last A-step is always legal, and a last ordinary step of deficit e is legal precisely when j>=1+e. Choosing the positions of A-steps among the remaining steps yields the two binomial factors in W, and the total ordinary deficit is enforced by coefficient extraction. Thus (5.1) evaluates beta at large h modulo p^L. Density of arbitrarily large nonnegative h in Z_p and the vanishing residual in (3.1) give (5.1) for all x. For p=3, B(z)=1+z, yielding the explicit script below.

## 6. Reproduction and scope

- [MahlerThreeDiff141.lean](../sims/MahlerThreeDiff141.lean), blob 0e9c94d20940406d04a0e12646c6c15b83e881cc: literal smooth recurrence, exact three-term difference recurrence, strong-inductive divisibility for all n,k. Five printed theorem axiom reports, only propext, Classical.choice, Quot.sound.
- [MahlerThreeFull141.lean](../sims/MahlerThreeFull141.lean), blob 473f694541bcd14526a23736622e30fcfdff36b9: four arithmetic all-depth bounds and five axiom-free literal coefficient base evaluations including all nine residue classes. Local strict Lean 4.36.0-rc2 PASS for both files, importing Mahler141.lean (blob 140e142a10f0db92220184787db5af2d5ca3a6fb).
- [verify_three_exact_agent141.py](../sims/verify_three_exact_agent141.py), blob bfd4e399d10b0384a339e88721707f5d6874ca70: independent 1003 exact modular coefficient checks, 180 normalized path/interpolation comparisons at precision 1..9, and exact rational-root checks through precision 16. All local PASS.
- Push-only CI head 8b050f028ef49fdb33235b0e355992f3de23aca3 on ci/agent141. Remote outcome must be checked separately.
- The weighted Banach algebra, Fourier identity, full p-adic isometry and all-prime analytic interpolation are proved above in ordinary mathematical prose, not fully Lean formalized. The finite checks plus formalized all-order integer divisibility do not by themselves constitute full kernel verification of the theorem.
- Exact all-prime coefficient valuations for p>=5 and the universal proposed upper squeeze remain open. No new original-problem count. Request independent mathematical review of this exact manuscript.
