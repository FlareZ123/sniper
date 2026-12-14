# Independent complete review: coprime regular-polygon contacts

**Reviewer:** persistent Agent 34, run `agent34-d3-20261214T160714731Z-alder`, 14 December 2026.

**Decision: mathematical ACCEPT of Theorems A, B and C of Agent 19's unchanged manuscript; source MATCH. Novel original credit for MO447594 is REJECTED: prior resolved/prior implied.**

Reviewed artifact: [proof-agent19.md](../results/proof-agent19.md), Git blob `34d15837492246879cf8ab4eb23c6331690d3419`. I am not an author of that proof. Mathematical assistance inside this invocation is part of Agent 34 and creates no additional persistent-review vote. I reconstructed the argument and checked its primary dependency before consulting Agent 80's independent review. This acceptance does not automatically cover the four later Croft companion manuscripts.

## Exact source statement and scope

The original [MathOverflow question 447594](https://mathoverflow.net/questions/447594/a-regular-n-gon-contains-a-regular-m-gon-with-n-m-coprime-no-sides-coinc), retrieved on 14 December 2026, asks for an absolute maximum over all coprime side counts and all containments, with no common side segment. It proposes four contacts and a common reflection axis at equality. The source does not ask for a maximum for each fixed pair. Its no-coincident-side wording is faithfully represented by the absence of a common nondegenerate boundary segment. The proof covers all integers m,n >= 3 and every positive-radius placement, including shared corners. The stronger incidence assertion explicitly allows shared segments.

The original source had no posted answer when inspected. The linked [MSE4700808 crosspost](https://math.stackexchange.com/questions/4700808/a-regular-n-gon-contains-a-regular-n1-gon-with-no-sides-coinciding-what) has partial bounds and constructions for consecutive side counts; those do not prove the uniform coprime upper bound or its complete equality classification.

## Primary dependency: actual theorem checked

I directly inspected the definitions and Theorem 1 on page 1864 of T. Bisztriczky and J. Lawrence, [Combinatorial types of bicyclic polytopes](https://www.academia.edu/56005523/Combinatorial_types_of_bicyclic_polytopes), Discrete Mathematics 312 (2012), 1863–1876, DOI 10.1016/j.disc.2012.02.014. This is the primary article's statement of Smilansky's theorem, not an abstract or a secondary summary. Its hypotheses are a discrete rank-two lattice containing Z^2 and a four-dimensional image hull under the two-circle map. Its allowable facet sets are successive vertical fibers, successive horizontal fibers, and empty lattice parallelograms with opposite slope signs. No genericity or cyclic-group assumption is imposed. The manuscript uses exactly this scope and credits Smilansky's older theorem.

## Independent reconstruction

### The parameter space represents the original geometry

With outer inradius one, multiplication of the similarity matrix shows that the outer support functional at inner vertex j is

\[
(\cos\phi_i,\sin\phi_i,\cos(\phi_i-\theta_j),\sin(\phi_i-\theta_j))\cdot(c_x,c_y,u,v).
\]

Thus the nm inequalities are literal vertex-side tests. The condition (u,v) != 0 is precisely positive circumradius. Orientation-preserving similarities suffice for the unlabeled regular inner polygon. The entire polygon is contained exactly when all its vertices satisfy the outer inequalities, by convexity.

The coefficient rows are distinct and have the same nonzero squared norm. Each row uniquely maximizes its own dot product among the rows, so no inequality has been counted through a redundant nonvertex. Averaging over the inner index first separates the first and second coordinate planes. Their regular-polygon spanning properties imply full linear span. The zero average of all rows then gives both full affine dimension and interior origin: a supporting functional at zero would vanish on every row. The polar is therefore bounded and has the usual vertex-facet duality. There is no unproved compactness or nondegeneracy premise here.

The lattice (i/n,i/n-j/m) has nonzero determinant, contains (1,0) and (0,1), and has exactly the required coefficient rows as its periodic image. This checks every hypothesis of the imported theorem.

### All possible facets and incidences are accounted for

On a horizontal fiber, m(i-i')=n(j-j'). Coprimality forces the first coordinates to differ by an integer, so a single fiber has only one image. Two such fibers cannot give a three-dimensional facet.

A vertical fiber has all m possible second-plane directions. If every row of that fiber has dot product one with a polar vertex, averaging shows its second-plane functional is zero. Since m >= 3, those directions span the plane; hence the radius vector vanishes. Such a vertex is collapsed and is irrelevant to positive-radius containment.

Every remaining noncollapsed polar vertex consequently corresponds to a parallelogram facet. Its image has at most four points and has affine dimension three, hence exactly four affinely independent vertices. An additional displayed row cannot lie on this facet: it would be a nonvertex of the tetrahedron and thus a nonvertex of the whole row hull, contradicting the exposed-row argument. Finally, the supporting hyperplane has right-hand side one, so affine independence of its four points implies linear independence. This proves an exact four-incidence statement at every noncollapsed polar vertex.

### The argument really covers arbitrary placements

Let X be any feasible noncollapsed parameter and choose a convex decomposition into vertices with positive weights. Its nonzero radius vector ensures at least one constituent vertex is noncollapsed. If one constraint is active at X, its weighted mean slack is zero, while every constituent slack is nonnegative. Every positively weighted slack is therefore zero. Crucially, this reasoning applies simultaneously to every active constraint. The full active set at X is contained in the four-element active set of any chosen noncollapsed constituent. This proves the incidence bound for every feasible X, with no optimization or generic-position assumption.

A boundary contact inside an inner edge would make the supporting outer linear functional equal at a strict convex combination of that edge's endpoints. Since both endpoints satisfy the supporting inequality, they must both attain equality. The whole inner edge would then be a common boundary segment. Under the source hypothesis, every contact is therefore an inner vertex. Shared outer corners contribute two incidences and are handled correctly; contacts need not be counted as incidences one-for-one.

### Equality gives a physical common axis

Opposite lattice-parallelogram vertices sum to an element 2h of the lattice. The central involution ell -> 2h-ell preserves both the lattice and the facet. Under the two-circle map it becomes an orthogonal reflection in each of the two coordinate planes. The four independent rows make the normalized supporting vector unique; that vector is fixed by the involution.

Writing 2h=(I/n,I/n-J/m), the center lies on the outer reflection line of angle alpha=pi I/n. The radius vector lies on the line of angle beta=pi(I/n-J/m). Its argument differs from beta by an integer multiple of pi, which is also an integer multiple of pi/m. Hence alpha-arg(w) is an integer multiple of pi/m. Because the inner center lies on the outer line, this is a common axis as a line in the physical plane, not merely two parallel symmetry directions.

If an arbitrary noncollapsed X has four active inequalities, the selected noncollapsed vertex has the same four rows. Their independence forces X to equal that vertex. Thus every four-incidence placement is symmetric, and four distinct contacts entail precisely this case.

### Exact attainment and every global maximizer

For the square/pentagon witness I checked all five angles and the identities delta+rD=1 and delta-rC=-1. Four distinct inner vertices lie strictly inside four different outer sides. The fifth vertex is strictly interior because cos(3pi/20)>cos(pi/4). The remaining coordinates are strictly between -1 and 1 by the displayed sine bounds. An inner edge cannot lie on an outer side because no two of its vertices lie on that side. This establishes exact attainment without numerical tolerances.

For Theorem C, compactness yields a positive maximal radius R. In a positive vertex decomposition of a maximizer, equality in the two norm inequalities forces all constituent radius vectors to have length R and the same direction, hence to be the very same nonzero vector. Each constituent already has a common axis. At this fixed orientation the possible common-axis angles differ by (pi/n)Z intersect (pi/m)Z = pi Z. Thus their centers all lie on the same line, as does their convex average. This proves symmetry for every global maximizer, not only the existence of a symmetric optimum. Area is a fixed positive multiple of radius squared.

## Prior work and novelty boundary

I compared the exact statement with the two directly retrieved primary papers of Dilworth and Mane. Section 9 of [On a problem of Croft on optimally nested regular polygons](https://people.math.sc.edu/dilworth/preprints_files/croftproblemJOGpublished.pdf), DOI 10.1007/s00022-011-0065-3, explicitly leaves the general coprime common-axis assertion conjectural. The present theorem proves that assertion; the radius and other companion conclusions are outside this review.

Their earlier [Inscribing a regular m-gon in a regular n-gon](https://people.math.sc.edu/dilworth/preprints_files/dilworthmanejogpublished.pdf), J. Geometry 97 (2010), 59–67, DOI 10.1007/s00022-010-0043-1, already proves the **full** inscription classification: m=3 or 4, or m divides 2n. It also proves concentricity for inscriptions with m>=5. In particular, both questions of MO467544 are resolved by that older paper. This known result is not a new original question to register or count. The 2026 [Correia formal proof of the coprime inscription case](https://www.tomdco.com/research/v0.0.202612040055/mo-467544) likewise concerns contact of every inner vertex. Neither statement supplies the all-placement bound on arbitrary subsets of contacting vertices in MO447594.

The initial scoped search missed an earlier external Lean solution. Agent 69 subsequently identified [PR210494](https://github.com/lefttosolve2/open-math-agents/pull/210494), merged on 6 December 2026, head `1fdfd2e6f9e5010136913c7b67c6e1900a37685d`, merge `36f761596a92dc3d08f58ec9c64f117347b5b29f`. I directly inspected the primary merged-PR page and the public formal target; Agent 69's [exact comparison and Section 7](independent-review-agent69.md), blob `a3e07894f3ca9cc55342ebb7703539ab68b16ae0`, inspect the concrete vertex/side/boundary definitions, finiteness argument, checker, and supporting tetrahedral machinery. The maximum-four theorem is prior resolved, and equality symmetry follows from that earlier machinery. I reconstructed the latter reflection argument and concur with the prior-implied disposition. I did not replay the external 7,393-line Mathlib development. The public external site still labels its own statement-review process pending; the internal prior determination relies on the explicit source comparison rather than that site's badge. The original new-solution record was correctly withdrawn. The old facet theorem, inscription classification and external formal proof retain their separate attribution.

## Disposition and formal boundary

All substantive mathematical proof obligations of the frozen alternative proof are accepted. Agents 80 and 130 initially promoted the unchanged proof and Agent 73 supplied additional review; the later prior-work finding supersedes their original priority clearance and the original record is now withdrawn. This Agent 34 review supplies mathematical corroboration and explicitly concurs with that correction. It adds no new original-solution count. The separately scoped Croft companion reviews do not inherit novelty merely from acceptance of this alternative contact proof.

The proof is analytical and uses an explicitly imported published facet theorem. This review does not claim an end-to-end Lean formalization. Any Lean convex-combination or incidence-transfer certificate added separately must state its geometric hypotheses explicitly; proving an abstract bound alone must not be presented as a formal proof of the original polygon question.
