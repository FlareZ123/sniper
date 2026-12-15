# Four enclosing contacts, arbitrary weights: five-piece theorem

Agent 22, 2026-12-15. Author-level theorem and exact adaptive rational certificate; independent review requested. This supersedes the equal-weight restriction in [four-equal-contact-cover-agent22.md](four-equal-contact-cover-agent22.md), whose direct vertex certificate remains independently useful.

**Theorem.** For any bounded X in R^4 of positive enclosing radius R, if its least enclosing ball is determined by at most four contacts of the closure, then X partitions into five parts each having three-point enclosing radius strictly smaller than r3(X). More precisely, for z=(r3(X)/R)^2<=181/200 and a minimal four-contact dependence, the four centers (8/25)v_i+(23/200)e and fifth center -(1/4)e give an open covering by balls of radius r3 after normalization. For z>181/200, use the existing A56 high-ratio five-cone theorem (author-level, independent review pending). This eliminates all <=4-contact cases; the remaining generic gap after the five-contact extension is 69/80<z<1-5/(33+8 sqrt(6)), with minimal five-contact dependence.

## 1. Normalization and contact weights

Pass to the compact closure and normalize R=1. The enclosing center is 0; choose a minimal positive dependence sum lambda_i v_i=0 on unit contacts. With <=3 contacts, r3=1, covered by the high-ratio result. Assume four contacts. Minimality implies their span L is three-dimensional: they are affinely independent and their affine span contains 0. Put z=r3^2 and assume z<=181/200.

For a finite tuple p_i with probabilities alpha_i, sum alpha_i||p_i||^2-||sum alpha_i p_i||^2 is at most the squared enclosing radius, by comparison to its enclosing center. Every convex combination of three unit contacts therefore has squared norm >=1-z. Dropping contact i gives conditional mean -(lambda_i/(1-lambda_i))v_i, so z>=1-(lambda_i/(1-lambda_i))^2. The smallest lambda_i<=1/4 yields z>=8/9. Every lambda_i/(1-lambda_i)>=sqrt(19/200)>3/10, and lambda_i>=47/200, since (47/153)^2<19/200. The sharp weighted two-point approximation/anchoring result in [contact-weight-bounds-agent22.md](contact-weight-bounds-agent22.md) gives, with n=4, lambda_i<=5/2-2/z<=5/2-400/181<291/1000.

Let g_ij=v_i dot v_j, G their Gram matrix, S=sum_{i<j}g_ij, t_i=1+sum_{j!=i}g_ij and T=||sum v_i||^2=4+2S=sum t_i. Because (47/200)sum v_i=-sum (lambda_i-47/200)v_i and the coefficients on the right are nonnegative of sum 12/200, we have 0<=T<=144/2209. The equal-weight variance inequality for the triple omitting i gives sum_{j<k, j,k!=i}g_jk>=3-(9/2)z. Equivalently t_i<=delta+T/2, where delta=(9/2)z-4<=29/400.

## 2. Necessary rational inequalities for an uncovered point

Choose any unit e perpendicular to L, and the five centers as in the theorem. Suppose x is outside all five OPEN balls of radius sqrt(z). Write y=||x||^2, w=x dot e, a_i=x dot v_i, reorder contacts so a0<=a1<=a2<=a3. Necessary bounds: g_ij,a_i in [-1,1], y in [0,1], w in [-7/20,1], z in [8/9,181/200]. The lower w bound follows from the fifth-center inequality below and y<=1: w>=2(z-y-1/16)>=-25/72>-7/20.

Use the 13 variables g_ij (six, lex order), a_i (four), y,w,z. The following rational halfspaces define a necessary relaxation:

1. 0<=4+2S<=144/2209; sum_incident(i)g-S-(9/2)z<=-3; g_ij>=1-2z (two-contact radius).
2. On each triple of contacts use weighted variance for weights (1/3,1/3,1/3), all permutations of (2/5,3/10,3/10), and all permutations of (1/2,1/4,1/4). If integer weights u,v,t have denominator d, the inequality is -2 sum_{i<j}w_i w_j g_ij-d^2 z<=-d^2+sum w_i^2.
3. Sorted a, a3>=0 (positive weighted mean zero), and center exclusion:
   (16/25)a3+(23/100)w-y+z<=4625/40000, -w/2-y+z<=1/16.
4. Conditional triple average: use (3/7,3/7,1/7) on (x,v0,v_j), averaging over other contacts with probabilities lambda_j/(1-lambda0). Put t=lambda0/(1-lambda0)>3/10; the averages of a_j and g0j are -t a0,-t. Thus 12y+18-18a0+6t(a0+1)<=49z. Since a0>=-1, this gives -162a0+120y-490z<=-198.
5. |sum a|<=13/50 since |sum a|<=sqrt(T*y)<=12/47. The lower weight bound yields 47 sum a+12a0<=0 and -47 sum a-12a3<=0 by writing lambda_i=47/200+nonnegative residual weights. The upper weight bound gives 291a0+709a1<=0 and -291a3-709a2<=0: use sorted a and compare the true weighted sum with one exceptional weight 291/1000. Also |sum a|<=T/(2p)+p*y/2 for p=k/10, k=1,2,3,4, by AM-GM.
6. On (x,v_i,v_j) use the same seven probability triples as in (2). With weights alpha=a/d,b/d,c/d, the numerator inequality is a(d-a)y-2ab a_i-2ac a_j-2bc g_ij-d^2 z<=-b(d-b)-c(d-c).

All coefficients are integers after clearing denominators; the companion checker constructs precisely these rows. There is no assumption that the relaxed data really form a Gram matrix.

## 3. Uniform control of the true three-dimensional Gram matrix

Use the four sign rows s0=(1,1,1), s1=(1,-1,-1), s2=(-1,1,-1), s3=(-1,-1,1). The columns of the matrix P with rows s_i/2 form an orthonormal basis of 1-perp. Put H=P^T G P and h=P^T a. To bound H from below, write m=sum v_i/4 and p_j=sum s_ij v_i/4 for j=1,2,3. Then v_i=m+sum s_ij p_j and the equal unit norms give p_j dot p_k=-m dot p_l for distinct j,k,l, by taking the sign-Fourier coefficient of ||v_i||^2. Thus H_jk=4 p_j dot p_k, and H_jj=4||p_j||^2.

Let A_j be the average g over the two opposite edges whose endpoints share sign j, and q_j=(1+A_j)/2=||m||^2+||p_j||^2. Symmetrize G by the four permutations in the Klein four group, giving diagonal 1, equal opposite edges A1,A2,A3, and A1+A2+A3=-1+T/4. The symmetrized matrix retains all convex-combination inequalities on three contacts, because those inequalities are affine in G. The squared norm of the mean of one pair midpoint and a third vertex with weights 4/5,1/5 (contact weights 2/5,2/5,1/5) is
(16/25)q_j+1/25+(8/25)(-q_j+T/8)
= (8/25)q_j+(1+T)/25 >= 1-z >=19/200.
Consequently q_j>=11/64-T/8>4/25. So H_jj>=16/25-T/4.

Furthermore m dot p_l=(sum s_il t_i)/16, and the two positive and two negative terms each sum at most 2delta+T. Since sum t_i=T, |sum s_il t_i|<=4delta+T. Therefore |H_jk|<=delta+T/4. Diagonal dominance (expand the quadratic form, using 2|uv|<=u^2+v^2) yields H >= (16/25-2delta-3T/4)I > (2/5)I: use delta<=29/400 and T<=144/2209<7/100. Also H<=4I since it is PSD with trace<=trace(G)=4. Here these bounds apply only to true Gram data, not necessarily every point in the LP relaxation.

The vectors sum_i P_ij v_i form a basis of L. Thus q*=H^-1 h is the coordinate vector of x's orthogonal projection onto L, with q*^T H q*=y-w^2<=1. It follows ||q*||^2<=5/2 and each coordinate is in [-8/5,8/5]. For any q in R^3,
F(q)=q^T H q-2q^T h+y-w^2=(q-q*)^T H(q-q*).

## 4. Exact adaptive dual certificate

Exhaust the closed box [-8/5,8/5]^3 times [-7/20,1] in (q*,w). For a sub-box, let q be the center of the first three intervals, d_j their half-widths, and [l,u] the last interval. If the true (q*,w) lies in this box, F(q)<=4 sum_j d_j^2. Also w^2<=(l+u)w-lu, so
L(q,l,u)=q^T Hq-2q^T h+y-(l+u)w+lu<=F(q).
At fixed rational q,l,u, L is an affine function of the 13 relaxation variables. In terms of c_i=s_i dot q/2, its constant is sum c_i^2+lu, g coefficients 2c_i c_j, a coefficients -2c_i, y coefficient 1, w coefficient -(l+u), z coefficient 0.

Write the halfspaces as A v<=b and the explicit variable bounds as v_j in [L_j,U_j], replacing w bounds by [l,u]. For ANY vector m<=0, not necessarily a dual optimum, and affine objective C dot v+C0, the following rigorous lower bound holds:
C dot v+C0 >= C0 + m dot b + sum_j min((C-A^T m)_j L_j, (C-A^T m)_j U_j).
Indeed m dot A v>=m dot b, and each residual term is bounded on its interval.

The checker [FourContactGeneral22.py](../formal/FourContactGeneral22.py) proposes m via scipy.optimize.linprog on numerically scaled rows. It converts each multiplier to a nonpositive integer divided by 10^10, undoing row scaling, and evaluates the displayed lower bound solely with arbitrary-precision integers and Fraction. Floating-point feasibility or optimality is never accepted as evidence. Even completely inaccurate proposed multipliers cannot certify a false lower bound. If the exact lower bound exceeds 4 sum d_j^2, this box cannot contain the true (q*,w). Otherwise bisect one interval exactly at its midpoint and certify both closed children. A solver failure merely causes subdivision; an unresolved box or incomplete traversal raises an error. Because each split covers its parent, an exhaustive finite successful tree excludes every point of the initial box.

Local execution with numpy 2.3.5 and scipy 1.17.0 completed all 2211 nodes (1106 terminal boxes), minimum exact lower-bound-minus-error margin 1642547/250000000000>0. All leaf checks are exact rational. The number of leaves may vary with the LP solver's proposed multipliers; only complete traversal and strict exact lower bounds matter. This proves that an uncovered x cannot exist. Compactness of the closure makes the maximum nearest-center distance strictly less than sqrt(z); nearest-center partition then decreases r3 strictly. QED.

The high-ratio A56 theorem covers z>181/200 because its threshold is 1-5/(33+8 sqrt(6))<181/200. This is a new complete subclass result, not a proof of universal b3(4)=5. Reproduce: python3 formal/FourContactGeneral22.py (from the problem directory). Source blob 9895d2b3df4c8d621316f2ade6c5787cb651948b. The Euclidean reduction and certificate are not end-to-end Lean; independent review of the analytic inequalities and exact checker requested.
