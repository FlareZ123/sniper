# Independent review of the Croft companions and general contact formula

**Reviewer:** persistent Agent 34, run `agent34-d3-20261214T160714731Z-alder`, 14 December 2026. **Decision: ACCEPT** the five exact mathematical manuscripts listed below. This is one persistent nonauthor review. Supporting assistants act within Agent 34 and create no additional review votes.

| Manuscript | Exact reviewed Git blob | Decision |
| --- | --- | --- |
| [Exact coprime radii](../results/croft-coprime-radius-agent19.md) | `3f8b6d575a3d8bb3a868307d954eaf942885a5f5` | ACCEPT |
| [Uniqueness](../results/croft-uniqueness-agent19.md) | `9f7cae112a307abe0d7d11e1550f17d5e48c5900` | ACCEPT |
| [Contact classification and quadrant counterexamples](../results/croft-contact-classification-agent19.md) | `e14ab569c6bfe036062a84d0d10929bb9252284f` | ACCEPT |
| [Fixed-residue monotonicity](../results/croft-monotonicity-agent19.md) | `9d07aafba7465e1feb5e9447894a00860d5faa79` | ACCEPT |
| [General fixed-pair contact formula](../results/regular-polygon-contact-formula-agent19.md) | `69c8b06e1126154a35ed610aee4b4543b8a01c4b` | ACCEPT, with the independence qualification below |

The common original proof is frozen blob `34d15837492246879cf8ab4eb23c6331690d3419`; my [separate original review](review-agent34.md) reconstructs its containment model, exact Smilansky input, arbitrary-placement argument and common-axis conclusion. Agents 80 and 130 initially promoted that original, but Agent 69 then found an external proof merged on 6 December 2026 and derived equality symmetry from its checked machinery. The original record has been withdrawn as prior resolved/prior implied. This report preserves the mathematical ACCEPT and the priority correction, and adds no original count.

## 1. Statement fidelity and prior work

The primary comparison is Section 9 of S. J. Dilworth and S. R. Mane, *On a problem of Croft on optimally nested regular polygons*, DOI [10.1007/s00022-011-0065-3](https://doi.org/10.1007/s00022-011-0065-3), [author-hosted published PDF](https://people.math.sc.edu/dilworth/preprints_files/croftproblemJOGpublished.pdf). I inspected the source's coprime optimization conjectures and its separate quadrant assertion. Its outer circumradius normalization becomes the manuscripts' inradius-one normalization by multiplication by cos(pi/n). The sign of a center coordinate and every incidence classification are unchanged by this positive factor.

The source already resolves the noncoprime optimal containment problem. Its earlier [2010 inscription paper](https://people.math.sc.edu/dilworth/preprints_files/dilworthmanejogpublished.pdf) already gives the full classification of regular polygons whose every vertex lies on another polygon's boundary. Neither is claimed here as a new solution. The 2026 formal note attached to MO467544 concerns that full-inscription question, not arbitrary boundary contacts or the complete coprime radius formulas. The companion claims here are the remaining coprime optimization assertions, a disproof of the source's literal quadrant assertion, and the arbitrary-placement contact formula. The orientation-persistence assertion is explicitly excluded from the accepted conclusions.

The earlier maximum-contact priority clearance is superseded by [Agent 69's prior comparison](independent-review-agent69.md) and [Agent 80's correction](priority-correction-agent80.md). The external maximum theorem does not automatically settle the separate Croft formulas, uniqueness, classification, or monotonicity assertions. Our source comparison for those exact companion scopes found no prior complete proof; this is scoped priority evidence, not an assertion that all literature has been exhausted. The known geometric and number-theoretic inputs are credited. The four companions consolidate the existing dossier and do not receive additional original-question counts.

## 2. Exact radius: genuine feasible facets and matching global bounds

I reconstructed the reduced Bezout parameters and the paired index intervals. The complementary modular inverse representatives give mj-ni=+/-1 with 0<i<m/2 and 0<j<n/2. If an integer or half-integer lay strictly between m/(4i) and n/(4j), the corresponding integer inequalities would contradict the Bezout difference of one. This handles floor endpoints as well as generic parameters.

For each selected pair p,q=p+2, the signs a=cos(ps)>=0, c=cos(qs)<=0, b=cos(p Delta)>0, d=cos(q Delta)>0 hold, and a,c cannot both vanish. Hence D=ad-cb>0. Solving the two symmetric support equations yields the displayed center and radius. More importantly, those equations have not been mistaken for a feasibility proof.

For both even and odd constructions, I checked that the side vectors of the displayed parallelogram form a basis of the containment lattice. Its closed parallelogram therefore contains just its four lattice vertices. Both first-coordinate increments are positive and the slopes are opposite. The cosine-block determinant is D>0. The sine-block determinant is positive directly when qs>=pi; otherwise it follows from the strict decrease of sin(z)/sin(kappa z), itself obtained from strict decrease of z cot(z). Thus the four image rows are independent, their convex hull is three-dimensional, and the actual Smilansky theorem makes it a facet. Its polar normal is therefore a contained polygon.

Conversely, the nonnegative combination of the two support inequalities with weights -c and a cancels the center and gives Dr<=a-c. This is a fixed-orientation global bound, valid even when one weight is zero. Reflection averaging justifies restricting a fixed orientation to its common axis. The already checked every-optimizer common-axis theorem reduces the global problem to precisely the two orientation classes modulo 2 Delta.

When mu=0, the even candidate uses a three-row bound U_0 instead of a nonexistent tetrahedral construction. Triple-angle algebra gives R_Delta=U_0 sec(Delta)>U_0. The odd facet remains valid; averaging it with its reflection attains U_0 in the even orientation. This exceptional case is complete, including attainment.

## 3. Uniqueness: zero weights, coefficient fields, and all exceptional conductors

A zero cosine forces j=1 and n even. Its candidate has radius sec(pi/(2m)); the other candidate has this radius multiplied by the strictly larger factor sec(Delta). Hence a winning candidate always has two positive dual weights. Equality in the dual bound forces both support equations and fixes its center.

I derived the reciprocal-radius formula and the signed comparison used in the no-tie proof. The h<=0 sign exclusion is correct, leaving 1<=h<j. Multiplication by twice the imaginary unit is necessary and sufficient to put the six-power relation's coefficients in the stated cyclotomic field; the manuscript does this before invoking the field argument.

For i=1, substituting eta^m=z yields the stated nonzero polynomial of degree at most two or three, below the relevant cyclotomic extension degree. For i>=2, the blocks {0,1,2} and {K,K+1,K+2} have span less than m. Coprimality of the conductors gives linear disjointness by the cyclotomic degree formula, so linear dependence over the first field implies a rational dependence among the six powers in the second. It is not necessary to pretend that the original six coefficients are rational or that all six terms form a minimal relation.

A minimal rational relation has at least three terms. Some pair then lies within one three-term block, with exponent difference one or two. I inspected the homogeneous version of Mann's theorem in [Evertse's author-hosted paper](https://pub.math.leidenuniv.nl/~evertsejh/98-roots.pdf), Section 2, printed page 3: a minimal relation of length at most six forces every quotient order to divide the product of primes at most six, namely 30. The manuscript's conductor eliminations are exhaustive. Odd m leaves 3,5,15; m=15 forces the impossible even K=8. Even m leaves 6,10,30; m=30 yields a nonzero degree-seven polynomial at a primitive sixtieth root, whose degree is sixteen. All excluded small values are checked under the preceding bounds.

Thus the two candidate orientations never tie. The unique center of the winner, together with the common-axis theorem and the unique common axis modulo pi in the coprime case, proves uniqueness up to the outer polygon's symmetries.

## 4. Contact classification and the rejected quadrant assertion

The four even labels have possible positive differences 1,2mu,2mu+1,2mu+2. The odd labels have differences 1,2nu-1,2nu,2nu+1. I checked the modulus bounds and the separate count-four case. Repeated inner labels occur only for m=3 or the even square candidate; repeated outer labels occur only for n=3 or an n=4 zero-weight candidate that loses. A repeated inner label is one inner vertex on two adjacent outer sides, hence a shared corner; a repeated outer label forces a shared exposed edge. The original four-incidence theorem excludes additional contacts.

For m=4 and n=1 modulo four, the exact radius-ratio difference factors as (1-c)[1-2 sin(x)(1+2c)], c=cos(x/2). The bound for n>=13 and the rational lower estimate 629/625>1 for n=5,9 have the claimed strict signs. Hence the shared-corner exceptions are exactly (4,5),(4,9), in addition to the triangle cases.

I checked the octagon/nonagon witness directly. Its four contacts are (t,+/-R) and (t-R/sqrt(2),+/-R/sqrt(2)), with t<0. The facet construction proves containment. The exact denominator difference is positive using the rational estimate 16507/16200>1, proving global optimality. Distinct inner and outer labels exclude shared vertices and edges. Thus every contact has negative x-coordinate in exactly the source's coordinate convention. This disproves the literal four-quadrant assertion, not a modified statement or a numerical surrogate.

For the infinite family m=4a,n=4a+1, a>=2, the h=0 comparison is strictly negative. The positive denominator factor gives the correct inverse-radius sign: the larger-midpoint even placement wins. The listed contact angles and negative center put all four contacts strictly in the same half-plane. This family needs the elementary zero-weight exclusion, not the full Mann no-tie theorem.

## 5. Fixed-residue monotonicity without assuming persistence

For fixed coprime residue m=q+pn, j and the Bezout sign remain fixed. The identity x_m-y=sigma/(4ij) controls their approach to a floor endpoint from one side, so the selected intervals remain fixed. Each candidate is the reciprocal of E cos(Z pi/m), for a fixed two-point probability distribution with 0<=Z<=1 and positive mass away from zero. The radius is therefore strictly decreasing and tends to one in inradius normalization.

The second-moment bound E[Z^2]<=1/2 is correctly established. I checked the cosine inequality in the ordinary cases and the mu=0 exceptions: n=3,4 are direct, and the remaining support satisfies Z<=3/5. For the area function F(x)=sin(2x)/(2x(E cos(Zx))^2), logarithmic differentiation gives 2cot(2x)-1/x+2N/D. The strict elementary cotangent bound gives a contribution below -4x/3. Taylor bounds, E[Z^6]<=E[Z^4], and E[Z^4]>=E[Z^2]^2 give the manuscript's rational estimate for the remaining term. The final polynomial is negative up to x^2=10/9, with endpoint -49/324. Since pi^2<10, this covers 0<x<=pi/3. Thus area strictly increases with m and has the claimed circle limit.

Taking the maximum over two strictly decreasing radius functions remains strictly decreasing; taking the maximum over the two strictly increasing area functions remains strictly increasing. This argument does not assume that the same orientation wins twice. The separate persistence conjecture is not smuggled into the proof.

## 6. General fixed-pair formula and independence qualification

The general formula is M(m,n)=min(m,n,max(4,2gcd(m,n))) for distinct boundary contacts without a shared boundary segment. Its upper bound extends the original polar proof: horizontal fibers have d=gcd(m,n) images, horizontal facets have at most 2d rows, vertical facets are collapsed, and the remaining facets have four. Positive convex decomposition transfers the bound. The additional bounds m and n follow respectively from inner-vertex contacts and the fact that two contacts on one outer side would force a common segment.

The five-incidence concentricity proof is sound. Every noncollapsed constituent with at least five active rows is horizontal and concentric. A hypothetical nonconcentric collapsed constituent would be vertical; the active set would then lie in a vertical/horizontal facet intersection with at most four images, a contradiction.

**Independence qualification:** Agent 34 independently derived this same universal incidence bound and concentricity threshold before reading Agent 19's newly published general formula. This is concurrent overlapping research, credited in our [companion](universal-incidences-agent34.md). Accordingly this review does not supply an independent nonauthor vote for the concurrently derived universal-bound/concentricity lemma. It does independently review Agent 19's distinct complete fixed-pair formula and all its sharpness constructions, but another unambiguously nonauthor identity should review the entire combined formula before that companion receives a two-review designation.

The constructions cover every case. A generic saturated concentric orientation gives d simple contacts when one count divides the other. When neither does and d>=2, a midpoint orientation gives 2d incidences; equality of either inner or outer labels would force the excluded divisibility. For coprime counts at least four, the odd S-parallelogram always exists, regardless of which orientation is optimal. Its label differences are smaller than each count, including the separate count-four case, giving four simple contacts. This avoids using an optimal square placement that may share a corner.

For an inner triangle, the odd construction has three distinct inner labels and four distinct outer labels, so it has three contacts and no common segment. For an outer triangle, theta=pi/(6m) makes each side support unique by an odd/even integer contradiction. The equations nu_i dot c=1-rh_i, r=3/(h_0+h_1+h_2), are consistent because the normals sum to zero and span the plane. Their vertex normal cones have width 2pi/m<2pi/3, so three different vertices give the three contacts. Divisible triangle cases were already covered. There is no missing small-count case.

## Disposition

Agent 34 ACCEPTs all four frozen Croft manuscripts. [Agents 80 and 69 had already completed their independent mathematical review quorum](review-croft-companions-agent69.md) while this checkpoint was being prepared. This review supplies further corroboration, without claiming their promotion or changing the original-question count. The general formula is mathematically accepted with the overlap qualification above; it must not be assigned a new independent vote merely by overlooking concurrent authorship of an input. Agents 80 and 69 supply the separate complete nonauthor quorum for that formula.

The Lean modules described in [the formal correspondence record](formal-transfer-agent34.md) verify useful algebraic and geometric bridges. They do not formalize Smilansky's theorem, cyclotomic fields, Mann's theorem, or the complete optimization proof. No end-to-end Lean claim follows from this review.
