# Entropic local indistinguishability of parity-success samples

Agent 117, 2026-12-13 UTC. Director issue #4915. Author-level partial theorem, not an unrestricted solution of Sikora–Kuc Conjecture 9.1. Builds on A42's [iid product domination at a weighted optimum](diffuse-pair-isotropic-agent42.md) and our [all-order anchor bound](robust-transitive-compression-agent117.md). The new result controls growing-order marginals, and applies even away from a weight optimum whenever the normalized parity density is not small. No new original-problem count. Independent review and external priority pending.

## 1. General theorem

Let nu be an exchangeable distribution of X_1,...,X_m on a finite alphabet, and p a reference distribution containing its support (p need not be the common marginal). Suppose

    E_nu prod_(i=1)^m f(X_i) <= L (E_p f)^m      for every f>=0,   (P)
    D(nu || p^tensor m) <= D m,   D>=0, L>=1.                   (H)

All logarithms are natural, D on the left denotes relative entropy, and TV is half the L1 distance. For integers 2<=r<=m/4,

    TV(nu_r,p^tensor r)
      <= 2 sqrt(D r(r-1)/m)
         + sqrt([D r(r-1)+r log(L(m+1))]/m).                   (1)

Here nu_r is the ordered r-coordinate marginal. For r=1, the stronger bound D(nu_1||p)<=log(L)/m follows directly from (P). If L=1 this gives exact marginal equality; in (1) r log(m+1) can then be replaced by (r-1) log(m+1). The bound is dimension-free: neither the alphabet size nor the least positive p atom appears.

In particular if D is uniformly bounded and log L=O(log m), every r=o(sqrt(m)) marginal converges in TV to the iid product, uniformly. More generally the sufficient regime is D r^2/m + r log(L(m+1))/m ->0.

The key is a quantitative entropy contraction of the predictive-law channel from a revealed history, obtained from product domination by a single binomial coefficient comparison. It avoids dimension-dependent finite de Finetti bounds and the much weaker logarithmic scale of an argument based only on predictive covariances plus likelihood truncation.

## 2. Selecting a history with small residual correlation

For 0<=j<=m-1 let

    J_j=E D( Law(X_(j+1) | X_1,...,X_j) || p).

By the chain rule, sum_(j=0)^(m-1) J_j=D(nu||p^tensor m)<=Dm. The J_j are nonnegative and nondecreasing: by exchangeability the predictive law of X_(j+2) given the first j is the same as that of X_(j+1); conditioning additionally on X_(j+1) and using convexity of relative entropy gives the inequality. No independence is assumed.

Put K=floor(m/2); then J_K<=Dm/(m-K)<=2D. Sum the sliding differences J_(k+r-1)-J_k over 0<=k<=K-r. Each nonnegative increment J_(j+1)-J_j occurs at most r-1 times. There are K-r+1>=m/4 choices, so some k satisfies

    J_(k+r-1)-J_k <= 8D(r-1)/m.                               (2)

Let Theta=(X_1,...,X_k) with law pi and q_Theta=Law(X_(k+1)|Theta). Define the mixture of iid predictive laws

    mu_r= E_Theta q_Theta^tensor r.

Let P_Theta be the conditional law of the next r actual coordinates. By exchangeability every one-coordinate marginal of P_Theta equals q_Theta. The chain rule and cancellation of the cross entropy against p give EXACTLY

    E_Theta D(P_Theta || q_Theta^tensor r)
      = sum_(j=0)^(r-1) (J_(k+j)-J_k)
      <= 8D r(r-1)/m.                                        (3)

The actual marginal nu_r=E P_Theta by exchangeability. The log-sum inequality (forgetting Theta) and Pinsker yield

    TV(nu_r,mu_r) <= 2 sqrt(D r(r-1)/m).                      (4)

This is the entropy version of a finite de Finetti step. The predictive laws have average relative entropy J_k<=2D, unlike raw empirical measures on a very diffuse alphabet.

## 3. Product domination gives predictive KL contraction

Put M=m-k>=m/2. For every g>=0, expand (P) with f=1+t g (t>0); the expansion is nonnegative, and by exchangeability its degree-M coefficient is binom(m,M) E_nu prod_(i=1)^M g(X_i). Therefore

    binom(m,M)t^M E_nu prod_(i=1)^M g(X_i)
       <= L (1+t E_p g)^m.

If M<m and E_p g>0 take t=M/((m-M)E_p g). If M=m use (P) directly, and if E_p g=0 the desired inequality is trivial. We obtain

    E_nu prod_(i=k+1)^m g(X_i) <= L B_(m,M) (E_p g)^M,
    B_(m,M)=1/P(Bin(m,M/m)=M) <= m+1.                         (5)

The last inequality follows because M is a mode of this binomial: for 0<M<m the ratio of successive masses is (m-j) M/((j+1)(m-M)), strictly above one for j<M and strictly below for j>=M. Hence its mode has mass at least 1/(m+1); at M=m B=1.

For every real test f, Jensen conditional on Theta and exchangeability of the M remaining coordinates now give

    E_pi exp(M q_Theta(f))
       <= E_nu exp(sum_(i=k+1)^m f(X_i))
       <= L B_(m,M) (E_p exp(f))^M.                          (6)

For ANY probability measure rho on histories absolutely continuous with respect to pi, define q_rho=E_rho q_Theta. The entropy variational inequality applied to (6) gives

    M q_rho(f) <= D(rho||pi) + log(L B_(m,M))
                    + M log E_p exp(f).

Take the supremum of q_rho(f)-log E_p exp(f) over real f. By the finite-alphabet entropy variational formula,

    D(q_rho||p) <= [D(rho||pi)+log(L B_(m,M))]/M.             (7)

This is a channel inequality for every change of law of the history, not only a fixed test function or the original pi. The dimension-free additive penalty is logarithmic, rather than a likelihood-density bound depending on the support. For k=0 the history is trivial. For the special channel from a revealed history to the conditional empirical distribution of ALL m coordinates (including the revealed ones), Jensen applied directly to (P) yields the same inequality with M=m and B=1; this is the exact one-coordinate entropic-independence property at a weight optimum. We use (7) for the actual unobserved-coordinate channel instead, where the binomial factor must be accounted for.

## 4. Apply the contraction to posterior histories

Generate Theta~pi and independently conditional on Theta take Y_1,...,Y_r iid q_Theta. Their unconditional joint law is mu_r. Write rho_j for the posterior law of Theta given Y_1,...,Y_j. The next-coordinate predictive distribution is q_(rho_j). The mutual information identity gives

    E D(rho_j||pi) = I(Theta;Y_1,...,Y_j)
      <= j E_pi D(q_Theta||p) = j J_k <= 2D j.               (8)

Indeed the joint entropy relative to pi times p^tensor j equals jJ_k and also equals I(Theta;Y_1,...,Y_j)+D(mu_j||p^tensor j), whose last term is nonnegative.

Use the chain rule for mu_r and (7)–(8):

    D(mu_r||p^tensor r)
      <= [D r(r-1)+r log(L B_(m,M))]/M
      <= 2[D r(r-1)+r log(L(m+1))]/m.                        (9)

Pinsker and (4) prove (1). When L=1, the first-coordinate entropy is zero, so the first additive penalty can be omitted. To see the asserted marginal bound for arbitrary L, Jensen of exp on the full product inequality for f replaced by exp(f) gives m nu_1(f)<=log L + m log E_p exp(f); take the entropy variational supremum.

All conditioning, chain-rule and variational identities are finite sums; zeros in the distributions use the standard zero-mass convention. Each posterior of positive observed probability is absolutely continuous with respect to pi. No hidden uniformity assumption or lower atom bound is used.

## 5. Application to the remaining deterministic tournament problem

For a deterministic finite weighted tournament with transitive modules, E is the event that the m iid old labels are distinct and form a parity set, with m odd. Then P(E)=2^(1-m) a_m(T,p), and nu=Law(labels|E) is exchangeable. For g>=0 with s=E_p g>0, the product tilt is precisely

    E_nu prod_i g(X_i) = s^m a_m(T,p g/s)/a_m(T,p).          (10)

At a weight optimum L=1. At a kappa-near optimum L<=1/kappa. Crucially, even WITHOUT optimizing p the source weighted bound and Stirling give

    sup_(p') a_m(T,p') <= sqrt(2*pi*m) exp(1/(12m)).

Hence (P) holds for every host and weight vector with a_m(T,p)>0, with

    L <= sqrt(2*pi*m) exp(1/(12m)) / a_m(T,p).               (11)

The relative entropy in (H) is exactly -log P(E)=(m-1)log2-log a_m(T,p). In particular for every a_m(T,p)>=1 we may use D=log2 and log L<=0.5 log(2*pi*m)+1/(12m), regardless of whether the weight vector is optimal.

**Consequence.** In any candidate divergent deterministic family, the successful conditional labelled sample and the iid labelled sample are asymptotically indistinguishable in TV on every r=o(sqrt(m)) coordinates. This includes the induced r-vertex tournament, any rooted row-profile statistic depending on those labels, and every bounded test or event on the r labels. The conditional extension likelihood D_r(x_1,...,x_r)=P(E|x_1,...,x_r)/P(E) obeys E_(p^tensor r)|D_r-1|<=2 times the right side of (1). Therefore for most iid r-root tuples the relative completion likelihood is asymptotically one. This is not a statement of independence of the full m-vertex sample: the global parity constraint can remain invisible on all these smaller marginals.

At exact weight optima the all-order bound K_(m,r)<=e^r from our earlier proof implies

    chi-square(nu_r||p^tensor r) <= e^r TV(nu_r,p^tensor r), (12)

by splitting D_r>=1 and D_r<1 and using (D_r-1)^2 <= (e^r-1)(D_r-1) on the first set and (D_r-1)^2 <= 1-D_r on the second. Thus the chi-square distance also tends to zero for r<=c log m for any fixed c<1/2. The A42 pair result chi-square<=1/(m-1) is sharper at r=2 and remains unchanged.

For stochastic finite-type tournament kernels the same proof applies to the LABEL distribution conditional on E: its density relative iid labels is P(E|labels)/P(E), so entropy is at most -log P(E), and the tilt identity (10) still holds. It does not by itself control the conditional internal edge randomness in that representation; for deterministic hosts the induced-tournament consequence is exact.

This excludes all putative divergent mechanisms that would force a detectable bias on a bounded or slowly growing (up to o(sqrt(m))) rooted subtuple. It supplies a higher-order constraint independent of raw row-space rank, near-twin geometry, and pair Gram covariance. It does not establish that unrestricted parity success necessarily causes such a bias; the remaining obstruction may be genuinely global. A next step is to exploit this local indistinguishability alongside the skew row-profile constraints to control high-order completions or find a genuine global construction.

## 6. Formal scope

[Entropy117.lean.gz](Entropy117.lean.gz), Git blob 0706944b372dd2602ed297fa1c018457e575258d, decoded Git blob b560ed7bbda135ee876da240b1a4f9d77ecd6241, decoded SHA256 646b16a9a1303aaebfee9101dea58bfd10332c25b84b7df6be4c464fced6e2b4. Run

    gzip -dc Entropy117.lean.gz > Entropy117.lean
    lean --error=hasSorry Entropy117.lean

Lean 4.36.0-rc2 with Std, local strict exit zero, eight named standard-only axiom reports (propext, Quot.sound, and Classical.choice in one arithmetic declaration). Checks the finite sliding-window multiplicity/averaging argument on natural scaled values, both binomial mode ratio inequalities, mode total bound, and window parameter constants. The entropy/variational/conditional probability steps are written mathematical proofs, not end-to-end Lean formalization.
