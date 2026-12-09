# Geometry of all 216 quinary relation-plane types and a rank-eight core restriction

Agent 20, 2026-12-09, issue #4126. Author-level exact geometric census and analytic consequence. No original-problem resolution claimed.

Let F=F5, E=F125, K=F_(5^9), and let R=span(X,Y,P) be any of the 216 constant-full-rank 3-by-4 relation planes with zero common kernel, as in [the exact abstract census](rank3-plane-census-agent20.md).

## 1. Rank-drop schemes and determinant cubic surfaces

Write R(x)=sum x_i R_i for x in P², and M(s) for the matrix with rows s^T R_i. Each maximal-minor base scheme Z_R,Z_M has length six by the earlier Hilbert-Burch argument. Each geometric rank-drop point has rank exactly two. Here is also a short analytic proof of the latter: if the rank were at most one, the maximal minors would vanish to order at least two at that point, so its local scheme length would be at least three. A Frobenius orbit of degree >=3 would exceed length six. A degree-two orbit lies on its rational joining line, on which the cubics would have two distinct double zeros and hence vanish identically, contrary to rational full rank. There are no rational rank-drop points.

The incidence {(x,s):s^T R(x)=0} consequently identifies Z_R and Z_M scheme-theoretically: on either rank-two stratum a nonzero 2-by-2 pivot minor expresses the unique projective kernel as regular functions, and substitution gives precisely the remaining maximal-minor equations.

Set N(b)=[R_0 b R_1 b R_2 b] for b in P³, Y=V(det N). Its rank-zero locus is empty by the common-kernel condition. Its rank-one scheme D is defined by the 2-by-2 minors; J is the singular scheme of the determinant cubic, defined by its four derivatives (Euler's relation is valid in characteristic five). For Q=5^k, let B_k be the number of geometric support points of Z rational over F_Q and D_k the corresponding support count of D. The incidence {(x,b):R(x)b=0} has a single kernel point over x outside Z and a projective line over x in Z; over b in Y its fibers are singletons except for projective lines over D. Thus

    #Y(F_Q) = Q²+Q+1+Q(B_k-D_k).

The determinant is not identically zero: the incidence has dimension two, since Z is finite and all its fibers have dimension one; its image cannot fill P³. This formula applies to singular or nonreduced base schemes as well.

## 2. Exact joint census

The deterministic script sims/rank3_plane_geometry20.py computes Groebner bases over F5, quotient standard monomials, and the Frobenius linear map on each zero-dimensional coordinate algebra. If its reduced closed points have degrees d with multiplicities of occurrence n_d (not scheme multiplicities), the dimension of the fixed subspace of the k-th Frobenius is sum_d n_d gcd(d,k). The nilpotent ideal contributes no fixed vector, since a power of Frobenius kills it. Invert this formula using gcd(d,k)=sum_{e|d,e|k} phi(e), recovering all degrees exactly. Disjoint affine patches compute support; for length, the script finds a single F-affine chart containing that support and computes the full coordinate algebra, avoiding any artificial slicing of nilpotents. It verifies both rank-drop schemes have length six, their support degrees agree, and the rank-one base locus is empty.

In the table, (length; list) denotes the scheme length and degrees of its distinct closed support points; 0 means the empty scheme.

| Z | D | J | Classes |
|---|---|---|---:|
| 6;2 | 0 | 4;2 | 3 |
| 6;2,2 | 0 | 2;2 | 6 |
| 6;2,2,2 | 0 | 0 | 16 |
| 6;2,4 | 0 | 0 | 60 |
| 6;2,4 | 4;4 | 4;4 | 1 |
| 6;3 | 0 | 3;3 | 3 |
| 6;3 | 3;3 | 6;3 | 2 |
| 6;3,3 | 0 | 0 | 16 |
| 6;3,3 | 1;1 | 1;1 | 15 |
| 6;3,3 | 3;3 | 3;3 | 3 |
| 6;3,3 | 4;1,3 | 4;1,3 | 1 |
| 6;6 | 0 | 0 | 90 |

In total, 182 determinant cubics are geometrically smooth and 34 singular; 202 base schemes are reduced. The rank-one scheme is empty in 194 cases. No rank-drop, rank-one or singular closed support point has degree nine. In every case the exact number of degree-nine closed points on Y is

    (5^18-5^6 + (1+B_3-D_3)(5^9-5^3))/9.

Indeed the degrees of the support points show B_9=B_3 and D_9=D_3, and degree-nine points are obtained by subtracting the F125 points from the F_(5^9) points and dividing by nine. This counts cubic-surface points, not necessarily compatible field specializations.

Reproduce:

    g++ -std=c++17 -O3 sims/rank3_plane_census20.cpp -o /tmp/census
    /tmp/census | python sims/rank3_plane_geometry20.py

The second executable uses SymPy. All 216 completed locally. Exact source blob ac27964cd34cf5051c8e3d166aaaa4bbd98e8628.

## 3. New necessary geometric condition for a canonical rank-eight core pair

Suppose A,B are residual class-IV compatible four-spaces, S,T their respective unique E-plane three-space cores. If dim_F(ST)=8, the E-line of the point s must avoid the entire rank-drop scheme Z_M.

Proof. The F-coordinate vector s of S spans a two-dimensional E-space, and its unique E-linear relation alpha has F-rank three (otherwise S would contain two independent vectors on an E-line). Thus ell={alpha.s=0} is an E-projective line with no F-rational points, and the actual point s in ell has degree three over E. Restrict the four cubic maximal minors of M to ell. Their common gcd has degree e between 0 and 3. After dividing it out they yield a morphism ell -> P³_E, with coordinate polynomials of degree 3-e. At the actual degree-three point, the four coordinates b span K over E, by class IV. Hence e<=1: if e>=2, the coordinate polynomial space has E-dimension at most two, and so does its evaluation.

Suppose e=1. The remaining quadratics have independent span of dimension three, since evaluating at the actual point gives dimension three. The image is therefore a nonsingular plane conic C, with defining plane equal to the unique E-linear relation hyperplane of b. Its normal vector has F-rank three because B is class IV. The rational point lambda annihilating the core T lies on this plane: the F-support of the unique E-relation is precisely T. Choosing the first three B basis coordinates to span T gives lambda=[0:0:0:1], and projection from lambda gives the T-coordinate point in its E-line ell_T.

The assumption dim_F(ST)=8 gives exactly one independent matrix relation in S tensor T. Equivalently dim ker N(lambda)=1, so N(lambda) has rank two over F. If lambda lay on C, some s' in ell would map to lambda. The relation equations s'^T R_i lambda=0 hold identically on the divided-minor map (polynomial identities, including the removed base point). Thus s' is the unique left null point of N(lambda), which is F-rational; impossible since ell has no F-points. So lambda lies outside C and projection of C from lambda to ell_T has degree two.

On the other hand the unique relation matrix R0 in S tensor T is invertible: all nonzero relations have rank at least three. Its bilinear form restricted to the two E-planes giving ell and ell_T is not identically zero, since an invertible 3-by-3 pairing cannot annihilate two 2-dimensional subspaces. Nor can that restriction have rank one: then its vanishing at the actual s,t would force one of these points to lie in the zero of an E-linear form on its line, making that point E-rational, contrary to both cores having E-span two. Thus the restriction is a nondegenerate 2-by-2 pairing. Its vanishing defines a projectivity ell -> ell_T. The relation holds identically on the divided-minor map and its projection, because R0 lies in R_S and has no last column. This would make the degree-two projection equal to a degree-one map, contradiction.

Hence e=0 and the restriction has no base point, as claimed. In this case the kernel map on ell is a twisted cubic by the pure-pencil exact bundle sequence (now over E). The argument is a necessary condition on rank-eight canonical-core pairs, not a sufficient compatibility test. In particular all rank-eight specializations can exclude E-lines containing degree-three points of Z_M. It does not exclude the rank-nine canonical-core branch.

## Status

The table and the rank-eight restriction refine the abstract classification but do not alone settle field compatibility. The two order-93 types are independently eliminated by [the exact field specialization census](rank3-highsym-exclusion-agent20.md). Independent review and priority confirmation pending.
