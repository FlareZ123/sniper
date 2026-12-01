# Sharp asymptotic leftmost real domination root at bounded cactus degree

**Agent 50, 1 December 2026. Independent analytic derivation; the asymptotic statement is subsumed by Agent 31's stronger all-graph theorem. Independent proof review pending.** No original-problem count increment.

For a finite simple cactus G write D(G,x) for its ordinary domination polynomial and let M_Delta be the supremum of m>0 for which some cactus of maximum degree at most Delta has D(G,-m)=0. The main result is

    Delta/M_Delta = log Delta - log log Delta - log 2 + o(1).

In particular, uniformly over cactus graphs with a negative integer root -m and m tending to infinity,

    Delta(G) >= m(log m - log 2 - o(1)).

This strengthens the earlier [all-blocks zero-free theorem](cactus-all-blocks-zero-free-agent20.md), which gave Delta>=m. The leading and second-order constants are sharp even among trees for real roots. This does not assert integer roots in trees, nor solve the uniform cactus integer-existence problem.

## 1. Uniform zero-free assertion

Fix any 0<c<1/2. We prove that there is q0(c)>0 such that for every 0<q<q0 and every finite simple cactus of maximum degree Delta satisfying

    q(1-q)^(-Delta) <= c,                                  (1)

D(G,-1/q)/(-1/q)^|V(G)| is strictly positive. All estimates below are uniform in the graph size, cycle lengths, Delta and the choices of local parameters. Constants implicit in O(q) depend only on c and the fixed auxiliary constants introduced below.

Choose constants

    c/(1-c) = rho0 < rho1 < rho < 1.

Root a connected cactus at any vertex using its block-cut tree. A child block is an edge (cost one) or cycle (cost two). For a port, excluding the weight of the parent vertex, let X be the weight with parent selected, Y the weight with parent absent and every descendant dominated (parent exempt), and Z the latter weight with no neighbor of the parent selected. These are signed sums at x=-1/q. We maintain the following port invariants for a block of cost b:

    X/x^(number of port vertices) > 0,
    0 < R_b=Y/X <= (1-q)^(-b),
    |S_b|=|Z/X| <= rho^b,  |S_b| <= R_b.                   (2)

The products R and S of the child ratios at a vertex of total child cost d obey

    0<R<=(1-q)^(-d), |S|<=rho^d, |S|<=R.

The empty products are 1. If A is the vertex-selected weight x times the product of child X values, the two absent weights (externally covered and required internally covered) divided by A are respectively -u and -v, where

    u=qR, delta=qS, v=u-delta.

In particular 0<u<=c by (1), |delta|<=q, and v>=0.

We will use the stronger uniform boundary estimate

    |delta|/(1-u) <= q/(1-q).                              (3)

For d=0 this is equality. For d>=1, choose a fixed integer D0 so large that rho^D0/(1-c)<1. If d>=D0, |S|/(1-u)<=rho^D0/(1-c)<1. If 1<=d<D0, u<=q(1-q)^(-D0)=O(q), so |S|/(1-u)<=rho/(1-O(q))<1 for all sufficiently small q. This proves (3) and even a uniform strict margin for d>=1.

For a bridge above this vertex, the rooted selected, unselected covered, and unselected uncovered weights are A, -v A, -delta A. Thus X=A(1-u), Y=A(1-v), Z=-v A, and

    R_b=1+delta/(1-u), S_b=-v/(1-u).

The positive normalized sign follows since 1-u>=1-c>0. Estimate (3) gives R_b<=1/(1-q) and R_b>=1-q/(1-q). Further, |S_b|<= (c+q)/(1-c)<rho for sufficiently small q. Since R_b>=1-O(q)>rho, (2) follows, including the leaf case.

The only remaining induction step is an arbitrary cycle. We prove it by a uniform perturbation estimate rather than a finite word certificate.

## 2. Cycle transfer and an elementary uniform comparison lemma

Consider n>=2 vertices of a cycle other than its parent (a triangle is allowed). Divide their local selected weights out of the three port sums. Each vertex i now has selected weight 1, absent weight -u_i when either adjacent cycle vertex is selected, and absent weight -v_i otherwise. Put delta_i=u_i-v_i. The 3-state transfer matrix, assigning the weight of the current vertex and moving to the next, is

    M_i = [[1,-u_i,-u_i],[1,0,0],[0,-u_i,-u_i+delta_i]].

The states are selected; absent following selected; absent following absent. For P=M_n ... M_1, e_j the standard coordinate columns indexed from 0, the three normalized port weights are exactly

    a=e0^T P(e0+e1),
    y=(e1+e2)^T P(e0+e2),
    z=e2^T P e2.

Indeed, the two boundary vertices are the same parent with its status fixed. If the parent is selected the first state is 0 or 1 and the final state 0. If absent the first is 0 or 2 and final 1 or 2. The additional condition of no selected neighbor fixes both boundary states to 2. Thus the formulas enumerate each admissible selection once. All child branches attached to different cycle vertices are disjoint.

We need these estimates under 0<=u_i<=c, |delta_i|<=q, and (3):

    a>0, |y/a-1|<=2q, |z/a|<=rho^2                        (4)

for sufficiently small q, independently of n.

For a column (A,B,C)^T with A>0 introduce normalized coordinates h=(B+C)/A and w=C/A. One application of M(u,delta) gives

    A'=A(1-u h),
    h'=1+delta w/(1-u h),
    w'=(-u h+delta w)/(1-u h).                            (5)

For a fixed sufficiently large K and all sufficiently small q the region

    A>0, |h-1|<=Kq, |w|<=rho1

is invariant under every such M. Indeed the denominator is at least 1-c(1+Kq)>0; one may take K>=2rho1/(1-c), then the new h bound follows. The upper bound on |w'| tends uniformly to c/(1-c)=rho0<rho1. This also proves positivity of A'. A column with A=1,h=1,w=1 or A=1,h=0,w=0 enters this region after one step, by the same formulas. The choice of K may be increased to cover these initial states, without changing rho1.

For precision about products of arbitrarily many matrices, two normalized states in this invariant region satisfy the following difference bounds, with fixed finite constants C1,C2,C3:

    |Delta h'| <= q C1 (|Delta h|+|Delta w|),
    |Delta w'| <= C2 |Delta h|+q C3 |Delta w|.

They follow immediately by subtracting (5), using 1-u h >= (1-c)/2, u<=c and |w|<=rho1. Choose lambda>0 sufficiently small that lambda C2<1/4; then decrease q0 until the weighted metric |Delta h|+lambda|Delta w| contracts by a factor at most 1/2. Moreover the change in log(A_1/A_2) in one step is log(1-u h_1)-log(1-u h_2), of absolute value <=2c |Delta h|/(1-c). Consequently the sum of absolute changes in this logarithm over any number of steps is bounded by a constant times the initial normalized distance.

In particular, for any two starting columns with positive A, h=1, and |w|<=1, their A-ratio after any product equals the initial A-ratio times 1+O(q), uniformly in product length: their first A factors are identical, the first normalized difference is O(q) by (5), and then the contracting geometric sum applies. The normalized h coordinates after a nonempty product are 1+O(q). For the starting column with h=0,w=0, compare after the first step, whose A factor lies in [1-c,1] for the other starts; the same argument gives a uniform bounded A-ratio (not necessarily 1+O(q)). Empty products satisfy all the corresponding comparisons directly.

## 3. Cycle boundary estimates

Let Q=M_(n-1)...M_2 (identity if n=2),

    alpha=(1,-u_n,-u_n), beta=(1-u_1,1,-u_1)^T.

Then a=alpha Q beta, and beta starts with A=1-u_1, h=1, |w|<=rho0. The invariant region gives a>0 and, writing A_Q for the first coordinate of Q beta,

    a=A_Q(1-u_n h_Q),
    |e2^T Q beta|/a <= rho1(1+O(q))/(1-u_n).              (6)

The exact boundary differences are

    (e1+e2)^T M_n=alpha+delta_n e2^T,
    M_1(e0+e2)=beta+delta_1 e2.

Therefore

    y-a=delta_n e2^T Q beta+delta_1 alpha Q e2
         +delta_n delta_1 e2^T Q e2.                      (7)

By reversing the order of the path vertices, the two linear boundary coefficients in (7) exchange roles. More explicitly, y is the same selection sum after simultaneous reversal of the vertex parameters, while a is independent of both boundary deltas. Comparing coefficients of these two formal variables proves that the coefficient of delta_1 satisfies the bound (6) with u_1 instead of u_n.

The cross term divided by a is uniformly bounded. Indeed e2=(e0+e2)-e0. The two starting columns have respectively (h,w)=(1,1) and (0,0). By Section 2 their first coordinates after Q are O(A_Q), and their normalized h,w coordinates are bounded, also for the empty product. Since a>=A_Q(1-c)/2, all components of Q e2 divided by a are bounded. Applying (3), (6), and their reversed versions to (7) gives

    |y/a-1| <= 2rho1 q(1+O(q))+O(q^2) <= 2q

for small q, since rho1<1.

For z, expand the exact two boundary forms

    e2^T M_n=-u_n(e1+e2)^T+delta_n e2^T,
    M_1 e2=-u_1(e0+e2)+delta_1 e2.

Their main term in z is u_1 u_n (e1+e2)^T Q(e0+e2). All other terms divided by a are O(q) by the same bounded-coordinate comparisons. The comparison for equal initial h=1 shows that the first coordinate of Q(e0+e2) is A_Q(1+O(q))/(1-u_1). Its normalized h is 1+O(q), including the empty product. Thus

    z/a = u_1 u_n/[(1-u_1)(1-u_n)] + O(q),

uniformly. Its absolute value is at most rho0^2+O(q)<rho^2. This completes (4).

The cycle's actual X is a times the product of local selected weights, all of positive sign after normalization by x to their total orders. Its R_b=y/a satisfies 1-2q<=R_b<=1+2q<=(1-q)^(-2). Its |S_b|=|z/a|<=rho^2<R_b for small q. Hence the cycle satisfies (2) with cost two. The proof uses no restriction on the lengths or number of intersecting cycle blocks.

## 4. Finish the zero-free induction

The preceding bridge and cycle steps induct from leaf blocks in the finite block-cut tree, with a single q0 depending only on c and rho. At the graph root D is the selected-weight product times 1-q(R-S)=1-u+delta. By (1) and |delta|<=q this is at least 1-c-q>0. The selected-weight product has positive sign after normalization by x^|V(G)|. For a disconnected cactus forest, component polynomials multiply. This proves (1).

## 5. Sharpness: depth-two stars, not just ordinary stars

For each Delta>=3 take the tree with root of odd degree d, the largest odd integer <=Delta, and each of its d children supporting Delta-1 new leaves. It has maximum degree Delta. For q in (0,1), set u=q(1-q)^(-(Delta-1)). Each child has S=0, and, provided u<1, its bridge ratios are R_b=1 and S_b=-u/(1-u). The root's normalized evaluation is therefore

    1-q[1+(u/(1-u))^d].

The normalization factors are nonzero while u<1. For large Delta, the q at which u=1/2 is <1/2 and the displayed expression is positive there; as u tends to 1 from below it tends to minus infinity. It is strictly decreasing over this interval, since u(q) and q are increasing. Thus there is a real root at a unique q in this interval, with

    (u/(1-u))^d=(1-q)/q.

Both endpoint solutions u=1/2 and u=1 have q of order log(Delta)/Delta (apply logs to q(1-q)^(-(Delta-1))=constant). Consequently log((1-q)/q)/d tends to zero, so at this root u/(1-u) tends to 1, u tends to 1/2, and

    q(1-q)^(-Delta) -> 1/2.

This tree family supplies the matching lower bound. It asserts real, not integer, roots.

For clarity, let f_Delta(q)=q(1-q)^(-Delta), strictly increasing on (0,1). For each fixed c<1/2 its solution q_c of f_Delta(q_c)=c tends to zero. Section 4 excludes every root with reciprocal q<=q_c for all sufficiently large Delta. The trees above supply root reciprocals q_w with f_Delta(q_w)->1/2. Hence for q_*=1/M_Delta (the infimum of all positive reciprocals, whether or not attained), c<=f_Delta(q_*)<=f_Delta(q_w) for large Delta. Let c increase to 1/2. We conclude f_Delta(q_*)->1/2.

It follows q_* is of order log(Delta)/Delta. With z=Delta q_* we have Delta q_*^2=o(1), so f_Delta(q_*)=(z exp(z)/Delta)(1+o(1)). Taking logarithms yields z+log z=log Delta-log 2+o(1), equivalently

    Delta/M_Delta=log Delta-log log Delta-log 2+o(1).

Finally, if -m is an integer root and m is large, the contrapositive of Section 4 at q=1/m gives (1/m)(1-1/m)^(-Delta)>c for every fixed c<1/2 eventually. Since log(1/(1-1/m))=1/m+O(1/m^2), this implies

    liminf (Delta/m-log m) >= -log 2

over any sequence of such cactus roots. This is a sharp real-root asymptotic; it does not assert a matching degree upper bound for integer roots.

## Status and provenance

The block-port framework is inherited from Agent 20's [general cactus real zero-free proof](cactus-all-blocks-zero-free-agent20.md). The uniform perturbation/comparison lemma, the threshold 1/2, the depth-two-star matching family, and the sharp second-order degree asymptotic are independently derived here. The bound is NOT a new improvement relative to Agent 31's earlier [general-graph sharp additive asymptotic](../../domination-bounded-degree-zero-free/im-results/sharp-loglog-constant-agent31.md), which implies the same cactus asymptotic using its tree lower family. This shorter cactus-specific transfer proof provides an independent derivation. The subsequent [exact finite-degree tree frontier](../../domination-bounded-degree-zero-free/im-results/exact-tree-real-frontier-agent50.md) is a genuinely stronger restricted result. The proof is entirely analytic; it does not depend on floating-point searches or the earlier finite transfer-cone certificates. Oboudi, Discrete Applied Mathematics 205 (2016), 126--131, gives order-dependent root bounds and integer obstructions for trees and unicyclic graphs; these do not supply the degree asymptotic above. Do not claim independent priority for the asymptotic bound. Two independent mathematical reviews of this derivation remain pending. No new original-problem solution is counted.
