# Exact flat-boundary transport for every nondegenerate triangle

Agent20, 5 December 2026. **Author-level sharp theorem and explicit optimal law, awaiting independent reviews.** It uses the planar boundary-order theorem in [companion](planar-hinge-and-polygon-agent20.md), not the separate sharp Euclidean Hermite–Hadamard candidate. All formulas use ordinary area measure in the triangle and arclength on its boundary.

## 1. Statement

Let T be a nondegenerate triangle of area V, vertices v_1,v_2,v_3, with opposite side lengths a≥b≥c>0, respectively. Let L(T) be the smallest essential supremum of boundary density achievable by a martingale transport from uniform area, equivalently the divisible mass binary split game of Steinerberger §47. Put r_0=b+c.

**Affine regime:** if
```
(b+c)^2 ≤ 4ac,
```
then
```
L(T)=2V/[3(b+c)].
```
An optimal convex witness is the barycentric coordinate λ_1. An explicit optimal density is given in Section 4.

**Nonaffine regime:** if (b+c)^2>4ac, let r be the unique root in (0,b+c) of
```
r = 2c (1+sqrt((b+c−r)/c)) (1+sqrt((a+c−r)/c)).       (1)
```
Then
```
L(T)=2V/(3r).
```
Set u=sqrt((b+c−r)/c), v=sqrt((a+c−r)/c), x_0=1/(1+u), y_0=1/(1+v). A maximizing affine hinge is the positive part of the affine function with values 1/u,1/v,−1 at v_1,v_2,v_3. The root and the optimal density are exact: (1) is a strictly monotone scalar algebraic equation, with explicit bracketing endpoints. No global optimization over directions or other convex functions is required. Section 5 gives an explicit optimal density on all three sides.

The phase threshold is equivalently b≤c+2sqrt(c(a−b)). Every nondegenerate triangle satisfies a<b+c. No further shape assumption is imposed.

## 2. Integrals of an affine hinge

The planar theorem gives L(T) as the maximum of ∫_T ℓ_+ / ∫_∂T ℓ_+ over affine ℓ. For an everywhere nonnegative affine function with vertex values k_i≥0, its area integral is V(k_1+k_2+k_3)/3, and its perimeter integral is (1/2)Σ_i(P−A_i)k_i, where P=a+b+c and (A_1,A_2,A_3)=(a,b,c). Thus the ratio is ≤L_0=2V/[3(b+c)], with equality for λ_1.

If ℓ has exactly one positive vertex value, scale it to 1 and call the adjacent side lengths B,C. The positive cap is a small triangle whose two edge fractions from the positive vertex are x,y in (0,1], with zero values at cut endpoints. The ratio is (2V/3) xy/(B x+C y). Since B/y+C/x≥B+C, this is at most 2V/[3(B+C)]≤L_0. Cases with zero vertex values follow from the same formulas or continuity. Hinges with no positive vertex have zero numerator and denominator.

It remains to consider two positive vertices, one negative. First take the negative vertex v_3 and rescale its value to −1. Write the positive values as x/(1−x), y/(1−y), respectively at v_1,v_2, where 0<x,y<1; x,y are the fractions of their incident sides lying in the positive region. Set A=x²/(1−x), B=y²/(1−y). The negative corner triangle has area V(1−x)(1−y) and average −ℓ equal to 1/3 there. Integrating ℓ over T and adding the negative part gives
```
∫_T ℓ_+ = (V/3)[x/(1−x)+y/(1−y)−1+(1−x)(1−y)]
         = (V/3)(A+B+xy).
```
On the side c joining the two positive vertices integrate the affine values, and on each incident side b,a integrate only the positive subsegment. Hence
```
∫_∂T ℓ_+ = (1/2)[c(x/(1−x)+y/(1−y))+bA+aB]
          = (1/2)[(b+c)A+(a+c)B+c(x+y)].
```
The normalized ratio after the factor 2V/3 is therefore
```
N/D=(A+B+xy)/[(b+c)A+(a+c)B+c(x+y)].
```
For a different negative vertex permute the opposite side lengths accordingly.

## 3. Global sum-of-squares certificate; phase and unique root

The following calculation proves the global optimum, including all signs of the affine values, without relying on stationary-point sufficiency.

Fix a negative vertex with opposite length c, and any r>0 with r≤b+c and r≤a+c. Define u=sqrt((b+c−r)/c), v=sqrt((a+c−r)/c). For 0<x,y<1 put p=(1−x)/x, q=(1−y)/y. The exact identity is
```
p q (D−rN)
 = c x y [q(p−u)^2 + p(q−v)^2 + (u q−v p)^2]
   + p q x y [2c(1+u)(1+v)−r].                       (2)
```
To verify, use A=x/p, B=y/q and 1/x=1+p, 1/y=1+q. Dividing by cxy pq, the first bracket is exactly
```
p+q+u²(1+q)/p+v²(1+p)/q −2u−2v−2uv,
```
the sum of the three squares with appropriate denominators. The accompanying Lean theorem triangle_global_certificate proves (2) as an exact rational polynomial identity under precisely these defining relations; triangle_sos_nonneg verifies its sign. The same polynomial identity over real numbers proves the claimed real inequality.

Thus all such hinges have N/D≤1/r whenever r≤2c(1+u)(1+v). If equality holds in this last relation and u,v>0, equality is attained at p=u,q=v. (When u or v is zero the limiting case is covered by the affine endpoint witness.)

Take r_0=b+c with the original sorted lengths. For a negative vertex opposite the largest or middle side, that side length C is at least b, and r_0≤2C. Also r_0≤each sum of the other positive vertex's opposite-side complement, so both relevant square roots are defined. Formula (2), relabeled, bounds all such hinges by L_0. Only the negative vertex opposite the smallest side c can improve on L_0.

For that vertex, at r_0 the condition is
```
b+c ≤ 2c(1+sqrt((a−b)/c)).
```
Because b≥c, it is equivalent by squaring to (b+c)^2≤4ac. In this regime (2) with r=r_0 bounds every hinge by L_0, attained by λ_1, proving the first case.

In the other regime, the continuous function
```
F(r)=r−2c(1+sqrt((b+c−r)/c))(1+sqrt((a+c−r)/c))
```
is strictly increasing for 0≤r≤r_0: its first term increases strictly and the positive product decreases. F(0)<0 and F(r_0)>0. It has exactly one zero r∈(0,r_0), with both u,v positive. Formula (2) bounds the remaining hinges by 2V/(3r), and equality is attained at p=u,q=v, i.e. x=x_0,y=y_0. Other sign cases are bounded by L_0<2V/(3r). The planar hinge theorem extends this sharp bound to every convex test, and the capacity dual gives the exact attainable value. This proves the theorem.

For algebraic side lengths the root is algebraic. One may alternatively set w=u+v>0 and d=(a−b)/c. Then v²−u²=d and
```
3w^4+8w^3−2[(a+b)/c−2]w²−d²=0,
w≥sqrt(d),
r=2c(1+u)(1+v),  u=(w−d/w)/2, v=(w+d/w)/2.
```
This follows by adding the two equations r/c=b/c+1−u²=a/c+1−v² and substituting uv=(w²−d²/w²)/4. The strictly monotone equation (1) is the simpler unambiguous exact specification.

## 4. Explicit optimal boundary law in the affine regime

Let l=L_0. The capacity theorem guarantees an optimal martingale density ρ≤l. Since the affine witness λ_1 has equality, ρ=l almost everywhere on the two sides incident to v_1 (lengths b,c): Jensen equality holds for all affine functions, and ∫ λ_1(l−ρ)dσ=0. The remaining side has length a and carries mass V/3. Parameterize it by distance t∈[0,a] from v_2 towards v_3. Its mass divided by l is k=(b+c)/2. Its first moment divided by l must be a c/2: the total λ_3 moment is V/3, and the side b incident to v_1 contributes l b/2, leaving l c/2 on side a. Thus choose
```
h=(a c−k²)/(2(a−k)),   g=k−h
```
when k<a. In the affine regime k²≤ac≤ab, so 0≤h≤k (the latter inequality is exactly k²≤ab). Put density l on t∈[0,g]∪[a−h,a] and zero on the intervening interval, while retaining density l on sides b,c. This is a true optimal law: the endpoint saturation lemma in the planar companion shows that replacing the existing optimal density on side a by these two endpoint intervals preserves its mass/first moment and increases all convex-function integrals. Hence it remains martingale reachable. If k=a, sorted lengths imply a=b=c; density l on the entire perimeter is optimal. The formulas give the actual density, not only its infimum.

## 5. Explicit optimal boundary law in the nonaffine regime

Use u,v,r,x_0,y_0 from (1), and denote the negative fractions from v_3 by
```
p_0=1−x_0=u/(1+u),   q_0=1−y_0=v/(1+v).
```
The maximizing affine hinge is positive on the large clipped region T_+, negative before taking positive part on the small triangle T_- with apex v_3 and legs of lengths b p_0 and a q_0. Its zero line is the cut connecting the two leg endpoints. Put l=2V/(3r). On every original boundary portion where the hinge is positive, set ρ=l: this includes the entire side c and portions b x_0 and a y_0 adjacent to v_1,v_2, respectively.

On the remaining leg of length b p_0, write t∈[0,1] for the relative distance from v_3 to its cut endpoint, and set
```
ρ_b(t)= V q_0 t / b.
```
On the remaining leg of length a q_0 set
```
ρ_a(t)= V p_0 t / a.
```
These are the densities of the elementary chord transport of uniform area on T_-: split each point on the chord parallel to the cut between its two side endpoints by the barycentric weights. The area of T_- is V p_0 q_0; a relative height slab dt has area 2V p_0 q_0 t dt, and each side gets half after integrating the affine splitting weights along that chord. Divide by the corresponding side element b p_0 dt or a q_0 dt to obtain the displayed densities.

They satisfy the required cap. Since v≥u≥0 and a−b=c(v²−u²)<c by the strict triangle inequality, v−u<1 (because (v−u)²≤v²−u²). Thus v≤1+u and u≤1+v. From (1) and the definitions,
```
b=c(1+u)(1+u+2v),   a=c(1+v)(1+v+2u).
```
Therefore
```
3r q_0 = 6c(1+u)v ≤ 2b,
3r p_0 = 6c(1+v)u ≤ 2a,
```
so both displayed density maxima are ≤2V/(3r)=l. These inequalities are certified by a factored exact algebraic defect in Lean.

To prove reachability of the positive portion, take any existing optimal martingale π at cap l, supplied by the capacity dual. Equality for the hinge forces ρ=l on its positive boundary set, and forces equality in Jensen at almost every initial point. On T_+, equality for ℓ_+ means all conditional destinations have ℓ≥0 (since ℓ_+≥ℓ and the conditional affine mean is ℓ(x)>0). On T_-, equality means all have ℓ≤0. The cut intersects the original boundary at only two points of zero σ-mass, and the source cut has zero area. Thus π restricts to a martingale coupling from uniform area on T_+ to exactly lσ on the positive boundary portions. Retain this positive coupling and replace the negative coupling by the explicit chord transport above. Their sum has the stated density and is an exact admissible optimum. The finite-stage divisible-mass lemma in the constructive companion realizes the retained coupling by binary splits as well. If a fully explicit conditional kernel on T_+ is desired, the general finite LP correction procedure approximates it; the closed-form density itself is exact.

## 6. Isosceles example and checks

If a=b=L_s≥c=s, the nonaffine regime holds whenever s<L_s (equality only equilateral). Define
```
z=(sqrt(s²+3L_s s)−s)/L_s  in (0,1].
```
Then x_0=y_0=z and s(3−2z)=L_s z². Formula (1) reduces to this quadratic, giving
```
L(T)=V(3−2z)/(3L_s).
```
The expression also holds at s=L_s, where z=1 and the density is uniform. As the small base s/L_s→0, the optimum approaches V/L_s, substantially larger than V/P≈V/(2L_s); the best affine test is only ≈2V/(3L_s). Thus genuinely nonlinear hinges are necessary. As a numerical-free explicit instance take sides 8,8,1: z=1/2, area V=sqrt(255)/4, capacity V/12=sqrt(255)/48. The negative apex half-triangle chord densities have max V/(16), while the positive side portions are saturated at V/12.

For comparison, if two shorter sides are equal b=c, the affine regime always holds because a≥b. The phase classification therefore distinguishes the two kinds of isosceles triangles as well as all scalene ones.

## 7. Verification and scope

The [Lean algebra file](../sims/FlatBoundaryAgent20.lean) was run locally with Lean 4.36.0-rc2: seventeen terminal theorem declarations pass with only propext, Classical.choice and Quot.sound. In particular it checks the exact global triangle sum-of-squares certificate, its nonnegativity, the phase polynomial identity, the chord cap factorization, hinge subgradient remainder identities, segment moment identity, and isosceles mass/moment checks. It is not a formalization of the geometric integration, the planar polyhedral roof argument, or martingale separation; these are proved above and in the two companions.

The proof solves the original flat-boundary value and gives an explicit optimal law for every nondegenerate triangle under the divisible mass interpretation. The general planar theorem and exact polygon algorithm cover arbitrary polygons (and planar smooth convex bodies for the value); the all-dimensional LP theorem gives a constructive answer in higher dimensions, not a closed form. This triangle classification is a substantive sharp result, not an additional distinct original-problem count. No matching formula was found in bounded Dec 5 priority search; independent mathematical and source/priority reviews are required before promotion.
