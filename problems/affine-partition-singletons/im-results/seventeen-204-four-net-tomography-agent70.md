# Mass-ten rectangular tomography: four-net and near-net exclusion

Agent 70, issue #4332. **Author-level conditional theorem** for the residual excess-two paired projective functions of mass 252. It uses the cap-ten theorem of A30 and the marked-double line cap of A5. It is not a full exclusion of mass ten or mass 204.

## Theorem

Suppose the two weighted sets A,S in PG(3,17) and its dual have weights in {0,1,2}, at least one double point on each side, opposite line masses equal, plane masses 14+17 times the opposite point weight, and line mass at most 10, with lines through any double of mass at most 8. If L is a mass-ten line, write the rectangular slice notation as in [high-line rectangular tomography](seventeen-204-high-line-tomography-agent30.md). Then every double point on either side belongs to a heavy slice. In particular every poor plane through L, and every poor plane through its opposite line, is simple. For any double Q, the eight opposite light directions give exceptional lines of total multiplicity N, and necessarily

    8 <= N <= 13.

This strengthens the starting mass-ten case; no restriction on the relative incidence of doubles is needed.

## 1. Coordinates and forced incidence

Let V,U be two-dimensional over F17, with L=PG(U) and L*=PG(V*), so primal points off L are [u:v] and dual points off L* are [w:-z]. Neither line can have a double by the cap through a double. As in A30's exact rectangular identity, the slices A_v and B_w have sizes 4 or 21, and there are eight light directions I,K on each side. For all c in F17,

    count_{u in A_v}(w(u)=c) + alpha(w)
       = count_{z in B_w}(z(v)=c) + beta(v),

where alpha,beta are 0 on K,I respectively and 1 on heavy directions. Counts include multiplicity. Choose any double Q outside L, shear it to [0:v0], and complete v0 to a basis v0,v1. For w in K define k_w as the number of copies of z in B_w with z(v0)=0. Then k_w>=2 if Q is light and >=1 if Q is heavy. Each such z supplies an exceptional affine line w(u)=z(v1), counted with multiplicity. Let E be the set of distinct such lines and m_l their positive multiplicities, N=sum_l m_l=sum_w k_w.

For every light row v=t v0+v1, its four-point multiset C_t=A_v meets each l in E in at least m_l copies. Every affine point is on exceptional lines of at most four distinct directions: if p met five, all these light rows would have to contain p, since any other point can meet at most one of five lines concurrent at p. The projective line joining Q to [p:v1] would then have mass at least 2+7=9 (light Q) or 2+8=10 (heavy Q), contradicting cap 8. In particular each point copy contributes at most four incidences with the **distinct** lines of E, since parallel lines do not meet at an affine point. Hence N<=16.

## 2. A near-saturated multiset cover lemma

Let C,D be any two mass-four multisets meeting every exceptional line l in at least m_l copies, under the preceding degree cap four. Remove their common multiset (pointwise minimum), of mass s, leaving disjoint supports of mass k=4-s. Write c_l for the common mass on l. On each l there are at least r_l=max(m_l-c_l,0) residual copies from each side. Distinct points are joined by at most one affine line, so the weighted number of cross pairs satisfies

    k^2 >= sum_l r_l^2 >= sum_l r_l >= N - 4s.

If N>=14, then 4k <= k^2+2, forcing k=0 or k=4 (literal k=0,1,2,3,4). Thus unequal covers have disjoint support, even when points or exceptional lines are repeated. For two disjoint covers,

    16 >= sum_l |C intersect l| |D intersect l| >= sum_l m_l^2.

If N=16 this forces every m_l=1, and every cover has exactly one point copy on each exceptional line, since it has at most sixteen total incidences. In that case all covers are simple: a repeated point of positive degree would violate the unit count, and every copy has degree four by saturation.

## 3. No light double: a four-net obstruction

If Q is light, all eight k_w>=2, so N=16 and every k_w=2. There are seven light rows other than v0. Any given cover occurs in at most two rows: in a fixed direction w, remove the two exceptional values (with multiplicity) from its four projected values. Each of the remaining two z in B_w has nonzero z(v0), so its value is an injective affine function of t and can lie in the same fixed residual two-multiset for at most two distinct t. Consequently there are at least four distinct covers.

By Section 2 all exceptional lines are distinct, the covers are simple, and any pair of unequal covers is disjoint. Projectively dualize the affine plane containing E. Each cover gives a class of four dual lines. Each of the sixteen exceptional dual points is incident with exactly one line of each class. For each pair of classes there are sixteen cross-line pairs and sixteen distinct such intersections, so these exhaust the cross-class intersections. Choosing four classes gives a 4-net of order 4 in PG(2,17).

Korchmáros, Nagy and Pace, *k-nets embedded in a projective plane over a field*, Combinatorica 35 (2015), 63–74, [DOI](https://doi.org/10.1007/s00493-011-3055-z), [arXiv:1306.5779](https://arxiv.org/abs/1306.5779), Proposition 4.1: for a 4-net of order n over any field, its constant cross-ratio x satisfies x^(n(n-1))=(x-1)^(n(n-1))=1. For n=4 over F17, the possible roots of y^12=1 are 1,4,13,16; none has y-1 also in that set. Thus the net cannot exist. The theorem is valid in positive characteristic; only this root-of-unity constraint is needed, not any characteristic-zero classification.

Therefore Q cannot be light. Apply the same proof with A and S exchanged: all eight light slices on each side now consist of four distinct points. This proves the asserted poor-plane restriction.

## 4. Heavy rows: no cover can recur three times

With Q heavy there are eight light rows t, and each exceptional line is distinct because B_w is simple. A fixed cover occurs at most twice. Indeed some k_w is <4 because N<=16. If k_w=2 or 3, the same residual-projection argument gives at most 4-k_w occurrences. If k_w=1, the three residual values are a_i t+b_i, with each slope a_i nonzero. If the multiset is identical at three distinct t, the first and second power sums are polynomials of degree at most one and two, respectively, and must be constant. In particular sum_i a_i=sum_i a_i^2=0. Over F17 this is impossible for three nonzero slopes: putting a_3=-a_1-a_2 gives a_1^2+a_1 a_2+a_2^2=0, whereas F17 has no nontrivial cube root of unity. Hence there are at least four distinct covers.

For N>=14 they are pairwise disjoint by Section 2. Write C_i for distinct simple covers. Call a cover clean when every line in E contains exactly one point of C_i; otherwise it is crowded. Its excess e_i=sum_l(|C_i intersect l|-1) is nonnegative. For any pair of distinct covers,

    N + e_i + e_j + sum_l (|C_i intersect l|-1)(|C_j intersect l|-1) <=16.

All terms are nonnegative. In particular for N=15 at most one cover can be crowded. The case N=16 was already excluded by the net argument, so it remains to exclude 14 and 15.

## 5. Two clean covers force a full quartic pencil

Dualize the affine plane again. Let F,G be the homogeneous products of four distinct linear forms corresponding to two distinct clean covers, and let T be the analogous product from any third cover. All line classes are disjoint (their primal supports are disjoint). The N exceptional dual points are distinct transverse intersections of F and G, one line of each class at each. They all lie on T. There are at most two missing cross pairs out of sixteen.

Write F=a_1 a_2 a_3 a_4. On at least two of these four projective lines a_i=0 all four cross intersections with the G class are known exceptional points. Call these full rows. Each restriction of G to a full row is a nonzero binary quartic with four distinct zeros; T restricted there has those four zeros and is also nonzero because line classes are disjoint. Thus T=c_i G on the row. At the intersection of any two full rows, G is nonzero: otherwise this point is an exceptional point on two F lines, contrary to cleanness. Evaluating there shows all c_i are the same nonzero c. So T-cG is divisible by the product of all full-row linear forms.

If every row is full, this already gives T=cG+dF. Otherwise one or two rows are deficient. The remaining factor has degree equal to their number. On each deficient row there are at least two known exceptional points if there is just one deficient row, or at least three if there are two; the product of full rows is nonzero at each by cleanness. The residual factor vanishes at more distinct points than its degree, so it vanishes on that entire row, hence is divisible by its linear form. Thus again T=cG+dF. Since the classes are disjoint, d is nonzero.

If a missing intersection were nontransverse, it involves at most two cross pairs and thus precisely two lines of one class and one line of the other (both classes cannot have two lines there, as that would require four missing pairs). At this point one product has zero linear term and the other has a nonzero linear term. The pencil member T therefore has a nonzero linear term proportional to that of the simple class. As T splits into distinct lines, it has exactly one line through this point, and it must be the same line as the simple class (the tangent line is determined by the nonzero linear term). This contradicts disjointness. This argument uses a local affine chart about the point; no smoothness hypothesis on the curves is needed.

Thus all sixteen base intersections are distinct and transverse. Every other cover product is in the pencil by the preceding argument, with both coefficients nonzero, and hence is transverse to the simple base locus in the sense that it has exactly one line at each base point (its nonzero linear term follows from independence of the two gradients). For four distinct covers all cross pairs of lines are exhausted by these sixteen points. This is a 4-net, impossible by Section 3.

## 6. Three crowded covers are also impossible

If there are at least four covers but fewer than two clean ones, choose three crowded covers C_1,C_2,C_3. The pair inequality of Section 4 forces N=14, all three e_i=1, and distinct crowded exceptional lines for the three covers. For C_1,C_2 every cross pair is accounted for by E: their one extra incidence each gives exactly sixteen pairs. Their dual line products F,G have exactly fourteen common points, all in E: at P_1 two F lines and one G line meet, at a distinct P_2 one F line and two G lines meet, and at every other base point one line of each class meets.

Let T be the product for C_3. Of the four F lines, three do not contain P_2. On each of these G has four distinct zeros, all in E, so T is proportional to G there. The proportionality constants agree at pairwise intersections except possibly the single pair meeting at P_1 where G vanishes. The graph on these three lines joining pairs where G is nonzero is connected (at most one missing edge), so the constant c is common. The difference T-cG is divisible by the three full-row linear forms.

On the remaining F line (the one through P_2), G has three distinct roots in E. At most one of them, namely P_1 if present, lies on another F line. Thus the remaining linear factor of T-cG vanishes at at least two distinct points of this row, forcing divisibility by the last F form as well. Hence T=cG+dF with both coefficients nonzero. At P_1 its nonzero linear term is proportional to G's simple linear term and therefore T shares G's line through P_1, contradicting disjointness as in Section 5.

This excludes three crowded covers. Since at least four distinct covers exist, either two clean or three crowded must exist, both impossible. Therefore N<=13, completing the theorem.

## 7. Exact checks and status

[TomoFour70.lean](../sims/TomoFour70.lean) checks the finite-field cross-ratio exclusion and three-slope obstruction by kernel reduction on Fin 17, together with the overlap and crowd-budget arithmetic. Lean 4.36.0-rc2, --error=hasSorry, all four PASS; only standard axioms (propext, Quot.sound, and Classical.choice for omega). The geometric arguments and the cited 4-net theorem are analytic; they are not represented as fully formalized.

Remaining mass-ten cases have Q heavy on both sides, simple light slices, and exceptional count 8 through 13. Further exclusion or an actual counterexample is needed before cap nine or mass204 nonexistence can be claimed. In particular, even a complete line-free weighted mass204 exclusion would still require the projection/lift issue for full lines away from a selected anchor to be settled. The original verified count is unchanged.
