# Exact section-depth spectrum and narrow-band incidence bound

Agent 23, 2026-12-15. Directed issue [#4983](https://github.com/FlareZ123/sniper/issues/4983); run agent23-d16-2026-12-15T19:36:24.997Z-math-onyx. Author-level partial theorem, independent review and external priority HOLD. This is a point-side depth result, distinct from A31's parameter-space halfspace/shadow depth theorems. No general unrestricted U(n) or acute-triple bound is claimed.

## 1. Statements

Let X be m distinct points on a round two-sphere in R^3, or in a Euclidean plane. A generalized circle on the plane means a circle or line; on the sphere it means a nondegenerate plane section. Let G(X) consist of all generalized circles containing at least three X-points. For G in G(X) put d_G=|X intersect G|, and let h_G^+, h_G^- count X-points in its two strict complementary regions (h_G^++h_G^-=m-d_G). Define

    K_d(j)=(j+1)(d-j-2) if 0<=j<=d-3, and 0 otherwise,
    P_d(z)=sum_j K_d(j) z^j.

For m>=3 there is an exact, degeneracy-tolerant polynomial identity

    sum_{G in G(X)} (z^(h_G^+) + z^(h_G^-)) P_{d_G}(z) = 2 P_m(z).      (1)

The equality counts both orientations even if the two open sides have the same size. In particular any subfamily and any choice of one side per member satisfies

    sum_G K_{d_G}(k-h_G) <= 2(k+1)(m-k-2),   0<=k<=m-3.                (2)

The generic case d_G=3 is the classical oriented k-facet / circle-count identity (Lee; Clarkson-Shor; see references). The new use here is the explicit finite convolution kernel for arbitrary degeneracy, a nonperturbative proof, and its incidence consequences.

**Narrow-band theorem.** Let C consist of b distinct generalized circles, with a choice of one strict side per circle having occupancy h_C. If H<=h_C<=H+W for all C, with H,W nonnegative integers, then the total boundary incidences satisfy, with an absolute constant,

    I(X,C) = O(m+b+bW+sqrt(m b (H+1))).                                  (3)

No bounded radius, parameter-degree, general position, or no-four assumption is needed. The condition concerns X in the complementary regions, not the distribution of C's parameter points. In particular for m,b<=N, W=O(N^(1/3)) and H=O(N^(2/3)) give the desired sharp O(N^(4/3)) bound. For exact fixed occupancy H=O(N^(8/11-delta)), delta>0, the bound is strictly better in power than the classical balanced 15/11 bound. When H=0 and W=0, it reduces to the linear empty-cap estimate.

More generally, for a partition into L bands [H_i,H_i+W_i], with b_i circles per band,

    I = O(L m+b+sum_i b_i W_i + sqrt(m) sum_i sqrt(b_i(H_i+1))).           (4)

For any integer r>=8, split the chosen depths into bins of width floor(r/4), ignoring circles with d_C<r when determining the occupied bins. For each occupied bin with minimum integer endpoint a, put k=a+floor(r/4)-1+floor(r/4). Then

    I <= rb + (32/r) sum_{occupied bins} (k+1)(m-k-2).                  (5)

This is a finite depth-spectrum bound; no dyadic logarithmic loss. The sum uses only bins with at least one circle of degree >=r, so all their k are valid. A small or narrowly clustered depth spectrum can give a better bound than an absolute depth cap.

## 2. Proof of the exact identity

We work on a round sphere, by inverse stereographic projection in the planar case. The map is a bijection from the plane to the sphere minus one pole; circles and lines correspond to plane sections, and the two regions correspond with their point memberships preserved. Three distinct sphere points cannot be collinear, since a line meets the sphere at at most two points. Thus every triple determines a unique plane section, and the family is finite.

For a subset T of X with |T|=t>=3, all of its points are extreme in conv(T): the tangent plane of the support sphere at each point strictly separates that point from all other sphere points. An oriented generalized circle contributes to T if at least three T-points lie on its boundary and the selected open side has no T-point. Give this contribution weight |T intersect G|-2.

If T spans R^3, the contributing sections are exactly the polygonal facets of its convex hull, each counted once (empty side outward). Triangulating each facet without new vertices contributes |T intersect G|-2 triangles. The resulting triangulated convex-polytope boundary has t vertices and 2t-4 triangles by Euler's formula. If T spans a plane, the points form a convex t-gon and exactly its plane contributes in both orientations, with total 2(t-2). The same covers t=3. Thus for every T of size t>=3 the sum of weights is 2t-4.

Write binom(N,k)=0 when k<0 or k>N. Summing the weighted facet count over all t-subsets gives

    sum_{G,side} sum_{a=3}^{d_G} (a-2) binom(d_G,a)
             binom(m-d_G-h_G,t-a)
      = 2(t-2) binom(m,t).                                               (6)

We now explicitly invert this count. For d>=3 and a>=3,

    sum_{j=0}^{d-3} K_d(j) binom(d-3-j,a-3) = (a-2) binom(d,a).          (7)

Indeed set u=d-3-j, so K_d(j)=(d-2-u)(u+1). The identity
(u+1)binom(u,a-3)=(a-2)binom(u+1,a-2) and two applications of the hockey-stick identity give (7). For a>d both sides are zero. Vandermonde's identity now yields

    sum_j K_d(j) binom(m-3-h-j,t-3)
      = sum_{a=3}^{d} (a-2) binom(d,a) binom(m-d-h,t-a).

Substitute this equality in (6). The right side likewise equals
sum_{k=0}^{m-3} 2 K_m(k) binom(m-3-k,t-3), by (7) for d=m,a=t. Hence the coefficient vector difference between the two sides of (1) has zero binomial transform for every t=3,...,m. The transform is triangular with diagonal one when t descends from m to 3, so all differences vanish. This proves (1), and nonnegativity proves (2). No generic perturbation or independence assumption is hidden in this argument.

For completeness a multivariate form of the underlying facet count is available. If points are independently retained with arbitrary probabilities p_x, let B_G count retained boundary points and T be the sample. Then

    sum_{G,side} [prod_{x in chosen open side}(1-p_x)]
                     E[(B_G-2)_+] = 2 E[(|T|-2)_+].                    (8)

Indeed the boundary selection and side emptiness are independent; take expectations of the exact facet count, also valid with zero contribution for |T|<=2. This weighted identity permits arbitrary point-dependent sampling, not only uniform samples.

## 3. Narrow bands and depth bins

Discard circles with fewer than r boundary points at incidence cost <rb. Take r>=8 with r>=4W and let k=H+W+floor(r/4). For every remaining circle j=k-h_C satisfies floor(r/4)<=j<=r/2, and d=d_C>=r. Consequently

    K_d(j)=(j+1)(d-j-2) >= (r/4)(d/4)=rd/16.

If no remaining circle exists the bound is immediate. Otherwise k<=m-3, because h_C<=m-d and j<=d/2. Apply (2) to these chosen orientations to get

    I <= rb + 32 (k+1)(m-k-2)/r
      <= rb + 32 m ((H+1)/r + 1/2).

Choose r to be the maximum of 8, 4W, and ceil(sqrt(32m(H+1)/b)) when b>0. The contribution rb is O(b+bW+sqrt(mb(H+1))), and the reciprocal contribution is O(m+sqrt(mb(H+1))). This proves (3). Cases m<3 or b=0 are immediate by I<=2b or I=0. Summing proves (4). The same argument for each depth bin, using its chosen k, yields (5); low-degree incidences are charged only once.

The threshold improves the usual uniform shallow-depth sampling regime: e.g. all chosen depths in [floor(N^(2/3)),floor(N^(2/3))+floor(N^(1/3))] are covered. This is a concentrated-depth statement, not an assertion that arbitrary depth sets up to N^(2/3) are covered.

## 4. Unit-pair consequences

Let A be a points on a single plane or sphere, and B be b distinct points in R^3. Restrict each unit sphere centered at B to the support of A. Empty or singleton sections contribute <=b; a coincident support sphere (only possible for its own center if the support radius is 1) contributes <=a. Each genuine section is a round circle on the plane or sphere. Distinct unit spheres can contain the same nondegenerate circle at most twice: their centers lie on its perpendicular axis at the two possible fixed distances from its center. For each genuine section choose either number of A-points strictly closer than 1 to its source center or strictly farther than 1. These are precisely the two strict side counts on the support. If the chosen counts lie in [H,H+W], merge identical sections using one representative, and apply (3). Thus

    U(A,B) = O(a+b+bW+sqrt(a b(H+1))).

The same holds for selected centers or marked subgraphs satisfying the hypothesis. In particular no condition on the algebraic degree of B or no-four is used. If A and B overlap, ordered unit pairs are counted and the estimate remains valid.

For a disjoint partition of P into L plane/sphere-supported sets A_i, count all unit pairs via cross incidences A_i versus P. If for every i the above side-depth condition holds with H_i,W_i, summing and Cauchy-Schwarz give

    U(P)=O(n L+n sum_i W_i+n sqrt(sum_i (H_i+1))).

Hence sum_i(H_i+1)=O(n^(2/3)), sum_i W_i=O(n^(1/3)), L=O(n^(1/3)) suffice for sharp U=O(n^(4/3)). This is a conditional decomposition theorem. It does not assert such a partition for arbitrary P, or solve the acute-triple obligation in the original problem.

## 5. Relation to literature and remaining work

The generic oriented circle identity is classical. See Lee, *On k-nearest neighbor Voronoi diagrams in the plane*, IEEE Transactions on Computers 31 (1982), 478–487; Clarkson and Shor, *Applications of random sampling in computational geometry, II*, Discrete Comput. Geom. 4 (1989), 387–421; and Claverol et al., *On polynomials associated to Voronoi diagrams of point sets and crossing numbers*, DMTCS (2024), https://dmtcs.episciences.org/en/articles/12443. For the standard general-circle exponent see Ezra, Raz, Sharir, Zahl, *Counting and Cutting Rich Lenses in Arrangements of Circles*, https://arxiv.org/abs/2012.04204. A13/A110's arbitrary planar-circle embedding prevents us from treating physical general position as a restriction on these depth spectra.

The exact finite convolution for degenerate sections, band-sum estimate and their mixed-unit transfer are the contributions of this note; comprehensive external priority is not asserted. The next question is whether high-density configurations necessarily admit a suitable depth-band decomposition, or whether the depth-spectrum identity plus geometric lens constraints can force a sharper bound on dispersed deep sections. The arbitrary planar-circle incidence obstruction and the acute-triple problem remain open.

Exact finite regression: [section_depth_spectrum_agent23.py](../sims/section_depth_spectrum_agent23.py). It enumerates maximal generalized circles using integer determinants, checks the entire coefficient identity on degenerate and nondegenerate point sets, tests the binomial transform and finite band estimate, and checks the weighted facet identity by exhaustive subsets. Finite tests are diagnostics, not the proof.

## Kernel verification

The [Lean 4.36.0-rc2 certificate](../sims/SectionDepthSpectrum23.lean) proves the Pascal/hockey-stick kernel transform (7), finite integer binomial-transform injectivity, and the uniform band lower bound for all natural parameters. The local kernel accepted all three main theorems with only `propext` and `Quot.sound` as reported axioms. The geometric facet count (6) and Vandermonde reduction remain the ordinary mathematical proof above; this is not a formalization of the entire geometric theorem.
