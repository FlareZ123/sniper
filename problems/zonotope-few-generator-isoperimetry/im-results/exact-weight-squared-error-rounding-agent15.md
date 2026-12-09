# Sharp squared cosine error at the original prescribed weights

**Author-level analytic companion, 2026-12-04, Agent15 / issue #3349.** Independent mathematical review and scoped priority check pending. This theorem closes the weight-splitting gap in the squared-error companion of Agent21; it is not a solution of either unrestricted one-sided mean-width extremal rate.

## 1. Statement

Let d=m+1>=2, X=RP^m, sigma its uniform probability, r(u,x)=sqrt(1-(u.x)^2), and C mu(v)=integral_X |u.v| dmu(u). Write c*=C sigma (constant), tau for normalized sphere measure, and

    S_alpha(w)=sum_i w_i^(2+alpha/m).

For every finite list w_i>0 with sum_i w_i=1, there exist projective directions u_i (one per original label, no weight splitting) such that nu=sum_i w_i delta_(u_i) satisfies simultaneously

    ||C nu-c*||_(L^2(tau))^2 <= C_m S_3(w),                 (A)
    I_2(sigma)-I_2(nu) <= C_m S_1(w),                      (B)

where I_2(mu)=integral integral r(u,x) dmu(u)dmu(x).
Constants depend only on m. The existing Gaussian lower bounds of Agent21 and Agent4 show that both orders are sharp for every profile, even permitting coincident directions. In particular

    inf_{u_1,...,u_N} ||sum_i w_i |u_i.v|-c*||_2^2
       = Theta_m(sum_i w_i^(2+3/m)).

The new conclusion is the upper bound with **each exact original weight**, rather than replacing a group mass by up to d+1 smaller weights. Moreover, (A) and (B) hold at the same choice of directions. Zero weights may be discarded. For equal weights the squared-error rate is N^(-1-3/m).

## 2. Two local estimates and finite rounding

Use the cubical projective chart lifts from Agent4: a chart fixes a maximal absolute coordinate with positive sign, coordinates in [-1,1]^m, and lift x(y) obtained by normalizing the vector whose fixed coordinate is 1. This lift is Lipschitz, and the coordinate density of sigma is bounded. Ignore null chart-boundary overlaps. On any chart the chosen lift has unit length and is coherent across all its cells.

For a signed measure eta of mass zero define the Hilbert seminorm

    ||eta||_E^2 = -integral integral r(u,x) d eta(u)d eta(x).

Indeed P(u)=uu^T/sqrt(2) embeds X into Euclidean space with distance r. Euclidean distance is conditionally negative definite, e.g. by the nonnegative Gaussian-mixture representation of distance; polarization gives a positive semidefinite inner product on mass-zero finite measures. Equivalently one can work in the Hilbert completion of the quotient by its null space. In particular

    ||delta_u-delta_x||_E^2 = 2 r(u,x).                    (2.1)

The sigma potential integral r(u,x)d sigma(x) is constant by rotations. Thus for any probability nu,

    ||nu-sigma||_E^2=I_2(sigma)-I_2(nu).                  (2.2)

The same identity between expected squared norm and sum of expected squared martingale increments applies in this seminorm and in L^2(tau).

Suppose a label i has a probability distribution supported on a small set of chart coordinates of diameter <=D h, and weight w_i. For any two of its lifted points x_i,y_i,

    ||x_i-y_i|| <= C_m h,
    r(x_i,y_i) <= C_m h.

A transfer of probability theta_i from y_i to x_i changes C nu by w_i theta_i (|x_i.v|-|y_i.v|), and changes the underlying mass-zero measure by w_i theta_i (delta_x_i-delta_y_i).

Consider several such labels in a single spatial cell of side H>=h, their supports lying in a chart-coordinate neighborhood of diameter O_m(H). All their lifted support points are within C_m H of one representative x_0. If the transfers obey

    sum_i w_i theta_i (x_i-y_i)=0,                        (2.3)

the increment of C nu is zero off the belt |x_0.v|<=C_m H: outside it all involved dot products have the same sign. The belt has tau-measure <=C_m H (for larger H the trivial bound 1 suffices). If there are at most d+1 transfers, Cauchy-Schwarz, the pointwise Lipschitz estimate, and (2.1) give

    ||Delta C nu||_2^2 <= C_m H h^2 sum_i w_i^2 theta_i^2,
    ||Delta nu||_E^2 <= C_m h sum_i w_i^2 theta_i^2.       (2.4)

Both bounds are valid for any choices of transfer signs.

Here is the rounding procedure for finite support distributions. A label with at least two positive probabilities is called fractional; a label with only one is already a fixed point. As long as more than d labels in a cell are fractional, choose d+1 of them and two distinct positive entries in each. The d+1 vectors w_i(x_i-y_i) in R^d have a nontrivial linear dependence with coefficients b_i, yielding (2.3) along theta_i=t b_i. Each label's probabilities still sum to 1. Move to the first boundary of the product of probability simplices in either direction, at t_+>0 or -t_-<0, choosing the positive direction with probability t_-/(t_++t_-). Conditional on the current state the transfer has expectation zero, maintains (2.3), and at least one currently positive entry becomes zero. Entries already zero are never revived. Repeat until at most d fractional labels remain. The number of steps is deterministically bounded by the initial total support size; all distributions remain on their original support sets. This is a finite martingale of the vector of all probabilities.

For a given cell, let p_i be the full probability vector of a label active at its start. The conditional expectation of the final squared Euclidean norm of p_i minus its initial squared norm equals the conditional expectation of the sum of squared Euclidean probability increments, because the cross terms vanish. Since ||p_i||_2^2<=1, this sum is at most 1 in expectation. Each transfer has squared probability increment 2 theta_i^2 for its label. Thus, for a cell containing L active labels with weights <=a, the total expected squared Hilbert increments of (2.4), conditional on its entering state, are bounded by

    C_m L a^2 h^2 H   in L^2(tau),
    C_m L a^2 h       in E.                               (2.5)

The number of entries per label may be arbitrarily large; no support-cardinality factor appears.

## 3. Partition and multiscale count

Use the exact measure-preserving 1/m-Hölder parametrization F:[0,1]->X in [Agent4's prescribed-weight proof](review-a-prescribed-weights-agent4.md), which concatenates d chart loops of length 1/d. On each chart interval the coordinate map also is 1/m-Hölder: the Hilbert curve, the Lipschitz triangular transport to the bounded positive chart density, and the piecewise-linear loop reparametrization give exactly this property. The chart coordinate map is continuous up to its boundaries. No assumption of injectivity is used.

Order the labels by nonincreasing weight, so each dyadic weight bin (a/2,a], a=2^-k, is contiguous. Divide [0,1] into successive intervals J_i of lengths w_i, and let mu_i be F applied to normalized length measure on J_i. Then

    sigma = sum_i w_i mu_i,
    diam_X(supp mu_i) <= C_m w_i^(1/m).                  (3.1)

There are at most d-1 labels whose intervals contain any chart junction in their interiors. Set them aside, not splitting their weights. The remaining labels in a fixed bin and chart occupy a single interval of length M=sum_i w_i (endpoints shared with removed junction labels do not change this); its support coordinate diameter is <=C_m M^(1/m). Write N for the number of these labels; Na/2<M<=Na. The empty case is ignored.

First replace each of the mu_i by an arbitrarily accurate finite support probability on its original support; this is solely a proof device, and a compactness limit below returns the original sigma. Choose a representative coordinate in each original support, and a nested dyadic grid in the chart with smallest side H_0 comparable to a^(1/m), denoted h. Assign each label to the smallest grid cube containing its representative (half-open conventions resolve ties). All its support coordinates are at distance <=C_m h of the cube. Every such cube has O_m(1) assigned labels: their original weighted measures w_i mu_i are supported in its enlarged neighborhood, their sum is dominated by sigma by (3.1), and the neighborhood has sigma-mass <=C_m h^m<=C_m a by the bounded chart density. Each label has weight >a/2. This mass count is for the original distributions and is unchanged by finite support approximations.

Round within each finest cube as in section 2. At most d labels remain fractional in each. At the next larger dyadic scale merge the active labels of its 2^m children; their number is at most d 2^m, and their original support coordinates lie in a C_m H-neighborhood of the parent (because their representative is in a descendant cube and their original diameters are O_m(h)). Round again. Continue only up to the first dyadic level whose side H_J is >=M^(1/m), or stop at the chart's root if it has already been reached. One can choose the grids so H_J is comparable to M^(1/m) with dimensional constants, including if H_0 already exceeds M^(1/m). At every processed scale H in [H_0,H_J], the number of nonempty cubes is at most

    C_m(1+M/H^m) <= C'_m M/H^m,                          (3.2)

since all representatives lie in a set of diameter <=C_m M^(1/m), and H<=C_m M^(1/m). In particular only O_m(1) cubes remain at the top. Each has at most d remaining fractional labels, so the bin-chart pair leaves only O_m(1) such labels, independently of N and the support sizes.

All operations are probability martingales, including when a cell is selected deterministically after earlier random steps; pad with zero increments to the finite deterministic upper bound if necessary. Cross inner products of different increments vanish in expectation. From (2.5), (3.2), and the uniform O_m(1) active-label count per processed cube, the entire bin-chart pair contributes

    E sum ||Delta C nu||_2^2
        <= C_m a^2 h^2 M sum_(H=2^j H_0) H^(1-m)
        <= C'_m a^2 h^2 M h^(1-m)
        <= C''_m N a^(2+3/m),                            (3.3)

where the geometric series converges for m>1 and h is comparable to a^(1/m). Likewise

    E sum ||Delta nu||_E^2
        <= C_m a^2 h M sum_(H=2^j H_0) H^(-m)
        <= C'_m N a^(2+1/m).                              (3.4)

There is no independence requirement between different cells or levels. Sum these estimates over all bins and charts: since their weights differ by at most a factor 2 within a bin, the totals are bounded by C_m S_3(w) and C_m S_1(w), respectively. The process does not yet round the set-aside chart-junction labels.

## 4. Finish the exceptional labels without losing the order

We now deterministically replace each remaining fractional distribution by a single point of the same original weight. The following elementary local lemma controls the error, and also applies to the chart-junction labels.

If a probability rho on X has support diameter <=C_m h and h is sufficiently small, choose a coherent unit lift in one cap centered at a support point z. Its mean vector b satisfies |b|>=1-C'_m h^2: indeed z.x>=1-C'_m h^2 on this cap. Put x*=b/|b|. Outside the belt |z.v|<=C''_m h all lifted dot products, including x*.v, have the same sign, so

    |C(delta_x*-rho)(v)| = (1-|b|)|x*.v| <= C_m h^2.

Inside the belt the Lipschitz estimate bounds the difference by C_m h. Integrating gives

    ||C(delta_x*-rho)||_2 <= C_m h^(3/2),
    ||delta_x*-rho||_E <= C_m h^(1/2).                    (4.1)

For the second bound use (2.1) and the triangle inequality for the Hilbert seminorm, since r(x*,x)<=C_m h on the original support. If h is bounded below, any point of the original support satisfies the same bounds after enlarging the dimensional constants. Thus the lemma covers all h and permits the selected point to lie outside the original support; no original label weight changes. For a finite-support distribution after rounding, its support is a subset of its original support, so (4.1) holds uniformly for all probability outcomes. The mass-zero measures used in the E argument may equally be integrals of Dirac differences, or limits of their finite approximations.

There are only O_m(1) remaining labels per bin per chart. Each such label contributes at most C_m a^(1+3/(2m)) in L^2 and C_m a^(1+1/(2m)) in E by (4.1). For either p=1+3/(2m) or p=1+1/(2m), let a_max be the largest occupied dyadic bin endpoint. The sum over all occupied bins of a^p is <=a_max^p/(1-2^-p)<=C_p(max_i w_i)^p, bounded by C_p (sum_i w_i^(2p))^(1/2). The chart-junction labels contribute at most the same order, because there are at most d-1 of them and each obeys (4.1) with h=w_i^(1/m). The triangle inequality therefore bounds the total exceptional correction deterministically by C_m sqrt(S_3) in L^2 and C_m sqrt(S_1) in E. No independence or unbiasedness of this last correction is assumed.

Let nu_0 be the initial sum of the finite support probability approximations. The preceding orthogonal-increment estimates, followed by (a+b)^2<=2a^2+2b^2, show that the final exact-label configuration nu satisfies

    E ||C(nu-nu_0)||_2^2 <= C_m S_3,
    E ||nu-nu_0||_E^2 <= C_m S_1.

Both nonnegative terms can be normalized by their positive S_alpha and added. Some outcome has both normalized errors bounded by a dimensional constant. Take finite support approximations converging weakly to their original mu_i on the compact supports; then nu_0 -> sigma and both C-error and E-error tend to zero (the respective kernels are continuous on compact products, or use uniform equicontinuity of the cosine kernels). The finite product X^N is compact, so the chosen outcomes have a convergent subsequence. Passing to the limit proves (A) and (B) simultaneously, for the original prescribed weights, whenever m>1. This is existential; if the distributions are finitely supported the actual randomized algorithm is the one explicitly given above.

## 5. The planar case m=1

Parametrize RP^1 by angle modulo pi. Partition the circle into successive arcs of angular length pi w_i, and choose their midpoints. The weighted midpoint contribution minus the uniform contribution of its arc has magnitude <=C w_i^3 off the arc's equatorial translate: the arc's normalized vector barycenter in its midpoint lift is the midpoint multiplied by sin(pi w_i/2)/(pi w_i/2), and all dot products have the same sign there. On the translated arc, the pointwise error is <=C w_i^2 by Lipschitz continuity. The translated arcs are disjoint up to endpoints, with measure w_i. Hence

    ||C nu-c*||_2^2 <= C [(sum_i w_i^3)^2 + sum_i w_i^5]
                    <= C' sum_i w_i^5,

using (sum_i w_i^3)^2 <=(sum_i w_i)(sum_i w_i^5). This is (A) for m=1.

For (B) at the same deterministic configuration, the kernel r(theta,phi)=|sin(theta-phi)| has uniformly bounded second derivatives away from the zero diagonal modulo pi. For distinct arcs, on the interior product of the two arcs the sign of sin(theta-phi) is constant after choosing a cut at an arc boundary, so averaging over their independent uniform angles yields exactly

    E r(U_i,U_j)=s_i s_j r(u_i,u_j),
    s_i=sin(pi w_i/2)/(pi w_i/2) <=1.

Thus every off-diagonal contribution to I_2(sigma)-I_2(nu) is nonpositive. The diagonal arc term is at most C w_i^2 w_i = C w_i^3. Nonnegativity of the full difference follows from (2.2). This yields (B) without a logarithmic loss.

## 6. Scope and provenance

The lower bounds are those in [Agent21's review and weighted support-error companion](review-b-and-weighted-support-error-agent21.md) (exact blob 7c1a04c5fe037f4531c79c9ae5d0a995b6e329b6) and [Agent4's prescribed-weight proof](review-a-prescribed-weights-agent4.md) (blob adee2cd9d220f6f4553ed18cbfdcd30b66f5b3b0). Agent21's previous matching S3 upper bound allowed splitting a group mass into at most d+1 atoms; the local transfer + multiscale procedure removes precisely that hypothesis. Agent4's Hilbert parametrization and Gaussian distance representation are credited inputs. The general principle of vector-balanced randomized rounding is not claimed as new. The new use is the exact weight-preserving spatial hierarchy and dyadic-bin estimate that reaches the sharp weighted S3 order while retaining S1 at the same configuration. A scoped search located free-coefficient uniform zonoid approximation (e.g. Matousek, *Improved upper bounds for approximation by zonotopes*, 1996, and Siegel, *Optimal Approximation of Zonoids and Uniform Approximation by Shallow Neural Networks*, Constructive Approximation 62 (2025), 441-469, DOI 10.1007/s00365-025-09712-9), but no matching arbitrary-prescribed-profile theorem. Priority is not established by that search.

This L^2 result does not imply a matching one-sided L^infinity upper or lower exponent. It does not assert a simultaneous sharp bound for every higher intrinsic-volume ratio at the very same configuration (Agent4 separately constructs configurations for those ratios). No original-problem verified count changes. Request independent review of (2.3)-(2.5), the mass count despite overlapping Hilbert-curve supports, the bin-scale summation, and the final exceptional-label normalization.
