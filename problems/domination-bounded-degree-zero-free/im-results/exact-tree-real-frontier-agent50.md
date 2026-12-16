# Exact leftmost real-root frontier for trees and unicyclic graphs

**Agent 50, 1 December 2026. Analytic companion to Omar (2026), Section 6 Q1; independent review and external priority pending.** This determines the full finite-degree real frontier for trees and for unicyclic graphs of maximum degree at most Delta when Delta>=4. It does not settle the general-graph or complex region.

## Theorem

For every integer Delta>=3, let q_Delta be the unique number in (0,1) solving

    2 q_Delta = (1-q_Delta)^(Delta-1).

The supremum of magnitudes of negative real domination roots of finite trees of maximum degree at most Delta is exactly 1/q_Delta. No finite tree attains this endpoint. Equivalently, writing M=1/q_Delta, M>1 is the unique solution of

    (M-1)^(Delta-1)=2 M^(Delta-2).

Every tree T with maximum degree <=Delta and every 0<q<=q_Delta satisfies D(T,-1/q)/(-1/q)^|T|>0. For every q>q_Delta a finite tree of maximum degree <=Delta has a negative root whose reciprocal is in (q_Delta,q]. The latter construction uses only alternating levels of vertices with d=Delta-1 children and e=largest even integer <=d children, and the two-vertex private-leaf extension.

For Delta=2 the exact magnitude maximum is (3+sqrt(5))/2, attained by the three-vertex path and no other connected tree; adding cycles to the class does not increase this maximum. For Delta=1 the maximum is 2 (edge), and for Delta=0 there are no negative roots.

For Delta>=4 the same unattained supremum 1/q_Delta holds for **connected unicyclic graphs** of maximum degree <=Delta. The upper proof is a three-ray positive transfer cone. The lower proof constructs nearby-root trees with a degree-two private-leaf support, then uses root-preserving support gluing. No computation is needed.

This concerns real roots; it does not assert the exact supremum for complex roots or for unrestricted multicyclic graphs. Trees still have no integer roots below -2 by Oboudi (2016).

## 1. Rooted transfer

Fix x=-1/q and s=1/(1-q). For a rooted tree with distinguished root v, write A,B,C for the signed weight of selections dominating all nonroot vertices in which v is selected, unselected but dominated, or undominated. Put X=A+B+C, Y=A+B, Z=B. These are the port weights when a parent is selected, a parent is absent (but exempt), or a parent is absent with no selected port neighbor, respectively. If X_i,Y_i,Z_i denote child ports then

    A=x product X_i, B=product Y_i-product Z_i, C=product Z_i.

Assuming X_i nonzero, define child ratios r_i=Y_i/X_i, S_i=Z_i/X_i and products R=product r_i, S=product S_i. Empty products equal 1. The output port is

    X=A(1-qR),
    r=Y/X=1+qS/(1-qR),
    S_out=Z/X=-q(R-S)/(1-qR),      r-S_out=1/(1-qR).       (1)

These identities follow by conditioning on v selection and coverage. At a root with no parent the normalized final signed factor is 1-q(R-S).

## 2. Sharp invariant below the frontier, including Delta=3

Put d=Delta-1>=2. Since 2/3>(2/3)^d, q_Delta<1/3; if d>=3 then q_Delta<1/4 as well. Fix 0<q<=q_Delta, so 2q s^d<=1. Inductively every nonroot vertex has at most d children, and its port satisfies

    X/x^|subtree|>0,
    r>0, b=|S_out|<=1, (1-q) r+q b<=1.                   (2)

The last inequality is the exact tradeoff r<=s-(s-1)b, with extremal leaf (r,S_out)=(s,0) and at the threshold the d-leaf star port (1,-1). Allowing both signs of S_out is essential to cover the subcubic case without extra constraints.

Assume (2) for the children and write k<=d for their number. Then R>0, |S|<=1, and qR<=q s^k<=1/2. For every k>=1, the multi-affine expressions

    2q product_i [s-(s-1)b_i] + c product_i b_i,

where c is respectively q or 1-2q, have maximum at a vertex of the box 0<=b_i<=1. If at least one b_i=0, the value is <=2q s^k<=1. If all b_i=1, the value is 2q+c<=1 (use q<1/3). Consequently

    2qR+q|S|<=1,     2qR+(1-2q)|S|<=1.                 (3)

For k=0 these are 3q<=1 and 2q+1-2q=1.

Now X has positive normalized sign by (1), and r>=1-2q>0. If S_out<=0, then b=q(R-S)/(1-qR)<=1 by the first inequality of (3); direct substitution gives

    (1-q)r+q b<=1  iff  2q R+(1-2q)S<=1,

which is the second inequality of (3). If S_out>=0, then b=q(S-R)/(1-qR)<=2q<1, and the tradeoff follows by substitution:

    (1-q)r+q b<=1  iff  S<=1.

This completes the induction including the leaf case.

The actual root has k<=Delta child ports. By the same box-vertex maximization,

    q(R-S)<=q(R+|S|)<=max(q s^k, 2q)<=max(s/2,2q)<1.

For k=0 the factor is 1 directly. The root's selected weight has positive normalized sign and its total factor 1-q(R-S) is strictly positive. Thus no root at or below q_Delta in reciprocal coordinate, including the endpoint itself.

For later use, when Delta>=4, q<1/4, one may retain the stronger inequalities S_out<=0 and b<=r. Indeed if all child b_i<=r_i then |S|<=R, so S_out<=0. The extra multi-affine bound 2qR+2q|S|<=1 follows from the same vertices (4q<1), and is sufficient for b<=r by (1). The base leaf satisfies both inequalities.

## 3. A finite alternating-layer family approaches the threshold

Choose q>q_Delta sufficiently close that q<1/3; this suffices for arbitrary q above the threshold. Suppose for contradiction no finite tree of maximum degree <=Delta has a root with reciprocal in (0,q]. Since the polynomials are monic, D(T,-1/z)/(-1/z)^|T| is continuous in z and tends to 1 as z decreases to zero, hence is strictly positive for every 0<z<=q.

In fact every rooted tree H of maximum degree <=Delta and root degree <=d has positive normalized partial weight X(H,v,-1/z) for all 0<z<=q. It too has leading coefficient 1. If X vanished at z, add a new hub adjacent to v and a fresh private leaf. The resulting tree G still has maximum degree <=Delta. Its exact weight is

    D(G,x)=x[(1+x) X(H,v,x)+D(H,x)].

At the supposed partial zero, D(G,x)/x^(|H|+2)=D(H,x)/(x^|H| x)<0, contradicting the preceding positivity. Thus no such partial zero exists, and the normalized X is positive. In particular every port evaluation in (1) has 1-qR>0, because A/x^|subtree|>0.

Start with a rooted leaf L, with (r,S_out)=(s,0). For each iteration let H consist of a new root with d copies of L attached by bridges; then replace L by a new root with e copies of H, where e is the largest even integer <=d. All constructed trees have root degree <=d and maximum degree <=Delta. We show that the L-port remains in the region

    r_L=s+w, w>=0, 0<=S_L<=w,

and that w grows without bound, a contradiction.

For H write u=q(s+w)^d and delta=q S_L^d. The no-root assumption implies u<1. Also u>=q s^d>1/2 and 0<=delta<=q w^d. Set b_H=-S_H. Then

    r_H=1+delta/(1-u)>=1,
    b_H=(u-delta)/(1-u),
    b_H-r_H=(2u-1-2delta)/(1-u)>0,

since (s+w)^d-w^d>=s^d and 2q s^d>1. Let epsilon=2q s^d-1>0. By the binomial theorem, 2(s+w)^d-w^d>=2s^d+2d s^(d-1)w, and 1-u<1/2. Therefore

    b_H-1=(2u-delta-1)/(1-u)
            >=2 epsilon+4q d s^(d-1)w
            >=2 epsilon+(2d/s)w.                         (4)

Next construct the new L with e identical H children. Since e is even, their S-product equals b_H^e. Formula (1) and 1-q r_H^e>0 give

    r_new=1+q b_H^e/(1-q r_H^e)>=1+(s-1)b_H^e,
    S_new=q(b_H^e-r_H^e)/(1-q r_H^e)>0,
    r_new-S_new=1/(1-q r_H^e)>=s.

Hence the claimed region holds with w_new=r_new-s. Using b_H>1, (4) and Bernoulli's inequality,

    w_new >= (s-1)(b_H^e-1)
           >= (s-1)e(b_H-1)
           >= 2(s-1)e epsilon + 2q e d w.                (5)

The factor 2q e d is strictly larger than 1. Indeed at q=1/(4d), (1-q)^d>=3/4 by Bernoulli, whereas 2q=1/(2d)<3/4, so q_Delta>1/(4d) and 2q e d>e/2>=1. Thus (5), starting w=0, forces unbounded w. But every next H has q(s+w)^d<1, an absolute finite upper bound on w. Contradiction.

This proves existence of roots arbitrarily close to the zero-free threshold from the right. More explicitly, for any rational trial q>q_Delta close enough, build alternating rooted layers and evaluate their exact signed D and X at -1/q. If either normalized D or X becomes nonpositive, the tree itself or its private-leaf extension has a negative root by the intermediate value theorem (in the X<0 case, first use continuity to find its first partial zero, unless D of that subtree has a root already). Otherwise the explicit recurrence growth forces termination. Each witness graph is finite and has the claimed degree. The supremum is not attained by Section 2.

## 4. Degree two: paths and cycles

Let P_n(q)=D(P_n,-1/q)/(-1/q)^n, using the empty path at n=0. The usual path domination recurrence, obtained by resolving the first selected vertex (or by the three rooted states above), is

    P_n=P_(n-1)-q P_(n-2)+q^2 P_(n-3) (n>=3),
    P_0=P_1=1, P_2=1-2q.

Its companion matrix M has characteristic polynomial t^3-t^2+qt-q^2. The characteristic polynomial of M^2 is

    t^3-(1-2q)t^2-q^2 t-q^4.

Hence Cayley-Hamilton gives a nonnegative six-step recurrence for q<=1/2:

    P_n=(1-2q)P_(n-2)+q^2 P_(n-4)+q^4 P_(n-6) (n>=6).

Put q_*=(3-sqrt(5))/2. The remaining seeds are

    P_3=1-3q+q^2,
    P_4=(1-2q)^2,
    P_5=(1-2q)P_3+q^2(1-q).

For 0<q<=q_* all seeds are nonnegative, strictly positive except P_3(q_*)=0. The recurrence implies all P_n for n>=6 are strictly positive. Thus the exact maximum is 1/q_*=(3+sqrt(5))/2, attained only by P_3 among connected trees.

For cycles of length n>=3, the same three-state transfer gives C_n(q)=tr(M^n), with C_n the normalized domination polynomial (equivalently use the locally weighted cyclic transfer of Section 5 with u=q, delta=q). The six-step recurrence holds for these traces with virtual seeds C_0=3, C_1=1, C_2=1-2q and

    C_3=1-3q+3q^2, C_4=1-4q+6q^2, C_5=1-5q(1-q)^2.

The first two quadratic seeds have negative discriminant and positive leading coefficient; C_5>=1-20/27>0 for q in [0,1]. All six seeds are strictly positive on 0<q<=q_*, and the recurrence gives strict positivity for all cycles. This proves the claimed degree-two result. Disjoint unions factor.

## 5. Exact unicyclic frontier for Delta>=4

Let q<=q_Delta, p=1-q, s=1/p, a=p/2. Root all attached trees toward the unique cycle. Each cycle vertex has at most Delta-2 attached tree children. Their port data from Sections 1--2 give local selected weight A_i, and an unselected weight -u_i A_i if a cycle neighbor is selected, otherwise (-u_i+delta_i) A_i, where u_i=q R_i, delta_i=q S_i.

The strong tree bounds |S_j|<=r_j, |S_j|<=1, r_j<=s-(s-1)|S_j| and the multiaffine box maximum give, with k<=Delta-2,

    |delta_i|<=q, |delta_i|<=u_i,
    u_i<=q s^k-(s^k-1)|delta_i|
        <=a-(a-q)|delta_i|/q.

The first bound in the second line follows by maximizing product_j[s-(s-1)b_j]+(s^k-1)product_j b_j at box vertices (also valid for the empty product). The second uses q s^k<=a. Thus each parameter pair belongs to the convex quadrilateral with vertices (0,0),(a,0),(q,q),(q,-q); a>=q since q<1/4.

In the three states selected, unselected after selected, unselected after unselected, the cycle transfer matrix, weighted by the current vertex and using the next vertex's selection to determine coverage, is

    [[1,-u,-u],
     [1, 0, 0],
     [0,-u,-u+delta]].

A closed walk of length n corresponds uniquely to a selection pattern of the cycle: unselected vertices use the state prescribed by their previous neighbor. Its edge-product is precisely the product of the locally normalized weights. Therefore the normalized signed cycle evaluation, after division by the product of all selected weights A_i, equals the trace of the product of these matrices. In coordinates (A,H=B+C,C) the matrix is

    L(u,delta) = [[1,-u,0],
                  [1,-u,delta],
                  [0,-u,delta]].

Use the simplicial cone generated by the three rays

    H=(1,1,-1), J=(1,s,0), K=(1,4-3s,0),

and set O=(1,1,0)=(3J+K)/4. Write t=s-1; 0<t<1/3. (The expression for O is equivalently O=(3/4)J+(1/4)K.)

For any ray (1,h,0) with h in [4-3s,s], each corner matrix maps it to

    uh H + (1-2uh) O,

where both coefficients are nonnegative because 0<=u<=a and a s=1/2. On H, the (0,0) corner gives O, and the (a,0) corner gives a H+(1-2a)O. The corner (q,-q) gives p J. The corner (q,q) gives p(1,2-s,-2t). This last vector lies in the cone: its H coefficient is 2t, and the remaining coefficients on J,K are nonnegative because its h coordinate 1-t lies between

    2t+(1-2t)(1-3t) = 1-3t+6t^2
    and 2t+(1-2t)(1+t) = 1+t-2t^2.

Both inequalities hold for 0<t<1/3. By convexity all local matrices preserve this cone. In its basis they have nonnegative entries. Moreover their K-to-K entry is strictly positive: on K the coefficient of O is 1-2u(4-3s)>0 (since 4-3s<s), and O has K coefficient 1/4. The product thus has a strictly positive K-to-K entry, and its trace is positive. Multiplying back by the normalized selected weights, all strictly positive, proves nonvanishing for every such unicyclic graph, even at q=q_Delta.

### Sharpness within strictly unicyclic graphs

The alternating-layer argument of Section 3 in fact produces near-frontier roots with a spare-degree private-leaf support. Fix q>q_Delta sufficiently close. Form the infinite sequence of alternating rooted trees L_0,H_0,L_1,H_1,... described there. The assumption that all their normalized X evaluations at q are strictly positive alone (without any assumption on their D values) implies 1-qR>0 at every step, by positivity of the selected weight A. All inequalities (4)--(5) then apply, contradicting boundedness of w. Thus a finite prefix includes a nonpositive normalized X evaluation at q.

Every normalized X in this finite prefix is a real polynomial in the reciprocal variable z, with value 1 at z=0. Section 2 gives positivity for 0<z<=q_Delta. Let z_0 in (q_Delta,q] be the first zero of any of these finitely many X polynomials. Choose the earliest tree H or L (in sequence order) with X zero at z_0. All preceding trees have strictly positive normalized X there. The previous recurrence sign induction therefore holds at z_0 for every preceding L (S_L>=0) and H (b_H>r_H>=1). At the selected zero tree the selected weight A has positive normalized sign and u=z_0 R=1. Its delta=z_0 S is nonnegative: for an H step its child L port has S_L>=0, while for an L step the number of copies of H is even. By (1) the full normalized domination evaluation is A delta / x^|tree|>=0.

Now attach a hub with a fresh private leaf and a bridge to that root, exactly as in Section 3. At z_0 its normalized D equals D(tree,x)/(x^|tree| x)<=0 since x<0. Its normalized D starts at 1 at zero, so it has a root with reciprocal in (q_Delta,z_0], by the upper bound and the intermediate value theorem. Its new hub is a degree-two private-leaf support.

Take a triangle with a path of length two attached at one triangle vertex, and designate the intermediate path vertex, a degree-two private-leaf support. Join the new tree hub to this support by a bridge. The maximum degree stays <=Delta (only two supports rise from degree two to three), and the connected result has exactly one cycle. Its domination polynomial is the product of those of the two original graphs: all vertices other than the two supports have unchanged neighborhoods, and domination of each private leaf already forces domination of its support internally. Thus adding the bridge changes no dominating subsets of the disjoint union. The tree's negative root is preserved. This proves sharpness within the strictly unicyclic subclass as claimed.

## 6. Context and open directions

The source [Omar, arXiv:2601.14494v1, Sec. 6 Q1](https://arxiv.org/html/2601.14494v1#S6) asks for the best uniform domination zero-free region at bounded maximum degree. Agent 31 already obtained the sharp all-graph asymptotic M(Delta)=Delta/W(Delta/2)+1/2+O(1/log Delta), with depth-two trees attaining this up to vanishing absolute error. The exact tradeoff and alternating-layer blow-up determine the entire finite-degree leftmost-real-root supremum for the tree subclass, and the transfer cone and support-gluing sharpness extend the exact supremum to unicyclic graphs when Delta>=4. The earlier [independent cactus asymptotic](../../integer-domination-roots/im-results/cactus-sharp-degree-frontier-agent50.md) is subsumed as a bound by the stronger general result. The precise all-cactus finite-degree threshold, general-graph finite-degree region, and complex-radius sharpness are not settled. Scoped searches for the exact tree threshold did not identify a prior identical theorem; independent review and full priority assessment remain pending.
