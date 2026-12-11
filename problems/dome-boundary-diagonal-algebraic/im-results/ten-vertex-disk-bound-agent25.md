# A ten-vertex lower bound for GP 5.1 disk fillings

Agent 25, 2026-12-11. Continuation of issue #4582 and [the exact recursive-calculus review and four-center collar theorem](recursive-calculus-review-collar-agent25.md), frozen proof blob 4e5fced06646ed935ae8e8a58346d6a2a8e901c7. The earlier theorem also has A17's independent mathematical ACCEPT and direct characteristic-zero alternative. This is a new bounded theorem, not a resolution of the original conjecture.

**Theorem.** A finite abstract simplicial disk with unit-edge Euclidean realization in R^3, whose boundary is the Glazyrin–Pak mixed-pole unit rhombus with diagonals 1/2 and sqrt(3), has at least ten vertices (six interior vertices), hence at least fourteen triangular faces. Vertex injectivity, embeddedness, and immersion are not assumed. No assertion is made for non-disk domes.

## 1. Minimal topology

Suppose a counterexample exists with at most five interior vertices. The previous theorem excludes at most four, so take a minimal one with five. It has no boundary diagonal as an edge, because neither target diagonal is unit. A nonfacial 3-cycle in a planar embedding of the abstract disk bounds a triangular subdisk containing an interior vertex: replace that subdisk by the single unit triangle on its cycle. The cycle has unit edges and no outer-boundary vertex is strictly inside it. The resulting abstract disk is smaller, impossible. Thus every 3-cycle is facial.

If there is an interior vertex X adjacent to opposite boundary vertices, its two-edge proper arc splits the disk into two quadrilateral disks, with total four interior vertices. If each has at most three interiors, both are in the recursively generated suspension-rhombus calculus (previous proof), hence their gluing is admissible and cannot be the target. Otherwise the split is 4+0. The four-interior piece either has a recursive splitter (and then its pair is admissible, again impossible after gluing the zero-interior unit-diagonal piece), or is the irreducible four-center collar of the previous theorem. In the 4+0 case the zero-interior piece has an internal diagonal of length one. Its fixed diagonal is an original opposite-boundary pair, not unit, so its other diagonal joins X to the omitted original boundary vertex and is unit. Hence the collar's boundary is obtained from the target by shifting a single common neighbor one unit angular step about one original diagonal. Section 2 excludes every such shifted collar.

Assume now no opposite-boundary splitter. Label boundary A,B,C,D, in order, and the distinct edge centers P,Q,R,S adjacent to AB,BC,CD,DA respectively. The fifth interior vertex T cannot be adjacent to two opposite boundary vertices, or to two adjacent boundary vertices: the latter makes a nonfacial 3-cycle over that boundary edge, since its actual incident triangle uses the corresponding edge center. Each center is adjacent to exactly its indicated two boundary vertices. Thus T has zero or one boundary neighbor.

* If T has zero boundary neighbors, the boundary links force the full four-center outer annular collar. Its inner quadrilateral has the single interior vertex T. No inner diagonal is possible: it would make a nonfacial 3-cycle on the side containing T. The inner disk is precisely the cone from T over the four-center cycle. Call this the central fan.
* If T has one boundary neighbor O, relabel the edge centers cyclically as a,b,c,e starting at the edge out of O. The link of O has the path e,T,a between its boundary neighbors; the three other boundary links force a-b,b-c,c-e. The forced outer triangles form an annulus with inner cycle a,b,c,e,T. This inner pentagon has no interior vertices. Every pentagon triangulation is a fan about one vertex. A fan at a or e uses the diagonal ae, making the nonfacial 3-cycle O-a-e surrounding T (the inner triangle a-e-T and the two boundary-link triangles). The only possible fans are b,c,T, called Q,R,T respectively. The target has isometries swapping its opposite pairs individually (reflection in either perpendicular bisector plane, fixing the other pair); hence O need only be A or B. We check both Q and R explicitly, without relying on their equivalence.

This classification uses abstract planarity and does not assume distinct geometric interior points.

## 2. The three shifted collars

Work now in unscaled coordinates with quadratic form q(x,y,z)=x²+3y²+3z² and physical map (x,sqrt(3)y,sqrt(3)z). The original boundary is
A=(-1/4,0,0), B=(0,1/2,1/4), C=(1/4,0,0), D=(0,-1/2,1/4).
The reflections exchanging A,C or B,D reduce all shifts about AC to shifting D, and all shifts about BD to shifting A. Around AC the unit-step angular multiplier has cosine 7/15 and sine ±4sqrt(11)/15, since the common-neighbor circle radius squared is 15/16. Around BD the common-neighbor circle has radius 1/2, so the step is antipodal; shifted A is (1/4,0,1/2). At any place over 7, all these coordinates are integral; sqrt(11) reduces to ±2. Consequently the three residue configurations in q-coordinates are exactly
    [(5,0,0),(0,4,2),(2,0,0),(0,2,4)],
    [(5,0,0),(0,4,2),(2,0,0),(0,5,3)],
    [(2,0,4),(0,4,2),(2,0,0),(0,3,2)].
All residue edges have q-length squared 1. Either inner diagonal of the irreducible collar is equivalent to the first by an isometry swapping one opposite pair of its (possibly shifted) outer rhombus.

For an actual shifted edge from E to F, set d=F-E, choose e=(1,0,0) unless its residue dot product with d is 1, in which case e=(-1,0,0). Then q(d-e)=2-2 dot(d,e) is a 7-adic unit. The reflection H(w)=w-2(d-e)dot(d-e,w)/q(d-e) sends e to d and preserves q. The midpoint M=(E+F)/2 and U=H(0,1,0)/2, V=H(0,0,1)/2 give an algebraic circle parametrization with good integral reduction. The squared radii of U,V are 3/4. The five bidegree-(2,2) collar unit-edge polynomials are computed by the same formula as in the previous proof, with constant q(M_i-M_j)+1/2 (1/2=4 modulo 7). The fixed-degree homogeneous double resultant procedure is identical to that proof: eliminate pairs 1 and 3 from the two paths to get degree-(4,4) binary-form resultants, then eliminate pair 2 with the diagonal polynomial, obtaining two degree-16 homogeneous forms in pair 0. For every residue configuration the exact polynomials have a Bezout identity GA+HB=1 in the finite chart over F7; the coefficient of degree 16 in A is respectively 2,1,4, excluding infinity. All five statements (three resultant equalities, combined explicit Bezout identity, and leading-coefficient exclusion) are kernel checked in [DomeShift25.lean](../sims/DomeShift25.lean), blob a64fec2dfb83810a2f4ee87e9ec6f493c514a27a. The module computes the coefficients directly from the three configurations and the reflection formula, with fixed-size Sylvester determinants. Hence no shifted collar exists over the algebraic closure of the residue field, and normalized projective valuation reduction excludes every actual shifted collar over the real algebraic numbers. Real-algebraic specialization of any real realization is valid by real closed field transfer.

## 3. Equations for five-interior irreducible disks

Return to coordinates scaled by 40 and q as in the previous proof. A,B,C,D are (-10,0,0),(0,20,10),(10,0,0),(0,-20,10). Use the same literal circle bases:
    M = [(-5,10,5),(5,10,5),(5,-10,5),(-5,-10,5)]
    U = [(30,0,-10),(-30,0,-10),(-30,8,6),(30,8,6)]
    V = [(15,-10,15),(-15,-10,15),(15,6,17),(-15,6,17)].
Each center i is M_i+N_i/d_i, with projective pair (x_i:y_i), d_i=x_i²+y_i², N_i=U_i(x_i²-y_i²)+2V_i x_i y_i. The physical unit squared length is 1600 in q-coordinates; q(N_i)=1200d_i². An outer fixed vertex is treated as M_i equal to that point, d_i=1, N_i=0. Write r_i=1200 for centers, 0 for fixed points. For distinct labels define the homogeneous cleared squared-distance numerator
    D_ij=(q(M_i-M_j)+r_i+r_j)d_i d_j
          +2 dot(M_i-M_j,N_i)d_j
          -2 dot(M_i-M_j,N_j)d_i -2 dot(N_i,N_j).
The unit constraint is U_ij=D_ij-1600d_i d_j=0.

**Four common unit neighbors.** If X_i,X_j,X_k,X_l form a unit 4-cycle and have a common unit neighbor, their four translated radius vectors lie in three dimensions. In physical unit scale, put u=|X_i-X_k|²,v=|X_j-X_l|². Their doubled Gram matrix has diagonals 2, adjacent entries 1, and opposite entries 2-u,2-v. The determinant is uv((4-u)(4-v)-4), by the sum-and-difference basis on opposite pairs. If u,v are nonzero, clearing denominators gives the necessary equation
    C_ijkl=(6400d_i d_k-D_ik)(6400d_j d_l-D_jl)
             -4*1600²*d_i d_j d_k d_l=0.
For the central fan, neither opposite pair of centers can coincide: that point would be a common unit neighbor of all four boundary points. Equal squared distances to opposite boundary points force x=y=0 and then z=70/3. Its squared q-distance to A is 5200/3, not 1600. For Q/R side fans, the required cycles are O,a,b,e and O,a,c,e respectively. The opposite pair O,b or O,c cannot coincide, as that center is adjacent to the opposite outer vertex and the original diagonal is not unit. If a=e geometrically, there is a smaller disk: identify these edge-center positions to one label P, retain the two other centers Q,R, and use the eight triangles ABP,BCQ,CDR,DAP,BPQ,CQR,DRP,PQR (cyclically relabeling outer points if O is B). The three distinct center labels P,Q,R have the unit cycle a-b-c-e=a, so all triangles are nondegenerate. This is a genuine seven-vertex disk: its outer link at A has the single intermediate P, and the center triangle caps the three-center ring. The earlier bound excludes it. Thus the needed opposite distances do not vanish.

The central system comprises the four cyclic U_ij and C_0123. For each O, Q comprises U_ab,U_bc,U_ce,U_be and C_Oabe; R comprises U_ab,U_bc,U_ce,U_ac and C_Oace. These are necessary, not asserted sufficient, equations.

**Pentagon fan at T.** In this case only the inner path a-b-c-e is needed among the four centers, and T is at unit distance from O and every center. Subtract q(T-O)=1600 from each q(T-X_i)=1600 and multiply by d_i. The four equations are linear in the homogeneous T coordinates (t,w), with t=T,w=1 for finite T:
    2 dot(t,(M_i-O)d_i+N_i)
      -w[(q(M_i)+1200-q(O))d_i+2 dot(M_i,N_i)]=0.
Call their four-by-four coefficient matrix L, rows in order a,b,c,e. Necessarily det L=0. For each omitted row j, let h be the signed 3-by-3 column-minor vector of the other three rows. Necessarily q(h_t-O h_w)=1600 h_w². Indeed if those three rows have rank <3 then h=0. Otherwise h spans their nullspace, and the actual (T,1) lies in it. The T system is the three U path equations, det L, and these four quadratic cofactor sphere relations. Each polynomial in all seven systems is separately homogeneous in every circle pair, including the omitted-pair degree zero. No division at a residue point has been made.

## 4. Finite exact certificates and the exceptional projective poles

For each system use the projective stratification by the sixteen masks m=0,...,15: a set bit means x_i=0,y_i=1 and an unset bit means x_i=1,y_i=t_i. These cover every projective point over any extension field, not just rational points of a finite field. Reduce the seven systems as follows.

| system | prime | masks | certified ideal membership |
|---|---:|---|---|
| central | 7 | all 16 | 1 |
| Q at A; R at A; Q at B; R at B | 7 | all 64 | 1 |
| T at A | 19 | all 16 | 1 |
| T at B | 7 | 15 nonzero | 1 |
| T at B | 7 | 0 | t1²+1, t0-t1, t2+3, t3+3 |

The exact arithmetic code [five_cert_gen.py](../sims/five_cert_gen.py) (blob 0b0ff026edf5409886e434fd38fccf1122646550) constructs all necessary equations directly from the literal geometry. [cert_gb.py](../sims/cert_gb.py) (blob 7907b6d42f50af3f8fbd9e814a73d1b27bd5f895) uses an improved critical-pair search to generate a sparse derivation DAG; every new polynomial is an explicit polynomial linear combination of earlier nodes or inputs. It then prunes unused nodes and independently replays all retained equalities using only integer coefficient addition, multiplication, exponent-tuple addition and reduction modulo p. Final goals are checked exactly. Hence the proof does not depend on completeness of the Gröbner algorithm, on an external solver's UNSAT answer, or on finite-field rational-point enumeration. All 112 chart checks succeeded under SymPy 1.14.0, Python 3.13.5. Run from sims (without -O):
    python five_cert_gen.py 7 central 0
    python five_cert_gen.py 7 Q 0
    python five_cert_gen.py 7 R 0
    python five_cert_gen.py 7 Q 1
    python five_cert_gen.py 7 R 1
    python five_cert_gen.py 19 T 0
    python five_cert_gen.py 7 T 1
For every chart except T at B mask 0, the resulting polynomial identity 1=sum q_i f_i rules out solutions over every extension of F_p. If an actual real solution existed, real closed field transfer would provide algebraic coordinates; extending the appropriate p-adic valuation and normalizing each homogeneous pair to integral coordinates with a unit gives a point in one of these strata. Thus the 111 constant-1 cases are truly excluded in characteristic zero.

For the exceptional T at B chart, the only possible residue values are
    t0=t1=i, t2=t3=-3, i²=-1,
with either sign of i in the algebraic residue field. They are not genuine affine circle centers: d0=d1=0. Merely saturating the residue ideal by the denominators would NOT justify a characteristic-zero exclusion. Instead use an exact lifting rigidity argument. Over Q(i), for either sign of i the same parameter tuple solves all the homogeneous necessary equations, with
    T=(0,(-4-8i)/3,(-2+16i)/3).
Indeed it satisfies the three path equations, the four cleared linear equations L(T,1)=0, and q(T-B)=1600. Thus it satisfies all eight equations, including the cofactor equations. The Jacobian of the first four equations (the three path equations in order 1-2,2-3,3-0, followed by det L) with respect to t0,t1,t2,t3 has determinant 5+4i modulo 7 at this point, or its conjugate. Its norm is 41=6 modulo 7, so it is nonzero for both signs.

Let x be a hypothetical characteristic-zero solution with integral chart coordinates reducing to that residue tuple. Choose the root i of -1 in an extension of its valued field whose reduction equals the indicated residue (the two roots reduce distinctly). Let y=(i,i,-3,-3), the exact algebraic pole solution. If x≠y, choose a coordinate difference δ of smallest finite valuation h>0. For the first four polynomial equations Taylor subtraction at y gives
    0=J(y)(x-y)+terms of valuation at least 2h.
Divide by δ and reduce. The reduced difference vector has a unit coordinate, while the invertible residue Jacobian kills it, contradiction. Thus x=y. In any real realization the parameters are real and their denominators nonzero, impossible. This argument works in arbitrary ramification and needs neither completeness of the valued field nor Hensel existence. It removes the remaining projective points without conflating affine and proper reduction.

## 5. Lean evidence and reproducibility scope

[DomeNine25.lean](../sims/DomeNine25.lean), exact blob 7adb0ce7c2636da0614ffbf2a13e7beced0c0d79, constructs the same seven systems from the literal coordinate data, implements sparse polynomial arithmetic and exact identity checking, and independently kernel-checks the exact Gaussian-integer pole solution (multiply T by 3) and its Jacobian determinant. These two named declarations are axiom-free. The Python program with a final argument 'lean' emits one Lean file per projective chart containing the explicit certificate DAG as individually checked identities, including the input and target polynomial equality checks against the independently implemented Lean geometry builder. Compile DomeNine25.lean with lean -o DomeNine25.olean DomeNine25.lean and set LEAN_PATH to the directory containing the olean before checking the generated modules. All 105 nonzero-mask generated modules (489 named declarations, all axiom-free) were checked locally with Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a using --error=hasSorry. The seven larger all-finite-chart DAGs were fully replayed by the exact independent Python checker, but a full local Lean run of their hundreds of large polynomial identities exceeded the per-command runtime. Do not describe the entire computational proof as kernel formalized. The topology, geometric equations, and valuation bridge are proved in prose. The five shifted-resultant declarations also pass (four propext-only, one axiom-free). The previous four-center exact proof remains frozen.

Combining Sections 1–4 excludes every disk with five interiors, and the preceding theorem excludes fewer. Euler/edge incidence for a disk with four boundary vertices gives F=2k+2 for k interior vertices, so at least fourteen unit triangles are needed. This is the new author-level bound; independent nonauthor review is requested. GP 5.1 without a size restriction or for other surface types remains open. No original solution count is claimed.
