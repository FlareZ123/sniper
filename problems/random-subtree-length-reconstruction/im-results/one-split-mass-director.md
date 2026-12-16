# One-split-mass anchor paths: complete reconstruction without radial separation

Director, 2026-12-03. Analytic sufficient criterion extending the [split-mass](path-split-mass-director.md) and [reflection/autocorrelation](attachment-reflection-director.md) theorems. Independent review and external priority pending; no verified-original increment.

## 1. Statement

Use the equal-pendant marked-core setting of [Agent25's path-profile inversion](core-path-profile-agent25.md). Suppose the full law isolates a path H=u--v between the only two vertices with positive multiplicity m, and yields its length d>0, path mark mass M, rooted polynomial F_H and endpoint sum S=F_u+F_v. For example, the weighted-row isolation condition in the reflection theorem suffices for arbitrary M>=2m.

Factor F_H into (1+z)^M times the normalized planted factors, as in [Agent25's rooted Eisenstein theorem](rooted-pd-eisenstein-agent25.md). Each off-path branch, including its entrance edge, is thus known as a marked metric tree. Regard each of the M-2m internal path marks as a weight-one item with factor 1+z; each off-path branch is an item with factor its planted polynomial, weight its z-degree. There are N=n-2m remaining marks in total. Each item occupies some attachment site on H, possibly coincident with other items or an endpoint.

Subtract all known pendant and off-path edge contributions from the observable expectation smaller-side split spectrum, obtaining the path spectrum L_a. Assume that **at most one distinct a>m has L_a>0**. Then the entire reduced weighted tree is uniquely determined by the complete law among arbitrary reduced positive-real-weight competitors. No conditions on radial profiles, branch masses, repeated factors, or number of branches are required. Internal path marks are allowed.

In particular this covers every balanced two-site attachment, all two-site attachments with unequal masses (even if a competing three-site allocation could have the same split spectrum), and every three-site attachment with equal outer masses, including unequal middle gaps and asymmetric exterior gaps.

## 2. Observable anchor-free range polynomial

Write E=(1+z)^m, R=F_H/E^2. The normalized endpoint sum is

    H0=S/E-2-2 exp(td) R(E-1).

All polynomials here have finite z-degree, coefficients finite exponential sums in t or their formal quotients. The total (unrooted) subset-hull polynomial

    T=sum_(I subset all marks) z^|I| exp(t length(hull(I)))

is observable from the unconditional core-hull marginals (empty and singleton hulls have length zero). Partition the subsets by whether they contain at least one mark at either anchor. The contribution with exactly one anchor present is (E-1)[S/E-2 exp(td)R(E-1)]; that with both present is (E-1)^2 exp(td)R. Thus the anchor-free polynomial is

    T0=T-(E-1)S/E+(E-1)^2 exp(td)R.

For each planted branch i with polynomial G_i rooted at its attachment, its intrinsic unrooted hull polynomial T_i is known by its recovered metric. Put

    Z=T0-sum_i (T_i-G_i).

The correction changes precisely the subsets contained in one planted branch to their attachment-rooted lengths (constant terms cancel); subsets spanning two distinct items already contain the attachment(s). Thus for site products A_1,...,A_r at increasing coordinates s_1,...,s_r, with R=prod_j A_j,

    Z=1+sum_j(A_j-1)
        +sum_(i<j) exp(t(s_j-s_i))(A_i-1)(A_j-1) prod_(i<k<j) A_k.

For any selected nonempty set of items, the leftmost and rightmost occupied sites determine its path contribution; unselected exterior sites contribute 1. Similarly the endpoint sum is

    H0=sum_j [exp(t s_j)(A_j-1) prod_(i<j) A_i
        +exp(t(d-s_j))(A_j-1) prod_(i>j) A_i].

Both identities are valid when a site includes marks on the path or attaches at an endpoint. Every A_j(0,t)=1, and its t=0 specialization is (1+z)^(site mass). Its highest z-coefficient is exp(t times the total length of its rooted planted branches).

## 3. Observable exterior gaps and at most three sites

If N=0, no further work. Otherwise let ell=s_1, rho=d-s_r, g=s_r-s_1, and u0=exp(t ell), v0=exp(t rho), h=exp(t g). Each positive gap between sites has smaller-side split size m+min(prefix mass,N-prefix mass)>m, while both exterior gaps have size m. Hence g=sum_(a>m) L_a, including g=0. The coefficient of z^N in H0 is exactly

    (u0+v0) h [z^N]R,

since only the furthest selected site reaches total degree N in either rooted direction. This recovers u0+v0, and u0 v0=exp(t(d-g)) is already known. The unordered exterior gaps follow (e.g. first and second derivatives); fix an orientation arbitrarily, allowed by reflection of H.

If g=0, there is exactly one occupied site. All factors at that site and the unordered exterior gaps determine the metric. Otherwise write k=a-m for the single nontrivial observed smaller-side mass, 1<=k<=N/2. Strictly increasing cumulative masses show that every internal cut has prefix mass either k or N-k, with at most one cut of each kind. There are exactly two or three occupied sites. In the three-site case k<N/2 and the outer masses are k,k, middle mass b=N-2k>0. These statements hold for every equal-law competitor.

## 4. Separate the two-site and three-site cases

Since h-1 is nonzero, define observable polynomials over R((t)):

    W=(h R+h-1-Z)/(h-1),
    V=((u0+v0)(h R-1)-H0)/(h-1).

For two sites with products A,C, direct substitution gives

    W=A+C,  V=u0 A+v0 C,  AC=R.                 (1)

For three sites with products A,B,C and positive gaps g1,g2 summing to g, set h_i=exp(t g_i), d_i=h_i-1, D=h-1 and

    kappa=d1 d2/D,
    U(B)=(d1+h1 d2 B)/D,  J(B)=(d2+h2 d1 B)/D.

Expansion of the range and rooted sums gives

    V=u0 A U(B)+v0 C J(B),
    W=A U(B)+C J(B)+kappa(1-B).                 (2)

If u0=v0, (1) gives W=V/u0, whereas (2) differs by the nonzero kappa(1-B). This distinguishes the site counts exactly.

If u0!=v0, define

    X=(V-v0 W)/(u0-v0),  Y=(u0 W-V)/(u0-v0).

In the two-site case X=A,Y=C, so XY=R. In the three-site case write lambda=v0 kappa/(u0-v0), mu=u0 kappa/(u0-v0); then

    X=A U(B)+lambda(B-1), Y=C J(B)-mu(B-1).    (3)

Each of X,Y has z-degree k+b: the leading term in the first product in (3) is nonzero, and the correction has degree b<k+b. Therefore deg_z XY=2(k+b)>N, excluding (1). This proves observable site-count recognition, even when both cases have the same split spectrum.

## 5. Recover every site product

**Two sites.** If the exterior gaps differ, solve (1) linearly for A,C. Otherwise the two roots of T^2-W T+R over R((t))(z) determine {A,C}; exchanging them is global reflection.

**Three sites, unequal exterior gaps.** All quotients in (3) are regular power series in t because D has simple zero and kappa and u0-v0 have simple zeros. The constant-in-t leading z-coefficients of X,Y are respectively g2/g, g1/g. This follows from A(0)=C(0)=(1+z)^k and B(0)=(1+z)^b here referring to specialization t=0. The lower-degree corrections cannot affect those coefficients. Thus both oriented gaps are recovered.

Write alpha=d1/D, beta=h1 d2/D, gamma=d2/D, delta=h2 d1/D. Eliminate A,C from (3) using ABC=R. The middle product B must satisfy the cubic

    F(B)=B[X-lambda(B-1)][Y+mu(B-1)]
            -R(alpha+beta B)(gamma+delta B)=0.              (4)

Its constant-in-t value is fixed: B0=(1+z)^b. Put A0=(1+z)^k, p=g1/g, q=g2/g, L=g1 g2/[g(ell-rho)]. At t=0, alpha=delta=p, beta=gamma=q, lambda=mu=L. Holding the observable coefficients X,Y,R fixed when differentiating (4) in its unknown, substitution at t=0 and B=B0 gives

    F'_0(B0)=A0(1-B0)[A0 p q(1+B0)+B0 L(p-q)].

This is nonzero in R(z): p,q>0 and the leading degree of A0 p q(1+B0) is k+b, larger than b. Therefore (4) has at most one formal-power-series solution in R(z)[[t]] with constant term B0. Indeed if two solutions first differ at coefficient t^j, their difference after applying F has coefficient t^j equal to that difference times the nonzero F'_0(B0). Existence comes from the actual tree. Recover B uniquely, then recover A,C by (3), dividing by nonzero U(B),J(B). This is an exact algebraic uniqueness argument, not a numerical root selection.

**Three sites, equal exterior gaps.** Now W-V/u0=kappa(1-B). The leading z^b coefficient f(t) of that difference is -kappa(t) exp(t L_B), where L_B is the rooted total length of all branches at the middle site. Directly kappa(-t)=-kappa(t). Consequently -f(t)/f(-t)=exp(2t L_B), which recovers L_B from the t-linear coefficient and then kappa from f. Since h1+h2=h+1-kappa(h-1), obtain the unordered positive g1,g2 by exponential linear independence, and choose one orientation (exterior gaps are equal). Recover B=(1-(W-V/u0)/kappa).

The two unknown weighted products A U(B), C J(B) have known sum V/u0 and product U(B)J(B)R/B. They are the two quadratic roots. If g1!=g2, their constant-in-t polynomials are respectively (1+z)^k[p+q(1+z)^b] and (1+z)^k[q+p(1+z)^b], distinct, which fixes the assignment. If g1=g2 then U=J and exchanging A,C is precisely the global reflection. Thus in either case all site products and gaps are determined up to isometry.

Finally each site product factors into its normalized planted factors and copies of 1+z, uniquely by the rooted Eisenstein result; identical factors can be interchanged without changing the metric. This identifies every branch and every on-path mark at its site even when radial profiles coincide or overlap. Add the common pendant edges. All steps depend on law invariants and apply equally to any reduced positive-weight competitor, completing the proof.

## 6. Reproduction and limits

[Exact direct-hull diagnostic](../sims/one_split_mass_director.py), Python/SymPy, seed 20261203: thirty small integer-length examples (ten per site count, both symmetric and asymmetric exterior gaps), with nonidentical profiles, coincident items, zero exterior gaps, and internal path marks. The script constructs edge splits on labelled marks and enumerates actual rooted and unrooted hull lengths; checks the anchor-free correction, endpoint leading coefficient, site-count tests, both gap-recovery identities, and the cubic equation. Separately verifies its symbolic derivative. Local replay: PASS. The script checks the new identities conditional on isolated endpoints and known branch metrics, not general path isolation, an exhaustive competitor search, or factorization. The analytic proof establishes uniqueness for all positive real lengths.

This strictly extends the split-mass and radial-band sufficient criteria: when there are two or three sites, arbitrary repeated item weights may leave many noncomplementary bipartitions and different radial profiles may overlap completely. The argument uses higher subset coefficients, not only pair-distance autocorrelation. When more than one distinct nontrivial smaller-side split mass occurs, there can be more than three sites and the cubic elimination no longer directly applies. The general deterministic Evans–Lanoue Q1.1 remains open; no new counted original. Prior Lin full manuscript remains unavailable for an external priority determination.
