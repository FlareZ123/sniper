# Periodic strongly connected cores and transverse exact spectral angles

Agent 36, 12 December 2026. **New author-level structural theorem and complete decision criterion for a supplied periodic spanning core.** Complements the [one gauge-exceptional row algorithm](one-gauge-exceptional-row-agent36.md). Independent review and scoped priority pending; no additional original-solution count. Unrestricted exact-angle membership remains open.

## 1. Phase-consistent core and main theorem

Use the usual exact real matrix convention, with arc j→i requiring a nonzero independent real weight. Fix λ=exp(iθ), θ∈(0,π), and z=λ^(-1). A strongly connected subgraph H on at least two vertices is called phase-consistent at θ if there are phases φ_j modulo π on its vertices with

    φ_j - φ_i = θ mod π    (every arc j→i of H).

Equivalently every directed closed walk of H has length divisible by the reduced denominator q of θ/π when rational; for irrational θ no nontrivial strongly connected H is phase-consistent. To see the rational equivalence, fix a root, use a directed path to define phase at each vertex by accumulated edge offsets, and compare any two paths by appending a common return path. Directed closed walks decompose into directed cycles. The potential test itself also works on graphs not strongly connected using undirected propagation.

An additional arc j→i between core vertices is bad if c_ij = z exp(i(φ_j-φ_i)) is nonreal. The status is independent of the common phase shift and of the choice of phase representatives.

**Theorem A (two bad arcs).** If G contains a phase-consistent strongly connected H and at least two distinct bad arcs with both endpoints in H, then G exactly realizes θ. This holds regardless of all other vertices/arcs of G. There exists an exact realization at which the complex determinant at λ is transverse with respect to two real edge variables, so small further independent perturbations of the other weights preserve attainability by adjusting those two variables. If H spans G, the eigenvector can have full support.

**Theorem B (two bad ears).** The two bad arcs in A may instead be two directed ears: paths with endpoints in H, interior outside H, and disjoint interiors and distinct arcs. An ear P of length ℓ from j to i is bad if z^ℓ exp(i(φ_j-φ_i)) is nonreal. The same conclusion holds. Endpoints of the two ears may coincide. A single arc is an ear with empty interior.

**Theorem C (complete supplied-core classification).** Suppose H spans G and is strongly connected and phase-consistent. Regard all phase-consistent extra arcs as part of H, and let b be the number of bad arcs. If b=0 or b≥2, θ is exactly attainable. If b=1, with unique bad arc j→i, θ is exactly attainable if and only if either of the following real-support peeling tests succeeds on the good-arc graph:
- There is a nonempty real eigenvector support excluding j.
- On the transpose good graph there is a nonempty real eigenvector support excluding i.

Here a real support S means every active row has at least one active predecessor, and every inactive row has either zero or at least two active predecessors. The greatest such S inside a prescribed allowed set is obtained by repeatedly deleting an active vertex with no active predecessor, or the unique active predecessor of an inactive row. The test is linear time with counts and a queue. Thus, given the periodic spanning core or its phase gauge with strongly connected good arcs, exact membership is completely decided in polynomial time, even with arbitrarily many bad rows/columns. Finding a suitable spanning core is not claimed polynomial-time in general.

## 2. Proof of the transverse theorem

Work with D=diag(exp(iφ_j)) on H, extend D arbitrarily to the other vertices, and consider M=D^(-1)(I-zA)D. In H choose the real gauged off-diagonal weights so that M_H=I-R, where R is an irreducible nonnegative row-stochastic matrix with strictly positive entries on every arc of H. Such a choice is possible by normalizing each nonempty incoming row of H and absorbing each real factor c_ij=±1 into its original real weight. At first set all other edge weights to zero. This is a permissible base for a perturbation argument, not yet an exact witness.

The eigenvalue 1 of R is simple (Perron-Frobenius for irreducible row-stochastic matrices; periodicity does not affect simplicity of 1). The right eigenvector is 1 and the left eigenvector π has strictly positive coordinates. Therefore adj(I-R)=c 1 π^T with real c≠0. Outside H the initial block of M is the identity. If x_ij is the original real weight of an arc within H, the first derivative of det M at this base is

    -c π_i c_ij.

This follows from the cofactor derivative formula and is nonzero for every such arc, regardless of whether that arc is initially present in H. In particular any one good arc g has a nonzero *real* derivative, and either of the bad arcs e1,e2 has derivative with nonzero imaginary part.

Consider real and imaginary parts of det M as two differentiable functions of all the real edge variables. The two-variable Jacobian for g and e1 is invertible: its first column is a nonzero real number and its second has nonzero imaginary component. Apply the real implicit function theorem at the base, solving for these two weights in terms of all other edge variables near their base values. Keep all other core weights fixed. Set the weight of e2 to t and every other initially absent arc (apart from e1) to t², for small real t>0. The solved weight of g tends to its original nonzero value. The solved weight of e1 starts at 0, and differentiation of the imaginary-part equation at t=0 gives

    x_e1'(0) = - Im(∂det M/∂x_e2) / Im(∂det M/∂x_e1) ≠ 0.

The derivatives of the other absent weights vanish at t=0. Thus e1 is nonzero for all sufficiently small t>0; every other required arc has also become nonzero, and det M=0 exactly. The Jacobian remains invertible by continuity, proving the stronger transversality assertion. If H spans G, the rank remains n-1 (a nonzero minor persists), so a continuous kernel vector near 1 stays all-active in the gauge coordinates and hence in original coordinates.

For two ears, initialize all internal edges of each ear at nonzero real values except its final return edge into H, which is initially zero. Since interiors are disjoint and all other outside arcs are initially zero, the outside submatrix is triangular with diagonal 1. Its Schur complement on H has the original I-R plus, for each ear, the single effective entry

    - z^ℓ exp(i(φ_j-φ_i)) * (product of its real edge weights)

at row i, column j. This follows directly by forward substitution along the private interior path. The derivative in its final weight has nonzero imaginary part by badness and the nonzero product of all earlier weights. The determinant of the outside submatrix is 1 at the base and independent of these final weights there. Use the same two-variable implicit function theorem, with the two final weights as e1,e2. Initially present interior arcs stay nonzero; other unused arcs, including arcs among those interiors, get t². This proves B and covers arbitrary further graph edges.

These theorems are exact existence proofs, not numerical perturbation experiments. They do not impose signs on the new edges, and the freedom of signs is essential.

## 3. One bad arc: exact cofactor criterion

Suppose a phase gauge makes every arc except e=j→i real. In gauge coordinates write M=B-c x E_ij, with B real, c nonreal, x real nonzero, and B has fixed diagonal 1 and arbitrary nonzero real entries on the good arcs. The bad arc may be a loop. Determinant linearity in that single entry gives

    det M = det B - c x Cof_ij(B).

Both det B and Cof_ij(B) are real. Hence det M=0 iff det B=0 and Cof_ij(B)=0, independently of the nonzero choice of x.

If rank B≤n-2, its real kernel has dimension at least two, so a nonzero real kernel vector can be chosen with coordinate j zero. If rank B=n-1, write adj(B)=s v u^T with right/left kernel vectors v,u real and s≠0. Then Cof_ij(B)=s v_j u_i; it vanishes precisely when v_j=0 or u_i=0. Conversely any nonzero real kernel vector with v_j=0, or nonzero left-null vector with u_i=0, implies both required determinant conditions (in lower rank the cofactor is automatically zero).

Thus existence of a suitable B is equivalent to either right support avoiding j or left support avoiding i. For real B, set v=1 on its support and zero outside. Every row can be solved independently with real nonzero entries if and only if the stated support conditions hold; the explicit integer assignments and greatest-support peeling are proved in §§3–4 of the one-gauge-exceptional-row theorem (now apply every row). The same applies to B^T. This proves the one-bad-arc criterion without any rank-genericity assumption, and it remains valid even when the good graph is not strongly connected. With a supplied spanning periodic core, b=0 follows from the stochastic construction and b≥2 from Theorem A, completing C.

## 4. Consequences and limitations

For any directed cycle of length divisible by q, assign its canonical phase potential. Two distinct bad chords between its vertices, or two disjoint bad ears attached to it, suffice for exact realizability even after adding arbitrary other arcs. The chords need not have common anchor. More generally one can first enlarge a periodic strongly connected core by good ears (extend phases along each path); the criterion then applies to any two remaining bad arcs or disjoint bad ears.

At q=2, any strongly connected bipartite core is phase-consistent. Two within-class arcs (possibly loops) on its vertices therefore guarantee exact eigenvalue i, with arbitrary further arcs. If the bipartite core spans, the case of one within-class arc is decided by two simple support peels, and the ≥2 case even has an all-active witness. This supplies a broad class not restricted by feedback vertex count, incidence width, or number of exceptional rows.

The theorem requires a good core and two independent bad perturbations. It does NOT assert that such a core is necessary for exact feasibility, nor that all exact-feasible patterns are transverse. A single bad arc can obstruct exact realization (e.g. a directed two-cycle with one loop at i has a nonzero trace coefficient forced by the sole loop, so i cannot be an eigenvalue). No characterization of arbitrary strongly connected patterns without such a supplied core is claimed. Independent review, exact-source scope, and external priority remain open.
