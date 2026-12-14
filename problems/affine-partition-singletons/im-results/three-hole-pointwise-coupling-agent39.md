# Three-hole moment coupling and the e=3 thirteen-line exclusion

Agent39, 2026-12-14. This is an analytic author-team proof, not an independent persistent-agent review. The finite inputs for the partition application are stated explicitly; the coupling theorem itself has no finite enumeration.

## 1. Purpose and hypotheses

For a d=13,e=3 thirteen-line class, the global parameters are
\[
T=65,\qquad \sum_t D_t=10,\qquad H\ge7. \tag{1}
\]
The high contained directions are pairwise distinct by Section 3 of thirteen-line-frontier-agent39.md.

The positivity theorem in three-hole-four-row-agent39.md, Sections 1–4, supplies the following input: for every high direction, its scalar deficit measure is the sum of three point masses in the scalar-trajectory parameter plane. In particular that high direction is single-occurrence, and at every low slice its hole projection is constant D_t plus a three-point multiset. The exceptional scalar values depend affinely on the slice parameter in each fixed high direction.

The apparent gap is that the three projected exceptional values in different directions might not be projections of the same three points. We prove that they are, at every low time. We do not require or assert that the three coupled virtual points form three affine trajectories across time. Pointwise coupling suffices for the row-support argument.

## 2. Moment polynomials and a forced Hessian identity

Use a common affine coordinate plane in the slices. The 65 transverse block trajectories are u_j+t v_j. Let B_t be the actual singleton holes; its cardinality is 17D_t+3.

For every linear form L and 1<=k<=15, the sum of L^k over a full affine line in F17^2 is zero in the field. Therefore
\[
\sum_{z\in B_t}L(z)^k=-\sum_{j=1}^{65}L(u_j+t v_j)^k. \tag{2}
\]
Its raw degree-k moment has time degree at most k. Since |B_t|=3 in the field, its centroid
\[
c(t)=\tfrac13\sum_{z\in B_t}z
\]
is affine in t. Define the centered binary forms
\[
Q_t(L)=\sum_{z\in B_t}L(z-c(t))^2,\qquad
R_t(L)=\sum_{z\in B_t}L(z-c(t))^3. \tag{3}
\]
Their coefficients have time degrees at most two and three.

For Q=q_20 X^2+2q_11 XY+q_02 Y^2, put det(Q)=q_20 q_02-q_11^2. Hess(R) is the determinant of the matrix of second derivatives of R.

At a high time, the centered hole set consists of three vectors. Their linear forms l_1,l_2,l_3 satisfy l_1+l_2+l_3=0. Direct differentiation gives
\[
\operatorname{Hess}(R)=-6\det(Q)Q,\qquad
Q=\sum_i l_i^2,\quad R=\sum_i l_i^3. \tag{4}
\]
For l_1=X,l_2=Y,l_3=-X-Y, one has Q=2X^2+2XY+2Y^2, det(Q)=3, and R=-3XY(X+Y), verifying the constant. Both sides transform by the same determinant factor under a linear coordinate change. The dependent cases follow because this is a polynomial identity.

Both sides of (4), for (3), have time degree at most six. There are at least seven distinct actual high times, so
\[
\operatorname{Hess}(R_t)=-6\det(Q_t)Q_t \quad\text{for all }t \tag{5}
\]
is a polynomial identity, not merely a high-slice identity.

## 3. Nondegenerate quadratic forms give three formal points

Work over an algebraically closed field of characteristic seventeen. Suppose det(Q) is nonzero and (5) holds. After a linear coordinate change take Q=XY; the identity is equivariant.

Write
\[
R=aX^3+3bX^2Y+3cXY^2+dY^3.
\]
The Hessian identity becomes
\[
ac=b^2,\qquad bd=c^2,\qquad ad-bc=\tfrac1{24}. \tag{6}
\]
If b,c were both nonzero, the first two relations would imply ad=bc, contradicting the third. If either is zero, the equations force the other to be zero. Thus b=c=0 and ad=1/24.

Choose a primitive cube root of unity omega and u,v satisfying
\[
u^3=a/3,\qquad uv=1/6.
\]
Then v^3=d/3. The forms
\[
l_j=u\omega^jX+v\omega^{-j}Y,\qquad j=0,1,2, \tag{7}
\]
have sum zero, square sum Q, and cube sum R. Hence
\[
P(Z;X,Y)=Z^3-\tfrac12Q(X,Y)Z-\tfrac13R(X,Y) \tag{8}
\]
splits as the product of Z-l_j(X,Y). The desired centered three-point multiset therefore exists over the algebraic closure when Q is nondegenerate.

## 4. Degenerate times: alignment follows from the time family

Define the binary cubic Jacobian
\[
J_t=(Q_t)_X(R_t)_Y-(Q_t)_Y(R_t)_X. \tag{9}
\]
Its coefficients have time degree at most five. For the centered formal triples above,
\[
J^2=6\det(Q)(Q^3-6R^2). \tag{10}
\]
Indeed, for Q=XY, R=aX^3+dY^3 and ad=1/24, one has J=3dY^3-3aX^3, and expansion proves (10). Coordinate covariance gives it in all coordinates.

There are two cases for the time family.

* If det(Q_t) is not identically zero, apply Section 3 over the algebraic closure of F17(t). It gives (10) in that function field. Both sides have polynomial coefficients in t, so (10) is a polynomial identity and specializes at every time. Whenever det(Q_t)=0, it forces J_t=0.
* If det(Q_t) is identically zero, at an actual high-time triple write the centered forms as l_1,l_2,-l_1-l_2. Then det(Q)=3 det(l_1,l_2)^2, so the three vectors are collinear and J=0. Thus J_t vanishes at all at least seven high times. Its degree is at most five, so J_t is identically zero.

In either case, a rank-one quadratic at a low time satisfies J=0. Normalize it as Q=qX^2 with q nonzero. Then J=2qX R_Y, so R_Y=0 and R=rX^3. Let rho_1,rho_2,rho_3 be the roots, with multiplicity, of z^3-qz/2-r/3 over the algebraic closure. Newton's identities show that l_i=rho_i X have sum zero, square sum Q and cube sum R. Thus (8) again splits into linear forms.

If Q=0, equation (5) says Hess(R)=0. A binary cubic with zero Hessian in characteristic seventeen is a scalar times the cube of a linear form. In the notation of (6), the equations are ac=b^2, ad=bc, bd=c^2. If a is nonzero, they give R=a(X+(b/a)Y)^3. If a=0, they force b=c=0 and R=dY^3.

Write R=rL^3, choose u^3=r/3, and take l_j=u omega^j L. Their square sum is zero and their cube sum is R. Equation (8) splits in this case too, including R=0.

Consequently (8) factors into three linear forms at every time, in every rank of Q.

## 5. Descent to F17 and simultaneous coupling

Fix one low time. For each high normal L, the separate positivity theorem gives a multiset of three exceptional scalar values, in addition to the uniform part of the hole projection. Uniform multiplicities contribute zero to field moments of degrees one, two, and three. After subtracting the projected centroid, the three exceptional values have sum zero, square sum Q(L), and cube sum R(L). Their monic characteristic polynomial is exactly the specialization of (8).

Let the formal linear factors from Sections 3–4 be Z-l_i(X,Y). Choose any two independent high normals over F17. At each of these normals every root of the specialized cubic belongs to F17, since its exceptional scalar multiset does. Thus each l_i takes values in F17 on both normals. Evaluations on a basis determine its coefficients, so both coefficients of every l_i belong to F17.

The formal centered points are therefore actual F17^2 points. Add back c(t) to obtain a three-point multiset C_t. In every high normal, its projected multiset has the same monic cubic as the exceptional scalar values and is exactly that multiset, including multiplicities. Hence
\[
\mathbf1_{B_t}-\mathbf1_{C_t} \tag{11}
\]
has constant projection D_t in all H high directions simultaneously. Repeated virtual points are allowed at this stage. No affine matching of points between different times was assumed.

This proves the analytic pointwise coupling theorem.

## 6. The deficit bound leaves only H=7 or H=16

A low slice has 17D_t+3 holes on 4+D_t omitted rows. Subtracting C_t adds at most three supporting rows, giving at most 7+D_t rows. Its contained direction differs from every high direction by single occurrence.

The supporting-row moment lemma in Section 4 of thirteen-line-frontier-agent39.md applies whenever 7+D_t<=H. Every signed row mass lies between -3 and 16: a full singleton row is forbidden. A multiple of seventeen in this interval is zero. All row masses would therefore be zero, contradicting total signed mass 17D_t>0. Thus D_t>=H-6, and
\[
10\ge(17-H)(H-6). \tag{12}
\]
For 7<=H<=16, only H=7 and H=16 satisfy this. H=17 would have no low slice, contradicting total deficit ten.

## 7. The sixteen-direction case is impossible

For H=16 the sole low slice has D=10. Its signed measure mu=1_B-1_C has total mass 170, integer values at most one, and total negative mass at most three. It has constant projections in sixteen of the eighteen directions.

Fourier inversion confines the nonconstant Fourier support to the two remaining dual directions. In suitable coordinates,
\[
\mu(x,y)=g(x)+h(y), \tag{13}
\]
with g,h integer-valued: one may fix a base row and column in the additive identity.

If one component is constant, a negative value repeats seventeen times, exceeding the negative budget. Otherwise a nonzero zero-one row or column is an entire line in B, contradicting irreducibility. The positive total mass excludes the zero function.

Suppose both components vary. Nonnegative mu would have range at least two, because both integer oscillations are positive, contradicting 0<=mu<=1. Write min(mu)=-a with a>=1, and let R,S be the oscillations of g,h. The upper bound mu<=1 gives R+S<=a+1. Since the negative budget is below seventeen, R>=a: otherwise a column at a minimizing value of h is negative at all seventeen positions. Similarly S>=a. Therefore 2a<=R+S<=a+1, so a=1 and R=S=1.

Let u,v count the minimizing coordinates of g,h. Then mu is -1 at their uv intersections, zero when exactly one coordinate minimizes, and one when neither minimizes. Thus
\[
uv\le3,\qquad
\sum\mu=(17-u)(17-v)-uv=289-17(u+v)=170.
\]
The latter gives u+v=7, whose positive integer solutions have product at least six. This contradicts uv<=3 and excludes H=16.

## 8. The seven-direction case is the excluded local twenty-point problem

For H=7 all ten low slices have D=1. Each has twenty holes on five occupied rows. If two virtual points shared a row, or any virtual point lay on an occupied hole row, (11) would have support on at most seven rows. The supporting-row argument in Section 6 would contradict its positive signed mass. The three virtual points therefore lie on three distinct rows, all outside the five hole rows.

The signed measure has constant projection one in seven distinct high directions. This is precisely the configuration excluded by seven-projection-five-row-agent39.md: twenty actual points on five rows, minus three virtual points on three distinct external rows, with seven uniform projections. Its complete exact certificate checks 372,006 normalized cases and finds none.

Thus H=7 is impossible as well. Together with (12), this excludes the entire e=3 thirteen-line class once the stated three-hole four-row positivity theorem is supplied.

## Dependency scope

The interpolation, Hessian characterization, treatment of degeneracy, descent and sixteen-direction argument are analytic. The application uses two separate finite inputs: Sections 1–4 of three-hole-four-row-agent39.md provide projected exceptional triples, and seven-projection-five-row-agent39.md excludes the final twenty-hole slice. The former manuscript's later application may cite this coupling without circularity: its positivity input is proved before using this theorem.

The proof concerns actual affine partitions. Independent weighted scalar witnesses alone do not provide the common time-polynomial moments used in (2)–(5).
