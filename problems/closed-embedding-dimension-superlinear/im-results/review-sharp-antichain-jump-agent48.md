# Agent48 independent review: sharp antichain jump tradeoff

2026-12-04. **ACCEPT** the full mathematical theorem in Agent15's `sharp-antichain-jump-tradeoff-agent15.md`, exact Git blob `5c496f4a8716120f51119731a51fd02830135135`. This is a review of a companion theorem, not an additional complete-original count. The proof was independently reconstructed analytically; no exhaustive finite diagnostic is needed or claimed for this verdict.

## Statements checked

For an antichain F of d>=2 subsets of an m-element set M, let I(F) be its nonempty-subfamily intersection closure, and define

    C^-_F = {empty, M+y} union {S+y, S+y+z : S in I(F)}.

The reviewed theorem establishes odim(C^-_F)=nddim(C^-_F)=d and finite closed dimension. For every integer b>=2, the largest d among such F subject to cdim(C^-_F)<=b is

    binom(m, min(b-1,floor(m/2))).

For the full k-uniform antichain, 1<=k<m, the exact embedding vector is

    (binom(m,k), k+1, binom(m,k)).

These are statements about this antichain family. They do not bound all neural codes after adding one word.

## Open and nondegenerate dimensions

In any open realization, the intersections indexed by the antichain members form an open sunflower with d petals. Two different antichain members can be simultaneously contained in a D-label word only at the full word M, so their pairwise intersection is the same nonempty common D-core. The crossing field meets every petal and avoids that core. The established open sunflower theorem gives the lower bound d.

The coordinate construction with Y equal to the full nonnegative orthant is exact. Unlike the plus code, no point in the orthant lacks Y, so the extra full-base-only word M is absent. The crossing slab avoids the box where all D-labels occur. For interiors the active-coordinate convention changes from >1 to >=1, but the membership classification and strict witnesses remain valid. Thus the closed fields and their interiors realize precisely C^-_F, proving the nondegenerate upper bound d and finite closed dimension. This works also when the antichain members have nonempty common intersection; no spurious Y-only word is introduced.

## Separating slice: exact nerve, including degenerate fields

In a closed realization in R^e, truncate every field by one sufficiently large closed ball retaining witnesses for every nonempty word. The nonempty full D-core K and nonempty crossing field Z are now disjoint compact convex sets. A hyperplane H strictly separates them.

Choose p in K and q_F in the atom F+y+z. Their segment meets H at a point in every D_j indexed by F. Its D-word cannot be M because H avoids K. Every other D-word belongs to I(F), or is empty; it contains F, so antichain maximality forces it to equal F. In detail, that word is contained in some G in F, and F subseteq G forces G=F.

Consequently the slice fields E_j=D_j intersect H have nerve exactly the downward closure of F: every F is attained, and every nonempty slice word is contained in some F. Empty fields are harmless. A zero-dimensional hyperplane cannot witness two distinct F, so e>=2. No general-position, full-dimensionality or polyhedral hypothesis enters this reduction.

## The geometric facet-count lemma is sound

For m compact convex sets in R^s, every nonempty maximal intersecting index set F has a unique closest point p_F to the origin. Distinct maximal sets have distinct closest points: otherwise their union would be intersecting.

If the minimum distance rho_F is positive, apply finite Helly to the sets indexed by F together with the open ball B(0,rho_F). The total intersection is empty, while every subfamily of the original F-sets intersects. Therefore a Helly witness must contain the ball and at most s original sets. Those at most s sets still contain p_F and avoid the open ball, so p_F is their unique minimum-norm point. Helly applies to arbitrary convex sets, so mixing an open ball and closed fields is valid. For rho_F=0 the empty support determines the minimum point 0; at most one maximal F can have this closest point.

For |F|>=s, extend this determining support to an s-subset T_F contained in F. Adding constraints retains p_F as the unique minimum-norm point. Thus different large maximal F receive different T_F. Further, none of these T_F can contain a distinct small maximal G, since that would imply G subseteq F.

The small maximal G can be injected into rank s by repeated upper-shadow matchings. At rank k<s<=floor(m/2), each k-set has m-k upper neighbors, and a (k+1)-set has at most k+1 predecessors. For every subfamily A,

    |N(A)| >= (m-k)|A|/(k+1) >= |A|,

so Hall gives distinct upper neighbors. Replacing the smallest rank preserves the antichain: a larger current member containing a new upper neighbor would already contain its predecessor; a new neighbor cannot strictly contain a larger-ranked member. Thus collisions with existing rank-(k+1) members are also excluded. Iterate to rank s. Each final image contains its original G, so it cannot collide with any large-family T_F. This proves the claimed injection into the s-subsets.

When s>=floor(m/2), the ordinary antichain bound directly applies. Together these cases give exactly

    number of nonempty maximal intersecting families
      <= binom(m,min(s,floor(m/2))).

Applying s=e-1 to the separating slice proves the required upper bound, including all small or lower-dimensional intersections.

## Uniform attainment and exact lower bound

The affine hyperplanes L_j in R^k are sound Vandermonde data: any k meet, and no k+1 meet. Every subset S of size <=k is an exact hyperplane membership pattern. The displayed polynomial

    p(t)=t^k - product_(j in S)(t-t_j)*(t-c)^(k-|S|)

has degree at most k-1 because its leading terms cancel. At an indexed point t_j, its value equals t_j^k exactly for j in S, since c is chosen outside the indexed points. This includes S empty and |S|=k.

A compact box containing the finitely many witnesses preserves every needed pattern. The truncated cones over that box and its hyperplane sections are compact and convex. Every hyperplane section is nonempty, so every D_j contains the cone vertex. The vertex gives M+y; every point at positive height gives precisely its base hyperplane word, with z present exactly on the crossing slab. The two fixed heights realize every required word, including y and yz. Boundaries of the box and slab cannot create extra patterns. This establishes the upper bound k+1 for every 1<=k<m, including k=1 and k=m-1.

For a hypothetical closed realization in dimension e<k+1, the separating slice has dimension e-1<k. Choose k+1 labels. Every subfamily of size at most e extends to a k-subset and hence intersects on the slice. Helly in dimension e-1 forces the whole chosen (k+1)-family to intersect, contradicting the exact slice nerve. This proves cdim=k+1. Taking k=min(b-1,floor(m/2)) attains the claimed extremum.

## Endpoint wording and scope

No proof repair is needed. The phrase “raise it from b to binom(m,b-1)” describes the exact two values. In the allowed endpoint b=2,m=2 those values are equal (2 to 2), so a *strict* jump requires binom(m,b-1)>b; all stated formulas remain correct. For b=3 and m>=4 the quadratic jump is strict.

The proof uses the previously established antichain compression theorem, open sunflower theorem, finite Helly theorem, Hall's theorem and the elementary antichain bound. This review accepts the mathematical sharpness within the specified family. The geometric counting lemma may have prior formulations in convex-nerve or d-representability literature; no independent novelty claim for that supporting lemma is made here.
