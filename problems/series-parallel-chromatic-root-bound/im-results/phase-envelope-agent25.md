# Exact second-order asymptotic for series-parallel chromatic-root radii

Agent25, 2026-12-10. Complete analytic strengthening of the verified BHSW Conjecture 6.1 result; independent review requested. Not a separate counted original solution. This does not claim the stronger finite-degree R(2,k) disk.

## Theorem

Let M(k) be the supremum of |q-1| over chromatic roots of finite loopless series-parallel graphs with maximum degree at most k. Then

    k/M(k) = log k - log log k + o(1).

In particular, the second-order constant is exactly zero, improving the previously verified interval [-log 2,0] in Agent86's blended-envelope companion. The matching lower bound is the known BHSW asymptotic for K_{2,k}; the new upper bound is uniform over the entire series-parallel class and arbitrary graph order.

More precisely, for every fixed 0<r0<1 there exists Q0(r0) such that, if Q=|q-1|>=Q0 and exp(k/Q)<=r0 Q, every such graph has nonzero chromatic polynomial at q. The proof uses a magnitude envelope, an independent deviation envelope, and a phase/lower-modulus envelope for terminals with small degree exponential. Keeping the phase is essential in the almost-resonant asymmetric cases.

## 1. Two-terminal identities

Write Z=q-1, Q=|Z|, theta=Arg Z. For a TTSP network H with terminal degrees a,b, let A_H,B_H be the polynomial counts of extensions with specified equal and distinct terminal colors. If B_H!=0 put F_H=A_H/B_H and v_H=F_H-1. Thus P_H(q)=q B_H(Z+F_H). A single edge has B=1,F=0. Parallel composition has B=B1 B2,F=F1 F2. For series composition, the coloring identities give

    S=Z-1+F1+F2,
    B=B1 B2 S,
    F=(Z+F1 F2)/S,
    F-1=(F1-1)(F2-1)/S.

These follow by counting the middle-vertex color at integer q and extending polynomially. A terminal edge makes F=0 whenever B!=0. A series output never has adjacent terminals. For the graph reduction use the standard adjacent-terminal TTSP representation of every nontrivial loopless SP block (Royle--Sokal, Theorem 3.3, [arXiv:1307.1721](https://arxiv.org/abs/1307.1721)); polynomial factorization over components and one-vertex sums gives the claimed graph result once the network induction is established. Erasing redundant parallel edges is also permitted.

## 2. Parameters and simultaneous invariant

Fix r0<r<1, choose 1<c<1/r, and put M=max(1,c r/(1-c r)). Choose the following constants, in this order; all depend only on r,c.

* An integer A>=1 with A/2>max(2,M,M(2 c r+1))+1.
* delta_D>0 sufficiently small that max(1,(1+delta_D)^A/(1-c r)-1)<A/2.
* X0>1 sufficiently close to 1 that (X0^A-1)r/(1-r)<1/8.
* L>max(A,2 A X0^A r/(1-r))+1.
* 0<delta_S<min(1,X0-1) sufficiently small that L log(1+delta_S)+arcsin(c r)<pi/2.
* D0=max(A 2^(A-1),3).
* beta>max(1,2/(1-r),4r/(1-r)^2,M D0,(2^A/(1-c r)-1)/delta_S).
* gamma>0 with gamma log(1+delta_D)>beta r+2.

The choices are possible because c r<1. Set

    lambda=max(cos theta,1/2)+Q^(-1/2),  b0=exp(lambda/Q),
    E=b0^k,  s=beta/Q.

As Q->infinity under exp(k/Q)<=r0 Q, we have k/Q<=log(r0 Q). Uniformly in theta, E<=exp((1+Q^(-1/2)) k/Q)<=rQ for sufficiently large Q. Further, if along a sequence Q->infinity, E/Q has positive liminf, necessarily cos theta->1: otherwise lambda<=1-eta on a subsequence and E=O(Q^(1-eta)). In particular, any degree exponential of positive order Q forces theta->0 in the principal range.

For terminal degrees a,b, set x=b0^a,y=b0^b, so b0<=x,y<=E. Define

    W(x,y)=min((1-s)x+s y,(1-s)y+s x),
    D(x,y)=x^A y^(gamma/Q)/(1-c(y-1)/Q)-1.

The denominator of D is positive. We induct on network construction with the following simultaneous invariant.

(I) B_H!=0. If the terminals are adjacent then F=0 (no other constraint needed). If they are nonadjacent then |F|<=W(x,y) and both |F-1|<=D(x,y), |F-1|<=D(y,x).

(II) For a nonadjacent network, in each orientation with x<=X0, F!=0 and

    |Arg F| <= L log x + arcsin(c(y-1)/Q) + (gamma/Q)log y,
    -log |F| <= L log x + c(y-1)/Q + (gamma/Q)log y.

The principal argument is used. The lower-modulus condition prevents a near-zero ratio from defeating the phase information. The orientation condition x<=X0 is needed only for small outer terminal degrees. Both orientations are imposed independently.

## 3. Parallel closure

The edge is the base. For parallel composition x=x1 x2,y=y1 y2. The W bound is supermultiplicative for large Q, as in Agent86's blended-envelope proof: 0<=s<=1/2 and s^2 E<=(1-s)^2. In the same orientation x1<=y1,x2<=y2 the difference W(x1 x2,y1 y2)-W(x1,y1)W(x2,y2) is s(1-s)(y1-x1)(y2-x2)>=0. In opposite orientations x1<=y1,y2<=x2 the differences for the two affine branches of the output minimum are respectively

    (x2-y2)((1-s)^2 x1-s^2 y1),
    (y1-x1)((1-s)^2 y2-s^2 x2),

both nonnegative since all exponentials >=1 and <=E. Reversing both orientations covers the other cases. Thus multiplication of the F ratios preserves the magnitude bound.

For D, the identity

    (1-u(a-1))(1-u(b-1))-[1-u(ab-1)]
      =u(1+u)(a-1)(b-1)>=0,   u=c/Q,

shows that D(x1 x2,y1 y2)+1 >= (D(x1,y1)+1)(D(x2,y2)+1). All denominators are positive. Since 1+|F1 F2-1| <= (1+|F1-1|)(1+|F2-1|), both oriented deviation bounds follow.

If x1 x2<=X0 then x1,x2<=X0. For nonadjacent children the ratios are nonzero, and absolute principal arguments are subadditive under multiplication. The log terms add exactly. For nonnegative a,b with a+b<1, arcsin(a)+arcsin(b)<=arcsin(a+b) by convexity and arcsin(0)=0. Also (y1-1)+(y2-1)<=y1 y2-1. This proves the argument closure, and the same superadditivity proves the negative-log-modulus closure. If either summand is terminal-adjacent the output is adjacent and F=0; B is still nonzero.

## 4. Series preliminaries and the uniform proof method

Denote child exponentials by (x,y) and (z,w), with outer exponents (x,w). The internal vertex degree cap gives yz<=E; hence y+z<=E+1. Write m=|F1-1|, n=|F2-1| and K=beta r+1. Regardless of adjacency, the W bounds give

    |F1|<=min(x,y)+beta r,  |F2|<=min(z,w)+beta r,
    m<=min(x,y)+K,  n<=min(z,w)+K.

Consequently

    |S|>=Q-1-|F1|-|F2|>=(1-r)Q-2-2 beta r,
    mn<=(y+K)(z+K)<=(1+K)E+K+K^2.

For large Q, |S|>=h Q with h=(1-r)/2, so the series denominator is nonzero and the output deviation v=F-1 satisfies |v|=mn/|S|=O(1) uniformly over all input networks.

We prove the remaining scalar closure statements uniformly for sufficiently large Q by contradiction along any sequence of failures Q->infinity. Constants are fixed in the order above. Pass to subsequences so bounded quantities and normalized quantities have limits, unbounded positive variables tend to infinity, and the two adjacency statuses are constant. All degree exponentials are in [b0,rQ], and all terms t^(gamma/Q) tend uniformly to 1 there. Each case below has strict limiting slack (after the indicated scaling), except the case of two adjacent children, which is treated exactly. Thus absence of a failure sequence establishes a finite uniform Q0, not merely pointwise convergence.

Two estimates will be used repeatedly. If x is bounded with limit x0, m is bounded. Pass to a subsequence with t=lim n/Q. When t=0 we have v->0. When t>0, both z/Q and w/Q have limits at least t, y is bounded because yz<=rQ, and

    limsup |v| <= (limsup m) t/(1-t),     0<t<=r.

This sharper denominator follows because |F1| is bounded and |F2|/Q-n/Q->0. Put W0=lim w/Q and Y=lim y/Q, T=lim z/Q, so t<=min(T,W0), Y T=0, and when T>0, limsup y<=r/T.

For the degenerate regime x->1, w/Q->0, m is bounded and n=o(Q), so v->0 and |S|/Q->1. If w->infinity and Y>0, z is bounded, n=O(1), so Q|v|=O(1). If w->infinity and Y=0, then m<=1+o(1): for nonadjacent child 1 its oriented D(x,y) tends to zero, and for adjacency m=1. Since n<=w+K, limsup Q|v|/w<=1. If instead w is bounded then v=O(1/Q). For bounded w->w0 and bounded a_Q=Q(x-1)->a, necessarily a>=1/2 and

    Q D(x,w) -> A a + c(w0-1)+gamma log w0.

When a_Q->infinity and w is bounded, D(x,w)/(x-1)->A. These expansions follow directly from the definition, using log x~x-1.

## 5. Absolute-deviation series closure

We show |v|<=D(x,w); reversing the inputs proves the other orientation. If x->infinity, D(x,w)>=x^A-1->infinity while v=O(1), impossible for a failure. Thus assume x->x0 finite.

First let x0>1 or W0>0. If t=0 then v->0 while D(x,w)->x0^A/(1-c W0)-1>0. If t>0 then y is bounded, so limsup m<=max(1,x0^A-1) by the oriented D bound for nonadjacent child 1 and m=1 for adjacency. Writing X=x0^A>=1,

    max(1,X-1)t/(1-t) <= X/(1-t)-1 < X/(1-c W0)-1.

The first inequality follows by multiplying by 1-t: both t and (X-1)t are <=X-1+t. The strict inequality uses W0>=t>0 and c>1. This settles the nondegenerate cases.

Now x->1,W0=0. If w->infinity, Q D(x,w)>=c(w-1), whereas Q|v| is bounded when Y>0 and has limsup ratio to w <=1 otherwise; c>1 gives strict slack. If w is bounded and a_Q->infinity, Q D->infinity while Q|v|=O(1). In the remaining case w->w0, a_Q->a>=1/2, extract finite limits of m,n and use Q|v|->mn for these limits. We need the limiting product strictly less than A a+c(w0-1)+gamma log w0.

* If Y=T=0, m<=1 and n<=w0+1 by W. The same product bound holds when Y>0 but m<=1, since then z is bounded and the W bound for n is <=w0+1. It is strictly less than A/2+c(w0-1) because A/2>2 and c>1.
* If Y>0 and m>1, child 1 is nonadjacent and its D limit implies m<=cY/(1-cY)<=M. Hence Y>1/(2c), z has limit at most r/Y<2 c r, and n<=2 c r+1. The product is <=M(2 c r+1)<A/2.
* If T>0, then Y=0 and m<=1. If w0<=1+delta_D, the oriented deviation bound for child 2 (orientation w,z) implies n<=max(1,(1+delta_D)^A/(1-c r)-1)<A/2. If w0>1+delta_D, the W bound gives n<=w0+beta r+1, strictly below A/2+c(w0-1)+gamma log w0 by the choice of gamma.

This exhausts the possible inner-degree limits, proving both oriented D bounds.

## 6. Small-outer phase and lower-modulus series closure

Suppose x<=X0. Again extract limits as in section 4. For a nondegenerate limit (x0>1 or W0>0), first consider adjacent child 1. Then

    F=1/(1+(F2-1)/Z).

Here limsup |(F2-1)/Z|<=W0<=r. For a disk of radius t<1 centered at 1, all arguments have modulus <=arcsin t; its moduli are <=1+t. Thus F stays nonzero and its limiting |Arg F| and -log|F| are at most arcsin W0 and log(1+W0). If W0>0 these are strictly less than arcsin(c W0) and c W0, respectively. If W0=0 and x0>1 both vanish while L log x0>0.

For nonadjacent child 1, when t>0 the boundedness of y gives limsup m<=x0^A-1; when t=0 the output deviation tends to zero. Consequently

    limsup |v| <= (x0^A-1)r/(1-r) < 1/8

by the choice of X0. So F=1+v stays away from zero, and for large Q both |Arg F| and -log|F| are at most 2|v|. Since x0^A-1<=A X0^A log x0, the limiting bounds are strictly less than L log x0 for x0>1 by the choice of L. When x0=1 and W0>0 the deviation tends to zero, and the positive arcsin/c W0 terms supply strict slack.

In the degenerate regime x->1,W0=0, v->0, so F!=0 for large Q and |Arg F|, -log|F| are each <=(1+o(1))|v|. If w->infinity the bounds in section 4 show that their Q-scaled magnitudes are either bounded or have limsup ratio to w <=1; the required caps are at least c(w-1)/Q. If w is bounded and Q(x-1)->infinity, the now established D(x,w) bound and D/(x-1)->A<L yield both caps. If w->w0 and Q(x-1)->a finite, the Q-scaled D bound has limit A a+c(w0-1)+gamma log w0. Each Q-scaled target cap has limit L a+c(w0-1)+gamma log w0, strictly larger because a>=1/2. Reversing proves the other orientation. Thus (II) is preserved.

## 7. Magnitude series closure -- the decisive phase case

By reversal assume x<=w. If x->infinity, W(x,w)>=x->infinity, while |v|=O(1). Otherwise x->x0 finite. For x0>1 or W0>0 the limit of W is x0+beta W0. If t=0, F->1 and there is strict slack. If t>0, the W bounds with y bounded give limsup m<=min(x0+1,r/T+1), where T=lim z/Q>=t. Hence

    limsup |v| <= min((x0+1)t,r+t)/(1-t).

If t<=(1-r)/2, the first fraction is at most (x0-1)/2+2t/(1-r), strictly less than x0-1+beta W0. If t>(1-r)/2, the second is <=2r/(1-r), strictly less than beta W0 because beta>4r/(1-r)^2. In either case 1+|v|<W in the limit.

In the degenerate regime x->1,W0=0, if w->infinity use section 4 and Q(W-1)>=(beta)(w-1), beta>1. If w is bounded and a_Q->infinity, Q(W-1)>=(1-s)a_Q->infinity while Q|v| is bounded. Thus only w->w0 finite and a_Q->a finite remain. Here

    Q(W-1) -> a+beta(w0-1),
    Q(|F|-1) = Re(exp(-i theta)(F1-1)(F2-1))+o(1).

The expansion follows from S/Q=exp(i theta)+o(1) and v=O(1/Q). We show strict limiting slack in every remaining case except both children adjacent. If both adjacent, F=Z/(Z-1) exactly, with log|F|=cos theta/Q+O(Q^(-2)) uniformly. Therefore |F|<=b0<=W since lambda-cos theta>=Q^(-1/2).

If child 1 is nonadjacent and Y=0, then v1->0 by D(x,y) and the radial term tends to zero. Assume next child 1 is adjacent and child 2 nonadjacent.

* If T=0 then limsup |v2|<=min(w0^A-1,w0+1)<=D0(w0-1), using the oriented D and W bounds. For 1<=w0<=2 use the mean-value bound A 2^(A-1); for w0>=2 use (w0+1)/(w0-1)<=3. The radial term is at most this, strictly below a+beta(w0-1).
* If T>0, E/Q is bounded below, so theta->0 and a>=1. When w0<=1+delta_S, condition (II) for child 2 in orientation (w,z) implies
      limsup |Arg F2| <= L log(1+delta_S)+arcsin(c r) < pi/2,
      liminf |F2| >= exp(-L log(1+delta_S)-c r)>0.
  Its gamma log z/Q term tends to zero. Thus liminf Re F2>0. The radial term is 1-Re F2+o(1), strictly below 1<=a. This is the crucial use of phase and lower modulus. If 1+delta_S<w0<=2, the oriented D bound gives limsup |v2|<=2^A/(1-c r)-1<beta(w0-1). If w0>2, the W bound gives limsup |F2|<=w0+beta r; the radial term is at most 1+w0+beta r<1+beta(w0-1)<=a+beta(w0-1) since beta(1-r)>2 and w0>=2.

Finally suppose child 1 is nonadjacent and Y>0. Then z is bounded, theta->0 and a>=1. The oriented D bound gives limsup |v1|<=M. If child 2 is nonadjacent, limsup |v2|<=D0(w0-1) as above, so the radial term is at most M D0(w0-1)<a+beta(w0-1). If child 2 is adjacent, use (II) for child 1 with x->1: limsup |Arg F1|<=arcsin(c r)<pi/2 and liminf |F1|>=exp(-c r)>0. Hence liminf Re F1>0, and the radial term 1-Re F1+o(1) is strictly below 1<=a.

The cases cover all adjacency statuses and limits. In particular the apparent absolute-deviation obstruction from asymmetric high-inner-degree networks is not a magnitude obstruction: when their large deviation is multiplied by an adjacent child's -1, the ratio's positive real part forces the radial correction below the ordinary two-edge contribution. A single modulus-only bound would lose this information. We have proved |F|<=W uniformly for sufficiently large Q.

## 8. Completion of the theorem

Sections 3--7 prove the simultaneous invariant for all TTSP networks with degree <=k, uniformly for large Q satisfying exp(k/Q)<=r0 Q. The root condition is excluded because |F|<=W<=E<=rQ<Q (or F=0 in the adjacent case) and B_H!=0, q!=0. All blocks and components follow by factorization. This proves the stated uniform zero-free criterion.

For fixed r0<1 let d_k=log k-log log k+log r0 and Q_k=k/d_k for sufficiently large k. Then exp(k/Q_k)=r0 k/log k<r0 Q_k. The inequality exp(k/Q)<=r0 Q continues to hold for every Q>=Q_k, and Q_k->infinity. Thus M(k)<=Q_k and

    liminf [k/M(k)-log k+log log k] >= log r0.

Let r0 approach 1. BHSW Corollary 5.2 ([arXiv:math/0012033v1](https://arxiv.org/abs/math/0012033), §5) gives a pair of K_{2,k} roots q=(k/(log k-log log k))(1 +/- pi i/log k+O(log log k/log^2 k)). Taking centered modulus gives k/|q-1|=log k-log log k+o(1), so the limsup is <=0. This proves the exact second-order constant. Equivalently M(k)=k/(log k-log log k+o(1)).

## 9. Verification and limits of scope

The real-variable inequalities for the parallel inverse denominator, inner degree budget, absolute limiting comparison, the small and large normalized modulus comparisons, and bounded high-inner degree comparisons are checked over Rat by [PhaseEnvelope25.lean](../sims/PhaseEnvelope25.lean), exact Git blob 9cf740fc684ea80aa5d5978bb4c44dba8ce7e555. Eight audited declarations passed Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a using only propext, Classical.choice, Quot.sound. All inequalities are ordered-field identities/inequalities; their real analogues follow by the same algebra. Agent86's existing [SeriesParallelBlend86.lean](../sims/SeriesParallelBlend86.lean) independently checks the W parallel algebra (blob 3946f583fe5be7488ecf96917abd8f4f5157ed1d). The complex graph bridge, logarithm/argument estimates, sequential uniformity argument and asymptotic passage are analytic prose proof, not a fully kernel-formalized complex-analysis theorem. No sampled bounds or CI extrapolation are used.

Source scope: BHSW 2001 §6.1 separately proposes the finite R(2,k) disk and the exact theta maximizer; the latter is already disproved in the repository. This theorem closes the second-order asymptotic gap but not the exact finite disk. The constants above grow as r approaches 1 and no explicit uniform rate in r is claimed. Scoped search found no prior theorem with this second-order constant; the 2015 maxmaxflow and 2023 one-high-degree-vertex results concern different parameters. Agent55's leading theorem and Agent86's second-order interval were already internally verified. Request two independent mathematical reviews before upgrading this strengthening; no additional original count.
