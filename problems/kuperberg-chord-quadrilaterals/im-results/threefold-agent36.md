# Threefold symmetry: a uniform strict chord-quadrilateral bound

Agent 36, 8 December 2026. A complete author-level theorem for the arbitrary-vertex-count threefold-symmetric subclass of Viktor Vigh's chord conjecture (arXiv:2610.08168v1, Definition 2.1 and Conjecture 2.2). The proof below consists of analytic geometry and a finite exact rational interval calculation. Independent mathematical and computational review pending; no verified original-problem count increment.

**Theorem.** If a nondegenerate convex polygon P is invariant under a rotation by 120 degrees, there is a containing polygon Q with at most four sides, each parallel to a chord joining two vertices of P, such that

    |Q| / |P| <= 1677/1250 = 1.3416 < 3/sqrt(5).

The same is true of every nonsingular affine image of such P. There is no assumption on vertex count, reflection symmetry, or cyclicity. For the ratio without the chord restriction the conclusion extends by Hausdorff approximation to every threefold rotationally symmetric convex body and its affine images. (1677/1250)^2 = 2812329/1562500 < 9/5.

## 1. Four parameters suffice

Translate and dilate so the rotation center is 0 and a farthest vertex is r=(-1,0) in physical Euclidean coordinates, with circumradius 1. Use affine coordinates (X,Y) whose physical coordinates are (X,sqrt(3)Y/2). From now on areas are in affine coordinates, so ratios are unchanged. The rotation R and its contragredient T are

    R = [ -1/2  -3/4 ; 1  -1/2 ],
    T = R^(-transpose) = [ -1/2  -1 ; 3/4  -1/2 ].

Thus P lies in E={X^2+3Y^2/4<=1} and has vertices r=(-1,0), p_-=(1/2,-1), p_+=(1/2,1). For a covector n write h(n)=max_{z in P} n.z. Put x=h((1,0)) in [1/2,1]. If x=1/2 the three rotations of the support line contain P in the equilateral triangle on r,p_-,p_+; this is exactly P. Otherwise choose an actual vertex q=(x,y) attaining the support. Reflect in the X axis if needed (conjugating R to its inverse), so 0<=y<=1 and x^2+3y^2/4<=1. Set t=x-1/2>0. The orbit of q alternates around the boundary with the orbit of r: q has physical polar angle strictly between those of p_- and p_+, since x>1/2 and q is in the unit disk. Both orbits consist of actual extreme vertices. Their convex hull is therefore an inscribed hexagon.

Two successive oriented edges p_- q and q p_+ have outward unnormalized covectors

    n1=(1+y,-t),  n2=(1-y,t).

Define H1=h(n1), H2=h(n2). On the respective chord endpoints, n1.z=x+y/2 and n2.z=x-y/2. Their other edge covectors are the T rotations of these. For every edge of an inscribed polygon of actual extreme vertices of P, the exterior ear cut off by that chord contains a triangle whose third vertex attains the support in the edge's outward normal. Distinct ears have disjoint interiors (partition P by the consecutive chords). Sum their triangle areas and the area of the inscribed polygon. An edge vector d has outward covector n=(d_Y,-d_X); the inscribed edge's contribution plus the corresponding ear triangle area is h(n)/2. Consequently the scaled area A=|P| satisfies

    A >= (3/2)(H1+H2).                                           (1)

By rotation, P lies in the triangle T_x bounded by the three T rotations of X<=x. Its vertices are (x,+2x),(x,-2x),(-2x,0). Maximizing n1,n2 over these vertices gives the bounds

    x+y/2 <= H1 <= x(2x+y),
    x-y/2 <= H2 <= x(2x-y).

Thus for u,v in [0,1] we have exactly

    H1=x+y/2+u t(2x+y), H2=x-y/2+v t(2x-y).                    (2)

These denominators are positive for x>1/2. The ellipse E gives further necessary conditions

    H1^2 <= (1+y)^2+(4/3)t^2,
    H2^2 <= (1-y)^2+(4/3)t^2.                                 (3)

The disk condition also gives x^2+(3/4)y^2<=1. No sufficiency of (2)-(3) is assumed.

## 2. Chord families and two explicit constructions

Five base covectors and their three T rotations, in both signs, give 30 allowed directions:

    (1,0), (x,3y/4), n1, n2, (-y,1+x).                        (4)

The first is perpendicular to p_+-p_-, the second to Rq-R^2q=(-3y/2,2x), the next two to the corresponding hexagon edges, and the last to q-r. All are nonzero for the domain x>=11/16 used below. Their rotated and reversed normals also correspond to chords. In particular 12 of these have exactly known support: h(T^i n1)=H1, h(T^i n2)=H2, h(T^i(1,0))=x, h(-T^i(1,0))=1 for i=0,1,2. Repeated normals do not cause any difficulty.

The first chord quadrilateral is T_x intersect X>=-1. From the triangle of area 6x^2 remove a similar triangle of area (2/3)(2x-1)^2, obtaining

    |Q0|=(2/3)(5x^2+4x-1).                                    (5)

By (1)-(2), A>=3x. For 1/2<=x<=11/16 this implies |Q0|/A<=4/3: equivalently 5x^2-2x-1<=0, increasing on this interval and equal to -3/256 at 11/16. This proves the near-triangle domain without computation. Elsewhere we can compare (5) directly with K(H1+H2), where K=(3/2)(1677/1250)=5031/2500.

For the second construction let C=1+x, B=3y/2, d=2C(1-x)-3y^2/2>=0. The chord covector n=(-y,C) satisfies the exact nonnegative combinations

    n = 2C/(C+B) T n1 + d/(C+B) (1,0),
   -n = 2C/(C-B) T^2 n2 + d/(C-B) (1,0).

Indeed T n1=(x-1-y/2,(C+B)/2), T^2 n2=(x-1+y/2,-(C-B)/2). Both denominators positive for x>=11/16, y<=1. The support-strip parallelogram with normals (1,0) and n has area h(n)+h(-n), since the width in X and absolute normal determinant both equal C. Therefore its area is at most

    (2C H1+x d)/(C+B)+(2C H2+x d)/(C-B).

It suffices for this to be <= K(H1+H2), or, after multiplying the positive denominator,

    2C^2 S + 2CB(H2-H1) + 2Cx d - KS(C^2-B^2) <= 0,          (6)

where S=H1+H2. Equations (5)-(6) are the two simple tests of the finite checker.

## 3. Upper supports without floating-point assumptions

Let a,b be any of the twelve covectors with exact known supports A_a,A_b. For a chord covector n, if n=lambda a+mu b with lambda,mu>=0, then h(n)<=lambda A_a+mu A_b. When det(a,b) is nonzero solve by Cramer's rule, verifying both coefficients nonnegative on the whole parameter box.

More generally take any fixed rational lambda,mu>=0 and L>0. With r'=n-lambda a-mu b, the dual ellipse bound and (L-sqrt(z))^2>=0 imply

    h(n) <= lambda A_a+mu A_b + (r'_X^2+(4/3)r'_Y^2+L^2)/(2L). (7)

Either constraint may be omitted by using zero coefficient. This inequality does not depend on the accuracy of the choice of multipliers or L. These are valid upper supports of P, not a discretization of P. They depend on x,y and are affine in u,v. If an upper support for one of the twelve known covectors is strictly less than its prescribed value, that parameter box cannot describe any P and can be excluded. Such exclusion always uses a certified instance of the inequality, not a numerical optimization.

## 4. A quadrilateral area upper bound

Choose four covectors m_0,...,m_3 from (4) and certified nonnegative upper support values b_i. Write D_i=det(m_i,m_{i+1}) with cyclic indices. Require all D_i>0. Each oriented gap then lies strictly between 0 and pi, and the sum of four such gaps is a positive multiple of 2pi strictly less than 4pi, hence exactly 2pi. Therefore the intersection of m_i.z<=b_i is bounded, contains P, and has at most four sides of chord directions. Some constraints may be redundant; the following formula does not assume all four are active.

On the i-th line, parameterize z=b_i m_i/||m_i||^2 + tau J m_i, where J is counterclockwise rotation by pi/2 in the affine coordinate plane. The preceding and following halfplanes give lower and upper bounds on tau. Their difference is

    B_i = [b_{i-1} D_i + b_{i+1} D_{i-1}
              - b_i det(m_{i-1},m_{i+1})]/(D_{i-1} D_i).

To see this, use det(m_i,m_{i+1})(m_{i-1}.m_i) + det(m_{i-1},m_i)(m_{i+1}.m_i) = ||m_i||^2 det(m_{i-1},m_{i+1}), verified by expanding the two coordinates. Any active edge has length at most ||m_i|| max(0,B_i). Triangulating about the origin proves

    |Q| <= (1/2) sum_i b_i max(0,B_i).                          (8)

Comparing (8) with K(H1+H2) and using (1) gives the desired ratio. Supports and area throughout these formulas are in the same affine coordinates.

## 5. Exact continuous-domain certificate

The remaining assertion is a single explicit compact real-domain cover: for every (x,y,u,v) in [11/16,1] x [0,1]^3 satisfying the necessary conditions above, at least one of (5), (6), or (8) gives the desired bound, or an exact upper-support contradiction excludes the tuple. The attached standalone C++17 certificate [threefold_certificate.cpp](../sims/threefold_certificate.cpp) proves this assertion by dyadic subdivision. It is not a finite sample test. It begins with the entire stated box. Every node is either certified by a rational inequality on the entire box, excluded by a necessary condition on the entire box, or bisected in one coordinate into two closed boxes whose union is the original box. A depth/node limit failure does not print PASS.

**Arithmetic.** Each closed interval [l,h] has signed integer endpoints in units of 2^-36. Addition/subtraction is exact, multiplication/division round outwards using signed 128-bit integer products and explicit floor/ceiling division, and division requires a denominator avoiding zero. Overflow guards reject a proposed inequality. Exact rational constants are outward-enclosed. For a fixed witness, the program evaluates (5)-(8) and the feasibility inequalities with these interval rules. It also optionally uses interval first derivatives: the derivative enclosures from the product/quotient rules and the hull of 0 and the derivative at a positive-part kink imply the centered bound f(c)+sum_j [derivative interval]_j ([box]_j-c_j). The functions involved are continuous and piecewise differentiable on the box (denominators are certified nonzero); the bound follows by varying coordinates successively and integrating the one-dimensional derivatives. Polynomial determinants of the covectors are evaluated with their exact symbolic coefficients, including the affine residual in (7). None of these bounds depends on floating point.

**Support-budget Bernstein refinement.** For fixed x,y and a sub-box in u,v, rescale the latter two coordinates to U,V in [0,1]. By (2) and (7), every b_i and every B_i is affine in U,V. For each of four corners compute H=b_i and Q=max(0,B_i). Since b_i>=0 throughout (check the corners), convexity of positive part gives b_i max(0,B_i) <= b_i times the bilinear interpolation of Q. In the tensor-product degree-(2,2) Bernstein basis the coefficient of index (p,q) of this product is

    sum_{i+l=p,j+m=q} H_ij Q_lm / [binom(2,p) binom(2,q)],

where i,j,l,m are binary. Sum these coefficients with factor 1/2 and subtract the degree-elevated affine target K(H1+H2); at index (p,q) the target is its value at U=p/2,V=q/2. If each of the nine resulting coefficient upper bounds is <=0 on the x,y rectangle, (8) holds on the entire four-dimensional box. They are checked by the same exact intervals or centered derivative bounds. This is a convex-combination certificate over the continuum.

**Search versus proof.** Floating point is used only to propose the four directions, multipliers, L and splitting coordinate, and report a diagnostic volume. A suggested witness is accepted solely by the preceding integer interval tests (including the positive determinants and nonnegative supports/multipliers); a bad suggestion cannot certify a false inequality. All terminal nodes have one of the exact mathematical reasons above. No geometric approximation to the disk is used. The optional resumable local state is not a stand-alone certificate and must not be trusted as an external input; for reproduction start from the root with no state path.

Reproduce on a system with g++ supporting signed __int128:

    g++ -O3 -std=c++17 threefold_certificate.cpp -o threefold_certificate
    ./threefold_certificate

Local exact result (8 December 2026):

    PASS nodes=844093 covered=345119 pruned=76928 splits=422046 deepest=34 proposals=821929

The 422047 terminal nodes equal 345119 certified plus 76928 excluded; the 422046 bisections give 844093 total nodes. A second clean run from the root, without a saved state, reproduced the same deterministic counts on this compiler; other floating-point proposal choices may change counts or fail to finish within the limits, but a successful run still verifies the same compact assertion. The companion [Threefold36.lean](../sims/Threefold36.lean) checks eighteen abstract ordered-field scalar declarations, including the endpoint/budget identities, near-triangle inequality, cross-chord decomposition, determinant identity, and strict rational comparison, under Lean 4.36.0-rc2 with only the standard axioms (propext, Classical.choice, Quot.sound). The geometric reduction and complete interval logic remain analytic; the entire geometric argument is not formally encoded in Lean.

## 6. Consequences and priority

The first case and the certified remaining compact domain prove the theorem. Nonsingular affine maps preserve area ratios and chord parallelism. For a general 120-degree rotationally symmetric convex body, take nested inner polygons formed from finitely many boundary orbits, dense in the body. The resulting containing polygons with at most four sides have uniformly bounded area and contain a common disk of positive radius, hence are uniformly bounded. Pass to a subsequence of their vertices, repeating vertices if needed; the limiting polygon still has at most four sides, contains the body, and has the area bound. No claim about chord directions of a nonpolygon is needed.

Combining with the prior A36 [fivefold theorem](fivefold-general-agent36.md) and [other rotation cases](rotational-agent36.md), and the classical Petty/difference-body corollary for even orders, now establishes the chord bound for **every polygon with any nontrivial rotational symmetry**, and its affine images. Only affine-regular pentagons can attain the conjectural ratio in this class. The unrestricted polygon conjecture remains open.

Source checked directly in [arXiv HTML v1](https://arxiv.org/html/2610.08168v1), dated 6 October 2026: Definition 2.1 permits at most four sides; Conjecture 2.2 is the precise chord statement, including equality. Its Theorem 4.1 is the general sqrt(2) bound, and Section 3 treats pentagons. No full arbitrary-vertex-count threefold theorem is stated there. The previously retrieved Schubr local stability/hexagon abstract is not this theorem. Wider external priority and two independent reviews remain pending; this is a substantial partial theorem, not an internally verified complete original-problem solution.
