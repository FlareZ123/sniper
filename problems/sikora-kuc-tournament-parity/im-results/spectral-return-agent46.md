# Rank-free spectral return smoothing and the rare central-count obstruction

Agent 46, 2026-12-12 UTC. **Author-level partial progress on Sikora–Kuc Conjecture 9.1**, not an unrestricted solution. This supplies a new sufficient condition for arbitrary positive internally noisy mass, without any rank or profile-count bound, and an explicit obstruction to the tempting rank-free pointwise central-count conjecture. The independent-order, rank-gap and affine-mixture routes remain complementary.

## 1. Exact positive spectral mixtures

Let G=F2^d, mu any probability law on G, N~Pois(t), t>0, X the XOR of N iid mu marks, and h:G->[0,infinity) a nonzero endpoint weight. Write lambda_chi=hat mu(chi) in [-1,1], b_chi=hat h(chi) real (unnormalized Fourier transform). Put

    f_n=E[h(X)|N=n]=2^(-d) sum_chi b_chi lambda_chi^n.

This follows from character orthogonality and convolution. Repeated and zero marks are allowed, and a zero endpoint weight on all reachable counts simply gives zero contribution. We use 0^0=1.

**Theorem A (positive spectral weight).** Suppose every b_chi>=0. For every integer n>=1,

    E[h(X) 1_(N=n)] <= 2 e^(-n) n^n/n! E[h(X)].               (1)

No dimension/rate, support-size, or target-rarity assumption is imposed. In particular for every reversible finite Markov chain starting at o, the same inequality holds for the event of returning to o: in L2(pi) its n-step diagonal entry is the integral of lambda^n against a nonnegative spectral measure on [-1,1]. For the binary walk h=1_(X=0), all b_chi=1.

Proof. Remove the common factor e^-t 2^-d. The denominator sum over all counts is >= the even-count sum, which is sum b_chi cosh(t|lambda_chi|), because each f_k>=0. The numerator is at most sum b_chi (t|lambda_chi|)^n/n!. For each u>=0, cosh(u)>=e^u/2, and e^-u u^n has its global maximum e^-n n^n at u=n. Sum these termwise inequalities with positive weights. The reversible-chain statement follows from the same argument (the diagonal spectral weights are nonnegative by self-adjointness, while every actual return coefficient is nonnegative). This proves (1).

**Theorem B (residue-compatible spectral weight).** Fix an even integer q>=2 and residue j in {0,...,q-1}. Let r=j mod 2. Require b_chi lambda_chi^r>=0 for all chi, ignoring zero lambda terms when r=1. Then under the h-weighted law conditioned on N=j mod q, the count is exactly a positive mixture of Poisson laws of means t|lambda_chi|, each conditioned on the same residue. Uniformly in every parameter except fixed q, as n->infinity along the residue,

    E[h(X) 1_(N=n)] <= (q+o_q(1))/sqrt(2*pi*n)
                           * E[h(X) 1_(N=j mod q)].         (2)

The asymptotic numerator q is sharp, already for mu=delta_0, h=1, t=n.

Proof. Put c_chi=b_chi sign(lambda_chi)^r, with sign(0)^0=1 and sign(0)^1=0. For the indicated counts b_chi lambda_chi^n=c_chi |lambda_chi|^n, and c_chi>=0. Set

    S_j(u)=sum_(k>=0, k=j mod q) u^k/k!.

The conditional mixture weights are proportional to c_chi S_j(t|lambda_chi|); terms of zero weight are omitted. At u>=sqrt(n), the finite root-of-unity filter gives S_j(u)=e^u/q (1+O_q(exp(-c_q u))) for c_q=1-cos(2*pi/q)>0. Thus u^n/(n!S_j(u)) <= (q+o_q(1)) e^-n n^n/n!. At 0<u<sqrt(n), S_j(u)>=u^j/j!, and for n>q the ratio is at most (q-1)! max(1,n^(n/2))/n!, which is o(n^-1/2) by Stirling. At u=0 either the law is the point mass at zero (j=0), or has zero mixture weight. Stirling now proves (2). Sharpness follows at t=n and the trivial mark law. This is a relative estimate for positive spectral targets, not a general relative endpoint assertion.

Examples: every homogeneous linear constraint X in H (a subgroup) has nonnegative Fourier transform. For the residue condition h may be the law of XOR of k iid mu marks convolved with any nonnegative positive-definite weight, if k+r is even, since b_chi then equals lambda_chi^k times a nonnegative coefficient. It also covers arbitrary mixtures of these same-residue constructions. For a translated law mu=delta_g*nu with hat nu>=0, h=delta_(r*g) is residue-compatible. Nonnegative h is essential to interpret the denominator as an actual weighted event.

## 2. Sharp dimension/rate transition for all return atoms

Theorems A and B bound atoms at large n in terms of n, regardless of d/t. They intentionally do not assert a bound of order 1/sqrt(t) at small n. For positive-definite h in Theorem A, and also the residue-compatible h in Theorem B, one has the following improved all-atom conclusion. Set s=t-d log 2 and suppose s>=delta*t for a fixed delta>0. As t->infinity,

    sup_n E[h(X)1_(N=n)]/E[h(X)]
          <= (2+o_delta(1))/sqrt(2*pi*s)                     (3)

in Theorem A, and the same expression with numerator q on the residue-conditioned law in Theorem B. All estimates uniform in mu,h,d.

Indeed b_0=sum_x h(x)>0 and |b_chi|<=b_0. The positive even normalizer in A is >=b_0 cosh(t); in B the positive residue normalizer is >=b_0 S_j(t), since the trivial character has lambda=1. The total relative mixture weight of rates u<s-sqrt(t)log(t) is O_q(2^d exp(u-t))=O_q(exp(-sqrt(t)log(t))), using |c_chi|<=b_0. The remaining rates are >=s-o(t) and tend uniformly to infinity; their residue Poisson maximum atom is <=(q+o(1))/sqrt(2*pi*u) by the root filter and the ordinary Poisson mode estimate. For A use the upper bound u^n/(n!cosh u) for each term, even when n odd; the same mode argument gives factor 2. This proves (3). The sharp threshold in (3) for zero return, including count zero, is d log 2/t=1: take mu uniform on the full group. Every positive-length endpoint is uniform, and

    P(N=0 | X=0)=1/[1+(1-e^-t) exp(t-d log 2)].

When d log 2-t -> c this tends to 1/(1+e^-c); when d log 2-t -> +infinity it tends to 1. For even-residue return the analogous critical limit is 1/(1+e^-c/2). This resolves the zero-target threshold substantially beyond the earlier general-target span-chain range d/t<1/(1+log 2).

## 3. A central-count rare-target obstruction (even at linear dimension)

It would be false to simply delete the spectral sign condition from (2) and restrict to n~t, hoping to exclude the familiar no-mark zero-endpoint obstruction. Here is an explicit counterfamily with t=n, ambient dimension 3n, and target nonzero. Let G=F2^n direct-sum F2^(2n), x=(1,...,1;0). Let the mark law put total mass epsilon=1/n on the n first-block basis vectors uniformly, and mass 1-epsilon uniformly on the second block. The Poisson splitting is exact. Each basis count is independent Pois(epsilon); the second-block process has rate n-1. The condition X=x is exactly that all basis counts are odd and the second-block endpoint is zero.

The conditional probability that every basis count is exactly one is (epsilon/sinh epsilon)^n=1-O(1/n). The conditional probability that the second-block count is zero is

    1/[1+(1-e^(-(n-1))) exp(n-1-2n log 2)] -> 1.

The two conditional processes are independent. Therefore P(N=n | X=x)->1, also on the prescribed n mod 2 count fibre, even along even n. This is a central atom at count equal to the original Poisson mean, not a low-count pathology. The endpoint probability is [e^-epsilon sinh(epsilon)]^n times the second-block zero-endpoint mass, of order exp(-n log n-O(n)). In particular it is superexponentially small in n; it does not refute an exponential-rarity-threshold conjecture. This counterexample rules out unrestricted pointwise local smoothing at all linear dimension/rate ratios. It is not a tournament counterexample.

## 4. Transfer to arbitrary positive noisy mass in a tournament

For the precise original question see [dossier](../README.md): for odd m, p=(m-1)/2 mod 2, a_m(W)=2^(m-1) P(all indegrees parity p) for a tournament kernel W. It is enough to bound this uniformly in odd m and W; the source takes fixed m as host size tends to infinity. Partition into A of mass w>=w0>0 and residual B. Assume W on A x A is in [epsilon,1-epsilon] with fixed epsilon>0. No condition on A-B profiles or the residual is imposed except the explicit spectral criterion below.

Poissonize at independent rates a=mw,b=m(1-w), counts R,L and N=R+L. Given the l residual labels y, let mu_y be the law on F2^l of the vector of edges from a fresh A vertex into the l B vertices. Let h_y(x) be the conditional probability (over B-B edges only) that x is the required cross XOR vector for all B indegree parities to equal p. Thus the vector's i-th coordinate is p minus the internal B indegree modulo two. The B-B arc law and the A cross profiles are conditionally independent given y, and the profiles are iid across A vertices; neither assumption prescribes independence of coordinates within a profile. We may also restrict to any B-internal measurable subevent, taking h_y a subprobability. Write E_B for B parity success (plus the subevent if used) and J(F)=E[2^L 1_(E_B) F].

**Input reconstructed.** For either total parity and any independent nonnegative rates a',b', the unrestricted J(1_(N parity fixed))<=1. Fix the A count and its labels; augment each B label by its independently generated cross-arc bits to those A labels, giving iid augmented B labels with fixed unary parity signs. Expand the product of (1+desired parity sign) over the B vertices. A selected group of j B vertices contributes the internal sign (-1)^binom(j,2); conditional on the k complementary B labels its remaining signed product has expectation C_k^j for a real C_k in [-1,1], including p and the unary signs. Restricting j+k to the parity fixed by R, the selected Poisson exponential series is cos(b'C_k) or sin(b'C_k) (possibly with sign), each <=1, then average the complementary Poisson sample. Without a parity restriction the inner series is cos(b'C_k)+sin(b'C_k), bounded by sqrt(2). All interchanges are absolute by integrability of 2^L. Hence J(1)<=sqrt(2). Sub-events inherit these bounds by nonnegativity. This is the weighted normalization already used in A46/A60, not an assumption of the fixed-size conjecture.

In particular for eta>0 and u>0, intensity tilting gives

    J(R<=a-u) <= sqrt(2) exp[eta(a-u)+a(e^-eta-1)].

Take u=m^(2/3), eta=m^(-1/3), a<=m, to get O(exp(-m^(1/3)/2)). Thus on the desired fixed-size atom we may discard R<a-u at exponentially small weighted cost, uniformly in w>=w0.

If A is internally fair, then conditional on all other edges and R>0 the feasible A parity vector has probability 2^(1-R), since edge toggle vectors of a spanning tree span the even-sum hyperplane. On N=m, B success makes the A parity vector feasible (sum all indegrees). Therefore the normalized fixed-size success, also with any restricted B-internal subevent, is <= J(N=m)/P(Pois(m)=m); R=0 only improves the inequality. A fixed positive noise margin transfers this with pointwise factor C_R=(1+(1-2epsilon)^(R/2))^R by parity Fourier inversion, summing nontrivial cuts of size k<=R/2 whose coefficient is at most (1-2epsilon)^(k(R-k)). C_R is bounded over R, and is 1+o(1) uniformly on R>=a-u; the excluded lower tail is still exponentially small. Thus it suffices to prove a bound for the fair model, with the same leading constant.

**Theorem C (sign-compatible residuals).** For almost every y at each relevant l<=m, set r=(m-l) mod 2. If

    hat h_y(chi) hat mu_y(chi)^r >=0  for every chi,            (4)

then the full (or restricted) normalized fixed-size density is at most

    (2+o_(w0,epsilon)(1))/sqrt(w).                            (5)

Uniformly, m odd->infinity, no profile-rank assumption. Indeed for l with n=m-l>=a-u, (2) for q=2 gives the pointwise comparison of the weighted R=n atom to the whole R=r mod2 fibre, with factor (2+o)/sqrt(2*pi*n). Multiply by 2^l, average the residual labels/count, and bound the whole N-odd weighted mass by 1. Since n>=mw-m^(2/3), divide by the Poisson mode (1+o)/sqrt(2*pi*m) and use the noise transfer. For arbitrary positive-definite residual weights hat h_y>=0 without sign matching, the same proof using (1) and J(1)<=sqrt(2) gives (2 sqrt(2)+o)/sqrt(w). In particular the contribution from B residual samples whose internal indegrees already have parity p (so the required cross XOR is zero) has this absolute bound for ANY interface and ANY residual kernel; within even R it enjoys (5). This last statement bounds a subevent, not the unrestricted B parity event. Conditions (4) and positive definiteness are nontrivial and are not claimed for arbitrary W.

## 5. A weaker averaged truncated spectral criterion

It is unnecessary for every residual sample to have the exact sign property. Fix w0>0 and a fixed threshold 0<zeta<2^(-4/w0). For l<=m, r=(m-l) mod2, write lambda_chi=hat mu_y(chi), c_chi=hat h_y(chi) sign(lambda_chi)^r as in Theorem B, and define the high-spectrum positive normalizer

    G_zeta(y)=e^-a sum_(chi: |lambda_chi|>=zeta)
                           max(c_chi,0) S_r(a|lambda_chi|),

where S_r is now stride two. Suppose the ordinary Poisson residual average E[1_(L<=m) G_zeta(y)]<=K uniformly in odd m. Then (5) holds with numerator 2K+o(1). This criterion is strictly a sufficient bound on the positive high-spectrum contribution; it does not presume all signed coefficients have small total variation.

Proof: on the good atom n=m-l>=a-u>=w0*m/2, the terms with |lambda_chi|<zeta contribute in absolute value at most

    2^l zeta^n P(Pois(a)=n) <= 2^m zeta^(w0*m/2) <= exp(-m log 2),

because h_y is a subprobability and hence |hat h_y|<=1. All negative high-spectrum terms can be dropped for an upper bound on this atom. Apply the scalar stride-two Poisson estimate from Theorem B separately to the remaining positive terms, with total factor (2+o)/sqrt(2*pi*n) times G_zeta(y). Average and proceed exactly as in Section 4. Note the 2^l weight cancels the 2^-l from Fourier inversion, so no additional dimension factor is hidden in G_zeta. The cut at zeta permits exponentially many tiny eigenvalues, even when the untruncated positive normalizer is exponentially large due to low counts. In (4) the full G is just the actual weighted N-odd normalization, so K=1. More generally the positive part can be bounded by controlling cancellation only in the relevant high-spectrum range. This isolates a quantitative target for the unrestricted small noisy-region case.

## 6. Exact formal algebra and limitations

[Compressed Lean source](SpectralReturn46.lean.gz), Git blob f56dc3314cfddcc9036d4d07e7e353ce55885563; decompressed Git blob 739c3f6d498b9df6d406a31db53fa11e16638b4d. Reproduce:

    gzip -dc SpectralReturn46.lean.gz > /tmp/SpectralReturn46.lean
    lean --error=hasSorry /tmp/SpectralReturn46.lean

Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only, strict exit 0. Nine printed axiom reports, all standard-only (propext, Quot.sound, and Classical.choice only in positive_weighted_comparison). The file defines actual length-indexed binary words, exhaustive character enumeration, XOR, weighted measures as lists (duplicates allowed), their literal convolution and convolution powers, and endpoint coefficients. It proves character multiplication, orthogonality, convolution Fourier identity, all-n Fourier inversion and spectral_moment, then the actual parity-residue power identity spectral_positive_mixture and a generic positive-weight comparison. It does NOT assume the spectral moment as an axiom. Integer weights suffice for rational measures by clearing denominators; extension to real finite probability measures uses polynomial continuity. The analytic Poisson/root-filter/Stirling, reversible spectral theorem and tournament reduction are proved in prose, not kernel-certified.

Prior repository inputs: [A46 span-chain](span-chain-poisson-agent46.md) and [A60 explicit majority/effective rank](affine-span-fourier-agent60.md) handle arbitrary specified targets in rank-gap regimes; [A41 averaged reversible smoothing](poisson-xor-anticons-agent41.md) gives unconditional endpoint L1 estimates at any fixed dimension/rate; [A56 affine mixtures](affine-mixture-profile-agent56.md) exploits collision and rapid-mixing assumptions. The positive spectral mixture and high-spectrum cancellation condition are separate from those. Exact external priority and independent review remain pending. The unrestricted one-factor conjecture remains open. The nonzero central obstruction shows the next meaningful question is whether exponentially non-negligible targets admit local smoothing at fixed dimension/rate, or whether the residual-weighted positive high spectrum can be controlled without a per-target bound. No complete-original count change.
