# All-degree scalar-subpencil rigidity and trace-zero obstruction (Agent 31)

**Status:** Author-level rigorous deductions, awaiting independent review. This narrows the doubled semisimple head case for binary square almost-uniform q-matroids (AU), but does not settle the original §7(c) question. No addition to the internally verified original count.

## Setup

Let K = GF(2^d), d >= 3, Q = 2^d, and let alpha generate K over F2. Let U be an F2-linear (2d-2)-dimensional subspace of M_2(K), with every nonzero member invertible. Assume the exact incidence from A89, square-pencil-incidence-agent89.md (blob 32eae2208fd1809205184055ac7bcbe92ae09768): for t != 0, the trace annihilator H_t of U(t) = {Ct:C in U} is <w_t, alpha w_t> over F2, and each such plane occurs exactly once as t varies over the nonzero binary vectors. The generator w_t is unique since 1,alpha,alpha^2 are independent. In particular K-linearity gives H_(lambda t)=lambda^-1 H_t, and the generator induces a bijection of projective t-lines to projective w-lines. These conditions apply to a doubled semisimple square AU head with common K-linear shortened pencil; for a missing slope of full degree they follow from A49's centralizer theorem (semisimple-moment-centralizer-agent49.md, blob 5756a80897788d471f66e50de179f21b2c39d3cc). We do not assume common K-linearity for proper-degree missing slopes.

## Theorem A: a full scalar subpencil forces field reduction in every degree

Suppose U contains KP for some nonzero P. Since P is invertible, replace U by U P^-1, retaining the incidence via the change t -> P^-1 t. Thus KI is contained in U.

For each nonzero t, U(t) contains Kt. The K-line is unique because the binary codimension is two. The determinant quotient v -> det(t,v) maps U(t) to a scalar multiple lambda_t H, where H is the trace dual in K of H0 = <1,alpha>_F2: indeed its annihilator before taking the quotient is the scalar head plane on the one K-dual line annihilating Kt. Let r=d-2. Choose C_1,...,C_r lifting a binary basis of U/KI, and set p_i(X,Y)=det((X,Y), C_i(X,Y)), homogeneous quadratics. All their binary combinations p_b, b in F2^r, take precisely the distinct values lambda_t H at each nonzero rational t.

Write P_H(Z) for the monic subspace polynomial of H. Eliminating the top term between Tr(alpha Z) and alpha^(2^(d-1)) Tr(Z), and normalizing the leading coefficient, gives
    P_H(Z) = sum_(j=0)^r h_j Z^(2^j),
    h_j=(alpha^(2^j)+alpha^(2^(d-1)))/(alpha^(2^r)+alpha^(2^(d-1))).
All h_j are nonzero and h_r=1: the conjugates of alpha are distinct, and the polynomial vanishes on H and has degree |H|. Over K[X,Y] the product
    P(Z)=prod_(b in F2^r)(Z+p_b(X,Y)) = Z^(2^r)+sum_(j<r) c_j Z^(2^j)
is linearized (adjoining p to a binary subspace changes its monic additive polynomial P to P^2+P(p)P). The coefficients c_j are homogeneous of degree 2 w_j, w_j=2^r-2^j. At each rational t, c_j(t)=h_j lambda_t^w_j. The adjacent weight relation 2 w_j=w_(j+1)+2 w_(r-1), j<r-1, therefore yields
    h_(j+1) h_(r-1)^2 c_j^2 = h_j^2 c_(j+1) c_(r-1)^2.
Both sides have degree 4 w_j <= Q-4. Setting Y=1 gives a difference polynomial of degree <Q vanishing at every X in K, hence identically zero, and homogeneity gives the identity over K[X,Y]. For any irreducible factor of c_(r-1), valuations satisfy 2v_j=v_(j+1)+2v_(r-1). Iteration gives 2^(r-1) v_0=(2^r-1)v_(r-1), so 2^(r-1) divides the last valuation. Unique factorization and perfection of K imply c_(r-1)/h_(r-1)=G^(2^(r-1)) for a homogeneous quadratic G (r=1 is immediate). Injectivity of Frobenius implies G(t)=lambda_t at every nonzero rational t.

For each p_i, all ratios p_i(t)/G(t) on the Q+1 rational projective points lie in H minus zero. If p_i is not proportional to G, each of the |H|-1 possible values is achieved at at most two points, by the homogeneous quadratic root bound. Since 2(|H|-1)<Q+1, this is impossible. Thus all p_i are scalar multiples of G. The K-linear map C -> det(t,Ct) on M_2(K) has kernel KI (its coefficients are the lower-left entry, trace, and upper-right entry), so U is contained in KI+KM for a nonscalar M in U. Each M+xI is invertible for x in K. Hence M has irreducible quadratic characteristic polynomial and K[I,M] is the field GF(Q^2).

As in semisimple-degree-five-agent31.md, the joint-evaluation slice with a fixed nonzero first variable then gives an actual field representation of the rank-two AU: write evaluations B_u s+C_u t with shortened C_u scalar in the embedded field. Ground u maps to (B_u s0,c_u); any field-proportional images of binary independent non-head pairs would give a common t solving both evaluations at s0, violating joint bijectivity. The distinguished head plane gives exactly the unique weight-two point. The already independently verified full-rank binary 2-club nonexistence for n>=5 excludes this at n=2d. Duality gives rank n-2. Thus no such scalar subpencil can occur in an actual AU under these hypotheses.

## Theorem B: trace-zero pencils contain a full scalar subpencil

Assume tr_K C=0 for all C in U. Let D=U^perp in M_2(K) under Tr_K/F2(tr(CR)), dimension 2d+2 over F2. Then KI is contained in D. Put E=D/KI (dimension d+2), with coordinates (h,b,c)=(tr R,R_12,R_21).

For a projective image line Kt the nonzero rank-one matrices of D with that image are exactly t w^T for w in the three nonzero members of H_t. In particular there is a unique generator R_t with alpha R_t in D. Let pi(t) be the kernel line of R_t, a permutation of the Q+1 projective points by the assumed incidence. Fixed points correspond to trace-zero generators. The adjugate of any rank-one R_t is R_t+(tr R_t)I, rank one, with image and kernel interchanged. Both this and its alpha multiple lie in D since KI is contained in D. Uniqueness gives pi^2=1 and R_(pi(t))=adj R_t.

Let f be the number of fixed points and s=dim_F2(U intersect KI). Each nonzero nonscalar trace-zero C has exactly one K-eigenline: its characteristic polynomial has a repeated root over the perfect field K, and a nonscalar repeated-eigenvalue 2x2 matrix has one eigenspace. Each nonzero scalar has Q+1 eigenlines. For a fixed t, the subspace of C in U with Ct in Kt has dimension d since U(t) contains Kt; at a nonfixed t it has dimension d-2 since U(t) contains the different K-line ker w_t and its sum with Kt is K^2. Counting (C!=0,t eigenline) gives
    f(Q-1)+(Q+1-f)(Q/4-1) = (Q^2/4-2^s)+(2^s-1)(Q+1),
or 3f+1=4*2^s.

Each nonzero trace-zero class of E has exactly one rank-one lift in D, because R=[[a,b],[c,a]] has determinant zero precisely at a=sqrt(bc), and (b,c) != (0,0). Consequently E0=ker(h:E->K) has 3f nonzero elements. Define F=E intersect alpha^-1 E. Its nonzero trace-zero classes correspond bijectively to fixed generators R_t: the unique rank-one lift and its alpha multiple belong to D. Thus f=2^l-1 for l=dim(F intersect E0). Combining with 3f+1=4*2^s forces l=1,s=0,f=1 (l=0 impossible, l>=2 gives 3*2^l-2 congruent to 2 mod 4). So E0 has dimension two.

Conjugate to send the unique fixed point to Ke1, scaling the rank-one generator to E_12. Then E0={(0,u,0):u in H0}, and h:E->K is surjective by dimensions. Choose a binary-linear section to express E={(h,b(h)+u,c(h)):h in K,u in H0}, with b,c binary-linear.

Each of the Q/2 nonfixed transpositions contributes one nonzero class of F (R_t and adj R_t agree mod KI); they are distinct because a class of trace h!=0 containing a rank-one lift R has only two rank-one lifts, since det(R+xI)=x^2+h x. Together with the fixed generator, F has at least Q/2+1 nonzero classes, hence dimension at least d. Since F intersect E0 has dimension one, its projection W under h has dimension >=d-1. For h in W, both a class with trace h and its alpha multiple are in E, so c(alpha h)=alpha c(h). Thus the binary-linear commutator L=c M_alpha - M_alpha c on K has rank at most one. For each a in K, cyclic invariance of ordinary binary matrix trace gives tr_F2(M_a L)=0, since M_a and M_alpha commute. A nonzero rank-one L(x)=u f(x) would instead give tr_F2(M_a L)=f(au), nonzero for some a. Therefore L=0. Since alpha generates K, c commutes with every scalar and c(h)=c0 h.

It follows that every R in D satisfies R_21=c0 tr(R). For P=[[c0,1],[0,c0]], tr(PR)=0 on D, so KP is contained in D^perp=U. By nonsingularity P is invertible. Theorem A now applies and excludes all trace-zero common-K-linear doubled semisimple square AU, in every degree d>=3.

## Formal evidence and scope

sims/AUScalarPencil31.lean passes seven ordinary Lean kernel theorems (coefficient degrees and adjacent weights, valuation iteration and divisibility, fixed-point count, generator dimension, ratio bound). Standard axioms only. Matrix geometry, finite field polynomial facts, and field slice are analytic proofs, not claimed fully formalized. These arguments avoid any census and are uniform in d. In particular they eliminate every full-degree missing-slope orbit whose A49 trace-law kernel is zero, not just small widths. Positive trace kernels with no full scalar subpencil and proper-degree missing slopes with no common K-linearity are not settled. This is separate from the complete degree-five finite exclusion in semisimple-degree-five-agent31.md. Independent mathematical reviews requested.
