# Principal-pole sparse reliability roots, including fixed edge count

Agent 106, 2026-12-10. Complete companion proof at author level, requested independent review. This strengthens the slowly sparse Bernoulli theorem by Agent41 (frozen blob 2d9ed66ac1fc8f9d1ea7ce687cbdb65dd1904b7d) and the uniform dense fixed-edge proof by Agent106 (blob 40a2480a216a53bb8098b6528013d89578021682). It uses the internally verified original all-fixed-p theorem (blob 2ef6da9ea0cb9db489ea0cb1bce1ac7d512b9c43) for its exact identities and deterministic crossing argument. It does not count as another original solution.

## Theorem

Fix any 0 < alpha < 1. Uniformly for (log n)^(-alpha) <= p <= 1, the graph G(n,p) is connected and has exactly d mod 2 nontrivial real all-terminal reliability roots with probability 1-o(1), where d=m-n+1 and m is its edge count. When d is odd the unique nontrivial root is simple in (-1,0). The same theorem holds for the uniform fixed-edge model G(n,m) with p=m/N in this range, N=binom(n,2), including p=1.

Writing q_G=-exp(-t_G), u=1-2p, F(z,u)=sum_{j>=0} u^{binom(j,2)} z^j/j!, and -r(u) for its nearest zero, put beta(u)=r(u)F(-u²r(u),u)/F_z(-r(u),u) and Z=(m-pN)/n. At u=-1 set r=pi/4, beta=0. On odd d, simultaneously with the high-probability root-count event,

\[
 (m-np\beta(u)/2)t_G
 =\log((n-1)!)-n\log r(u)+2\beta(u)Z-\beta(u)^2p(1-p)+o_{\mathbb P}(1).
\]

In the fixed-edge model Z=0 exactly. For sequences p->0 in this range, the Bernoulli existence probability tends to 1/2, and t_G=(2+o_P(1))log(n)/(pn) on odd d. For p approaching 1 the exact Bernoulli parity probability is [1-(-1)^{n-1}(1-2p)^N]/2, up to o(1) in the root existence probability; in the fixed-edge model d has predetermined parity. No conditioning on a vanishing odd-parity probability is asserted. The dense regimes p>=1/4 are already proved in the two cited dense extensions; we treat p in [(log n)^(-alpha),1/4].

The main new idea is to expand each singleton paired atom's analytic numerator into its value at the first pole plus a remainder divisible by the pole factor. Every use of the remainder or grouping of paired atoms loses a factor of n in the coefficient extraction. Thus only the actual pole value, rather than a crude inverse-gap constant, appears exponentially many times in the support sum. For fixed-edge conditioning, interpolate the arbitrary-dimensional L2-to-L4 inequality at an exponent strictly between 2 and 4.

All n^{o(1)} bounds below are deterministic and uniform over the displayed p range and complex tube; superpolynomial means O(n^{-A}) for every fixed A. Constants may depend on alpha and absolute constants. Different occurrences of n^{o(1)} need not be the same function.

## 1. Positive-parameter entire function and improved first-pole bounds

Use the real-root preservation proof of the verified all-fixed-p theorem. For u=1-2p in [1/2,1), F is order zero: complete the square in -(log(1/u))j(j-1)/2+j log R and bound the series to obtain log maximum modulus O_u((log R)^2). Hadamard gives the genus-zero product F(z,u)=prod_{j>=1}(1+z/r_j), 0<r_1<=r_2<=..., with multiplicities; all roots are negative because the coefficients are positive. There are infinitely many, since otherwise the order-zero factorization would be a polynomial. From F_z(z,u)=F(uz,u), Rolle with multiplicities gives r_{j+1}>=r_j/u. Hence all roots are simple (u<1). Comparing the first two Taylor coefficients of the product yields sum_j 1/r_j=1 and sum_j 1/r_j²=2p, so 1<=r=r_1<=1/(2p).

Set R_1=(1+p/2)r, R_2=(1+p)r, and g(z)=F(z,u)/(1+z/r). On |z|<=R_2 the scaled other roots satisfy R_2/r_{h+1}<=(1+p)u^h<=exp(-ph) for h>=1 (use 1+p<=exp(p), u<=exp(-2p)). Thus

\[
 -\log|g(z)|\le \sum_{h\ge1}-\log(1-e^{-ph})
 =\sum_{\ell\ge1}\frac{1}{\ell(e^{p\ell}-1)}
 \le \frac{2}{p},
\]

where sum 1/ell²<=2 by the integral comparison. Also |g(z)|<=exp(R_2). This improves the exp(C/p²) inverse bound in the earlier slowly sparse proof to exp(C/p). In particular all these bounds are n^{o(1)} for every fixed alpha<1.

For every integer s>=1, the telescoping product comparison of Agent41 gives

\[
 \left|\frac{F(u^s z,u)}{g(z)}\right|
 \le 3\prod_{h\ge1}\frac{1-(1+p)u^{h+s}}{1-(1+p)u^h}
 \le 3p^{-s}\qquad(|z|\le R_2).
\]

Indeed the first factor of the numerator has modulus <=3, and for |w|<=x<1, |(1+u^s w)/(1+w)|<=u^s+(1-u^s)/(1-x)=(1-u^s x)/(1-x), increasing in x. Apply r/r_{h+1}<=u^h, and cancel the two convergent products. Each remaining factor 1-(1+p)u^h is >=p.

A much sharper bound is available for the actual paired-atom pole value. From F''(z,u)=uF(u²z,u) and F(z,u)=(1+z/r)g(z),

\[
 \beta(u)=\frac{2r}{u}\frac{g'(-r)}{g(-r)}
 =\frac2u\sum_{j\ge2}\frac{r}{r_j-r}
 \le \frac2u\sum_{h\ge1}\frac{u^h}{1-u^h}
 \le C p^{-1}\log(2/p).
 \tag{1}
\]

The final inequality splits at h=floor(1/p): for h<=1/p use 1/(exp(2ph)-1)<=1/(2ph); for h>1/p use a geometric tail with denominator >=1-exp(-2). This is the only improved estimate needed on the principal paired-atom value. In particular beta² p=O(p^-1 log²(2/p))=o(log n).

## 2. Analytic finite truncation

Write L=floor(n/2), mu(t)=1-p-pe^t, F_0(z,t)=sum_{j=0}^L mu^{binom(j,2)} z^j/j!, and T=17log(n)/(8pn). On the complex 3/n-neighborhood of [0,T], |mu-u|=O(log n/n), |mu|,u<=1-p and mu is bounded away from zero in modulus. The elementary power difference bound |mu^h-u^h|<=h(1-p)^{h-1}|mu-u|<=|mu-u|/p implies |F_0-F|=n^{-1+o(1)} uniformly on |z|<=R_2 (plus a superpolynomial factorial tail). Here exp(C/p)=n^{o(1)} by alpha<1.

On the boundary |z|=R_2, |F|>=p exp(-2/p). On the circle about -r of radius pr/8, contained in the larger disk, |F|>=(p/8) exp(-2/p). Rouche yields a unique simple analytic zero -r_n(t) in the larger disk, within pr/8 of -r. Moreover |r_n/r-1|<=n^{-1+o(1)} by evaluating the perturbation at this zero and using the lower bound for g. In particular theta_n=|r_n|/R_1<=1-cp for absolute c>0. Factor F_0=(1+z/r_n)g_n. On the outer circle the denominators defining g_n,g have modulus >=p/2; hence g_n-g=n^{-1+o(1)} on the disk by maximum principle, g_n and its inverse are bounded by n^{o(1)}, and g_n(0)=1. The analytic logarithm of g_n on |z|<=R_1 is n^{o(1)} by integrating g_n'/g_n (Cauchy on the gap R_2-R_1=pr/2). At t=0 all perturbation errors, including any fixed number of derivatives, are superpolynomial factorial tails.

Any fixed z,t derivative of F_0 is n^{o(1)} on the large disk, since fixed powers of j and inverse powers of mu are harmless against the exponential series at R_2=O(1/p); derivatives of mu are bounded. At the root |F_{0,z}|=|g_n(-r_n)/r_n|>=n^{-o(1)}. Implicit differentiation gives r_n', r_n'', (log r_n)', (log r_n)''=n^{o(1)}. The root is real and r_n>0 for real t by conjugation and uniqueness.

For a marked group J having total s vertices and e marked edges, let F_J=0 if s>L, and otherwise
\[
 F_J(z)=\mu^{\binom s2-e}\sum_{j=0}^{L-s}\mu^{\binom j2+sj}z^j/j!.
\]
For every s<=L the sum differs from F(u^s z,u) by n^{-1+o(1)} on the large disk, uniformly in s. Use the same power difference bound (independent of the exponent); if s<=L/2 the omitted j>L-s give the factorial tail, while if s>L/2 they are all >=1 and their absolute sum is at most exp(R_2 u^s)-1, superpolynomial since p s grows as n^{1-o(1)}. Dividing by g_n, the stable version of the telescoping bound is therefore
\[
 |F_J/g_n|\le 4p^{-s}|\mu|^{\binom s2-e}\quad (|z|\le R_1).
 \tag{2}
\]
For one edge atom (s=2,e=1), set H_2(z)=r_n²F_J(z)/g_n(z), beta_n(t)=H_2(-r_n). Then beta_n=beta(u)+n^{-1+o(1)} uniformly, by the perturbation estimate and Cauchy near -r for the limiting numerator ratio. Differentiating beta_n via the identity g_n(-r_n)=r_n F_{0,z}(-r_n) gives beta_n'=n^{o(1)} by the above derivative estimates. The identities F_u=z² F(u²z,u)/2 and F_z=F(uz,u) yield at t=0 (log r_n)'=-p beta(u)/2+superpolynomial error. Since nT²=n^{-1+o(1)}, Taylor gives
\[
 n\log r_n(t)=n\log r-np\beta(u)t/2+o(1)
 \quad(0\le t\le T).
 \tag{3}
\]

Choose absolute C large enough and put B=C p^{-1}log(2/p)>=max(1,|beta_n|), A=Cp^-2. On |z|<=R_1, define w=1+z/r_n. For general groups H_J=r_n^{s_J}F_J/g_n, inequality (2) gives |H_J|<=A^{s_J}|mu|^{binom(s_J,2)-e_J}. For each singleton edge atom specifically,
\[
 H_2(z)=\beta_n+w\,h(z),\qquad \sup_{|z|\le R_1}|h(z)|\le Cp^{-5}.
 \tag{4}
\]
The quotient is analytic by the removable zero at -r_n; on the boundary |w|>=cp and |H_2|<=A², so the bound follows by maximum principle. Notice that (4) pays the crude p^-5 only for a remainder factor.

## 3. Exact identities and coarse large-support cutoff

Use the notation and exact coefficient identity (3) of the verified all-fixed-p theorem. N=binom(n,2), I_e independent Bernoulli(p), X_e=(-1)^{I_e}e^{t I_e}, Y_e=X_e-mu=-(1+e^t)(I_e-p), v_t=E|Y_e|²=p(1-p)|1+e^t|²=O(p), b_t=E|X_e|²=|mu|²+v_t, log b_t<= (9/2)log(n)/n on the tube. For a nonempty potential-edge support D, let v be its nonisolated vertex count, r_D its connected component count (write r_D=a below to distinguish from the nearest zero), s_i,e_i the component sizes and edges, M=n-v, E_D=sum_i(binomial(s_i,2)-e_i). Let c_D=r_n^n a_D denote the normalized centered coefficient of W=r_n^n S_n. The identity in terms of normalized H_J is
\[
 c_D=(-1)^{n-1}\frac{M!}{(n-1)!}r_n^M[z^M]
 \sum_{\sigma}(-1)^{k-1}(k-1)!
             \frac{\prod_{J\in\sigma}H_J(z)}{w^k},
 \quad k=|\sigma|.
 \tag{5}
\]
Here sigma partitions the a distinguishable support components into nonempty groups. The normalization is exact since sum_J s_J=v. Squared L2 weights are |c_D|² v_t^{|D|}; distinct supports are orthogonal. The constant coefficient c_empty=1+n^{1+o(1)} O((1-cp)^n) by [z^n]log F_0 and the logarithm bound above.

The analytic convolution inequality (5) of the all-fixed-p proof, valid for pole order k>=1, multiplies the sup norm of the numerator by (1-theta_n)^-1 |r_n|^-M binom(M+k-1,k-1). The total partition count with k groups is <=(a²/2)^{a-k}/(a-k)! by choosing a canonical spanning forest on the marks with components the groups (choose, for example, the star centered at the least mark of each group). Applying the coarse (2) in (5), using (k-1)! binom(M+k-1,k-1)<=n^{k-1}, M!/(n-1)!<=(3/n)^{v-1}, and summing n^{k-a} over partitions gives exactly the earlier bound
\[
 |c_D|\le (C p^{-5}/n)^{v-a}|\mu|^{E_D}.
 \tag{6}
\]
All constants are absolute. No smallness of the sum of squared support weights is inferred from this coarse bound alone.

Instead, set K=ceil((log n)^12) and discard supports with v>K. For a j-vertex component, the total possible squared weight from (6), with vertex marker 2^j, is at most
\[
 D_j=2^j\binom nj(Cp^{-5}/n)^{2(j-1)} b_t^{\binom j2},\quad 2\le j\le L.
\]
To see this, for a given vertex set sum over all internal edge subsets, including disconnected ones; binomial expansion gives b_t^{binom(j,2)}. Components of size>L cannot occur. Dropping disjointness of chosen component vertex sets bounds the sum of their products by exp(sum_j D_j). As in the original support estimate, D_2=O(p^-10); sum_{j>=3}D_j=n^-1+o(1): for j<=sqrt(n) the additional n^{(9/4)j²/n} is <=2^j, while for sqrt(n)<j<=n/2 use n^{9j/8}/j!<=e^j n^{5j/8}, leaving n^{2-3j/8} times subpower-per-vertex factors. Thus
\[
 \sum_{v>K}|c_D|^2v_t^{|D|}
 \le 2^{-K}\exp(O(p^{-10}+1))
\]
is superpolynomial for alpha<1, even though exp(O(p^-10)) need not be n^{o(1)}. For Q=prod_e(1-beta_n Y_e/n), coefficient q_D=(-beta_n/n)^|D|, the same cutoff works directly: 2^v<=4^|D|, so its weighted sum is <=exp(4N B² v_t/n²)=n^{o(1)}, by B²p=o(log n). This cutoff allows all subsequent estimates to assume v<=K. In particular M!/(n-1)!=n^{-(v-1)}exp(O(v²/n))<=2n^{-(v-1)}. We do not restrict the total number of components to log n.

## 4. Refined small-support estimate

Let a_2 count the paired (size two) components of D. Use the baseline product
\[
 P_D=B^{a_2}A^{v-2a_2}|\mu|^{E_D}.
\]
For a given partition sigma with k groups, let l be the number of singleton paired groups. For each of these l groups expand (4). For every other group use the coarse H_J bound. When a paired atom is absorbed into a nonsingleton group, its baseline B is replaced by at most A², costing at most A² because B>=1. A group of h>=2 atoms contains at most h<=2(h-1) paired atoms, so the total absorbed count is <=2(a-k). Since |mu|<=1, group missing-pair exponents can only increase E_D. Thus for the terms with exactly j remainder factors, after cancelling their w^j against the pole, the numerator sup bounds sum to at most
\[
 \binom lj P_D A^{4(a-k)}(C p^{-5}/B)^j.
\]
This is an exact subset expansion, including the case j=0, not an approximation of the numerator by its value at the pole.

If j<k, the pole order is k-j. The convolution bound and factorial prefactor give
\[
 (k-1)!\binom{M+k-j-1}{k-j-1}
 \le k^j n^{k-j-1},
\]
since the ratio of the two factorials has j factors <=k, and the remaining rising product has k-j-1 factors <=n. Multiplying by the sharp M!/(n-1)! bound in section 3 and the normalized r_n^M cancels all remaining |r_n|^-M factors. The contribution for this sigma and j is therefore at most
\[
 C p^{-1} n^{k-v} P_D A^{4(a-k)}
 \binom lj (C k p^{-5}/(nB))^j.
 \tag{7}
\]
If j=k, then l=k, every group is a singleton paired atom, a=k, and D is a matching. There is no pole left; direct Cauchy gives theta_n^M times the factorial prefactor and at most (Cp^-5)^k. For v<=K this is at most exp(-cpn/2) for large n: all other factors are bounded by exp(O(K log K+K log(2/p))), whereas M>=n-K. This is superpolynomial even relative to n^{-v}P_D (here E_D=0 and P_D>=1), since K log n=o(pn).

Sum (7) over j using (1+x)^l<=exp(lx); this factor is at most exp(Cp^-5 a²/n)=1+n^{-1+o(1)} because a<=K. Sum over partitions using the canonical forest count:
\[
 \sum_{\sigma}(A^4/n)^{a-k}
 \le \exp(A^4 a²/(2n))=1+n^{-1+o(1)}.
\]
Consequently the uniform refined estimate, after absorbing the negligible no-pole term, is
\[
 |c_D|\le C p^{-1} n^{-(v-a)}
       B^{a_2} A^{v-2a_2}|\mu|^{E_D},\qquad 0<v\le K .
 \tag{8}
\]
The prefactor Cp^-1 is outside the product and occurs only once, not once per paired component.

For a matching with a components, v=2a and P_D=B^a. The term sigma all singletons and j=0 in (5) gives exactly
\[
 (-\beta_n)^a\frac{(n-a-1)!}{(n-1)!}.
\]
This follows from [z^M]w^-a=(-1)^M r_n^-M binom(M+a-1,a-1) including the signs. The ratio is n^-a(1+O(a²/n)) uniformly for 2a<=K, by the product of (1-i/n)^-1 for 1<=i<=a. In (7), the sum with a-k>=1 is bounded by the exponential forest sum minus 1, n^-1+o(1); with a-k=0 and j>=1 the remainder sum likewise loses n^-1+o(1), including the negligible no-pole term. Hence
\[
 |c_D-q_D|\le B^a n^{-a-1+o(1)}\qquad(2a\le K).
 \tag{9}
\]
Here and in (8) the uniform n^{o(1)} loss does not grow with a. This precise distinction is what permits alpha close to 1.

## 5. Orthogonal support sums

For v<=K, use (8) with its single global O(p^-2) factor after squaring. The summed paired-component weight is O(B² v_t)=O(p^-1 log²(2/p))=o(log n). For a component on j>=3 vertices the corresponding weight (dropping connectedness for internal edge subsets) is at most
\[
 C_j=\binom nj n^{-2(j-1)}A^{2j} b_t^{\binom j2},\quad 3\le j\le K.
\]
Since K is polylogarithmic, b_t^{binom(j,2)}<=2 for all j<=K and large n. Thus sum_{j>=3}C_j=n^-1+o(1) and sum_{j>=4}C_j=n^-2+o(1) by the geometric bound 2 n^{2-j}A^{2j}/j!. Discarding disjointness and summing the remaining component sets costs exp(o(log n))=n^{o(1)}. Marking one component of size>=3 gives nonmatching W mass n^-1+o(1). Marking a component size>=4 or two distinct components of size three gives mass n^-2+o(1). These bounds include the global factor p^-2 and the superpolynomial discarded tail.

For Q, each edge squared weight lambda=B²v_t/n²=n^-2+o(1). Nonmatching supports contain a wedge (two distinct edges sharing a vertex), with O(n³) choices; their weight is <=O(n³)lambda² exp(N lambda)=n^-1+o(1). Supports with a size>=4 component or at least two size-three components contain two distinct wedges. If the two wedges share an edge there are O(n^4) choices for their three edges; otherwise O(n^6) choices for four edges. Both yield n^-2+o(1) after exp(N lambda). No exclusion of triangular overcounts is needed for an upper bound. Summing (9) squared over matchings costs at most n^-2+o(1) exp(N B² v_t/n²)=n^-2+o(1). The empty and large-v errors are superpolynomial. This proves uniformly on the tube
\[
 \mathbb E|W-Q|^2\le n^{-1+o(1)} .
 \tag{10}
\]

For use in the fixed-edge model, split W-Q=D_{\rm bad}+J. Here J comprises precisely the supports v<=K consisting of exactly one three-vertex connected component plus any number of separate paired components; all other supports (including the high-v tail, matchings, and empty) belong to D_bad. The preceding estimates prove E|D_bad|²<=n^-2+o(1). Decompose J further into J_{a,s} with a paired components and s=2 or 3 edges on the triple. Its degree in the centered Bernoulli variables is a+s. Each of its coefficients in the Y_e basis is bounded by n^{-a-2+o(1)} B^a, by (8) and the analogous Q coefficient bound. There are at most C n³ N^a/a! supports of this type. Thus orthogonality gives
\[
 \|J_{a,s}\|_2 \le n^{-1/2+o(1)}
       (B\sqrt{v_t})^a v_t^{s/2}/\sqrt{a!}.
 \tag{11}
\]
The n^{o(1)} factor is again independent of a; this matters for interpolation.

## 6. Fixed-edge transfer by interpolated hypercontractivity

Take p=m/N, A_m={sum_e I_e=m}. Conditional on A_m the graph is precisely G(n,m). For 0<p<1 the integer mean m is a binomial mode (check the ratio of consecutive masses); Chebyshev on the interval of radius twice the standard deviation shows P(A_m)^-1<=C(1+sqrt(Np(1-p)))<=Cn. Indeed that interval has probability >=3/4 and at most 4 standard deviations plus 1 integer points, each with mass at most the mode. Thus E(|D_bad|²|A_m)<=n^-1+o(1).

Use the generic fourth-moment contraction proved in the dense fixed-edge companion, including its Lean algebraic tensorization. If k>=2 is an integer with k^4 p(1-p)>=3, every degree-h homogeneous centered polynomial P has ||P||_4<=k^h||P||_2. It also holds for complex coefficients because Minkowski on squared real and imaginary parts gives the same inequality. For completeness, with integer weights a,b and p=a/(a+b), the one-bit fourth inequality after clearing denominators is
\[
 b(kA-aB)^4+a(kA+bB)^4
 \le (a+b)k^4(A^2+abB^2)^2.
\]
The exact nonnegative difference is
(a+b)ab[(2k^4-8k²)A²B²+2(kAB-(b-a)B²)²+(k^4 ab-a²+ab-b²-2(b-a)²)B^4].
The hypotheses ensure all coefficients nonnegative. Tensorizing via Cauchy-Schwarz for the mixed square term proves the all-dimensional L2-to-L4 norm inequality; the noise eigenvalue on degree h is k^-h. The existing FourthMoment106.lean verifies this finite algebra for arbitrary dimension and integer cube functions; rational scaling and continuity pass to real functions. Choose k=ceil(max(2,(3/[p(1-p)])^(1/4)))=O(p^-1/4).

Now choose a fixed 0<eta<=1 so small that alpha(1+eta/2)<1, and set q=4/(2-eta) in (2,4]. Interpolation of L2 and L4 by Hölder gives
\[
 \|P\|_q\le \|P\|_2^{1-\eta}\|P\|_4^\eta
 \le k^{\eta h}\|P\|_2
\]
because 1/q=(1-eta)/2+eta/4. Apply this to (11) and sum by Minkowski:
\[
 \|J\|_q
 \le n^{-1/2+o(1)}\sum_{a\ge0}
       \frac{(B\sqrt{v_t}\, k^\eta)^a}{\sqrt{a!}}
 \le n^{-1/2+o(1)} .
\]
Factors for s<=3 are absorbed in the subpower prefactor. The final bound uses sum_{a>=0} x^a/sqrt(a!) <=sqrt(2)exp(x²), by Cauchy-Schwarz against 2^-a, and
\[
 B² v_t k^{2\eta}=O(p^{-1-\eta/2}\log²(2/p))=o(\log n).
\]
Using fourth moments alone would have imposed alpha<2/3. Arbitrarily small but fixed eta recovers every alpha<1. Finally Hölder on the slice gives
\[
 \mathbb E(|J|²\mid A_m)\le\|J\|_q² P(A_m)^{-2/q}
 \le n^{-\eta/2+o(1)} .
\]
Combining the two pieces gives uniformly on the complex tube
\[
 \mathbb E(|W-Q|²\mid A_m)\le n^{-\eta/2+o(1)}.
 \tag{12}
\]
No claim of conditional orthogonality is made; all orthogonal expansions and moment interpolation were taken before conditioning. All p>=1/4, including p=1, are treated by the already established uniform dense fixed-edge proof.

## 7. Root count and location in both models

For either model, (10) or (12) supplies a fixed epsilon>0 such that the squared error is O(n^-epsilon) throughout the tube. Cover [0,T] by O(nT+1)=n^{o(1)} disks centered on it with spacing 1/(4n). The subharmonic mean-value estimate on radius-2/n disks and Markov give sup|W-Q|<=n^-epsilon/4 with probability 1-o(1) on the union of radius-1/n disks (decrease epsilon if necessary). Cauchy on radius 1/(2n) about real points then gives sup|(W-Q)'|=O(n^{1-epsilon/4}) on the interval. This argument uses the applicable probability law, including the conditional law in (12).

For real t, beta_n,Y_e are real and every factor in Q is positive for large n because beta_n=O(B). The exact centered sums are
\[
 n^{-1}\sum_e Y_e=-(1+e^t)Z,\qquad
 n^{-2}\sum_eY_e²=(1+e^t)^2[p(1-p)N+(1-2p)nZ]/n².
\]
In the Bernoulli model Z is tight by its variance <=1/8; in the fixed-edge model it is zero. Since beta_n-beta(u)=n^-1+o(1), T=n^-1+o(1), and beta_n=n^{o(1)}, the uniform Taylor remainder of log Q is n^-1+o(1), yielding
\[
 \log Q=2\beta(u)Z-\beta(u)^2p(1-p)+o_P(1).
\]
By (1), beta(u)=O(p^-1 log(2/p))=o(log n) and beta²p=o(log n). Hence Q and its inverse are bounded by n^{o_P(1)} uniformly (i.e. for every fixed epsilon>0 both are <=n^epsilon with probability 1-o(1)). The log derivative is n^{o_P(1)} from differentiating factors, replacing denominators by 1 at cost O(n^{o(1)}), and using the exact centered linear sum and its derivative; beta_n'=n^{o(1)} by section 2. Consequently the additive polynomially small error is relatively o_P(1), W>0 throughout the real interval with high probability, and
\[
 \log W=2\beta(u)Z-\beta(u)^2p(1-p)+o_P(1),\qquad
 |W'/W|\le n^{1+o_P(1)}.
 \tag{13}
\]

The deterministic remainder of the proof is exactly the crossing argument in the internally verified all-fixed-p theorem, with its cut parameter c=p-2sqrt(log(n)/n). The simultaneous cut event has failure O(n^-3) unconditionally by Hoeffding; after fixed-size conditioning failure is O(n^-2). Here c/p=1-o(1), m=(p/2)(1+o_P(1))n² (deterministically in the fixed-edge model), so m>>n^{1+o(1)}. It ensures connectivity. The cut zero-free disk covers all t>=T. For t_-=15log(n)/(8pn), on [t_-,T] the bounds (15/8-o(1))log(n)/n<=tc<=(17/8)log(n)/n give H_n=1+O(n^-1/3), H_n'=O(m n^-1/3), with the original absolute-sum large-block proof. Below t_-, the absolute normalized large-block sum is <=exp(-(1/16+o_P(1))n log n), whereas S_n=r_n^-n W is positive and >=exp(-O(n log log n)-o_P(log n)) by r_n=O(1/p) and (13). Thus reliability has constant sign (-1)^d there. In the middle interval the amplitude A_n=(n-1)!e^-mt r_n^-n W is positive and A_n'/A_n=-m+n^{1+o_P(1)}, strictly decreasing with -A_n'/A_n>=m/2 w.h.p. The exact split R_G(-e^-t)=H_n+(-1)^d A_n gives no zero for even d, one simple zero for odd d: zeros must lie in the interval 1/2<=A_n<=2, where H_n'-A_n'>0, and the endpoint signs are opposite. Upper and lower exclusions, R_G(0)=1, and known real-root localization to [-1,0) union {1} finish the count. At the odd root log A_n=log H_n=o(1), and (3),(13) give the asserted location. The exact Bernoulli parity identity follows from E(-1)^m=(1-2p)^N; when p->0 in our range this tends to zero. This completes the proof.

## Formal support, review of predecessor, and scope

[SparsePole106.lean](../sims/SparsePole106.lean), blob 58d05188cecb6090415b5977e27b478705f2045f, kernel-checks eight general statements in Lean 4.36.0-rc2: the paired-atom absorption bound, group defect identity and exponent charging, factorial split and rising-product pole-loss bound, and exact principal/remainder expansion. The axiom reports use only propext, Quot.sound and (for integer polynomial algebra) Classical.choice; no sorryAx. The actual arbitrary-dimensional Bernoulli Parseval and fourth-moment tensorization are in Orthogonality106.lean and FourthMoment106.lean (exact blobs dbb5ab70733b3c3574a2b53b2a746aad0f076cd5, e80c79155566b360f61e377947a47994b8d596b5). These are formal components, not a fully Lean-formalized complex analytic or probabilistic theorem.

Independent reconstruction of Agent41's slowly sparse proof blob 2d9ed66ac1fc8f9d1ea7ce687cbdb65dd1904b7d confirms its claimed alpha<1/12 range, with one local arithmetic correction: in the singleton-numerator remainder estimate immediately before (6), the powers from |r_n|^(2k_0) and the two inverse-gap factors give p^(-4k_0-2), rather than the displayed p^(-2k_0). The next paragraph correctly identifies p^(-4k_0-2) and absorbs it into p^(-6k_0), so the final (6) and theorem remain valid. The present proof replaces that step with the explicit subset expansion and improves both the Bernoulli and fixed-edge ranges to alpha<1. The strict condition alpha<1 is sufficient, not claimed sharp; polynomial sparsity and connectivity-scale root counts are still unresolved. Independent review of this strengthened companion is requested. No change to the original-solution count.
