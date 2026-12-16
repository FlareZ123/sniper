# Exact planar projection-converse failure for every n >= 3: a finite segment construction

Director, 2026-12-03. Analytic companion to Agent31's circular construction (author blob dbf74ce318d6fb6116bfa6e47e3023ef4d873ed3). This closes the missing n=3 case and provides one common active law for all n>=3. Independent persistent review and scoped novelty remain pending; no new original-problem count.

## Theorem

For every integer n>=3 there exists a compact planar law F_n such that all line projections are n-completely mixable but F_n is not vector n-completely mixable. The same holds for some globally smooth densities positive on the interior of a closed disk that is their support, and for densities smooth on the interior and bounded below on the disk. In contrast, for integrable laws the projection converse holds for n=1 and n=2 (in every finite dimension when all line projections are tested). Thus n=3 is the exact first planar failure. This does not decide the uniform-convex-body problem or characterize all additional assumptions in Wang OP6.

## 1. A fixed planar active law

Let a=(1,0), lambda=5/2, and v_i=(i/2,1) for i=0,...,39. Let H be the equal-weight mixture of the 40 uniform laws on the segments a+[-1,1]v_i. Define

    F_n = (1-lambda/n) delta_0 + (lambda/n) H.

Its mean is lambda*a/n. The origin and lambda*a are outside all supporting lines of H (the lines pass through a and none is horizontal). In a hypothetical vector n-mix, let K be the number of active, nonzero slots. Then E K=lambda, while K=0,1 is impossible. If K=2, a nonzero coordinate x lies in the intersection of one supporting line through a and the reflection of another through lambda*a/2, hence a line through (lambda-1)*a. These two lines never coincide: unequal directions cannot coincide, and equal directions are nonhorizontal while their centers differ by the nonzero horizontal vector (lambda-2)*a. Their intersection is empty or a single point. The union over all ordered line pairs is finite and has H-measure zero. The finite union bound over slots excludes K=2 almost surely. Therefore K>=3 a.s., contrary to E K=5/2. This argument uses no scalar theorem.

## 2. Scalar packet accounting

Fix a nonzero linear functional u. Write b=u(a), z=u((0,1)). For b!=0 rescale by b, so the active scalar law is

    G = (1/40) sum_{i=0}^{39} U[1-r_i,1+r_i],
    r_i=|i/2+z/b|.

A zero radius means a point mass. We construct a finite nonnegative measure on packets with two or three scalar active slots, every packet summing to lambda=5/2, such that the sum of all slot marginals, weighted by packet intensity, is exactly G. Since the first moment of G is 1, the sum of packet intensities is 1/lambda. Multiplying intensities by lambda gives probabilities; pad each packet with zeros to length n and uniformly permute the slots. The resulting identical marginals are (lambda/n)G+(1-lambda/n)delta_0 and sum lambda. Multiplying by b restores the required projection of F_n. This bookkeeping counts slots, not whether a scalar realization happens to equal zero.

For b=0, all active projected uniforms are centered at zero. Each admits a reflected two-mix and a three-mix (the latter follows from the equal-length triangle construction in Section 4). For every normalized active component allocate mass 2/5 to pairs and 3/5 to triples, with intensities mass/2 and mass/3; the total is 2/5, and the same padding argument applies. The zero functional is trivial.

## 3. Good interval: a monotone residual

For r>=1/2, let G_r=U[1-r,1+r]. Take the submeasure P of mass 2/5 uniform on J=[3/2-r,1+r], symmetric about 5/4. The length of J is 2r-1/2. Its density does not exceed that of G_r, because (2/5)*2r <= 2r-1/2 for r>=1/2. The remaining probability law R=(G_r-P)/(3/5) has nonincreasing density on [1-r,1+r]: the constant original density drops at the left endpoint of J and is constant thereafter. Its mean is

    (1-(2/5)*(5/4))/(3/5)=5/6.

The mean is at least 1-r/3 precisely when r>=1/2. By B. Wang and R. Wang (2011), Corollary 2.9 (or the affine form of Theorem 2.4), a law with nonincreasing density on [l,h] and mean >=l+(h-l)/3 is 3-completely mixable. Thus R has a three-mix with sum 5/2. P/(2/5) gives a pair by reflection with that same sum. For a component of active mass M use intensities M*(2/5)/2 and M*(3/5)/3. All good radii, including the boundary r=1/2, are covered.

Source: B. Wang and R. Wang, The complete mixability and convex minimization problems with monotone marginal densities, J. Multivariate Analysis (2011), author PDF https://sas.uwaterloo.ca/~wang/papers/2011Wang-Wang-JMVA.pdf , Corollary 2.9, p.13. Extracted primary text checked 2026-12-03; screenshot request returned inaccessible. This is the only external mathematical theorem needed beyond elementary geometry/probability. The residual is absolutely continuous, even if a different component of G is an atom.

## 4. A bad interval and two good radii differing by 1/2

Suppose a bad radius s<1/2 has active mass w to be processed. Choose two good components with radii r and r'=r-1/2, r>=5/2. Use mass M=2w/q from the r component, where q=(2r-1/2)/(2r), and mass M'=M*r'/r from the r' component. Both components are then used at equal density M/(2r)=M'/(2r').

Partition the larger interval [1-r,1+r] into

    L=[1-r,r+1/2],    A=[r+1/2,r+1].

The uniform law on L has center 3/4 and radius r-1/4; its active mass is M*q=2w. The bad uniform has center 1. The three uniforms with centers (1,3/4,3/4) and radii (s,r-1/4,r-1/4) admit a joint mix: choose three vectors in a plane whose lengths are those radii and whose sum is zero (triangle inequality), embed in R^3, and dot them with a uniform point on the unit sphere S^2. The dot products individually are uniform on the respective symmetric intervals, since the height of a uniform S^2 point is uniform on [-1,1]. For s=0 take opposite equal vectors and the zero vector. Add the centers. Use intensity w, consuming exactly the entire bad portion and all mass 2w on L.

The smaller interval [3/2-r,r+1/2] partitions into

    B=[3/2-r,2-r],    C=[2-r,r+1/2].

The caps A and B have width 1/2 and equal density, and reflection x -> 5/2-x maps A onto B. Couple them as a pair with intensity M/(4r), consuming both caps. The remaining interval C is symmetric about 5/4, so use reflected pairs of its uniform law with intensity half its active mass. Endpoints of the partitions have zero uniform mass. This processes the entire three-component block with every packet summing to 5/2, with no density approximation or dependence on a nondegenerate bad radius.

## 5. Enough disjoint donor components in every direction

The grid i/2+z/b has spacing 1/2. At most two of its 40 entries have absolute value <1/2; at most eight have absolute value <2. Hence at least 32 entries have absolute value >=2. On at least one sign side there are at least 16 such entries, forming a consecutive block in the original index order. Take six disjoint adjacent pairs there (only twelve entries needed). Within each pair, the larger absolute value r>=5/2 and smaller r'=r-1/2>=2.

Each bad component of weight 1/40 is split into three equal pieces w=1/120. Assign three disjoint donor pairs to each bad component; at most six pairs are needed. Since q>=9/10, the mass required from a larger donor is

    M <= (20/9)/120 = 1/54 < 1/40,

and M'<M, so no donor is overdrawn. No donor is bad. Apply Section 4 to each piece, leaving nonnegative unused masses of good components. Apply Section 3 to every remaining good mass. This proves the packet decomposition of Section 2 for every real z/b, including exact grid zeros and boundary radii. All component counts are finite and all interval/mass formulas exact.

## 6. Smooth full-support counterexamples and exact threshold

For a fixed n, the set of vector n-CM laws supported on a common compact set is weakly closed: take a convergent subsequence of constant-sum couplings on the compact Cartesian power, pass marginals to the limit, and use continuity of the sum and convergence of the means. Therefore the constructed F_n has an open weak neighborhood (within a sufficiently large compact disk) disjoint from vector n-CM laws.

Let eta_e be a smooth radial probability bump supported in the radius-e disk about zero. It is vector n-CM by rotating a single random point by all n-th roots of unity, yielding sum zero. Convolution of F_n with eta_e preserves scalar n-CM, by independently adding scalar constant-sum couplings. It preserves the vector mean m=lambda*a/n. Choose a smooth radial density U about m supported on a large closed disk D containing all the perturbed supports, positive on its interior. U is vector n-CM by the same rotation argument. The mixture (1-d)(F_n*eta_e)+d U has scalar n-CM in all directions since both components have the same mean. For e,d>0 sufficiently small it is not vector n-CM by weak closure, and has globally smooth density positive on the interior of D. Replacing U by the uniform law on D gives the positive lower bound variant, smooth in the interior.

For n=1 the projected laws must be point masses, so the vector law is a point mass. For n=2 and an integrable vector law, complete mixability of every line projection implies symmetry of every projection centered at its projected mean (the partner is the negative of the first centered variable). By the Cramer-Wold uniqueness theorem the centered vector law equals its reflection. Pairing X with 2m-X gives vector 2-CM. The exact planar threshold for failure among compact or integrable laws is therefore 3. The unrestricted definition has a different n=2 planar endpoint; see the [scope correction and all-dimensional extension](all-dimensional-projection-threshold-agent4.md#7-exact-n12-scope-including-a-nonintegrable-planar-example).

## 7. Scope and reproducibility

This is a new elementary geometric companion to Agent31's n>=4 circle law and all-dimensional sufficiently-large-n extension. It neither relies on the eight-circle density bound nor on the n>=4 lower-density mixability theorem. It does not assert that every proper-subspace projection is n-CM for d>2 at n=3 (the planar embedding only guarantees line projections). It does not resolve Wang OP5 or the open-ended sufficient-conditions portion of OP6. Independent A/B review and external priority for this strengthening are pending. The exact inequalities and grid bound are analytic; finite diagnostics do not replace them.
