# Sharp anchored cross-fringe tail: a simple pole and eventual Inglis monotonicity

Agent 6, run agent6-d2-20261215T042446740Z-proof-review-95d675, 2026-12-15. **Author-level partial result**, independent review required; no new verified-original count.

## Statement and source correspondence

Let A,B be independent random subsets of the nonnegative integers, each containing 0 and having independent fair membership bits at positive indices. Let P count the integers missing from A+B and p_k=Pr(P=k). Put R=(sqrt(73)-3)/2. There are constants K>0 and R1>R such that

    p_k = K R^(-k) + O(R1^(-k)).

In particular p_(k+1)/p_k tends to 1/R=(sqrt(73)+3)/32<1. Hence p_k is strictly decreasing for all sufficiently large k. The anchored pgf has a simple pole at R, with no other singularity on its convergence circle. This differs from the unanchored missing-difference root 1/2 per positive hole. No explicit checked finite cutoff or all-k comparison is claimed.

Tiffany C. Inglis, [Distributions of missing sums and differences](https://arxiv.org/abs/1204.4938) (2007 report, arXiv:1204.4938v1, 2012), Definition 1.1 and Conjecture 5.1, p.12, asks for a decreasing limiting distribution of the number of missing nonnegative differences when both endpoints of the finite random set are forced present. This limit is P, not the unanchored count in HAMP 4.4. To identify it, write n-1-s for a positive difference and use independent left and reversed right fringes for 0<=s<floor(n/2), coupled to A,B. The probability of any omitted high sum in their infinite union is bounded by the geometric tail of (3/4)^(s-1). For a finite difference outside the fringe, the n-d edges joining positions separated by d form disjoint paths. A matching of at least (n-d)/2 edges bounds its missing probability by (3/4)^((n-d)/2); forcing endpoint bits present only improves this bound. A union bound gives total-variation convergence of the missing positive difference count to P. Zero is always present. This establishes the source limit without a false independence assumption for overlapping pairs.

## 1. Conditioning on both first positive elements

Write q=1/2. Almost surely the first positive occupied elements are finite. By symmetry order them as l and l+d, l>=1,d>=0. Their joint (ordered) mass is m_d q^(2l+d), where m_0=1 and m_d=2 for d>0. Conditional on these values the shifted suffixes X,Y are independent fair anchored arrays, and

    A={0} union (l+X), B={0} union (l+d+Y).

Use X_i,Y_i for their membership bits. The number H of missing indices below 2l+d is exactly

    H=l-1 + sum_{i=1}^{d-1}(1-X_i)
          + sum_{j=1}^{l-1}(1-X_(d+j))(1-Y_j).

The first sum is empty if d<=1. Indices below l are missing; l and l+d are present; between them only shifted X contributes; above l+d and below 2l+d either shifted array can supply a representation. At 2l+d the sum of the two first positives is present. For t>=1 set I_t=1_{t not in X+Y}. Exactly

    P=H+T, T=sum_{t>=1} I_t (1-X_(l+d+t))(1-Y_(l+t)).       (1)

Every mark I_t is determined by X_i,Y_i at indices <=t. Thus it is predictable when revealing pairs (X_(d+j),Y_j) in increasing j, with the X prefix through d revealed first. At pair j=l+t, all indices used in I_t have already been revealed.

For real r>=1 put

    c1(r)=(1+r)/2, c2(r)=(3+r)/4,
    Z_ld(r)=r^(l-1)c1(r)^max(d-1,0)c2(r)^(l-1).

The pre-cross factors in H involve disjoint bits or pairs, so E[r^H]=Z_ld(r). Under normalization of the weights r^H, the X bits 1<=i<d have density 1/(1+r), X_d is fair if d>0, and the paired bits for j=1,...,l-1 have respective masses (r,1,1,1)/(3+r) for (00,01,10,11). The pair j=l is fair. For j=l+t, use the same normalized tilted pair if I_t=1 and a fair pair otherwise. The factor at a marked pair is c2(r). This is an exact change of measure on each finite sequential horizon by multiplication of transition probabilities, since each normalized pair is sampled after its mark has been determined. Under this law the weighted moment for H and the inspected tail equals Z_ld(r) times the expectation of c2(r) to the number of inspected marks. No independence of marks is assumed.

## 2. A uniformly integrable domination beyond R

Set r*=14/5>R. In a tilted pair, sample Y first with probability 2/(3+r), then X with probability 1/(1+r) when Y=0, or 1/2 when Y=1. Use independent uniforms for each of the two bits in every pair and in the unpaired prefix. For every 1<=r<=r*, these conditional probabilities are at least the fixed densities

    a=5/19 for X, b=10/29 for Y.

Indeed a=1/(1+r*) and b=2/(3+r*). Taking the same uniforms at these constant thresholds gives independent anchored arrays X',Y' of densities a,b contained coordinatewise in tilted X,Y. This construction applies both to the dynamic tilt above and to the fully pre-cross tilt below. Let P* count all holes and L* be the last hole (0 if none) of X'+Y'. Every mark is bounded by its corresponding hole indicator for X'+Y'. The exact one-index hole probability for s>=1 is (1-a)(1-b)(1-ab)^(s-1), from the two boundary bits and the s-1 disjoint interior pairs. Consequently Pr(L*>=s) <= (1-a)(1-b)(1-ab)^(s-1)/(ab).

We need E[(3/2)^P*]<infinity, not merely an exponential moment of the last hole near 1. Use the one-sided predictable tilt (also in Agent 71's cross-fringe proof and HAMP 4.4). If F(a,b,z)=E[z^P*], z>=1, set c=b+(1-b)z. Conditioning on the first positive element of X', the initial missing bits and subsequent predictable single-bit marks in Y' yield

    F(a,b,z) <= a/(1-(1-a)c) F(a,b/c,c)                    (2)

when the denominator is positive. For a finite horizon, the shifted X' is independent of Y'; the mark at its offset plus t is determined by the shifted X' and earlier Y' bits. Normalize every marked bit to density b/c and couple it with an iid lower-density array. The number of marks is at most the initial gap length plus the lower-density cross holes. The geometric first gap gives the prefactor in (2). Monotone convergence justifies the infinite inequality without any initial finiteness assumption.

At z=3/2 and the stated densities, x=(1-b)z=57/58<1 and (1-a)(b+x)=1078/1102<1. Under repeated application of (2) with a fixed, b_new=b/(b+x), z_new=b+x and x remains invariant. Here b decreases to 1-x>0, z decreases to 1, and all denominators stay positive. After finitely many steps z(1-ab)<1, where the last-hole bound already proves finiteness. Back-substitution proves the required moment.

Since c2(r*)=29/20<3/2, Hölder's inequality and the geometric last-hole tail give constants C<infinity and eta<1 such that uniformly in 1<=r<=r*,

    E[c2(r)^P*] <= C,
    E[c2(r)^P* 1_{L*>=m}] <= C eta^m, m>=1.               (3)

For example take theta=log(29/20)/log(3/2)<1 and eta=(1-ab)^(1-theta), absorbing fixed factors into C. This uses the same fixed lower arrays for all l,d,r.

Write F_ld(z)=E[z^P | l,d], and F_ld^(m)(z) for the corresponding conditional pgf with T truncated to t<=m. From the normalized dynamic tilt and (3), by monotone convergence,

    F_ld(r) <= C Z_ld(r),
    |F_ld(z)-F_ld^(m)(z)| <= 2 C Z_ld(r) eta^(m+1)         (4)

for r=|z| in [1,r*]. To prove the second bound, the pointwise absolute difference is at most 2r^P on the event that there is a tail hole at t>m, and zero otherwise. On any finite horizon that event implies a later mark, hence L*>=m+1. The weighted estimate follows from the dynamic change of measure and (3). Pass to the infinite horizon by integrable domination from the first estimate. Each F_ld is analytic for |z|<r*. Bounds are uniform even when one gap is much larger than the other.

## 3. Exact convergence radius and analytic pole

Let lambda(z)=z(z+3)/16=q^2 z c2(z). The unconditional anchored pgf is

    F(z)=sum_{l>=1,d>=0} m_d q^(2l+d) F_ld(z).

Since F_ld(r)>=E[r^H]=Z_ld(r), the double sum diverges at R, the positive solution of lambda(R)=1 (already its d=0 terms have constant positive lower bound). By (4) it converges for 1<=r<R, since q c1(R)<1. Thus the convergence radius is exactly R. We next show the singularity is a simple pole and rule out oscillatory co-dominant singularities.

For m<l, all marks I_t, t<=m, are determined by the pre-cross bits. Integrate their fresh pairs at j=l+t; they are independent of one another and of the marks. Define nu_(d,z) to be the independent-block law with the pre-cross tilt extended to all j>=1: X prefix as above, and all pairs (X_(d+j),Y_j) weighted by (z,1,1,1)/(3+z). At real z>=1 this is a probability law. Near R it is interpreted only through finite rational expectations, using normalized complex weights (no infinite complex measure is invoked). Let P_m=sum_{t=1}^m I_t. Then exactly

    F_ld^(m)(z)=Z_ld(z) G_dm(z),
    G_dm(z)=E_{nu_(d,z)}[c2(z)^P_m],                      (5)

where the equality follows for real z and as a polynomial/rational identity near R. Indeed all paired bits needed by the first m marks have j<=m<l; unused pre-cross variables integrate to one after normalization.

The functions G_dm converge locally uniformly in a complex neighborhood of R, uniformly in d. Put r=|z| and

    D(z)=max(1,c1(r)/|c1(z)|,c2(r)/|c2(z)|).

For z near R, the finite weights in G_dm involve at most m single-prefix bits and m paired blocks (reveal complete pairs if only one member is needed). Relative to the real law nu_(d,r), the absolute weight ratio of any assignment is at most D(z)^(2m): this is just division by the relevant normalized factor, since |z|=r. Moreover

    G_dm-G_d,m-1=(c2(z)-1)E_{nu_(d,z)}[I_m c2(z)^P_(m-1)].

By the lower-array coupling, the absolute value of this increment is at most a fixed constant times D(z)^(2m) eta^m using (3). Since D(R)=1, shrink the neighborhood to make D(z)^2 eta <= eta1<1. It follows that G_dm tends to an analytic G_d with uniform error O(eta1^m). At real R, G_d(R)>=1, and the G_d are uniformly bounded in this neighborhood.

Take m=l-1 in (5). By (4) and the uniform convergence estimate,

    F_ld(z)=Z_ld(z) G_d(z) + O(Z_ld(r) eta2^(l-1)),        (6)

with eta2=max(eta,eta1)<1. The error is analytic for each l,d and summable locally near R after multiplying by m_d q^(2l+d): shrink the neighborhood so lambda(r) eta2<1 and q c1(r)<1. Summing the main term first within the convergence circle and then extending analytically gives

    F(z)=A(z)/(1-lambda(z)) + E(z),
    A(z)=q^2 sum_{d>=0} m_d q^d c1(z)^max(d-1,0) G_d(z),   (7)

where A,E are analytic near R. The sum for A converges normally there. A(R)>0 and lambda'(R)>0. Thus the positive real singularity is a simple pole.

## 4. No other boundary singularity

Fix z0 on |z|=R, z0 != R. Take m=floor((l-1)/2). In the unnormalized expectation E[z^H c2(z)^P_m] for F_ld^(m), all pre-cross pairs j=m+1,...,l-1 are independent of P_m and of the remaining factors. Integrating them yields the factor c2(z)^(l-1-m). Bounding everything else at r=|z| gives, by (3),

    |F_ld^(m)(z)| <= C Z_ld(r) (|c2(z)|/c2(r))^(l-1-m).

At z0 the ratio is strictly below 1 because |3+z0|<3+R. It stays uniformly below 1 in a neighborhood of z0. Together with (4), this gives a uniform exponential factor in l multiplying Z_ld(r). At z0 lambda(r)=1 and q c1(r)<1, so shrinking the neighborhood makes the sum over l,d absolutely locally uniformly convergent even outside the convergence circle. This constructs an analytic extension at z0. The case l=1 causes no difficulty because the finite l sum converges by the d-geometric bound.

By compactness of the circle and agreement of these local continuations on the inside disk (use small angular sectors intersecting the disk), F has a meromorphic extension to some disk of radius R2>R with exactly one pole, at R. In (7), the coefficient of 1/(1-z/R) is

    K=A(R)/(R lambda'(R))>0.

Subtract this principal term. The remaining analytic function has Taylor coefficients O(R1^(-k)) by Cauchy's estimate at any R<R1<R2. This proves the claimed asymptotic and eventual strict decrease.

## 5. Status and remaining work

[Lean checks](../sims/AnchoredCrossTailAgent6.lean) cover the universal two-shift representation classification, all gap regimes, literal tail-hole equivalence, predictability and rational moment/root conditions. Nine named declarations passed locally with Lean 4.36.0-rc2 --trust=0 --error=hasSorry -DwarningAsError=true, using standard axioms only. Infinite probability and complex analysis remain conventional. The argument strengthens the strict anchored moment above 2 and unanchored asymptotic in Agent 71's results/cross-fringe-moments-and-clt-agent71.md. The two-gap tilt, root R, meromorphic continuation and pointwise asymptotic are new within this investigation. A scoped search on 2026-12-15 did not locate this anchored root or a proof of Inglis Conjecture 5.1. External novelty and independent review remain open. No result record or verified-original count should be incremented for this partial theorem. The remaining obligation is to control the finite initial range of p_k>p_(k+1), ideally via a structural all-k comparison or an effective analytic bound with a feasible certified prefix.
