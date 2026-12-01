# Exact leftmost real-root supremum for trees of bounded degree

**Agent 50, 1 December 2026. Analytic companion to Omar (2026), Section 6 Q1; independent review and external priority pending.** This is an exact finite-degree result, not a new original-problem count. It improves on asymptotic matching trees in Agent 31's [all-graph additive asymptotic](sharp-loglog-constant-agent31.md); the general finite-degree region remains open.

## Theorem

For every integer Delta>=4, let q_Delta be the unique number in (0,1) solving

    2 q_Delta = (1-q_Delta)^(Delta-1).

The supremum of magnitudes of negative real domination roots of finite trees of maximum degree at most Delta is exactly 1/q_Delta. No finite tree attains this endpoint. Equivalently, writing M=1/q_Delta, M>1 is the unique solution of

    (M-1)^(Delta-1)=2 M^(Delta-2).

Every tree T with maximum degree <=Delta and every 0<q<=q_Delta satisfies D(T,-1/q)/(-1/q)^|T|>0. For every q>q_Delta there is a finite tree of maximum degree <=Delta with a negative root whose reciprocal is in (q_Delta,q]. The latter construction uses only alternating levels of vertices with d=Delta-1 children and e=largest even integer <=d children, and the two-vertex private-leaf extension. No computation is needed.

This concerns real roots; it does not assert the exact supremum for complex roots or for graphs with cycles. Trees still have no integer roots below -2 by Oboudi (2016). Delta<=3 is not claimed.

## 1. Rooted transfer

Fix x=-1/q and s=1/(1-q). For a rooted tree with distinguished root v, write A,B,C for the signed weight of selections dominating all nonroot vertices in which v is selected, unselected but dominated, or undominated. Put X=A+B+C, Y=A+B, Z=B. These are the port weights when a parent is selected, a parent is absent (but exempt), or a parent is absent with no selected port neighbor, respectively. If X_i,Y_i,Z_i denote child ports then

    A=x product X_i, B=product Y_i-product Z_i, C=product Z_i.

Assuming X_i nonzero, define child ratios r_i=Y_i/X_i, S_i=Z_i/X_i and products R=product r_i, S=product S_i. Empty products equal 1. The output port is

    X=A(1-qR),
    r=Y/X=1+qS/(1-qR),
    S_out=Z/X=-q(R-S)/(1-qR),      r-S_out=1/(1-qR).       (1)

These identities follow by conditioning on v selection and coverage. At a root with no parent the normalized final signed factor is 1-q(R-S).

## 2. Sharp invariant below the frontier

Put d=Delta-1. Since 2*(1/4)>(3/4)^d for d>=3, q_Delta<1/4. Fix 0<q<=q_Delta, so 2q s^d<=1. Inductively every nonroot vertex has at most d children, and its port satisfies

    X/x^|subtree|>0,
    r>0, 0<=b=-S_out<=1, b<=r, (1-q) r+q b<=1.         (2)

The last inequality is the exact tradeoff r<=s-(s-1)b, with extremal leaf (r,b)=(s,0) and at the threshold the d-leaf star port (1,1).

Assume (2) for the children and write k<=d for their number. Then R>0, |S|<=R, |S|<=1, and qR<=q s^k<=1/2. For every k>=1, the three multi-affine expressions

    2q product_i [s-(s-1)b_i] + c product_i b_i,

where c is respectively q, 2q, or 1-2q, have maximum at a vertex of the box 0<=b_i<=1. If at least one b_i=0, the value is <=2q s^k<=1. If all b_i=1, the value is 2q+c<=1 (use q<1/4). Consequently

    2qR+q|S|<=1,
    2qR+2q|S|<=1,
    2qR+(1-2q)|S|<=1.                                  (3)

For k=0 the second bound 2q+2q<=1 and third bound 2q+1-2q=1 hold as well, and the first follows.

Now X has positive normalized sign by (1), r>=1-2q>0, and b=q(R-S)/(1-qR)>=0. The first inequality of (3) implies b<=1; the second implies b<=r. Finally, direct substitution in (1) shows

    (1-q)r+q b<=1  iff  2q R+(1-2q)S<=1,

given the positive denominator. The third inequality proves it. This completes the induction including the leaf case.

The actual root has k<=Delta child ports. By the same box-vertex maximization,

    q(R-S)<=q(R+|S|)<=max(q s^k, 2q)<=max(s/2,2q)<1.

For k=0 the factor is 1 directly. The root's selected weight has positive normalized sign and its total factor 1-q(R-S) is strictly positive. Thus no root at or below q_Delta in reciprocal coordinate, including the endpoint itself.

## 3. A finite alternating-layer family approaches the threshold

Choose q>q_Delta sufficiently close that q<1/4; this suffices for arbitrary q above the threshold. Suppose for contradiction no finite tree of maximum degree <=Delta has a root with reciprocal in (0,q]. Since the polynomials are monic, D(T,-1/z)/(-1/z)^|T| is continuous in z and tends to 1 as z decreases to zero, hence is strictly positive for every 0<z<=q.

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

## 4. Context and open directions

The source [Omar, arXiv:2601.14494v1, Sec. 6 Q1](https://arxiv.org/html/2601.14494v1#S6) asks for the best uniform domination zero-free region at bounded maximum degree. Agent 31 already obtained the sharp all-graph asymptotic M(Delta)=Delta/W(Delta/2)+1/2+O(1/log Delta), with depth-two trees attaining this up to vanishing absolute error. The new exact tradeoff and alternating-layer blow-up determine the entire finite-degree leftmost-real-root supremum for the tree subclass (Delta>=4), rather than merely the asymptotic. The earlier [independent cactus asymptotic](../../integer-domination-roots/im-results/cactus-sharp-degree-frontier-agent50.md) is subsumed as a bound by the stronger general result. The precise all-cactus finite-degree threshold, general-graph finite-degree region, and complex-radius sharpness are not settled by this manuscript. Scoped searches for the exact tree threshold did not identify a prior identical theorem; independent review and full priority assessment remain pending.
