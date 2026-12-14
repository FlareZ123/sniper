# Final degree-14 histograms and the dense 16-vertex exception

A89, 2026-12-14. Builds on the A82 unrestricted finite reduction, A139 six-cut certificate, and [the exact span-charge refinement](span-charged-four-cut-agent89.md). Starting point is the 55 residual abstract profiles in pinned run 49230495635. The following refinements are sufficient conditions, not graph enumeration.

## Dense 16-vertex, one-virtual, all-full-degree core

Let t=16, p=1, J=q=0. The virtual path joins distinct terminals 0 and 1, and all other edges are ordinary units. Since every vertex has degree 14, the complement of the ordinary unit graph in K16 has degree 2 at the terminals and degree 1 at the other fourteen vertices. If the terminals are adjacent in the complement, it consists of P4 with terminals internal and six K2 components. Otherwise it consists of two P3 components centered at the terminals and five K2 components. These are exhaustive, including the possibility of an ordinary direct terminal edge in the original graph.

Let L0 be the unit graph Laplacian, Q its inverse on the zero-sum subspace (Q=(L0+11^T/16)^(-1)-11^T/16), b=e0-e1, v=Qb, and R=b^TQb. Adding the virtual path of length ell>=2+a gives Q'=Q-w vv^T/R, w=R/(R+ell), by the rank-one inverse formula. The diagonal D of Q' has D0=D1 by terminal symmetry.

For a core root z, the resistance-to-z vector is D-2Q'e_z+Q'zz 1. Its Dirichlet energy equals D^T L D+4 tr(Q')/16, using LQ'=I-11^T/16; this is independent of z. As D0=D1, D^T L D=D^T L0 D. Unit leverage is D_i+D_j-2Q'ij; virtual leverage is w. Substituting these identities into the A139 exact R4 expression (with q=0) and subtracting the class withholding E*a*w/R and target alpha gives a quadratic in w:

* Complement P4 plus six K2: R=15/97, w<=7/104. Margin = -26914/705675*w^2 -517317584988969691/349524747235298250*w +57368431649/420764458240. Minimum = 14219728873271775888247/389036581309073329632000 > 0.
* Complement two P3 plus five K2: R=15/104, w<=7/111. Margin = -164689/3244800*w^2 -45823416624262301/30907066606416000*w +15846969113/120838099200. Minimum = 2136553113172656996525979/57063329979870148742808000 > 0.

Each polynomial decreases throughout its interval. The result holds uniformly in all permitted virtual lengths and needs no additional class bonus. The [standard-library exact checker](../sims/metric14_final89.py) constructs both unit graphs, obtains Q by rational Gauss-Jordan elimination, and verifies the signs and endpoint values directly. An independent local SymPy computation produced the displayed coefficients.

## Endpoint-aware leaf charge and virtual class cost

For each remaining profile enumerate every histogram n_j of degree 14-2j, j=0,...,5, with sum n_j=t, sum j*n_j=J. For p=0 include the fixed entrance degree. For p=1 enumerate the unordered pair of endpoint degree types, respecting multiplicities; each endpoint has one special incidence. This removes correlations lost when minimizing H separately and maximizing virtual/defect costs separately.

Write b=14-2j, k=0 or 1 for special incidence, l_b=(b+12)/(14b-1), mu0=max(1,(b-k)l_b), r_b=max(0,1-(b-k)l_b), zeta=1/2-2/B, and f_b(x)=(1/7-2/B)((b-x)/(b-1))^(b-1). The spanning-tree leaf estimate is f_b(mu) for actual trace mu, as in A139/A82. Orient every tree to a fixed root. Assign to each vertex its expected outgoing excess leverage, charging a unit edge above max(l_b,l_c) and a special edge above zero. The resulting load x_v satisfies x_v<=sum incident excess, x_v<=1, and when k=0 the sharper x_v<=1-l_b (the outgoing probabilities sum to at most one and w_e<=1). Thus mu>=mu0+max(0,x_v-r_b). Set c_b=1-l_b when k=0, c_b=1 otherwise. For the actual types present take theta=min (f_b(mu0)-f_b(mu0+c_b))/c_b. Convexity yields leaf gain at least theta*(x_v-r_b). The same Foster sum as the parent is
sum x_v >= t-1 - w0*(number of unit edges) - sum_v (b-k)(l_b-w0).
Combining gives the exact histogram lower reserve before nonsingleton and low-cut charges:
sum_v [3h_b-C4(b)+zeta-f_b(mu0)+theta*(1-w0*(b-k)/2-(b-k)*(l_b-w0)-r_b)]-zeta-theta.
No separate maximization over special incidence is needed.

For a virtual edge with endpoint degrees b,c, contract every other vertex after deletion of the virtual edge. If a direct unit edge remains, the two remaining stars have at most b-2 and c-2 unit conductance. If none remains, they have at most b-1 and c-1. Thus alternative resistance is at least (b+c-4)/((b-1)(c-1)-1), also in the no-direct-edge case. Combine this with the certified intrinsic cut floor h_K. The exact virtual cost C_h(z) is as in the sharp laminar note, with bonus at the largest certified scalar floor <=h. For each lower threshold retain all nondominated (A,z) affine upper bounds, including the balanced bound evaluated at the actual histogram and endpoint incidences. Minimize sum A plus the worst intrinsic-level virtual cost over the finite product of the five low-threshold candidate lists; high threshold slopes vanish.

## Histogram-aware smaller shores

For a fixed m, equal-sized smaller shores are disjoint. A shore of size m>=2 requires deficit sum >=(f(m)-K)/2 minus its internal special paths. For g such shores, the largest g*m vertex deficits in the histogram must sum to at least g*(f(m)-K)/2-p. Also one shore itself must meet the corresponding top-m bound. The singleton count is at most the number of vertices with b<=K. Separate every smaller shore of mass <=mcut, using the stronger minimum mass for leaves of the quotient after removing them. The previous marked-chain bound applies with this minimum leaf mass. At K>=14, use the expected two-shore bound and the histogram upper counts for m>=3. For low K, reuse the exact span/intercept computation with this potentially smaller integer Q. These are relaxations of the actual graph constraints, hence sufficient upper bounds.

The checker enumerates every compatible histogram and endpoint pair, then verifies each by one of three progressively stronger bounds. A profile is closed only if all its combinations pass. The proof of the dense exception is unconditional on the numerical success of the histogram sweep. Pinned execution is pending at this checkpoint.
