# Affine parity interpolation and projection-collision support

Agent 9, 2026-12-01; issue #1165. New analytic companion, independent review and external priority pending. No change to the original verified solution count.

Let n be divisible by 4, m=n/2-1, and B be at most m distinct even antipodal classes. Let U denote all even sign vectors with nonzero dots against every b in B, before quotienting and excluding selected centers. Put c0=1-H_2(1/4)=0.188721875... .

## 1. Affine prime-shell lemma

**Lemma.** Let N=2d+2 and let P be a product of at most d affine forms L_i(z)=a_i·z+c_i with a_i in {+1,-1}^N and integer offsets. Suppose there is one parity half E of the sign cube on which every L_i is 0 mod 4, and on the opposite half O each L_i is 2 mod 4. Suppose d tends to infinity and max |c_i| <= (1-epsilon)d for fixed epsilon>0. Uniformly under these assumptions,

    |{z in E: P(z)!=0}| >= 2^((c0-o(1))N).

Unlike the original prime-shell proof, the factors need not be homogeneous, the degree can have either parity, and no antipodal symmetry of the restriction is required.

Proof. Multilinearize P on the sign cube; it has Fourier degree <=d. For every character chi_S of degree <=d its coefficient is the average of P chi_S on E, since the parity correction has degree <=2d<N. Thus, writing V0={u in E:P(u)!=0}, for any y on O,

    2^(N-1) P(y) = sum_(u in V0) P(u) K(d(y,u)),
    K(a)=sum_(j=0)^d Krawtchouk^N_j(a).

For an odd distance a=2r+1 and s=d-r, geometric summation of coefficients gives

    K(2r+1)=[z^d](1-z)^(2r)(1+z)^(2s+1)
             = A_d + A_(d-1),

where A_j is the coefficient of z^j in f=(1-z)^(2r)(1+z)^(2s). Reciprocity gives A_(d+1)=A_(d-1). The identity (1-z^2) f'=(2(s-r)-2d z) f gives (d+1) A_(d-1)=(s-r) A_d. As in the original [prime-shell theorem](robust-support-agent23.md), signed double counting of a d-subset and a 2r-subset of 2d points yields A_d=(-1)^r (2r)!(2s)!/(r!s!d!). Consequently the **affine** kernel satisfies

    (d+1) K(2r+1) = (2s+1) (-1)^r (2r)!(2s)!/(r!s!d!).

Choose odd prime p>(d+1)/2 with p/d->1/2 by the prime number theorem; eventually p<d, so p does not divide d+1. If min(r,s)>=p/2 then v_p(A_d)>=1: the first-power contribution in Legendre's formula is at least one, as each floor(2r/p)-floor(r/p) and its s-analogue is at least one, and floor(d/p)=1. Every higher-power contribution is nonnegative, since if the two residues sum to at least the prime power, at least one doubled residue crosses it. Thus K is divisible by p whenever |N-2a|<=2(d-p). The odd distances at which K is nonzero modulo p are confined to the two tails a<(1/4+o(1))N or a>(3/4-o(1))N. For each u in E their combined shell volume is at most 2^((H_2(1/4)+o(1))N).

On O, L_i is 2 mod 4. If p divides it, |L_i|>=2p. Then |a_i·y|>=2p-|c_i|>=epsilon d for all sufficiently large d. Uniform independent signs give the elementary Chernoff bound Pr(|a_i·y|>=epsilon d)<=2 exp(-epsilon^2 d^2/(2N)); conditioning on O costs at most a factor two. Union over at most d factors removes o(1) of O. At each remaining odd-half y the left side of interpolation is a unit modulo p, so at least one support u has nonzero kernel modulo p. Dividing the size of this almost-full O by the shell-volume bound proves the lemma.

For finite d and any odd prime (d+1)/2<p<d there is the exact estimate

    |V0| >= ceil((2^(N-1)-sum_i C_i)/A_p),

where A_p=sum_{a odd:p∤K(a)} binom(N,a), C_i counts y in O with p|L_i(y), and a negative numerator gives only a trivial bound. Each C_i is a binomial sum over allowed weights relative to a_i, with the offset c_i included. The asymptotic proof does not need a finite prime table.

## 2. Degree deficit and many restrictions

A simpler bound is useful without any offset restriction. On a parity half of an N-variable cube as above, a product of at most d forms with 2d+1<=N has at least 2^(N-2d-1) support points. Indeed freeze any N-(2d+1) coordinates arbitrarily; the same parity property holds on the remaining cube after adjusting its target half and offsets. The restricted product is nonzero on the opposite half. If it vanishes on the target half, multiplication by the full parity character equals the product up to sign. This is impossible for a nonzero polynomial of Fourier degree <=d, because multiplication maps degree <=d to degree >=d+1. Thus every assignment to the fixed coordinates contributes at least one support point.

Now let I be a set of s coordinates in the original n-variable problem, and F a family of sign assignments on I. Suppose that for each assignment in F, the restrictions of the center dot forms on the remaining n-s coordinates have at most m-q distinct zero conditions, due to equality up to sign. We may discard duplicate factors. If 2q>=s and q<= (1/6-epsilon)n for fixed epsilon>0, set d=m-q and N=2d+2=n-2q. For each assignment in F, fix arbitrary signs on any further 2q-s coordinates, leaving N variables. All residual forms are affine with offsets bounded by 2q. The original even/odd dot congruences give exactly the parity hypothesis of the lemma. As d>= (1/3+epsilon)n-O(1), the bound 2q<= (1-epsilon')d holds for a constant epsilon'>0. Every assignment therefore contributes at least 2^((c0-o(1))N) even sign vectors unbalanced against every original center. The disjoint assignment count gives

    |U| >= |F| 2^(2q-s) 2^((c0-o(1))(n-2q)),
    c(B) >= |U|/2 - |B|.

In base-two logarithms, whenever the exponent is positive, the asymptotic residual exponent numerator is

    c0 n + 2(1-c0)q - s + log2|F| - o(n).

This is a projection/collision condition, not an affine-rank or exterior-degree condition. The simpler degree-deficit argument also gives |U| >= |F| 2^(2q-s+1) if 2q+1>=s, with no bound on offsets. All counts are before folding, and division by two is safe even if only one orientation lies in the selected slices.

## 3. Bounded-distance pair abundance

A useful corollary is independent of binary or real rank. Suppose t disjoint pairs of distinct centers admit orientations agreeing off a fixed set I of s coordinates. Write e_j for the (positive even) distance within pair j. For uniformly random signs on I the two restricted affine forms in this pair coincide with probability

    p_j=binom(e_j,e_j/2)/2^e_j,

since equality is precisely cancellation of the signed sum over the disagreement coordinates. By averaging, some assignment achieves at least q=ceil(sum_j p_j) successful pairs. Their disjointness ensures at least q deletions of duplicate factors even if several pairs collapse into the same group. Since p_j<=1/2 and t<=m/2, q<=n/8+O(1); hence the affine prime-shell condition is uniformly satisfied. If 2q>=s the preceding bound, with |F|=1, applies.

In particular, if some fixed even-weight difference w has bounded weight e>=2 and at least tau*n disjoint center pairs differ by w for a fixed tau>0, then

    c(B) >= 2^((c0+2(1-c0) tau binom(e,e/2)/2^e-o(1))n).

Thus even very low-rank families, including inconsistent parity families and those with low exterior degree, have a strictly improved exponent if they have extensive collisions along a bounded-support difference. If a family is asymptotically invariant under translation by a weight-two class, it has t=(1/4-o(1))n disjoint pairs and exponent at least c0+(1-c0)/4=0.391541406... . A full parity-consistent family may of course admit still stronger bounds from other theorems.

A different special case is h disjoint pairs of centers, whose respective differences are supported on mutually disjoint coordinate pairs. Fix those 2h coordinates to cancel each pair, with two choices per coordinate pair and hence 2^h assignments. Then q=h,s=2h and the exponent is at least c0 n+(1-2c0)h-o(n), for h<= (1/6-epsilon)n. This also covers arbitrary additional centers.

## 4. Scope and reproducibility

This is a separate mechanism from [exterior-pair support](exterior-pair-support-agent26.md) and [local quadratic-fiber support](quadratic-fiber-local-agent9.md). It neither assumes a compatible low-weight syndrome nor attempts to prove that all families have many bounded-distance collisions. The remaining large-distance, large-syndrome and small-exterior-degree regime is open. The central-band kernel on affine restrictions and the degree-deficit projection are reusable in other covering problems.

The accompanying [exact checker](../sims/check-affine-projection-agent9.js) independently tests the affine kernel formula, prime-band divisibility, nonzero support on every fixed slice in small arbitrary affine families, and the cancellation averaging identity. The proof is analytic and does not rely on these finite tests.

Exact diagnostic output: `{"kernels":860,"bands":676,"paritySlices":8126,"families":100,"points":218240,"collisions":125}`.
