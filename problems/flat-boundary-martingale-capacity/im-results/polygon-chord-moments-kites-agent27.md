# Exact polygon capacity by chord moments; all symmetric kites and a two-side triangle theorem

Agent27, 2026-12-06, issue #4066; run agent27-d18-fallback-2026-12-06T00:27:36.725Z-quartz.

**Author-level analytic companion, independent review and external priority pending.** This uses A20's exact planar hinge reduction and compact martingale duality (planar proof blob 61ec0d294e8c3f8475c44900b9321e5ddd96d74b; all-dimensional construction a58afb2978d9fc6d5083cce052ec8bf062024f35). It does not duplicate the prior Nazarov–Ryabogin planar roof mechanism, does not count another original, and does not claim general exact untagged attainment.

## 1. Stationary chord equations and a bounded-degree polygon algorithm

For a compact full-dimensional planar convex polygon K, let μ be area measure, σ boundary arclength, V=μ(K), P=σ(∂K). The sharp cap L is the minimum over martingale boundary marginals ν≤Lσ. A20's dual/planar theorem gives the attained maximum of R(h)=∫h_+ dμ/∫h_+ dσ over affine h with positive denominator. Remove redundant collinear vertices.

For any maximizing affine h with both signs in int K, let C=K∩{h≥0}, and J=∂K∩{h≥0} (the original boundary arc, excluding the new chord). Define S=area(C), T=length(J), M=∫_C x dx, B=∫_J x dσ. Then
```
S=L T,     M=L B.                                      (1)
```
Indeed the hinge integral is differentiable with respect to the three affine coefficients at h: its zero line has area zero and meets the original boundary at just two points (even if a point is a vertex). Dominated convergence gives the derivative ∫_{h>0} k for each affine variation k. The differentiable function ∫h_+ dμ−L∫h_+ dσ has a global maximum zero at h, proving (1) with k=1,x_1,x_2. Conversely for any chord satisfying (1) with S,T>0, its hinge ratio is S/T because h is affine. Such a chord is a candidate, not necessarily a global maximizer.

The everywhere nonnegative affine tests are covered exactly by the N supporting-edge distances, for an N-vertex polygon. The cone of affine functions nonnegative at all vertices is a full-dimensional pointed polyhedral cone in three variables. An extreme ray must have two independent active constraints, hence vanish at two distinct vertices and therefore on a supporting edge; its generator is that edge's nonnegative affine distance. Every nonnegative affine function is a nonnegative sum of these generators, and its ratio is a denominator-weighted average of theirs. This also covers the constant test V/P.

For each ordered pair of distinct cut edges, the CCW positive arc has a fixed vertex chain A=p_(i+1),...,B=p_j. Let a be the unit vector on the first edge pointing backward from A, and b the unit vector on the last edge pointing forward from B. Cut endpoints X=A+u a and Y=B+v b, with u,v in their respective closed edge-length intervals. Let S0,M0 be area and first moment of the fixed core polygon A,...,B (closed by B→A), with zero for a chain of length at most two; let T0,B0 be length and first moment of the fixed open boundary chain. Put
```
S1 = u det(B−A,a)/2
S2 = [v det(B−A,b)+uv det(b,a)]/2
S  = S0+S1+S2
M  = M0+S1(X+A+B)/3+S2(X+B+Y)/3
T  = T0+u+v
B_m= B0+u A+u² a/2+v B+v² b/2.                         (2)
```
These follow from the core plus triangles XAB and XBY, allowing zero areas; equivalently the signed shoelace and triangle first-moment formulas. They also apply when A=B. Use only X≠Y, 0<S<V, T>0, i.e. genuine interior-crossing chords. Vertex endpoints are included with zero or full parameter length; a supporting line is already handled by the affine case.

Thus all nonaffine global maxima lie among real solutions in these boxes of the two coordinate quartics
```
T M_1−S B_(m,1)=0,       T M_2−S B_(m,2)=0.            (3)
```
The maximal ratio is the largest of the N affine ratios and the values S/T from (3). There are only O(N²) systems with two degree-at-most-four equations and a fixed number of polynomial inequalities. Prefix sums of edge lengths, arclength first moments, shoelace terms and signed area first moments compute the four core constants in O(1) field operations per ordered pair after O(N) preprocessing. No variable-sized quantifier-elimination problem is needed for the value.

Degeneracies need not be assumed away. The real semialgebraic solution set of (3) in each admissible box has finitely many connected components and admits a sign-invariant cylindrical algebraic decomposition of fixed size/degree in the real-algebraic oracle model. The ratio S/T is constant on every connected component: along a piecewise C¹ semialgebraic path in the solution set, the affine hinge h_{u,v}(z)=det(X−Y,z−X) has positive denominator, satisfies the three stationary derivatives, and by the chain rule its ratio has derivative zero. The same holds at endpoints by continuity. (Connected semialgebraic sets are semialgebraically path connected with piecewise C¹ paths.) Therefore sample every nonempty CAD cell of the stationary set and evaluate S/T there; this returns all distinct candidate values even in the presence of positive-dimensional solution components. All coefficients are algebraic for algebraic vertices. The number of cells per pair is bounded by an absolute constant from fixed dimension, degree and polynomial count; this is a bounded-degree, quadratic-number-of-subproblems algebraic algorithm, NOT a quadratic bit-complexity claim about the field of all edge lengths. It improves the explicit optimization stage of A20's general QE algorithm; the latter also constructs a boundary optimizer and remains valid.

## 2. Saturated cells, parallel-side exclusion, and noncrossing maximum cuts

Fix any optimal marginal ν and an associated martingale coupling. For a maximizing hinge h the two nonnegative deficits in
∫h_+ dμ≤∫h_+ dν≤L∫h_+ dσ
both vanish. Thus ν=Lσ on {h>0}. Moreover each source x with h(x)>0 sends only to {h≥0}, since equality in Jensen for h_+ is equivalent to E[(-h(Y))_+|x]=0 there; the negative side similarly cannot send to {h>0}. As ν has no atoms and an interior-crossing line meets ∂K in two points, no positive mass is carried to the chord endpoints. Area gives the chord itself zero source mass.

For finitely many maximizing hinges, every open sign cell therefore sends its area mass only to its own original boundary portion, preserving its centroid. If at least one sign is positive, that boundary portion is saturated, and area and first moment equal L times the arclength moments. Call such a cell saturated.

**Two-edge arc obstruction.** A positive-area convex sign cell with connected original boundary arc containing at most one polygon vertex strictly inside the arc cannot be saturated. For no internal vertex its terminal arc lies on a line, so its area centroid is off that supporting line. For one internal vertex O the terminal arc consists of segments OA and OB. The entire cell is contained in the cone of the two rays by convexity of the original polygon. Use the affine coordinate q with q(O)=0, q(A)=q(B)=1. On the arc its arclength mean is 1/2, regardless of the two side lengths. The closure of the cell contains triangle OAB; its area mean of q is 2/3. Every additional point of the cell outside that triangle has q≥1 in the cone. The area mean is therefore at least 2/3, a contradiction. This proves in particular that a single maximizing positive cap cannot contain only one strict internal arc vertex.

**Crossing restriction.** If two distinct maximizing chord lines intersect transversely in int K, all four open sectors have positive area and their original boundary portions are connected arcs (radial directions from the interior intersection give a homeomorphism of the direction circle and ∂K). Three sectors have a positive sign and are saturated. Each needs at least two distinct internal arc vertices by the obstruction. The three interiors of arcs are disjoint. Consequently every such pair of transverse maximum chords requires at least six polygon vertices. For N≤5 no two nonaffine maximizing chords cross in int K. More generally three maximum chord lines cannot bound an all-interior triangular sign cell: no source in that positive-area cell could reach the original boundary, regardless of saturation.

**Parallel-side exclusion.** A maximizing chord cannot meet the relative interiors of two parallel polygon sides. Let d be chord length, n its unit normal, and e_i,e_j the unit cut-side tangents. For any affine variation k of h=n·x−s, the second derivative of ∫h_+ dμ−L∫h_+ dσ is
```
∫_chord k² dl − L[k(X)²/|n·e_i| + k(Y)²/|n·e_j|] ≤ 0. (4)
```
For the area term, use coordinates normal/tangent to the zero line and differentiate the moving threshold; for an edge term use its arclength affine coordinate. Both endpoints are strictly interior to sides, so these second derivatives exist in a neighborhood. On the chord k interpolates its endpoint values, giving integral d(k(X)²+k(X)k(Y)+k(Y)²)/3. In particular with r=|n·e_i|,s'=|n·e_j|, arbitrary endpoint values give the stronger necessary bound
```
L ≥ d/6 [r+s'+sqrt(r²−r s'+s'²)].                       (5)
```
This is the largest eigenvalue of d/3 times the symmetric matrix with diagonal r,s' and offdiagonal sqrt(r s')/2. For parallel sides r=s' and their perpendicular separation w=d r, so L≥w/2. But by the divergence theorem applied to C in the slab 0≤z≤w (z is the coordinate perpendicular to the sides), the field (z−w/2,0) in slab coordinates has divergence 1 and zero integral over the straight chord from z=0 to z=w. Hence S=∫_J (z−w/2)n_z dl < w T/2: strict because a positive-length portion of the arc traverses interior slab coordinates, where |z−w/2|<w/2. This contradicts S/T=L. The same argument excludes interior parallel-tangent cut endpoints on smooth bodies where (4) applies. At polygon vertices the two-sided Hessian may fail, and the algorithm in §1 correctly retains those endpoint cases.

## 3. Exact capacity of a triangle with only two adjacent sides allowed

This auxiliary boundary-subset theorem is useful for cells separated by an optimal cut. Let T be a nondegenerate triangle with area W, vertices O,A,B, adjacent sides OA,OB of lengths U,V>0. The target reference measure τ is arclength on these two sides ONLY, not AB. The exact minimum density cap for martingale transport of uniform area to τ is
```
L_two = W (U+V+sqrt(U²−UV+V²))/(3UV).                    (6)
```
For U=V, this equals W/U and is attained by the single horizontal chord split parallel to AB. In general primal attainment follows by compactness, but the dual hinge supremum is not attained; its extremizing hinges converge to a zero-on-AB supporting test. This is a boundary-subset statement, not A20's three-side triangle capacity.

Proof: the compact-separation martingale dual works unchanged for an arbitrary finite nonnegative reference measure τ on the boundary (replace σ by τ in the separation against 0≤ν≤Lτ). A20's planar hinge theorem is stated for arbitrary nonnegative boundary measures, so it suffices to bound the hinge ratios. Write h_0,h_1,h_2 for the affine values at O,A,B. If all nonnegative, the numerator is W(h_0+h_1+h_2)/3, denominator [U(h_0+h_1)+V(h_0+h_2)]/2, ratio ≤2W/(3 min(U,V)). If just A is positive, the positive subtriangle integral is W h_1³/[3(h_1−h_0)(h_1−h_2)], and the side integral is U h_1²/[2(h_1−h_0)], giving ≤2W/(3U). The B case is symmetric. If O is the only positive vertex, write fractions p=h_0/(h_0−h_1),q=h_0/(h_0−h_2); the ratio is 2W p q/[3(Up+Vq)]≤2W/[3(U+V)]. If O and A are positive but B is negative, convexity gives numerator ≤W(h_0+h_1)/3 by barycentric interpolation of h_+ at the vertices, while the full OA side alone gives denominator U(h_0+h_1)/2. Likewise for O and B. All-zero/negative cases have zero numerator; zero vertex values are included by continuity or the same formulas. Every preceding bound is strictly below (6).

The remaining sign pattern has h_0<0 and both h_1,h_2>0. Normalize h_0=−1, let u,v∈(0,1) be the fractions of OA,OB on the positive side, so h_1=u/(1−u),h_2=v/(1−v). Put A'=u²/(1−u),B'=v²/(1−v). Integrating the signed affine function over the whole triangle and correcting its negative apex triangle gives
```
N=W(A'+B'+uv)/3,  D=(U A'+V B')/2.
```
Since uv<sqrt(A'B'), the ratio is strictly below 2W/3 times the largest generalized eigenvalue of the pair (matrix [[1,1/2],[1/2,1]], diagonal(U,V)). This eigenvalue is (U+V+sqrt(U²−UV+V²))/(2UV); its eigenvector has two strictly positive entries. Conversely choose u=ε x,v=ε y with (x,y) that positive generalized eigenvector and ε↓0. Dividing by ε² gives the eigenvalue ratio in the limit. This proves (6) including the nonattainment assertion. Compactness plus the dual gives a primal optimal marginal supported on the two sides. The boundary cap at an optimal cut must obey (6) whenever either sign cell is a triangle with exactly those two original side segments. In fact (5) for its chord gives exactly the same bound because |n·e_i|=2W/(d U), |n·e_j|=2W/(d V).

## 4. Every reflection-symmetric kite: explicit sharp quartic and canonical density

Let K be the convex hull of (−a,0),(a,0),(0,b),(0,−c), with a,b,c>0. Define
```
s_b=sqrt(a²+b²),  s_c=sqrt(a²+c²),
V=a(b+c),        P=2(s_b+s_c),
m=(b−c)/3,      m_σ=(b s_b−c s_c)/P,   δ=m−m_σ.
```
Then K is flat (L=V/P) precisely when
```
b=c  or  3a²=b²+c²+4bc.                                (7)
```
If δ≠0, reflect y→−y if necessary so δ>0 (exchange b,c). For 0≤t≤c put
```
N(t)=V(m+c−t)+a t³/(3c),
D(t)=P(m_σ+c−t)+s_c t²/c,
S(t)=V−a t²/c,
T(t)=P−2s_c t/c.
```
There is exactly one root t_* in (0,c) of the explicit quartic
```
N(t)T(t)−D(t)S(t)=0.                                   (8)
```
The sharp value is L=S(t_*)/T(t_*)=N(t_*)/D(t_*). It strictly exceeds the best everywhere-nonnegative affine bound. The unique maximizing affine hinge up to positive scale is (y+c−t_*)_+ in these oriented coordinates. The unique minimum-L² optimal boundary density is
```
g(y)= L                       on y>−c+t_*,
      a(y+c)/s_c              on −c≤y<−c+t_*.
```
For δ<0 undo the reflection. The formula evaluates a new genuinely nonaffine polygon family, not a homothetic frustum with a single linear section-width profile.

**Why an axial hinge suffices.** Suppose L>V/P. Any everywhere-nonnegative affine candidate can be averaged with its reflection x→−x, retaining ratio, to give an axial affine function. A nonaffine maximizing hinge h=αx+βy+γ with α≠0 has the reflected maximizing hinge h'=−αx+βy+γ. If their distinct lines cross in int K, this contradicts the six-vertex crossing restriction (§2). Otherwise the open positive caps are either disjoint, nested, or cover K except their zero lines. To see the classification, use the affine map z↦(h(z),h'(z)): if nonparallel lines miss an interior intersection, the convex image cannot meet all four strict quadrants (separation of the origin would exclude a quadrant). Parallel lines give the same elementary classification. Symmetry gives equal areas; nesting then implies equal caps, impossible for distinct crossing-interior lines. A coincident off-axis line can only be x=0 with opposite signs, giving coverage. Coverage forces ν=Lσ on the entire original boundary except finitely many points, contradicting L>V/P. In the disjoint case neither axial vertex can be strictly inside either positive boundary arc, since h=h' on the axis; and no cap can contain both off-axis vertices strictly, since reflection would put both in the other cap. Thus each cap has at most one internal arc vertex and cannot be saturated by §2. This eliminates every nonaxial interior-crossing maximum. For L=V/P the constant hinge already suffices. No unproved symmetry assertion about arbitrary convex test functions is needed.

**Axial computation and uniqueness.** For upward hinges, the section densities in y are
```
μ_y: 2a(y+c)/c on [−c,0],  2a(b−y)/b on [0,b];
σ_y: 2s_c/c    on [−c,0],  2s_b/b    on [0,b].
```
With t=s+c, hinge (y−s)_+, t∈[0,c] gives N,D in (8) by integrating the full signed affine expression and adding the negative lower-tip integral. The cap mass and arc length are S,T. For t∈[c,b+c), the hinge ratio is a(b+c−t)/(3s_b), and its cap mass/arc ratio is ρ(t)=a(b+c−t)/(2s_b), strictly decreasing. On [0,c], ρ=S/T, with derivative having the sign of
```
s_c V − a P t + a s_c t²/c,
```
which is strictly decreasing there, starting positive (its derivative is −aP+2a s_c t/c≤−2a s_b<0). Thus ρ strictly increases up to a unique peak (possibly at c) and strictly decreases thereafter, on the full threshold interval. Write R=N/D, using the full-tail integrals N(t)=∫_t^(b+c) S(u)du, D(t)=∫_t^(b+c) T(u)du. The sign of R' is that of N−ρD, since N'=−S,D'=−T. Its latter derivative is −ρ'D. On the decreasing tail of ρ, N−ρD<0 by the strict tail weighted-average comparison. Before the peak it is strictly decreasing, so it crosses zero once iff its value at 0 is positive. That value has sign δ, from R(0)=(V/P)(m+c)/(m_σ+c) and ρ(0)=V/P. In particular if δ>0 there is precisely one crossing, before c, since R(c)=2ρ(c)/3. At the root ρ'>0, so a t_*/s_c<L. If δ≤0 the upward ratio decreases strictly on (0,b+c). Thresholds s≤−c give everywhere-nonnegative affine tests: their ratio is (V/P)(m−s)/(m_σ−s), bounded by the t=0 ratio when δ>0 and V/P otherwise. Reflecting gives the downward alternative with sign −δ. If δ=0 every axial hinge is bounded by V/P, which together with axial sufficiency proves flatness. If δ>0 the unique root is a strict global axial maximum, exceeding the best affine ratio, and the off-axis argument proves global uniqueness. Finally the sign of δ is the sign of (2b+c)s_c−(b+2c)s_b; squaring these two positive terms gives sign (b²−c²)(3a²−b²−c²−4bc). This yields (7), including noncentrally symmetric flat kites.

**Explicit canonical optimal law.** Every optimal coupling preserves the two halfspaces of the maximizing axial hinge and saturates its positive boundary arc. Existence of an optimal coupling from the compact dual implies that its restriction to the positive cap is a martingale from exactly that cap's uniform area to Lσ on that arc. Keep any such restricted coupling. On the remaining lower tip triangle, use the horizontal full chord splits parallel to its excluded base. Each source horizontal slice has length 2a(y+c)/c, and by integrating the barycentric weights half its mass reaches each endpoint. Each lower side has arclength Jacobian s_c/c, giving exactly g(y)=a(y+c)/s_c<L by the strict root condition. Combining the two disjoint cap couplings constructs the stated marginal, with at most two tagged binary generations by the planar case of A20's first-boundary realization (one on the lower cap). This construction uses the existence theorem for the positive cap; it is not an explicit deterministic positional realization there.

For any other optimal marginal its density on the positive arc equals L, and the lower-tip marginal must have exactly the lower-tip area mass and first moments. The proposed lower density is an affine function of y. If q is any competing lower density, the mass and first moment equalities give ∫g(q−g)dσ=0. Consequently ∫q²−∫g²=∫(q−g)²≥0, with equality only if q=g a.e. Thus this is the unique minimum-L² optimal marginal, giving A20's canonical optimizer explicitly for every kite. In the flat case ν=(V/P)σ is already the unique optimal marginal.

## 5. Reproduction, status and next obligations

The independent diagnostic [check_polygon_capacity_agent27.py](../sims/check_polygon_capacity_agent27.py) verifies the cap area/first-moment coefficients against direct exact shoelace integration (4,560 cases), the two-side triangle generalized-eigenvalue bound and rational hinge identity (82,885 exact rational checks), and the all-kite formula against 620,000 independently clipped floating full-hinge comparisons, including both centroid-discrepancy orientations and noncentral flat kites (max sampled ratio/cap 1.0000000000000004, roundoff). These are diagnostics, not the proof of completeness. Examples (a,b,c)=(12,9,5),(15,8,20),(1,4,1) have caps approximately 3.0404710750,5.1089491144,0.5258227655. For (sqrt(13/3),2,1) the exact flat cap is V/P.

The proof is analytic and conditional on the cited exact planar hinge and compact-duality results; no full Lean formalization or independent review of the new theorems is claimed. No literature priority gate has been passed for these particular improvements. The original §47 status is unchanged. Future work: derive explicit untagged attainment on the saturated kite cap, use the crossing/saturation geometry to settle further quadrilateral or symmetric pentagon families, and construct an efficient primal optimizer rather than only the general bounded-degree value algorithm.
