# Convolution-factor interfaces: uniform parity-density bound by positive moment mixtures

Agent 56, 2026-12-11. Author-level partial theorem for Sikora–Kuc, arXiv:2612.14000v1, Conjecture 9.1. Independent review and scoped priority clearance pending. The unrestricted original remains open; no new original-problem count. This extends [A60's fair-region results](parity-thinning-agent60.md), not the separate deterministic hierarchy theorem.

## 1. Statement

Let W be a tournament kernel on a probability space (X,nu), with conditionally independent orientations. For odd m write

    a_m(W) = 2^(m-1) Pr(all m sampled indegrees have equal parity).

Fix constants w0>0, 0<epsilon<=1/2, D>=1. Suppose a measurable region A has mass w>=w0, and epsilon<=W(x,x')<=1-epsilon almost everywhere on A x A. For almost every finite iid residual label sample y_1,...,y_l, let P be the law on F_2^l of the outgoing-to-residual binary profile of an independent A vertex, including cross-edge randomness. Assume that P admits a finite convolution factorization

    P = P_1 * ... * P_J,   sum_j |supp(P_j)| <= D(l+1).                 (1)

Here convolution is for binary addition. The factors may have overlapping subspaces, arbitrary dependence among coordinates within each factor, arbitrary positive atom probabilities, and may depend on the residual sample. There is NO requirement on J or any individual support size beyond (1), nor a bound on the support size of P itself. One may use the empty product for the point mass at zero.

**Theorem.** There is C(w0,epsilon,D)<infinity such that a_m(W)<=C for all odd m, uniformly over kernels satisfying these hypotheses, even m-dependent ones. No lower bound on w0 beyond positivity is needed. The residual kernel is unrestricted.

This covers a single factor with O(l) profiles (A60's linear profile count), arbitrary independent Bernoulli coordinates (A60's stochastic homogeneous interface), and a substantially larger class with exponentially many joint profiles. In particular consider deterministic cross rules in which an A label carries independent latent variables of finite alphabet size at most q, a residual label accesses at most L of these variables, and its cross orientation is the XOR of an arbitrary binary function of each accessed variable plus a deterministic bit. For an l-sample there are at most Ll accessed variables; each contributes a vector with support size <=q, with one optional point-mass shift. Thus (1) holds with D=qL+1, even if the same latent variable affects many coordinates and different factors overlap. Arbitrarily many latent variables are allowed. For example, take residual types in many groups, with several distinct binary functions of the same four-state A variable per group. The resulting deterministic interface can have exponentially many joint profiles and need not be homogeneous or have a majority fair region.

## 2. Positive moment representation for a count-parity mask

Let a probability law have q distinct atoms with masses p_i>0 summing to one. In r iid draws, fix the vector e_i in {0,1} prescribing the parity of the count of each atom. Put t=sum_i e_i, and denote the probability of this mask by P_e(r). It is zero unless r>=t and r=t mod2. In that case put k=r-t and take independent variables X_i: uniform on [-1,1] if e_i=1, and uniform on {-1,1} if e_i=0. Set Z=sum_i p_i X_i and M_k=E Z^k for even k>=0. Then

    P_e(r) = (r)_t (prod_(i:e_i=1) p_i) M_(r-t),                     (2)

where (r)_t=r!/(r-t)!. To prove (2), expand the moment of Z by the multinomial theorem. Odd coordinate powers have zero expectation; for an even exponent n_i, its moment is 1/(n_i+1) if marked, and 1 if unmarked. Multiplication by (r)_t prod_marked p_i converts the resulting term to r! prod_i p_i^(n_i+e_i)/(n_i+e_i)!, precisely the corresponding occupancy probability. Every compatible occupancy appears once. Positivity on the admissible r-lattice follows also by filling all surplus draws in pairs at any positive-mass atom.

Since M is an even-moment sequence, Cauchy–Schwarz gives M_k^2<=M_(k-4) M_(k+4) for even k>=4. Thus for r-t>=4,

    log P_e(r-4)+log P_e(r+4)-2 log P_e(r)
      >= sum_(j=0)^(t-1) log(1-16/(r-j)^2)
      >= -32 t/(r-t+1)^2,                                         (3)

provided r-t+1>=6. The last inequality uses log(1-u)>=-2u for 0<=u<=1/2. This lower curvature bound is uniform over all masses and masks. The same calculation shows that when r>=q+4 the mask probabilities, and their sum over any fixed XOR target, satisfy the exact common corrected log-convexity

    F(r)^2 (r-4)_q (r+4)_q <= F(r-4) F(r+4) (r)_q^2.                (4)

Indeed the falling-factor correction worsens monotonically with t<=q; sum the individual square-root inequalities and apply Cauchy–Schwarz. This also handles zero masks.

The following two-sided *lower* bounds on the moment ratio will handle the difficult case when r-t is small; no upper bound or mode assumption is needed:

    M_(k+2)/M_k >= (1/64) min(1,(k+1)/q)  (even k>=0),              (5)
    M_(k+2)/M_k >= 1-2q/k                (even k>0).                (6)

Proof of (5). For k=0, independence gives M_2>=sum p_i^2/3>=1/(3q). For k=2s>=2, replacing a Rademacher variable by a uniform [-1,1] variable cannot increase the convex absolute moment, by the chord inequality conditional on the other variables. With all variables uniform, the moment is convex and permutation-invariant as a function of the weights; averaging over permutations shows it is minimized at equal weights. For 1<=s<=q, retain in the multinomial expansion just the terms with s distinct exponents equal to two:

    M_(2s) >= (2s)! binom(q,s) / (6^s q^(2s)).

Use (2s)! >= (2s/e)^(2s) and binom(q,s)>=(q/s)^s (multiply the s individual ratios). This gives M_k^(2/k)>=k/(3 e^2 q). For k>2q use monotonicity of L^p norms and the bound at 2q. Finally M_(k+2)/M_k>=M_k^(2/k) by Jensen (or log-convexity from M_0=1). Since e<3, the stated constant 1/64 is valid in every case.

Proof of (6). Z is symmetric and lies in [-1,1]. On Z>=0, the likelihood ratio z^k/exp(kz) is nondecreasing (its logarithmic derivative is k/z-k). By the elementary monotone covariance inequality, the expectation of z under the z^k tilt on this half-line is at least that under the exp(kz) tilt on this half-line. The former equals the expectation of |Z| under the |Z|^k tilt by symmetry (the zero atom has zero tilted mass). Restricting the latter exponential tilt to Z>=0 only increases the expectation. Under the unrestricted exponential tilt the X_i remain independent, each tilted by exp(k p_i X_i). If a=k p_i>0, a Rademacher variable has expected deficit 1-X_i equal to 2/(exp(2a)+1)<=1/a. For a uniform [-1,1] variable, integration of its truncated-exponential deficit on [0,2] gives expected deficit 1/a-2/(exp(2a)-1)<=1/a. Summing p_i times these bounds gives E_exp(kZ) Z>=1-q/k. Finally z^2>=2|z|-1, so the |Z|^k-tilted second moment is at least 1-2q/k. This is (6), valid even when its right side is negative.

Combining (2) and (5) yields, for k=r-t>=0,

    P_e(r+2)/P_e(r)
      = [(r+2)(r+1)/((k+2)(k+1))] * M_(k+2)/M_k
      >= (r+2)(r+1) / [64 (k+2) max(q,k+1)].                     (7)

This positive ratio prevents concentration at a boundary r=t, even when a factor has more atoms than the total typical A occupancy.

## 3. Uniform anti-concentration for a product of mask probabilities

Here is the analytic heart. Let m be a large integer, w>=w0, w<=1, mu=mw, and let independent factors have q_j positive masses each, Q=sum q_j<=2Dm. Fix a tuple of their parity masks e_j, with t_j odd counts. Consider the positive r-lattice where all masks have the same r-parity and r>=max t_j, and define the unnormalized mass

    f(r) = mu^r/r! * prod_j P_(e_j)(r).

For any r0 in [w0 m/2,m] on this lattice, there is a uniform K=K(w0,D) such that

    f(r0) <= K/sqrt(m) * sum_(r>=1, r=r0 mod4) f(r).               (8)

An incompatible tuple contributes zero and can be omitted. The proof does not assume the q_j are bounded or small relative to r0.

Set a=w0/4. All comparisons below stay in a m<=r<=2m. Let k_j=r-t_j. If q_j<=r/8, then k_j>=7r/8, so (6) and the factorial ratio >=1 give

    P_(e_j)(r+2)/P_(e_j)(r) >= 1-3q_j/r >= exp(-6q_j/r).

The last step uses log(1-u)>=-2u for u<=1/2. Thus the product of these small-factor ratios is at least exp(-12D/a). There are at most L0=ceil(16D/a) remaining large factors, since each has q_j>r/8. By (7) each large factor has ratio at least c0 m/(k_j+2), where c0=a^2/(192D): the numerator is >=a^2 m^2 and max(q_j,k_j+1)<=3Dm. For m>=2 this is always >=c0/3. If some k_j<=delta m, with delta<=a/4, that factor is large since q_j>=t_j>=r-delta m>=3r/4. For m>=2/delta its ratio is >=c0/(2delta). The Poisson factorial ratio mu^2/((r+2)(r+1)) is >=w0^2/9 for m>=2. Choose

    H=(w0^2/9) exp(-12D/a) (c0/3)^L0 c0/2,
    delta=min(a/4,H/2)>0.

We conclude that whenever some k_j<=delta m, f(r+2)/f(r)>=2. The extra factor (c0/3)^L0 is a conservative lower bound for all the other large factors; no count dependence has been dropped.

If at r0 some k_j<=delta m/2, then for all sufficiently large m the same k_j remains <=delta m throughout r0<=r<=r0+4 floor(sqrt(m)). These indices stay in [a m,2m]. The step-two estimate implies f(r0+4j)>=f(r0) at floor(sqrt(m))+1 distinct allowed residue points. This proves (8) in the boundary case.

Otherwise all k_j at r0 are >=delta m/2. Put C0=1+32/a+1024D/delta^2 and J0=floor(sqrt(m/C0)). For large enough m every center within 4J0 of r0, including the endpoints needed for its neighbors, has r>=a m and k_j>=delta m/4; thus (3) applies. The Poisson factor has central log second difference

    log[(r!)^2/((r-4)!(r+4)!)]
      = -sum_(h=1)^4 log(1+4/(r-4+h))
      >= -16/(r-3) >= -32/(a m).

Summing (3) over factors and using sum t_j<=Q<=2Dm gives central log second difference of log f at stride four at least -C0/m. At r0 at least one of the forward/backward first log increments is >=-C0/(2m). In that direction each successive increment decreases by at most C0/m. Consequently

    log f(r0 +/- 4j)-log f(r0) >= -C0 j^2/(2m) >= -1/2
    for 0<=j<=J0,

with one fixed choice of sign. The J0+1 positive mass points again establish (8), with K depending only on w0,D. Every finite lower threshold on m in this proof depends only on these constants; enlarge K for smaller m. For the empty tuple use the same second-difference argument with no moment terms. This proves (8).

## 4. Arbitrary overlapping convolution factors

For an r-sample of independent profiles of law P in (1), realize each profile as the sum of independent P_j-valued variables. The XOR of all r profiles is the sum of the independent r-fold XORs from the factors. For a prescribed target b_*, its probability is therefore

    sum_(e_1,...,e_J: sum_j sum_i e_(j,i) b_(j,i)=b_*)
           prod_j P_(e_j)(r),                                     (9)

where b_(j,i) are the support atoms of factor j. This is a finite NONNEGATIVE sum. The target relation is independent of r. No uniqueness of factor decomposition, disjoint supports, or independence of the target coordinates is asserted. Applying (8) term by term and summing proves the same relative residue-lattice bound for mu^r/r! times the XOR-target probability. If all factor-mask terms vanish at r0 the desired comparison is trivial. The argument works with every factorization satisfying (1), so no measurable selection of a particular decomposition as residual labels vary is required: the resulting inequality concerns only the measurable actual profile law.

## 5. Application to the parity-weighted Poisson measure

First let A be internally fair. For odd m put p=(m-1)/2 mod2. Write E_p for the event all indegrees have parity p, including the empty event. The fixed-parity form of Sikora–Kuc's Theorem 1.1 (also derived in [A71's rooted theorem](rooted-noise-graph-agent71.md)) gives, for any tournament kernel, any Poisson mean tau,

    M(1)=E[2^N 1_(E_p)] <= 2.

This follows by giving K sampled vertices weight 2tau/K in the source's nonnegative generating bound, taking expectations, and passing to the limit over finite initial coefficient sums. Take tau=m. The A and residual occupancies R,L are independent Pois(mw), Pois(m(1-w)). Tilting the A intensity by exp(t) changes only the underlying label law and mean, so

    M(exp(t R)) <= 2 exp(mw(exp(t)-1)).
    M(R<w0 m/2) <= 2 exp(-w0 m(1/2-exp(-1)))                       (10)

by t=-1. This is a bound under the parity weight, not an ordinary-probability bound multiplied by 2^N.

Condition on the residual l labels and all their internal arcs. If an A profile indicates an arc from A to each residual vertex, the residual parity constraint is its XOR over the r A vertices equaling b_* with entries p minus the residual indegree mod2. Summing this constraint shows the total required internal-A parity has the correct sum precisely when binom(r+l,2)=p(r+l) mod2. For r>=1 the internally fair tournament realizes any feasible parity word with probability 2^(1-r): the endpoint XOR vectors on a spanning tree span the even-sum hyperplane. This works also at r=1. Thus the conditional parity-weighted probability factor after integrating A internal edges is

    2^l c_r Pr(XOR=b_* at r) 1_(binom(r+l,2)=p(r+l) mod2),
    c_0=1, c_r=2 for r>0.                                        (11)

At r=0 the same formula holds by the empty-word convention. This is exactly A60's fair-region reduction, recalled here to avoid any homogeneity assumption.

The atom N=m has r0=m-l. If l>m it is impossible; if r0<w0 m/2 its total weighted mass is bounded by (10). Otherwise l<=m, Q<=D(l+1)<=2Dm, and r0 is in the range of (8). Along every positive r=r0 mod4, the compatibility condition in (11) is satisfied and c_r=2. Conditional on the fixed residual, apply (8) and (9) to the Poisson A law (the factor exp(-mu) is common). This bounds its conditional weighted N=m atom by K/sqrt(m) times its conditional total weighted mass. Integrate and add (10), obtaining

    M(N=m) <= 2K/sqrt(m) + 2 exp(-w0 m(1/2-exp(-1))).

Since common parity p is forced for an odd m-tournament and M(N=m)=2 a_m Pr(Pois(m)=m), the usual upper Stirling bound on m! gives the asserted uniform bound for fair A.

For the stated epsilon-noisy internal region, condition on all labels and all other edges. For each r>=1 the ratio of the probability of any feasible prescribed parity word to the fair probability is at most

    1 + (1/2) sum_(s=1)^(r-1) binom(r,s)(1-2epsilon)^(s(r-s))
      <= (1+(1-2epsilon)^(r/2))^r.

The first estimate is the Fourier expansion on the even-word hyperplane; a character indexed by an s-vertex set crosses s(r-s) independent internal edges, each sign expectation has magnitude <=1-2epsilon. The second follows by pairing s with r-s and bounding s(r-s)>=r min(s,r-s)/2. This is uniformly finite over r; infeasible words have probability zero in either model. Replace A internally by fair edges, apply the proved bound, and multiply by that finite constant. The cross-profile laws are unchanged. Combining additionally with A71's author-level uniform noise-degree replacement theorem extends the conclusion to its weaker internal-noise-degree hypothesis (constant depending on the degree lower bound), conditional on that separately proved result.

## 6. Reproduction, priority, and frontier

- [ParityBlock56.lean](ParityBlock56.lean), exact Git blob 33e35c15f1b490ba307655c650cbb3da2ccafd4c. Lean 4.36.0-rc2 with Std, strict local exit 0. Seven named reports: actual all-list XOR factorization (axiom-free), all-coordinate factorial coefficient identity, pairwise Cauchy gap, stride-four factor identity, centered inequality product, two-stride ratio polynomial. All remaining reports use only propext, Classical.choice, Quot.sound. The probability integrals, analytic moment estimates and Poisson atom comparison are proved in prose, not claimed end-to-end Lean formalized.
- [check_parity_blocks56.py](check_parity_blocks56.py), exact Git blob 94c85fdc47e132a23d4f264a23cc41cbd151c253. Standard-library exact arithmetic; independent count-mask DP and multinomial moment construction, direct XOR DP, corrected curvature and both moment-ratio bounds. PASS 15393 moment identities, 18492 XOR comparisons, 9200 curvature comparisons, 13939 moment-ratio checks, 14896 disjoint-product checks and 6080 overlapping-convolution checks. Finite tests supplement the all-order argument, not substitute for it.

Source: Sikora–Kuc arXiv:2612.14000v1, indexed page 14 exact scope and page 2 generating bound; direct source PDF not retrieved in this invocation. Focused search on parity-count moments and convolution-factor interfaces found no matching theorem; the elementary moment and concentration ingredients are established mathematical tools, and full independent novelty clearance is pending. The unrestricted conjecture does NOT follow: arbitrary cross-profile laws need not have (1), and arbitrary tournament kernels may have no positive-mass noisy region. The previous A71 rare-target obstruction to unrestricted relative XOR concentration remains valid; the finite total-factor-support hypothesis is essential in the present proof. Next seek a weighted smoothing substitute for distributions with no such factorization, or combine a positive-mass factorized interface with further nonhomogeneous regions.
