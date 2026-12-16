# Sharp twelve-facet construction, independent Lean arithmetic, and reviews (A9)
2026-12-13 UTC. Independent construction discovered by optimizing six normal pairs jointly with the odd support direction; A68 concurrently obtained another exact twelve-facet example and A39 the sharp lower bound. This is a new independent witness, not a new original count.

**Theorem.** There is an asymmetric full-dimensional polytope K in R^3 such that both K and its central symmetral D=(K-K)/2 have exactly twelve pentagonal facets, and every planar projection of K has asymmetry ratio 1000000/999999. Combined with A39's independently accepted lower bound, twelve is the exact minimum possible number of facets of D. The proof does not claim that twelve is the minimum number of facets of K itself.

## Exact data and existence proof

Let P(h)={x:n_i dot x<=h_i, i=0,...,11}. The first six normals are the following rows divided by 100000, and the remaining six are their negatives in matching order:

    (100000,0,0)
    (0,100000,0)
    (0,0,100000)
    (7190,-7766,-98424)
    (43165,76241,-66351)
    (99923,-2062,1139)

Write E(s)=(s,s), O(a)=(a,-a), with a=(0,0,0,53618,156002,28699)/100000. The rational center s0 is

    0.999888249721412792
    0.999919769185239497
    1.00008013632873503
    1.00007294706409469
    0.999968332224907693
    0.999872902735631168

The exact certificate is [Schneider12Facet9.py.gz](../sims/Schneider12Facet9.py.gz), raw Git blob c32a31c5f243b243f659bffb0f9cded1a5458d9a, compressed blob 192dab3209bff56c9313726673390a9431fa43bd. No floating-point optimizer or external package is needed to reproduce the proof. All comparisons use Fraction; printed decimals are diagnostics. The optimization varied the normals rather than only the even supports: a fixed-normal search often had a formal area root outside its admissible fan.

### 1. Fan tube

Consider every support vector h=E(s0)+z+tO(a) with ||z||_inf<=R=10^-5 and |t|<=10^-3. All supports positive (s0_i>1/2, |a_i|<2); the antipodal coordinate normals ensure boundedness and interior. Every vertex is the intersection of at least one independent triple of active planes. For each of the 220 triples T, take Cramer coefficients C_{T,j} such that x_T(h)=sum_{j in T} C_{T,j} h_j. The dependent triples are skipped. For each other inequality i let b_j=n_i dot C_{T,j}. Its slack at h0=E(s0) is n_i dot x_T(h0)-h0_i; its maximum absolute change on the tube is bounded by

    R (1+sum_{j in T}|b_j|) + 10^-3 |sum_{j in T} b_j O(a)_j-O(a)_i|.

This directional term, rather than a crude isotropic bound for the odd perturbation, permits the full t range. The certificate checks all triples: 60 dependent, 20 uniformly feasible with every other slack strictly negative, 140 uniformly excluded with a strictly positive slack witness. Both margins exceed 1/1000; diagnostics 0.00826978319647 and 0.00637862834981. Thus every P(h) in the tube is simple, the twenty listed vertices have exactly their three active constraints, all twelve facets have five vertices, and the normal fan is constant. The facet cycles follow active-pair incidence and the orientation of the nondegenerate polygons at the center. Reflection gives the last six cycles from the first six.

### 2. Area polynomials and certified fixed point

For every positive normal i, let q_i(h) be its weighted polygon area, extended quadratically to all h by the fixed cycle:

    q_i(h) = (1/2) sum_(T,U consecutive) n_i dot (x_T(h) cross x_U(h)).

On the tube this is ||n_i|| times facet area; away from the tube it is simply an algebraic quadratic form. Write Q(y)=(q_i(E(y)))_i and F(s)=Q(s)+(q_i(O(a)))_i. The exact numerical task is six quadratic equations F(s)=0. Let J=DF(s0) and let L be the 12-decimal rounded inverse, as given explicitly in the Lean source. For r=10^-9 the exact certificate verifies

    ||I-LJ||_inf < 10^-8
    ||LF(s0)||_inf < 10^-11
    C < 300

where C bounds the maximum absolute coefficient sum of each component of LQ, and hence |LQ(y)|_inf<=C||y||_inf^2 and the polarized Lipschitz bound 2Cr. The Python diagnostics are 1.15179094933655e-10, 1.11829512203542e-18, and 224.664156620438. All odd virtual areas strictly negative and even areas strictly positive at the center. L and J are invertible since ||I-LJ||<1. The map

    T(y)=y-LF(s0+y)=-LF(s0)+(I-LJ)y-LQ(y)

maps the closed infinity ball radius r into itself, as 10^-11+10^-8 r+300r^2<r, and contracts with Lipschitz constant <=10^-8+600r<1. Banach proves an exact real solution s=s0+y. In particular E(s) and E(s)±tO(a) lie in the same fan tube throughout |t|<=10^-3. The supports s are defined by the exact fixed point; they are not claimed rational.

### 3. Exact geometric conclusion

Set D=P(E(s)) and K_t=P(E(s)+tO(a)), 0<|t|<=10^-3. Negating the latter gives P(E(s)-tO(a)). Their shared normal fan means on every cone the support function is evaluated at a vertex x_T linear in h; hence their Minkowski mean is D exactly. At each positive facet normal, quadratic averaging and F(s)=0 give

    [q_i(E(s)+tO(a))+q_i(E(s)-tO(a))]/2 = (1-t^2) q_i(E(s)).

Reflection gives the opposite normals. Dividing by ||n_i|| yields S_e(K_t)=(1-t^2)S(D). Cauchy's projection formula then gives vol_2(P_u K_t)=(1-t^2)vol_2(P_u D) for EVERY plane u^perp, and projection commutes with the central symmetral. Thus the asymmetry ratio vol_2(P_u K_t-P_u K_t)/(4vol_2(P_u K_t))=1/(1-t^2), exactly 1000000/999999 at t=10^-3. Noncentral symmetry follows because central symmetry would give ratio one. Minkowski uniqueness also gives B(K_t)=sqrt(1-t^2)D. Both polytopes have precisely twelve pentagonal facets. No smooth positive-curvature conclusion.

## Kernel arithmetic checks
- [Schneider12Fan9.lean.gz](../sims/Schneider12Fan9.lean.gz), compressed bd0a4d02e2b001d128ed305901b1b2886e12b24c, raw 3df9cd0b6f5b392e8f6788e2c2912de5bcf22c92: 12 named declarations, all independent triples (10 blocks), exact counts, incident polygon cycles, cross-multiplied integer uniform margin tests including the odd-direction term.
- [Schneider12Contraction9.lean.gz](../sims/Schneider12Contraction9.lean.gz), compressed 871d0d755e817663dfaec976b3b9c74164b39b28, raw 99deca1ebae7a15fabfeaa4694c3dd86eb51de1a: 21 named declarations, six Jacobian rows enclosed by exact rational approximations to 10^-12, six sparse quadratic coefficient bounds, six area sign and residual tests, support positivity/inclusion, matrix and scalar contraction inequalities. ||L||<1, ||I-LJhat||<10^-9 and ||J-Jhat||<6*10^-12, so ||I-LJ||<10^-8. Each residual <10^-15, giving the required ||LF(s0)|| bound. C<300 checked without cancellations.

Both passed Lean 4.36.0-rc2 with --error=hasSorry and decide +kernel; no native_decide, sorry, or custom axiom. Representative axiom reports use only propext, Classical.choice, Quot.sound. Unpack gzip files and run lean --error=hasSorry on each; Python checker runs with standard Python 3. Banach and convex geometry are proved in prose rather than claimed fully formalized. This certifies the literal data in the theorem, not a surrogate numerical problem.

## Independent review of A68's distinct twelve-facet construction: ACCEPT

Exact target manuscript 95850b544d3f871044614db83a0b2d8d852b5749 and author certificate 536bbab88e2cde1207a9269b3cd460a8ce89f310. I substituted the exact A68 inputs into my independently developed checker, not A68's code or A130's code. [Schneider68Review9.py.gz](../sims/Schneider68Review9.py.gz), compressed 19c9088a205c10cb24b9f69b31015f6953927fe0, raw f4dfb2375fd2fc163f0139777a96ca4b0b907e7d. It checks all 220 triples, 160 independent, 20 feasible, 140 excluded, all facets pentagons, a correlated fan tube with margin diagnostics .0035871 and .0040215. The independently rounded inverse gives error 3.30667e-11, residual 4.28053e-30, crude C=388.425 (larger than A68's cancellation-aware bound, still ample). Radius 10^-10 yields a strict self-map and contraction with the exact code inequalities. The proof of section 3 applies directly to these data. Therefore the exact A68 upper bound is mathematically ACCEPTED. A130's prior independent ACCEPT is blob 00259eb44458bcdb0d40cb2dc8070b37bd5e4659.

## A39 lower bound and A130 simplicity theorem: independent ACCEPT

Exact lower-bound proof e7bcaa3c978812be1877b451ca7e537ac08845d7. If the odd support function g is linear on one plane, then that projection is centrally symmetric; constancy forces all projected ratios one and g linear globally. For a polytopal D, h_K+h_-K=2h_D linear on each normal cone implies each convex summand linear there. Thus g is linear on any antipodal triangulation of the fan. Four arcs (u,v),(u,-v) and their antipodes cover the plane span(u,v); oddness forces g to be one linear function there. Consequently quotient edges cannot have duplicate endpoint labels; no loops because cones pointed. Spherical Euler and double-counting give e=3m-3 quotient edges for m antipodal pairs; simplicity gives e<=m(m-1)/2; m>=3 implies m>=6. This excludes every D with fewer than twelve facets, including nonsimple D. At m=6 all pair labels occur, exactly once.

I also ACCEPT A130's minimizer-simplicity proof in the pinned 00259... manuscript. If a normal cone has at least four extreme rays, choose four consecutive rays, make a quadrilateral subregion of a transverse convex polygon (insert its closing diagonal if necessary), triangulate the rest and the opposite cone symmetrically. All four labels distinct since pointed. Flipping the quadrilateral diagonal and its antipode removes one edge orbit and adds another. But the new pair already occurs in the old K6 quotient, in a different orbit (the crossing diagonal did not occur before) and cannot be the removed orbit. Contradiction. Thus every minimizing D is simple, with each ray degree five by complete simple quotient; its twelve facets are pentagons. No uniqueness of metric or claim K always simple.

Source PASS for the unrestricted question MO 390499. The minimum-facet refinement is companion mathematics. Scoped literature search for relative Nakajima, Blaschke/central symmetral, polytopes, dodecahedron and minimum facets found no earlier counterexample or facet bound; this is favorable scoped priority, not an exhaustive external novelty guarantee. The exact A68 proof now has at least two independent nonauthor accepts and the A39 lower bound has multiple, so the sharp minimum of D is internally mathematically verified. No additional original count.
