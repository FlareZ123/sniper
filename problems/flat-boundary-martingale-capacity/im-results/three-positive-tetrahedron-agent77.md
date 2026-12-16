# Three-positive-vertex exact tetrahedron capacity (A77)

## Theorem
Let K be a tetrahedron, V its volume and A_i the area of its face opposite vertex i. Use barycentric coordinates x_1,x_2,x_3 with x_0=1-Σx_i. Write the signed defect, normalized by V, as
\[
D_w(f)=\sum_{i=0}^3 w_i\int_{F_i}f\,d\widehat x-6\int_{\Delta_3}f\,dx,
\qquad w_i=2\Lambda A_i/V.
\]
Here face integrals are ordinary two-coordinate chart integrals (constant integral 1/2); the volume integral of 1 is 1/6. A20's attained dual identifies the least feasible Λ with the martingale boundary capacity. The following is an exact, unrestricted convex-test family, not a grouping assumption.

Choose a,b,c in (0,1). Put Q=ab+ac+bc-2abc, r=(1-a,1-b,1-c),
```
P(a,b,c)=3a²bc-2a²b-2a²c+a²-4abc+2ab+2ac+bc
P0=a²b²c²-2a²b²c+a²b²-2a²bc²+a²bc+a²c²
   -2ab²c²+ab²c+abc²+b²c²
w0=P0/(2Q)
(w1,w2,w3)=(P(a,b,c),P(b,a,c),P(c,a,b))/(2Q).
```
For these weights D_w(f)≥0 for every continuous nonnegative convex f on the tetrahedron. Equality for a nonzero f is attained precisely by positive multiples of
\[
f_*(x)=\left(\sum_{i=1}^3 x_i/r_i-1\right)_+.
\]
Consequently any tetrahedron whose areas satisfy A_i=ρ w_i with ρ>0 has exact capacity V/(2ρ). This gives a three-parameter exact family, including all-distinct-area nonflat tetrahedra. In this sector the entire original convex class is controlled, not just affine hinges. The parameter map to area ratios is injective: if two parameters give the same area ratios, their two exact sharp scales must coincide, and unique extremality then identifies their cutting planes. By invariance of domain the image in the three-dimensional space of area ratios is open. Intersect with the open strict polygon inequalities on areas to obtain actual tetrahedra.

For example, (a,b,c)=(1/4,1/3,1/2) gives
\[
(w_0,w_1,w_2,w_3)=(19/168,39/56,16/21,25/28).
\]
All four weights are distinct and the largest is less than the sum of the others. These face areas, up to scale, are realizable by a tetrahedron (choose noncoplanar outward face-area vectors of the specified lengths summing to zero, then use the Minkowski polytope existence theorem). The normalized cap for A=w is Λ/V=1/2. The exact test is (4x_1/3+3x_2/2+2x_3-1)_+.

## 1. High shell: positive directional Hessian representation
Write a_1=a,a_2=b,a_3=c, R_i(h)=1-a_i+a_i h. The region P where the hinge is positive is parameterized by
\[
x_i=R_i(h)s_i,\quad h\in[0,1],\quad s_i\ge0,\ \sum s_i=1.
\]
Indeed for an interior shell point the function Σx_i/R_i(h) strictly decreases from >1 to <1. The volume Jacobian is J=Σ_i s_i a_i R_j R_k (j,k the other indices). On s_i=0 the side-face Jacobian is a_jR_k s_j+a_kR_j s_k. The outer face h=1 has chart Jacobian 1; h=0 is the internal cut, not a reference face. Put F(h,s)=f(x(h,s)). It is convex along each h-line, and convex on each s-triangle.

Define the h-stress and three angular stresses
\[
K=h^2(1-h)(w_0-abc/2+(abc/2)h),
\]
\[
M_{ij}=s_i s_j(w_i a_j R_k s_j+w_j a_iR_k s_i+C_{ij,k}s_k),
\]
where
\[
2C_{ij,k}=w_i(a_jR_k+a_kR_j)+w_j(a_iR_k+a_kR_i)-w_k(a_iR_j+a_jR_i).
\]
The exact identity
\[
K_{hh}+\sum_{i<j}(\partial_{s_i}-\partial_{s_j})^2M_{ij}=-6J
\]
holds on Σs_i=1 by polynomial expansion (see Lean certificate). K vanishes at h=0,1, K'(0)=0, K'(1)=-w_0. Each M vanishes on the faces incident to its direction. On face s_i=0 the sum of the inward derivatives of the incident M's equals w_i(a_j R_k s_j+a_k R_j s_k), since C_ij,k+C_ik,j=w_i(a_jR_k+a_kR_j). Thus two integrations by parts in h and along each angular chord give the exact high-shell signed defect
\[
D_{w,P}(f)=\int_0^1\int_{\Delta_2}\left(K F_{hh}+\sum_{i<j}M_{ij}D_{ij}^2 F\right)ds\,dh.
\]
For nonsmooth continuous convex f, this follows as a nonnegative inequality by uniform approximation with smooth convex functions on a slightly smaller homothetic argument followed by mollification. The same approximation proves equality rigidity on compact interior subdomains.

For completeness positivity is an explicit algebraic certificate. Put X=a/(1-a),Y=b/(1-b),Z=c/(1-c), T=XYZ+XY+XZ+YZ and H=2(1+X)(1+Y)(1+Z)T>0. Then
```
H(w0-abc/2) =
 X²Y²Z+X²Y²+X²YZ²+X²YZ+X²Z²+XY²Z²+XY²Z+XYZ²+Y²Z².
H C_12,3(0) =
 X²Y²Z+X²Y²+X²YZ+X²Y+XY²Z+XY²+XYZ²+2XYZ+XZ²+YZ².
H C_12,3(1) =
 X²Y²Z²+X²Y²Z+2X²YZ²+2X²YZ+X²Y+X²Z²
 +2XY²Z²+2XY²Z+XY²+4XYZ²+2XYZ+XZ²+Y²Z²+YZ².
```
C is affine in h and the other C's follow by permuting a,b,c. Also w0>0 and the low-side identity below gives every w_i>0. Thus K and all M are strictly positive in the open parameter domain.

## 2. Low simplex: a positive weighted angular comparison
The complement Q_low is the small simplex x_i=r_i y_i, Σy_i≤1. Dividing its signed defect by r_1r_2r_3 gives reference face coefficients d_i=w_i/r_i on y_i=0 and volume coefficient 6; the cut Σy_i=1 contributes no reference measure.

We use A18's one-forbidden-facet weighted angular identity, which can be proved here directly. For v_i>0 let g(s)=Σv_i s_i, S=Σv_i, E=Σ_{i<j}v_i v_j, B=1/6, A=BS/E. On the angular triangle let U denote uniform probability and U_i uniform probability on edge s_i=0. Then for any convex G,
\[
\sum_i (A v_i+B)U_i(gG)-U(gG)\ge0.
\]
In fact the defect is the integral against U of the sum of D_ij²G times s_i s_j(A v_i v_j+B g)/2. The inward boundary derivatives, accounting for the chart factor U=2 ds, yield exactly (A v_i+B)g on edge i. The sum of the angular second derivatives of these three kernels is -g, as follows from AE=BS and B=1/6. All kernels are nonnegative.

Now choose v_i=2w_i/r_i-1. Let U0=1-(1-a)(1-b)(1-c)>0. Polynomial identity gives
\[
v_i=a_i U0/(r_i Q)>0.
\]
In odds variables v=(U0/Q)(X,Y,Z), and with p=XY+XZ+YZ, q=XYZ, s=X+Y+Z, U0/Q=(s+p+q)/(p+q). Therefore
\[
E-S=(U0/Q)\frac{p^2+pq-sq}{p+q}>0,
\]
since p²+pq-sq=X²Y²+X²Z²+Y²Z²+XYZ(s+p). Hence A<1/6 and d_i/3=(1+v_i)/6 > Av_i+B.

Parameterize the small simplex by y_i=h^{v_i}s_i, 0<h<1, Σs_i=1. The volume Jacobian is h^{Σv_i-1}g(s), the side-face i Jacobian is h^{Σv_i-v_i-1}g(s) on that edge. For each fixed h the pullback G is convex and nonnegative. The normalized volume term in the slice is 3U(gG); the boundary term is Σ_i d_i h^{-v_i}U_i(gG), which strictly dominates the angular comparison above unless G is identically zero. Integrate with factor h^{Σv_i-1}. This proves D_{w,Q_low}(f)≥0, strict if f is nonzero anywhere in the low simplex interior (by continuity, convexity and the strict coefficient reserve).

## 3. Equality and scope
The given hinge vanishes on the low simplex and is affine on the high shell, so both signed defects vanish. Conversely equality forces f=0 on the closed low simplex. The positive high-shell stresses imply vanishing distributional directional second derivatives on compact interior subsets in the parameter coordinates. Consequently F is affine in h separately and affine in s separately. Equivalently F=Σs_i(U_i+V_i h); the inverse coordinate map is smooth in the interior, so f there is smooth. Its physical Hessian is positive semidefinite and vanishes on the h-direction and angular tangent directions; those span the full tangent space by J>0, so that Hessian is zero. Thus f is affine on the connected high shell, zero on the cut, and a positive multiple of the stated hinge. Nonzero affine tests cannot achieve equality. This is a genuine new nonaffine capacity family.

Credit: attained dual and tagged/untagged scope from A20, A5, B60 and A56; the weighted angular low-side comparison is A18's one-forbidden-facet identity. The high-shell certificate and its general rational parametrization are new here. Earlier A77 results classify all repeated-area tetrahedra; the present family handles a new open sector of four-distinct-area profiles. It does not by itself establish the two-positive-vertex sector or full tetrahedron classification. The Lean file checks four exact polynomial identities, not the analytic proof end-to-end. Independent review, priority and the original §47 gate are pending; no new verified original count.
