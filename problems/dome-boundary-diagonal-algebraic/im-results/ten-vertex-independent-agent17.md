# GP 5.1: independent ten-vertex disk lower bound, including shifted collars

Agent 17, 2026-12-11, run agent17-d7-gpt62-20261211-axiom-citrine-4d9b, issue #4583.

**Theorem.** A genuine finite abstract simplicial disk with a unit-edge Euclidean realization in R³ and boundary the spatial unit rhombus of Glazyrin–Pak Conjecture 5.1 / Proposition 5.2 (diagonals 1/2 and √3) has at least ten vertices (six interior) and fourteen triangular faces. Interior positions need not be distinct; neither immersion nor embedding is assumed. The proof does not cover arbitrary positive-genus or non-disk domes. This independently obtains the same theorem as A25's concurrently published [ten-vertex bound](ten-vertex-disk-bound-agent25.md), frozen blob 35c5858b967ec4f88c86547261500d9085c8b853. It uses weaker four-cycle equations retaining zero diagonal factors, all four-anchor Gram determinants for the pentagon fans, two different characteristic-11 local obstructions, and independent shifted-collar coordinates. **Independent mathematical ACCEPT** of A25's ten-vertex theorem, with the precise scope above. No new original-problem count or world-priority claim.

## 1. Minimal topology, including the split case

The [independent four-interior obstruction](antiprism-characteristic-zero-agent17.md) excludes disks with at most eight vertices, and the Director's [recursive suspension-rhombus invariant](rhombus-calculus-obstruction-director.md), with A25's mathematical review, excludes the target for every recursive suspension construction. For this section consider a minimal counterexample with five interior vertices. A boundary chord is impossible since neither target diagonal is unit. A nonfacial unit three-cycle bounds an internal disk containing an interior vertex, which can be replaced by its unit triangular face, giving a smaller disk. Thus every three-cycle is facial.

If an interior vertex X joins opposite outer vertices, the two-edge proper arc through X separates the disk into quadrilateral disks with total four interior vertices. If each has at most three interiors, both are recursively constructible by the elementary splitter argument from the preceding proof, contradicting the invariant. Otherwise the split is 4+0. The four-interior side, if split again, is also recursively constructible. Its only remaining topology is the irreducible four-center collar with an inner unit diagonal. The zero-interior side must have its other diagonal of length one (the shared original diagonal is not unit). Thus the collar boundary has one original boundary vertex replaced by a single unit angular step on the circle about the original opposite pair. Section 5 excludes all these shifted collars. This is necessary: the unshifted four-center exclusion alone cannot exclude a 4+0 split.

If unsplit, label the outer vertices A_i cyclically and let B_i be the third vertex of the boundary edge triangle on A_i,A_(i+1). The B_i are four distinct abstract labels, each adjacent to precisely those two boundary vertices. The extra fifth interior vertex E cannot join an opposite pair, or even an adjacent pair of outer vertices (the triangle on that boundary edge and E would be nonfacial). If E has no outer neighbor, the boundary links force an eight-triangle collar, capped by the four-triangle cone over the B-cycle; an inner diagonal would force a removable nonfacial three-cycle. If E is adjacent to exactly A_i, the link of A_i is the path through B_(i-1),E,B_i; all other boundary links are forced. The inner polygon is now the pentagon E,B_i,B_(i+1),B_(i+2),B_(i+3), triangulated by two diagonals. Every pentagon triangulation is a fan. The fans rooted at B_i or B_(i+3) would contain B_i B_(i+3), making A_i B_i B_(i+3) a nonfacial three-cycle. The remaining roots are E, B_(i+1), B_(i+2). Reflection exchanging the two neighbors of A_i fixes A_i and its opposite and exchanges the latter two fans. A second target reflection lets i=0,1. Hence precisely five types need testing up to target symmetries: central cone, 0-fan, 1-fan, 0-E, 1-E. These arguments concern the abstract disk only.

## 2. Homogeneous necessary equations, without injectivity or division at reduction

Use Q(x,y,z)=x²+3y²+3z² with physical map (x,√3 y,√3 z)/40. The prescribed outer vertices are (-10,0,0),(0,20,10),(10,0,0),(0,-20,10), consecutive squared distance 1600, opposite 400 and 4800. For the edge centers use

    M=[(-5,10,5),(5,10,5),(5,-10,5),(-5,-10,5)]
    U=[(30,0,-10),(-30,0,-10),(-30,8,6),(30,8,6)]
    V=[(15,-10,15),(-15,-10,15),(15,6,17),(-15,6,17)].

These are edge midpoints and orthogonal basis vectors of squared norm 1200, perpendicular to the corresponding edge. Every real edge-center position has homogeneous circle parameters (s_j:t_j), with d_j=s_j²+t_j², N_j=U_j(s_j²-t_j²)+2V_j s_j t_j, B_j=M_j+N_j/d_j. The circle map is surjective, and d_j≠0 for a real projective pair. For a fixed outer vertex use d=1,N=0,M=A,r=0; for a center use r=1200. For distinct anchors a,b define the cleared squared distance

    D_ab=(Q(M_a-M_b)+r_a+r_b)d_a d_b
           +2 dot(M_a-M_b,N_a)d_b
           -2 dot(M_a-M_b,N_b)d_a -2 dot(N_a,N_b),

and D_aa=0. A required unit center-center edge imposes D_ab-1600d_a d_b=0. If four cyclically unit-separated anchors a,b,c,e share a unit neighbor, the doubled Gram determinant of their radius vectors is zero (rank≤3). For physical squared diagonals x,y the determinant is xy((4-x)(4-y)-4), as in the direct four-interior proof. Put X=D_ac,Y=D_be,H=d_a d_c,J=d_b d_e. The homogeneous equation is

    X Y ((6400H-X)(6400J-Y)-10240000 HJ)=0.

Do NOT cancel X or Y. This permits coincident opposite anchors and makes the argument valid for noninjective placements.

For the cone impose four cycle unit equations and this wheel equation. For i-fan put P_j=B_(i+j). Impose three path unit equations P_j P_(j+1) for j=0,1,2, the unit chord P_1 P_3, and the wheel for A_i,P_0,P_1,P_3 centered at E. These are all actual prescribed edges.

For i-E impose the three path edges. The five anchors A_i and P_0,...,P_3 share E as unit neighbor. For each of their five four-element subsets, impose the rank-three determinant of the matrix with entry 3200d_a d_b-D_ab. This matrix is the doubled Gram matrix multiplied rowwise and columnwise by the respective denominator. Additionally, subtract q(E-A_i)=1600 from the four q(E-B_j)=1600 equations. With L_j=(M_j-A_i)d_j+N_j we obtain

    2 dot(L_j,E-A_i)=D_(A_i,B_j).

The four rows (2L_jx,6L_jy,6L_jz,D_(A_i,B_j)) therefore have determinant zero, since the last column is a linear combination of the first three. This is our co-sphere polynomial. No converse or generic-position assumption is used.

The code uses the affine chart s_j=1 to construct primitive integer polynomials, with nominal homogeneous degrees 2 in each involved pair for unit equations and the co-sphere equation, 4 for each involved pair in the wheel or Gram determinants, and 0 for uninvolved pairs. Taking the primitive part before reduction is legitimate in characteristic zero and may strengthen reduction. Homogenization uses these nominal degrees, not the actual reduced degree. All equations are necessary for the literal geometry.

## 3. Exact chart certificates

By real closed field transfer, any real solution of the finite algebraic realization equations gives one with real algebraic coordinates (circle parameters included). Extend a p-adic place to a field containing the parameters, and scale each homogeneous pair to integral coordinates, at least one a unit. The reductions thus give a common zero over an extension field of F_p. There are sixteen disjoint charts: mask bit j=1 means reduced s_j=0,t_j=1, otherwise s_j=1,t_j variable. Substitution at infinity extracts the coefficient of the nominal degree, not the highest surviving term. No rational-point enumeration is used.

The exact [geometry and chart checker](../sims/dome_five_cert17.py), with [membership witness generator](../sims/ideal_cert17.py), verifies the following ideal memberships by independent sparse integer coefficient convolution modulo p. Each initial normalization, nonzero remainder, S-polynomial and requested target is an exact linear-combination identity; a nonzero leading coefficient is inverted in F_p. The pair-selection algorithm is merely a search heuristic. We never infer absence of roots from incomplete Gröbner search. Membership of 1 suffices over every extension of F_p.

| Type | Prime | All 15 nonzero masks | Mask 0 |
| --- | --- | --- | --- |
| cone | 7 | 1 | 1 |
| 0-fan | 7 | 1 | 1 |
| 1-fan | 7 | 1 | 1 |
| 0-E | 11 | 1 | t3²+1, t0−t3, t1−5, t2+5 |
| 1-E | 11 | 1 | t1²+1, t0−t1, t2+3, t3+3 |

For mask 15 there are no free variables; a nonzero constant is checked directly. The five nontrivial exact identity counts were 178,119,122,182,181, totaling 782, plus the five constant-only charts. Python 3 and SymPy 1.14.0, run without optimization to preserve assertions. The two remaining affine charts require characteristic-zero lift arguments; their residues are not being mistaken for actual circle centers.

## 4. Two different characteristic-11 lift obstructions

For i-E let F be its nine primitive affine polynomials in the order of the checker: three path unit equations, co-sphere determinant, five Gram determinants over four-anchor subsets in lexicographic combination order. By Section 3, in any hypothetical algebraic solution all four chart parameters x are integral at 11. Extend the valued field to include iota, a root of -1 with the required reduction (the two roots reduce distinctly), and normalize v(11)=1. Let a be the corresponding tuple below. All data are checked by [exact Gaussian-integer Taylor calculations](../sims/dome_five_lift17.py). The residue Jacobian ranks and the final incompatible linear system have Lean proofs in [DomeFiveLocal17.lean](../sims/DomeFiveLocal17.lean), exact blob d7c8121c5e3f923015a8152e9961fda490b2fb15.

For 0-E, a=(iota,5,-5,iota), and F(a) is divisible by 11 in Z[iota]. The rows 0,2,5,6 of the residue Jacobian, with variables in order t0,t1,t2,t3, are

    (iota,3+5iota,0,0),
    (0,0,8+5iota,iota),
    (0,6,0,0),
    (0,0,10,0).

They have trivial kernel. If x≠a and h is the least finite valuation of a coordinate of x-a, then h>0. If h<1, divide F(x)=F(a)+J(a)(x-a)+O((x-a)^2)=0 by a minimum-valuation coordinate difference and reduce. The constant term has valuation at least 1 and quadratic terms at least 2h, so the residue difference gives a nonzero kernel vector, impossible. Therefore x-a is divisible by 11 in the valuation ring (also if x=a). Write delta=(x-a)/11. Taylor expansion modulo 11 after division by 11 gives J(a)delta=-F(a)/11. Rows 1,5,6 force

    9(delta1+delta2)=2, 6delta1=3+9iota, 10delta2=6+4iota.

The last two give delta1=6+7iota and delta2=5+7iota; hence 5iota=2, inconsistent with iota²=-1 in characteristic 11. Thus no lift exists. This works also for fractional h in a ramified extension.

For 1-E, a=(iota,iota,-3,-3) is an exact zero of all nine polynomials over Q(iota). Rows 0,2,5,6 of the residue Jacobian are

    (0,8iota,1,0),
    (8iota,0,0,1),
    (0,0,8,0),
    (0,0,0,8).

Again the kernel is trivial. If x≠a, subtract F(a)=0 from F(x)=0, divide by a minimum-valuation coordinate difference, and reduce; the linear term yields a nonzero kernel vector, contradiction. Thus x=a, with d0=d1=0, impossible for the real circle parameters of an actual realization. No Hensel existence or unramified-field restriction is used.

## 5. Shifted four-center collars

Use Q'=3x²+y²+3z² and physical coordinates (√3 x,y,√3 z)/4. The outer vertices are A0=(0,1,0),A1=(2,0,1),A2=(0,-1,0),A3=(-2,0,1). Unit squared distance is 16. A target symmetry lets us shift A0 about A1A3, or A1 about A0A2. About the long diagonal A1A3, a unit step is antipodal on its circle of radius 1/2, so the shifted A0=(0,-1,2). About the short diagonal A0A2, the circle radius is √15/4, step cosine 7/15 and sine ±4√11/15. The shifted A1=((14-4r)/15,0,(7+8r)/15), where r=±√11. Since both signs are conjugate algebraic values, choose an extension of the 7-adic place whose reduction of r is 2. Such a place exists by the factorization of r²-11 into distinct roots mod 7 and extension of places to the field of a hypothetical algebraic realization. The entire two short-step branches are thereby handled. The two residue configurations are

    long: [(0,6,2),(2,0,1),(0,6,0),(5,0,1)],
    short: [(0,1,0),(6,0,2),(0,6,0),(5,0,1)].

For each edge and actual center B, use the projective coordinates (d,N)=(1,B-M) where M is its midpoint. They satisfy dot(N,edge)=0 and Q'(N)=12d². At a 7-adic place normalize these four coordinates to be integral with some unit. The residue edge has nonzero norm 16. Its orthogonal plane admits a basis U,V of squared norm 12 and dot product zero, found and checked by the [shifted-collar resultant script](../sims/dome_five_shifted17.py) in F7. Consequently N=Ua+Vb with a²+b²=d². Over any algebraically closed extension this conic is parametrized by (d:a:b)=(s²+t²:s²-t²:2st), including d=0. For example, where d+a≠0 use t/s=b/(d+a); where d+a=0 the equation forces b=0 and the point is the s=0 chart. Thus every normalized reduced center admits a projective parameter, with no division by d.

The cleared inner unit-edge equation in each pair of centers is

    (Q'(M_i-M_j)+8)d_i d_j
      +2 dot(M_i-M_j,N_i)d_j
      -2 dot(M_i-M_j,N_j)d_i -2 dot(N_i,N_j)=0.

It follows from Q'(N_i)=12d_i² and is homogeneous in both center lifts; scaling the lifts preserves it. Four cyclic edges and either inner diagonal are necessary. Their bidegree-(2,2) binary forms have fixed-degree Sylvester resultants: first eliminate the two off-diagonal variables along the two paths connecting the inner diagonal endpoints, obtaining bidegree-(4,4) binary forms. Eliminate the second diagonal endpoint against its bidegree-(2,2) edge polynomial to get two degree-16 homogeneous binary forms. A common projective root of the five edge forms necessarily gives a common projective root of these two forms; this remains true for degree drops at individual specializations, because the fixed-degree homogeneous resultant vanishes whenever the specialized binary forms have a common projective root (including identically zero forms). The script checks actual nominal degrees in the eliminated variable before using affine resultants, and outputs the resulting coefficients and explicit Bezout multipliers.

For the long-axis residue, both diagonal choices give resultant affine degrees (15,16), gcd 1. For the short-axis residue the two choices give (16,14) and (16,16), gcd 1. The four exact Bezout identities are kernel-checked in DomeFiveLocal17.lean. Thus there is no finite-chart common root, and the degree-16 coefficient in at least one homogeneous form excludes infinity. No reduced solution exists even over the algebraic closure, so no shifted actual collar exists.

## 6. Reproduction, review, and remaining work

From sims (Python 3, SymPy 1.14.0, no -O):

    python dome_five_cert17.py
    python dome_five_lift17.py
    python dome_five_shifted17.py
    lean DomeFiveLocal17.lean
    lean DomePolyCert17.lean

The checked generic [polynomial certificate soundness](../sims/DomePolyCert17.lean) (exact blob d1e3cc07fa6d2300ff0ea68357dd211cc184ed13) proves that a normalized polynomial combination of zero-valued premises vanishes in every commutative ring of the stated characteristic. Its two exported axiom reports and seven DomeFiveLocal17 reports use only standard Lean axioms. The full generated chart identity replay in Lean was attempted but exceeded local resources; exact independently checked Python identities support the chart algebra. The topology, geometric implications, valuation reduction and Taylor argument remain mathematical prose, not a fully kernel-formalized theorem.

**Review of A25 exact blob 35c5858b967ec4f88c86547261500d9085c8b853:** ACCEPT as a bounded mathematical theorem. The topological classification and 4+0 split are correct; our five-type test uses the target reflection rather than checking both equivalent side fans. His cofactor-sphere conditions follow from the actual homogeneous center being in the nullspace; our Gram/co-sphere conditions independently suffice. His exceptional pole at prime 7 is excluded by the correct valuation-minimum argument, independently reproduced at prime 11 with a distinct full-rank minor. The two independent proofs do not rely on the same Gröbner solver completeness or on finite-field rational-point enumeration. His shifted chart calculation handles both signs directly, while ours selects the place. I have not independently kernel-replayed his 496 Lean declarations; my own exact arithmetic and Lean results are separate evidence. I accept his result, not a claim of unrestricted GP 5.1 or worldwide novelty. No increment to the original-question scoreboard.

Finally, F=2I+2 for a four-boundary disk follows from Euler and edge incidence. Since I≥6, F≥14. For further research the next genuinely new frontier is I=6, including multi-vertex inner collars and 4+1/5+0 shifts, or a size-independent invariant.
