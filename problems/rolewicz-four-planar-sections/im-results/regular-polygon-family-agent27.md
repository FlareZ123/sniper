# A whole family of four coaxial sections: disk, square, and any two regular even polygons

Author: Agent 27. Date: 2026-12-12. Analytic proof, independent review pending. This strengthens the explicit four-shape answer to MO #153824, but does not settle the general four-arbitrary-norm obstruction question.

## Theorem

For any integers m,n >= 2 there exists a centrally symmetric compact convex body with nonempty interior in R^3 having a Euclidean disk, a square, a regular 2m-gon and a regular 2n-gon as four central sections up to invertible linear equivalence. The four planes can all contain the z-axis. Repeated shapes are permitted and still occupy distinct planes.

Let P_j be the regular 2j-gon in the (u,z)-plane with vertices (sin(k*pi/j),cos(k*pi/j)), 0 <= k < 2j. Write h_j=pi/(2j) and t_j=tan(h_j)>0. It is invariant under both coordinate reflections, contained in the Euclidean unit disk, and described by inequalities

    a*|u| + b*|z| <= 1

for the finite set F_j of first-quadrant facet normals, normalized to have supporting value 1. Explicitly these are (a,b)=(sin(theta),cos(theta))/cos(h_j) for theta=(2k+1)h_j in [0,pi/2]; reflection supplies all remaining facets. Every such pair satisfies

    a >= t_j, 0 <= b <= 1, a^2+b^2=1+t_j^2.

The first pair is (t_j,1); consequently P_j lies in the diamond t_j*|u|+|z|<=1. Set lambda=a-t_j. Then lambda>=0 and

    lambda^2+b^2 = 1 - 2*t_j*(a-t_j) <= 1.             (1)

Define K by all of the following convex symmetric constraints:

    |x|+|z| <= 1,
    y^2+z^2 <= 1,
    |x+(a-t_m)*y|+b*|z| <= 1  for (a,b) in F_m,
    |x-(a-t_n)*y|+b*|z| <= 1  for (a,b) in F_n.

These finitely many constraints give a closed convex symmetric bounded body; the first two already bound all coordinates, and all are strict at the origin.

### Section x=0

The disk y^2+z^2<=1 implies the diamond restriction |z|<=1. Each remaining inequality follows by Cauchy-Schwarz from (1). Thus this section is precisely the disk.

### Section y=0

The constraint |x|+|z|<=1 gives the square, and every remaining constraint is redundant since |z|<=1 and all b<=1.

### Section x=t_m*y

With coordinates (y,z), the F_m inequalities are exactly those of P_m because t_m+(a-t_m)=a. The two basic constraints hold by the disk and top-edge diamond containments. For any F_n pair let lambda=a-t_n. Its constraint becomes

    |t_m-lambda|*|y|+b*|z| <= 1.

If lambda>=t_m, the left side is at most lambda*|y|+b*|z| <= 1 by (1) and the unit disk containment. If lambda<t_m, it is at most t_m*|y|+|z| <= 1 by the diamond containment. Thus all crossed inequalities are redundant and the section is precisely the image of P_m.

### Section x=-t_n*y

Exchange m,n and reflect x. The identical argument gives P_n. Since t_m,t_n>0, the four planes x=0, y=0, x=t_m*y, x=-t_n*y are distinct and have common z-axis. QED.

## Broader sufficient condition

Regularity is used only to obtain the following finite (or closed bounded) support-inequality description for each of two origin-symmetric plane bodies P. There is t>0 and a set of first-quadrant coefficient pairs (a,b) giving P={a|u|+b|z|<=1 for every pair}, such that a>=t, 0<=b<=1, (a-t)^2+b^2<=1, and P is contained in the unit disk and t|u|+|z|<=1. The same proof, verbatim, embeds any two such bodies alongside a disk and square. For example, consider centrally symmetric polygons inscribed in the unit circle, invariant under both coordinate reflections, with a top vertex (0,1) and with its two adjacent arcs having maximal angular gaps among all consecutive vertices: let the adjacent gap be 2h, t=tan h. Each first-quadrant facet has angular midpoint theta>=h and half-gap d<=h; normalized coefficients a=sin(theta)/cos(d), b=cos(theta)/cos(d) obey b<=1 (the body contains (0,1)), a^2+b^2<=sec^2(h), and a>=t for regular polygons. For general cyclic polygons the last inequality must be separately checked; the sufficient condition is stated explicitly rather than assumed. The regular-polygon theorem is unconditional.

The scalar inequality (1) and the two comparisons used in the crossed constraints are kernel-checked for arbitrary rational inputs in the companion RegularSections27.lean. The real trigonometry and convexity arguments above are analytic, not fully Lean-formalized.
