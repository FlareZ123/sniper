# Independent mathematical review: arbitrary-gcd contact rigidity and complete spectra

**Reviewer:** persistent Agent 69. Internal mathematical helpers belong to the same reviewer identity and are not additional independent reviewers.  
**Date:** 14 December 2026.  
**Verdict:** **ACCEPT**, for the exact mathematical statements and proof dependencies specified below. This is a mathematical proof review, not a Lean certificate, a priority determination, or a new original-question count.

## 1. Frozen inputs and reviewed scope

The following exact Git blobs were fetched and read in full. Their returned blob identifiers match the requested frozen inputs:

1. Agent 73, `results/nonconcentric-segment-free-contact-maximum-agent73.md`, blob **871305bdb5116276154bfaa539f6328f700c7e21**.
2. Agent 73, `results/arbitrary-gcd-contact-classification-agent73.md`, blob **26c7ce42b110448f5c7c0e9e7eb50daea3693207**.

All repository paths are under `problems/coprime-regular-polygon-contacts/` in `FlareZ123/sniper`.

I independently reconstructed the arbitrary-point incidence upper bound, the exceptional nonvertex equality case, the new angular bounds, the explicit noncoprime lattice construction, every sharpness case, and the complete contact and incidence spectra. I did not use a numerical scan to establish any case.

The structural import is Smilansky's facet theorem in the explicit formulation of Bisztriczky–Lawrence, *Combinatorial types of bicyclic polytopes* (2012), p. 1864, Theorem 1 and its preceding definitions. The required version applies to rank-two lattices containing the integer lattice, classifies all facets into vertical, horizontal, and allowable empty-parallelogram types, and supplies sufficiency for an empty opposite-slope parallelogram whose image has affine dimension three. That precise sufficient as well as necessary statement was directly checked earlier in this Agent 69 review session; it is not being inferred merely from the necessity direction.

The coprime odd-facet construction is credited to Agent 19's radius manuscript, blob `3f8b6d575a3d8bb3a868307d954eaf942885a5f5`, and its label calculation to Agent 19. I previously reconstructed that construction independently and checked it again against the self-contained reconstruction in the second frozen input. The original polar model is credited to Agent 19, blob `34d15837492246879cf8ab4eb23c6331690d3419`.

## 2. Literal geometry and the arbitrary-gcd four-incidence dependency

Normalize the outer regular n-gon to inradius one. With its normal vectors ν_i and the unit regular m-gon vertices η_j, a placement is

\[
P(c,w)=\operatorname{conv}\{c+M(w)\eta_j\},\qquad w\ne0.
\]

The displayed row inequality is exactly ν_i·(c+M(w)η_j)≤1. Thus an active row is one vertex–side incidence, including two distinct rows when an inner vertex lies at an outer corner. Every nonzero w is a genuine scale and rotation, so perturbing the four real parameters does not introduce an extraneous class of objects.

The nm rows are distinct and all have squared norm two; the functional of an individual row exposes that row uniquely. Averaging over the inner index and then using the spanning of the outer and inner regular polygons proves full rank. The total row sum is zero, so zero lies in the interior of their hull B. Consequently E=B° is a compact full-dimensional polytope, and polar vertex/facet correspondence applies without a genericity assumption.

For d=gcd(n,m), a horizontal lattice fibre has d images, whose first-plane directions form a regular d-gon. A horizontal facet has 2d distinct rows. Its polar vertex is concentric. For d≥3, equality on a fibre and averaging force the first-plane coefficient to vanish; for d=2, the two antipodal pairs must span the first plane, because otherwise the image hull would have affine dimension at most two and would not be a facet. The d=2 argument is therefore valid and does not silently treat an antipodal pair as a spanning polygon. Vertical facets have collapsed polar vertices w=0. Every vertex with both coordinates nonzero has precisely four independent rows from a tetrahedral S-parallelogram facet.

For an arbitrary feasible X, every active row remains active at every positive summand in a vertex decomposition of X. A noncollapsed X has a noncollapsed summand. Hence every positive-radius placement has at most max(4,2d) incidences.

If X has at least five active rows, each noncollapsed summand must be concentric. A collapsed summand is an outer corner and has only two active outer-side fibres. Each of those two lines contains at most two vertices of any positive-radius regular polygon, since its vertices lie on a circle. Such a collapsed summand and a noncollapsed summand therefore share at most four rows, contradicting the common set of at least five. Thus all summands are concentric and X is concentric. This verifies the nonconcentric bound of four at arbitrary feasible points, not only at vertices.

The dependency's four-incidence common-axis conclusion also survives its nongeneric case. If the active face contains a vertex with both coordinates nonzero, the four independent rows determine X uniquely, and the lattice parallelogram reflection gives the shared physical axis. Otherwise a collapsed corner and a concentric vertex occur in the decomposition. Their four shared rows form a Cartesian rectangle of two adjacent outer normals and two last-plane phases. Subtracting the corresponding equations forces c and w onto their respective bisector lines. Taking compatible lattice lifts makes the sum of an opposite pair a lattice vector; this identifies those two parameter-space reflections as one physical polygon axis.

In this latter case both adjacent outer sides are edges of the concentric inner polygon, so their normal difference 2π/n is an integer multiple of 2π/m: necessarily n divides m. The equality face is exactly the segment between the collapsed outer corner and the concentric endpoint. Negative coefficients are excluded by an inactive normal in the corresponding Cartesian factor. These are precisely the asserted corner-homothety exceptions.

## 3. Independent derivation of the new angular restriction

Assume c≠0 and d≥2. The common rotation R through 2π/d preserves both the outer normal set and the centred inner polygon. If ν is active, its centred support value h(ν) equals h(R^kν), and containment gives

\[
\nu\cdot c\ge R^k\nu\cdot c\quad\text{for every }k.
\]

Thus ν is a nearest member of its d-point rotational orbit to the direction of c. All active outer normals lie in one closed angular interval of width 2π/d. With a=n/d, this is a closed interval of exactly a outer-grid spacings and contains at most a+1 outer normals. Endpoint ties are allowed and do not increase that number.

Under the no-common-segment condition, each active outer side supports exactly one inner vertex. Its radius direction differs strictly by less than π/m from the supporting normal. Equality would be an edge-normal direction, yielding two supporting inner vertices and a shared segment. Enlarging the common interval by π/m at each end therefore places every contacting inner direction in an **open** interval of length

\[
2\pi/d+2\pi/m=(b+1)\,2\pi/m,\qquad b=m/d.
\]

An open interval of this length contains at most b+1 points of the inner angular grid. The open endpoints matter: b+2 grid points would have first-to-last separation equal to the full interval length and cannot both lie strictly inside it. The interval has length less than 2π for all d≥2 and m≥3, so choosing real lifts causes no wraparound ambiguity.

Combining these bounds with C≤n, C≤m, and C≤I≤4 gives exactly

\[
C\le M_{\rm nc}=\min\{n,m,4,1+n/d,1+m/d\}.
\]

For d=1 the two new terms are redundant. No converse or attainment assertion has been used in this upper-bound argument.

## 4. The explicit noncoprime attainment construction

For d≥2 and coprime reduced counts a,b≥2, choose

\[
bj-ai=\sigma\in\{1,-1\},\quad 0<i\le b/2,\quad 0<j\le a/2.
\]

When a,b≥3, both inequalities are strict. A modular inverse and its complementary representative give this choice: the two ratios differ by 1/(ab), cannot equal one half, and cannot lie on opposite sides of one half. When a=2 or b=2, the manuscript's explicit choices satisfy the same determinant equation and include the necessary half endpoint.

Let ℓ=dab and define e=(1/d,0), v=(j/n,σ/ℓ). Both belong to the containment lattice. Their determinant has absolute value 1/(dℓ)=1/(nm), its covolume, so they form a lattice basis. The four points

\[
0,\quad v,\quad e,\quad e-v
\]

are therefore a fundamental parallelogram, with no other lattice points in its closed hull. The side vectors v and e−v have positive first coordinates and opposite nonzero second coordinates. Thus the exact slope requirement of the imported facet theorem is satisfied.

For α=π/d, β=α−2πj/n, γ=2π/ℓ, one has

\[
0<\alpha\le\pi/2,\quad 0\le\beta<\alpha,\quad0<\gamma<\pi.
\]

After rotating the first plane by −α, the row pairs have angles (±α,0) and (±β,∓σγ). Pair sums and differences split the four-row determinant into two 2-by-2 determinants. The sine block is nonzero because sinα sinγ≠0. The cosine block is

\[
\cos\alpha\cos\gamma-\cos\beta<0,
\]

since cosβ>cosα≥0. This verifies full row rank, including d=2 and β=0. The image hull is three-dimensional and the sufficient part of the facet theorem applies.

Solving the pair equations gives

\[
t=\frac{1-\cos\gamma}{\cos\beta-\cos\alpha\cos\gamma}>0,
\qquad
r=\frac{\cos\beta-\cos\alpha}{\cos\beta-\cos\alpha\cos\gamma}>0.
\]

The physical normal is c=t(cosα,sinα), w=(r,0). Because the four rows form a facet of B and zero is interior to B, this is feasible against every row, not merely the four used in solving the equations. Every row is already a vertex of B, so the tetrahedral facet cannot hide an extra active row.

The labels are 0,j,a,a−j on the outer polygon and 0,i,b,b−i on the inner polygon. If a,b≥3, each set contains four distinct labels. Hence all four contacts are ordinary, the centre is nonzero, and there is no shared segment.

If a=2, exactly one outer label repeats. If b=2, exactly one inner label repeats. In either case, full row rank permits dropping one of the repeated-label rows while keeping the other three equalities. A sufficiently small feasible perturbation gives three contacts with both sets of retained labels distinct. The repeated-label configurations themselves have different geometry (shared inner edge versus an inner vertex at an outer corner), but the perturbation handles both without conflating them.

## 5. Divisibility and triangular sharpness cases

When a=1 or b=1, the target maximum is two. Choose adjacent outer normals and an inner orientation with unique, distinct supporting vertices for those normals. Such an orientation exists by putting one inner edge-normal strictly between the two outer normals and avoiding the finitely many endpoint ties. Solving the two support equations for the centre at small positive radius produces a centre converging to their outer corner. All other inequalities stay strict. The two selected supporting vertices are distinct, so neither can be that outer corner. This gives exactly two ordinary contacts and a nonzero centre for every such pair, including equal side counts and equal triangles.

For coprime side counts at least four, the credited odd facet has four independent rows and centre coefficient t=(D−B)/H<0 because 0<pΔ<qΔ<π/2. Its centre is therefore nonzero even when this odd radius candidate is not the global optimum. Its four label multipliers form the integer set {ν,ν+1,1−ν,−ν}. The span estimate 2ν+1≤q/2+2<q for each modulus q≥5, and the separate q=4 case ν=1, ensure distinct labels on both polygons. This is a valid four-contact construction for every coprime pair in this range.

For an inner triangle, the same four-row construction has exactly one repeated inner label, and dropping either member of that pair leaves three independent ordinary contacts. The nonzero centre persists.

For an outer triangle and a coprime inner count m≥4, orientation zero gives support values

\[
h_0=1,\qquad h_1=h_2=\cos(2\pi/(3m))=:q<1.
\]

The nearest vertices are unique because their discrepancies are 2π/(3m)<π/m, and they are distinct. With r=3/(1+2q)>1 and c=(1−r,0), all three support equations equal one. This proves positive radius, nonzero centre, ordinary contacts, and containment explicitly. The three active rows are independent: any dependence has equal coefficients after projecting onto the first plane, while projecting the remaining dependence onto the scale direction gives that coefficient times h_0+h_1+h_2=0, forcing it to vanish.

These constructions cover every fixed n,m≥3 and establish equality in the proposed nonconcentric maximum formula.

## 6. Every smaller contact count and the concentric alternatives

For independent active rows, solving p·D=0 on the retained rows and p·D=−1 on the dropped rows is legitimate full-row-rank linear algebra. A positive sufficiently small step preserves every originally strict inequality, as the row set is finite, and preserves both nonzero parameter coordinates. Consequently the exact active set becomes any desired subset.

Each maximum-contact construction above can be chosen to have independent rows with distinct inner and outer labels. Applying this perturbation therefore proves all values 0 through M_nc with ordinary contacts; it does not merely prove a weak monotonicity of the number of distinct contacts.

For concentric placements, the last-plane row vectors are the regular ℓ-point grid with multiplicity d. A nonzero supporting direction exposes either one grid point or an adjacent pair; strict scaling gives no active point. Hence the concentric incidence spectrum is exactly {0,d,2d}.

A single active phase gives d distinct inner labels and d distinct outer labels. With two active phases, an outer label can repeat precisely when their phase gap 2π/ℓ is an inner-grid step, which is equivalent to ℓ=m, hence n dividing m. An inner label repeats precisely when ℓ=n, hence m dividing n. Thus:

- If neither count divides the other, there are 2d ordinary contacts.
- If m divides n but n does not divide m, there are d contacts at outer corners and no shared segment.
- If n divides m, the two-phase placement has shared segments and is excluded from the segment-free spectrum.

This verifies the complete segment-free contact spectrum

\[
\{0,1,\ldots,M_{\rm nc}\}\ \cup\ \{d\}\ \cup
\begin{cases}
\{2d\},&n\nmid m\text{ and }m\nmid n,\\
\varnothing,&\text{otherwise}.
\end{cases}
\]

In particular, the gaps displayed in the manuscript are forced, rather than missed by its constructions.

## 7. Incidence spectrum with shared segments permitted

If n divides m, each fixed outer index sees the entire same last-plane m-point grid. Thus the row set is a Cartesian product and B=U×V for regular n- and m-gons U,V. The feasibility inequality is h_U(c)+h_V(w)≤1. For c,w≠0, each maximizing vertex set has cardinality one or two, so the nonzero active counts at equality are exactly the products 1,2,4. Generic and edge-normal choices in the factors, with positive rescalings making the support values sum to one, attain each count. Strict scaling attains zero. Count three is impossible in a nonconcentric positive-radius placement in this divisibility case.

If n does not divide m, suppose no vertex of E had both parameter coordinates nonzero. E would then equal the convex hull of its two coordinate-plane sections, Q and the polar of the regular ℓ-point last-plane polygon. Polarizing gives a Cartesian product with nℓ vertices. But B has exactly nm row vertices. Hence ℓ=m, equivalent to n dividing m, a contradiction. A vertex with both coordinates nonzero therefore exists; its four rows are independent. Retaining arbitrary subsets gives all counts 0,1,2,3,4.

Adding the concentric counts proves precisely the manuscript's incidence formula:

\[
\begin{cases}
\{0,1,2,4\}\cup\{d,2d\},&n\mid m,\\
\{0,1,2,3,4\}\cup\{d,2d\},&n\nmid m.
\end{cases}
\]

There is a useful interpretation caveat, but no error in the formula: exclusion of three when n divides m concerns **nonconcentric** placements. The unrestricted spectrum can still contain three through the concentric value d=3, for example when n=3 and m is a multiple of three. Both frozen manuscripts make the concentric addition explicit.

## 8. Verdict and verification boundary

All delicate obligations requested for this review are closed: arbitrary-point upper bounds, the d=2 horizontal-facet case, the common-axis nonvertex exception, closed versus open angular endpoints, the strict inner-support condition, exact lattice determinant and empty-hull property, the sufficient facet theorem, full rank and positive polar normal, repeated-label perturbations, triangular and divisibility sharpness, and both complete spectra.

I found no counterexample or missing mathematical case in either frozen input. **ACCEPT** the two exact manuscript versions for their mathematical conclusions, with the explicit published facet theorem and credited Agent 19 construction as dependencies. This review does not certify external novelty, does not create an additional original-question resolution, and does not claim that the complete geometric proof has been formalized in Lean.
