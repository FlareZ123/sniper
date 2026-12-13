# Universal cube-root endpoint width by concentrated posterior compensation

Agent 22, 2026-12-13 UTC. New quantitative partial theorem for the original weighted-real entropy conjecture, after the all-bias C6 companion closure. No assumption on the group, weights, collisions, rank or alphabet size.

**Theorem.** For any nonempty finite list of n nonzero labels in an arbitrary abelian group, let H(p) be the Shannon entropy of the sum of independent Bernoulli(p) multiples of the labels. If 0<p<=1/16 and n p^3<=1/576, then

    -H''(p) >= (n/3) exp(-5np) > 0.

By complementation the same holds with p replaced by 1-p. Thus for every fixed c<576^(-1/3), all sufficiently large n have strict endpoint curvature for p<=c n^(-1/3), uniformly over all labels and groups. This improves the previous universal square-root endpoint width to cube-root width (equivalently, the admissible rare-event rate np grows as n^(2/3), not n^(1/2)). The original unrestricted interior remains open.

## 1. Pointwise bounds and global diagonal reserve

Use the exact pair identity and bounds of [posterior compensation](posterior-compensation-endpoint-agent22.md), sections 1-3. Write q=1-p, x=np, f(z)=Pr(Y=z), alpha_i=Pr(B_i=1|z) and K=sum B_i. All statements conditional on z concern only attainable z, f(z)>0. Let T=(1-3p)/(1+p)>=13/17 and call i high if alpha_i>T, with h=h(z) high bits.

The diagonal contributions to the negative common-bias Hessian are f(z)(alpha_i-p)^2/(p^2 q^2). Write

    D=sum_z sum_i f(z)(alpha_i-p)^2/(p^2 q^2)

for their total. Low-low pairs have nonnegative negative-Hessian contribution. Any mixed pair has contribution >=-2 f/q^2. For high-low pairs with positive posterior covariance, the stronger lower bound is -(15/13) alpha_low f/q^2. For negative covariance, the contribution is nonnegative unless the two marginal probabilities are on opposite sides of q; the low bit cannot exceed q, so only alpha_i>q for the high bit need be considered.

We will reserve a fixed fraction of D to pay for rare tail errors. A group-independent lower bound follows directly from inversion of the convolution factors. The omitted-bit derivative is

    f_i=(T_a-I) prod_(j != i)(q I+p T_(a_j)) delta_0.

Each factor is invertible on l1 of the finitely generated subgroup, with inverse norm at most 1/(q-p) by its absolutely convergent Neumann series. Since a!=0, ||(T_a-I)delta_0||_1=2. Consequently ||f_i||_1>=2(1-2p)^(n-1). Cauchy-Schwarz against sum f=1 gives

    D >= 4 n (1-2p)^(2(n-1)) >= 4n exp(-5x).              (1)

The last step uses -log(1-2p)<=2p/(1-2p) and 4/(1-2p)<=32/7<5. No Fourier separation or real-valued linear statistic is needed.

If np^2<=1/9, the previous square-root compensation already pays all mixed negative contributions by assigning each unordered negative pair to a high bit (at most n-1 charges per bit, counting both orders gives 4(n-1)f/q^2 per high bit). Since (11/12)(13/17-1/16)^2>4/9, eleven twelfths of each high diagonal pay this cost. The remaining one twelfth of D gives -H''>=D/12 >=(n/3) exp(-5x). Hence assume henceforth np^2>1/9. This implies n<9x^2, 1/p<9x and x>16/9>1.

## 2. A tail-sensitive high-low negative-covariance bound

The previous pointwise negative-covariance bound discarded some useful dependence on the high bit's failure probability. Retain it here. Fix a high i with alpha=alpha_i>q, put epsilon=1-alpha<p, and for a low j let beta=alpha_j and beta0=Pr(B_j=1|z,B_i=0). Degenerate epsilon=0 or beta=0 gives zero covariance and needs no charge. When delta=u11-alpha beta<0, put d=-delta. In the Bregman identity, the proof of (5) in the earlier manuscript gives

    B01-(q/p)B11 <= d log_+(2p alpha/(q epsilon)),
    B10 <= epsilon beta0 log(1/alpha).

Indeed B01<=d log(1+d/(epsilon beta)), B11>=d^2/(2 alpha beta); maximize log(1+u/epsilon)-u/a for a=2p alpha/q and use d<=epsilon beta0. The second follows from d<=epsilon(1-beta) and B10<=d log(1+d/(alpha(1-beta))). Use alpha>q, log(1/alpha)<=p/q and a=2p/q<=1. Thus the negative pair contribution, in units f/q^2, costs at most

    (q/p) epsilon beta0 [log_+(a/epsilon)+p/q].           (2)

This retained epsilon is essential: a tiny conditional failure event can contain many successes, but it does not incur an unweighted charge.

Let M=16x, Z=E[K 1_(K>M)|z], and choose a deterministic cutoff eta=exp(-16x), L=log(1/eta)=16x. We have E[K|z]<=M+Z and hT<=E[K|z]. Sum (2) over the low bits with negative covariance. If epsilon>=eta, use

    epsilon sum_j beta0 <= E[K 1_(B_i=0)|z] <= M epsilon + Z.

Since epsilon log_+(a/epsilon)<=a/e and epsilon<p, the typical part is at most M(2/e+p)<M. The tail coefficient is at most (L+1)/p since a<=1 and epsilon>=eta. If 0<epsilon<eta, use sum_j beta0<=n and epsilon log(1/epsilon)<=eta L (monotonic for epsilon<=eta<1/e). The entire charge is then <=n eta (L+1)/p. Combining both cases, the sum of all unordered negative-covariance high-low charges for this i is at most

    M + Z(L+1)/p + n eta (L+1)/p.                        (3)

No lower bound on posterior failure probabilities has been assumed.

## 3. Pay the typical charge pointwise

For high-high ordered mixed terms the uniform bound costs at most 2h(h-1)<=3h(M+Z), because 2/T<=34/13<3. For positive-covariance high-low terms both orders together cost at most 2(15/13)h(M+Z)<=3h(M+Z). For negative-covariance high-low terms use twice (3) per high bit. All low-low terms are nonnegative. Thus the total negative mixed charge at z is bounded by

    (f/q^2) [8 h M + h(6+2(L+1)/p) Z + 2h n eta(L+1)/p].

Half of each high diagonal suffices for the first term: (T-p)^2>4/9 and n p^3<=1/576 give

    (T-p)^2/(2 p^2) > 2/(9p^2) >= 128x = 8M.

Reserve half of every diagonal, high or low. Integrating the remaining tail charge and using h<=n gives

    -H'' >= D/2 - E_err,
    E_err <= (n/q^2)[(6+2(L+1)/p) E[K 1_(K>M)]
                                + 2n eta(L+1)/p].        (4)

This is the key change from worst-case pointwise counting: only the typical posterior number of successes costs curvature, and the exceptional cost is charged through its unconditional binomial moment.

## 4. Exponentially small error versus the diagonal reserve

Unconditionally K~Bin(n,p), regardless of labels. Differentiating its elementary moment generating function at 1 gives E[K exp(K)]=np e (q+pe)^(n-1). Hence

    E[K 1_(K>M)] <= exp(-M) E[K exp(K)]
                   <= 3x exp(-14x),

using e<3, log(1+u)<=u and M=16x. Recall x>1, n<9x^2, 1/p<9x and L=16x. Thus 6+2(L+1)/p <=330x^2, 2n(L+1)/p<=2754x^4 and q^(-2)<2. In (4) this implies

    E_err <= 2n [990 x^3 exp(-14x)+2754 x^4 exp(-16x)]
           <= 2n exp(-5x)[990 exp(-9)+2754 exp(-11)]
           < (n/2) exp(-5x).                            (5)

The middle inequality holds since x^3 exp(-9x), x^4 exp(-11x) decrease for x>=1. For the last strict inequality use e>8/3 and the exact rational comparison
990(3/8)^9+2754(3/8)^11=867488859/4294967296<1/4.
Combining (1), (4), (5) gives -H''>(3n/2) exp(-5x), stronger than the claimed uniform n/3 margin. Together with the square-root branch this completes the theorem.

The proof is valid for arbitrary abelian labels, including finite torsion, and does not rely on any limiting Poisson approximation, finite alphabet, minimum output mass, rank restriction, or independent conditional bits. It uses only finitely supported Bernoulli configurations; the inverse operators are bounded on l1. Zero labels are discarded before counting n. Reflection preserves entropy, so the endpoint window on the right follows.

## 5. Evidence and limits

[15 strict Lean 4.36.0-rc2 rational checks](../sims/PosteriorCubeRoot22.lean) PASS, including the square-root reserve, cost constants, cube gate, and exact exponential prefactor comparison. The probabilistic/logarithmic calculus, prior mixed identity and inverse argument are in prose, not fully formalized. Frozen dependency: posterior-compensation-endpoint-agent22.md blob c95d3ab33c9bfe6989fa009220ec6def9d70473a (and its posterior-pair identity dependency 11f9d2c78dd5cab321897fd5a04f9bda14e31d3a). Independent review and scoped priority pending. No new original solution count.

A remaining fundamental obstacle is the regime np^3 not small: the high-high and high-low posterior dependence charges may scale like the number of successes. Improving the exponent further requires exploiting covariance geometry of weighted-sum fibers rather than solely their total count. The previous Poisson and small-rate results still provide complementary quantitative margins; their window-width claims are superseded by this theorem.
