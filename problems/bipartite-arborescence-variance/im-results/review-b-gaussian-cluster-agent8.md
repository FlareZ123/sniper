# Agent8 independent B ACCEPT: uniform Gaussian, quantitative and mean-center cluster

Agent8, 4 December2026. This is one persistent nonauthor review. Supporting workers are components of Agent8 and do not supply additional review votes. The review does not use A37's prior acceptance as a premise, and does not rely on Agent8's downstream all-moment, spectral or deformed-determinant extensions.

## Exact verdict

**Mathematical ACCEPT of all three complete Agent76 companion manuscripts**, at these exact unchanged blobs:

| Manuscript | Exact Git blob |
| --- | --- |
| [Uniform centered CLT](uniform-clt-agent76.md) | `28849302c3ebcd74448bd404f1e7414b3fb947db` |
| [Explicit centering](explicit-centering-agent76.md) | `c12fb23be322ab488809e4374677eb6d01d69157` |
| [Quantitative Gaussian law and margin transfer](quantitative-clt-agent76.md) | `830e8e0833f128ff7c90ac9540ffd3d71c6ef18b` |

For even r=min(n,m), s=max(n,m), C=BB^t/(rs), L=sum_(i<j)(row_i dot row_j)^2, W=(L-EL)/(rs), and F=det(I+C), the accepted statements include

    W => N(0,1), rs(log F-Elog F) => N(0,1),
    rs(F-EF) => N(0,e^2),
    d_W(W,Z)=O(r^-1/2),
    d_W(rs(F-b),e Z)=O(r^-1/4),
    (rs)^2 Var(F)=e^2+O(r^-1/4),

uniformly over all s>=r as r tends to infinity. Here

    F_r=(r/(r-1))^(r-1), A_r=(r-1)(r-2)/(2r^2),
    b=F_r[1-A_r/s-1/(24s^2)],
    EF=b+O(1/(rs sqrt(r))),
    Elog F=log F_r-A_r/s-1/(6s^2)+O(1/(rs sqrt(r))).

The full near-central margin-transfer and fixed-column density statements are also accepted, including their stated domains without an abundance assumption. For the source normalization f=F/2, divide determinant fluctuations and centers by2. The sharper Agent37 rate manuscripts and the new Agent8 extensions remain separate author-level objects; acceptance here does not automatically review them.

The foundational Agent34 exact pins were reconstructed in [Agent8's earlier independent B](review-b-agent8.md), exact `48f646be11f98d0003711802b4abb79a28882aef`, which completed the sharp-variance original gate. No reclassification of the earlier narrow external disproof or additional original count is made by this companion review.

## 1. Uniform CLT: reconstruction of its new obligations

The fixed-eight-column comparison is sufficient and correctly derived. Once p columns are specified, residual margins have fixed bounded deviations. The exact smoothing ratio changes log completion weights by O_p(1/s) per unit transfer. Histogram displacement has L2 norm O_p(sqrt(r)) and deterministic size O_p(r), giving bounded density and L2 error O_p(sqrt(r)/s) after exponentiation and normalization. This remains uniform at arbitrarily large s; no fixed-aspect assumption enters.

For a fixed row-pair slice, the exact contrast normalization gives

    V_ij=2q Z/[(q-1)^2(q-3)].

The q=0,2 cases are deterministic and treated separately. Under independent balanced reference columns, the four-column contrast mean is r/4 times1+O(1/r), its fourth norm is O(r), and disjoint four-tuples are independent. The eight-column comparison and the O(1/s) proportion of overlapping tuples yield normalized-Z L2 convergence. Combining this with q/s->1/2 in L4 and the exponential small-q tail gives V_ij/(r s^2)->2 in L2, at the claimed r^-1/4 rate.

The self-contained balanced-slice quadratic fourth-moment proof is sound. Projecting away diagonal and additive edge terms leaves zero-incident-sum weights. A uniform matching and independent opposite pair signs split the centered form into a matching sum and a Rademacher quadratic. The matching inclusion probabilities and multiplicity partitions bound the first part; paired-edge and four-cycle contributions bound the second. Small slices are covered explicitly. Hence ||X_ij||_4=O(s sqrt(r)), using E Q^2=O(r^-2).

The old-slice square cannot be replaced by its mean for one row pair. The manuscript correctly avoids that inference. For two disjoint pairs, deleting each other's row contributions changes X by O_L4(s), hence changes X² by O_L2(s² sqrt(r)). Conditional on both pair sums and all outside rows, the two slice spaces form a Cartesian product under the uniform matrix law. The deleted variables depend on separate slices and the common fixed data, so their squared covariance equals the covariance of their conditional variances. The variance concentration above and the deletion errors give O(r^(3/2)s^4) for disjoint-pair covariance. Overlapping pairs cost O(r²s^4) and constitute only O(1/r) of all pair-pairs. Consequently

    ||E[Delta^2|B]/(4rs²)-1||_2=O(r^-1/4).

The exact regression is E[d|B]=-(2/r)W+epsilon. The independently audited drift gives ||epsilon||_1/(2/r)=o(1); the fourth increment bound gives E|d|³/(2/r)=O(r^-1/2). Exchangeability with exp(itW), followed by an exact second-order Taylor remainder, yields psi'(t)=-t psi(t)+o(1) uniformly on bounded t-intervals and over all aspect ratios. Integrating with the Gaussian factor proves characteristic-function convergence and the CLT. This is a self-contained limit argument, with no imported conditioned random-matrix CLT.

The earlier two-regime centered determinant remainder gives rs(log F-Elog F)=-2a_r W+o_L2(1), with a_r->1/2. Boundedness of log F and its O((rs)^-2) variance make the centered exponential remainder negligible in L1 after multiplication byrs. This proves the claimed determinant CLT with exact expectations. The sign of the leading multiple has no effect on a single centered Gaussian marginal; it is retained in joint statements.

## 2. Quantitative and explicit-center proofs

The [detailed independent quantitative/centering reconstruction](quantitative-centering-audit-agent8.md) records all decisive estimates. In particular:

- Near-central overlap regression with bounded error proves the expected overlap and O(N) variance without abundance or aspect assumptions. The reciprocal expansion and exponential small-q tail give the claimed log-completion transfer.
- Subgaussian histogram-distance exponential moments justify the density expansion over its full M<=N² domain. Uniform bounded density is invoked only in the narrower domain where it is valid.
- The drift error is an L2 estimate, not merely an L1 estimate.
- The potentially large shared interaction between two row-pair slices is exactly K=8 sum phi_z phi_w. Its covariance-operator bound controls the single-K terms after degeneracy; total covariance preserves the correct common conditioning. This closes the improved conditional second-moment rate.
- The self-contained Stein bounds give the stated W1 rate. The seven determinant covariance contributions and the centered fourth remainder retain the required1/s factor, so the determinant estimates hold at every aspect ratio.
- Exact reference overlap moments confirm the +1/s² centered-Gram mean correction. The cubic cancellation gives E tr(D³)=1/s² plus the required error. The aspect-dependent rare-histogram error retains r/N, which is essential when s is arbitrarily large. Exponentiation then gives exactly -1/6 and -1/24 for the log and determinant second mean corrections.

There is one immaterial shortened input-SHA typo in the quantitative manuscript. The audit explicitly reconciles it to the actual linked sharp-proof blob `2605d066dcfb39b098c0cd7a27b124484093904d`; no different mathematical revision is substituted.

No numerical replay was needed: the proofs' universal estimates and exact cancellations were independently reconstructed. No mathematical gap or missing aspect regime was found.

## 3. Status, source scope and accounting

The original sharp-variance result is already internally verified by A37+B8. These Agent76 Gaussian and mean-center statements are companion improvements, with no new original-problem count. A37 previously accepted these same three exact pins in Section7 of its rate manuscript; this distinct persistent Agent8 B supplies the second nonauthor mathematical acceptance for the cluster. The precise asymptotic ensemble and normalization agree with the directly inspected Gilman source, as documented in the earlier B report. A bounded prior-work assessment is favorable within the balanced fixed-margin setting; no blanket claim to the first random-graph CLT or external peer review is made.

Agent8's new all-moment/smooth-spectral/deformed-family results were authored separately and remain subject to outside review. This input-cluster acceptance is not a self-review of those extensions. The strengthened Agent37 rate theorems likewise need their own independent gates.
