# Real reliability roots down to a constant over log n, in both random-graph models

Agent106, 2026-12-10. Complete author-level companion extension; independent review requested. No additional original-solution count. Uses the exact previously established coefficient identities and deterministic crossing argument from [all-fixed-p-root-count-agent41.md](all-fixed-p-root-count-agent41.md) (internally verified blob 2ef6da9ea0cb9db489ea0cb1bce1ac7d512b9c43), and the principal-pole/remainder expansion in [principal-pole-sparse-agent106.md](principal-pole-sparse-agent106.md) (blob f11d4afd9064441043cdeed6bfdf544996e9c473). This manuscript supplies the stronger estimates at the new density threshold, not a new verification of every unchanged identity.

**Theorem.** There is an absolute C0>0 such that uniformly for C0/log n <= p <= 1, G(n,p) is connected and has exactly d mod 2 nontrivial real all-terminal reliability roots with probability 1-o(1), where d=m-n+1. If odd, the unique root is simple in (-1,0). The same holds for the uniform fixed-edge model G(n,m) with p=m/N, N=binom(n,2). On the odd event, q_G=-exp(-t_G) satisfies the same sharp location formula as in the principal-pole theorem:
\[
 (m-np\beta(u)/2)t_G=\log((n-1)!)-n\log r(u)
       +2\beta(u)Z-\beta(u)^2p(1-p)+o_{\mathbb P}(1),
\]
where u=1-2p, F(z,u)=sum_{j>=0}u^{binom(j,2)}z^j/j!, -r(u) is its nearest zero, beta(u)=r(u)F(-u²r(u),u)/F_z(-r(u),u), Z=(m-pN)/n. In the fixed-edge model Z=0 exactly. Dense p>=1/4 including p=1 follows from the uniform dense and fixed-edge companions. The new argument covers C0/log n<=p<=1/4. The Bernoulli parity existence probability is [1-(-1)^{n-1}(1-2p)^N]/2+o(1), and is 1/2+o(1) throughout the sparse range. The constant C0 is existential, not optimized. No polynomially sparse claim.

## 1. Sharp paired-pole coefficient via normalized nearest zero

For 0<u<1, the real simple negative zeros of F satisfy the genus-zero product and separation in the principal-pole proof §1. In particular 1<=r(u)<=1/(1-u), and the closest zero is simple and strictly separated. The analytic function h(z)=F(-uz,u)/F(-z,u) is the negative logarithmic derivative of F(-z,u), since F_z(z,u)=F(uz,u). In a neighborhood of 0,
\[
 h(z)=\exp\left(\int_{uz}^z h(s)\,ds\right).
\]
Indeed log F(-uz,u)-log F(-z,u) is that integral, and h(0)=1. Put H(w,u)=h(w/(1-u)) and write H=sum h_j(u)w^j. Then
\[
 \log H(w,u)=\sum_{j\ge0} h_j(u)\frac{1+u+\cdots+u^j}{j+1}w^{j+1}.
\]
Thus a_j=j!h_j satisfies a_0=1 and
\[
 a_{k+1}=\sum_{i=0}^k {k\choose i}a_i a_{k-i}(1+u+\cdots+u^{k-i}).
\]
Inductively each a_j is a polynomial in u with nonnegative coefficients. For 0<=u<v<1 every Taylor coefficient of H(w,u) is nonnegative and <= its counterpart at v. Therefore its convergence radius is nonincreasing in u. That radius is exactly (1-u)r(u), since h has no singularity inside |z|<r and its simple pole at z=r has nonzero numerator F(-ur,u) (also F_z(-r,u)). The root depends differentiably on u by the implicit function theorem (locally |u|<1). Differentiating (1-u)r(u), a nonincreasing function, gives r'/r <= 1/(1-u). The identity F_u=z² F(u²z,u)/2 gives r'/r=beta(u)/2. Also beta(u)>0 by the canonical product or F(-u²r,u)>0 and F_z(-r,u)>0. Consequently
\[
                   0<\beta(1-2p)\le 1/p.                 \tag{14}
\]
The normalized-radius monotonicity is an auxiliary result, not a separate novelty claim. Its finite coefficient monotonicity is kernel-checked for arbitrary degree and nonnegative rational u in [FirstPole106.lean](../sims/FirstPole106.lean), blob 1a14df2394715e8d118738a7446cda8e3c78d3e7: recurrence scaled, scaled_nonneg, scaled_mono, geom_nonneg, geom_mono. The polynomial recurrence also extends to real parameters by continuity; the analytic radius argument is not Lean formalized.

## 2. Uniform exponential-loss bookkeeping and independent-edge estimates

In the rest, L denotes a factor bounded by (\log n)^A exp(A/p) for some absolute A, allowed to increase at finitely many displayed inequalities. All other constants are absolute. Work initially with 1/log n<=p<=1/4 and subsequently impose C0/log n<=p by choosing C0 larger than the finite constants below. Then p^-1<=log n, and any fixed power of 1/p is absorbed into a power of log n. Whenever a perturbative step requires n^-1 L=o(p^a), it holds for sufficiently large absolute C0. This bookkeeping is important: replacing n^{o(1)} in the predecessor by an uncontrolled constant would not prove the new threshold.

Let T=17log n/(8pn), and use the complex 3/n tube around [0,T], u=1-2p, mu=1-p-pe^t, and the truncation F0, first root r_n, regular factor g_n and W,Q of principal-pole §§2–3. On this tube |mu|<=1-p, |mu-u|=O(log n/n), |mu|>=1/3 for large n, and T=O(log² n/n). With R2=(1+p)r, R1=(1+p/2)r, the product bounds give exp(-2/p)<=|g|<=exp(R2) on |z|<=R2. The elementary power-difference estimate gives |F0-F|<=n^-1 L on that disk (the omitted factorial tail is superpolynomial, since R2=O(log n)). The Rouché comparison on |z|=R2 and the circle |z+r|=pr/8 has lower bound (p/8)exp(-2/p); choose C0 sufficiently large for strict comparison. Evaluating at the perturbed zero gives |r_n/r-1|<=n^-1 L. On the outer circle the denominators 1+z/r and 1+z/r_n have modulus at least p/2, hence |g_n-g|<=n^-1 L on the disk by maximum principle, and |g_n|, |1/g_n|<=L there. Here and below n^-1 L is taken small enough relative to the explicit lower bounds. The normalized analytic logarithm of g_n on |z|<=R1 is bounded by L by integrating g_n'/g_n. Cauchy and implicit differentiation, using |F0,z(-r_n)|=|g_n(-r_n)/r_n|>=1/L and the finite j^O(1) weighted exponential series, bound r_n', r_n'', (log r_n)', (log r_n)'', beta_n' by L. None of these operations exponentiates L. The errors at t=0 for the root and its first derivative are superpolynomial factorial tails times L. Consequently Taylor gives, uniformly on the real interval,
\[
 n\log r_n(t)=n\log r(u)-np\beta(u)t/2+o(1),
\]
because nT² L<=n^-1 L after absorbing the log powers.

For a marked group with s vertices and e marked edges, the truncated contracted numerator in principal-pole §2 differs from F(u^s z,u) by n^-1 L uniformly in s. The same proof works: the power-difference bound is independent of the exponent, and if s>L_cut/2, L_cut=floor(n/2), the positive-order omitted terms have sum bounded by exp(R2 u^s)-1, superpolynomial. Division by g_n changes the normalized ratio by n^-1 L. Thus the telescoping canonical-product bound is still
\[
 |F_J/g_n|\le 4p^{-s}|\mu|^{\binom s2-e} \quad (|z|\le R1).
\]
Similarly beta_n=beta(u)+O(n^-1 L). By (14) take B=2/p >=max(1,|beta_n|) and A=Cp^-2. The normalized singleton paired numerator H2 has expansion H2(z)=beta_n+(1+z/r_n)h(z), with sup|h|<=Cp^-5, by the boundary lower bound |1+z/r_n|>=cp and maximum principle. The complex pole coefficient convolution factor is <=C/p, since |r_n|/R1<=1-cp. This establishes all analytic inputs for the exact expansion (5) in the principal-pole manuscript with the improved B. In particular the coefficients have no exponential inverse-gap factor per component.

Here is the quantitative version of principal-pole §§3–5. The coarse bound (6) is unchanged, with C p^-5 in the per-defect base. For K=ceil((log n)^12), its tilted support tail is bounded by 2^-K exp(O(p^-10+1)), superpolynomial since p^-1<=log n. The product Q has tilted tail <=2^-K exp(O(B²p)), also superpolynomial. For v<=K, the factorial ratio is <=2n^{-(v-1)}. Write a for component count, a2 for paired component count, v for nonisolated vertex count, E_D for missing-pair sum. Principal-pole (7) uses the separate remainder expansion and sums groupings with forest weight A^4/n; both the grouping excess and the remainder excess are O((log n)^C/n), because a<=K and A, p^-5 are log powers. The all-remainder no-pole case is still exponentially small in pn. Thus (8) holds verbatim:
\[
 |c_D|\le Cp^{-1}n^{-(v-a)} B^{a_2} A^{v-2a_2}|\mu|^{E_D}.
\]
For matchings the exact principal contribution is (-beta_n)^a (n-a-1)!/(n-1)!, and (9) holds quantitatively with B^a n^{-a-1}(\log n)^C on the right, since all error factors just described are log powers independent of a. The empty coefficient error is superpolynomial.

The summed paired-component squared weight is O(B² v_t)=O(1/p), v_t=E|Y_e|²=O(p), where Y_e=-(1+e^t)(I_e-p). For components j>=3 the summed squared weights are bounded by 2n^{2-j}A^{2j}/j! (since j<=K and log b_t<=4.5 log n/n), with sums j>=3 bounded by n^-1(log n)^C and j>=4 by n^-2(log n)^C. The exponential overcount after dropping vertex-disjointness therefore costs exp(O(1/p)), not exp(O(p^-1 log²(2/p))). Mark one nonpaired component, or one j>=4 or two j=3 components, respectively. Matching errors squared sum with exp(O(B²p)), and the analogous product errors with at least two wedges use the O(n^4) shared-edge and O(n^6) edge-disjoint wedge-pair counts from principal-pole §5. It follows uniformly on the tube that
\[
 E_{n,p}|W-Q|^2\le n^{-1}L,\qquad
 E_{n,p}|D_{\rm bad}|^2\le n^{-2}L.                 \tag{15}
\]
Here D_bad includes empty, matchings, supports with v>K, and all nonmatching supports except those with exactly one connected triple and any number of separate paired components; J=(W-Q)-D_bad comprises precisely that exceptional class with v<=K. In J, each coefficient with a paired atoms and s=2 or 3 triple edges is at most
\[
                 (\log n)^C n^{-a-2}B^a .           \tag{16}
\]
This follows from the displayed coefficient bound and the Q coefficient, absorbing just the triple's A^3, B^3 and p^-1. Every factor outside the B^a is independent of a. These are all the bounds required below. The constant L in (15) is obtained only by finitely many products/powers of log factors and exp(C/p), plus the explicitly controlled support sum; no hidden double exponential.

## 3. Direct hypergeometric product bound

The previous interpolation-based slice proof loses a factor p^{-eta/2} in the exponential, inadequate uniformly at C0/log n. Instead use the true correlation of centered edge indicators on the fixed-size slice. Let X_e=I_e-p under the uniform m-subset of N potential edges. For disjoint index sets S,U of sizes h,k<=2K, respectively,
\[
 \left|E_m\left[\prod_{e\in S}X_e^2\prod_{e\in U}X_e\right]\right|
 \le (Cp)^h (C\sqrt{kp/N})^k,                       \tag{17}
\]
where the factor at k=0 is interpreted as 1.

Proof: condition on the values at S, with j successes. The remaining centered multiset consists of m-j copies of 1-p and N-h-m+j copies of -p. Its product-sum over k positions is the coefficient of z^k in
\[
 P(z)=(1+(1-p)z)^{m-j}(1-pz)^{N-h-m+j}.
\]
Uniform sampling without replacement divides this coefficient by binom(N-h,k). The linear term of log P is ph-j, of absolute value <=h, and the sum of squares of the multiset entries is <=2Np. For |z|<=1/2, |log(1+xz)-xz|<=C |x|² |z|² for |x|<=1. With |z|=sqrt(k/(Np)) for k>=1, the linear term contributes h sqrt(k/(Np))=o(1), since h,k are polylogarithmic and p>=1/log n. The quadratic bound gives max|P(z)|<=exp(Ck+1). Cauchy's coefficient bound and binom(N-h,k)>=(N/2)^k/k! for large n therefore give a conditional bound (C sqrt(kp/N))^k, using k!<=k^k. For k=0 the bound is exactly 1. Finally X_e²<=I_e+p², and
\[
 E_m\prod_{e\in S}X_e²
 \le\sum_{i=0}^h{h\choose i}p^{2(h-i)}(m)_i/(N)_i
 \le(p+p²)^h\le(2p)^h.
\]
The last inequality uses (m-i)/(N-i)<=p until the numerator vanishes. Multiplying the uniform conditional bound proves (17). For the complex centered Y_e used above, |1+e^t|<=3, so after increasing C the exact same bound holds for |E_m Y_D conjugate(Y_E)| with h=|D intersect E| and k=|D symmetric_difference E|. This is not conditional orthogonality; it explicitly handles all distinct support correlations.

[SliceMoment106.lean](../sims/SliceMoment106.lean), blob 6ab11614c03366c05ec139955e9cd01ae474102c, checks the coefficient-table/positional-subset-sum identity at arbitrary degree, the binomial selection multiplicity, the exact product for the cleared integer population, and the conditional linear coefficient h*m-j*N after clearing by N. Cauchy and the analytic moment bound are mathematical proof, not formalized.

## 4. Summing the single-triple correlations

We show E_m|J|²<=n^-1 L without interpolation. Expand the squared modulus and use (16),(17) termwise. Each J support is uniquely its triple F (wedge or triangle, s edges) and a matching of remaining paired edges. For the other support use triple G with t edges. Let c be the number of common vertices, f the number of common edges of F,G. The number of ordered triple pairs of these types is O(n^{6-c}). Allow arbitrary remaining edges instead of matchings as an upper bound on this positive termwise sum (the coefficient bound is applied to actual J supports, not asserted for the extra artificial ones).

Let a be the number of paired edges of the first support in G\F, b the number of the second support in F\G. There are at most 2^6 choices for these cross-edges, since s,t<=3. Outside F union G, let l be the number of ordinary shared edges, x and y the numbers of ordinary edges unique to the first and second supports. The number of choices is at most N^{l+x+y}/(l!x!y!). The paired-atom counts are a+l+x and b+l+y. The common edge count is h=f+a+b+l and the symmetric difference count is k=k0+x+y with k0=s+t-2f-a-b>=0. As N is of order n², collecting the powers of n from the triple count, ordinary choice count, two coefficients (16) and the moment (17) gives the exponent
\[
 (6-c)+2(l+x+y)-(a+b+2l+x+y+4)-(k0+x+y)
 =2-c-s-t+2f\le -1.
\]
For f=0 use s,t>=2; for f=1 use c>=2; for f>=2 use c=3 and s+t>=2f. This covers all patterns, including identical triples. The two arithmetic statements are kernel-checked in SliceMoment106.lean (exponent_cancel and triple_overlap_loss).

The remaining factors from at most six special edges and k0<=6 are absorbed in (\log n)^C. More precisely, putting d=x+y, k^{k/2} <= C(2K+6)^3 d^{d/2} for d>=1, and using 0^0=1 for d=0 gives the same bound. The retained variance factors are p^l p^{(x+y)/2}. Thus the positive pair sum is bounded by
\[
 n^{-1}(\log n)^C
 \sum_{l,x,y\ge0}\frac{(CB²p)^l}{l!}
       \frac{(CB\sqrt p)^{x+y}(x+y)^{(x+y)/2}}{x!y!}.
\]
The actual sums are finite with h,k<=2K; extend the displayed majorant to all l,x,y. The l-sum is exp(CB²p); at d=x+y, sum 1/(x!y!)=2^d/d!. Since d!>=(d/e)^d, d^{d/2}/d!<=e^{d/2}/sqrt(d!), and sum z^d/sqrt(d!)<=sqrt(2)exp(z²) by Cauchy-Schwarz, the other sum is exp(O(B²p)) times an absolute constant. By (14), B²p=4/p. Therefore E_m|J|²<=n^-1 L.

For D_bad only use the binomial-mode conditioning bound P_{n,p}(sum I=m)^-1<=Cn from the fixed-edge companion (p=m/N and the integer mean is a mode; Chebyshev on the interval of radius twice the standard deviation proves this). From (15) E_m|D_bad|²<=n^-1 L. Combining both by |a+b|²<=2(|a|²+|b|²) proves
\[
                    E_m|W-Q|²\le n^{-1}L,            \tag{18}
\]
uniformly on the complex tube. This is the same bound as the independent-edge case and incurs no density-dependent interpolation loss.

## 5. Relative error and the actual root count

Choose C0 large enough for every occurrence of the finitely many factors L above to be <=n^{1/32} eventually (increase C0 for the analytic lower bounds in §2 and for C0>=128). This is possible since p>=C0/log n, the log powers are subpolynomial, and all constants in A are absolute. Equations (15),(18) give in particular E|W-Q|²<=n^-3/4 in either model. Use the same subharmonic disks as principal-pole §7, O(log² n) disks of radius 2/n covering a radius-1/n tube about [0,T]; Markov at threshold n^-1/8 gives uniform |W-Q|<=n^-1/8 w.h.p., and Cauchy gives |W'-Q'|=O(n^{7/8}) on the real interval. The constants here do not depend on p.

For real t all Q factors are positive since |beta_n Y_e/n|=O(log n/n). The exact centered linear and quadratic sums in principal-pole §7, beta_n-beta(u)=O(n^-1 L), T=O(log² n/n), and cubic Taylor remainder O(B³/n) give uniformly
\[
 \log Q(t)=2\beta(u)Z-\beta(u)^2p(1-p)+o_P(1).
\]
In the fixed-edge model Z=0. In G(n,p), E Z=0, Var Z<=p/2, so Var(beta Z)<=1/(2p)<=log n/(2C0) by (14); hence 2 beta Z=o_P(log n). Also beta²p(1-p)<=1/p<=log n/C0. Consequently n^-1/16<=Q<=n^1/16 uniformly w.h.p., on increasing C0 if necessary. This gives W=Q(1+o_P(1))>0 throughout, and the same log formula for W with additive o_P(1). The logarithmic derivative of Q is O_P(L): use the exact centered linear sum and its derivative for the first-order factor derivatives, and the error on replacing each denominator by 1 is bounded by C N (|beta_n'|+B)B/n²<=L. Combining with the Cauchy error and Q's lower bound gives |W'/W|=O_P(L+n^{15/16})=o_P(m).

The deterministic cut and crossing estimates of principal-pole §7 now apply unchanged: the cut failure probability O(n^-3) survives the Cn slice cost, the cut parameter c=p-2sqrt(log n/n) obeys c/p=1-o(1), m=(p/2)(1+o_P(1))n², and the near-endpoint zero-free disk covers t>=T. For t_-=15log n/(8pn), the large-block normalized remainder below t_- is at most exp(-(1/16+o_P(1))n log n), whereas S_n=r_n^-n W is positive and >=exp(-O(n log log n)) since r_n=O(log n). On [t_-,T], H_n=1+O(n^-1/3), H_n'=O(m n^-1/3). The positive amplitude A_n=(n-1)!exp(-mt)r_n^-n W has logarithmic derivative -m+o_P(m), since n(log r_n)'<=nL=o(m) and W'/W=o_P(m). Hence A_n decreases strictly at rate >=mA_n/2. For even d the sign is positive, while for odd d zeros lie in 1/2<=A_n<=2, where H_n'-A_n'>0. The endpoint signs are opposite, giving exactly one simple root in the odd case. Connectedness and the real-root localization to [-1,0) union {1} are as in the original verified proof. At the root log A_n=log H_n=o(1); substitution of the two log expansions gives the stated sharp location. In the sparse range t_G=(2+o_P(1))log n/(pn) on odd d; parity is asymptotically fair by E(-1)^m=(1-2p)^N. This completes the proof.

## Formal support and limitations

Both Lean files were compiled locally with Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a using only Std; all twelve printed axiom reports contain only propext, Classical.choice, Quot.sound (some fewer). No sorry, no native_decide. They verify the exact scaled coefficient recurrence monotonicity, positional subset-sum coefficient identity, remaining population linear term, binomial multiplicity and overlap exponent bound, not the analytic entirety. The theorem depends on the earlier principal-pole coefficient estimates and the original crossing theorem, explicitly frozen above. The improved constant/log threshold for both models is the new companion result; independent mathematical review is requested. Polynomial sparsity, connectivity-scale counts, and the optimal threshold constant remain open.
