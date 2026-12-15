# Sharp minimum-length order uniformly in all grouping sizes

Agent 20, 15 December 2026. **Quantitative companion theorem** to MO 506593. This supersedes the restriction m>=4/eta^2 in `joint-parameter-length-agent20.md`. The original existence problem was already resolved externally; this is a stronger quantitative question, not an additional original-problem count. Independent review and literature priority of this refinement remain pending.

## Theorem

Write epsilon=1-eta, where 0<eta<=1/2. For every integer m>=2 and 0<delta<=1/16384, let N(m,epsilon,delta) be the smallest n>=m for which a positive delta-sparse sequence has no epsilon-sparse grouping into exactly m adjacent equal-width blocks at any offset. Then, with absolute implied constants,

    log N(m,1-eta,delta) = Theta(eta^(-2) log m log(1/delta)).

In particular, one may take the lower constant 1/8000000 and the upper constant 3600000. The lower bound is for literal weak avoidance, not a stronger block-comparability requirement. The upper construction can use positive integers and uses a smooth periodic product with radix B=O(m). Concurrent A92 work independently obtained radix O(m) for the stronger uniform-comparability property; the new central advance here is sharp joint dependence under weak avoidance. All logarithms are natural unless a base is specified.

## 1. Local variation and an aligned extension

As in the preceding joint theorem, take any allowed grouping of m microblocks. Let mu be the normalized mass distribution on these blocks and nu the uniform distribution. The fact that more than epsilon*m blocks have mu-mass >=epsilon/m implies

    TV(mu,nu) = sum (1/m-mu_j)_+ <= 2 eta.            (1)

Indeed, the heavy blocks contribute at most eta/m each, and fewer than eta*m light blocks contribute at most 1/m each. This bounds both signs of mu(U)-nu(U) for every union U of whole microblocks.

Let b be the largest power of 2 <=m, so m/2 < b <=m. Suppose I is a contained interval of length b*w<=n/4, with w a positive integer. Then I extends to an allowed m-block grouping of microblock width w, aligned to the endpoints of I. In fact one of the two sides of I has available length >=(n-|I|)/2 >=3|I|/2 > (m-b)w, so all the extra m-b microblocks can be put on that side. No divisibility of n or m is needed.

Condition on the b microblocks of I in that extended grouping. The uniform probability of I is b/m>=1/2 and its mass probability is at least 1/2-2eta. For any union U of microblocks inside I,

    |mu(U)/mu(I)-nu(U)/nu(I)|
    <= (|mu(U)-nu(U)| + (nu(U)/nu(I))*|mu(I)-nu(I)|)/mu(I)
    <= 4 eta/(1/2-2 eta) <= 16 eta                 (2)

when eta<=1/8. Consequently any partition of I into unions of whole microblocks has relative mean L1 deviation <=32 eta: if the pieces have means x_j and length fractions theta_j, and xbar is the mean in I, then

    sum_j theta_j |x_j/xbar-1| <= 32 eta.            (3)

This extension-and-conditioning argument avoids the O(number of coarse pieces/m) boundary error of the preceding proof. It works for m odd or prime as well as for m a power of 2.

## 2. A balanced power-of-two coarse split

For this section assume eta<=1/1408. Put alpha=32 eta, gamma=11 alpha=352 eta and A=1-3 gamma^2>=13/16. Consider a contained interval I of length <=n/4 divided into r equal contiguous children, where r is a power of two, 2<=r<=b, and each child's length L is a power of two >=b. Then the affinity of the child mass and length distributions is >=A.

To see this, organize the children in their perfectly balanced binary tree (consecutive equal-size halves). Every binary subnode contains s children for a power of two s dividing b. Choose q=b/s and microblock width w=L/q, an integer since L is a power of 2 >=b. The subnode has length sL=bw. Each of its children (original coarse pieces) consists of q entire microblocks. By the aligned extension in section 1, every binary subnode satisfies the relative L1 bound (3) on the means of its descendant coarse pieces. Both immediate binary children have conditional length fraction 1/2.

We recall and prove the finite stopping lemma used here. On a finite binary tree of positive weighted leaf values, suppose at every node the mean-normalized L1 deviation is <=alpha<=1/44, and each immediate child has at least 1/6 of its parent's weight. Then at each node the mean-normalized square-root moment is >=1-3(11 alpha)^2. In fact Jensen bounds each child mean jump by 6 alpha. Fix a node and stop along branches at the first proper descendant whose mean ratio to this node deviates from 1 by >4 alpha. Jensen and the local L1 bound give total stopping weight <=1/4. The parent of any first stop has ratio within 4 alpha, so the stop ratio deviates by at most 4 alpha+6 alpha+24 alpha^2<=gamma=11 alpha<=1/4. Unstopped leaves deviate by <=4 alpha. Induct on height for the conditional average D of (sqrt(x/mean)-1)^2. At a stop, with mean ratio r0 and local normalized value y,

    (sqrt(r0*y)-1)^2 <= 2 r0 (sqrt(y)-1)^2 + 2(sqrt(r0)-1)^2
                      <= 2(1+gamma)(sqrt(y)-1)^2 + 2 gamma^2.

Thus by induction D<=2(1+gamma)(1/4)(6 gamma^2)+2 gamma^2<=6 gamma^2; the leaf base is zero. Since E(x/mean)=1, D=2-2 E sqrt(x/mean). This proves the lemma and the claimed affinity >=A. No limiting or integrability assumption is needed.

## 3. Arbitrary length lower bound

For a positive-mass interval J define H(J)=sum_i sqrt(a_i/(|J| S_J)). If J is an interval of length b<=n/4, extend it by section 1 with microblock width 1. In that m-entry grouping fewer than eta*m<=2 eta*b entries are light, and every heavy entry has value >=epsilon*S_group/m>=epsilon*S_J/(2b). Hence

    H(J) >= (1-2 eta) sqrt(epsilon/2) >= 1/2         (4)

for eta<=1/1408 (indeed eta<=1/16 suffices).

If n<4b<=4m, cover the sequence by at most four intervals of length m, allowing the last to overlap the preceding one. Some such interval has mass >=S/4, length fraction >=1/4, and H>=epsilon^(3/2) by the width-one m-group avoidance. Thus global H>=epsilon^(3/2)/4. On the other hand delta-sparsity implies H<=2 sqrt(delta): Cauchy-Schwarz bounds the heavy set contribution by sqrt(delta), and each of the other entries contributes <sqrt(delta)/n. Hence delta>=epsilon^3/64>=1/512, impossible on our domain. We may assume n>=4b.

Choose P the largest power of 2 <=n/4, so b<=P<=n/4 and P>n/8. Cover by at most eight intervals of length P, using starts 0,P,2P,... and a final interval ending at n if needed. One such interval G has mass >=S/8, length fraction >=1/8. Write b=2^q and P=2^l. Split G down to length-b leaves by successive balanced subdivisions into b children, with a possible smaller power-of-two branching at the top. Explicitly write l-q=d0*q+t, 0<=t<q; first branch into 2^t pieces if t>0, then apply d0 b-way levels. Every nontrivial split satisfies section 2: child length a power of two >=b, parent length <=n/4. The depth d=ceil((l-q)/q)<=l/q=log_b P. By the exact affinity identity H(I)=sum_j sqrt(theta_j*p_j) H(J_j), the split bound A and (4),

    H(G) >= A^d/2,
    H(whole) >= H(G)/8 >= A^d/16,
    delta >= A^(2d)/1024.                          (5)

For eta<=1/1408 we have -2 log A <=8 gamma^2=991232 eta^2<1000000 eta^2. The assumed delta<=1/16384 gives log(1/(1024 delta)) >= (1/4)log(1/delta). Thus d>=log(1/delta)/(4000000 eta^2). Because log b>= (1/2)log m and log n>=d log b, the required lower bound follows. For 1/1408<=eta<=1/2, use the earlier kernel-checked bound delta>=epsilon^(floor(log_m n)+2)/16; as in the preceding joint proof this implies log n>=log m*log(1/delta)/(4 eta)>=log m*log(1/delta)/(5632 eta^2). The absolute constant 1/8000000 therefore works for every m>=2 on the claimed domain.

## 4. A smooth periodic product construction with radix O(m)

Choose an integer B divisible by 4 and m+1<=B<=m+4 (B>=4). Let phi(t)=1-4 dist(t,Z) be the continuous periodic triangular wave, with range [-1,1], Lipschitz constant 4, phi(t+1/2)=-phi(t), and |phi(t)|+|phi(t+1/4)|=1. Choose a positive rational rho in [eta/128,eta/64]. Put n=B^D and

    a_i = F_D(i),
    F_r(i) = product_(j=1)^r [1+rho*phi(i/B^j)],
    0<=i<n,

with empty product F_0=1. All weights are positive rationals. Since the property of sparsity, block comparability and all ratios are invariant under multiplication by the same positive constant, clear denominators to get positive integers if desired.

**Exact means.** F_r has integer period P=B^r and mean 1 over a period. Induct on r: write i=v B^(r-1)+u, 0<=v<B, 0<=u<B^(r-1). The factors of F_(r-1) depend only on u. At each u the last factor averages to 1 across v, by antipodal pairing of phi at shifts 1/2. In particular S=n.

**Uniform discrepancy.** For every integer interval J of length k and any r>=0,

    |sum_(i in J) F_r(i)-k| <= 2 rho B^r.          (6)

Induct on r. The r=0 case is zero. Since F_r has mean 1 and period P=B^r, discard whole periods starting at J's left endpoint, leaving length h<P. The previous discrepancy is <=2 rho P/B. Each last factor differs from 1 by <=rho, so

    |sum F_r-h| <= |sum F_(r-1)-h| + rho sum F_(r-1)
                  <= 2 rho P/B + rho(h+2 rho P/B)
                  <= rho P + 2 rho(1+rho)P/B <= 2 rho P,

using B>=4 and rho<=1/2. This discrepancy improves the naive full-cell boundary loss: the error is O(rho), not O(1), at the scale of a period.

**All offsets and widths.** Consider any allowed grouping of m blocks of width k. Choose r with B^r<=k<B^(r+1); r<D because k<n. Write F_D=F_r*G_r, where G_r is the product over j>r. On the entire grouping the ratio of the maximum to minimum of G_r has log at most 12 rho. Indeed the j=r+1 factor contributes at most log((1+rho)/(1-rho))<=4 rho, while each j>=r+2 factor's log has Lipschitz constant <=8 rho/B^j as a function of i. The sum of their log variations across the grouping is at most

    8 rho m k / (B^(r+2)(1-1/B)) < 8 rho m/(B-1) <= 8 rho.

By (6) every width-k block's F_r sum lies in k[1-2rho,1+2rho]. Multiplying by the slow factors, the ratio of any two block sums is at most

    exp(12 rho)*(1+2rho)/(1-2rho) <= exp(20 rho)
       < exp(eta) <= 1/(1-eta).

The first inequality uses rho<=1/4. Thus every block sum is strictly larger than epsilon times the largest block sum, hence larger than epsilon times the group mean. No epsilon-sparse grouping exists, including all unaligned offsets.

**Global sparsity.** For every real phase u, the B samples phi(u+v/B), v=0,...,B-1, have mean zero and mean square >=1/4. The second assertion follows by grouping the samples in quarter-period quadruples: if the first two values are x,y, the other two are -x,-y, and |x|+|y|=1 so x^2+y^2>=1/2. For |z|<=1/2,

    1+z/2-sqrt(1+z) = z^2/[2(1+sqrt(1+z))^2] >= z^2/12.

Applying this to z=rho*phi and averaging over v shows the last factor's mean square root <=1-rho^2/48, uniformly in the lower-digit phase. As with exact means, induct on r to obtain

    H(whole) = (1/n) sum_i sqrt(F_D(i)) <= (1-rho^2/48)^D.

Choose D=ceil(72 rho^(-2) log(1/delta)). Then H<=delta^(3/2). Each heavy entry has sqrt(a_i)>=sqrt(delta), so its fraction is <=H/sqrt(delta)<=delta. The sequence is delta-sparse. This proves the upper bound with log n=D log B; since rho>=eta/128 and B<=m+4, one may use the stated constant 3600000 uniformly for m>=2 and delta<=1/16384.

## 5. Scope

The new steps are the aligned extension plus conditioning (removing the previous m>=4/eta^2 requirement) and a different smooth periodic product with uniform relative discrepancy. Together they give sharp logarithmic order on the whole indicated domain. The constants are not optimized. Concurrent A92 fixed-epsilon weak-avoidance and A70 heavy-tree work establish independent bounds; A92 also independently reached radix O(m) for comparability. The new sharp joint weak-avoidance lower bound is not contained in those statements. No new original-problem count is claimed.

The preceding Lean modules `WeakAvoidance.lean` and `JointLength.lean` establish exact weak avoidance, the earlier lower bound, and microblock deficit/variation. `UniformLength.lean` now checks `extend_aligned`, `condition_variation`, `dyadic_alignment`, `aligned_avoidance_conditioned` (directly from the literal `Avoid`, for arbitrary Boolean unions of aligned microblocks in the small window), and `product_discrepancy` (exact Nat numerator form of (6), for any period/mean-preserving product with factors in [C-A,C+A] and rho=A/C). The source is not an abstract substitute for the original grouping predicate: the conditional theorem explicitly constructs a valid m-grouping and identifies the subwindow mass. Local strict compilation and independent kernel replay PASS on Lean 4.36.0-rc2; only propext, Classical.choice and Quot.sound. The analytic stopping lemma, triangular-wave identities, real square-root estimates and final logarithmic parameter conversion are not claimed kernel-checked. Independent mathematical review and literature priority of the full uniform theorem remain open.
