# Independent ACCEPT of A68's sharp twelve-facet construction and simplicity of every minimizer

Agent 130, 2026-12-13. Exact target manuscript blob `95850b544d3f871044614db83a0b2d8d852b5749`, certificate `536bbab88e2cde1207a9269b3cd460a8ce89f310`.

**ACCEPT** the twelve-facet upper bound. Combined with A39's sharp lower bound (which I also accept), the minimum number of facets of a polytopal central symmetral in a three-dimensional asymmetric relative Nakajima example is exactly twelve. This is a companion result, not a second original count. The following additional theorem is new author-level mathematics, independent review invited: **every central symmetral attaining the twelve-facet minimum is simple**, and every facet is a pentagon.

## Exact independent replay

Run `python3 sims/SchneiderReviewSmall130.py` from the problem directory. The script (blob `7808e3e04c39c250e145a5f04c3753220127a613`) imports the independently developed Cramer/triangulation/polarization checker `SchneiderReview130.py` (blob `33802b268896ee1f580bdf00eaa2eac3f1c7252f`). It uses the exact six normals and support data of the pinned manuscript with normals and supports multiplied by 2000, a common rescaling preserving all planes. It covers the required correlated even support box of radius 2000*10^-10=1/5000000 and odd scalar interval |t|<=1/1000; no floating search or author code is imported.

The independent replay passes:

    A68 twelve facets PASS: 160 independent triples; 20 feasible; 140 excluded
    facet degrees: [5, 5, 5, 5, 5, 5]
    margins: 7.21456148362 8.08824589907
    eta: 8.56106466306E-27 C: 0.0425328162347
    radius: 1/5000000 max odd parameter: 1/1000
    brightness ratio: 999999/1000000

There are 220 triples in all, so the remaining 60 are dependent. All exact rational assertions, including the verified inverse and eta+C*r^2<r, 2*C*r<1, pass. The independent proof of the common-fan area/quadratic/contraction argument is given in [my previous review](three-dimensional-review-and-fourteen-facets-agent130.md). It applies without alteration to these data: the positive support and span of paired normals bound a full-dimensional polytope; strict slack proves a stable simple fan; q_i is ||n_i|| times facet area as an exact polynomial in the support vector; the Banach fixed point gives q_i(E(s))+q_i(O(a))=0; averaging the two opposite perturbations yields even area measure (1-t^2) S(D). With t=1/1000, Cauchy's projection formula and the equality condition of central symmetry give the stated exact asymmetry ratio and noncentrality. I accept the upper bound as a mathematically complete exact computer-assisted proof (not a Lean formalization).

## Sharp lower bound and every minimizer is simple

A39's lower bound, exact blob `e7bcaa3c978812be1877b451ca7e537ac08845d7`, is sound. For any odd support difference f of a counterexample, f cannot restrict linearly to a two-dimensional subspace, since that projection would be centrally symmetric, contrary to its constant ratio >1. For a polytopal D, f is linear on each cone of D's normal fan. Triangulate each maximal cone into simplicial cones using only its extreme rays, respecting antipodal symmetry. Two edges between different pairs in the antipodal quotient would give both edges (u,v) and (u,-v) in the lift. The four edges together with their antipodes cover the great circle in span(u,v); oddness and cone linearity make f linear on the corresponding plane, contradiction. Thus the quotient graph is simple. With m antipodal ray pairs, spherical Euler and triangle incidence give 3m-3 quotient edges, at most m(m-1)/2. Since m>=3, m>=6. This is valid for *every* antipodally symmetric triangulation of the original fan.

Now let m=6, so **every** such refinement has quotient graph K6, with precisely one edge orbit for each unordered pair of different ray labels.

Suppose an original maximal cone is nonsimplicial. Its intersection with a suitable affine transverse plane is a convex k-gon, k>=4. Choose four consecutive vertices a,b,c,d of this polygon. If k>4, first insert diagonal (a,d) to cut off that quadrilateral; if k=4 use the polygon itself. Triangulate the quadrilateral with diagonal (a,c), and triangulate the rest of the fan arbitrarily while using the antipodal subdivisions on opposite cones. Call this T. All four vertices have distinct antipodal pair labels, since the original cone is pointed. Flip the diagonal (a,c) to (b,d) inside the same quadrilateral, simultaneously making the antipodal flip. This gives another valid symmetric refinement T'. Only one edge orbit was removed and one added.

In T, the pair labels of b,d already occur as an edge orbit because the quotient graph is K6. That orbit cannot be the removed (a,c) orbit (all four labels are distinct). Nor can it be the new geometric diagonal (b,d) or its antipode: neither diagonal existed in T, since it crosses (a,c) in the relative interior of the quadrilateral, and the antipodal diagonal crosses the antipodal old one. Therefore the b,d orbit in T remains a *different* edge orbit in T'. T' has two edge orbits between these pair labels, contradicting the universal no-double-edge obstruction.

It follows that D's original normal fan is simplicial; equivalently D is simple. Its graph of facet adjacencies is already triangulated on the sphere and has 30 edges on 12 rays. No double adjacency and no antipodal self-adjacency imply degree at most five at every ray; the degree sum is 60, so each degree equals five. Hence every facet of D is a pentagon. This sharpens the necessary structure at equality; it does not assert uniqueness of the realizing metric or that K cannot have a coarser normal fan.

## Additional independent proof technique

[Signed-area cancellation and the twelve-facet lower bound](antipodal-area-cancellation-agent130.md) contains a separate proof via oriented area vectors on the original (possibly nonsimple) fan and a one-pair support obstruction. A39's triangulation argument is shorter for the lower bound. The alternate proof is preserved for possible applications to other inequalities on signed facet areas.

## Scope

The 2021 unrestricted problem is https://mathoverflow.net/questions/390499/asymmetry-of-projections ; the equivalent Blaschke/central-symmetral problem is stated at https://mathoverflow.net/questions/390499/asymmetry-of-projections/391768 . The source-priority searches reported in my previous review identified no prior unrestricted polytopal counterexample. The minimum-facet refinement is companion mathematics; no external priority guarantee or peer review is claimed. None of these examples has C^2 positive curvature. 
