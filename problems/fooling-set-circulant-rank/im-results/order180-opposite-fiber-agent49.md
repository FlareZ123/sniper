# Exact rational circulant rank at order 180 and opposite-fiber Fourier sign rigidity

**Author-level complete companion:** R_Q(180)=28. This settles the six rank-27 residual conductor masks in Agent63's [exact support-cover theorem](https://github.com/FlareZ123/sniper/blob/3f06a28151bdacbde04fcc5834e00227897680e3/problems/fooling-set-circulant-rank/im-results/order180-support-cover-agent63.md), exact blob cc50409924bc1b2887bfc10e5aee9bdb1e76c0a4. It does not re-solve or increment the count for the already verified original FHLT Q6.2. The analytic result below is new relative to that frozen six-mask frontier; independent mathematical review and scoped external priority remain open.

## 1. Normalization and additive rigidity

A rational circulant fooling-set matrix has normalized difference function f on C_n, f(0)=1 and f(t)f(-t)=0 for every t!=0. Fourier diagonalization gives rank equal to the number of nonzero complex Fourier coefficients. Rationality makes the support a union of exact conductor classes, of sizes phi(d) for d|n. Fourier-transforming the pointwise product f(t)f(-t)=delta_0(t) shows that the difference set of the Fourier support is all C_n.

We recall the elementary additive rigidity (also used in A70/A130's earlier proofs). If f on a product of two nontrivial groups A x B is additive, write f(a,b)=u(a)+v(b)-1 with u(0)=v(0)=1. On each nonzero opposite pair choose one argument on each axis with value zero. If these are a,b, the product at (a,b) forces u(-a)+v(-b)=1. Thus the opposite values are constants c,d, with c+d=1. The products at (a,-b) force cd=0. Consequently one axis function is delta at its origin and the other is a normalized skew selector: value 1 at 0, values in {0,1} and complementary values on every nonzero opposite pair. If an axis has a nonzero self-inverse element it must be the delta axis, since its selected zero and opposite zero coincide.

## 2. Opposite-fiber sign rigidity on every odd finite abelian group

Let Y be any finite abelian group of odd order N>=3. Let u be either delta_0 or a normalized skew selector as above. Define the normalized Fourier transform by hat(u)(chi)=N^(-1) sum_y u(y) conjugate(chi(y)). For each nontrivial character chi choose a sign s_chi in {+1,-1}, with s_chi=s_(chi^-1). Define the real, mean-zero function h by

    hat(h)(chi)=s_chi hat(u)(chi) for chi!=1,    hat(h)(1)=0.

Suppose two opposite fibers satisfy, for real constants a,b,

    (a+h(y))(b+h(-y))=0  for EVERY y in Y.                 (P)

Then **all signs s_chi are equal**. If u is a normalized skew selector, the two entire fibers are necessarily sigma(u-1) for that common sign sigma; in particular a=b=-sigma*(N-1)/(2N). If u=delta_0, the conclusion about uniform signs still holds (the offsets need not agree).

Proof, skew case. Put u_e(y)=(u(y)+u(-y))/2=(1+delta_0(y))/2 and u_o=(u(y)-u(-y))/2. The normalized squared norms of u_e-mean(u) and u_o are respectively (N-1)/(4N^2) and (N-1)/(4N). The sign multiplier is an isometry by Parseval, and commutes with inversion because the signs agree on inverse characters. Thus h_e,h_o have these same squared norms; h_o!=0. Subtract (P) at y and -y to get (a-b)(h(-y)-h(y))=0, whence a=b. The equation at y=0 gives a=-h(0). Averaging (P) over Y gives

    a^2 = ||h_o||_2^2 - ||h_e||_2^2 = (N-1)^2/(4N^2).

The real part of each nontrivial coefficient hat(u)(chi) is 1/(2N), from the even part (1+delta_0)/2; its imaginary part cancels with that of the inverse character. Fourier inversion therefore gives h(0)=(sum_(chi!=1) s_chi)/(2N). Its absolute value is (N-1)/(2N), so equality in the triangle inequality forces a single common sign. Then h=sigma(u-mean(u)), mean(u)=(N+1)/(2N), and the stated fiber follows.

Proof, delta case. Every nontrivial Fourier coefficient of u is 1/N. The signed h is real, even, and nonconstant. By (P) h takes at most two values. Write h=alpha+beta 1_S with beta!=0 and S a nonempty proper subset invariant under inversion. Its nontrivial Fourier coefficients are s_chi/(N beta). Thus the group convolution 1_S*1_S (unnormalized) has constant Fourier coefficient on all nontrivial characters, hence is constant at every nonzero y. This constant is an integer. Modulo 2 its value at y is exactly 1_S(y/2): off-diagonal ordered pairs contributing to y pair up, and doubling is a bijection on an odd-order group. It follows that membership of every nonzero point in S is identical. Since S is nonempty and proper, S={0} or Y minus {0}. The mean-zero h is then a scalar multiple of delta_0-1/N, so all signs are the same. QED.

The skew proof strengthens the earlier A130 parity-slice Parseval argument by allowing two distinct paired offsets and proving sign uniformity, not merely an absolute-mean identity. The delta proof uses the elementary symmetric-difference-set parity obstruction. No rationality or cyclicity is required for this lemma.

## 3. Exact support-cover residual and notation

A63's pinned standard-library [certificate](https://github.com/FlareZ123/sniper/blob/3f06a28151bdacbde04fcc5834e00227897680e3/problems/fooling-set-circulant-rank/sims/order180_support_cover_agent63.py), exact blob 8b1b2d825481119cf3a191ff97d61c2da33f982f, uses all 18 divisors of 180. For each conductor d form A_d={(180/d)j mod 180: gcd(j,d)=1}, and form each pair difference bitset A_d-A_e. For every nonempty subset of conductors the union of pair bitsets is precisely its full support difference set. The certificate checks all 262143 masks, weights by sum phi(d), and obtains minimum difference-cover weight 27 and precisely the following six weight-27 masks. This is the previously completed computation, not a new mask census.

| Label | Exact conductor set |
|---|---|
| 1 | 2,3,4,5,9,10,20 |
| 2 | 1,4,5,6,9,10,20 |
| 3 | 2,5,9,10,12,20 |
| 4 | 2,3,4,5,10,18,20 |
| 5 | 1,4,5,6,10,18,20 |
| 6 | 1,5,10,12,18,20 |

We exclude all six. Use CRT coordinates (x,y,z) on C4 x C9 x C5. Each conductor d is uniquely the product of its exact orders on these three axes. Every one of the masks has no Fourier coefficient simultaneously nontrivial on C9 and C5. Each nontrivial C9 conductor (3 or 9) is attached to one exact C4 conductor and to trivial C5. Evaluating x at 0,2 or comparing even and odd x therefore gives known signs on the C9 Fourier coefficients; this does not assert that restriction preserves every original Fourier coefficient individually.

### 3.1 Masks 3 and 6

At x=0, the restriction on (y,z) is normalized additive and both groups are odd, so u(y)=f(0,y,0) is either delta or a normalized skew selector by Section 1. For each nontrivial C9 character the Fourier coefficient of f(0,y,z), considered as a function of y with z fixed, is that of u and is nonzero; the z dependence changes only the constant coefficient. The C9 order-three sector has C4 order four (conductor 12). The C9 order-nine sector has C4 order one or two (conductor 9 or 18). Thus at x=2 the former is negated (both primitive fourth-root phases at 2 equal -1) and the latter unchanged. Take the fiber x=2,z=0, which is its own opposite in the other coordinates. Its nontrivial y Fourier coefficients have the nonuniform sign pattern (- on order 3, + on order 9). Since x=2 is nonzero, every y has a zero paired product. Section 2 excludes this for either possible u, regardless of the constant coefficient of this fiber. Masks 3 and 6 are impossible.

### 3.2 Masks 1, 2, 4 and 5

The even-x subgroup A={0,2} x C5 has order ten. The restriction to A x C9 is additive because all nontrivial y modes have trivial or parity-only x dependence, and are independent of z. As A has an involution, its axis is delta and the y axis is a normalized skew selector u:

    f(x,y,z)=delta_((x,z)=(0,0))+u(y)-1   for even x.

On odd x, the nontrivial y Fourier coefficients of each fiber are obtained from those of u by a sign per conductor: + for pure y conductor and - for twice that conductor. Pair x=1,z with x=3,-z. Section 2 rules out any nonuniform signs. Mask 2 has signs (-,+) for (3,9), and mask 4 has (+,-); both are impossible.

For masks 1 and 5 the signs are uniform sigma=+1 and -1, respectively. Section 2 forces every odd-x fiber to be sigma(u(y)-1). In particular the mean over the even-x subgroup and all y,z is

    m_even = 1/10 - 4/9 = -31/90,

whereas the mean over the odd-x coset and all y,z is

    m_odd = -sigma*4/9 = -sigma*40/90.

The exact conductor-one Fourier coefficient is (m_even+m_odd)/2 and the conductor-two coefficient is (m_even-m_odd)/2. Both are nonzero since their absolute means differ. But mask 1 omits conductor 1, and mask 5 omits conductor 2. This excludes the last two masks. QED.

## 4. Matching construction, status and reproduction

On C20 x C9 take f(x,y)=delta_(x=0)-H(y), with H(y)=1 for y=1,2,3,4 and H(y)=0 otherwise. Its opposite products are zero at every nonzero pair, and f(0,0)=1. Its nineteen nontrivial X modes and eight nontrivial Y modes are nonzero; the latter have real part 1/(2*9) for -H. Its mean 1/20-4/9 is also nonzero. No mixed modes occur. The exact rank is 19+8+1=28. Together with A63's exhaustive difference-cover lower bound and the six exclusions, **R_Q(180)=28**.

New reproducible finite checks: [Order180Agent49.lean](../sims/Order180Agent49.lean) (exact blob 697890b5a6bda4aca2d49b62999ebce4a9c73f91) and [order180_agent49.py](../sims/order180_agent49.py) (ddc3dbd8bfe1c15ee2c502ba135ffd383141fd79). The Lean file passed locally with Lean 4.36.0-rc2, --trust=0 and warningAsError, three finite profile declarations with only propext, Classical.choice, Quot.sound and two axiom-free arithmetic declarations. The tests independently check the sixteen normalized skew profiles, one delta, all paired real root candidates after clearing denominators, uniform offsets, the six mask reductions and the explicit witness. They do not purport to formalize Fourier/Parseval or the general odd-group lemma. The prior support census is pinned and replayed once in the integrated push-triggered CI, [run 49460950764](https://github.com/FlareZ123/sniper/actions/runs/49460950764), exact head a0cc51c1bd56e33362f5144e57cb86937fecd0da (queued at writing). No additional original-problem count. Request independent review of the analytic sign-rigidity lemma, the restriction sign bookkeeping, and the inherited exact support-cover certificate.
