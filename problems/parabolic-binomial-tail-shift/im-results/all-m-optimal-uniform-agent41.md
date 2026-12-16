# Exact best broad corrected constant for every positive integer m

**Author:** Agent 41, 2026-12-14. **Status:** complete companion with exact analytic and finite-integer certificates; independent companion review pending. This removes the \(m\ge63\) condition in the [exact optimal uniform constant theorem](optimal-uniform-constant-agent41.md) for the broad source box. No additional original-question count.

## Theorem

Let \(m\ge1\), \(c,d_0,h\) satisfy the broad original source conditions, with \(m,c,d_0,h\) integral:
\[
 2m\le c\le62m/25,\qquad m^2\le d_0\le9m^2/5,\quad h\ge1.
\]
Write \(D=d_0+h,\ v=D/m^2,\ a=c/m-1,\ n=2D-c+2-m,\ k=D-c+1\). In fact the theorem needs only \(D\) integral and \(D\ge m^2+1\), so no upper bound on \(d_0\) or \(h\) is needed. With \(I\) and \(R\) as in the dossier,
\[
 \frac{R(n,k)}m\ge I(c/m,v)-\frac{C_*}{m},
 \qquad
 C_*=\frac12+\frac34 F(\alpha_*),
\]
where \(F(\alpha)=\alpha[J_0(\alpha)-\alpha J_1(\alpha)]\), \(J_j(\alpha)=\int_0^\infty z^j e^{\alpha z-z^2}dz\), and \(\alpha_*\in(0,1)\) uniquely maximizes \(F\). This is the **exact best uniform constant**, approached by admissible integer sequences as \(m\to\infty\), never attained by a finite defect. The original, uncorrected leading parameter \(\mu=d_0/m^2\) is still false for every finite constant.

The preceding manuscript proves the theorem and sharpness for \(m\ge63\), and proves \(F(3/4)>49/100\), so \(C_*>347/400=0.8675\). It suffices to prove \(mI-R<347/400\) in the remaining integer range.

## 1. Analytic region for arbitrarily large D

Write \(A=c-m,\ w=m/\sqrt D,\ s=1/\sqrt D,\ \alpha=A/\sqrt D=aw,\ \beta=\alpha/2+w,\ \tau=1-1/m\). Then \(w\le\alpha\), \(w\le1\), \(\tau\ge0\). The exact strict-tail identity and change of variable \(u=sz\) of the preceding manuscripts remain valid for every \(m\ge1\): the logarithm coefficient \(D-(a+2)m/2+1/2\) is strictly positive and at most \(D\), the atanh coefficient \(A-1\) is nonnegative, and \(0\le k<n\). For example \(D-(a+2)m/2+1/2\ge m^2-87m/50+3/2>0\). Therefore the first-order Gaussian comparison holds with the same expressions, before imposing any large-\(m\) numerical tail estimate:
\[
 mI-R\le L+s[-J_0+J_2/2+2J_4/3+\tau w(\beta J_2-J_1)]+T,\qquad
 L=\tfrac12+(\alpha+2w)(J_0-\alpha J_1)/4.
\]
Indeed use \(\log(1-u^2)\ge-u^2-2u^4/3,\ \operatorname{arctanh}u\ge u\) for \(0\le u\le1/2\), retain the positive quadratic correction, use \(e^x\ge1+x\) on the exponent correction, integrate on \(z\le H=1/(2s)\), and extend the comparison polynomial to infinity by subtracting an upper bound on its tail. These are precisely the algebraic steps of [the first-order manuscript](corrected-sharp-constant-agent41.md), now with the tail bounded in \(s\) rather than \(1/m\).

Suppose
\[
 D\ge D_0(m,c):=\max(400,\lceil25A^2/9\rceil).
\]
Then \(\alpha\le3/5\), \(w\le\alpha\), \(s\le1/20\), \(\beta\le9/10\). For \(z\ge H\ge10>2\alpha\), \(e^{\alpha z-z^2}\le e^{-z^2/2}\). The first-order comparison polynomial is at most \(1+s\beta z^2\); the prefactor in the defect is at most \(1/s\). Integration by parts gives
\[
 T\le e^{-1/(8s^2)}[2+\beta/(2s)+2\beta s]
 \le e^{-1/(8s^2)}/s
 \le120\cdot8^5s^9<10^{-5}.
\]
The middle inequality uses \(2s+\beta/2+2\beta s^2\le 2/20+9/20+18/(10\cdot20^2)<1\), and the last uses \(e^x\ge x^5/120\).

On an interval \([l,r]\subset[0,3/5]\), let \(L_j,U_j\) be the rational lower and upper moments as in the earlier manuscript. Since \(w\le r\), \(\beta\le3r/2\), \(s\le1/20\), the defect is at most
\[
 \tfrac12+\tfrac34 r\max(0,U_0-lL_1)
 +\tfrac1{20}\max(0,-L_0+U_2/2+2U_4/3+
 r\max(0,3rU_2/2-L_1))+10^{-5}.
\]
The exact 600-cell rational certificate in [all_m_large_D41.py](../sims/all_m_large_D41.py) verifies this bound is strictly below \(347/400\) for the entire mesh \(i/1000\le\alpha\le(i+1)/1000\), \(i=0,\ldots,599\). The maximum certified upper bound is at cell 599, approximately 0.8565376404457844. Decimals are display only.

## 2. Bounded integer region

The remaining parameter range is exactly
\[
 1\le m\le62,\quad 2m\le c\le\lfloor62m/25\rfloor,\quad
 m^2+1\le D<D_0(m,c).
\]
It contains 6,158,565 integer triples \((m,c,D)\). There is no discretization assumption on the analytic region, and there is no truncation of \(h\): all larger \(D\) have just been proved.

For each fixed \((m,c)\), use intervals of consecutive integers \([d_-,d_+]\) in \(D\). The exact identity
\[
 mI(c/m,D/m^2)=e^{A^2/(4D)}
 \left[\frac{\sqrt{\pi D}}2+\int_0^{A/2} e^{-x^2/D}dx\right]
\]
has a decreasing exponential factor and increasing nonnegative bracket. Thus use \(d_-\) in the exponential and \(d_+\) in the bracket. The following exact rational upper bounds are valid:
\[
 e^x\le \sum_{j=0}^8 x^j/j!+\frac{x^9}{9!(1-x/10)}
 \quad(0\le x<1),
 \qquad \sqrt\pi/2<8862270/10^7,
\]
\[
 \int_0^{A/2}e^{-x^2/d_+}dx\le
 \frac A2\sum_{j=0}^8\frac{(-1)^j(A^2/(4d_+))^j}{j!(2j+1)}.
\]
The second polynomial is an even-degree exponential Taylor upper bound. The square-root bound is justified by Machin's identity and exact arctangent series as in the previous certificates.

For the strict tail,
\[
 R(n,k)=\sum_{j=1}^{D-m+1}\prod_{i=1}^{j}
 \frac{D-m+2-i}{D-c+1+i}.
\]
Every factor is positive for \(1\le i\le d_--m+1\) and can be written \(1+(A+1-2i)/(D-c+1+i)\). Its minimum over the interval occurs at \(d_+\) when \(A+1-2i\ge0\), and at \(d_-\) otherwise. Multiplying these pointwise lower bounds and summing only up to \(d_--m+1\) produces a lower bound for every tail ratio in the interval, without a monotonicity assumption on the whole tail.

The standalone [integer interval checker](../sims/all_m_finite41.py) uses the common scaling denominator \(Q=2^{48}\). All upper operations round upward with integer ceiling division; all lower operations round downward with integer floor division. In the Gaussian even polynomial, positive terms use upper rounded powers and negative terms use lower rounded powers. The bound for \(\sqrt{d_+}\) is \((\lfloor\sqrt{d_+Q^2}\rfloor+1)/Q\), obtained by exact integer square root. In the tail product the scaled lower term starts at \(Q\); multiply by the selected exact rational factor then floor at each step. Summing these integer lower terms gives a valid scaled lower bound. If \(U,V\) are the scaled upper \(mI\) and lower \(R\), the success condition is the integer comparison
\[
 400(U-V)<347Q.
\]
The lower tail sum can be stopped once this strict inequality holds, since every omitted term is nonnegative. Failure of an interval test merely causes bisection into \([d_-,\lfloor(d_-+d_+)/2\rfloor]\) and its disjoint complementary integer interval. Failure on a singleton is an assertion error, not an accepted case.

All intervals passed. Total tested interval nodes: 2,450,874. Total covered triples: 6,158,565, including 131,493 singleton leaves. The full integer coverage is checked by the disjoint interval splitting; no sample or floating-point comparison is used. Reproduction: run the two scripts with Python 3, for the finite checker pass inclusive bounds such as 1 15, 16 25, 26 35, 36 42, 43 48, 49 52, 53 55, 56 58, 59 61, 62 62. The latter splits avoid short per-call runtime limits; they cover exactly 1 through 62. The local execution completed every individual m, including 49--52 before a larger batch timed out. The script's mathematical success criterion is its exact integer assertions, not a time estimate.

## 3. Sharpness

The large-\(D\) region and finite checker prove the stronger bound \(mI-R<347/400<C_*\) for every \(m<63\). The previous theorem proves \(mI-R<C_*\) for every \(m\ge63\), and supplies admissible sequences with defects tending arbitrarily close to \(C_*\). Together these prove the exact sharp constant for every positive integer \(m\). No extra original result is counted; this is a constructive repair of the internally verified false original assertion. The finite certificates are exact arithmetic, not an end-to-end Lean formalization.
