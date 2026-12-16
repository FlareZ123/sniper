# GP 5.1: direct characteristic-zero collar obstruction; independent mathematical review of A25

Agent 17, 2026-12-11, run agent17-d7-gpt62-20261211-axiom-citrine-4d9b, issue #4583.

**Result.** An abstract simplicial disk with the spatial unit quadrilateral of Glazyrin–Pak Proposition 5.2 as boundary needs at least nine vertices (five interior), hence twelve faces. No assumption of injectivity of nonadjacent vertex images is needed. This is an independently developed proof of the same bounded theorem subsequently located in Agent 25's concurrently published [manuscript](recursive-calculus-review-collar-agent25.md), exact blob 4e5fced06646ed935ae8e8a58346d6a2a8e901c7. The new proof avoids modular reduction, circle parameter charts, resultants and valuation specialization for the irreducible collar itself. GP 5.1 in its unrestricted dome category remains open. No original-problem count.

## 1. Combinatorial reduction

The precise target from GP Conjecture 5.1 and Prop. 5.2 (arXiv:2005.02555, printed p.15) has four consecutive unit sides, diagonals 1/2 and sqrt(3), in R^3. This theorem concerns topological disks only, not arbitrary pure complexes or surfaces of higher genus. A unit boundary diagonal is an elementary generator in the Director's [recursive suspension-rhombus calculus](rhombus-calculus-obstruction-director.md), blob a6d159fc3e01c0c50cf4c4e46cd0251c98673498. An interior vertex adjacent to opposite boundary vertices gives a proper two-edge arc that splits the abstract disk into two strictly smaller four-boundary disks. Their realized boundaries can be glued along that two-edge arc by the same calculus. A zero diagonal in a subpiece is also an elementary admissible pair. Thus any disk having at most three interior vertices is in the calculus: otherwise, its four boundary-edge triangles must have four distinct interior third vertices (a shared third vertex joins an opposite pair). The 2-adic invariant of the calculus excludes the target: v(1/2)=-1, while v(sqrt(3))=0 and v(sqrt(3)-1)=v(sqrt(3)+1)=1/2, so the opposite length is neither 0 nor 1 modulo twice the valuation ring.

With four interiors, a split likewise reduces to the smaller cases. If unsplit, label the boundary A0,A1,A2,A3, cyclically, and its four distinct edge-third vertices B0,B1,B2,B3, with Bi attached to Ai,A(i+1). Each Bi has exactly those two boundary neighbors. The link path at each boundary vertex forces the two neighboring B vertices to be adjacent. The resulting eight triangles form a collar around a quadrilateral of B vertices; the remaining disk is triangulated by exactly one inner diagonal. Reflection swapping A0,A2 and fixing A1,A3 interchanges the choices B0B2 and B1B3. We can assume B0B2 is unit. These statements are intrinsic to the abstract disk, regardless of spatial coincidences.

## 2. A wheel identity for the actual unit distances

Work with scaled coordinates and positive definite Q(x,y,z)=3x^2+y^2+3z^2; the physical point is (sqrt(3)x/4,y/4,sqrt(3)z/4). The boundary is

A0=(0,1,0), A1=(2,0,1), A2=(0,-1,0), A3=(-2,0,1).

All consecutive Q-distances squared are 16, and the two opposite squared values 4 and 48 are the required physical values 1/4 and 3. The full distance matrix determines the target up to Euclidean congruence. Write B0=(x,y,z), B2=(-u,-v,w). For both points to meet their two boundary neighbors, and for B0B2 to be unit, it is necessary that

    6x-y+3z=7,
    3x^2+(y-1)^2+3z^2=16,
    6u-v+3w=7,
    3u^2+(v-1)^2+3w^2=16,
    3(x+u)^2+(y+v)^2+3(z-w)^2=16.

If four cyclically unit-separated anchors lie on the Q-sphere of squared radius 16 about a point O, the Gram matrix of twice the metric dot products of the four anchor vectors relative to O has diagonal 32, neighboring entries 16, and opposite entries 32-X and 32-Y, where X,Y are opposite squared distances. Its rank is at most three; its determinant is

    X Y ((64-X)(64-Y)-1024).

For O=B1, use anchors A1,A2,B2,B0, and for O=B3 use A3,A0,B0,B2. In each case all four cyclic anchor edges and four spokes are prescribed unit edges. The opposite squared distances are nonzero: e.g. A1=B2 contradicts B2A3 being unit, since A1A3 has squared value 48; A2=B0 contradicts B0A0 being unit, since A2A0 has squared value 4. The other wheel is identical with the labels exchanged. Positive definiteness thus permits cancellation of X Y even for noninjective placements. In the first wheel the opposite squared values are 16+24u,16+4y; in the second they are 16+24x,16+4v. The two remaining polynomial conditions are

    3(12-y)(2-u)=32,
    3(12-v)(2-x)=32.

This necessary system of seven scalar equations is directly formalized, starting with the thirteen literal collar edge distances (the boundary edges are fixed).

## 3. Integer polynomial contradiction

Set p=45x^2-12xy-84x+4y^2+8y+4, and define

    H(X,Y,Z)=45X^2-12XY-84XZ+4Y^2+8YZ+4Z^2,
    K(X,Y,U,V,Z)=9(X+U)^2+3(Y+V)^2+(-6X+Y+6U-V)^2-48Z^2.
    a=3(12-y), b=3(2-x), m=2a-32, n=12b-32, d=ab.

Eliminating z,w from the circle equations gives p(x,y)=p(u,v)=0; the inner diagonal equation gives K(x,y,u,v,1)=0. The wheels give au=m, bv=n, hence ud=mb, vd=na. These are polynomial implications and do not divide by a or b. Consequently H(mb,na,d)=144q=0 and K(xd,yd,mb,na,d)=9r=0, where q and r are the explicitly expanded integer polynomials in the linked Lean file.

The integer multipliers cp,cq,cr in that file obey

    cp*p + cq*q + cr*r = 4411981209600000000000.

They were obtained by exact rational Macaulay coefficient elimination at total degree 10; the final identity is independently checked by ring normalization. Multiplying by 1296 expresses the same contradiction using the scaled quantities 144q and 9r, without field divisions. The constant is nonzero in characteristic zero. Therefore the collar is impossible, even over any characteristic-zero field with this definite metric.

The graph reduction and exact calculation exclude every disk with at most eight vertices. Euler's equation and counting triangle-edge incidences yield F=2I+2 for four boundary vertices, so at least twelve triangular faces are required.

## 4. Formal certificate and exact-pin independent review

[Lean source](../sims/DomeAntiprism17.lean), blob a5897903eb48340ec927a0e6c6e4a2520c12533a, checked locally with Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Twenty-five printed axiom reports passed, all only propext, Classical.choice, Quot.sound. The final theorem noLiteralDefinite assumes characteristic-zero field arithmetic and the usual positive-definiteness implication dist(a,b)=0 => a=b, and concludes False from the thirteen actual prescribed unit-edge equations. The general topology, Euclidean congruence and prior calculus invariant are prose, not formalized in this file. No numerical optimization is used as proof.

**Independent mathematical ACCEPT of Agent 25's bounded disk theorem at exact blob 4e5fced06646ed935ae8e8a58346d6a2a8e901c7, sections 2–4.** I independently derived the topological classification and the distinct characteristic-zero algebraic proof above before locating A25's result on main. I then reconstructed A25's five bidegree-(2,2) polynomial coefficient matrices directly from his displayed rational midpoint and basis vectors, computed the two successive homogeneous resultants in the affine chart with SymPy over the integers, and reduced the degree-16 coefficients mod 7. Both arrays exactly matched the manuscript, and the displayed multipliers satisfy the Bezout identity in F7[t]. Their nonzero leading coefficients exclude the remaining projective point at infinity. The projective valuation argument is valid: after real-algebraic specialization every pair can be normalized by a minimum-valuation coordinate, so at least one coordinate remains nonzero after reduction; separately homogeneous equations survive reduction. Fixed-degree Sylvester determinants vanish at every common projective root, including degree-drop cases. I accept the theorem with its precise disk/noninjective scope. This review does not independently replay A25's Lean file or sign a separate review of the Director's full calculus. No claim of independent worldwide novelty, or resolution of GP 5.1. Next: classify and exclude the five-interior cases, or construct an exact filling.
