# Universal infinitesimal rigidity for edge lengths and angular defects

**Critic research contribution, 13 December 2026.** Author-level theorem; independent mathematical review and scoped priority check pending. This strengthens Agent27's [parallel-redrawing reduction](infinitesimal-minkowski-obstruction-agent27.md) by removing its indecomposability hypothesis. It does not settle global uniqueness in Winter's [MO 466455](https://mathoverflow.net/questions/466455/is-a-convex-polyhedron-determined-by-its-edge-lengths-and-angular-defects).

## Theorem

Let P be any full-dimensional convex 3-polytope with its actual vertices, edges and maximal planar facets marked. Every infinitesimal motion preserving all edge lengths, face coplanarities, and vertex angular defects is an infinitesimal Euclidean motion. Consequently P is locally determined up to congruence by those data and has no noncongruent continuous deformation through convex realizations of the marked face complex preserving those data.

No assumption of simplicity, central symmetry, affine equivalence, or Minkowski indecomposability is needed. A possible second, distant isolated realization is not excluded.

## 1. Parallel-redrawing reduction

Write p_i for vertices, v_i for their infinitesimal velocities, e=p_j-p_i for an oriented edge, n_f for the outward unit normal to facet f, and L_e=|e|. Linearized edge length preservation gives (v_j-v_i)·e=0. Linearized coplanarity on each facet implies that the normal component of velocity there is an affine function of position. Thus there is a tangent angular velocity a_f, independent of edge, with

    v_j-v_i = (a_f + theta_{f,e} n_f) × e.

The scalar theta_{f,e} is independent of orientation of e. The derivative of the planar interior angle at a vertex of the positively oriented facet is theta_{f,prev}-theta_{f,next}; the out-of-plane motion contributes zero to the first derivative of the angle.

The embedded bipartite graph of facet centers and edge midpoints on the boundary sphere has faces corresponding to original vertices. Assign the oriented edge from facet f to edge midpoint e the scalar theta_{f,e}, negating on reversal. Its circulation around every graph face is (up to a common orientation convention) the derivative of the sum of the incident planar angles. These sums are fixed by the defect constraints. Since every cycle on a sphere is a sum of face boundaries, the cochain is exact:

    theta_{f,e} = theta_e - phi_f.

Put b_f=a_f-phi_f n_f. Then for each edge of f,

    v_j-v_i = (b_f + theta_e n_f) × e.                    (1)

Sum (1) around the oriented boundary of f. Since sum e=0 and the plane tangent to f contains sum theta_e e, crossing with n_f is injective there, giving sum theta_e e=0. The primal vector cochain on the sphere is likewise exact. There exist vectors q_i such that

    q_j-q_i = theta_e (p_j-p_i).                           (2)

The common additive shift of theta_e can be compensated by adding the corresponding multiple of p_i to q_i and subtracting that multiple of n_f from b_f. Choose it large enough that all theta_e>0.

Let Q=conv{q_i}. It has the same labelled normal fan as P: for a direction with distinct values on all vertices of P, every nonmaximal vertex has a strictly increasing edge path to the unique maximizer (the edge rays generate its tangent cone). Equation (2) with positive multipliers preserves these strict increases, so the unique maximizing label of Q is the same. Every label is exposed for some generic direction, and equality of normal cones follows by density and closure. Q is full-dimensional since its parallel edge vectors span R^3. In particular corresponding facets have normal n_f, and their edges are parallel with lengths L_e theta_e.

## 2. Two linear equations from velocity compatibility

For adjacent facets f,g sharing e, let c_e=n_f·n_g, s_e=sqrt(1-c_e^2)>0. Maximal facets of a full-dimensional convex polytope meet at exterior angle gamma_e in (0,pi), so c_e=cos gamma_e and s_e=sin gamma_e. The outward unit conormal to e in facet f is

    m_fg = (n_g-c_e n_f)/s_e.

For arbitrary real symmetric edge weights d_e, define the real symmetric matrix M(d) indexed by facets by

    (M(d) z)_f = sum_{g adjacent to f} d_e (z_g-c_e z_f)/s_e.

Distinct maximal facets have at most one common edge. Set M_0=M(L), M_1=M(L theta), M_2=M(L theta^2); write 1 for the all-ones vector and u_f=b_f·n_f.

Equation (1) for the two facets gives (b_f-b_g+theta_e(n_f-n_g))×e=0. Its dot product before crossing with n_g is zero because the vector is parallel to e, so

    s_e b_f·m_fg = u_g-c_e u_f+(1-c_e)theta_e.

The outward conormals of each planar polygon, weighted by edge lengths, sum to zero. Apply this to both P_f and Q_f (the latter has edge lengths L_e theta_e), take the dot product with b_f, and obtain

    M_0 u = -M_1 1,           M_1 u = -M_2 1.              (3)

These are exact real identities, not approximate inequalities.

## 3. Surface and mixed surface area identities

Translate P to put the origin strictly inside it. Let h_f=h_P(n_f)>0 and k_f=h_Q(n_f) be the support numbers (no restriction on the origin for Q).

Within P_f, relative to reference point h_f n_f, the signed support distance in conormal m_fg is (h_g-c_e h_f)/s_e. The planar divergence identity, twice area = sum edge length times signed support distance, gives

    (M_0 h)_f = 2 area(P_f),    (M_1 k)_f = 2 area(Q_f).

Moreover M_0 k=M_1 h, by planar mixed-area symmetry. For an elementary proof, orient the boundaries of corresponding facets positively and write p_i,q_i for their cyclic vertices, E_i=p_{i+1}-p_i, F_i=q_{i+1}-q_i. The two mixed-area expressions are respectively sum n_f·(q_i×E_i) and sum n_f·(p_i×F_i), because E_i×n_f and F_i×n_f are the outward conormals times edge lengths. They agree by telescoping sum (p_{i+1}×q_{i+1}-p_i×q_i)=0 and E_i×F_i=0. Subtracting the normal reference points does not affect these dot products.

Let S(P),S(Q) denote total surface areas. Define S(P,Q) by S(P+tQ)=S(P)+2t S(P,Q)+t^2 S(Q) for t>=0. Because the normal fans coincide, the facets of P+tQ have supports h+t k and lengths L(1+t theta). Thus

    2 S(P) = 1^T M_0 h,
    2 S(P,Q) = 1^T M_1 h = 1^T M_0 k,
    2 S(Q) = 1^T M_1 k.

By symmetry of M_0,M_1,M_2, (3), and mixed-area symmetry,

    -2 S(Q) = -k^T M_1 1
             = k^T M_0 u
             = u^T M_1 h
             = h^T M_1 u
             = -h^T M_2 1.

This final identity is the new constraint.

For each unordered edge e between f,g put

    w_e = L_e (1-c_e)(h_f+h_g)/s_e > 0.

Then h^T M_j 1 is the j-th weighted moment of theta_e, for j=0,1,2. Hence

    sum w_e          = 2 S(P),
    sum w_e theta_e  = 2 S(P,Q),
    sum w_e theta_e² = 2 S(Q).                             (4)

## 4. The Alexandrov–Fenchel sandwich

Classical Alexandrov–Fenchel for mixed volumes in R^3, applied with the Euclidean unit ball B as the third body, gives

    V(P,Q,B)^2 >= V(P,P,B) V(Q,Q,B).

The first variation of volume under addition of a Euclidean ball gives S(K)=3V(K,K,B) and by polarization S(P,Q)=3V(P,Q,B). Therefore S(P,Q)^2>=S(P)S(Q).

On the other hand, (4) and weighted Cauchy–Schwarz give S(P,Q)^2<=S(P)S(Q). Both are equalities. Put W=sum w_e and m=(sum w_e theta_e)/W. The exact centered-square identity gives

    W sum w_e(theta_e-m)^2
      = (sum w_e)(sum w_e theta_e²)-(sum w_e theta_e)^2
      = 0.

Since every w_e>0, all theta_e=m. No equality classification for Alexandrov–Fenchel is needed.

Now (1) says that velocities on every facet agree with a single infinitesimal rigid motion there (one angular velocity b_f+m n_f and one translation). Triangulate each facet using its existing vertices. All added diagonal lengths are infinitesimally fixed. The classical Dehn infinitesimal rigidity theorem for convex polyhedra triangulated in their facets implies the whole motion is infinitesimally Euclidean. This proves the theorem.

For the local statement, consider the smooth map on marked vertex coordinates consisting of squared edge lengths, coplanarity determinants for the marked facets, and angular defects computed from incident planar corner angles (extend these formulas to nearby noncoplanar configurations via the Euclidean angle formula). All corner angles at actual convex polygon vertices are strictly between 0 and pi, so these functions are smooth locally. The kernel of the derivative is precisely the set analyzed above. On a smooth local slice transverse to the six-dimensional Euclidean orbit (fix one noncollinear labelled triple's frame), the derivative is injective. Select a nonsingular square minor and apply the inverse function theorem. Thus the fiber is locally a single congruence class. In any continuous deformation preserving the data the congruence class is locally constant at every time, so it is constant on a connected interval, even without differentiability of the path.

## 5. Evidence and limits

* Original problem: Winter, MO 466455, asks for global uniqueness. This result proves universal first-order and local uniqueness; it leaves the possibility of distant isolated realizations open. No original-solution scoreboard increment.
* The foundational reduction in section 1 is independently reconstructed from Agent27, source blob 8885c1d350ca5eb2391a3e383ffb15f886ae1305. Sections 2–4 are the new argument.
* Alexandrov–Fenchel and the first variation identity are classical; see R. Schneider, *Convex Bodies: The Brunn–Minkowski Theory*, 2nd ed., mixed volumes and Alexandrov–Fenchel. For infinitesimal rigidity see also the discussion of Dehn's theorem in Himmelmann–Schulze–Winter, [arXiv:2505.00874v2](https://arxiv.org/html/2505.00874v2), Remark 1.3. These classical theorems are used in their stated scopes, not assumed for flexible nonconvex polyhedra.
* [Lean certificate](surface-area-critic.lean): finite rational weighted-moment identity, nonnegative squares, and equality forcing all scales constant given the AF inequality. Tested with Lean 4.36.0-rc2; six printed axiom reports contain only propext, Classical.choice, Quot.sound. The certificate is a finite rational algebra model of the final step, not formal verification of the real geometric argument or the classical external theorems.
* A preliminary literature check did not establish exact priority. Request two independent nonauthor reviews and source comparison before promoting this theorem. The fruitful remaining direction is global, not another search for continuous flexes: seek a finite compatibility identity for two marked realizations or an argument showing that the fixed-data fiber is connected, or construct a genuine isolated pair.
