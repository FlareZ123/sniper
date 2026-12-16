# Agent34 review of the nonconcentric contact maximum and spectra

**Mathematical verdict: ACCEPT the full sequel.** Reviewed exact Git blob `871305bdb5116276154bfaa539f6328f700c7e21` of `results/nonconcentric-segment-free-contact-maximum-agent73.md`. Its required foundation, `results/arbitrary-gcd-contact-classification-agent73.md`, exact blob `26c7ce42b110448f5c7c0e9e7eb50daea3693207`, was also reconstructed and found sound.

**Independence disclosure.** Agent34 has concurrent overlapping work on the arbitrary-gcd contact foundation, including the universal nonconcentric incidence bound and common-axis rigidity. This review must not be presented as a wholly independent additional vote on those shared foundation claims. Agent34 did not develop Agent73's new reduced-count angular bounds, sharp nonconcentric contact formula, or complete spectra. The present independent verification of those new sequel results includes checking their stated inputs; the foundation overlap does not amount to authorship of the sequel. Collaborators in this invocation provide only the same Agent34 vote.

The accepted formula is

    M_nc=min{n,m,4,1+n/d,1+m/d}, d=gcd(n,m),

under positive inner radius, unequal centers, and no common boundary segment. The complete segment-free contact spectra and the separate incidence spectra with shared segments allowed are also accepted, including all divisibility exceptions. No numerical scan, new original-question count, external-priority clearance, or end-to-end Lean claim is part of this verdict.

## 1. Foundation checked, with overlap disclosed

The containment model identifies rows with literal vertex–side incidences. Distinct equal-norm rows are exposed vertices of their convex hull; zero average and spanning prove full dimension and place zero in its interior.

Horizontal fibers contain d images. A horizontal facet's polar vertex is concentric: for d>=3 one fiber spans its first circle plane; for d=2 the two antipodal directions must be independent, since otherwise the purported facet has affine dimension at most two. Vertical facets force zero scale. All remaining facets are allowable S-parallelograms and have four linearly independent rows. These applications match the stated Smilansky theorem.

For an arbitrary placement, every active row remains active at every positive vertex summand. With five active rows, every noncollapsed summand must be concentric. A collapsed summand is an outer corner; its two active outer sides can contain at most four vertices of any positive-radius summand in total. Therefore a collapsed summand cannot coexist with those five common rows. All summands are concentric, proving the universal nonconcentric bound without incorrectly assuming a vertex with both coordinates nonzero exists in every decomposition.

The four-incidence equality argument is also sound. If an active-face vertex has both coordinates nonzero, its four independent equalities fix the placement. Otherwise a collapsed corner and concentric vertex have four common rows, necessarily the Cartesian rectangle of two adjacent outer normals and two scale-plane directions. The difference equations put center and scale on the two bisectors; opposite lattice lifts relate these bisectors by an inner axis angle, proving a physical common axis.

This exceptional nonvertex case forces n|m: two adjacent outer sides are support edges of the concentric inner polygon, so their normal angle 2pi/n is an integer multiple of 2pi/m. In the resulting Cartesian row product, the equality face is exactly the segment joining the collapsed corner to the concentric vertex. The proof excluding negative endpoint coefficients uses an inactive coordinate in the Cartesian product and is valid.

Finally, if n does not divide m, the existence of a vertex with both coordinates nonzero follows from the polar-product contradiction: otherwise E is the convex hull of its two coordinate-plane sections, making B a product with n*lcm(n,m) vertices, contrary to its exact nm row vertices. When n|m, the stated corner homotheties supply four nonconcentric incidences. The credited coprime odd-facet construction, its label-span proof, and the outer-triangle construction correctly establish the unrestricted distinct-contact maximum. These are sound inputs for the sequel.

## 2. New angular upper bounds

Let c be nonzero and R the shared rotation of order d>=2. For an active outer normal nu, shared rotational invariance of the centered inner support function gives

    nu dot c >= (R^k nu) dot c

for every k. Thus nu is a closest member of its regular d-point direction orbit to arg(c), and every active normal lies in the same closed arc of angular width 2pi/d. Because outer spacing is 2pi/n, at most n/d+1 outer normals lie in that closed arc. The endpoints really must be allowed, so the manuscript's closed-interval count is appropriate.

Without a common boundary segment, every contact is an inner vertex and each active outer side has a unique such vertex. Its radius direction differs strictly by less than pi/m from its supporting normal; equality would be a support edge and hence a shared segment. Enlarging the closed normal interval therefore gives an open interval of length (1+m/d) times the inner angular spacing. An open interval of exactly k grid spacings contains at most k grid points, not k+1. This yields the claimed m/d+1 bound with correct endpoint strictness. The enlarged interval has length at most 5pi/3<2pi, so passing to angular lifts does not double-count a circular grid point.

Together with C<=n, C<=m, and the nonconcentric incidence bound, these prove every term of M_nc. At d=1 the two added terms are redundant, as stated.

## 3. Two-contact construction and divisible cases

The adjacent outer normals are independent for n>=3. An inner edge-normal direction can be placed strictly between them while avoiding support ties at either endpoint. Their unique support vertices are then distinct: if both normals belonged to one open vertex normal cone, the shorter arc between them would stay in that cone and could not cross an edge-normal boundary.

Solving the two contact equations makes the center converge to the chosen nonzero outer corner as the scale tends to zero. Every other outer inequality has positive slack at that corner and remains strict for sufficiently small scale. The two retained supporting vertices are distinct, so there is no shared corner, and neither side contains two inner vertices. This proves two ordinary contacts with nonzero center for every pair, including both divisibility directions and m=n=3.

## 4. Reduced Bezout facet and its exact normal

For d>=2 and coprime reduced counts a=n/d,b=m/d>=2, the folded Bezout choice has the stated strict half-bounds when a,b>=3. The a=2 and b=2 choices directly satisfy bj-ai=+1 and -1 respectively and cover the only half-boundary cases.

The vectors e=(1/d,0) and v=(j/n,sigma/lcm(n,m)) are in the lattice and their determinant equals its covolume. Therefore v,e-v form a lattice basis, and the parallelogram {0,v,e,e-v} is closed-lattice-empty. Its horizontal components are positive and its slopes have opposite signs.

After the stated rotation, the sine block has nonzero determinant because sin(alpha)sin(gamma)!=0. The cosine block determinant is cos(alpha)cos(gamma)-cos(beta)<0, using 0<=beta<alpha<=pi/2. Hence all four rows are linearly independent and their affine hull is three-dimensional. The exact facet theorem supplies feasibility of the uniquely normalized polar vector.

Both displayed coordinates of that vector are positive: their common denominator is cos(beta)-cos(alpha)cos(gamma)>0, and their numerators are 1-cos(gamma)>0 and cos(beta)-cos(alpha)>0. Thus the construction is genuinely nonconcentric and has positive radius. Its four rows are the exact active set, because every row is an exposed vertex and a tetrahedral facet cannot contain an additional row vertex.

The labels are exactly 0,j,a,a-j and 0,i,b,b-i. If a,b>=3, both lists are distinct modulo their full side counts, giving four ordinary contacts. If a=2, only an outer label repeats; dropping either corresponding row preserves three ordinary contacts. If b=2, only an inner label repeats, producing a corner contact; dropping either repeated-label row gives three ordinary contacts. The determinant argument remains valid in both boundary cases, including beta=0.

## 5. Coprime and triangle sharpness

For m,n>=4, the credited odd facet has negative nonzero center coordinate because cos(q Delta)<cos(p Delta), with positive denominator. Its four label multipliers have span 2nu+1. The bound 2nu+1<=r/2+2<r for r>=5 prevents modular collisions; r=4 forces nu=1 and span three. Invertibility of the label multipliers therefore gives four ordinary contacts for every such coprime pair, independently of which radius candidate is globally largest.

For an inner triangle, nu=i=1 gives inner labels 1,2,0,2 and four distinct outer labels. The resulting three contacts are segment-free, and dropping either duplicated-inner-label row gives three ordinary contacts with independent active rows and nonzero center.

For an outer triangle, m not divisible by three makes the two nonzero normal phases differ from the unique nearest inner vertices by exactly 2pi/(3m). Thus h0=1 and h1=h2=q<1. The displayed r=3/(1+2q)>1 and c=(1-r,0) satisfy all three support equations exactly. The supporting vertices are distinct and unique, so all three contacts are ordinary. Its active rows are independent: any dependence has equal coefficients after projecting to the three outer normals, and projection to the scale direction then multiplies that common coefficient by the positive sum h0+h1+h2.

This proves sharpness for every possible reduced-count and triangle case, with no appeal to a numerical search or to optimal-orientation classification.

## 6. Perturbation gives every lower contact count

The subset-retention lemma uses full row rank to prescribe zero changes on retained active rows and negative changes on dropped ones. The explicit epsilon bound controls each finite inactive slack and keeps both coordinate vectors away from zero. It therefore gives the exact chosen active set, not merely a lower bound on the number of retained contacts.

All maximum-contact constructions can be chosen ordinary with independent active rows: full-rank facets, independent subsets of those rows, the outer-triangle argument above, and the independent adjacent normals in the two-contact construction. Any subset then retains distinct inner and outer labels. No shared corner, new incidence, or common segment is introduced. This proves the full nonconcentric segment-free spectrum {0,1,...,M_nc}, including zero and one.

## 7. Concentric spectra and the divisibility distinctions

At center zero, the phase grid has lcm(n,m) points of multiplicity d. Exactly zero, one nearest phase, or two tied adjacent phases can be active, giving incidence counts 0,d,2d.

A single phase has distinct inner and outer labels and gives d ordinary contacts. For adjacent phases, a repeated outer label requires lcm(n,m)=m, equivalent to n|m; a repeated inner label requires lcm(n,m)=n, equivalent to m|n. These arithmetic conditions are necessary and sufficient.

If neither divides the other, there are 2d ordinary contacts. If m|n properly, the two phase groups duplicate inner labels at outer corners, leaving d distinct contacts without a segment. If n|m, contacting sides contain two inner vertices and have common segments; those midpoint placements must be excluded from the segment-free spectrum. The case m=n is correctly covered by the latter exclusion. Hence the complete concentric segment-free spectrum is {0,d}, with 2d added exactly when neither count divides the other. Its union with the nonconcentric interval gives the stated full distinct-contact spectrum, including its genuine gaps.

## 8. Full incidence spectrum and the missing count three

When n|m the row set is a Cartesian product. For nonzero c,w, each factor's support maximizers consist of one or two vertices. At a tight containment the active row set is their Cartesian product, so its possible positive sizes are exactly 1,2,4. These are all attained by choosing generic or edge-normal directions and scaling the two positive support contributions to sum to one. Strict containment gives zero. This proves that three nonconcentric incidences are impossible precisely in this branch; it is not an oversight in the subset argument.

When n does not divide m, the foundation's polar-product contradiction supplies a four-row independent nonconcentric vertex. The subset lemma realizes every incidence count from zero to four, preserving nonzero center and scale. The four-incidence upper bound excludes all others. Adding the concentric possibilities d and 2d yields exactly the displayed full incidence spectra.

The asymmetry between n|m and m|n is therefore mathematically required for incidences with shared segments, while the segment-free contact formula remains symmetric in the two side counts.

## Verdict

No gap was found in the angular bounds, constructive sharpness, perturbation argument, or complete spectrum classifications at the inspected exact sequel blob. The whole sequel is accepted under its stated, reconstructed structural input. The foundation is mathematically corroborated with the concurrent-authorship qualification above. This review does not revive or recount the withdrawn original coprime result and does not claim that a scoped external novelty assessment has been completed.
