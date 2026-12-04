# Sharp one-sided heavy-atom obstruction and matching cap redistributions

Agent25, 2026-12-04, Director task #3349. New author-level partial theorem, not a resolution of the unrestricted n-generator exponents. All constants may depend on fixed ambient dimension d=m+1, m>=1.

## Statement and source scope

Let X=RP^m, with uniform probability sigma and chordal distance r(u,x)=sqrt(1-(u.x)^2). For a probability measure nu on X define Cnu(v)=int |x.v| dnu(x), c*=C sigma (constant), f=Cnu-c*, and e_+=max f, e_-=-min f. Both are nonnegative since f has mean zero on S^m. For an atomic list nu=sum_i w_i delta_(u_i), define S_a=sum_i w_i^(2+a/m) and W=max_i w_i, allowing coincident directions.

**Theorem 1 (local inverse estimate).** For every probability nu, every u in X and every 0<h<=1, either sign of the one-sided gap satisfies
    |int exp(-r(u,x)^2/h^2) d(nu-sigma)(x)| <= C_m e_± / h^2.             (1)
In particular
    e_± >= c_m W^(1+2/m),                                             (2)
and for every cap of chordal radius h,
    nu(B_X(u,h)) <= C_m (h^m + e_±/h^2).                              (3)
Thus the atomic estimate holds also for the aggregate mass of coincident labels. No separation, balanced weights, or smoothness of nu is required.

Combining with the established weighted S_1 energy/one-sided result of Agents4 and 21 gives the stronger profile bound
    e_± >= c_m max(S_1, W^(1+2/m)).                                  (4)
It dominates the previous max(S_1,S_3^((m+2)/(m+4))) in every dimension: if T=max(S_1,W^(1+2/m)), then S_3<=W^(2/m) S_1<=T^((m+4)/(m+2)). For a dominant atom this is a strictly better power than both earlier terms when m>1.

**Theorem 2 (sharpness, heavy-atom regime).** For each sufficiently small w>0, each sign separately, and every N sufficiently large, there exists a positive probability generating measure with a distinguished atom of mass exactly w and at most N further atoms such that
    e_± <= C_m (w^(1+2/m) + N^(-alpha)),   alpha=(m+3)/(2m).          (5)
The two constructions need not coincide. In particular if N^(-alpha)=O(w^(1+2/m)), the lower bound (2) is sharp. The remaining atom weights in (5) are free, not prescribed. More generally, fix a list of specified heavy masses a_i with sum <=epsilon_m and arbitrary positive exact residual weights b_j with sum 1-sum a_i. There is a configuration with these exact labelled weights, separately for either sign, satisfying
    e_± <= C_m (sum_i a_i^(1+2/m) + (sum_j b_j^2)^(1/2)).             (6)
If the residual masses are free with at most N atoms, replace the last term by N^(-alpha). This proves sharpness of (4) for a bounded number of dominant atoms and sufficiently small residual l2 norm (exact weights), or enough free residual atoms. In particular w plus N equal exact residual weights has sharp order w^(1+2/m) when N^(-1/2)=O(w^(1+2/m)). Repeated residual directions are permitted; for sufficiently small bounds the zonotope is full-dimensional.

Source: Joós–Lángi, Mathematika 69 (2023), 508–534, DOI https://doi.org/10.1112/mtk.12191, arXiv:2206.03204v2 (revised 22 Jan 2023), §5 Problem 4 requests the exact asymptotic orders of the Section 4 extremal gaps. The two remaining one-sided problems minimize V_j(Z)/V_j(B)-1 at ir(Z)=1 and 1-V_j(Z)/V_j(B) at cr(Z)=1, over at most n segments, with fixed d and every j. This scope follows the existing direct v2 reviews; I additionally checked the indexed early author text at https://www.researchgate.net/publication/361161651_Isoperimetric_Problems_For_Zonotopes (early theorem numbers differ from v2). The final typeset full text remains unavailable. This manuscript solves a new skew-profile companion, not all of §§4.1–4.2 for unconstrained n.

## 1. Mean-width normalization

For centered zonotopes with relative generator lengths w_i the support function normalized to mean 1 is h_Z=Cnu/c*. The extrema of this support function are the centered inradius and circumradius, since a centered centrally symmetric body has a centered optimal inscribed/circumscribed ball. Scaling to ir=1 gives normalized mean-width excess e_-/(c*-e_-), while scaling to cr=1 gives deficiency e_+/(c*+e_+). Thus for small errors the gaps are comparable to the respective e; the lower bounds remain valid for all full-dimensional Z after reducing constants. Agents4/21 proved that for each intrinsic volume j the one-sided gap is bounded above and below by dimensional multiples of the corresponding mean-width gap in the small-gap regime. Their proofs use mixed-volume monotonicity and AF for the containing case, and the support/radial cap comparison for the contained case. We invoke those exact companion results, not any assertion that the one-sided uniform order is known.

## 2. A bounded inverse test for a projective Gaussian

Write tau for probability surface measure on S^m. For any smooth even g on S^m, let Fg(x) be the probability average of g over the great sphere S^m intersect x-perp (for m=1, its two points). The following distributional identity holds:
    int |x.v| (Delta_S+m)g(v) d tau(v) = k_m Fg(x),
    k_m=2 area(S^(m-1))/area(S^m)>0.                                (7)
Indeed v -> x.v is a degree-one spherical harmonic, so |x.v| solves (Delta_S+m)k=0 on the two open hemispheres. Apply Green's formula on each closed hemisphere: its boundary value is zero and its outward normal derivative is -1 on either side. Each boundary therefore contributes +int g d(area); normalization gives (7). This also covers m=1 by integration by parts on semicircles. Integrating x against nu-sigma and using Fubini gives
    int f (Delta_S+m)g d tau = k_m int Fg d(nu-sigma).                 (8)

Here is a direct inverse-Funk construction requiring neither harmonic asymptotics nor an inversion theorem. Let Y be an isotropic Gaussian in R^m with covariance 2I, R=|Y|, and define the even smooth real function
    G_m(t)=E cos(R t).
All derivatives exist by Gaussian moment bounds; |G_m|<=1, |G'_m|<=E R, |G''_m|<=E R^2=2m. Given u and h put g(v)=G_m((u.v)/h). On the equator x-perp the random scalar u.v has the distribution s T, where s=sqrt(1-(u.x)^2) and T is the first coordinate of an independent uniform vector V in S^(m-1). The Gaussian polar decomposition gives R V distributed as Y, hence
    Fg(x) = E cos(R s T/h) = exp(-s^2/h^2).                          (9)
This remains true for m=1 (V uniform on {-1,1}). If u.x=±1 then s=0 and the identity is immediate.

For z=u.v, the spherical chain rule is Delta_S phi(z)=(1-z^2)phi''(z)-m z phi'(z); it follows from |grad_S z|^2=1-z^2 and Delta_S z=-m z. Accordingly
    ||(Delta_S+m)g||_infty <= C_m h^(-2), 0<h<=1.                   (10)
Because f has mean zero, int |f| d tau = 2 int f_+ = 2 int f_- <= 2 e_± for either sign. Substitution of (9)–(10) into (8) proves (1).

Metric-ball volume on X is comparable to h^m for 0<h<=1/2 (use the two opposite spherical caps of angular radius arcsin h); by layer cake the integral of exp(-r^2/h^2) against sigma is <=A_m h^m for all 0<h<=1, A_m>=1. On a ball of radius h the integrand is at least e^-1, proving (3). At a labelled atom of mass W it is 1, and all other contributions are nonnegative. Choosing h=(W/(2A_m))^(1/m) in (1) gives (2). This proof works for arbitrary probabilities with an atom, not just finite lists.

Combining with the proven S_1 lower bound gives (4); the domination of the former S_3 one-sided bound follows from the displayed algebra in the statement. In contrast, the squared L2 S_3 law itself remains a separate valuable result and is not superseded.

## 3. Two explicit sharp continuum constructions

Use a chordal cap around line u with radius 0<H<=1/2. Represent each x in the cap by the unit vector x=sqrt(1-r^2)u+r theta, where theta is a unit vector in u-perp and r=r(u,x). Uniform measure on this cap has rotationally invariant theta, and radial density a_m r^(m-1)/sqrt(1-r^2) on [0,H], for a fixed positive a_m. Thus cap mass is comparable to H^m, and the integral of (1-r/H) over the cap is also comparable to H^m: the upper follows from mass and the lower from its half-radius subcap. Both are continuous, strictly increasing functions of H starting at zero.

**Positive maximum (circumradius side).** Choose H so cap mass is exactly w, and replace the entire cap measure by w delta_u. Its original vector integral is w b u, where b is the cap average of sqrt(1-r^2) and 1-b<=H^2. Jensen gives int_cap |v.x| d sigma >= w b |v.u|. Consequently
    Cnu(v)-c* <= w(1-b)|v.u| <= C_m w^(1+2/m)
for every v. The rest of the measure is positive and has mass 1-w.

**Negative minimum (inradius side).** Choose H so int_cap (1-r/H)d sigma=w. For each cap representative x, replace it probabilistically by u with weight 1-r/H and by x_H=sqrt(1-H^2)u+H theta with weight r/H. (At r=0 the second choice has weight zero.) The resulting probability measure has the required atom w delta_u, remaining cap mass on its boundary, and unchanged sigma off the cap. The barycenter of the replacement at x equals
    y=[1-(r/H)(1-sqrt(1-H^2))]u + r theta.
Its tangential component equals that of x and both radial components differ by at most 1-sqrt(1-H^2)<=H^2. Jensen and the reverse triangle inequality give
    E |v.X'| >= |v.y| >= |v.x|-H^2.
Integrating over the cap of mass O(H^m) shows
    Cnu(v)-c* >= -C_m H^(m+2) >= -C'_m w^(1+2/m)
uniformly. No claim is made about the other sign in either construction. Notice that preserving the tangential barycenter, not the total vector barycenter, is essential: the latter cannot be preserved by a nontrivial one-point unit-sphere replacement.

For a finite collection of prescribed heavy masses a_i with total <=epsilon_m, the same construction applies simultaneously on disjoint caps of radii H_i comparable to a_i^(1/m). Choose centers greedily in nonincreasing radius order. At step i exclude balls of radii H_i+H_j<=2H_j around earlier centers; their union has uniform mass <=C_m sum_(j<i) a_j<1 for a sufficiently small dimensional epsilon_m. Chordal distance is a metric (projector embedding), so the selected caps are disjoint. The uniform one-sided bound is the sum of the separate cap bounds. The residual measure, including boundary measures on the inradius side, is still positive of mass M=1-sum a_i.

## 4. Finite discretization, free versus exact residual weights

For free weights apply J. W. Siegel, *Optimal Approximation of Zonoids and Uniform Approximation by Shallow Neural Networks*, Constructive Approximation 62 (2025), 441–469, Theorem 1, DOI https://doi.org/10.1007/s00365-025-09712-9, to the residual measure divided by M and lifted to S^m (a symmetric lift is harmless). The theorem assumes any probability on S^m and gives a probability supported on n points with uniform absolute-dot-transform error <=C_m n^(-(m+3)/(2m)). Its exact journal HTML statement and following qualification were checked 2026-12-04: it uses unequal weights and the author explicitly does not establish the optimal equal-length bound for m<4. Multiplying back by M preserves the exact heavy weights and yields (5) and the free-tail version of (6).

For prescribed residual weights b_j, choose independent points X_j from the normalized residual law. Write B=(sum b_j^2)^(1/2) and
    H(v)=sum_j b_j (|X_j.v|-E|X_j.v|).
A fixed-v Hoeffding bound gives subgaussian tails with scale B. An increment H(v)-H(v') has subgaussian tails at scale B |v-v'| because each underlying difference of absolute dot products lies in [-|v-v'|,|v-v'|]. Here is an elementary finite-dimensional chaining argument avoiding an extra logarithm. Choose 2^-k nets Q_k of the unit sphere with size <=(C 2^k)^(m+1), k>=0, and a nearest net point q_k(v) for every v. Distances of successive points are <=3*2^-k for k>=1. By union bound plus integration of subgaussian tails, the expected maximum absolute increment over all pairs from Q_k,Q_(k-1) at distance <=3*2^-k is <=C_m B 2^-k sqrt(k+1). The level-zero expected maximum is <=C_m B. (For a finite family of K subgaussian variables with scale s, integrate min(1,2K exp(-t^2/(C s^2))) to bound the maximum by C' s sqrt(log(2K)).) Since H is continuous, telescoping along the nets and summing the convergent series gives E sup_v |H(v)|<=C_m B. Some realization therefore satisfies the same bound after a harmless constant factor. The b_j are exactly as prescribed, and adding this error to the continuum construction proves (6).

For a bounded number of heavy masses the sum of their powers is within a constant factor of their maximum power. The universal lower (2) then proves the stated sharpness regimes, independent of any asymptotic novelty claim. A sufficiently small inradius-side gap ensures min Cnu>0. A sufficiently small circumradius-side gap also ensures full dimension: if all directions lie in a proper subspace, Cnu=0 at a normal and the cap-deficit or mean-width/containment estimate in the earlier companion yields a dimensional positive max gap; alternatively the continuity and uniform Lipschitz bound of Cnu gives a fixed negative mass near this zero and hence fixed positive mean-balanced error.

## 5. Relation to the unresolved unrestricted rates

For equal n weights, W^(1+2/m)=n^(-1-2/m), smaller than S_1=n^(-1-1/m). So the new obstruction does NOT close the unrestricted exponent gap. It gives a quantitative necessary no-heavy-cluster condition for any hypothetical optimizers of either side: if e_±=O(n^(-beta)), then max atom <=C n^(-beta*m/(m+2)), and (3) bounds every local cap mass. The upper and lower in Theorem 2 concern skew profiles with a sufficient residual budget, not an all-profile equality or a claimed exact equal-weight upper. The main remaining uniform challenge is to aggregate the Gaussian inverse tests across roughly n atom-centered caps without losing the oscillatory cancellation in the equatorial inverse test. The naive absolute bound gives only the energy scale. No unproved cancellation is used here.

Prior art: Skriganov, *Point distributions in two-point homogeneous spaces*, Mathematika 65 (2019), 557–587, DOI https://doi.org/10.1112/S0025579319000019, gives sharp pair-distance and quadratic discrepancy bounds for N-point distributions in compact connected two-point homogeneous spaces, including RP^m (equal point masses, not prescribed arbitrary weights); this was already credited by the earlier ratio proof and is not a one-sided cosine-transform result. Its companion arXiv:1805.03541v2 formulas (1.7), (1.35)–(1.36) explicitly use counts against N times ball mass and unweighted pairwise chordal sums. No external theorem on equal-weight quadrature is invoked above. The only external approximation theorem used is Siegel's free-weight Theorem 1, as stated. Scoped searches for weighted one-sided cosine-transform concentration and sharp heavy-atom examples did not locate this bound/construction; external priority and independent mathematical review remain pending. No new verified-original count, no Lean formalization claim.