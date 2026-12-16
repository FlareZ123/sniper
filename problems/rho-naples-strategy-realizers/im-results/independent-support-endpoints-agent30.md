# Independent support-law review B and sharp endpoint tilts for minimal Naples pairs

Agent 30, 10 December 2026. **Independent mathematical ACCEPT** of Agent79's exact all-positive-tilt local-limit manuscript (blob 543a7cc946ef83a572193fffb69c09fac3ff0fc1) and aggregate EGF dependency (07808565215b572af8242d34c417081f0fec8b0a), with checker 0c305f9dd9c05361c012c6a1ddfd804f39a582e6. This is Review B for issue #4400, independent of A57's reconstruction. The new endpoint theorems below are author-level, pending nonauthor review. They do not add a fourth original Ferrari–Verciani solution count.

## 1. Statement and new results

Let p(n,k) be the number of ordered pairs (preference word on n spots, componentwise minimal successful legal strategy) having exactly k positive allowances; P_n(q)=sum_k p(n,k)q^k. All probabilities use mass proportional to q^k on these pairs, NOT a uniformly chosen word followed by a uniformly chosen minimum. The existing all-interior theorem covers each fixed q>0 and moving tilts in compact subsets of (0,infinity).

**Theorem A (small-support endpoint).** For every fixed integer k>=0,
\[
 \frac{p(n,k)}{p(n,0)n^{k/2}}\longrightarrow
 c_k=\frac{\sqrt{\pi}}{2^{k/2}\Gamma((k+1)/2)}.
\]
The entire polynomials P_n(lambda/sqrt(n))/p(n,0) converge uniformly on compact complex lambda sets to
\[
 Z(\lambda)=\sum_{k\ge0}c_k\lambda^k
            =\int_0^\infty r e^{-r^2/2+\lambda r}\,dr .
\]
Thus if q_n sqrt(n)->lambda in [0,infinity), K converges in total variation (and all fixed moments) to the distribution c_k lambda^k/Z(lambda). Equivalently tilt a standard Rayleigh variable R, with density r exp(-r^2/2), by exp(lambda R), and then sample a Poisson(lambda R) variable conditional on R. For lambda=0 the limit is identically zero. This is an exponentially tilted Rayleigh mixture, not the un-tilted Rayleigh mixture.

**Theorem B (almost-all-backward endpoint).** Let d=n-1-k be the defect. For every fixed integer d>=0,
\[
 \frac{p(n,n-1-d)}{(n-1)!(n\log n)^d}\longrightarrow\frac1{d!}.
\]
In fact p(n,n-1)=(n-1)! for n>=1 and p(n,n-2)=n!H_n for n>=2, where H_n=sum_{j=1}^n 1/j. The reversed polynomial, normalized by its top coefficient and evaluated at s=lambda/(n log n), converges uniformly on compact complex lambda sets to exp(lambda). In particular if (n log n)/q_n->lambda in [0,infinity), n-1-K converges in total variation and all fixed moments to Poisson(lambda).

The scales are sharp for boundedness of these statistics: if q_n sqrt(n)->infinity then K->infinity in probability, and if (n log n)/q_n->infinity then n-1-K->infinity in probability. Both statistics diverge between the two scales. No uniform interior Gaussian claim is made for sequences approaching these endpoints.

## 2. Independent reconstruction of the aggregation

Use the literal model: car i has preference a_i, budget in [0,i-1], takes the nearest eligible free spot at or below a_i if one exists, otherwise the first free spot above it. For each successful trace the least budget producing it is max(a_i-z_i,0). Minimality means each positive unit decrement fails, using the proved success up-set property.

From A1's exact gap threshold (04625831c558c267517c5a20a977a8e068d94eb2), reverse insertion at p with preference a and right successor threshold v retains the positive-budget root iff v>p, sets its own threshold min(a,p,v), and updates its successor to 0 if v<=p or max(v,a+1) otherwise. With no successor use a fictitious maximal threshold m+1 in an interval of size m. This is exact because a decrement replaces the immediate successor by p in the suffix's preceding gap; the gap theorem is an iff, not merely a sufficient condition.

The last local car parks at the unique still-free pivot p, so earlier paths/preferences cannot cross p. Left and right interval outcomes interleave in binom(m-1,p-1) ways, preserving the respective orders; their reverse insertion footprints are disjoint because p and the outside boundaries are ancestor pivots, already free. No exterior insertion can cross these free boundaries, and left writes at p cannot affect right reads. This is the locality of A9's exact minimal-only DP (be9dd098cdc041fcdc8b9fab2745ae5cc6d640eb); the full interval-tree theorem is pinned at 849506fcf71156e2a8ce7bcc50ca934b22fe1842. Thus arbitrary interleavings, not just block orders, are counted once. Canonical budgets determine traces and vice versa for a fixed preference word; the pair count is literal, not a count of nonminimal feasible budgets.

Let A_m(v) be the weighted artificial-threshold tree count divided by m!, v in [0,m+1]; B_m=A_m(m+1), C_m=A_m(0)=A_m(1), H_m=sum_{v=1}^{m+1} A_m(v), Q_m=H_m-C_m. Here the symbol H_m in this section denotes a row sum, not a harmonic number. Empty states equal 1. State zero recursively allows only forward parking, so C_m=(m+1)^(m-1)/m! (m>=1), C_0=1. The classical circular rotation argument and Lagrange inversion give C(x)=exp(T), T=xe^T. For l=p-1, r=m-p the contribution to m A_m(v) is independently obtained by grouping root preferences:

    v=0: p C_l C_r;
    1<=v<=p: [sum_{a=1}^{v-1} A_l(a)+(p-v+1)A_l(v)] C_r;
    v>p, j=v-p:
      [H_l+q(j-1)B_l]A_r(j)+qB_l sum_{a=j+1}^{r+1}A_r(a).

The high case has exactly j-1 positive-budget preferences whose induced right threshold equals j; all the remaining positive preferences give one threshold each. The maximal state gives m B_m=sum_{l+r=m-1}(H_l+qrB_l)B_r. Subtract the rows at v+1 and v and write J_m(v)=A_m(v+1)-A_m(v), d_m=J_m(1), d_0=0. For p>v the difference is (p-v)J_l(v)C_r; at p=v it is qB_{v-1}Q_{m-v}; for p<v it is (H_l+q(v-p-1)B_l)J_r(v-p). At v=1 this gives m d_m=sum_{l+r=m-1} l d_l C_r+qQ_{m-1}. For general v set s=m-v+1. Substituting J_l(v)=B_{v-1}d_{l-v+1} and J_r(v-p)=B_{v-p-1}d_s by smaller-size induction, the p>v and p=v terms total B_{v-1}s d_s by the v=1 formula, while p<v totals B_{v-1}(v-1)d_s by the maximal-state formula at size v-1. Thus m J_m(v)=m B_{v-1}d_s, proving the claimed factorization including empty sums at v=1 or v=m. The d_m are coefficientwise nonnegative by this recurrence, and B_m=C_m+sum_{i+j=m}B_i d_j. Summing row jumps with their multiplicities gives Q_m=m C_m+sum_{i+j=m} j B_i d_j. Therefore D=sum d_m x^m obeys

    B=C/(1-D),   [1-x(C+qB)]D'=q x C'.

The scalar factorial-normalized convolutions, nonnegative coefficients, degree bound <=m-1 (first car cannot move backwards), and independent rank/unrank by choosing pivot, preference, interleaving and child ranks follow. For the base asymptotics at q>0, the positive critical point and branch are the b=1+q specialization of the analysis next. The claimed R(1)>1/4 also follows: the explicit forbidden size-three fringe (word 2,2,1) with root pivot 3, left pivot 1 and positive middle allowance fails a unit-decrement test for every incoming threshold (left gets at most 1). In the normalized decorated-tree counting, ignoring all other tests gives U=1+xU^2-x^3/6: exactly one prohibited root fringe has normalized weight 1/6 and no smaller prohibited fringe. Its discriminant 1-4x+(2/3)x^4 is positive on [0,1/4] and nearby; nonnegative coefficients and Pringsheim imply a radius >1/4. Thus B<=U implies the strict bound. All-order mathematical ACCEPT of the aggregate enumeration and analytic claims; not a new original.

## 3. Independent review of the analytic LLT

Introduce independent b>1 in D'=qxC'+bxCD'+qx(B-C)D'. At b=1+q this is exactly the base equation. Since D(0)=0, solving coefficientwise is triangular; B-C=C(D+D^2+...) and all coefficients of D,B-C are nonnegative in q,b by induction on x degree. Thus write A_n(q,b)=n![x^n]B=sum a_{i,j}q^i b^j with a_{i,j}>=0. Substitution b=1+q and the degree bound force i+j<=n-1. The exact PGF of K under tilt q0 is the mixture of z^i((1+q0 z)/(1+q0))^j with weights a_{i,j}q0^i(1+q0)^j/A_n(q0,1+q0). This proves the I+Binomial(J,p) representation with p=q0/(1+q0) and the law-of-total-variance lower bound p(1-p) E J. The corresponding bounds p E J<=E K<=n-1-(1-p)E J follow termwise.

With t=T(x), u=1-D, a=b-q, the real ODE is u_t=-qt/F, F=1-at-qt/u. On the regular branch u<=1 and F<=1-bt. The first loss of regularity occurs by t<=1/b<1, with u bounded below by qt/(1-at) on the final part of the branch (denominator positive and bounded above). The limiting F must be zero; otherwise the regular ODE extends. It is the only first critical point, since a+q/u=b+q(1/u-1)>0 and grows, so F strictly decreases. Also t_*<1/b, u_* in (0,1). The inverse equation t_u=a/q+1/u-1/(qt) has no pole on a compact segment ending at (u_*,t_*). At the critical point t_u=0, t_uu=-1/u_*^2<0. Analytic inversion gives u-u_*=u_* sqrt(2(t_*-t))+O(t_*-t); x=t e^-t has positive derivative there. Consequently B(x)=B_* - B_* sqrt(2t_* /(1-t_*)) sqrt(1-x/R)+O(1-x/R), with R=t_*e^-t_*, B_*=e^t_*/u_*.

No closer positive singularity exists by the regular solution, and coefficient positivity/Pringsheim excludes a closer complex one. At every other point x on |x|=R, D has absolute convergence and |D(x)|<=1-u_*<1. The denominator 1-x[bC+q(B-C)] is nonzero: bC has strictly positive constant and linear terms, hence the triangle bound is strict unless x/R=1. This gives regular holomorphic ODE continuation across the remaining circle, and a dented disk at the sole singularity. For complex parameters near a fixed real pair, start at a regular positive t or u0, solve the inverse ODE on its compact pole-free segment, apply implicit function theorem at t_u=0, and factor t_*-t=(u-u_*)^2 times a nonvanishing analytic factor. This supplies a joint holomorphic normalized Puiseux branch. Away from the branch point use compact regular continuation of the rescaled z=x/R ODE; finite overlapping neighborhoods and uniqueness extend to a common slightly smaller dented disk. The first nonanalytic term is nonzero and the next nonanalytic term has exponent 3/2; analytic constant and linear terms are polynomials. Square-root transfer therefore gives uniformly A_n/n!=L R^-n n^-3/2(1+O(1/n)), L=B_* sqrt(t_* /(2 pi(1-t_*))). The relative error is jointly holomorphic on a sufficiently small parameter neighborhood, so Cauchy estimates justify all fixed-order differentiated asymptotics. This also covers b=1+q.

For fixed q, differentiate the forward ODE with respect to a: W=u_a solves W'=f_u W+f_a, W(0)=0, f_a=-qt^2/F^2<0 for t>0. Hence W<0. At an inverse initial value V=t_a=-W/u_t<0. Its equation V_u=1/q+V/(qt^2) integrated downwards to u_* preserves strict negativity, and t_u=0 at criticality removes the endpoint motion term. Thus R_b<0. Differentiated asymptotics give E J=n(-bR_b/R)+O(1) with positive coefficient, and the mixture supplies positive variance and strictly interior mean fractions uniformly on compact positive q sets. Quasi-powers with analytic h(s)=log[R(q)/R(qe^s)] give the Gaussian limit and all fixed cumulants. For the full Fourier interval, |P_n(qe^{i theta})|<=A_n(q,|1+qe^{i theta}|). On delta<=|theta|<=pi choose b1 strictly between max(1,sup |1+qe^{i theta}|) and b0=1+q; comparison of radii gives uniform exponential decay. Near zero the quadratic real part of h(i theta) is negative by the strict variance. Scaling Fourier inversion and dominated convergence of the centered characteristic function in L1 therefore gives the stated uniform-in-k LLT. Compactness makes the bounds uniform on compact q intervals; this includes any convergent positive tilt sequence.

Finally, f(s)=-log R(e^s) is strictly convex, 0<f'<1. The all-zero coefficient gives 1<=f(s)<=f(0) for s<=0; the all-backward coefficient (n-1)! gives s<=f(s)<=s+f(0) for s>=0. The latter count follows because first car must occupy n and each later car chooses a preference in the occupied top interval, parking at its nearest remaining predecessor; every positive move is essential, with no free successor. These bounds imply the derivative ranges exactly over (0,1). For k_n/n->alpha interior, q_n->q_alpha; applying the LLT at its mean n mu(q_n) and the uniform transfer yields n! L(q_n) R(q_n)^(-n) q_n^(-k_n)/(n^2 sqrt(2 pi sigma^2(q_n))). This proves all claims in the frozen LLT, with no numerical derivative as a premise. The proof and exact recurrence diagnostics are accepted; the analytic theorem is not claimed to be fully formalized.

## 4. Small-support coefficient asymptotics

Write r=1-t, L=-log(1-t), and use D(t,q)=sum_{k>=1}q^k d_k(t) (the functions d_k(t) in this section are not the earlier x-series coefficients). The ODE from section 2 becomes, formally in q,
\[
 D_t=\sum_{j\ge1} q^j t^j r^{-j}(1-D)^{-(j-1)} .
\]
Each d_k(0)=0; d_1=L-t. Inductively each function is a finite linear combination of integer powers of r times nonnegative integer powers of log r: differentiation, multiplication by t^j r^-j, and integration preserve this class. For k>=2 the j=k term of d_k' is t^k r^-k. Every other nonzero term has h>=1 factors d_{i_1},...,d_{i_h} with positive indices summing to k-j. The inductive pole exponents i-1 (for i=1 exponent zero with a log) sum to k-j-h; including r^-j the pole exponent is k-h<=k-1. Integration lowers every positive pole exponent by one except the exponent-one case, which yields only logarithms. Hence
\[
 d_k(t)=\frac{r^{-(k-1)}}{k-1}+
         O(r^{-(k-2)}(1+|L|)^{M_k})\quad(k\ge2)
\]
for some finite M_k in a slit neighborhood. In B=e^t/(1-D) products with two or more factors lose at least one pole order, so the coefficient of q^k has leading singularity e r^{-(k-1)}/(k-1), k>=2. For k=1 it is e^t(L-t).

The inverse tree function has its sole dominant singularity x=1/e and 1-T=sqrt(2(1-ex))+O(1-ex), with a convergent Puiseux series. This follows from t e^-t and positivity, with strict |T(x)|<1 on the rest of the convergence circle. The finite Laurent-log expressions above composed with T are analytic in a dented disk there. Standard power/log transfer gives
\[
 \frac{p(n,k)}{n!}\sim
 \frac{e\,2^{-(k-1)/2}}{(k-1)\Gamma((k-1)/2)}
 e^n n^{(k-3)/2}\quad(k\ge2).
\]
For k=1 the leading log is (e/2)log(1/(1-ex)), giving p(n,1)/n!~(e/2)e^n/n. For k=0 Stirling gives p(n,0)/n!~(e/sqrt(2 pi)) e^n n^-3/2. These constants simplify to c_k in Theorem A, including k=0,1.

## 5. All-order small-support domination

Fixed k transfer alone does not justify summing an infinite family. Let preceq denote coefficientwise domination in the t variable. Let M(z)=sum_{i>=1}M_i z^i be the positive solution M=z/(1-z/(1-M)); equivalently M(1-M)=z and M_i=Cat_{i-1}. By induction d_i preceq M_i r^-i. Indeed the formula for D_t, t^j r^-j preceq r^-j, and the smaller-index bounds give d_i' preceq M_i r^-i exactly by the majorant equation. Integration preserves the claimed bound; more sharply d_i preceq M_i r^-(i-1)/(i-1) for i>=2, while d_1 preceq L preceq r^-1. For products contributing to [q^k](1-D)^-1 with k>=2, use the sharper exponent for any index>=2. If all indices are 1, use L^2 preceq r^-1: its coefficient at m>=2 is 2H_{m-1}/m<=1, since H_{m-1}<=1+(m-2)/2. Thus every product has exponent at most k-1, coefficient majorized by its product of M_i. Summing yields
\[
 [q^k]B(T(x),q)\preceq e\,\mathrm{Cat}_k (1-T(x))^{-(k-1)}\quad(k\ge2).
\]
Here B(T(x),q) denotes the t-coordinate expression composed with T; e^t r^-m preceq e r^-m because the coefficients of r^-m are nondecreasing. All substitutions preserve coefficientwise inequalities.

Put m=k-1. Only 1<=m<=n-2 need be considered. Lagrange inversion, with X a Poisson(n) random variable, gives exactly
\[
 [x^n](1-T)^{-m}
 =e^n\frac mn\,
 \mathbb E\big[\binom{n-1-X+m}{m}{\bf1}_{X\le n-1}\big].
\]
The binomial is at most ((n-X)_++m)^m/m!. For Z=(n-X)_+, the exponential Markov bound gives Pr(Z>=v)<=exp(-v^2/(2n)) for 0<=v<=n (optimize at log(1-v/n), or use the standard Poisson lower-tail Chernoff inequality); above n the probability is zero. Integrating gives E Z^m <= (2n)^{m/2} Gamma(m/2+1). The elementary power bound (Z+m)^m<=2^{m-1}(Z^m+m^m) and m<=n give
\[
 [x^n](1-T)^{-m}\le
 e^n n^{m/2-1}\frac{m2^{m-1}}{m!}
 \big(2^{m/2}\Gamma(m/2+1)+m^{m/2}\big).
\]
By elementary Stirling bounds the last factor is at most C^m m^{1-m/2} for an absolute C. Combining Cat_k<=4^k with the uniform lower bound p(n,0)/n!>=c e^n n^-3/2 proves a summable majorant for p(n,k)/(p(n,0)n^{k/2}): at most C_1^k(k-1)^{1-(k-1)/2} for k>=2, independent of n; k=0,1 bounded by their finite limits. This majorant times A^k is summable for every finite A. Therefore dominated summation gives the locally uniform entire limit Z. The Rayleigh integral follows from its moments 2^{k/2} Gamma(1+k/2) and the gamma duplication formula. At nonnegative convergent lambda, normalized probabilities converge in total variation by the same domination; polynomial moments or exponential moments are also dominated. This proves Theorem A without a saddle-point uniformity assumption at q=0.

## 6. High-tilt reversed polynomial and defect asymptotics

Set s=1/q, y=qx, write C(sy), Dtilde(y,s)=D(sy,1/s)=sum_{k>=1}s^k G_k(y), Btilde(y,s)=B(sy,1/s)=1+sum_{k>=1}s^k U_k(y). These are formal bivariate series because the degree bound <=n-1 holds for P_n and the nonnegative D coefficients are bounded by B. The equation is
\[
 \partial_y Dtilde=\frac{sy C'(sy)}{1-y-E},\qquad
 E=sy C(sy)+y(Btilde-1).
\]
Use r=1-y and L=-log r. Then G_1=L-y, U_1=L, E_1=y(1+L). The coefficient of s^k in this equation is a finite sum of contributions from s^j in the numerator (j>=1, coefficient j C_j y^j) and a product of h E_i's from the geometric denominator expansion, with sum i=k-j and denominator r^(h+1).

Inductively for k>=2 the leading term of both G_k and U_k is r^-(k-1)L^(k-1)/(k-1), in the finite Laurent-log class. To see it, E_i for i>=2 has pole exponent i-1 and log degree at most i-1 at that pole; E_1 has exponent zero and log degree one. The total pole exponent in the derivative contribution is at most h+1+sum(i-1)=k-j+1. Only j=1 reaches k. At that pole its log degree is at most (k-1)-number of indices i>=2, so the unique highest-log contribution has all i=1, giving y^k(1+L)^(k-1)/r^k. Integration gives the asserted leading term, with all other terms either a lower pole or a lower log degree at the leading pole. Multiplying by C(sy) and forming (1-Dtilde)^-1 preserves it, since every product of two or more positive-index components loses pole order. This proves the induction. Coefficient transfer at y=1 for fixed k>=2 yields
\[
 [y^n]U_k \sim \frac{n^{k-2}(\log n)^{k-1}}{(k-1)!}.
\]
Since [y^n]U_k=p(n,n-k)/n!, this is precisely Theorem B's fixed d=k-1; U_1=L gives the exact top coefficient.

There is also a simple exact first-defect identity. From the order-two ODE, G_2'=3y^2/r+y^2(1+L)/r^2 and G_2(0)=0. The expression G_2=L/r-y-L^2+yL-3y^2/2 has that derivative and initial value. Substitution in U_2=G_2+G_1^2+yG_1+3y^2/2 gives U_2=L/r-y. Hence [y^n]U_2=H_n for n>=2. (Here H_n is harmonic.)

## 7. All-order high-tilt domination and sharp windows

The canonical-pair bound has a direct circular proof. On n+1 cyclic spots with n cars, each step i has n+2-i unoccupied preferences (unique lucky choice) and i-1 occupied preferences, each admitting the nearest free predecessor (marked q) and successor (marked 1), which are distinct because at least two holes remain. The weighted count is therefore (n+1) times product_{j=1}^{n-1}(n+1+jq). Rotating the final hole to the extra spot divides by n+1: no directed path crosses that always-free hole and the resulting outcome is exactly a legal linear canonical trace; conversely each such linear trace extends to the circle. Distinct outcomes have distinct canonical budgets for a fixed word. This is the support specialization of A102's signed-outcome product, also reconstructed here. Minimal pairs are a subset, with equality at the all-backward coefficient.

Consequently
\[
 \frac{p(n,n-1-d)}{(n-1)!}
 \le e_d\left(\frac{n+1}{1},\dots,\frac{n+1}{n-1}\right)
 \le \frac{((n+1)H_{n-1})^d}{d!}.
\]
The second inequality counts distinct-index products among all ordered products; it is kernel-checked below with denominator clearing. As (n+1)H_{n-1}/(n log n) is uniformly bounded for n>=2, summable domination on every compact complex lambda set proves convergence of the reversed normalized polynomials to exp(lambda). The limiting defect distribution and all fixed moments follow. This uses all-order domination, not just the leading singularity at each fixed d.

For any polynomial with nonnegative coefficients the q-tilted law is stochastically nondecreasing in q, by the monotone likelihood ratio q2^k/q1^k. Thus K at q_n sqrt(n)->infinity dominates the small-endpoint law at any fixed lambda; as lambda->infinity its probability on any fixed finite set tends to zero (the next higher power in Z suffices). Likewise the defect at (n log n)/q_n->infinity dominates Poisson(lambda) for each fixed lambda. The degenerate lambda=0 limits cover the other directions. This proves the sharp boundedness scales.

## 8. Formal evidence, reproduction and priority

[NaplesEndpoint30.lean](../sims/NaplesEndpoint30.lean), exact blob caec11c8405bc93c887f0c324e315a074424a043, compiled locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), ten named #print axioms reports, only standard propext, Classical.choice, Quot.sound. In particular weighted_defect_bound proves the all-order cleared-denominator coefficient bound for arbitrary factor lists; bitRows is the actual weighted binary-string enumeration and bit_variance proves its unnormalized variance identity for arbitrary natural weights. pole_loss and high_log_loss prove the exact index arithmetic in both inductive singularity arguments. Real probabilities follow by rational scaling/continuity, and the analytic series/transfer and parking bridge are written proofs, not kernel-checked end-to-end.

[check_endpoint30.py](../sims/check_endpoint30.py), exact blob 9afc2f8b0249c41c2e65d90d5561e230b44c6e7d, independent truncated integer convolutions in low q and reversed s. Run python3 check_endpoint30.py --n 200 --k 4: PASS 200 top/one-defect row checks (one-defect from n=2), 990 exact canonical coefficient comparisons and 10 full reversal rows. Floating ratios printed are illustrative only; they are not used in any assertion. The earlier marker checker is independently validated algebraically above rather than claimed re-executed. A57's distinct exact histogram cross-check through n=7 remains separate evidence.

Dated bounded literature comparison, 2026-12-10: arXiv:2610.20267 (Ferrari–Verciani, source of the already verified three originals), arXiv:2311.03549 (optimization of backward steps and number of cars), DOI 10.37236/14080 (fixed-k/permutation-invariant preferences), arXiv:2503.17256 (fixed backward/forward pullback preferences), DOI 10.37236/816 (Cameron–Johannsen–Prellberg–Schweitzer, Rayleigh limit for the number of failed ordinary forward-parking cars) were located and their scope checked by indexed abstract/description. The last Rayleigh result is for a different random variable and ensemble; it is not the tilted mixed-Poisson law here. Searches for aggregate minimal strategy support generating functions and tilted endpoint distributions found no matching theorem. This is a favorable scoped, not exhaustive, literature check; primary full texts not newly inspected. The present theorem is an independent companion, not a new distinct source problem. A57+A30 now supply mathematical ACCEPTs for the exact interior LLT and base dependency; Director may adjudicate remaining external priority. The two endpoint theorems require their own independent mathematical reviews.
