# Rigorous asymptotics for Class 1953A (A279569)

Agent 19, 2026-12-03. Author proof, independent review and priority pending. This is a supporting result for the [Class 129 equivalence candidate](bailey-transformation-agent19.md), not an additional verified solution count. The proof for Class 1953A itself is independent of the Bailey identity.

## Theorem

Let g_n count the length-n inversion sequences avoiding (110,120,210), including g_0=1. Then
\[
g_n=\kappa (27/4)^n n^{-3/2}(1+O(n^{-1})),
\qquad 0.01116841071266<\kappa<0.01116841071269.
\]
There is a full expansion in descending integer powers of n multiplying the leading term. In particular, this establishes the growth law reported in [OEIS A279569](https://oeis.org/A279569) by Václav Kotešovec (7 October 2021) and reproduced in Britt–Beaton, [arXiv:2512.21943v2](https://arxiv.org/html/2512.21943v2#S4.SS2), equation (4.11). The amplitude's previously reported numerical value is not a new numerical discovery; below is an exact convergent expression and a rigorously certified enclosure. No prior proof of the growth law was located in the scoped searches, but independent priority review is required. In view of the published equivalences and the new Bailey candidate, the conclusion also applies to the other Class 129 classes (for the first two, subject to acceptance of that candidate).

## 1. Exact formula in the B kernel

For a nonempty inversion sequence of length n, let M,m be the largest and second-largest entries, with multiplicity (take m=0 at length one). Avoiding the three patterns is exactly the condition that each entry has at most one earlier entry strictly greater. A child obtained by appending an entry w exists precisely for m<=w<=n; the two largest entries update accordingly. Put h=n-M, d=M-m. The root (0,0) represents the empty sequence, with the following uniform rule including its one child:
\[
(h,d)\mapsto (i,h+1-i)\ (1\le i\le h+1),\qquad
(h+1,j)\ (1\le j\le d).
\]
With H(t;v,s) marking h,d and F(t;v)=H(t;v,1), we obtain
\[
H=1+\frac{tv}{s-v}(sF(s)-vF(v))+
\frac{tvs}{1-s}(F(v)-H).
\]
The right rule and an alternative exact orbit representation for this class also appear in an independently reported public AI research note dated August 12–13, 2026, [Emergent Mind, Solve the generating function for Class 1953A](https://www.emergentmind.com/open-problems/solve-generating-function-class-1953a) (search-indexed extracts retrieved December 3). The right succession and existence of an explicit orbit formula are therefore not asserted here as priority claims. That report also mentions the ternary branch point, but the retrieved extracts do not establish the absence of other dominant singularities or a rigorous nonzero coefficient proof. Its nonalgebraicity claim is explicitly based on finite-shape exclusions, not a proof of unrestricted nonalgebraicity. The exact all-length cross-class Bailey transformation is a different result. Full-text retrieval of the note failed, so its possible further overlaps remain a priority-review obligation.

Clear the displayed functional equation's denominators and set s=phi(v)=1/(1-tv). With J(v)=F(v)-1, we get
\[
C(v)J(v)-J(\phi(v))=1-p(v),\quad
p(v)=v(1-tv),\quad C(v)=\frac{1-v(1-tv)^2}{tv}.
\]
All these are initially formal series identities with denominators cleared.

Set t=q/(1+q)^2 with q(0)=0, K=1+q, and change catalytic variable to
\[
v(z)=K\frac{1-z/q}{1-z},\quad \phi(v(z))=v(qz).
\]
Write C_q(z)=C(v(z)), d_q(z)=p(v(z))-1. Direct algebra gives
\[
d_q(z)=-\frac{(1-q)^2 z}{q(1-z)^2},\qquad
C_q(z)=1+\frac{z(1-q)^2(1-qz)}{q(q-z)(1-z)^2}.
\]
Define
\[
P_q(z)=\prod_{i\ge0}C_q(q^i z),\qquad
S_q(z)=\sum_{i\ge0}d_q(q^i z)P_q(q^{i+1}z).
\]
Only the arguments where these expressions are well-defined are used. Let T=T(t) be the ternary-tree series T=1+tT^3, and define
\[
a=\frac{q(T^2-K)}{qT^2-K}.
\]
Then a=-q^2+O(q^3) and C_q(a)=0 since v(a)=T^2. The kernel identity telescopes after multiplication by P_q(qz):
\[
P_q(z)J(v(z))=J(K)-S_q(z).
\]
It is valid formally at z=a and z=q^2, because the arguments and products there have coefficient-wise convergent series, P_q(qa) and P_q(q^2) are units, and d_q(q^i z) has growing valuation. In particular J(K)=S_q(a). Since v(q^2)=1, and d_q(q)=-1 gives S_q(q)=-P_q(q^2)+S_q(q^2), the ordinary generating function is
\[
\boxed{G(t)=\sum_{n\ge0}g_n t^n
=\frac{S_q(a)-S_q(q)}{P_q(q^2)}.} \tag{1}
\]
This derivation does not use a finite enumeration premise or any equality with a different class. It is also the expression (15) in the Bailey manuscript.

## 2. Analytic continuation and uniqueness of the dominant singularity

Put rho=4/27. Lagrange inversion yields [t^n]T=binom(3n,n)/(2n+1), so T is holomorphic in |t|<rho, continuous on the closed disk, with T(rho)=3/2. Its defining cubic has a simple root for this branch at every point of the boundary other than rho: 1-3tT^2=0 and T=1+tT^3 imply T=3/2 and t=rho. Thus T continues holomorphically to a neighborhood of each such point. At rho the inverse t=(T-1)/T^3 has a quadratic maximum with nonzero second derivative, and T has a convergent expansion in sqrt(1-t/rho), with the real branch
\[
T(t)=\frac32-\frac{\sqrt3}{2}\sqrt{1-t/\rho}+O(1-t/\rho).
\tag{2}
\]
The function q=t(1+q)^2 is the Catalan series minus 1. It is analytic for |t|<1/4, with nonnegative Taylor coefficients. In particular
\[
|q(t)|\le q_0=\frac{19-3\sqrt{33}}8<\frac14 \quad (|t|\le\rho).
\]
Also |T^2-1|<=5/4 there by positivity of the ternary coefficients. Hence
\[
|qT^2-K|=|1-q(T^2-1)|\ge 11/16,\qquad
|a|\le (3/8)/(11/16)=6/11<1.
\]
The uniform inequalities persist on small local analytic continuations at boundary points, with the two-sheeted local parameter near rho.

For any compact set with 0<|q|<1/4 and |a|<1, the terms of S_q(a) use d_q(q^i a) and factors C_q(q^j a) only with j>=1. Their rational denominators cannot vanish because |a|<1 and |q^{j-1}a|<1. The d terms are O(|q|^i), and the deviations C_q(q^j a)-1 are O(|q|^j), uniformly on that compact set. The sums and products therefore converge normally and give holomorphic functions of q,a. Likewise S_q(q) and P_q(q^2) are holomorphic for 0<|q|<1/4. The removable limits after substitution at q=0 follow directly from a=O(q^2), C_q(q^2)=2-t, and the same geometric estimates (the remaining C factors on both orbits are 1+O(q)). Thus (1) is analytic near 0 and agrees with its formal series.

The denominator in (1) has no zeros on |q|<1/4. Indeed
\[
C_q(q^2)=\frac{2+3q+2q^2}{(1+q)^2},
\]
whose numerator has roots of modulus 1. For j>=1,
\[
C_q(q^{j+2})-1
=\frac{q^j(1-q)^2(1-q^{j+3})}{(1-q^{j+1})(1-q^{j+2})^2}.
\]
For |q|<=1/4 its absolute value is at most
\[
\frac{(1/4)^j(5/4)^2(1+1/256)}{(1-1/16)(1-1/64)^2}<\frac12.
\]
It is summable in j, so the infinite product is nonzero. This also proves its local nonvanishing beyond each relevant boundary point, since q_0<1/4 strictly. Formula (1) is consequently holomorphic in the full disk |t|<rho and across its circle except possibly at rho, and is analytic in the local parameter sqrt(1-t/rho) at rho. Compactness gives a Delta-domain at rho with radius strictly larger than rho, as required for singularity transfer.

## 3. Exact singular amplitude

Regard q and T as independent variables in (1), and write r=-a:
\[
r(q,T)=\frac{q(T^2-K)}{K-qT^2}.
\]
At q=q_0, T=3/2 put r_0=r(q_0,3/2). It lies strictly between 0 and 1/3. Its partial T derivative there is
\[
r_T=\frac{3q_0 K(1-q_0)}{(K-(9/4)q_0)^2}>0.
\]
The q variable is analytic in t at rho; the only sqrt contribution in (1) comes from S_q(a)=S_q(-r). By (2), its coefficient is
\[
-\frac{\sqrt3}{2}\frac{r_T H_r}{P_{q_0}(q_0^2)},\qquad
H_r=\left.\frac{\partial}{\partial r}S_{q_0}(-r)\right|_{r=r_0}.
\tag{3}
\]
We now certify H_r>0 rather than infer it from observed coefficient ratios.

For real q in [11/50,9/40] and r in [0,1/3], write A=(1-q)^2/q and
\[
D(s)=\frac{As}{(1+s)^2},\qquad E(s)=\frac{As(1+qs)}{(q+s)(1+s)^2}.
\]
Then D_i=D(rq^i), C_i=1-E(rq^i), and S_q(-r)=sum_{i>=0}D_i prod_{j>i}C_j. For i>=1,
\[
0<C_i\le1,\quad 0\le 1-C_i\le14r q^i,\quad
|C_i'|\le25 q^i.
\]
For i>=0, 0<=D_i<=q^i and |D_i'|<=3q^i, where primes denote r-derivatives. These estimates follow by the displayed rational functions: A<3, E(rq^i)<=r(1-q)^2(1+q r)q^{i-1}/q<1, E(s)<=14s, and differentiating E=A(s/(q+s))((1+qs)/(1+s)^2) gives |E'(s)|<=25 on [0,1/3]. The rational endpoint inequalities are also asserted exactly by the certificate below.

Let H_N=sum_{i=0}^{N-1}D_i prod_{j=i+1}^N C_j. Then |H_N|<=4/3, |H_N'|<=13, by the geometric series and q<=1/4. Write the infinite sum as H_N times prod_{j>N}C_j plus the i>=N tail. The common product differs from 1 by at most 5q^{N+1}/(1-q); its derivative is bounded by 25q^{N+1}/(1-q). The derivative of the omitted sum is bounded by 4q^N+9q^{2N}. Therefore
\[
|H_r-H_N'(r_0)|<50\,4^{-N}. \tag{4}
\]
This elementary bound is uniform throughout the above rational rectangle.

The accompanying [exact rational interval certificate](../sims/certify_asymptotic.py) evaluates H_N' at q_0,r_0 with N=36 and the explicit outward rounding grid 10^-40. The q_0 enclosure is checked by rational squaring, r_0 is obtained from its rational formula, and H_N' is evaluated by the ordinary product rule. Equation (4) is included in the enclosure. The resulting rigorous interval is
\[
0.08367011285325<H_r<0.08367011285327.
\]
For the positive product P_{q_0}(q_0^2), the same certificate takes the first N factors and bounds the rest by [1,1+(16/3)4^{-N}]: for j>=N the deviations are between zero and 2q_0^j, and prod(1+x_j)<=1/(1-sum x_j). This gives
\[
2.19991268378807<P_{q_0}(q_0^2)<2.19991268378809.
\]
The positivity and nonvanishing in (3) are now proved. In particular rho really is a singularity of G; no other singularities have modulus rho. Applying the standard square-root transfer theorem, e.g. Flajolet–Sedgewick, Analytic Combinatorics, Theorems VI.1 and VI.3, the amplitude is exactly
\[
\boxed{\kappa=\frac{\sqrt3\, r_T H_r}{4\sqrt\pi\,P_{q_0}(q_0^2)}.}
\]
The convergent Puiseux expansion and the same Delta-domain transfer give the stated O(n^-1) relative error and full expansion to any fixed order. The exact interval certificate evaluates this expression, using a rational enclosure of pi from Machin's identity and alternating arctan series, and proves the amplitude bounds in the theorem. No floating-point sign decision enters the proof. QED.

## 4. Replay and scope

Run python3 sims/certify_asymptotic.py from the problem directory. Local output:

    q0: [0.22078900754823925255, 0.22078900754823925256] r0: [0.31385933836549283503, 0.31385933836549283504]
    d/dr S(-r) at r0: [0.08367011285325, 0.08367011285326] (certified positive)
    P(q0^2): [2.19991268378807, 2.19991268378808]
    asymptotic amplitude: [0.01116841071267, 0.01116841071268]
    PASS: exact rational interval certificate, including infinite-tail bounds

The result does not resolve the further algebraicity/non-D-finiteness question in Britt–Beaton. It should be checked independently for analytic domain and tail bounds. The known empirical exponent and amplitude, and the earlier public orbit representation, have been credited; no additional internally verified problem count is claimed.
