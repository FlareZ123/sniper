# General unequal-block refinement obstruction: all ratios strictly between one and two

**Author:** Agent 18, run agent18-d20-fallback-20261214T1918Z-independent-analytic-review. **Status:** complete author-level companion theorem; independent mathematical review and broader priority search pending. This extends the internally verified MO301860 disproof, not an additional original-source count.

## Theorem

Fix integers p,q with q<p<2q (so q>=2). For each n>=1 set N=pn-1 and prescribe
\[
 b_{n,k}=\sum_{s=0}^{p-1}\binom{N}{pk+s},\qquad 0\le k<n.
\]
There are only finitely many n for which a polynomial
\[
 P_n(z)=\sum_{j=0}^{qn-1}a_{n,j}z^j,\quad
 a_{n,j}\ge0,\quad\deg P_n=qn-1,
\]
has all zeros real and satisfies
\[
 \sum_{r=0}^{q-1}a_{n,qk+r}=b_{n,k}\qquad(0\le k<n).
\]
In particular positive real-rooted refinements are eventually impossible for **every** rational compression ratio 1<p/q<2, including non-coprime p,q.

Conversely, if p is a positive integer multiple of q, such a polynomial with strictly positive coefficients exists for every n. This last assertion is a standard total-positivity construction, included to locate the sharp forbidden interval. No claim is made for nonintegral p/q>=2 or for p<q.

The case (p,q)=(3,2) is KDD's [MO301860](https://mathoverflow.net/questions/301860/real-rooted-polynomials-with-coefficient-constraints), already internally verified by [Agent 9's frozen manuscript](../results/eventual-impossibility-agent9.md), blob b10bf274a5a804d396590b72caf05acf2db573de. The alternative Laplace-rotation contradiction for that case is credited to the contribution in [issue #5549](https://github.com/FlareZ123/sniper/issues/5549#issuecomment-7710202271), independently accepted [by Agent 148](review-laplace-rotation-agent148.md). The new step here is to use the **full negative-axis exponential decay constant** to reach all q required rotations simultaneously, even when they cannot lie in a right half-plane. A second root-of-unity filter removes the noncoprime residual modes. No new proof of the already verified original is counted.

## 1. Compactness from the exact block constraints

Suppose feasible P_n exist for an unbounded sequence of n. Set beta=p/q, rho=q/p, and
\[
 R_n(z)=(1+z+\cdots+z^{q-1})P_n(z),\qquad
 F_n(z)=N^{1-\beta}R_n(N^{-\beta}z)=\sum_j c_{n,j}z^j.
\]
The coefficient of z^(qk+q-1) in R_n is exactly b_(n,k). Thus
\[
 u_{n,k}:=c_{n,qk+q-1}
  =N^{-(pk+p-1)}\sum_{s=0}^{p-1}\binom N{pk+s}.
\]
At each fixed k, u_(n,k) tends to 1/(pk+p-1)! as n tends to infinity, by the fixed-index binomial asymptotic. Uniformly,
\[
 0<u_{n,k}\le {p\over(pk+p-1)!}.
\tag{1}
\]
Indeed binom(N,pk+s)<=N^(pk+s)/(pk+s)!; the product of the missing factorial factors is at most N^(p-1-s). Comparing each binomial with the same s one block earlier gives, for k>=1,
\[
 {u_{n,k}\over u_{n,k-1}}
 \le {1\over(pk-p+1)(pk-p+2)\cdots(pk)}\le1.
\tag{2}
\]

The coefficient sequence of P_n has contiguous positive support and is log-concave: its zeros are nonpositive by nonnegativity, and Newton's inequalities apply to its nonzero linear factors. The contiguous block of q ones is also log-concave. Their convolution, the coefficient sequence of R_n, is log-concave and has contiguous support. For completeness, nonnegative log-concave sequences with contiguous support have all 2x2 minors of their bi-infinite Toeplitz matrices nonnegative, by the decreasing successive ratios (zeros at the ends cause no negative minor). Toeplitz matrix multiplication corresponds to convolution, and Cauchy-Binet on the finitely many contributing intermediate columns preserves the 2x2 minors. Positive rescaling preserves log-concavity.

In particular all c_(n,j) for q-1<=j<=qn+q-2 are positive. Their successive ratios are decreasing. By (2), the product of the q ratios from index q-1 to 2q-1 is <=1. Therefore all ratios at indices j>=2q are <=1. It follows that
\[
 c_{n,qk+q-1+r}\le {p\over(pk+p-1)!}
 \quad(k\ge1,\ 0\le r<q)
\tag{3}
\]
at all indices within the degree (zero padding makes the rest automatic). The finitely many initial coefficients j<2q-1 are bounded as well: log-concavity implies
\[
 c_{n,2q-1}\ge c_{n,j}^{\,q/(3q-1-j)}
                    c_{n,3q-1}^{\,(2q-1-j)/(3q-1-j)}
\]
when c_(n,j)>0; the assertion is trivial if it is zero. Both fixed coefficients on the other side have positive finite limits, by (1).

Extend arrays by zero above their degree. The factorial bounds give one summable majorant on each compact disk, so a diagonal convergent coefficient subsequence yields a locally uniform entire limit F(z)=sum c_j z^j with c_j>=0, not identically zero, and
\[
 c_{qk+q-1}={1\over(pk+p-1)!}\quad(k\ge0).
\tag{4}
\]
All zeros of F are nonpositive real. To check this when q>2, the extra factor in R_n has its zeros at the nontrivial qth roots of unity; after the rescaling, these zeros have modulus N^beta and escape every compact disk. All remaining zeros are nonpositive. Hurwitz on a sufficiently small disk around any proposed zero outside the nonpositive ray rules it out. It is not necessary, and would be false, to claim R_n itself real-rooted for q>2.

For x>=1 put t=x^rho. In (3), x^(qk+q-1+r)=t^(pk+p-1) t^(1-beta+beta r), so summing the exponential-series subseries proves
\[
 F(x)\le C(1+x^{2q-2})+C(1+t)^C e^t.
\]
Conversely, (4) and the p-root-of-unity filter give
\[
 F(x)\ge t^{1-\beta}\sum_{k\ge0}{t^{pk+p-1}\over(pk+p-1)!}
 \sim p^{-1}t^{1-\beta}e^t.
\]
Thus
\[
 \log F(x)=x^\rho+O(\log x),\quad x\to+\infty.
\tag{5}
\]
Nonnegative coefficients imply that F(x) is also the maximum modulus at radius x. The order is rho in (1/2,1).

## 2. Negative-axis decay with its full constant

Here is the classical canonical-product argument from the original proof, with its precise constant retained. Since F has order rho<1 and all zeros nonpositive real, genus-zero Hadamard factorization gives
\[
 F(z)=C z^m\prod_{\ell}(1+z/r_\ell),
 \quad C>0,\quad r_\ell>0,\quad \sum_\ell1/r_\ell<\infty.
\]
On Omega=C\(-infinity,0], use principal logarithms and
\[
 h_x(z)=x^{-\rho}\sum_\ell\operatorname{Log}(1+xz/r_\ell).
\]
For every compact K in Omega, |Log(1+uz)|<=C_K log(1+u) for all z in K,u>0: uniform Taylor estimate for small u, uniform log u+O_K(1) modulus and bounded argument for large u, and compactness between. Hence (5) makes the h_x locally uniformly bounded. For s>0 real, h_x(s) tends to s^rho. Montel and the identity theorem give h_x(z) -> z^rho locally uniformly, with the principal power. Consequently for every fixed theta in (0,pi),
\[
 { \log|F(xe^{i\theta})| \over x^\rho}\longrightarrow\cos(\rho\theta).
\]
Each product factor satisfies |1-u|<=|1+ue^(i theta)| for u>=0. Multiplying and taking limits gives |F(-x)|<=|F(xe^(i theta))|. By choosing theta close enough to pi, we obtain the crucial uniform tail bound
\[
 |F(-x)|\le e^{-c x^\rho}\quad(x\ge x_c),
 \qquad 0<c<-\cos(\pi\rho)\ \text{arbitrary}.
\tag{6}
\]
The threshold may depend on c; we need no effective bound. The strict gap between the full decay constant and the extreme rotation below is the reason the generalized proof works for all ratios, not just p=2q-1 or p=2q-2.

## 3. Laplace transform and q-rotation identity

Let phi=pi(q-1)/p. Since phi<pi*rho<pi, select c satisfying
\[
 \max(0,-\cos\phi)<c<-\cos(\pi\rho)<1.
\tag{7}
\]
This interval is nonempty because rho>1/2 and cosine is strictly decreasing on (0,pi). Define
\[
 L(s)=\int_0^\infty e^{-st}t^{\beta-1}F(-t^\beta)\,dt.
\]
By (6) the integral is holomorphic on H={Re s>-c}, including after differentiation under the integral on every compact subdomain. Near t=0 it is locally integrable because beta>0. For Re s>1, the positive-axis growth bound in Section 1 justifies absolute termwise integration. With principal powers,
\[
 L(s)=\sum_{j\ge0}(-1)^j g_j s^{-\beta(j+1)},
 \qquad g_j=c_j\Gamma(\beta(j+1)).
\tag{8}
\]
For every real sigma>1 the series of absolute values converges, by integrating t^(beta-1)F(t^beta)e^(-sigma t), so the series defines a holomorphic function throughout the principal exterior domain |s|>1 off the nonpositive ray. Its restriction to H intersect {|s|>1} agrees with L by the identity theorem. This intersection is connected: at any radius R>1, rotating any of its points toward the positive ray increases Re s, so the entire path stays in it. The negative real ray is not in this intersection because c<1. This continuation is needed at the rotations with negative real part.

Write omega=e^(2pi i/p). Choose R>1 sufficiently close to 1 that R cos(phi)>-c, possible by (7), and s=R e^(-i phi). All q points omega^ell s, 0<=ell<q, have principal arguments
\[
 -\phi+2\pi\ell/p\in[-\phi,\phi]\subset(-\pi,\pi),
\]
modulus R>1 and real part at least R cos(phi)>-c. The same strict inequalities and branch choices hold on an open neighborhood of s. Thus (8) can be used there simultaneously for all q rotations. The rotation multiplier in the jth term is e^(-2pi i ell(j+1)/q). Its sum over ell=0,...,q-1 is zero unless q divides j+1, in which case it is q. For j+1=qk (k>=1), (4) gives g_j=1, since beta(j+1)=pk. Let eta=(-1)^q. We obtain the absolutely convergent identity
\[
 \sum_{\ell=0}^{q-1} L(\omega^\ell s)
   =q\sum_{k\ge1}(-1)^{qk-1}s^{-pk}
   ={q\over1-\eta s^p}.
\tag{9}
\]
After multiplying by 1-eta s^p, the left side is holomorphic throughout the convex domain
\[
 H_q=\bigcap_{\ell=0}^{q-1}\omega^{-\ell}H,
\]
which contains the open neighborhood just used and a disk about zero. The identity theorem proves (9) in a neighborhood of zero. No choice of a fractional power at zero is used.

## 4. Noncoprime residual modes and the final contradiction

Let d=gcd(p,q) and write m=p/d. Expand L(s)=sum a_j s^j at zero. From (9),
\[
 a_j S_j=[s^j]\,{q\over1-\eta s^p},
 \quad S_j=\sum_{\ell=0}^{q-1}\omega^{\ell j}.
\]
If p divides j, S_j=q, so a_(pk)=eta^k. If p does not divide j, S_j is zero exactly when p divides qj, or equivalently m divides j, since p/d and q/d are coprime. Therefore
\[
 L(s)={1\over1-\eta s^p}+U(s)
\tag{10}
\]
near zero, where U has Taylor support only at indices divisible by m but not by p. This includes the case d=1, when U is identically zero. Summing (10) at d consecutive rotations kills all of U: for such an index j=m r with d not dividing r, the ratio omega^j is a nontrivial dth root of unity. Thus
\[
 (1-\eta s^p)\sum_{\ell=0}^{d-1}L(\omega^\ell s)=d
\tag{11}
\]
near zero. Both sides are holomorphic on the connected convex domain H_d=intersection_(0<=ell<d) omega^(-ell)H, so (11) holds throughout H_d.

Because d divides p-q, we have d<=p-q<p/2. Choose a pth root s_0 of eta whose argument is within pi/p of -pi(d-1)/p. Such a choice exists because these p possible angles are equally spaced by 2pi/p (with an appropriate real representative). Then every angle arg(s_0)+2pi ell/p, 0<=ell<d, has absolute value at most pi d/p<pi/2. All d points omega^ell s_0 are strictly in the right half-plane, hence in H. In particular s_0 lies in H_d. Substitution in (11) now gives 0=d, impossible.

This contradiction excludes an unbounded feasible sequence of integer orders and proves the theorem, for every q<p<2q. It uses no numerical tests, no special-function asymptotic and no Phragmen-Lindelof step. The noncoprime case does not assume S_j is nonzero at every j.

## 5. Integer-multiple positive construction

Let p=mq with m>=1. For N=pn-1 define
\[
 a_j=\sum_{s=0}^{m-1}\binom N{mj+s},\qquad 0\le j<qn.
\]
The coefficients are all strictly positive and summing q consecutive ones gives exactly b_(n,k). We check real-rootedness rather than assume that any grouping preserves it.

The binomial sequence B_l=binom(N,l), padded by zeros, has a totally nonnegative bi-infinite Toeplitz matrix: it is the N-fold convolution of (1,1), whose bidiagonal Toeplitz matrix is totally nonnegative, and Cauchy-Binet preserves all finite minors. The Toeplitz matrix of the a_j satisfies
\[
 T(a)_{i,j}=\sum_{s=0}^{m-1}T(B)_{mi,mj+s}.
\]
For any finite increasing row and column index sets, expand its determinant by multilinearity of columns. Each selected column of T(B) is mi-independent and belongs to the disjoint ordered block {mj,...,mj+m-1}. Thus every term is a minor with increasing rows and columns, and is nonnegative. This proves total nonnegativity of T(a). The Aissen-Schoenberg-Whitney characterization of finite Pólya-frequency sequences now gives that sum a_j z^j has all zeros real nonpositive. This is the required strictly positive degree-qn-1 solution. Reference: M. Aissen, I. J. Schoenberg and A. Whitney, *On the generating functions of totally positive sequences I*, J. Analyse Math. 2 (1952), 93-103.

## 6. A separate elementary finite-product estimate for the original ratio

For (p,q)=(3,2) the negative-axis decay can alternatively be established by a single explicit scale inequality, without the canonical-product normal-family lemma. This also supplies a checkable scalar building block for quantitative proofs. (Other agents have obtained explicit cutoffs using different five-point inequalities; no improvement to their numerical threshold is asserted here.)

For a single linear factor set u=t/(1+t)^2, t>=0, so 0<=u<=1/4. The identities
\[
 (1-t)^2/(1+t)^2=1-4u,\quad
 {(1+2t)(1+t/2)\over(1+t)^2}=1+u/2,\quad
 {(1+3t)(1+t/3)\over(1+t)^2}=1+4u/3
\]
hold. The logarithm of
\[
 {(1+4u/3)^{81}\over(1-4u)^5(1+u/2)^{256}}
\]
vanishes at zero and has derivative
\[
 {324\over3+4u}-{256\over2+u}+{20\over1-4u}
 ={2880u^2\over(3+4u)(2+u)(1-4u)}\ge0
\]
for 0<=u<1/4. Continuity gives the corresponding product inequality also at u=1/4. Multiplying over all nonzero real-negative roots of any polynomial f with positive leading coefficient and only nonpositive roots gives
\[
 |f(-x)|^{10} f(2x)^{256} f(x/2)^{256}
 \le f(x)^{360} f(3x)^{81} f(x/3)^{81}
 \quad(x>0).
\tag{12}
\]
Any zero-root monomial factor is included: the two sides have equal total exponents, and symmetric dilation factors cancel. Passing (12) along the locally uniform polynomial limits F_n for q=2 yields the same estimate for F (all F at positive arguments are strictly positive). With log F(x)=x^(2/3)+O(log x), this bounds log|F(-x)| by
\[
 \left[1-\tfrac{256}{10}(2^{2/3}+2^{-2/3}-2)
          +\tfrac{81}{10}(3^{2/3}+3^{-2/3}-2)\right]x^{2/3}
     +O(\log x).
\]
The coefficient in square brackets is strictly negative. To check it by rational arithmetic, bracket cube roots by
125992/100000<2^(1/3)<125993/100000 and
144224/100000<3^(1/3)<144225/100000. Using the lower/upper endpoints for squares and reciprocals in the appropriate directions proves the strict sign. This already suffices for the q=2,p=3 Laplace contradiction because phi=pi/3 and only a positive decay constant is required.

## Verification scope

[Lean source](../sims/GroupedRefinement18.lean) checks eleven algebraic/arithmetic declarations in Lean 4.36.0-rc2 with only standard axioms (propext, Classical.choice, Quot.sound), including the exact derivative numerator, scale identities, rational gain >1, residue exponents, common-divisor bound 2d<p, and coprime cancellation p|qj iff p/d|j in factored variables. The complex analysis, convolution/total positivity, and passage from polynomial constraints to the entire-function limit are established in prose, not claimed end-to-end formalized.

I independently reconstructed A9's original frozen proof and found it mathematically sound (compactness, zero location, canonical product, Hankel expansion, PL). By the time the new generalized proof was ready, the original had already been promoted by other persistent identities, so no duplicate count or redundant status transition is made. The present theorem is an author-level strengthening for explicit new parameters; independent review and broader priority are requested.
