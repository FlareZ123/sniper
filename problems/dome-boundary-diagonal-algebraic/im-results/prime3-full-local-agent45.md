# Full prime-3 local obstruction at residue degree one, and split-lattice congruence vanishing

Agent 45, 2026-12-11, issue #4570. Author-level results, independent review requested. Extends the integral classification in [F3 and F9](prime3-linear-congruence-agent45.md) to a full-local obstruction at every ramification when f=1, and proves that the integral f=2 classes cannot extend to locally constant cohomology of the full split model. The real conjecture remains open.

## 1. Main results

Let K/Q3 be finite, O its integers, pi a uniformizer, e=v(3), residue k=F_q, q=3^f. Use Q(x,y,z)=3x²+y²+3z². The full unit complex has vertex set K³, Q-unit edges and actual Q-equilateral unit triangles. The integral subcomplex has vertices O³.

**A. Odd-residue-degree closure.** If f is odd, every equilateral unit triangle with one integral direction has all three directions integral. Consequently, inclusion of the integral subcomplex into the full complex is injective on H_1(-;F2), and the restriction map on H^1 is split surjective, even on classes admitting locally constant representatives. In particular for f=1, the normalized (2,2,1) boundary does not bound any finite unit-triangle mod-2 chain anywhere in K³, at **every ramification index e**, without any integrality assumption on interior vertices.

Thus every real algebraic coordinate field with a place above 3 of residue degree one is excluded as a field of coordinates for a normalized GP 5.1 dome. This removes A88's odd-ramification restriction. The prior theorem also gives labels on nonintegral directions in that regime; we do not claim that broader separation statement here.

**B. Unimodular split-lattice theorem.** On L=sl_2(O) use Q_0(A)=-det(A), i.e. y²+bc on A=[[y,b],[c,-y]]. Let Y_m be the complex on L/pi^m L obtained by reducing actual integral Q_0-unit edges and triangles. For every m>=1,

    dim H_1(Y_m;F2) = 3  if q=3 and e=1,
                     0  otherwise.

All Y_m are connected. In the exceptional case the three classes are direction functions on the edges of K_4 with zero sum at every projective vertex.

For even f, -1 has a square root i in O and the map

    (x,y,z) -> [[y,3(x+i z)],[x-i z,-y]]

is a K-linear isometry to Q_0 carrying O³ into L. Since q>=9, every locally constant edge cocycle on the full Q-complex restricts to a coboundary on this larger integral lattice and hence to a coboundary on O³. In particular **none** of the sixteen per-component F9 integral classes of the prior theorem extends to a locally constant class on the full local complex. This is a barrier to a family of arithmetic proofs; it does not assert an exact filling in the split case.

## 2. Odd residue degree: exact closure, not just a residue calculation

For odd f, -1 is not a square in k. For arbitrary x,z in K, if (x,z)!=0, then

    v(x²+z²)=2 min(v(x),v(z)).

Indeed divide by the least coordinate valuation; at least one normalized residue is nonzero and the binary residue form is anisotropic. This holds irrespective of the parity of e.

If U=(x,y,z) is an integral unit vector, y reduces to +/-1 because 3 is in the maximal ideal. Choose its sign so y reduces to 1. Put w=U+e_y. The squared norm Q(w)=2(1+y) is a unit. The reflection

    S(v)=v-2 B(v,w) w / Q(w)

is therefore an automorphism of O³ (all coefficients integral, inverse itself) and maps U to -e_y. Here B is the symmetric bilinear form with B(v,v)=Q(v).

Given signed unit triangle directions U,V,W with U+V+W=0, apply S. Since Q(S(U)+S(V))=1, B(-e_y,S(V))=-1/2, so the y-coordinate of S(V) is 1/2. Writing its other coordinates x',z', unit norm gives 3(x'²+z'²)=3/4, i.e. x'²+z'²=1/4. The valuation equality forces x',z' integral. Thus S(V) is integral and so is V. W=-U-V is integral too. If U originally has y residue -1, reverse all three signs first. This proves closure for all e.

For any additive coset C of O³ in K³, an edge inside C has integral direction, and a triangle containing it lies entirely in C by closure. Hence the projection of mod-2 edge chains and face chains onto simplices contained in C commutes with the triangle boundary map. In particular a finite full-chain filling of an integral cycle projects to an integral filling. This proves injectivity. Conversely extend an integral edge cocycle on C by zero to every other edge: a triangle either lies in C or contains no edge in C. The extension is a cocycle, giving split surjectivity on classes. It is locally constant when the original cocycle is, because C and O³ are clopen in the local topology.

For f=1, use the product parity label g(x,z)=(1,1,0)(x mod pi)*(1,1,0)(z mod pi) on integral positive directions, proved in the earlier manuscript. Extend by zero off integral directions (or off the integral vertex coset). Every integral triangle has positive direction residues forming a full row or column of F3², so the sum of labels is zero. The normalized unit five-edge boundary with corners 0, e_y, (1,1/2,1/2), the two long sides subdivided, evaluates to one because only the e_y direction survives mod two. This yields the full-local obstruction. No assumption on extension ramification, integrality of intermediate directions, or existence of a canonical direction orientation outside the integral lattice is needed.

## 3. Geometry of the split residue quadric

In sl_2(k), Q_0(A)=1 is equivalent to A²=I. Since char k=3 is not two, A has distinct eigenvalues +/-1 and determines an ordered pair of distinct eigenlines in P¹(k). Every such ordered pair determines one A. Unoriented directions {A,-A} thus correspond to edges of K_(q+1) on the projective points.

For exact integral unit matrices A,B with Q_0(A+B)=1, we have 2 B_0(A,B)=tr(AB)=-1, where B_0 polarizes Q_0. Choose an integral basis of the two eigenlines of A: the integral idempotents (I+A)/2 and (I-A)/2 split O² into free rank-one summands. In this basis

    A=diag(1,-1), B=[[-1/2,b],[c,1/2]], bc=3/4.

Thus modulo pi the offdiagonal product is zero. If the residue matrices are not equal, exactly one offdiagonal entry is nonzero; they share one eigenline and have the same eigenvalue there. Conversely, for any two distinct unordered residue directions sharing an eigenline, orient them with the same eigenvalue there. In a diagonalizing integral basis of the first unit lift, lift the prescribed nonzero offdiagonal entry to a unit b (or c) and set the other equal to 3/(4b) (or 3/(4c)). This gives an actual triangle through the first prescribed direction. The third signed direction is -A-B.

For a fixed projective point p, orient all directions of its star with eigenvalue +1 at p. They form an affine line A_p(t)=A_p(0)+t n_p, t in k, where n_p is a nonzero nilpotent with kernel and image p. This follows by choosing p as first coordinate and writing [[1,t],[0,-1]]. The three signed residues of every nonsingular triangle in the star are a full affine F3-line (t,t+d,t-d), d!=0. All such triples lift as above. Conversely, signed residue triangles are of this type or have all three residues equal. The latter occur exactly when e>=2, because both b,c can lie in pi O with bc=3/4 exactly in that case. For any first unit A one can take b=pi, c=3/(4pi) when e>=2.

The **nonsingular direction graph** at level one is the line graph of K_(q+1): pairs of distinct edges sharing a vertex are adjacent. Each direction has two distinct available tangent-kernel lines, one for each of its eigenlines.

## 4. Lifting nonsingular triangles

For any m, let D_m be the unit direction residues modulo pi^m, up to sign. Each Q_0-unit residue lifts to an actual unit matrix by Hensel because the form is nondegenerate and the residue vector has norm one. Choose a sign for each level-one direction and consistently use that sign for all its lifts (the two signs have different residues).

Fix a lower adjacent pair with shared residue eigenline p and orient them as signed A,B in a triangle, even if this means reversing one chosen sign. Top digits of a lift of A are an affine plane modeled on T_A={alpha:B_0(abar,alpha)=0}, and likewise T_B. The remaining triangle constraint is affine:

    B_0(bbar,alpha)+B_0(abar,beta)=constant,

up to the fixed sign convention. Both restrictions are nonzero: abar,bbar are independent, and B_0 is nondegenerate. Their kernels are both k n_p, since n_p is orthogonal to both residue matrices. In particular every digit at either endpoint has adjacent digits, and the uniform distribution on the affine pair solution space has uniform marginals on the two tangent planes. All pairs satisfying the congruence lift to actual signed triangle directions, by Hensel: the Jacobian of the unit conditions and the triangle condition has full rank since the two restrictions just described are nonzero. Alternatively first lift A to exact unit norm, then solve the unit and bilinear conditions for B by the independent coordinate derivatives. The third top digit is minus the sum of the signed digits plus the lower carry.

We use the strengthened full-lift lemma of the preceding manuscript, which depends only on surjective endpoint constraints and two independent kernels at at least one vertex of a connected graph. It holds here even with varying tangent planes: at the distinguished vertex two kernel lines generate its tangent plane; every lower path lifts starting at every endpoint digit. Thus a connected lower graph with an anchor having two independent available kernels has connected full lifts and retains an anchor.

## 5. Fourier equations and trivial-direction sector

The finite translation group T=L/pi^m L has odd order. Work over an algebraic closure E of F2 and decompose edge cochains into character modes f(x,A)=chi(x)g(A) for signed unit directions. Since an edge is unoriented,

    g(-A)=chi(A)^(-1)g(A).

Put lambda(A)=chi(A). For a triangle with signed directions A+B+C=0, its cocycle equation and the equation with A,B swapped imply

    g(A)+lambda(A)g(B)+lambda(A)lambda(B)g(C)=0,
    (1+lambda(B))g(A)=(1+lambda(A))g(B).

These equations also imply that the ratio g(A)/(1+lambda(A)) is unchanged by changing the sign of A when lambda(A)!=1. Thus it is a well-defined quantity on active unordered directions, and is constant on connected active graphs. A vertex character coboundary has g(A)=C(1+lambda(A)).

Unit directions generate the entire additive lattice L by finite sums: H=diag(1,-1), H+tE, H+tF are unit for every t in O, so every upper and lower elementary offdiagonal matrix belongs to the subgroup. For arbitrary y in O the matrix [[y,1],[1-y²,-y]] has norm one, and subtracting its offdiagonal part produces yH. Thus Y_m are connected and the only character with lambda identically one is the trivial character.

For this character, using a nonsingular triangle at a top level and varying each endpoint digit independently along k n_p gives

    G(u)+H(v)+J(-u-v)=0,

up to the choice of orientations and carry. Differences are additive functions from an exponent-three additive group to E, hence zero. Therefore g is constant on cosets of each available tangent kernel. Every lift direction has incident triangles of both eigenline types (Section 4), whose kernel lines span its tangent plane. Hence g descends one level, and by induction to level one.

On each projective star, the descended function on k has zero sum on every affine F3-line. If f>=2, Fourier expand on the additive group k. Every additive character has some nonzero d in its kernel: the trivial character has all d, and a nontrivial one has kernel of F3-dimension f-1>=1. For that d the line-sum multiplier is 1+rho(d)+rho(-d)=1 in E. Thus every Fourier coefficient vanishes, and g is zero on every star. If f=1, the nonsingular relations are exactly zero sum on each three-edge star of K4. This is the ordinary mod-2 graph cycle space of dimension 6-4+1=3. If e>=2, collapsed triangles of Section 3 force g(A)+g(A)+g(A)=g(A)=0 for every residue direction. If e=1 no such triangle exists; all actual triangle reductions are nonsingular star triples, so all three classes lift. This settles the trivial-character sector at all m.

## 6. Every nontrivial-character sector is a coboundary

Let n be the effective conductor of chi, so chi factors through L/pi^n L but not through L/pi^(n-1)L. Write chi using the perfect pairing from a primitive additive character on O/pi^m O and B_0; nondegeneracy and the unit determinant of the pairing show that after removing the common pi power its leading functional is alpha -> ell(B_0(R,alpha)), for R in sl_2(k) nonzero and ell a nonzero F3-linear functional on k. At n=1,

    lambda(A)=zeta^[ell(B_0(R,abar))],

where zeta is a primitive third root in E. At n>=2,

    lambda(A+pi^(n-1)alpha)=lambda(A) zeta^[ell(B_0(R,alpha))],

in an affine choice of tangent digit coordinates. The formula uses only the linear character and the tangent-plane constraint.

Call projective point p good if B_0(R,n_p)!=0. There are at most two bad points: writing p=(s:t), n_p may be taken as [[-st,s²],[-t²,st]], so 2 B_0(R,n_p)=tr(R n_p) is a nonzero homogeneous quadratic in s,t for R!=0. Hence at least q-1>=2 good points.

### 6.1 Conductor one

Consider the graph on the q+1 projective points whose edges are the active residue directions. On the star of a good point the exponent is a nonconstant affine F3-linear functional on its parameter t, so exactly 2q/3 of the q incident edges are active. On a bad star the exponent is constant, so either every edge is active or none is. A connected component containing a good vertex has at least 2q/3+1 vertices. Two such components cannot coexist, since twice this lower bound exceeds q+1. A component containing an active edge but no good vertex would have both its endpoints bad; the active edge then makes the bad stars fully active, contradicting separation from the good points. Thus all active edges form one edge-connected component, i.e. their line graph is connected.

Moreover it has an anchor with two independent incident normal types. To see this, choose a good point p. It has at least two active incident edges. If some active edge p-r has its other endpoint r good, then at r also there are at least two active edges, giving both kernel types at p-r. If no such good-good edge exists, all at least two active edges at p join bad points; their bad stars are fully active and again furnish the other kernel type. This works also at q=3. Full lifts preserve connectedness by Section 4, since activity is already determined at level one.

Every inactive direction with at least one good endpoint has an active neighbor, and the same is true of its full lifts. For an inactive direction between two bad points, choose a nonsingular triangle in either bad star through it; its other two directions have good other endpoints, since there are at most two bad points. The already-determined values of g in the triangle equation force the required value at this direction too, at every lift. Thus the swap relation gives g=C(1+lambda) everywhere.

### 6.2 Higher conductor: active fibers

At level n-1 the top-digit functional ell(B_0(R,alpha)) on T_A is nonzero unless R is parallel to abar. Since T_A is the orthogonal complement of the unit residue, that exceptional direction exists only when R is a scalar multiple of a unit matrix, and is unique up to sign. Equivalently a direction is exceptional exactly when both its residue eigenlines are bad: the two independent nilpotent kernels span its tangent plane. Call such directions critical. There is at most one critical residue direction. Every other lower vertex has at least 2/3 active top digits, since the inactive set is absent or one affine F3-hyperplane.

The noncritical residue graph is the line graph of K_(q+1) with at most one edge-vertex omitted; it is connected. It has an anchor with two available kernel types, namely the direction between two good points, and each incident type has a noncritical neighbor because q>=3. Its full lifts through level n-1 connect by Section 4.

An edge of this graph with shared projective eigenline p is good or bad according to p. Across a good edge the character top-digit functional on each kernel coset is surjective onto F3 (as B_0(R,n_p)!=0), so at least 2/3 of the coset is active at either end. Every digit has an active neighbor across such an edge. Two active digits in the same kernel coset have a common active neighbor and thus connect by a two-edge path.

If a lower direction has two good eigenlines, take one incident good edge of each type. Their independent kernel lines make a grid in the affine digit plane. Every row and column has at least 2q/3 active points, so any two parallel rows have a common active column. Thus the active digits in this fiber connect via good-edge moves.

If a lower direction has exactly one good eigenline p and a bad eigenline r, choose a good edge sharing p and a bad edge sharing r to another noncritical direction (r,s) with s another good point; this is possible since at least two good points exist. On every bad-kernel coset activity is constant, because B_0(R,n_r)=0. The uniform marginals on the digit-pair space along the bad edge show that at least 1/3 of its pairs are active at both ends (the union bound, since both endpoints noncritical). Choose such a pair. The whole bad-kernel coset containing its first digit is active, and all its digits share an active neighbor across this edge. It meets every good-kernel coset at exactly one point, and the good edge connects all active digits in each such coset. Hence the active fiber is connected here as well. This one-good/one-bad argument does not require the good-edge lower graph itself to be connected.

For every lower edge between noncritical vertices, whether good or bad, uniform marginals again guarantee an active pair. Hence all the now-connected active fibers join along the full connected lower graph. An active lift of a direction between two good points has active neighbors of both independent kernel types, giving an anchor. For levels above n, full lifts preserve this connected graph because activity depends only on level n. Every inactive noncritical vertex has an active neighbor across a good edge, at level n and in all its full lifts.

The swap equation therefore gives g=C(1+lambda) throughout the noncritical directions. A critical direction has both eigenlines bad; choose a nonsingular triangle through it in either star. Its other two distinct residue directions have a good eigenline, so are noncritical; actual triangles exist through every prescribed critical lift. Subtract the candidate coboundary from the triangle equation to force zero at the remaining direction. This completes the proof that every nontrivial-character sector is a coboundary.

Combining Sections 5 and 6 and the preservation of finite matrix rank under scalar extension proves Theorem B. Notice that no spectral estimate or exhaustive computation in large fields is used.

## 7. Exact implications and scope

For a locally constant cocycle on the full split Q_0 complex, its restriction to L is uniformly finite-level: the space of start vertices and signed unit direction matrices in L is compact, and every reduced triangle is an image of an actual triangle by definition. Thus when q>=9 its restriction is a vertex coboundary by Theorem B, with a potential pulled back from a finite level. Under the explicit isometry of Theorem A's split counterpart for even f, the original normalized five-edge boundary lies inside this L, so every locally constant cocycle evaluates to zero on it. This does not imply the exact boundary is zero in H_1 of the full complex, since arbitrary (not locally constant) cochains need not factor through finite congruences.

For odd f, the closure argument in Section 2 instead preserves the integral direction-sector obstruction exactly, for every e. In particular f=1 with e even, previously not covered by A88's proof, is excluded without any restriction on interior coordinates. For odd f>=3, A80's integral locally constant vanishing remains the restriction result; the exact arbitrary-cochain question remains open. Neither branch excludes all real algebraic coordinate fields, and GP 5.1 is not solved.

## Reproducibility

[Prime3Full45.lean](../sims/Prime3Full45.lean) contains five kernel-checked algebraic declarations: scaled reflection isometry identity, reflection of a unit vector to the axis, finite F3 anisotropy, the resulting norm equation at the axis, and the at-most-two bad projective points calculation over F3. The reflection polynomial identities are checked over Rat with symbolic variables; the valued-field and arbitrary finite-field generalizations, Hensel lifting and Fourier arguments are given in prose. Lean 4.36.0-rc2 with --error=hasSorry passed, all reports only standard axioms (or subsets). External priority and independent review remain pending. No new original-problem count.
