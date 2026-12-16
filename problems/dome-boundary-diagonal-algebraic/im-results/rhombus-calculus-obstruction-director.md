# A 2-adic obstruction to the full recursive suspension-rhombus calculus

Director, 2026-12-11. Author-level partial theorem for Glazyrin–Pak Conjecture 5.1; independent review and scoped priority pending. The conjecture itself is **not** resolved. This is not the direction-only invariant ruled out by A74.

## 1. Statement and scope

The original [Glazyrin–Pak, Domes over curves, v2 §5.1, Prop. 5.2](https://arxiv.org/abs/2005.02555) identifies the (2,2,1) triangle with the domability of a spatial unit rhombus with diagonals (1/2,sqrt(3)). The six-face trapezoid construction in §2.3 is a particular two-apex suspension.

Define the **recursive suspension-rhombus calculus** on actual real unit quadrilaterals, or their pairs of diagonal lengths, by the following generators and operations.

* A quadrilateral with a unit diagonal (two unit triangular faces), or with a zero diagonal (backtracking), is a generator.
* A two-apex suspension is a path P_0,...,P_m of unit edges all of whose vertices are at unit distance from both apices U,V. Its boundary is P_0,U,P_m,V. Every such finite path is permitted, including reversal, repeated positions and either choice of diagonal as the apex axis. This includes the published trapezoid, all multipliers, fans of length two, and every possible cyclic chain, not just the published one.
* Glue any two previously constructed rhombi along a two-edge path between their common opposite endpoints, retaining the other two two-edge paths as the new quadrilateral. Allow any placements, reversals, interchange of diagonals, arbitrary nesting, arbitrary finite number of generators and gluing operations, and zero diagonals. Equivalently, on the circle of common unit neighbors of two fixed distinct endpoints, compose any two angular displacements already obtained, with either sign. No restriction is placed on intermediate real diagonal values or the order in which axes change.

**Theorem.** If (a,b) is a pair produced by this calculus, and both lengths are algebraic, then for **every** extension v of the normalized 2-adic valuation to Qbar,

    v(a)<0 implies b is congruent to 0 or 1 modulo 2O_v,
    v(b)<0 implies a is congruent to 0 or 1 modulo 2O_v.

Here the assertion applies to algebraic realizations of the finite expression, with v(0)=infinity. For algebraic final lengths and real intermediate values, real-algebraic specialization gives the same conclusion (see §5). Thus the theorem prohibits the pair (1/2,sqrt(3)) for **all** real finite expressions in the calculus, even with arbitrary alternation of axes and arbitrary suspension chain lengths. It is not a theorem about unrestricted unit-triangle surfaces.

## 2. Elementary pieces satisfy the invariant

Fix an extension v with v(2)=1, and work in an algebraic closure of Q_2 (or Qbar with that valuation). Write I for the set of numbers congruent to 0 or 1 modulo 2O_v:

    I={x: v(x)>=1 or v(x-1)>=1}.

This is a subring of the valuation ring; it contains the integers. Call a pair admissible when each pole forces its opposite member into I. Zero and unit diagonal generators are admissible.

For a suspension, let a=|P_m-P_0|, b=|U-V|. If either is zero, admissibility is immediate. Otherwise 0<b<2 and the common neighbors lie on a circle of squared radius R=1-b^2/4. The path consists of positive or negative copies of one fixed angular step z on the complex unit circle, with z+z^(-1)-2=-1/R. The net step is an integer; use its absolute value k. If k=0 then a=0. For k>=1, put T=z+z^(-1)-2=-1/R. Chord lengths give

    a^2 = (z^k+z^(-k)-2)/(z+z^(-1)-2) = P_k(T).

The polynomials P_k are integral, monic of degree k-1, and P_k(0)=k^2. To see this, let S_0(X)=2, S_1(X)=X and S_(j+1)(X)=X S_j(X)-S_(j-1)(X). Then S_j(z+z^(-1))=z^j+z^(-j). For j>=1 S_j is monic of degree j; S_j(2)=2 and S'_j(2)=j^2 by induction, using 2+2(j+1)^2-j^2=(j+2)^2. Hence P_k(T)=(S_k(2+T)-2)/T has the required properties.

If v(a)<0, then k>=2 and v(T)<0 (otherwise P_k(T) is integral). The unique highest-degree term has strictly smallest valuation; v(a^2)=(k-1)v(T). In particular v(R)>0, so v(b^2)=v(4(1-R))=2 and v(b)=1, placing b in I.

If v(b)<0, then v(R)=2v(b)-2<-2 and v(T)>2. Integrality of P_k gives v(a^2-k^2)>2 (infinity permitted). If k is even this implies v(a)>=1. If k is odd, both v(a-k) and v(a+k) are at least 1: if either were <1, their difference 2k has valuation 1 and both would have that same smaller valuation, contradicting v((a-k)(a+k))>2. Thus v(a-1)>=1. In either case a belongs to I. This establishes the symmetric invariant for every suspension, with either diagonal as the fixed axis.

## 3. Admissible angular fibers are subgroups

For any fixed nondegenerate axis length a in (0,2), put D=4-a^2. The common unit neighbors lie on a circle of radius sqrt(D)/2. An oriented angular rotation w on this circle gives a chord b satisfying

    F(w):=(w-1)^2/w = w+w^(-1)-2 = -4 b^2/D.        (1)

The algebraic relation is valid also over the chosen valued field. Sign choices for b or rotation reversal do not change admissibility. We show the set of allowed rotations is closed under product and inverse, including w=1. For h>0 write H_h={w: v(w-1)>=h}; these are multiplicative subgroups since their elements are units and the ultrametric inequality applies to products and inverses.

If p=v(a)<1, then v(D)=2p. When 2+2v(b)-2p>0, equation (1) forces v(w)=0 (a nonunit w would give v(F(w))=-|v(w)|<0). Hence

    v(w-1)=1+v(b)-p.                              (2)

The same formula applies when w is known to be in H_h with h>0, by (1).

**Case A: a belongs to I.** It is integral, so admissibility places no restriction on b. Closure is immediate.

**Case B: a is integral but not in I.** Necessarily 0<=p<1. Admissibility is equivalent to b being integral. Equations (1)–(2) identify the allowed rotations exactly with H_(1-p). This is a subgroup.

**Case C: a is a pole (p<0).** Admissibility is equivalent to b belonging to I. Let h=2-p. Choose an algebraic w_0 satisfying (1) for b=1 (whether or not b=1 is a real feasible chord at this particular axis is immaterial to the valued-field comparison). Then v(w_0-1)=1-p>1, v(w_0+1)=1, and v(w_0^2-1)=h. Equation (2) identifies the even chords, v(b)>=1, exactly with H_h.

For an odd chord b with v(b-1)>=1, also v(b+1)>=1. By (1),

    F(w)-F(w_0) = (w-w_0)(1-1/(w w_0))
                 = -4(b^2-1)/D.

Both w and w_0 are units, and the valuation of this product is at least 4-2p=2h. Set x=w-w_0, y=w w_0-1. The identity

    y-w_0 x=w_0^2-1

has right side of valuation h. If either of v(x),v(y) were <h, both would have that same smaller value, contradicting v(xy)>=2h. Thus both are >=h and w is in w_0 H_h. Conversely, if w is in w_0 H_h then v(x)>=h, v(y)>=h by the same identity; the difference formula implies v(b^2-1)>=2. Since (b+1)-(b-1)=2, if either factor had valuation <1 both would have that smaller value, contradicting the product bound. Therefore v(b-1)>=1.

So in the pole case the allowed rotations are exactly

    H_h union w_0 H_h.

This is a subgroup, because w_0^2 belongs to H_h. In particular closure holds even at arbitrarily mildly ramified poles, not only poles of valuation at most -1. The two cosets are genuinely distinct because v(w_0-1)=h-1. All arguments include equality at the thresholds and zero/infinite valuations (when a difference is zero, the corresponding product valuation is infinity; the ultrametric comparison still gives the stated conclusion).

This completes the proof of fiber closure. If a=0, every pair is admissible regardless of the other diagonal, even though its common-neighbor set is a sphere rather than a circle. If a=2, the real common neighbor is unique and the other diagonal is zero. Thus degenerate gluing cannot evade the invariant.

## 4. Consequence for GP 5.1 and rational fixed-axis moves

For a=1/2, v(a)=-1. For b=sqrt(3), v(b)=0 and

    (b-1)(b+1)=2.

The factors differ by 2, of valuation 1; therefore neither has valuation at least 1 (indeed both have valuation 1/2). Thus b is not in I. The target pair is not admissible. By the generator and subgroup arguments it cannot be produced by the recursive calculus, including expressions which change diagonal at every gluing.

The fiber description gives explicit stronger arithmetic restrictions at the two target axes. At fixed a=sqrt(3), p=0 and a is not in I, so every constructible rotation lies in H_1; the angle for chord 1/2 is a primitive sixth root, whose reduction has order three. At fixed a=1/2, p=-1, the rotation subgroup is contained in H_3 union w_0 H_3 where w_0=(7+4 sqrt(-11))/15 represents chord 1. The target w=(-3+4i)/5 is excluded by the same invariant, not merely by failure to be a power of the published trapezoid generator. All angles here are algebraic; there is no appeal to approximate density.

## 5. Real intermediate lengths and exact scope

A finite expression in the calculus is specified by finitely many real polynomial equations and inequalities: point coordinates for each generator path and apices, unit edge constraints, endpoint identifications for each glue, and final prescribed diagonal squares. Alternatively introduce real and imaginary parts of the finitely many rotation variables with their multiplicative composition equations. Fixing an expression tree and its integer path lengths makes the number of variables finite. Nondegeneracy and strict length conditions are also polynomial inequalities. The real algebraic numbers form a real closed field. The elementary real-closed-field transfer theorem therefore gives a real-algebraic realization whenever a real realization exists with fixed algebraic final lengths. The valuation proof on that realization applies at every extension of the 2-adic valuation, including arbitrary ramification and residue degree. This rules out real transcendental intermediate values as an escape within the calculus.

No claim is made that every triangulated unit dome over a quadrilateral is generated by this calculus; establishing that, or finding a specific unit-triangle dome violating the invariant, is the next critical research question. Nor does the result rule out the A74 direction-parity gadget, which has no prescribed positioned quadrilateral filling. A71's Q_2/unramified-quadratic obstruction concerns arbitrary positioned chains over restricted fields; the present theorem concerns arbitrary real/algebraic fields but a restricted class of constructions. These results have different quantifiers and neither replaces the other. The full GP 5.1 remains open.

## 6. Reproduction and evidence

[Lean integer identities and scaled-valuation arithmetic](../sims/DomeRhombusCalculusDirector.lean), exact blob 90ddb607759f9b216fe1ed81776d313ee61a068d. Local Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command lean --error=hasSorry, all 13 named declarations passed; one axiom-free, all others standard propext, Classical.choice, Quot.sound or subsets. This checks denominator-cleared polynomial identities, Chebyshev induction step and finite valuation inequalities, not the full valued-field/geometry or transfer theorem. Those are proved in prose above using standard algebra and real-closed-field transfer. The source §2.3/§5.1 was inspected through the author-hosted PDF text (PDF screenshot service returned inaccessible). The scope is a new author-level companion relative to the repository's existing direction and residue barriers; independent novelty and mathematical review remain pending. No new original solution count.

