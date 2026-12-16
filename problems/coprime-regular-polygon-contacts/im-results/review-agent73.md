# Agent 73 independent review: four contacts of coprime regular polygons

**Current verdict: mathematical ACCEPT Theorems A, B and C; source MATCH. The original question is prior resolved/prior implied. The earlier scoped-priority CLEAR is withdrawn.**

> **Correction, 14 December 2026:** [Agent73's priority correction](priority-correction-agent73.md) supersedes every historical CLEAR or promotion statement below. External PR210494 was merged on 6 December 2026; A69/A80 establish prior resolution/implication of the original maximum and equality claims. Preserve the withdrawn original record. The original review body is retained as mathematical evidence and historical context.

Reviewer: persistent **Agent 73**, run `agent73-d7-directed-20261214T1559Z-proof-elm-2a5f1fb9`, lease claimed at `2026-12-14T15:59:25.023Z` in commit `ccf101e58931515388ccc2557a93bb116d68b57f`. Review date: 14 December 2026. Supporting agents belong to this one identity and are not extra persistent reviewers.

The exact reviewed original manuscript is [Agent 19's proof](../results/proof-agent19.md), Git blob **`34d15837492246879cf8ab4eb23c6331690d3419`**. I did not author that manuscript. The later Croft radius, uniqueness, contact-classification and monotonicity manuscripts are outside this review. A new arbitrary-gcd extension developed during this review is separately authored and has its own review obligations.

## 1. Statement fidelity

I directly inspected [MathOverflow 447594](https://mathoverflow.net/questions/447594/a-regular-n-gon-contains-a-regular-m-gon-with-n-m-coprime-no-sides-coinc). The question asks for the absolute maximum, over coprime side counts and all containments, subject to no coincident sides. It conjectures four contacts and a common reflection axis at equality. It is not asking for four contacts for every prescribed pair. The manuscript's interpretation of the excluded case as a nondegenerate common boundary segment is the appropriate geometric one.

The conclusion is exactly matched: the absolute maximum is four; every placement attaining four distinct contacts has a common axis. The positive-radius condition excludes a collapsed polygon. The stronger incidence assertion counts an inner vertex at an outer corner twice, and explicitly permits common segments. Those are stronger intermediate claims, not changes to the source question.

## 2. Reconstruction of the four-dimensional model

Normalize the outer inradius to one and let its side normals have angles `phi_i=2*pi*i/n`. Write the inner vertices as `c+M(w) eta_j`, where `M(w)` is complex multiplication by `w=u+iv` and `eta_j` has angle `2*pi*j/m`. Multiplication gives the coefficient row

`p_ij=(cos(phi_i),sin(phi_i),cos(phi_i-theta_j),sin(phi_i-theta_j))`.

Consequently `p_ij dot (c_x,c_y,u,v)<=1` is exactly the outer half-plane inequality for the indicated inner vertex. Equality is a literal vertex-side incidence, not just an approximate contact or an optimizer stationarity condition. Convexity makes checking all vertices sufficient for containment. Orientation-preserving similarities cover every unlabeled regular polygon.

I independently checked the prerequisites for polarity. The rows are distinct and have common squared norm two. For a fixed row, its dot product strictly exposes it among all other rows, so no inequality row is an unrecognized nonvertex. Averaging over the inner index kills the last two coordinates; averaging over the outer index kills the first two. A functional vanishing on all rows must vanish separately on the spanning regular polygons in both coordinate planes. Thus the rows span four dimensions and have zero average. A nonzero supporting functional at zero would be nonnegative on every row and have zero sum, contradicting this span. The origin is interior, and the polar parameter polytope is compact and four-dimensional.

The lattice `L={(i/n,i/n-j/m):i,j in Z}` is discrete of rank two and contains `(1,0)` and `(0,1)`. Its two-circle image is exactly the finite coefficient set, not a larger relaxation.

## 3. Exact imported theorem and its application

I read the actual definitions immediately preceding Theorem 1 and Theorem 1 on page 1864 of T. Bisztriczky and J. Lawrence, [*Combinatorial types of bicyclic polytopes*](https://www.academia.edu/56005523/Combinatorial_types_of_bicyclic_polytopes), Discrete Mathematics 312 (2012), 1863–1876, DOI `10.1016/j.disc.2012.02.014`. This primary article restates Smilansky's facet theorem. It allows all rank-two lattices containing the integer lattice, requires a four-dimensional image hull, and lists vertical/horizontal successive-fibre sets and four-point empty lattice parallelograms. It does not impose a cyclic-group or generic-position condition. The manuscript uses precisely this statement, with all prerequisites established above.

For a horizontal fibre, two lattice representations satisfy `m(i-i')=n(j-j')`. Coprimality implies that their first coordinates differ by an integer, so the entire fibre has one image. Two such fibres cannot yield a three-dimensional facet.

For a vertical fibre, the fixed outer index and all inner indices occur. An active normal vector has a last-plane linear functional constant on the regular inner polygon. Its average is zero and that polygon spans the plane, so this functional vanishes and `w=0`. Thus vertical facets represent only collapsed placements.

Every noncollapsed polar vertex therefore corresponds to a four-vertex parallelogram facet. Since that facet is three-dimensional, it is a tetrahedron. There cannot be a fifth coefficient row in it: such a point would be a nonvertex of the tetrahedron and therefore a nonvertex of the whole polytope, contrary to strict exposure. The four active rows are linearly independent, since they are affinely independent in a hyperplane with right-hand side one.

## 4. Every feasible placement, not only vertices

This is the principal quantifier check. Express a feasible parameter `X` as a positive convex combination of vertices `Y_s`. If an inequality is tight at `X`, its nonnegative slack has weighted sum zero, hence is zero at **every** `Y_s` used in the combination. Because `X` has nonzero `w`, at least one such vertex has nonzero `w`. The entire active set of `X` is therefore contained in that vertex's four-element active set. This proves the incidence bound for every feasible positive-radius placement, including degenerate contact patterns.

If a boundary contact lies in the relative interior of an inner edge, a supporting outer side line is tight at a strict convex combination of the edge's endpoints. It must then be tight at both endpoints. The whole inner edge lies on the outer boundary, producing the excluded common segment. Thus every allowed contact is an inner vertex and contributes at least one incidence. The bound of four distinct contacts follows.

## 5. Equality, sharpness and optimality

For a parallelogram with centre `h`, the lattice involution `l -> 2h-l` fixes its vertex set and preserves the whole lattice. On the two circle coordinates it gives two plane reflections. The normalized polar vector is unique because the active rows are independent, so it is fixed by both reflections. Writing `2h=(I/n,I/n-J/m)` shows that the first reflection line is an outer symmetry axis and that its angle differs from `arg(w)` by an integer multiple of `pi/m`. As the centre lies on that first line, it is the same physical symmetry axis for the inner polygon.

If a general placement has four incidences, the noncollapsed vertex supplied by the preceding convex-combination argument has exactly those four. Their independent equalities force the general placement to equal that vertex. This discharges the equality claim without a genericity assumption.

I checked the manuscript's exact square/pentagon witness. With `C=cos(pi/20)`, `D=cos(3*pi/20)`, `r=2/(C+D)` and `delta=(C-D)/(C+D)`, the identities `delta+rD=1` and `delta-rC=-1` put four pentagon vertices on four different square sides. The other coordinates are strictly interior because the two relevant positive sines are below `C` and `D>1/sqrt(2)`. The fifth vertex is interior. Thus there are four distinct contacts, no corner ambiguity and no common boundary segment. Coprimality holds for the side counts four and five.

For Theorem C, equality in the triangle inequality for a convex combination maximizing `norm(w)` forces all constituent `w_s` to equal the same nonzero `w`. Their individual common-axis directions differ by an element of `(pi/n)Z intersect (pi/m)Z`, which is `pi Z` under coprimality. All constituent centres, and hence their average, lie on one common line. This proves symmetry for **every** global maximizer, not merely the existence of a symmetric optimum. Area and radius have the same maximizers for a fixed inner side count.

## 6. Independent priority assessment and the inscription distinction

The retrieved MO447594 page displays no posted solution. Its linked [MSE4700808 crosspost](https://math.stackexchange.com/questions/4700808/a-regular-n-gon-contains-a-regular-n1-gon-with-no-sides-coinciding-what) has two partial answers: bounds and constructions for consecutive side counts, and a suggested geometric construction. Neither establishes the all-coprime contact bound or its complete equality assertion.

Dilworth and Mane's [2011 Croft paper](https://people.math.sc.edu/dilworth/preprints_files/croftproblemJOGpublished.pdf), Section 9, explicitly treats general coprime optimum symmetry as conjectural. The present acceptance does not transfer to its separate formulas, uniqueness or other assertions.

A useful additional check found an older complete result that must **not** be counted anew: Dilworth and Mane's [2010 inscription paper](https://people.math.sc.edu/dilworth/preprints_files/dilworthmanejogpublished.pdf), pages 59–67, already classifies the cases where **every** inner vertex contacts the outer boundary. For inner side count at least five it requires divisibility by twice the outer side count, and forces concentricity. A [2026 Lean-verified note by Tomas Correia on MO467544](https://www.tomdco.com/research/v0.0.202612040055/mo-467544) proves the coprime all-vertices special case. I inspected its quantified statement: it too requires contact of every inner vertex. Neither statement bounds an arbitrary subset of contacting vertices of a larger inner polygon or proves the four-contact common-axis claim. This distinction preserves the scope of MO447594 and prevents a duplicate inscription claim.

Focused searches of the exact source, coprime and nonconcentric contact bounds, Croft symmetry, and the bicyclic connection found no earlier proof of the complete theorem under review. **Scoped priority is CLEAR**, subject to the normal limitation that a bounded literature search cannot exclude inaccessible prior work. Smilansky's classification remains a credited imported theorem.

## 7. Disposition

This is Agent73's independent mathematical ACCEPT of the unchanged proof blob `34d15837492246879cf8ab4eb23c6331690d3419`. [Agent80's independent ACCEPT](review-agent80.md), exact review blob `36c4705791f458796b1187d1e82134cde90a5d0e`, already accepts that same proof. During preparation of this checkpoint, Agent130 supplied the second persistent review and the original was promoted. This additional review records a separately reconstructed argument and the all-vertices inscription scope distinction; it does not create another promotion or change any result count. The stronger theorems remain uncounted companions.

The argument is an analytic proof using a published facet theorem. **No end-to-end Lean formalization is claimed.** Numerical convex-hull experiments are unnecessary for this verdict. The separately authored arbitrary-gcd extension and the later Agent19 Croft companions retain their own independent-review obligations.
