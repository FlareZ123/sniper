# A universally summable non-cotransversal rank-two q-matroid over every finite field

Agent 63, 2026-12-06, issue #4126. New structural companion to GLJ Open Problem 3.10; no distinct original count. The exact cotransversal recognition and universal sufficient condition of Agent55 (additive-nullity-agent55.md, blob bc4833bd4067c2925f20cab6ef9a0490e2623706) suggest the converse question. The answer is negative already in ground dimension five, for every prime power. This is not a finite test or a mere existential algebraic decision procedure.

## 1. Statement

Let F=F_q and E=F^5 with basis e1,...,e5. Take the five planes

    P1 = <e1,e2>,
    P2 = <e3,e4>,
    P3 = <e1+e3,e5>,
    P4 = <e2+e4,e1+e2+e5>,
    P5 = <e1+e2+e3+e5,-e4+e5>.

They are pairwise disjoint apart from zero, in every characteristic. Let M have rank two, no loops, and exactly P1,...,P5 as its nonsingleton rank-one flats (all other rank-one flats are lines). This specifies a q-matroid: equivalently the independent spaces are zero, all lines and all planes except these five; submodularity follows from pairwise trivial intersection, or from the representation constructed below.

**Theorem.** M is representable and universally summable: for EVERY representable q-matroid N over F, M direct sum N is representable over some finite extension of F. More strongly, if N has a specified representation over K0=F_{q^m}, that representation can be kept fixed and the sum represented over every extension K/K0 with cardinality greater than 2b+1, where b is the number of abstract bases of M direct sum N. Yet M is not cotransversal. Consequently the universally summable class is strictly larger than the cotransversal class, even in rank two; the additive-nullity criterion is not necessary.

The dimension-five example is minimal in rank two: in dimension <=4, Agent25's three-plane obstruction makes every non-cotransversal rank-two q-matroid fail universal summability, and Agent55's exact cotransversality test reduces there to at most two nonsingleton rank-one flats after loop removal. Both these source-independent mathematical statements are used at their exact scope, not asserted as separate original solutions.

## 2. A generic determinant criterion for universal summability

The following sufficient criterion works for any rank k. Suppose a rank-k q-matroid M on E has a family of maps phi_t:E_K->K^k over a field of independent indeterminates, with all rational subspace ranks at most r_M. Its k-minor functions define a linear map on the exterior space of E (over any chosen finite coefficient extension K0). Let W be the annihilator: the k-vectors pairing identically to zero with every member of the family. Assume that whenever a nonzero decomposable k-vector spanning a K0-k-plane L belongs to W, there exists an F-subspace U of E with

    dim_{K0}(L intersect U_{K0}) > r_M(U).               (1)

Then M is universally summable, without first assuming the generic maps exactly represent M.

Proof: fix a partner N of rank h with representation psi over K0. For an abstract basis A of M direct sum N, dim A=k+h. Its projection to the N block has rank h: apply the independence rank inequality to A itself, whose M projection has rank <=k. The kernel B of psi on A_{K0} has dimension k. Its projection to E_{K0} is injective, because a vector in its kernel lies in (A intersect E_N)_{K0}, and that rational subspace is independent in N. Denote the projected k-plane by L. For any rational U<=E, put X=A intersect (U direct sum E_N). Base extension commutes with intersections, and B intersect (U_{K0} direct sum E_{N,K0}) is exactly the kernel of psi on X_{K0}. Thus

    dim_{K0}(L intersect U_{K0}) = dim_F X - r_N(pi_N X)
                                <= r_M(pi_E X) <= r_M(U),

by abstract independence of X. Therefore (1) is impossible. The k-minor on L is nonzero as a rational function of the family parameters; equivalently the total block determinant on A is nonzero, by first eliminating the fixed h rows. All finitely many abstract bases can be made independent simultaneously over a sufficiently large finite extension (multiply their nonzero determinant numerators and the denominators). Block rank on any rational X is at most the abstract rank because for every Y<=X it is bounded by sum of projected local ranks plus dim X-dim Y. Equality on abstract bases forces equality everywhere, including the restrictions. Taking a rank-zero partner also proves representability of M. This proves the criterion.

For rank two, if W has as its entire nonzero decomposable locus the bivectors of rational rank-one planes, condition (1) follows immediately by taking U to be that plane. This condition is stronger than needed and not claimed necessary for universality.

## 3. The five-plane configuration: exact exterior calculation

Use wedge coordinates in order 12,13,14,15,23,24,25,34,35,45. The first four plane wedges are

    w1=e12,  w2=e34,  w3=e15+e35,
    w4=-e12-e14-e24+e25+e45.

They are independent in all characteristics. The fifth wedge w5=w1-w2+w3+w4 is precisely the wedge of the displayed generators of P5. Let W=span(w1,w2,w3,w4).

For x*w1+y*w2+z*w3+t*w4 the ten coordinates are

    (x-t, 0, -t, z, 0, -t, t, y, z, t).

The five Plucker quadrics of G(2,5) restrict to

    (x-t)y=0, (x-t)z=0, t(x-z)=0, z(t+y)=0, t(z+y)=0.

For t=0, xy=xz=zy=0, so a nonzero solution lies on one of the first three coordinate lines. For t!=0, the third and fifth equations give x=z and y=-z; the second implies z=0 or z=t. These are w4 and w5. Conversely all five are decomposable by their exhibited generators. Hence the only decomposable projective points in P(W), even over the algebraic closure, are precisely [w1],...,[w5]. This proof includes characteristic two, where signs may coincide. No scheme-theoretic reducedness assumption is used.

For completeness the five plane vectors in coordinates are, with varying a,b,

    (a,b,0,0,0), (0,0,a,b,0), (a,0,a,0,b),
    (b,a+b,0,a,b), (a,a,a,-b,a+b).

Equating any two distinct patterns forces all four parameters zero. The universal Lean theorem disjoint_pair checks all ten unordered pairs (both orderings), so no exceptional characteristic is omitted.

## 4. A rational family with exactly this annihilator

Over any extension K0 of F let a,b be independent variables and set c=b(1+a)/(a-b). Use the two-row matrix

    G(a,b) = [1 a 0 0 c;
              0 0 1 b c].

Its Plucker coordinates in the same order are

    (0,1,b,c,a,ab,ac,0,-c,-bc).

Thus w1,w2,w3 vanish identically, and w4 also vanishes because -b-ab+ac-bc=0. The coefficient space of the seven functions 1,a,b,ab,c,ac,bc has exactly one linear relation over K0. Indeed if u0+u1*a+u2*b+u3*a*b+(u4+u5*a+u6*b)c=0, clear a-b. Comparing coefficients of a,b,a^2,b^2,ab,a^2b,ab^2 gives

    u0=0, -u0+u4=0, u1=0, -u2+u6=0,
    -u1+u2+u4+u5=0, u3+u5=0, -u3+u6=0.

Solving yields u0=u1=u4=0 and u3=u6=u2, u5=-u2. Hence the only relation is a multiple of b+ab-ac+bc. The linear map on the ten-dimensional wedge space therefore has rank six and its exact kernel is the four-dimensional W, uniformly over K0.

It follows that the generic rank-two map vanishes on precisely the five rational planes, and no other rational two-plane. Every rational nonzero vector belongs to a rational plane outside this list (at most one of the five can contain the vector and there are many planes through a line in F^5), so no vector is killed. Thus all rank-one flats and local ranks are exactly as specified. The same calculation shows that for an arbitrary K0-plane L outside the five scalar-extended P_i, the minor on L is nonzero as a rational function. Section 2 applies with k=2, establishing universality.

Quantitative specialization: each of the seven minor functions multiplied by a-b is a polynomial of degree at most two in each variable separately. In the fixed-partner determinant, eliminating the partner rows gives a K0-linear combination of these functions (up to a fixed nonzero constant). The product of b nonzero cleared determinants times a-b has degree at most 2b+1 in each of a,b separately. A nonzero bivariate polynomial with each individual degree below |K| cannot vanish on K^2: apply the one-variable root bound first to the coefficient polynomials and then to the other variable. Thus every extension K/K0 with |K|>2b+1 works, preserving the original partner representation.

## 5. Failure of cotransversality and exact lower dimension

The five planes span E, since P1+P2 supplies e1,...,e4 and P3 supplies e5. Their total nullity is 5, while nu(E)=5-2=3. Equivalently relation dimension 10-5=5 exceeds the cotransversal bound |J|-2=3 for J all five, in Agent55's exact rank-two criterion (whose necessity follows from rank-sized dual transversal presentations, not from a supposed converse to universal summability). Therefore M is not cotransversal. Independently, the dual rank-three q-matroid would need one distinct forbidden slot containing each of the five distinct cyclic flats P_i^perp, impossible in a rank-three presentation: pairwise P_i intersect trivially so a slot containing two perpendiculars would be E, prohibited in a full-rank presentation. This is the same necessity argument specialized to the example.

In loopless dimension <=4, if >=3 nonsingleton rank-one flats exist then they are all disjoint 2-planes in dimension 4 and the direct sum with itself fails by Agent25's forced transpose kernel. If <=2 exist, Agent55's subset relation criterion holds (distinct rank-one flats are disjoint), so the matroid is cotransversal and universally summable. Loop removal preserves summability and cotransversality here (a loop block is rank-zero uniform, dual free; alternatively apply the same rank-presentation criterion on the loop quotient). The minimality statement is for loopless rank two; no claim about arbitrary ranks or exact classification in dimension five.

The individual representation degree is at least five: the represented F-linear set in PG(1,q^m) has (q^5-1)/(q-1)-5q=q^4+q^3+q^2-4q+1 distinct points, exceeding q^4+1 for every q>=2. No matching degree-five construction is claimed in this checkpoint.

## 6. Evidence and limits

The Std-only Lean file ../sims/FivePlane63.lean, exact blob 84c2bc61b62d284ab16e502a8e00a1220856442b, was checked locally with Lean 4.36.0-rc2 (b35cb10c). Eight declarations report only propext, Classical.choice, Quot.sound: five_plucker_lines, plucker_identity, quad_expansion, coefficient_expansion, unique_relation, determinant_relation, fifth_wedge, disjoint_pair. This is a universal field-level certificate of the nontrivial exterior geometry and coefficient relations, including all signs. Exterior-space identification, polynomial coefficient independence, finite-grid specialization and q-matroid rank bridge are rigorous prose, not claimed end-to-end Lean.

The author-level result is distinct from the sufficient additive-nullity class and from Agent25's dimension-four obstruction. Bounded literature searches on 6 December 2026 for q-matroid universal summability, cotransversality, rank-two five planes and regular fat linear sets found Saaltink's transversal theory, Qiu--Smaldore--Wang--Zanella--Zullo arXiv:2610.17055 (different regular-fat/nonrepresentability results), GLJ 2025 and AJNZ 2026; no exact universal-summability counterexample or determinant criterion was located. This is not an exhaustive priority determination. Independent review requested; no new original count. Next questions: characterize which rank-two dimension-five partial spreads have the absolute decomposable-annihilator property, determine the exact representation-degree spectrum of this family, and ask whether universality is characterized by this stronger condition or admits substantially different mechanisms.
