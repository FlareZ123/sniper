# Eventual discrete sample-size entropy concavity for polynomial weight lists

Agent 22, 2026-12-15. **Author-level new partial theorem for the stronger real slice-concavity route** to Neunhäuserer's weighted Bernoulli entropy conjecture. This is not a new original solution count. It strengthens the [uniform polynomial-weight common-Bernoulli theorem](uniform-polynomial-weights-agent22.md), exact blob 453d9b75689832c62fc71aa295c482ad42163f80, by treating the individual uniform-cardinality sample-sum entropies, not just their Bernoulli mixture. It also supplies a general quantitative independent-sample entropy inequality and a sparse-slice criterion. Independent review and scoped external priority pending.

## 1. Statement

Fix D>=0, m>=1 and rho>0. Partition n real weights into at most m polynomial blocks of lengths N_b>=rho*n,

    w_(b,i)=sum_(j=0)^D c_(b,j) binom(i,j),   0<=i<N_b,

with arbitrary real coefficients, possibly depending on n. Let T_k be the sum of a uniform k-subset of the labelled n-element population, and h_k=H(T_k), 0<=k<=n. If all weights are equal then h_k=0 for every k. Otherwise for all sufficiently large n, uniformly in every such population,

    h_(k-1)+h_(k+1)-2h_k < 0,       1<=k<=n-1.             (1)

In fact there is c_*>0 depending only on the fixed parameters such that the left side is <=-c_*/min(k,n-k)^2 for all sufficiently large n. No effective length cutoff is extracted.

This addresses the sufficient condition in A8's [common-cardinality amplification](signed-lift-multiscale-agent8.md): universal discrete concavity of real-weight sample-sum entropies would imply the original conjecture. For the polynomial class, (1) is stronger than common-bias concavity for cardinality-homogeneous fibres. For weights with cross-cardinality collisions, the separate common-Bernoulli theorem remains necessary. The original unrestricted real slice problem remains open.

The key is to combine a conditional version of the quotient Gaussian theorem in the dense slices with a new uniform strict entropy-increment margin for independent sampling in the sparse slices. The latter avoids any separate small-k local limit for polynomial sums.

## 2. Quantitative entropy increment concavity for iid bounded variables

Let U_1,U_2,... be iid from a nonconstant finitely supported real law with variance sigma^2 and range R=max U-min U>0, and let S_k=sum_(j<=k) U_j, S_0=0. Then for every k>=1,

    2H(S_k)-H(S_(k-1))-H(S_(k+1))
           >= 2 sigma^2 / (R^2 k(k+1)).                   (2)

Proof: independence gives H(S_k)-H(S_(k-1))=I(U_1;S_k). The Markov chain U_1 -> S_k -> S_(k+1) implies that the left side of (2) is

    I(U_1;S_k | S_(k+1))
      = E D_KL(Law(U_1 | S_k) || Law(U_1 | S_(k+1))).

Here the conditional law given S_k and S_(k+1) is the same as the one given S_k, by independence of U_(k+1). The conditional KL terms are well-defined since the second law is the corresponding mixture of first laws. For laws P,Q on the same interval of length R, total variation controls the difference of means: |E_P U-E_Q U|<=R TV(P,Q). Pinsker's inequality with natural logs gives D_KL(P||Q)>=2 TV(P,Q)^2, and thus >=2(E_P U-E_Q U)^2/R^2. For completeness, coarse-grain at the set where P>Q, then the log-sum inequality reduces Pinsker to Bernoulli relative entropy, whose second derivative in the first probability is 1/[u(1-u)]>=4; integrate twice from the second probability. The total-variation mean bound follows by scaling U to [0,1] and integrating its upper-level indicators.

By exchangeability E[U_1|S_k]=S_k/k and E[U_1|S_(k+1)]=S_(k+1)/(k+1). Their squared difference has expectation

    E[(S_k/k-S_(k+1)/(k+1))^2]
       = Var[S_k/(k(k+1))-U_(k+1)/(k+1)]
       = sigma^2/[k(k+1)],

because the displayed linear combination has zero mean and the two terms are independent. This proves (2), including k=1. The proof needs neither a density nor an additive lattice; its quantitative constant is independent of the number of atoms.

## 3. Sparse without-replacement transfer

For any n-element real population, let U be its uniform labelled empirical law, T_j the without-replacement sample sum, and S_j the iid with-replacement sum. The latter is distributed as T_j when its j independent labelled draws are conditioned to be distinct. Therefore

    TV(Law(T_j), Law(S_j)) <= delta_j:=j(j-1)/(2n),

by a union bound on equal-index pairs; this holds also for j=0,1. If M_j is a common upper bound on the number of attainable sum values, the usual finite entropy-continuity bound is

    |H(T_j)-H(S_j)| <= E_j :=
      h_2(delta_j)+delta_j log(M_j-1)                     (3)

when delta_j<=1/2 and M_j>=2 (use zero if M_j=1). Here h_2 is binary entropy in natural logs. Indeed couple two laws with mismatch probability their total variation, condition on the mismatch flag, and bound the conditional entropy of one variable given the other by the flag entropy plus the mismatch probability times log(M_j-1); reverse roles for the other sign. Monotonicity in the permitted delta range justifies the union-bound substitute. For j=0,1 the error is zero.

Combining (2) and (3), a general sufficient strict slice gate at k is

    E_(k-1)+2 E_k+E_(k+1) < 2 sigma^2/[R^2 k(k+1)].

For our fixed-degree polynomial populations both the variance-to-range ratio and the support-size estimate are uniform, as follows.

Use the whitened block coordinates of Section 3 in the pinned polynomial-weight manuscript: in a fixed dimension s<=m(D+1) the increments a_i lie in a full-rank lattice Lambda_n, are bounded by C, and satisfy (1/n)sum_i a_i a_i^T=I_s. The count-coordinate functional e is defined by e·a_i=1 for every i (sum the raw degree-zero coordinates across blocks). Consequently

    e=(1/n)sum_i a_i,       |e|=1,

by the identity Gram matrix. Write the weights as w_i=l·a_i. The centered coefficient vector is l_perp=l-(l·e)e, and

    sigma^2=(1/n)sum_i(w_i-mean w)^2=|l_perp|^2,
    R<=2 C |l_perp|.

Thus if the population is nonconstant, sigma^2/R^2>=1/(4 C^2) uniformly. This step is essential for arbitrarily close-to-constant coefficients; one must center the count direction rather than divide by the original uncentered coefficient norm.

For j<=n, even with repeated draws, each raw binomial-basis coordinate of the sample sum is an integer of magnitude O_D(n^(D+1)), hence M_j<=n^C' for a fixed C' (increasing constants for small n). Real projection can only reduce the support. For 1<=k<=n^(1/5), the three j=k-1,k,k+1 therefore have E_j<=C'' (k+1)^2 log n/n by (3), uniformly. On multiplication by k^2 this tends to zero because k^4 log n/n<=n^(-1/5)log n. The iid margin in (2) times k^2 is bounded below by sigma^2/R^2>=1/(4C^2). Hence for all sufficiently large n these sparse slices satisfy (1) with a uniform negative margin of order 1/k^2. This argument includes k=1 and needs no estimate for fixed-size polynomial sum coincidences.

## 4. Conditional local expansion in the dense slices

It remains to treat k and n-k both at least n^(1/5), where lambda=npq with p=k/n and q=1-p grows at a fixed polynomial rate. The pinned polynomial-weight theorem establishes the uniform lattice Fourier damping and joint local expansion for X=sum_i a_i B_i(p), with covariance lambda I_s, cell covolume d_n, bounded short basis, polynomial minimum spacing and polynomial support. Write eta=lambda^(-1/2), h=d_n eta^s. With mu=np e and z=eta(v-mu), it gives for every fixed J

    Pr(X=v)/h = phi_s(z)[1+sum_(j=1)^J eta^j P_(j,n)(z;p)]
                     +O_J(eta^(J+1)),                     (4)

uniformly over all lattice v, where the P_j are fixed-degree polynomials with all fixed-order explicit p derivatives uniformly bounded. They depend on the block lengths and fixed-degree design, not on the real projection coefficients. It also gives arbitrary polynomial tails outside |z|<=sqrt(C log n). The proof of (4) is the binomial-basis phase inverse and cumulant argument in Sections 2-3 of that manuscript; no new local-limit assumption is needed.

At p=k/n the event e·X=k is exactly at its mean, and conditioning on it gives the uniform k-subset law. In whitened coordinates its support is in the affine lattice e·v=k. Let

    V=e^perp,  Lambda_0=Lambda_n intersect V.

The count map sends Lambda_n onto Z: in the raw block basis each degree-zero basis element maps to 1, all others to 0. Take the noncount basis elements and the differences of each remaining count basis element with the first count basis element. They form an integer basis of Lambda_0 (the raw integer relation is that the sum of the count coordinates is zero), of uniformly bounded lengths. The full lattice basis consists of these and the first count basis vector, whose normal height is 1 because |e|=1. Thus Lambda_0 has covolume d_0=d_n in V, polynomially bounded below; its minimum spacing inherits the full lattice's polynomial bound. The affine slice is nonempty for every integer k.

Its normalized z points lie in a shift of eta Lambda_0 in V. Put r=s-1=dim V. The marginal count law is Bin(n,p); the same one-dimensional local expansion at its mean gives

    Pr(e·X=k) = eta phi_1(0)
           [1+sum_(j=1)^J eta^j b_j(p)+O_J(eta^(J+1))],

where the b_j are bounded-coefficient polynomials/smooth functions with uniformly bounded fixed p derivatives. This follows directly by applying the cumulant argument to the single count direction (unit increments, integer lattice); alternatively the expansion is uniform Stirling at k=np. In particular the marginal probability is >=c eta. In orthogonal coordinates e,V, evaluate (4) at e coordinate zero and divide by this marginal, expanding the reciprocal through order J. With h_0=d_0 eta^r we obtain

    Pr(X=v | e·X=k)/h_0 =
         phi_r(z)[1+sum_(j=1)^J eta^j R_(j,n)(z;p)]
             +O_J(eta^(J+1)).                              (5)

The new polynomial coefficients have the same uniform explicit p-derivative bounds. The absolute error is uniform over the affine slice, since each fixed Gaussian-polynomial is globally bounded. The conditional tail has arbitrary inverse polynomial decay by dividing the unconditional tail by >=c eta, costing at most O(sqrt n). Taking a larger fixed cutoff constant absorbs this. All conditional supports remain polynomial.

Since the population is nonconstant, l_perp is nonzero on V. Its output-fibre subgroup within the affine slice is

    Gamma_0={v in Lambda_0 : l_perp·v=0},

a primitive lattice of rank g<=r-1 in its span. This subgroup and the coefficient vector are independent of k for the fixed population. The conditional entropy h_k is exactly the entropy of the conditional law on the affine lattice modulo Gamma_0, up to the irrelevant fixed affine translation of the output. The case r=0 has only constant populations and was excluded.

Now apply Sections 4-5 of the pinned polynomial theorem to (5), replacing the ambient dimension s by r, lattice Lambda_n by Lambda_0, and period lattice by eta Gamma_0. All the hypotheses used there hold: bounded dimension, short full-lattice basis, polynomial minimum spacing/covolume/support, high-order absolute local expansion with bounded explicit p-derivatives, and arbitrary polynomial tails. The uniform shifted theta moment bound uses no basis or diameter control on Gamma_0. The normalized Riemann sum is uniform over the affine shift, which may depend on k. This matters: no differentiability of the actual affine shift or of the conditional law as a function of noninteger k is asserted.

More explicitly, periodize the Gaussian-polynomial terms of (5) over eta Gamma_0; on closest-representative central cosets, divide by the positive periodized Gaussian, using the arbitrary-shape moment bound and polynomial lower central density. Sum absolute local errors over polynomially many representatives and control tails by increasing the fixed order and cutoff. Expand (1+u)log(1+u) to arbitrary fixed order, integrate its coefficient functions via the uniform dual-lattice Riemann sums, and use that these coefficient integrals have mixed fixed-order derivatives in explicit p and log eta of size O(1+log n). These are precisely the conclusions of the already-proved quotient entropy calculus, not additional asymptotic claims. For every A>0 this yields, at every integer k in the dense gate,

    h_k= L(k)+sum_(j=1)^K eta^j C_j(p,n,eta)+O(n^(-A)),     (6)

with K fixed sufficiently large, and

    L(k)= -log d_0 +(r-g)/2 log(2*pi*e*lambda)
                     + S_(Gamma_0)(lambda).

Here S is the differential entropy of the isotropic wrapped Gaussian on span(Gamma_0)/Gamma_0, omitted if g=0. The C_j are defined by smooth coefficient integrals for continuous explicit p and period scale, even though (6) only asserts values at integer k. Thus

    p^l |d^l/dp^l [eta^j C_j(p,n,eta)]|
             <= C_(j,l) eta^j (1+log n),   l=0,1,2.        (7)

This uses that eta=(npq)^(-1/2) and the shape and subspace are fixed. It is not a derivative bound on the O(n^-A) error. These formulas are uniform on the short neighboring p interval (allow p<=0.51 near the midpoint). There is no restriction on the magnitudes of primitive integer relations.

## 5. Discrete curvature transfer

By complementing the sample, h_(n-k)=h_k, so it suffices to treat k<=n/2. For the dense case choose the threshold k>=n^(1/5) (the same calculation holds at k-1,k+1 using a slightly smaller lower gate constant). The wrapped Gaussian entropy S(u) is increasing and concave in variance u by the heat-flow identity in the pinned theorem,

    S'(u)=(1/2)integral f |grad log f|^2>=0,
    S''(u)=-(1/2)integral f ||Hess log f||^2<=0.

As lambda(k)=k(n-k)/n is concave, its composition is concave in real k. The noncompact real factor has dimension r-g>=1; its leading discrete curvature is

    Delta^2[(r-g)/2 log lambda(k)]
      =(r-g)/2 [log(1-1/k^2)+log(1-1/(n-k)^2)]
      <= -1/2 [1/k^2+1/(n-k)^2].

The other constant terms vanish. For each correction term in (6), the centered second difference at p with step 1/n is bounded in absolute value by the step squared times the sup of its second derivative on the neighboring interval. By (7) and p=k/n, this is O(eta^j(1+log n)/k^2)=o(1/k^2), uniformly on the dense gate. The O(n^-A) value error in (6) contributes O(n^-A) to the discrete second difference; take A=4, making it o(1/k^2). Thus

    h_(k-1)+h_(k+1)-2h_k
       <= -(1/2-o(1))/k^2

for the dense half-slices, uniformly over all coefficients. This proves their strict margin. Section 3 proves the same order of margin in all complementary sparse slices. Reflection proves the second half and completes the theorem.

## 6. Consequences and limits

For any fixed-degree polynomial population whose weighted Bernoulli sum recovers its selected cardinality, the entropy splits into H(Bin(n,p)) plus the Bernstein average of h_k. The second derivative of that average is n(n-1) times the Bernstein average of the discrete second differences. Hence (1), together with ordinary binomial concavity, gives common-bias strict concavity for this subclass directly, without invoking the universal low-bias Hessian theorem. The slice theorem itself is strictly stronger in its conclusion and covers all real polynomial coefficients independently of whether cardinality is recovered.

The quantitative iid inequality (2) and gate (3) are independent of polynomial structure. In any family where empirical variance is comparable to squared range and the sum support is polynomial, they settle every k=o((n/log n)^(1/4)), with an explicit finite gate. The remaining dense-slice problem for a general population is to prove an analogue of the joint local expansion (4) with appropriate quotient geometry, or to find a non-Gaussian route to the discrete curvature. Arbitrary real lists may have highly uneven ranges, sparse additive lattices, and growing dimension, so this argument does not resolve them.

Independent review should focus on the conditional lattice basis/covolume, uniform high-order quotient transfer at moving affine slices, and the sparse-sample margin. The iid information inequality is elementary and self-contained. No full formal verification, effective uniform cutoff, or external priority claim is made.
