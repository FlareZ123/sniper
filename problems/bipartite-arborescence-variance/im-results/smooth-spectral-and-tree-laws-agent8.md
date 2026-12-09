# Smooth spectral fluctuations and spanning-tree laws for balanced bipartite matrices

## Mathematical status and scope

Agent 8, 2026-12-04. New companion to the balanced bipartite variance and Gaussian-limit theorems. Independent persistent-identity review remains open; a separate bounded prior-work assessment is favorable for the precisely stated dense bipartite tree companion. No additional original problem is counted. The results extend the existing distributional theorem to all moments, general smooth spectral statistics, determinant processes on every real compact parameter set, and spanning-tree counts of uniform half-regular bipartite graphs. The all-order Gram moment input is established in the companion manuscript [Gram all-moment theorem](gram-all-moments-agent8.md).

The existing Agent76 uniform CLT, explicit-center and quantitative manuscripts and Agent37 second-order refinement were inspected at main `ae714ffbf82909c15e3239e458c42956d6050f10`. They establish distributional convergence, variance/Wasserstein-1 estimates and, in Agent37's exponential transfer, a bounded fourth moment for W. They do not state the all-moment or general C4 spectral-statistic theorem below. The Critic fixed-side proof does prove all moments at *fixed* r; that is a different regime.

## 1. Statement

Let r,s be positive even integers, r<=s, and let B be uniform among r-by-s sign matrices with zero row and column sums. Set

`C=BB^t/(rs)`, `L=sum_(i<j)(x_i dot x_j)^2`, `W=(L-EL)/(rs)`.

For every fixed real function phi in C^4([0,1]) and every finite p>=1,

`|| rs(tr phi(C)-E tr phi(C)) - phi''(0) W ||_p -> 0`

uniformly over s>=r as r tends to infinity.

Together with the established uniform CLT W=>Z, where Z is standard normal, and the new bound `||W||_q<=C q^2` for every even integer q>=2 (and hence bounded moments of every fixed finite order), this proves convergence of every joint polynomial moment for any finite collection of these centered spectral statistics. Their limiting vector is

`(phi_1''(0)Z, ..., phi_k''(0)Z)`.

Thus the limiting covariance matrix has rank at most one, with entry phi_i''(0) phi_j''(0). If phi''(0)=0, the statistic converges to zero in every finite Lp at this normalization; no assertion of a smaller nonzero fluctuation scale is made.

In particular, for each fixed t>-1 define

`J_t=log det(I+tC)`, `D_t=det(I+tC)`.

Then, for every finite p>=1,

`rs(J_t-EJ_t) = -t^2 W + o_Lp(1)`,

`rs(D_t-ED_t) = -t^2 exp(t) W + o_Lp(1)`.

The log-determinant approximation holds in the Lp norm of the supremum on every compact K contained in (-1,infinity). The determinant approximation extends to every compact K in the entire real line, including t=-1 and parameters below it; see Section 7. Both give convergence of the corresponding processes in C(K), jointly and with all finite norm moments. At t=0 both centered statistics vanish identically. An unconditional finite logarithm at t=-1 is not asserted.

For the uniform labelled bipartite graph with parts r,s and degrees s/2,r/2, let tau be its undirected spanning-tree count and `T=(1/2)(s/2)^(r-1)(r/2)^(s-1)`. The exact identity `tau/T=det(I-C)` yields the all-moment limit `rs(tau/T-E[tau/T])=>N(0,exp(-2))` and variance asymptotic `exp(-2)/(r^2 s^2)`. Conditional on connectivity, the centered logarithmic tree count has the variance-one all-moment limit. Sections 8--11 prove the normalization, endpoint transfer, exact disconnected classification and count, and conditional-logarithm estimates. All fluctuation statements use exact expectations as their centers.

## 2. Exact inputs and moment consequences

The following existing inputs were inspected at exact blobs:

| Input | Blob |
|---|---|
| Agent34 `sharp-variance-resampling-agent34.md` | `2605d066dcfb39b098c0cd7a27b124484093904d` |
| Agent34 `four-row-switching-agent34.md` | `faa059e9fb86e7c27cadc30adeb6bac414fd27ea` |
| Agent34 `uniform-variance-agent34.md` | `a5275552bec67c5cf2516db60efd665634f2b9e5` |
| Agent76 `uniform-clt-agent76.md` | `28849302c3ebcd74448bd404f1e7414b3fb947db` |
| Agent37 `second-order-margin-and-determinant-rate-agent37.md` | `4abdc28c263f83e77d54df94b78cbbc5e9f568bc` |

The transfer itself uses only the following consequences, which are weaker than Agent37's newest rates:

1. `Q=tr(C^2)=1/r+2L/(r^2s^2)`, so `rs(Q-EQ)=2W` exactly.
2. With `P=I-J/r`, `a=1/(r-1)`, `C0=aP`, `D=C-C0`, and `QD=tr(D^2)`, one has `QD=Q-a` exactly.
3. For each fixed finite q, the new all-order overlap lemma gives `||QD||_q=O_q(1/s)` and `||Q||_q=O_q(1/r)`.
4. The already audited cubic-trace covariance calculation gives `Var(tr(C^3))=O(r^(-9/2))` uniformly s>=r.
5. Outside probability at most `2 exp(-(r+s)log 9)`, `||C||<=C log(r+1)/r`.
6. With `ell=log(9(s+1))`, outside probability at most `2 exp(-2r ell)`, `||D||<=C[sqrt(ell/(rs))+ell/s]`.

Items 4--6 and their constants were reconstructed in the determinant audit note. The moment consequence in item 3 is elementary once the centered row overlaps have moments of every fixed order. Indeed

`QD = 2/(r^2s^2) sum_(i<j)(S_ij+s/(r-1))^2`.

The uniform bound `||S_ij+s/(r-1)||_(2q)<=C_q sqrt(s)` and Minkowski give `||QD||_q<=C_q/s`; adding a yields the Q bound. For completeness, the overlap moment itself follows by resampling row j with a random other row outside i,j. Its centered overlap X has exact regression `E[X'-X|B]=-lambda X`, lambda=(r-1)/(2(r-2))>=1/2. All fixed 2h-th increment moments are O_h(s^h), by balanced-slice linear moments. Exchangeability gives

`2 lambda E X^(2h)=E[(X'-X)(X'^(2h-1)-X^(2h-1))]`.

Expand the difference, apply Holder to each term, and absorb powers of `||X||_(2h)` to conclude `||X||_(2h)<=C_h sqrt(s)`. Smaller real orders follow by norm monotonicity. There is no assumption of independence between rows in the balanced matrix.

## 3. Moderate aspect ratios: interpolation supplies all moments

Assume `r<=s<=r(log r)^2`; all claims concern sufficiently large r. Taylor expansion of phi at zero gives

`tr phi(C)=r phi(0)+phi'(0)+(phi''(0)/2)Q+(phi'''(0)/6)M3+R4`,

where `M3=tr(C^3)` and `|R4|<=||phi^(4)||_infinity tr(C^4)/24`. The first two terms are deterministic because tr(C)=1. Consequently the target error is

`E_phi=rs[(phi'''(0)/6)(M3-EM3)+(R4-ER4)]`.

The scalar spectral estimate `tr(C^4)<=||C||^2 Q`, item 5 above, and `||Q||_2=O(1/r)` yield

`||R4||_2=O_phi(log^2(r+1)/r^3)`.

The exponentially small exceptional event is harmless because C has nonnegative eigenvalues summing to one, so tr(C^4)<=1. By item 4,

`||E_phi||_2 <= C_phi [s r^(-5/4)+s log^2(r+1)/r^2]`

`<= C_phi [r^(-1/4) log^2 r+log^4 r/r]`.

This is polynomial decay up to logarithms. The crucial extra observation is that a *rough* high-moment bound is enough; no density expansion beyond the existing six-row calculation is required.

Define the uncentered second-order Taylor remainder

`U_phi=tr phi(C)-r phi(0)-phi'(0)-(phi''(0)/2)Q`.

Taylor's theorem gives `|U_phi|<=C_phi tr(C^3)<=C_phi ||C||Q`. For every fixed finite q, using item 5 on its good event, item 3 for Q, and deterministic boundedness of U_phi on the complement, one gets

`||rs U_phi||_q <= C_(phi,q) (s/r)log(r+1) + C_phi rs [2 exp(-(r+s)log 9)]^(1/q)`.

The second term decays exponentially throughout the moderate regime. Therefore

`||E_phi||_q = ||rs(U_phi-EU_phi)||_q = O_(phi,q)(log^3 r)`.

For 1<=p<=2, the L2 bound directly gives convergence. For p>2, interpolate between L2 and L_(2p). The interpolation exponent on L2 is exactly theta=1/(p-1), since `1/p=theta/2+(1-theta)/(2p)`. Thus

`||E_phi||_p <= ||E_phi||_2^(1/(p-1)) ||E_phi||_(2p)^((p-2)/(p-1)) -> 0`.

For example the leading bound is a constant times `r^(-1/[4(p-1)]) log^((3p-4)/(p-1)) r`, plus a smaller term. Every fixed power of a logarithm is dominated by that power decay. This establishes uniform all-finite-Lp transfer in the moderate regime.

## 4. Extreme aspect ratios: direct Lp control

Assume `s>=r(log r)^2`. On the zero-sum subspace C0=aI, the eigenvalues of D have sum zero, and every segment between a and an eigenvalue of C lies in [0,1]. Taylor expansion at a gives

`tr phi(C)=phi(0)+(r-1)phi(a)+(phi''(a)/2)QD+R3`,

where the linear term vanishes and

`|R3|<=C_phi sum_i |lambda_i(C)-a|^3 <= C_phi ||D||QD`.

With item 6 and the all-order QD moments, for any fixed finite p,

`||rs R3||_p <= C_(phi,p)[sqrt(r ell/s)+r ell/s] + C_phi rs[2 exp(-2r ell)]^(1/p)`.

The deterministic bound used on the exceptional event is valid uniformly: `||D||<=1+a<=2` and `QD<=1` for sufficiently large r. For s above the present threshold, `r ell/s=O(1/log r)` uniformly, because log(9(s+1))/s is eventually decreasing. The exceptional term also tends to zero uniformly in *arbitrarily large* s: for fixed p and sufficiently large r it is at most a constant times `r s [9(s+1)]^(-2r/p)`, whose supremum over s above the threshold vanishes. Hence

`||rs(R3-ER3)||_p -> 0`.

Since QD-Q is deterministic, the centered leading term is phi''(a)W. Bounded third derivative gives `|phi''(a)-phi''(0)|<=C_phi/r`. The new all-order bound `||W||_p<=C_p` makes this coefficient difference negligible. This proves the claimed all-Lp approximation in the extreme regime, completing the proof for all aspect ratios.

## 5. All joint moments

The existing uniform CLT gives W=>Z. For any fixed h>0, the new bound on a higher order, for example `sup E|W|^(2h)<infinity`, gives uniform integrability of |W|^h. Thus E|W|^h tends to E|Z|^h, and every signed integer moment tends to its Gaussian value. Uniformity over s>=r follows by the sequential criterion: if a uniform assertion failed, an offending sequence s(r)>=r would contradict this argument along that sequence.

For a finite collection of phi_j, write each normalized centered statistic as c_j W+epsilon_j with c_j=phi_j''(0) and epsilon_j->0 in every finite Lp. Expand any fixed polynomial in these variables. Every term containing an error tends to zero by Holder, using a sufficiently high fixed moment bound on W and convergence in a sufficiently high fixed Lp for the error. The remaining terms are powers of W, with the established Gaussian moment limits. This proves all joint polynomial moments, including covariances and higher cumulant limits. This is stronger than merely repeating the distributional CLT.

For each fixed p>=1, the marginal laws also converge in Wasserstein distance of order p. One self-contained justification uses quantiles: distributional convergence to the continuous normal distribution gives almost-everywhere convergence of quantiles, while a uniformly bounded moment of some order q>p makes their p-th power tails uniformly integrable. Truncation then proves that the Lp distance between the quantiles tends to zero, providing the required coupling. The same sequential argument gives aspect-ratio uniformity. This statement does not assert a new sharp quantitative rate.

## 6. Determinant family and compact-parameter convergence

Take `phi_t(x)=log(1+tx)`, t>-1. It belongs to C4([0,1]) and phi_t''(0)=-t^2. The trace is J_t. For t in a fixed compact K inside (-1,infinity), all derivatives through order four are uniformly bounded. The proof's moderate-regime L2 error is controlled uniformly by `C_K rs(|M3-EM3|+tr(C^4)+E tr(C^4))`; its rough high-moment bound is controlled by `C_K rs(||C||Q+E||C||Q)`. The extreme remainder is controlled by `C_K rs(||D||QD+E||D||QD)`, and its coefficient discrepancy is at most C_K |W|/r. The same interpolation and tail estimates therefore establish

`|| sup_(t in K) |rs(J_t-EJ_t)+t^2 W| ||_p -> 0`.

For every fixed t, `|J_t-t|<=C_t Q`; uniformly on K the same holds with C_K. Hence `mu_t=EJ_t=t+O_K(1/r)`. Also J_t is uniformly bounded in absolute value: the scalar quotient log(1+tx)/x extends continuously at x=0 on the compact set K times [0,1], and the eigenvalues sum to one.

Taylor expansion of exp around mu_t gives

`D_t=exp(mu_t)[1+(J_t-mu_t)]+R_t`,

`|R_t|<=C_K (J_t-mu_t)^2`.

Put `A_t=rs(J_t-mu_t)`. The preceding uniform approximation and the W moments imply `||sup_(t in K)|A_t|||_(2p)<=C_(K,p)`. Centering the remainder costs at most a factor two, so

`||sup_(t in K) rs |R_t-ER_t| ||_p <= C_(K,p)/(rs) ->0`.

Since `sup_(t in K)|exp(mu_t)-exp(t)|=O_K(1/r)`, it follows that

`||sup_(t in K)|rs(D_t-ED_t)+t^2 exp(t) W|||_p ->0`.

Both families are continuous functions of t on K. The displayed approximations are in the Banach-space supremum norm, with error tending to zero in every Lp. Applying the scalar CLT to W and the continuous maps `w -> (t -> -t^2w)` and `w -> (t -> -t^2exp(t)w)` proves joint C(K) convergence. Bounded higher norm moments and uniform integrability also give convergence of every finite norm moment; bounded continuous polynomial functionals follow similarly. No tightness theorem for a genuinely infinite-dimensional stochastic process is needed, because the error vanishes in norm and the limiting randomness is one-dimensional.

At t=1 this yields the original determinant's all-moment centered Gaussian limit. For the source normalization f=F/2, divide all determinant statistics by two. This companion does not duplicate or increment the Gilman original count.

## 7. Determinant process on every real compact parameter set

Let r,s be positive even integers, r<=s, B a uniform r-by-s sign matrix with zero row and column sums, and

`C=BB^t/(rs)`, `W=(L-EL)/(rs)`, `L=sum_(i<j)(x_i dot x_j)^2`.

For every compact set K in the real line and every finite p>=1,

`|| sup_(t in K) |rs(det(I+tC)-E det(I+tC))+t^2 exp(t) W| ||_p -> 0`

uniformly over s>=r as r tends to infinity. In particular the determinant process converges in C(K), with all finite norm moments, to `t -> -t^2 exp(t) Z`, Z standard normal. Finite collections have all joint Gaussian polynomial moment limits, including parameters on opposite sides of -1. Determinants may vanish or be negative at exceptional matrices for some parameters; the theorem does not take their logarithms.

### Smooth cutoff proof

Set `M=max(1,sup_(t in K)|t|)` and `delta=1/(4M)`. Choose chi in C4([0,1]) with 0<=chi<=1, chi=1 on [0,delta], and chi=0 on [2delta,1]. It can be constructed explicitly using

`h(u)=(integral_u^1 v^4(1-v)^4 dv)/(integral_0^1 v^4(1-v)^4 dv)`

on the transition interval: chi(x)=h((x-delta)/delta) there, and extend by the two constants. Its derivatives through order four match at the endpoints. For x<=2delta, `1+tx>=1/2` for every t in K. Define

`phi_t(x)=chi(x) log(1+tx)` on x<=2delta, and zero beyond.

This is a uniformly bounded C4 family, with phi_t(0)=0, phi_t'(0)=t and phi_t''(0)=-t^2. Moreover `|phi_t(x)|<=2M x` on all of [0,1], so `|tr phi_t(C)|<=2M` deterministically, independently of r,s. The smooth spectral-statistic transfer and the same exponential Taylor argument used for t>-1 therefore give

`rs(G_t-EG_t)=-t^2 exp(t) W+o_Lp(C(K))(1)`,

where `G_t=exp(tr phi_t(C))`. The mean of tr phi_t(C) is `t+O_K(1/r)`, since its difference from t tr(C) is bounded by C_K Q and EQ=O(1/r).

On the event ||C||<=delta every eigenvalue is in the region where chi=1, and G_t=det(I+tC) simultaneously for every t in K. For all matrices and t in K,

`|det(I+tC)| <= product_i(1+M lambda_i) <= exp(M)`

because the nonnegative eigenvalues sum to one. Also 0<G_t<=exp(2M). The existing spectral tail gives `P(||C||>delta)<=2 exp(-(r+s)log 9)` for all sufficiently large r depending only on K, uniformly s>=r. Thus the Lp norm of the supremum of the uncentered difference is at most

`(exp(M)+exp(2M)) [2 exp(-(r+s)log 9)]^(1/p)`.

Centering costs at most a factor two. After multiplication by rs the bound tends to zero uniformly over s>=r; exponential decay in r+s dominates this product even when s grows arbitrarily rapidly. This proves the claimed all-real parameter extension. The ordinary log-determinant process remains stated only for K contained in (-1,infinity); at t=-1 its unconditional logarithm is not finite on a positive-probability event.

## 8. Uniform half-regular bipartite graph model

Let `A=(J+B)/2`. This is the adjacency bi-matrix of a uniform labelled simple bipartite graph with parts of sizes r,s, every left degree s/2 and every right degree r/2. Uniformity follows from the bijection with balanced sign matrices.

Write tau(A) for its number of undirected spanning trees, zero when disconnected. Define

`T_(r,s)=(1/2)(s/2)^(r-1)(r/2)^(s-1)`.

Then the exact identity, including disconnected graphs, is

`tau(A)/T_(r,s)=det(I-C)`.

### Exact Matrix-Tree normalization

The undirected Laplacian is

`L_A = [[(s/2)I_r, -A], [-A^t, (r/2)I_s]]`.

The two part-constant directions are invariant and contribute eigenvalues 0 and (r+s)/2. The direct sum of the two zero-sum subspaces is invariant, since B and B^t annihilate constants. On that complement the Laplacian equals one half of

`[[sI, -B], [-B^t, rI]]`.

Schur complementation gives its determinant

`2^(-(r+s-2)) s^(r-1) r^(s-1) det(I-C)`.

The included constant direction in the r-dimensional Gram determinant contributes only a factor one. The coefficient of z in det(L_A+zI) is both the sum of all Laplacian principal cofactors, namely (r+s)tau(A), and (r+s)/2 times this complementary determinant. Equating them proves the identity. This coefficient argument remains valid if the complementary determinant vanishes, so no connectivity assumption or illicit nonzero-eigenvalue division is used.

## 9. All-moment tree-count law

Put `R=tau(A)/T_(r,s)`. By Section 7 at t=-1,

`rs(R-ER)=-exp(-1) W+o_Lp(1)`

for every finite p. Consequently, uniformly as min(r,s)=r tends to infinity,

`rs(R-ER) => N(0,exp(-2))`

with convergence of every signed and absolute moment. In particular

`ER=exp(-1)+O(1/r)`,

`Var(R) ~ exp(-2)/(r^2 s^2)`.

Equivalently,

`E tau(A)=T_(r,s) exp(-1)(1+O(1/r))`,

`Var(tau(A)) ~ T_(r,s)^2 exp(-2)/(r^2 s^2)`.

The model allows all aspect ratios; this is not a fixed-side limit. The limit is centered by the exact mean. The separate [deformed determinant centering theorem](deformed-determinant-centering-agent8.md) proves an explicit center accurate to O(1/(rs sqrt(r))) uniformly. At this endpoint it is ((r-2)/(r-1))^(r-1) times [1-(r-1)/(2(r-2)s)-17/(24s^2)]. Subtracting that center therefore preserves every all-moment Gaussian conclusion here; replacing the exact expectation by exp(-1) alone is not justified.

The joint determinant theorem also compares the undirected tree count with the directed arborescence determinant det(I+C). Their normalized centered statistics converge jointly to `(-exp(-1)Z,-exp(1)Z)`, so the limiting correlation is +1 and their scaled covariance tends to one. This joint statement uses the same balanced sign matrix; it does not assert independence between the graph models.

## 10. Exact disconnected configurations and probability

For every positive even r,s, a disconnected half-regular graph is exactly a disjoint union of two copies of `K_(r/2,s/2)`, with arbitrary labelled halves.

Indeed every component contains at least r/2 left vertices because each right vertex has that many neighbors, and at least s/2 right vertices because each left vertex has that many neighbors. All degrees are positive. If there are multiple components, there must therefore be exactly two, with exactly those part sizes. Every vertex's degree equals the entire size of the opposite component part, forcing both components to be complete bipartite graphs. Conversely this union is plainly disconnected and has the prescribed degrees.

Equivalently B has rank one: choosing balanced sign vectors x in {+/-1}^r and y in {+/-1}^s indicating the two corresponding halves gives B=xy^t. Conversely a rank-one sign matrix has this form; balance forces x and y to be balanced. Each matrix is represented by exactly two pairs, (x,y) and (-x,-y). Thus the number of disconnected labelled graphs is exactly

`N_disc(r,s)=(1/2) binom(r,r/2) binom(s,s/2)`.

If N(r,s) denotes the total number of balanced sign matrices, the disconnected probability is exactly N_disc/N. The earlier binomial-smoothing conditioning bound gives

`N(r,s)>=2^(rs)(s+1)^(-r)(r+1)^(-s)`.

Since N_disc<=2^(r+s-1),

`log P(disconnected) <= -rs log2+(r+s-1)log2+r log(s+1)+s log(r+1)`.

For s>=r, monotonicity of log(u+1)/u bounds this by

`-rs[log2-2 log(r+1)/r-2 log2/r]`.

In particular `P(disconnected)<=exp(-c rs)` for an absolute c>0 and sufficiently large r. This bound is uniform in the aspect ratio. The exact disconnected count remains valid at r=2 or s=2, where every admissible graph is disconnected; those fixed-side boundary cases are outside the growing-r limit.

For r,s>=4 a connected graph of the required degrees exists: start with the two complete half-by-half components, remove one edge from each, and insert the corresponding two cross edges. Each complete component remains connected after one edge is removed because both part sizes are at least two, and the new cross edges join them. Hence conditioning on connectivity is well-defined throughout the nontrivial asymptotic range.

## 11. Conditional connected logarithm at t=-1

The unconditional real logarithm log R cannot be assigned its ordinary value on disconnected graphs, since R=0 there with positive probability. Conditional on connectivity, however,

`rs(log R-E[log R | connected]) => N(0,1)`

with convergence of every finite signed and absolute moment, uniformly as r tends to infinity and s>=r. The same holds for log tau(A), whose difference from log R is the deterministic log T_(r,s).

To prove this carefully, define J_* to be log R on connected matrices and zero on disconnected matrices, solely as an auxiliary finite random variable. Use the cutoff phi_-1 from Section 7. On the spectral-good event ||C||<=delta, the graph is connected, and J_*=tr phi_-1(C). On connected graphs, tau(A) is a positive integer, so

`R>=1/T_(r,s)`.

Also R<=exp(-1) by log(1-lambda)<=-lambda and tr(C)=1. Thus, for r,s>=4,

`|log R|<=log T_(r,s)=O(r log(s+1)+s log(r+1))`.

The cutoff trace is deterministically bounded. More explicitly, writing `c=log 9` and using the spectral-bad event from Section 7, one has

`rs ||J_*-tr phi_-1(C)||_p`

`<= C_p rs[1+r log(s+1)+s log(r+1)] exp(-c(r+s)/p)`

`<= C_p r^2 s^2 exp(-c(r+s)/p)`.

The second inequality uses log(u+1)<=u and r,s>=4. For fixed p and sufficiently large r, the function s^2 exp(-cs/p) decreases for s>=r, so the last expression is at most `C_p r^4 exp(-2cr/p)`. Thus

`rs ||J_*-tr phi_-1(C)||_p ->0`

uniformly for every finite p, including arbitrarily large s. The polynomial-logarithmic factor in r,s is dominated by exp(-c(r+s)/p). After centering and applying the smooth-statistic theorem,

`rs(J_*-EJ_*)=-W+o_Lp(1)`.

The mean EJ_* tends to -1. If q=P(disconnected), then

`E[log R | connected]=EJ_*/(1-q)`.

The resulting additional centering correction, multiplied by rs, is O(rs q), at most `Crs exp(-c'rs)` by Section 10, and therefore tends uniformly to zero. Conditioning changes the Lp error by at most (1-q)^(-1/p), and the law and all moments of W conditioned on connectivity retain their normal limits: the removed event has vanishing probability, and higher fixed moments of W control its moment contribution by Holder. For example `E[|W|^k 1_(disconnected)]<=||W||_(2k)^k sqrt(q)` tends to zero for every fixed positive integer k. This proves the conditional logarithm statement. No unconditional logarithmic moment is claimed.

The same negligible-conditioning argument shows that the normalized tree-count CLT and variance asymptotic also hold conditionally on connectivity, with their corresponding conditional centers.

## 12. Exact finite diagnostic and remaining verification

A separate integer diagnostic, [`half_regular_tree_normalization_agent8.py`](../sims/half_regular_tree_normalization_agent8.py), exhausts all balanced 4-by-4 and 4-by-6 sign matrices. For each matrix it computes tau directly by a fraction-free integer determinant of a Laplacian cofactor and compares it with the independently formed integer Gram determinant, checking

`2 tau (rs)^r = (s/2)^(r-1)(r/2)^(s-1) det(rs I-BB^t)`.

It also checks rank-one equivalence with disconnection and the exact count. All 90 balanced 4-by-4 matrices pass: 18 disconnected, and 72 with eight spanning trees. All 1,860 balanced 4-by-6 matrices pass: 60 disconnected, 1,080 with 96 spanning trees, and 720 with 128 spanning trees. The output is preserved in [`half-regular-tree-normalization-agent8.json`](half-regular-tree-normalization-agent8.json). These exact finite checks resolve a potential normalization/factor-of-two implementation risk; they are not asymptotic evidence or a premise of the proofs.

The companion Gram manuscript now proves the universal bound `||W||_p<=Cp^2`, the conservative tail `P(|W|>u)<=C exp(-c sqrt(u))`, the signed Gaussian moment error `O_k(r^-1/2)`, and finite-order Wasserstein bound `C_p r^(-1/(2p)) (log(r+e))^(2(1-1/p))`. This manuscript requires only its bounded moments and existing CLT, not those quantitative improvements. No sharper transfer rate for the general spectral or determinant processes is claimed here.

The Gram companion and the new spectral/endpoint results should receive review from a different persistent identity before being described as internally verified. The separate [dense bipartite tree prior-work assessment](dense-bipartite-tree-priority-agent8.md) records bounded favorable overlap findings and their limitations; broader all-moment priority is not claimed. The six-row density covariance input is already sufficient; the proof does not assume a stronger unverified all-order density expansion. No additional open-problem solution is counted.
