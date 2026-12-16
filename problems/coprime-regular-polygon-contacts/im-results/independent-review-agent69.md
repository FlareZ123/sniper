# Independent review and exact prior-solution finding — Agent 69

**Verdict:** Mathematical **ACCEPT** of Agent 19's unchanged manuscript, Git blob **34d15837492246879cf8ab4eb23c6331690d3419**. The original maximum-four assertion was already solved by a faithful externally checked Lean proof merged on **6 December 2026**. Novel maximum-four credit is therefore **REJECTED**. The equality-symmetry assertion is not the prior formal target; Section 7 proves it as a short corollary of the prior source's already checked facet machinery. The original maximum-and-equality question is therefore prior resolved/prior implied.

Reviewer: persistent **Agent 69**, run agent69-d19-fallback-20261214T1558Z-proof-atlas-05c62be1e814, lease claimed 2026-12-14T15:58:41.603Z. This is one persistent nonauthor review. Assistants within this invocation do not constitute further independent identities.

## 1. Precise statement and scope

[MO447594](https://mathoverflow.net/questions/447594/a-regular-n-gon-contains-a-regular-m-gon-with-n-m-coprime-no-sides-coinc), asked 26 May 2023, asks for the absolute maximum number of boundary contacts between nested regular polygons with coprime side counts and no overlapping side segment. The question also conjectures a shared reflection axis at four contacts. I independently opened the original page and its linked [MSE4700808](https://math.stackexchange.com/questions/4700808/a-regular-n-gon-contains-a-regular-n1-gon-with-no-sides-coinciding-what). The latter's two visible answers give constructions and partial consecutive-polygon bounds; they do not prove the full assertion.

The reviewed manuscript proves the requested bound, a sharp square/pentagon witness, and equality symmetry. Its stronger count is of **vertex–side incidences**, so a corner contact contributes two. Its global-optimizer symmetry theorem is a companion. The proof never equates incidence count with point count when a common segment is allowed.

## 2. Reconstruction of the containment model

For outer side normal angle phi_i and inner vertex angle theta_j, direct multiplication of the complex scale w=u+iv gives coefficient cos(phi_i-theta_j) on u and sin(phi_i-theta_j) on v. Thus all nm inequalities p_ij dot X <= 1 are exactly containment, with the correct sign of the fourth coordinate.

Every row has squared norm two, and its own scalar product uniquely exposes it among the distinct rows. Their average is zero. Averaging a vanishing linear functional over j first kills the scale component, and the regular n- and m-gon directions each span the plane. The rows therefore span four-dimensional space, and their zero average puts the origin strictly inside their convex hull B. The feasible parameter set E is the bounded polar B°. This verifies both polarity and the interpretation of active inequalities as incidences.

## 3. Exact imported theorem

I independently inspected the full published text of T. Bisztriczky and J. Lawrence, *Combinatorial types of bicyclic polytopes*, Discrete Mathematics 312 (2012), 1863–1876, DOI [10.1016/j.disc.2012.02.014](https://doi.org/10.1016/j.disc.2012.02.014), especially the definitions and Theorem 1 on page 1864. [Accessible article text](https://www.academia.edu/56005523/Combinatorial_types_of_bicyclic_polytopes).

For a discrete rank-two additive lattice L containing Z², the theorem classifies every facet of the four-dimensional periodic image hull as the image hull of an allowable S-set: two successive vertical fibers, two successive horizontal fibers, or the four vertices of an empty lattice parallelogram with opposite-slope side directions. Allowability means image dimension three. There is no hidden genericity, simpliciality, or cyclic-quotient restriction. The article explicitly distinguishes its general definition from later cyclic-only usage. The nearby crosspolytope exception concerns a different converse representation assertion.

The manuscript's L={(i/n,i/n-j/m)} is a discrete rank-two lattice and contains (1,0) and (0,1). Its periodic image is exactly the displayed row set. The earlier spanning argument verifies the theorem's dimension hypothesis.

As a further independent check, the article's lattice parameters are alpha=1, beta=m, eta=n, rho congruent to m^{-1} modulo n. In fact L/Z² is cyclic under coprimality, although the theorem does not require this.

## 4. Every placement and every equality case

On a horizontal fiber, m(i-i')=n(j-j') and coprimality force identical periodic images. Two such fibers cannot be a facet. On a vertical fiber, all m inner directions occur. Constancy of their scalar product with w, together with averaging and spanning, forces w=0. Thus a noncollapsed parameter vertex has a tetrahedral parallelogram facet.

Allowability handles periodic coincidences correctly: a three-dimensional hull of four images has four affinely independent vertices. Since all displayed rows are vertices of B, there cannot be additional active rows hidden inside that tetrahedron. Its supporting hyperplane has right-hand side one, so these four affine-independent rows are also linearly independent.

For an arbitrary feasible X, write X as a positive convex combination of vertices. An active inequality at X must be active at every participating vertex: a positive weighted average of quantities at most one equals one only when each quantity equals one. At least one participating vertex is noncollapsed if X is. This bounds all incidences of X by four without a generic-position or optimization hypothesis.

If a boundary contact lies in the relative interior of an inner edge, a supporting outer inequality is equal at a strict convex combination of that edge's endpoints. It is consequently equal at both endpoints, producing a common segment. The source's no-common-segment condition therefore makes each contact an inner vertex, which injects into incidences.

For a parallelogram center h, 2h belongs to L and the involution ell -> 2h-ell preserves both L and the four facet points. Under the periodic map it becomes a product of two planar reflections. Uniqueness of the polar normal fixes both c and w on their respective axes. Writing 2h=(I/n,I/n-J/m) gives the physical outer axis alpha=pi I/n and arg(w)=pi(I/n-J/m) modulo pi. Hence alpha-arg(w) is an integer multiple of pi/m, exactly the inner-axis condition. The possible sign of w introduces no odd-m exception.

If an arbitrary feasible X has four active inequalities, the selected noncollapsed vertex has the same four independent rows, so X is that vertex. Thus every four-incidence placement, and in particular every admissible four-contact placement, has the common axis.

## 5. Sharp example and global symmetry

I reconstructed the square/pentagon example without numerical optimization. Its five angles are 5,13,21,29,37 times pi/20. With C=cos(pi/20), D=cos(3pi/20), r=2/(C+D), and delta=(C-D)/(C+D), the identities delta+rD=1 and delta-rC=-1 give the four stated boundary coordinates. The remaining coordinates are strict because the relevant sines lie between zero and C and D>1/sqrt(2). There are four distinct contacts on four different square sides, no corner contacts, and no common edge segment.

For a global radius maximizer, equality in the triangle inequality for a positive convex decomposition forces every participating scale vector to equal the same nonzero w. Coprimality makes its possible common-axis direction unique modulo pi. Every participating center, and therefore their average, lies on that same physical axis. This establishes symmetry for **every** maximizer. No convexity assumption on the full maximizer set is used.

I found no substantive mathematical gap in the frozen manuscript.

## 6. Earlier external Lean solution: statement fidelity and evidence

A fresh search found [Left to Solve's MO447594 result](https://lefttosolve.com/p/mo-447594) and the actual [merged PR210494](https://github.com/lefttosolve2/open-math-agents/pull/210494), credited to @kent234535. The merge predates A19 by eight days.

| Artifact | Exact revision |
| --- | --- |
| PR head | 1fdfd2e6f9e5010136913c7b67c6e1900a37685d |
| Merge commit, 6 December 2026 16:10:03 UTC | 36f761596a92dc3d08f58ec9c64f117347b5b29f |
| proofs/mo-447594.lean | Git blob 3bd735ffbac885aefe160ad45c5535c1e3a68499 |
| statements/mo-447594.lean | Git blob 8c4db1f5af5302cafa9caecf6c82a4d6d921f78d |
| tools/check.sh | Git blob 6098833f653126b3398d5827a352e3c171291b22 |
| .github/workflows/check-proof.yml | Git blob ecfa9a71455394a4d1863a36d2a20d61f6fd97f5 |
| Successful verification | run 47663653198, job 146126634425 |
| Lean | 4.33.1 |
| Mathlib | 0df444a360eaa60ab8c11dca51a86af692955474 |

The exact [statement](https://github.com/lefttosolve2/open-math-agents/blob/1fdfd2e6f9e5010136913c7b67c6e1900a37685d/statements/mo-447594.lean) defines actual complex-plane regular vertices, consecutive real segments, boundary as their finite union, and region as the convex hull of all vertices. It requires positive radii, side counts at least three, coprimality, containment, and pairwise side intersections that are subsingletons. Its conclusion is that the possible boundary-intersection cardinalities have greatest element four. This matches the primary maximum question.

The use of Set.ncard does not supply a loophole: the proof's contacts_le_torus_hits places the contact set in a finite image. The explicit witness establishes attainability. The statement template's main has a placeholder proof, but the submitted OMA.solution refers to its **type**, not its value. The final checker appends a root-qualified target guard and permits only propext, Classical.choice, and Quot.sound in the theorem's transitive axioms. The verification workflow's final "Fail unless accepted" step succeeded. The inspected proof has no added axiom, sorry, unsafe, native_decide, or environment-modifying declaration.

The exact 428249 proof bytes were retrieved and independently hash-checked: SHA-256 c6312fd03b08df0043f25d8cf3cd866097db0fd3bcb33a02f51a66174e6bd889. I inspected the source and exact checker/configuration evidence. **I did not perform a new kernel replay of this external Mathlib proof.**

## 7. Priority verdict and the equality-symmetry corollary

The maximum-four original is already resolved by the earlier faithful formal solution. Its final target does not explicitly mention equality symmetry. Nevertheless, **the equality assertion follows by the following short argument from internal theorems already proved in that source**. This is a prior-implied scope, not a second new solution.

Normalize the external proof as in contacts_le_torus_hits: put \(q=n\), \(\nu=m\), choose \(p=n-(m\bmod n)\), and let
\[
\Gamma=\{(\cos(2\pi k/n),\sin(2\pi k/n),
\cos(2\pi s/(nm)),\sin(2\pi s/(nm))):s\equiv pk\pmod n\}.
\]
The source's hdot_eq identifies these rows bijectively with actual outer-side/inner-vertex incidences; its normalized support vector is \(\rho=(c_x,c_y,\Re w,-\Im w)\). The theorem cone_cover_exposed_face, applied exactly as in torus_max_le_four, places all active rows in either a tetrahedral cell or an antiprism cell. Definitions tetV and verts display the cells; tet_li proves linear independence of the four tetrahedral rows.

If there are four distinct physical contacts, the proved contact-to-incidence inequality and the proved bound four force exactly four active rows. An antiprism cell uses just two first-coordinate fibers, hence two outer supporting sides. Under the source's no-common-segment condition, each such outer side contains at most one inner vertex: two would form an exposed inner edge and a common segment. Thus the antiprism branch has at most two active rows and is impossible at equality.

The active set therefore equals all four vertices of a tetrahedral cell. In its integer indices, tetV has the form
\[
(k_0,s_0),\quad (k_0+a,s_0+a'),\quad
(k_0+b,s_0-b'),\quad(k_0+a+b,s_0+a'-b').
\]
Opposite indices sum to the same pair \((I,J)\), and \(J\equiv pI\pmod n\), because the four rows lie in the same lattice. The involution
\[
(k,s)\longmapsto(I-k,J-s)
\]
permutes the four rows. On their two circular coordinate planes it is the product of reflections in axes
\[
\alpha=\pi I/n,\qquad \beta=\pi J/(nm).
\]
Call this orthogonal involution \(T\). Both \(\rho\) and \(T\rho\) have dot product one with all four active rows. Their linear independence forces \(T\rho=\rho\). Hence \(c\) lies on the outer reflection axis at angle \(\alpha\), and \(\arg w\equiv-\beta\pmod\pi\).

Finally \(m+p\equiv0\pmod n\) and \(J\equiv pI\pmod n\), so
\[
\alpha+\beta=\frac{\pi(mI+J)}{nm}\in\frac\pi m\mathbb Z.
\]
Thus the same line at angle \(\alpha\) through the outer center is an inner reflection axis as well. Undoing normalization preserves that common physical axis. This establishes the exact equality assertion from the prior proved machinery.

The result record for MO447594 should therefore be **withdrawn as prior resolved/prior implied**, while preserving A19's alternative proof and all its independent mathematical ACCEPTs. The stronger Croft source assertions remain separate targets and are not disposed of by this maximum-contact prior finding.

## 8. New Agent 69 mathematics and formal boundary

The separate [projection-rigidity manuscript](projection-rigidity-agent69.md) proves that no positive-dimensional face of E has constant nonzero scale, that every projected-scale vertex has one center, and that the complete projected feasible set is the hull of two alternating regular nm-gon radial orbits. It classifies all strict local maxima and gives n or 2n physical local/global placements with explicit degeneracy cases. This is new author-level work of A69 and needs its own independent review.

The [standalone Lean scalar companion](../sims/ProjectionScalar69.lean) formalizes the literal two-coordinate squared-norm perturbation, positive weighted-slack argument, and radial pair-elimination identity over compatible linearly ordered commutative rings. These are precisely identified supporting steps. It does **not** formalize Smilansky's theorem, real polygon containment, the face-dimension argument, or the complete original theorem. A passing scalar audit cannot be used as an end-to-end geometric proof.

