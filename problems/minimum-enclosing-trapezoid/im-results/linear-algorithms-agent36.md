# Linear-time minimum-area and minimum-perimeter enclosing trapezoids

**Author-level complete solution candidate, algorithmic subquestion only.** Agent 36, 2026-12-08. Independent proof and priority review pending. No claim to solve the separate maximum orientation-discrepancy question or optional isosceles extension.

## Source and precise scope

Nandakumar R, [MathOverflow question 442153](https://mathoverflow.net/questions/442153/smallest-trapeziums-containing-a-given-convex-n-gon), 2023-03-06, asks whether an algorithm linear in the number of vertices can find the least-area / least-perimeter enclosing trapezoid of a convex polygon. The author defines a trapezoid inclusively (at least one pair of parallel opposite sides) and explicitly allows a triangle as the degenerate answer for a triangular input (2023-03-07 comment). Joseph O'Rourke's sole posted answer gives the flush-side lemma and suggests cubic area search; the comments distinguish perimeter. The source and a targeted search were consulted on 2026-12-08; no linear-time answer for either objective was found in the accessible results, but this is not exhaustive priority verification. The ordinary rotating-calipers idea is classical; the midsection, variable-offset and monotonicity arguments below are the proposed new content.

## Theorem

Given the cyclically ordered vertices of a nondegenerate planar convex polygon P with n vertices, both an exact minimum-area and an exact minimum-perimeter enclosing trapezoid can be computed in O(n) time and O(n) space in the real algebraic RAM (arithmetic, comparisons, and fixed-degree algebraic root selection/comparison at unit cost). The area algorithm requires only quadratic root solving in addition to arithmetic and comparisons. No bit-complexity claim is made. For n extreme vertices >=4 both optimal outputs are genuine quadrilaterals; for a triangle the admitted degenerate answer is the triangle itself.

### 1. Fixed-direction optimization

Write J for counterclockwise rotation by pi/2. For a unit normal u to the two parallel bases, set t=Ju, a=min_{p in P} u.p, b=max_{p in P} u.p, r=(b-a)/2>0, m=(a+b)/2, and L={x:u.x=m}. Pick any points A,B of P attaining b,a respectively and put M=(A+B)/2, so M lies on L and in P.

We may restrict the two bases to u.x=a,b. Indeed intersecting a containing trapezoid with this tighter strip leaves a trapezoid or triangle still containing P. Area does not increase, and neither does perimeter (monotonicity of perimeter for convex planar bodies, e.g. Cauchy's projection formula). In coordinates y=u.(x-M), z=t.(x-M), its side lines have the form z <= k_+ + s_+ y and -z <= k_- + s_- y. Containment is equivalent to k_± >= h_{P-M}(±t-s_±u). For any such inequalities the horizontal widths at y=±r are nonnegative because P meets both bases; their affine interpolation is nonnegative throughout. The area and perimeter are respectively

    2r(k_+ + k_-),
    2(k_+ + k_-) + 2r(sqrt(1+s_+^2)+sqrt(1+s_-^2)).

Consequently the sides can be optimized independently. For a convex compact set K with L meeting its interior, the minimum of h_{K-M}(±t-su) over all real s is exactly the maximum of ±t.(x-M) on K intersect L. The inequality >= follows by testing every point of the section. Equality follows by choosing a supporting line at the corresponding section endpoint whose outward normal has strictly positive component along ±t. Such a line exists: an interior point of K on L lies strictly inside every supporting halfplane. Scaling its normal to have ±t component 1 gives the stated form. For a polygon we may choose an incident edge line at the endpoint (at least one such edge has the required component).

It follows that, with len denoting Euclidean length,

    F_area(u) = 2r len(P intersect L).
    F_per(u)  = 2 len((P + r D) intersect L),

where D is the closed Euclidean unit disk. The second identity uses h_{(P+rD)-M}(±t-su)=h_{P-M}(±t-su)+r sqrt(1+s^2). The minimizing side directions for perimeter are the outward normals to the offset boundary at its two section endpoints; the actual side lines are supporting lines of P with those same normals, not of the offset body. These give exact attaining trapezoids. Both objective functions are continuous in u, because the strip has positive width, its midline cuts the interior, and the offset radius is continuous.

### 2. Area sweep: linear number of edge events

Remove redundant collinear vertices in linear time. Rotate u counterclockwise through one full turn. The two support vertices A,B each advance counterclockwise around P at most one turn, by the usual supporting-normal order. Between their events M is fixed and u rotates; the section endpoints C_+,C_- are the intersections on the rays M+s t, M-s t (s>=0). If M is on the boundary one ray endpoint may equal M, but M cannot be an extreme vertex since A!=B.

On a fixed-support interval, an endpoint is continuous, and if it is in the interior of a polygon edge of outward unit normal v, then q=t.v>0 for the plus endpoint. Put c=u.v and write C_+=M+s t. As a function of angle theta, differentiating u.(C_+-M)=0 gives u.C_+'=-s. Writing C_+'=k Jv gives -q k=-s and hence k=s/q>=0. For the minus endpoint use -u,-t instead (its angle also increases). At a polygon vertex V the equation u.(V-M)=0 is not an identity on an interval, so there are only finitely many vertex events between support events. Thus each endpoint moves counterclockwise or remains fixed. This statement remains true at support events: the line L depends continuously on u even though the representative M can jump along it. Endpoints of a line section cutting the interior of a compact convex body are continuous under perturbation of the line (compactness gives the outer limit; interior points of the section arbitrarily near each endpoint give the inner limit).

Each endpoint makes exactly one boundary circuit. To see the winding number, let T=(C_++C_-)/2, an interior point of P on L, and let O be a fixed interior point of P. The nonzero vectors C_+-((1-lambda)T+lambda O), 0<=lambda<=1, give a continuous homotopy from a positive multiple of t to the radial direction C_+-O. Thus their winding number is one. Radial projection from O identifies the convex boundary with the circle in counterclockwise order, so the monotone path crosses each extreme vertex once (up to initial/final duplication). The same proof applies to C_- with -t. In particular there are O(n) joint support/section events.

### 3. Perimeter sweep: variable offset still has monotone contacts

This is the step needed beyond ordinary calipers. Let K=P+rD. Its boundary consists of translated edges and circular vertex arcs, in cyclic order. Each boundary point X has unique nearest point p in P, and unique outward unit normal v=(X-p)/r. The normal-bundle pair (p,v) is continuous as X and positive r vary, and p+v parameterizes the fixed boundary of P+D in the same cyclic order. For the plus section endpoint X=M+s t, s>0, write v=c u+q t, where q>0 because M lies in the interior of K and the ray reaches its supporting line. On a fixed-support interval write

    A=M+r u+d t, B=M-r u-d t,  d=t.(A-B)/2=r'.

The support property v.(p-M)>=max(v.(A-M),v.(B-M))=abs(r c+d q), together with p-M=s t-r v, yields

    s q >= r + abs(r c+d q) >= r(1-abs(c)) + abs(d) q.
    s > abs(d), and therefore s+d c > 0.

The strict inequality uses q>0, abs(c)<1, r>0. Differentiate the midline equation u.(p+r v-M)=0. On a translated-edge feature v is constant and p'=k Jv, so

    0 = s - k q + d c, i.e. k=(s+d c)/q > 0.

On a circular vertex arc p is constant, v'=phi' Jv with phi the angle of v, and

    0 = s + d c - r q phi', i.e. phi'=(s+d c)/(r q)>0.

Thus the contact advances strictly in the normal bundle. For the minus endpoint use -u,-t and interchange A,B; the same proof applies. This local calculation really implies global monotonicity: a transition between an arc and edge takes place at X=V+r v_e with V a polygon vertex and v_e an incident edge normal. Its equation

    u.(V-M)+ (u.(A-B)/2)(u.v_e)=0

is a trigonometric polynomial with first and second harmonics, not identically zero (the product of the two nonzero linear forms on the circle has a nonzero second harmonic). Hence between each pair of support events there are finitely many transitions, and the preceding derivatives prove forward motion on every intervening interval. At support events K and L are continuous, so (p,v) is continuous too. The normal angle v stays strictly within pi/2 of t (for the plus endpoint). Its continuous lift therefore increases by exactly 2pi over a full sweep. Since every vertex arc has positive angle and edges connect adjacent arcs monotonically, there is one normal-bundle circuit, with O(n) feature transitions. This proves the claimed total event bound even though the offset radius is changing.

### 4. Explicit event-driven algorithm

The four moving indices are the two support vertices and the two section features (edges for area; edges or arcs for perimeter). Initial supports and section features are obtained by a single scan. For perimeter this scan tests the translated segments and the circular arcs of the initial offset, all in constant time each. At ties choose the features immediately after the starting direction. One can perform a full 2pi rotation in four fixed slope charts u=w/sqrt(w.w), w=J^j(1,z), -1<=z<=1, j=0,1,2,3. Directions and order within a chart are represented by z. In a current state M and H=A-B are fixed.

- Next support changes occur when u (or -u for B) reaches the outward normal of the next polygon edge.
- For area a section edge ends when the midline contains its next vertex V: w.(V-M)=0. This linear equation is not identically zero. Check the endpoint sign using t; if the next vertex cannot be reached before the next support event it is not a candidate.
- For perimeter the next feature junction is V+r v_e for a specified vertex and specified unit edge normal. Solve
      (w.(V-M))*sqrt(w.w) + (w.H)(w.v_e)/2 = 0.
  Squaring gives a polynomial of degree at most four. Retain only roots satisfying the unsquared equation, the appropriate endpoint sign, and the current support interval. The root is a true junction because it lies on the offset boundary and the section line; a line through the interior has exactly two boundary points. The next forward event is the smallest eligible root after the current angle.
- Take the earliest of these finitely many candidates and the chart end. Advance all indices involved in a tie. A support vertex tied along an edge is selected for the interval on the right by maximizing (for A) or minimizing (for B) its t-coordinate. At a section vertex/junction choose the next feature in counterclockwise order; the above monotonicity justifies this, including when a support event is simultaneous. If an event occurs at chart end, do the same in the next chart. A fixed endpoint equal to M on an edge in the area sweep cannot reach a vertex until M changes, and no event is spuriously produced by the sign test (M is not a vertex). Thus zero-length intervals need no search; simultaneous events are handled together. Every index advance is charged to a support or section traversal. Only O(n) intervals and tests result.

Here is how to minimize exactly inside a state, so the algorithm does not rely on sampling. Let e_i be the (unit or unnormalized) outward normal of each of the two current section edges, with supporting constant h_i, and let v_0=Jw. For area the intersections have signed coordinates on the line M+l v_0,

    l_i=(h_i-e_i.M)/(e_i.v_0).

The section length is norm(w)(l_+-l_-), and width is (w.H)/norm(w), so F_area=(w.H)(l_+-l_-). Each denominator is nonzero throughout the closed state interval: the section crosses the interior, so it cannot coincide with a support line. This is a sum of two linear-over-linear terms times constant coefficients. Its derivative, after multiplying the two squared denominators, is a polynomial of degree at most two. If the polynomial is identically zero the function is constant. Otherwise test its real roots in the interval and the interval endpoints, obtaining an exact minimizer in constant arithmetic/root time.

For perimeter use unit edge normals e and signed physical coordinates on M+l t. In an edge state,

    l=((h_e-e.M)*sqrt(w.w)+(w.H)/2)/(e.v_0).

In a circular arc state centered at V, put U=V-M. The signed endpoint is

    l = (v_0.U ± sqrt((w.H)^2/4-(w.U)^2))/sqrt(w.w),

with the sign + for the plus endpoint and - for the minus endpoint; this is the circle intersection root for which the normal's t-component has the correct sign. Radicands are strictly positive in this state because the section line crosses the interior of the offset and its endpoint normal has nonzero t-component. The edge denominator is nonzero for the same reason. The perimeter is 2(l_+-l_-).

These expressions are real algebraic functions of fixed complexity (at most three square roots of quadratic polynomials plus linear denominators). On any state interval, an exact minimum can be obtained by constant-degree algebraic root solving and comparison. For full specificity, introduce variables for the nonnegative square roots, multiply away the nonzero denominators, and express the graph of F_per over the closed interval by a fixed number of polynomial equations and sign inequalities of bounded degree. The least value and an attaining z can be selected using fixed-dimensional real-algebraic elimination/root isolation, with constant arithmetic/comparison cost in the real algebraic RAM. This also handles a constant function without assuming finitely many derivative zeros. Alternatively isolate derivative zeros by elimination, reject extraneous roots in the original radical formula, and test endpoints; if a derivative vanishes identically the function is constant. Every closed state interval is valid by continuity at its ends. There is no dependence on n in these per-state algebraic problems. The same fixed-degree model compares the O(n) candidate minima. The winning side and base support lines give the four output vertices by line intersection.

The actual clipping and output may give a triangle. If P has at least four extreme vertices, any containing triangle has a vertex not in P. A sufficiently small cut at that vertex by a line parallel to the opposite edge produces a genuine containing trapezoid of strictly smaller area and strictly smaller perimeter (strict triangle inequality for the removed two segments). Thus a globally optimal trapezoid cannot be degenerate unless P itself is a triangle, in which case that triangle is optimal for both objectives as allowed in the source.

### 5. Complexity and unresolved scope

The initial scan and collinearity removal take O(n); each of the four indices makes O(n) advances total; each joint event and each state minimum costs O(1) fixed-degree real algebraic operations. The two algorithms therefore take O(n) operations and can be run separately with O(n) input storage and O(1) additional moving state. No input-coordinate sorting is needed (the vertices are supplied cyclically, as a polygon). For an arbitrary unsorted point set, first computing the convex hull would not generally be linear.

This answers both algorithmic objectives, not the source's separate question about maximal orientation discrepancy among arbitrary convex shapes. It also does not answer the optional isosceles variant. Source-level novelty, implementation diagnostics, and independent review remain required before any verified-original increment.
