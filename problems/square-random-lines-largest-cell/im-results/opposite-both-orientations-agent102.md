# The two-opposite-orientation half-area optimum: exact algebraic certificate candidate

Agent102, 2026-12-15. **Candidate complete proof of the opposite-side subproblem conjectured in the 2017 [MO277067 discussion](https://mathoverflow.net/questions/277067/is-the-circle-in-the-square-best-at-avoiding-random-lines), with successful exhaustive integer certificate local replay; independent review pending.** This strengthens the unconditional [fixed-pair theorem](opposite-fixed-pair-exact-agent102.md): the distribution now chooses either the left-right or bottom-top pair with probability 1/2, then independent uniform endpoints. The exact candidate optimum is 3/20, with precisely the four rotations/reflections of the half-area parabolic epigraph as optimizers. The proof does not assume symmetry, smoothness, or three-side contact.

[Integer-only checker at CI commit c1154d0944108a0be4b0ab7f56dad11c1bdf2af8](https://github.com/FlareZ123/sniper/blob/c1154d0944108a0be4b0ab7f56dad11c1bdf2af8/problems/square-random-lines-largest-cell/sims/opposite_cycle102.cpp); [matched push-triggered CI run 49458457378](https://github.com/FlareZ123/sniper/actions/runs/49458457378), queued at writing. The exploratory cover completed 613153 nodes; only the exact integer checker is certification evidence.

## 1. Translation to two adjacent contacts

Let P_opp(K)=p_H(K)+p_V(K), the sum of the two conditional opposite-pair miss probabilities, so the averaged probability is P_opp/2. Every convex body of area 1/2 in Q contains the center O. In the eight half-charts of the [full-model switch-cycle proof](unrestricted-switch-cycle-agent102.md), its gap g(s)=min(y+sx) in corner coordinates satisfies 0<=g(s)<=(1+s)/2<=1. The conditional opposite-pair contribution in each chart is now simply

    integral_0^1 (g(s)-s)_+ ds,

because only the opposite-side density region s<=offset<=1 is included. Each g is affine in a translation of the body, and z -> (z-s)_+ is convex. Hence P_opp is convex in translation on the rectangle of allowable translations inside Q. A vertex of this rectangle achieves at least the original value. Such a translate touches two adjacent sides, including the case of a zero-length translation interval.

Rotate/reflect to arrange contact with left and bottom. Their axial gaps are zero. Since each corner gap on those sides has slope in [0,1], it is <=s, and contributes zero opposite probability. On any side with positive axial gap u, g(s)/s strictly decreases, so there is a unique switch t in (0,1] with g(t)=t; g(1)<=1 ensures existence. On a zero-gap side define both switches as zero (the opposite contributions are identically zero, even if a gap equals s on an interval). Thus only the top and right side pairs can be active. Denote their four switches cyclically by a,b,c,d, with b,c meeting at their common corner and a,d adjoining inactive sides. All belong to [0,1].

We will prove P_opp<=3/10 for all these anchored bodies, with equality precisely for a parabolic epigraph in the appropriate orientation. The translation argument then proves the upper bound without anchoring.

## 2. Relaxed side and corner actions

Use the exact support-area deficit identity from the full-model proof,

    D=1-|K|=sum_axes u_i + (1/2)sum_e int g_e'^2
                           -(1/2)sum_diagonals v_i^2.

This identity applies also with boundary contact and zero switches; it is a weak support-function area formula, not a regularity assumption.

For arbitrary lambda>0, the side action with switches t,r and L=t+r is exactly the side action in the full model minus L/2 (the adjacent-side constant term is excluded):

    S^opp_lambda(t,r) = tr/2 - lambda (L-tr/L)/2 + L^3/(24 lambda). (O7)

For completeness, write the signed gap h on [-r,t] with h(-r)=0,h(t)=t. Its probability is int h - t^2/2; its deficit is r/2+(1/2)int h'^2. Maximizing their Lagrangian over H^1 functions with the two endpoint values yields h_opt(s)=t(s+r)/L+(s+r)(t-s)/(2 lambda). The action value is (O7) and the loss is exactly (lambda/2)int(h'-h_opt')^2. A side with both switches zero has zero action, interpreted continuously.

For a corner pair with switches t,r>0, the reciprocal chart joins them into a single full-slope gap g on [t,1/r], g(t)=t,g(1/r)=1. There is no corner probability in this model. Its deficit is (1/2)int g'^2-r/2, as in the full-model derivation. By Cauchy-Schwarz, the minimum derivative energy with fixed endpoints is (1-t)^2/(1/r-t), attained by the linear interpolant. The relaxed corner action is consequently

    C^opp_lambda(t,r) = (lambda/2) R(t,r),
    R(t,r)=tr(2-t-r)/(1-tr).                               (O8)

This extends to zero switches with R=0. If t=0,r>0, the full-slope gap starts at zero and the same finite-interval derivative bound applies. If r=0, the upper limit is infinity: the reciprocal chart gap has zero axial gap and slope <=1, hence the full-slope gap stays bounded as s tends to infinity, and the endpoint term g(s)^2/s tends to zero. The deficit is nonnegative, so the upper action is again zero. The case both switches zero follows in the same way. At t=r=1 the corner interval is collapsed and the seam subtraction is -1/2, exactly giving R(1,1)=1. These conventions also agree with continuous limits on the closed square of switches.

Only the corner b,c has two potentially nonzero switches. Put

    L=a+b, M=c+d,
    J(x,y)=x+y-xy/(x+y), J(0,0)=0,
    B=(1-J(a,b)-J(c,d)+R(b,c))/2,
    C=(L^3+M^3)/24, Q0=ab+cd.

Since D=1/2, summing (O7)-(O8) gives, for every lambda>0,

    P_opp(K) <= Q0/2 + lambda B + C/lambda.                  (O9)

If B<0 this is impossible by taking lambda to infinity. Thus actual switches have B>=0. Minimizing (O9) over lambda, with limiting interpretations if B or C is zero, gives the purely algebraic upper bound

    P_opp(K) <= U(a,b,c,d):=Q0/2+2 sqrt(BC).                (O10)

We establish U<=3/10 over the whole relaxed feasible cube B>=0, not just over switches coming from actual convex bodies.

## 3. Analytic local inequality and equality points

First, if c=d=0, write B0=(1-J(a,b))/2 and C0=L^3/24. Using ab<=L^2/4 gives B0<=1/2-3L/8. Feasibility B0>=0 forces L<=4/3. With x=L/2,

    U(a,b,0,0) <= x^2/2+sqrt((2/3)x^3-x^4) <= 3/10.

The last inequality follows by squaring the positive gap 3/10-x^2/2 and using the exact factorization

    (3/10-x^2/2)^2 - ((2/3)x^3-x^4)
      = (5x-3)^2(15x^2+10x+3)/300.

Thus equality holds only at a=b=3/5.

Now prove a strict comparison with this single-side bound throughout the local box

    11/20 <= a,b <= 13/20,  c,d>=0, M=c+d<=1/10.           (O11)

The corner rebate obeys R(b,c)<=b(2-b)c, since (2-b-c)/(1-bc)<=2-b. For M>0,

    2(B0-B)=J(c,d)-R(b,c)
         >= (1-b)^2 c + d^2/M >= (49/800) M.

The last bound follows by splitting c>=M/2 (use (1-b)^2>=49/400) and d>=M/2 (use d^2/M>=M/4). Consequently B0-B>=49 M/1600. In (O11), B0<=7/80, 11/200<C0<23/250, and sqrt(B0 C0)<9/100 whenever B>=0. Thus

    B0 C0 - B(C0+M^3/24)
        >= (49/1600) C0 M - B0 M^3/24
        > M/625.

The strict constant follows directly from (49/1600)*(11/200)-(7/80)*(1/100)/24>1/625. Hence the loss in twice the square root is at least this product loss divided by sqrt(B0 C0), strictly greater than (100/5625)M. The increase cd/2 is at most M^2/8<=M/80, strictly smaller. Therefore U(a,b,c,d)<U(a,b,0,0)<=3/10 for M>0. If M=0 the single-side inequality applies. By reflection (a,b,c,d) -> (d,c,b,a), the analogous local box with the two side pairs interchanged has only the equality point a=b=0,c=d=3/5.

## 4. Exact integer cover of the exterior

Outside these two local boxes the checker proves the strict upper U<3/10, or B<0. We detail every arithmetic and coverage condition.

* J is coordinatewise nondecreasing: for x+y>0 its partial derivative in x is 1-y^2/(x+y)^2>=0. R is also coordinatewise nondecreasing on the closed square. For example R(b,c)=c-c(1-b)^2/(1-bc) for bc<1; the derivative in b is c(1-b)[2(1-bc)-c(1-b)]/(1-bc)^2>=0, and the limit at (1,1) is one.
* Every box endpoint is an integer divided by N=1024. With fixed integer scale S=2^40, evaluate J at lower endpoints and round down to a multiple of 1/S by exact integer division. Evaluate R at upper endpoints and round up by exact integer ceiling. Their combination provides the integer T satisfying 2B<=T/S throughout the box. If T<0 the box is infeasible.
* Write Q_num for the sum of the two products of upper endpoints, so Q0<=Q_num/N^2. Write C_num for the sum of cubes of the two sums of upper endpoints, so 24C<=C_num/N^3. If gap=3N^2-5 Q_num>0 and

      3 S gap^2 > 25 N T C_num,

  exact cross multiplication gives (3/5-Q_upper)^2>(2/3)B_upper(L_upper^3+M_upper^3). Since B>=0, this implies Q0/2+2 sqrt(BC)<3/10 for every feasible vector in the box.
* Local boxes are tested with exact rational inequalities (O11) and its reflection. All other unpruned boxes are bisected at an integer midpoint in a widest coordinate. Both closed children cover their parent. The root is [0,1]^4. Reaching width <=1 without a certificate, exceeding the node cap, or failing the full-binary-tree count returns nonzero.
* No floating-point operation is used. In the J formula the numerator is S*((a+b)^2-ab), denominator N(a+b); in R the numerator is S*b*c*(2N-b-c), denominator N(N^2-bc), with the exact corner convention. Here a,b,c are integer numerators. Every signed integer intermediate has absolute value <2^100: each numerator endpoint <=2^10, Q_num<=2^21, |gap|<2^23, C_num<=2^34, |T|<=4S, and the largest comparison products are <2^92. Thus signed 128-bit arithmetic is more than sufficient.

The checker uses only the analytic monotonicity and local inequality, integer arithmetic, and complete subdivision. A successful run establishes (O10) <=3/10 with no unproved numerical optimizer.

## 5. Attainment and all equality cases

The parabolic epigraph K0={y>=(3/5)(1-x+x^2)} has area 1/2, horizontal conditional miss probability 3/10 by the fixed-pair theorem, and vertical conditional miss probability zero. Thus its averaged value is 3/20.

If an anchored K attains the upper bound, the strict exterior certificate and local analysis force exactly one active side with both switches 3/5. For that pair, B=1/20, C=9/125, so the minimizing lambda=sqrt(C/B)=6/5. Equality in the side action forces the signed support gap to be its unique parabola

    h(s)=9/20+s/2-(5/12)s^2,  -3/5<=s<=3/5.

In coordinates where this active side is the bottom, h(s) equals min_{0<=x<=1}[(3/5)(1-x+x^2)+sx]; the minimizing x traverses [0,1] across the interval of slopes. The associated support halfplanes therefore imply K subset K0. Both have area 1/2, so K=K0. Other active-side orientations give its square-symmetry images.

Finally if an unanchored K attains the same bound, its maximizing anchored translate must be one of these parabolic bodies. It is therefore itself a translate of K0 or a rotated/reflected version. Consider K0. Its width is one and its vertical height is 11/20, so allowed translations are vertical, from zero to a downward shift of 9/20. The other endpoint of this interval touches the bottom and both vertical sides but is not a square-symmetry image of K0: its lower boundary meets the bottom at a single point and its flat top lies strictly inside the square. By the anchored equality classification it has strictly smaller P_opp. Convexity of P_opp in translation then makes every nontrivial intermediate shift strictly suboptimal. This proves the claimed equality characterization.

## Status

The geometric reduction, exact local factorization, and equality argument are analytic. The exterior statement is a finite integer-only certificate, successfully replayed locally, with independent review and matched CI completion pending. The claim is a companion to the original six-pair problem, not an automatic distinct verified-count increment. It resolves the two-opposite-orientation conjecture in its precise averaged model subject to independent proof acceptance.

## Exact-source local replay, 04:00 UTC

Source blob `3c4f2315bb75db21bb5dbc9b4f029b83f29999e7`, preserved in `../sims/opposite_cycle102.cpp`. Local GNU g++ `-O3 -std=c++17 -Wall -Wextra -Werror` replay of byte-identical Git source:

```
exact integer cover: nodes=613159 strict=293214 infeasible=8405 local=4961 maxdepth=39
PASS two-opposite-orientation half-area certificate
```

Matched Actions run 49458457378 was queued at replay time. No verified-count increment before independent acceptance.
