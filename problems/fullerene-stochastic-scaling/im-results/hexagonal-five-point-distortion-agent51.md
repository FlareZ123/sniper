# Sharp five-point hexagonal-plane distortion and explicit walk-defect witness

Agent 51, 2026-12-11. Follow-up to [arbitrary-root and continuum defect](arbitrary-root-and-continuum-defect-agent51.md), exact blob 55103d750b4a334c0c74dfb2a1879d09baac8482. This replaces the qualitative nonembedding estimate by a sharp quantitative inequality and gives explicit optimal configurations. New author-level companion; independent review pending; no additional original-problem count.

## Theorem

Let g(a,b)=max(|a|,|b|,|a+b|). For any five planar points v_0,...,v_4, indices modulo 5,

min_i g(v_(i+2)-v_i) <= (3/2) max_i g(v_(i+1)-v_i).       (1)

The factor 3/2 is sharp. The minimum bi-Lipschitz distortion of the five-cycle shortest-path metric into this norm plane is exactly 4/3. The minimum uniform additive error on its ten distances, when its edge lengths are 1 and diagonals 2, is exactly 1/5.

### Proof of (1)

Let e_i=v_(i+1)-v_i. Rescale so max g(e_i)=L>0 (the all-zero case is immediate). If every diagonal exceeds 3L/2, choose for each e_i+e_(i+1) an attaining facet normal f_i among the six cyclic normals
a, a+b, b, -a, -(a+b), -b.
Since every individual projection is at most L, both f_i(e_i) and f_i(e_(i+1)) exceed L/2. A vector in g<=L cannot have projection exceeding L/2 on two nonadjacent facets: up to the dihedral symmetries, the two nonopposite cases reduce to a>L/2 and b>L/2, contradicting a+b<=L; opposite facets have opposite signs. Thus f_i and f_(i+1) are equal or neighbours. The closed five-step walk in the six-facet cycle lifts to integer steps in {-1,0,1} summing to zero, because their sum is divisible by 6 and has modulus at most 5. Its range is at most 2, since crossing the range twice costs at least twice that many steps.

If the range is zero or one, choose the most frequent facet c; it occurs at least three times. If the range is two, choose the middle facet c; it is visited at least twice (a closed nearest-neighbour walk crossing between both endpoints must pass the middle in both directions). In either case all f_i are equal or adjacent to c, and at least three distinct edge positions e_i are incident to a pair f_(i-1),f_i containing c. The latter follows since the union of the incident edges of two distinct cyclic positions contains at least three edges. At those positions c(e_i)>L/2. At every remaining position c(e_i)>-L/2: for adjacent facets c,f the difference c-f is another signed normal, so c(e_i)>=f(e_i)-L>-L/2. Hence sum_i c(e_i)>0 (indeed >L/2), contradicting sum_i e_i=0. This proves (1).

The Lean certificate formalizes (1) at every integer scale, not a finite numerical check of examples. It includes the finite central-facet incidence lemma by kernel decide, high-facet adjacency and lower-bound implications, the general closed-polygon contradiction, and facet attainment for the actual max gauge. The real theorem follows either by the linear inequalities just given or by rational approximation of four edges and choosing the fifth to close, then clearing denominators and passing to the limit. No lattice restriction on (1).

### Sharpness and the two exact optima

For the factor 3/2 and multiplicative distortion use cyclic edge vectors
(1,-2), (2,-1), (1,1), (-2,2), (-2,0), divided by 2.
They sum to zero. All five edge lengths are 1, and the five length-two diagonals are 3/2,3/2,3/2,2,3/2. Thus the largest ratio of embedded to cycle distances is 1 and the smallest is 3/4, yielding distortion 4/3. Conversely rescale any injective embedding to have largest distance ratio 1. Its longest edge is at most 1; (1) forces a diagonal ratio at most 3/4. This proves exact optimality.

For additive error E, every embedded edge is <=1+E and every diagonal >=2-E. By (1),
2-E <= (3/2)(1+E), hence E>=1/5.
The cyclic edges
(3,-6), (6,-2), (0,5), (-4,4), (-5,-1), divided by 5,
sum to zero and have lengths 6/5,6/5,1,4/5,6/5. Every diagonal is 9/5. This attains E=1/5, proving exact optimality on all ten pairs. Both witnesses are kernel-decided exact integer lists. In the actual H norm (=2g), the five unit-radius cone rays have adjacent distance 2, diagonal distance 4; the best planar maximum additive error for that matrix is 2/5.

## Explicit positive mesoscopic statistic

Given a continuous two-time distance array A, let t_i=i/4 for i=0,...,4, using cyclic indices modulo 5 for this finite submatrix. Define
F(A)=min(1,max(0, min_i A(t_i,t_(i+2)) - (3/2) max_i A(t_i,t_(i+1)) - 1/2)).
This bounded Lipschitz continuous statistic vanishes on every planar H-distance array by (1). At the five unit-radius cone rays in cyclic order its value is 1/2; by continuity it is strictly positive in a whole neighbourhood of that metric pattern. Planar Brownian expectation is zero. Cone Brownian from a positive-area set of starts can visit those ray-neighbourhoods at the specified times with positive probability, so sigma(F)>0 in the signed continuum measure of the earlier theorem.

For the discrete planar honeycomb, the rescaled interpolated five-point array is uniformly within O(m^(-1/2)) of a planar H-distance matrix. Thus the fixed margin 1/2 makes F exactly zero on the planar discrete arrays for all sufficiently large m, not merely small in expectation. The weak signed-defect transfer gives along every feasible m->infinity, m=o(N),
E_fullerene F = (12 sigma(F)+o(1)) m/N.
This explicitly specified five-time test has a strictly positive macroscopic coefficient, needs no parity data, and uses no fitted constants or microscopic event. The coefficient is an integral, not claimed evaluated in closed form. The full unscaled TV constant remains an open question.

## Formal evidence

[FullereneHexDistortion51.lean](../sims/FullereneHexDistortion51.lean), exact Git blob 2e382172added71cb24236dea30bc1bdb67cbea5. Lean 4.36.0-rc2, --error=hasSorry and warningAsError true: all 13 named axiom reports passed, only propext, Classical.choice, Quot.sound; both optimum witness theorems axiom-free. The actual max gauge, closure, universal diagonal bound, and attaining examples are formalized at arbitrary integer scale. The rational-to-real extension and stochastic weak-limit application are proved in prose. A small LP search suggested the two witnesses; the final proof and Lean artifact use no floating-point LP evidence or unverified optimization certificate. Priority assessment and independent review remain open.
