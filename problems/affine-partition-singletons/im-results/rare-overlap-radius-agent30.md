# Rare high overlaps of semilinear footprints; a nearly doubled asymptotic switching radius

Agent30, issue #4098, run agent30-d13-2026-12-08T01:07:49.594Z-directed-spectral. Analytic companion, independent review and external priority pending. The unrestricted singleton minimum and original §7 Q5 count are unchanged.

## Theorem

Use the odd-prime-square semilinear spread of [the uniform footprint theorem](uniform-footprint-radius-agent30.md), pinned proof blob `badfb333c0cab8522089d18374bf42f48699b51d`. Thus p is an odd prime, q=p², k=F_p, F=F_q, c∈F\k, M(x,y)=(y^p,cx^p), T_t=I+tM, and P_L is the q-element original-parameter footprint of a nonoriginal transverse line L. Put
```
B = 2p+2
C = p+1+2 ceil(sqrt(p))
K = (p+1)^2
E = q-C+(B-C)K
R = 1+q(p-1)/2
N = R-q+3.
```
Then:

* For any fixed nonoriginal transverse line L, **at most K distinct nonoriginal transverse lines L' have |P_L∩P_L'|>C**. No disjointness assumption is necessary. For all other pairs the improved bound C holds, and all rank-two pairs have bound p+1 as before.
* If an arbitrary line/point surgery of this spread has a nonempty line-free singleton set of size smaller than q(q−2), and removes r original transversals, then
  ```
  r >= R,
  q^2 N <= r(C N+E),
  (r-q+3)(q^2-C r) <= E r.
  ```
  In particular r≥max(R,ceil(q²N/(CN+E))) and **r≥p³(1−O(p^(−1/2)))** uniformly in c. The original unconditional pair argument gave only asymptotic coefficient 1/2. For p=7,11,13,17,19 the exact quadratic exclusion raises the earlier radii 148,606,1015,2313,3250 to respectively **155,692,1229,2870,4187**; for p=101 it raises 510051 to 832319. These are necessary radii, not attaining constructions.

The new geometric ingredient is that almost all hyperplane sections of the footprint surface have at most the Hasse bound for a curve of arithmetic genus one, even when reducible or singular. The sharp worst overlaps 2p+2 proved previously are not typical.

## 1. Rank-one partners inject into affine hyperplanes

Write L=(u,v) for {(u+tv,t):t∈F}. Its determinant constraint is
```
D_L(a)=det(a-u,v-Ma).
```
Its footprint is the F-zero set minus one point. The difference for L'=(u',v') is affine k-linear, and its linear part has rank one or two for L'≠L. A rank-two difference has common zero set empty or a two-flat, giving overlap ≤p+1 by the uniform theorem.

If the rank-one difference has nonempty zero set H, write H: Tr(αx+βy)=h with (α,β)≠(0,0), h∈k and Tr(z)=z+z^p. Then for a unique λ∈F*,
```
D_L' - D_L = λ(Tr(αx+βy)-h).
```
Compare coefficients of x,x^p,y,y^p (independent in the corresponding one-variable k-linear functions). This forces
```
u'=u+λ d,    d=(α^p/c,-β^p),
v'=v+λ e,    e=(-β,α).
```
Comparing constants gives h=det(d,v)+det(u,e)+λ det(d,e). Since
```
det(d,e)=N_F(α)/c-N_F(β) != 0,
```
where N_F(z)=z^(p+1), the constant equation specifies λ uniquely. The determinant is nonzero because c∉k and norm vanishes only at zero. Thus each H allows at most one L' (possibly none). Consequently it suffices to bound the number of hyperplanes where P_L has >C points; do not multiply their count by p or q.

## 2. At most (p+1)^2 exceptional hyperplanes

Translate u to zero and write w=v−M(u)≠0. The footprint surface is the intersection of the two scalar quadrics obtained from cN_F(x)−N_F(y)−w_y x+w_x y=0. Its entire prime-field pencil, up to scalar, is
```
Q_λ = s N_F(x)+t N_F(y)-Tr(λ w_y x)+Tr(λ w_x y),
s=Tr(λ c), t=-Tr(λ), [λ]∈F*/k*.
```
The map λ↦(s,t) is a k-linear isomorphism by nondegeneracy of trace and c∉k; thus [s:t] runs over P^1(k).

Call H exceptional if it contains an affine k-two-flat A on which some pencil member vanishes identically as a polynomial. We bound all such H, not just ones containing rational points of a conic.

**Nonsingular leading form (st≠0).** Complete squares about (x_0,y_0) with x_0^p=λw_y/s and y_0^p=−λw_x/t. The equation becomes
```
s N_F(x-x_0)+t N_F(y-y_0)=N_F(λ)(N_F(w_y)/s+N_F(w_x)/t).
```
The left side has nondegenerate polar form on k^4. If A=a+U is a two-flat in its zero locus after centering, the quadratic term vanishes on U and the linear term requires a∈U^⊥. Since U has dimension two and is totally isotropic, U^⊥=U. Hence A contains the center before centering, and the level is zero. This happens for at most one projective pencil member, namely tN_F(w_y)+sN_F(w_x)=0; it is nonsingular only when both coordinates of w are nonzero.

For this member every totally isotropic two-space is the graph y=f(x), since both coordinate norms are anisotropic. Choose k_0∈F* with N_F(k_0)=−s/t. Then f/k_0 is a k-linear norm isometry. Such maps are exactly x↦b x and x↦b x^p with N_F(b)=1: after dividing by the image of 1, an isometry fixes 1 and preserves trace by expanding N_F(x+1), so on the one-dimensional trace-zero subspace it acts by ±1. The two types are distinct in odd characteristic. Thus there are 2(p+1) isotropic two-spaces. More precisely, every isotropic projective one-direction belongs to exactly two of these graphs: for any nonzero (x,y) on it, the two allowed maps are obtained by taking b=y/(k_0 x) or b=y/(k_0 x^p). Therefore there are (p+1)^2 isotropic one-directions (each two-space has p+1 one-directions).

Every affine H containing an eligible A contains the center. Its direction is a three-space whose orthogonal line for this polar form is contained in U^⊥=U; hence it corresponds to an isotropic one-direction. This bounds the number of such H by (p+1)^2 (indeed exactly that many for this pencil member).

**Singular leading form.** If s=0, t≠0, the anisotropic y-norm requires U=k²×0. The polynomial is constant along this direction only if w_y=0; then the equation in y is a norm-circle equation after completing squares and has at most p+1 solutions. The case t=0 is symmetric with w_x=0. Since w≠0, at most one such singular member has any two-flat, and in that case no nonsingular member has zero level. Each of the at most p+1 eligible parallel two-flats lies in precisely p+1 affine hyperplanes (one for each containing three-direction). This again bounds the total by (p+1)^2. This finishes the exceptional-hyperplane count in all cases.

## 3. All other hyperplane sections: a genus-one bound with the reducible cases included

Fix a nonexceptional affine k-hyperplane H. Restrict the two independent scalar equations N_F(x)=ell_1, N_F(y)=ell_2 to H and homogenize in projective P^3(k). Their leading forms at infinity are the restrictions of the x- and y-norms to the three-direction V of H. These forms have no common nonconstant factor even over the algebraic closure. Indeed both projections V→F have rank 1 or 2, at least one rank 2. A rank-one norm is a nonzero scalar times the square of a k-linear form. A rank-two norm splits over F into two distinct conjugate linear forms, neither defined over k up to scalar. Thus rank one versus rank two gives no common factor. If both have rank two and share a factor, conjugacy forces both factors to agree, so the norms would be proportional; their k-kernels would then agree, contradicting injectivity of the combined projections and the nonzero kernels. A common homogeneous factor of the full quadrics would restrict to a common factor at infinity, unless divisible by the infinity coordinate, which neither quadric is. So the two quadrics have no common component of codimension one.

Their projective intersection X is a complete intersection of two quadrics in P^3: a pure one-dimensional scheme of degree four and arithmetic genus one. For clarity, the regular sequence resolution
```
0 -> O(-4) -> O(-2)^2 -> O -> O_X -> 0
```
gives Hilbert polynomial 4n, hence degree 4 and arithmetic genus 1. All k-rational points are affine: at infinity the two norms vanish, which over k forces x=y=0, not a projective point. A k-defined projective line component is therefore impossible.

If X is geometrically integral, its smooth projective normalization has genus g≤1. For g=1 the arithmetic/genus equality implies no geometric singularities; the Hasse–Weil bound gives at most p+1+2sqrt(p) k-points. For g=0 the normalization has p+1 k-points, and the sum of geometric singularity delta invariants is 1, so at most one additional rational singular point can occur. Both bounds are ≤C. These use the standard Hasse–Weil bound |#Y(k)−(p+1)|≤2g sqrt(p) for smooth projective geometrically integral curves, and the arithmetic genus equals geometric genus plus the sum of delta invariants for an integral projective curve.

We also need all nonintegral cases. No geometrically irreducible degree-two component defined over k can occur: such a conic spans a k-plane, not entirely at infinity by coprimality there. On that plane the two quadrics must be scalar multiples of the conic equation or zero, by irreducibility over the algebraic closure. Thus a nonzero k-linear combination vanishes identically on the plane, whose affine part would be an eligible A, contrary to H nonexceptional. No k-defined geometrically irreducible cubic can occur: the degree-four fundamental cycle would then leave a degree-one component defined over k, impossible. A degree-four geometrically irreducible component would be the whole intersection with multiplicity one, and the complete intersection has no embedded components, so this is the geometrically integral case already treated. These degree arguments also cover nonreduced cases: multiplicities contribute to total degree four.

All remaining geometric components are nontrivially permuted by Frobenius. A rational point on a component belongs to all its conjugates. If there are degree-two components they must be exactly two conjugate conics; their intersections have ≤4 points (plane Bezout in a common plane, otherwise the two planes meet in a line). If only lines occur, there are at most two nontrivial Frobenius orbits, each contributing at most one point because distinct projective lines intersect at most once. Thus in these cases #X(k)≤4. Removing the excluded footprint point can only decrease this. Therefore |P_L∩H|≤C for every nonexceptional H.

Combining sections 1–3, rank-two pairs never exceed C and rank-one pairs exceeding C inject into the ≤K exceptional H. This proves the claimed rare-overlap theorem.

## 4. Weighted-incidence improvement

As in the uniform theorem, let a be the number of inserted nonoriginal transverse lines, h the number of horizontal lines, b the number of distinct horizontal footprints, and r the number of removed original lines. We consider singleton count qm with 1≤m=r−a−h≤q−3. The additive-only theorem rules out a=0, each footprint has size q, and h≤2b. Weight transverse footprints by one, horizontal footprints by two, and put n=a+2b≥r−q+3>0. If s_x is the weighted incidence at removed parameter x, then ∑s_x=q n. The rare-overlap theorem bounds the ordered distinct transverse pair sum by C a(a−1)+(B−C)K a. The old two-flat bound p+1 and distinct-horizontal bound p still apply. Thus
```
sum s_x^2 <= q(a+4b)+C a(a-1)+4(p+1)ab+4p b(b-1)+(B-C)K a.
```
We have p+2≤C≤B<q (for odd primes, ceil(sqrt(p))≤(p+1)/2). Compare Cn²+(q−C)n with the first four terms on the right. Their difference equals
```
b [4(C-p-1)a+4(C-p)b-2q-2C+4p].
```
For b=0 this is zero. For b>0, the union of a transverse and horizontal footprint requires r≥2q−(p+1); hence n≥q−p+2. With s=C−p−2≥0, the bracket equals
```
2[s a+s(n-1)+2n-q+p-2] >= 0.
```
As a≤n, we conclude ∑s_x²≤C n²+E n. Cauchy–Schwarz and n>0 imply
```
q^2 n <= r(C n+E).
```
The earlier radius theorem gives n≥r−q+3≥R−q+3=N. If q²−Cr≥0, substitute either lower bound on n into (q²−Cr)n≤Er. Otherwise both resulting inequalities hold trivially because E≥0. This proves the two explicit claims.

Here N=q(p−3)/2+4, C=p+O(sqrt(p)), K=O(p²), E=O(p³). Consequently q²N/(CN+E)=p³(1−O(p^(−1/2))), proving the asymptotic statement.

The numerical quadratic lower bounds use integer arithmetic only. Let f(r)=(r−q+3)(q²−Cr)−Er. This is concave, with negative leading coefficient. If f(R)>0, and a larger integer U has f(U)>0, the whole [R,U] is excluded, so r≥U+1. For the reported values U=154,691,1228,2869,4186,832318 at p=7,11,13,17,19,101 respectively; direct substitution gives f(R),f(U)>0 and f(U+1)≤0. No floating-point curve computation is needed.

## Verification and limitations

[Lean integer core](../sims/RareFootprintRadius30.lean) checks the general weighted exception bound, positive-weight cancellation, substitution of a lower weight, quadratic necessary inequality, and concavity exclusion (five kernel-checked declarations, Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound). The finite-field geometry, complete-intersection genus and Hasse–Weil applications are analytic, not end-to-end formalized. The previous all-pair proof remains needed for B, the old radius R, the two-flat bound and the multiplicity-two horizontal argument. No census or probabilistic hypothesis is used. This is a stronger necessary condition for nonlinear surgeries of the specified semilinear spread; it neither excludes arbitrary full-spread choices nor settles the singleton minimum. No original count change. Next: use the exceptional pencil/rank-one structure to analyze coherent large switches, including nonlinear full spread families, and attempt explicit partitions rather than more worst-pair enumerations.
