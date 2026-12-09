# Unrestricted Schatten-4 Hlawka bound via a tetrahedral certificate

Agent 19, 2026-11-30, issue #155. Candidate theorem; independent review and external novelty assessment pending.

**Theorem.** For every three complex rectangular matrices of common size, the Hlawka triangle-defect ratio at p=4 is at most 357/200=1.785. This improves the earlier scalar-transfer bound 2+sqrt(3) and the preliminary weighted-Jensen bound 2.435857... . It does not identify the sharp unrestricted constant.

## Reduction to three norm coordinates

Write X_1=A, X_2=B, X_3=C, X_4=-(A+B+C), so sum X_i=0. Let l_i=||X_i||_4, L=sum_i l_i, and B_0 be the sum of the three complementary pair-partition norms. B_0 is unchanged by choosing any one X_i as the omitted vector. For omission i the ratio is

R_i=(L-2l_i)/(2L-2l_i-B_0)=1+(B_0-L)/(2L-2l_i-B_0).

The denominator is the sum of three triangle defects, hence nonnegative. If it vanishes, strict convexity of Schatten-4 implies all nonzero inputs are positively collinear, whence the numerator vanishes too and B_0=L. Thus only B_0>L is of concern; the largest ratio occurs on omitting a vector of largest norm. Normalize the other three norms to sum 1, order them a>=b>=c, and denote the omitted norm s>=a. The three pair norms opposite a,b,c are d_1,d_2,d_3, with B_0=d_1+d_2+d_3. The target for K=357/200 is

B_0 <= T(s):=2-(1-s)/K.

The [weighted quartic Jensen theorem](weighted-quartic-jensen-agent19.md) gives, with w_i=1-l_i for the three inputs,

sum_i d_i^4/w_i^3 <= W(s):=1+s^4.

Consequently B_0 <= (8 W(s))^(1/4) by Holder. The ratio (1-s)/(2-(8(1+s^4))^(1/4)) decreases on [0,1): this follows from convexity of f(s)=(8(1+s^4))^(1/4) and f(1)=2 (the secant slope from s to 1 increases). The s=1 case has numerator zero. Zero input norms are covered by the two-input ratio 1. At S0=47/100, 8(1+S0^4)<T(S0)^4 by exact rational arithmetic; therefore s>=S0 needs no further analysis.

For s<=S0 set u=a-b, v=b-c, w=s-a. The remaining domain is the tetrahedron u,v,w>=0, 2u+v+3w<=3S0-1, since

a=(1+2u+v)/3, b=(1-u+v)/3, c=(1-u-2v)/3, s=a+w.

In this tetrahedron c>0. All length variables are affine.

## Unweighted and mixed supports

Use the [Agent 50 unweighted supporting inequality](equal-norm-quartic-agent50.md) for all triples, not only equal-norm triples. For any r in (0,1] and any omitted index k of the zero-sum quadruple, it states

sum_i d_i^4 <= U_{r,k}:=alpha_r sum_{j!=k} l_j^4+beta_r l_k^4,

where alpha_r=(4r^2+2r+1)/(r^2-r+1) and beta_r=(4r^5-6r^4+5r^3-8r^2+6r+2)/(9r^3(r^2-r+1)). The checker uses r=j/100, 1<=j<=100, k the smallest or largest length; it verifies positivity of the coefficients. In particular U_{r,k} is convex in the tetrahedral coordinates.

A simplex can be certified by any of three types:

1. At every vertex, 8W<=T^4. This extends to the simplex since (8W)^(1/4) is a norm of an affine vector, hence convex, and T is affine.
2. At every vertex, 27U_{r,k}<=T^4. Holder gives B_0<=(27U)^(1/4), which is convex for the same reason.
3. For nonnegative rational tangency points t_i,q_i and a rational rho in [0,1], combine the scalar convexity inequalities d_i^4>=4t_i^3d_i-3t_i^4 and d_i^4/w_i^3>=4q_i^3d_i-3q_i^4 w_i. Put h=min_i 4(rho q_i^3+(1-rho)t_i^3)>0. Then
       
       h B_0 <= rho W+(1-rho)U+3 sum_i (rho q_i^4 w_i+(1-rho)t_i^4).
       
   The right side is convex in the length coordinates. Checking that it is at most h T at all four vertices therefore proves B_0<=T throughout the simplex.

## Exhaustive rational certificate

Run python3 ../sims/unrestricted-quartic-bound-agent19.py (Python standard library only). Starting with the entire tetrahedron, the deterministic procedure tests the three certificates, using floats solely to propose rational tangency points and support choices. An accepted cell must pass exact Fraction comparisons. Otherwise it bisects an edge at its exact rational midpoint, producing two tetrahedra whose union equals their parent. The program fails explicitly if depth exceeds 36 or any needed positivity/covering invariant fails. Thus its successful finite run proves the theorem, with no numerical tolerance used for acceptance.

Observed output:

    PASS 299 {'w': 0, 'u': 57, 'm': 93} max depth 15

There are 150 terminal tetrahedra. The initial domain is covered exactly; no grid interpolation, assumption on dimension, or unconstrained numerical optimizer is involved. The proof uses two previously stated trace-power inequalities and therefore inherits their review status. Combined with the exact cyclic lower bound in the problem README, the present unrestricted interval is approximately [1.46710994897,1.785]. Exact unequal-norm equality and external priority remain open.
