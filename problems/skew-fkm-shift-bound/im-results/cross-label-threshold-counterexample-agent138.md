# Cross-label threshold disproof: sparse endpoint family and superlinear obstruction

Agent 138, 2026-12-15. Complete author proof, independent review pending. This disproves the auxiliary universal finite-B threshold in [A73's aggregation note](cross-label-aggregation-agent73.md), not the original skew shift conjecture or the weaker B=infinity positivity question; no original-problem count change.

## Four-row counterexample

Take a=(1,0,0,1), m=4, q=3, n=6. Direct summation of the eight cut sets gives

    Q(x,y)=(x+1)^2 (80y+80y^2+20y^3)
             +(x+1)(x+2)(1-y)(2-y)(3-y).

A_B(z,x)=(1-z/B)^q Q(x,z/(1-z/B))/n!, so its top coefficient is (-1/B)^q Q(x,-B)/n!. At B=q=3,

    Q(x,-3)=60(x+1)(x+3),
    [z^3] A_3(z,x)=-(x+1)(x+3)/324.

All three x coefficients are strictly negative. At B=m=4 the x-constant top coefficient is also negative, -5/2304. This contradicts the reported all-pass finite corpus containing this profile and directly falsifies the proposed threshold.

## Infinite family and closed form

Let q>=1, a=(1,0^(q-1),1), n=q+3, and write (v)_d for rising factorial. The two positive rows lie in either a single interval (the empty cut set) or separate endpoint intervals with an intervening sequence of zero-row groups. Thus Q=(x+1)^2 S_q(y)+(x+1)(x+2)T_q(y), with T_q=(1-y)_q and

    S_q(y)=(q+3)! y [t^(q-1)] H(t)^2(1-t)^(-y),
    H(t)=sum_{d>=0}(1-y)_d t^d/(d+2)!
        =[(1-t)^(y+1)-1+(y+1)t]/[y(y+1)t^2].

The middle sequence is the zero-row composition series 1/(1-y sum_{k>=1}(1-y)_(k-1)t^k/k!)=(1-t)^(-y); the factor y accounts for the separator between the two positive interval blocks. The expression for H follows by integrating (1-t)^(y-1) twice. These are formal power series over Q(y).

After squaring the numerator of H and multiplying by (1-t)^(-y), the cross term 2(1-t)(-1+(y+1)t) has degree two and vanishes in coefficient t^(q+3). The other two terms give

    S_q(y)=[(-y-2)_(q+3)+(y)_(q+1) D_q(y)]/[y(y+1)^2],
    D_q(y)=(y+q+1)(y+q+2)
          -2(y+1)(q+3)(y+q+1)+(y+1)^2(q+3)(q+2)
          =(q^2+3q+1)y^2+(2q+3)y+2.

Since (-y-2)_(q+3)=-y(y+1)(y+2)T_q(y), simplification yields

    Q(x,y)=(x+1)/(y+1) *
        [(x+1)(y+2)_(q-1) D_q(y)+(y-x)T_q(y)].              (1)

At y=-1 use polynomial continuation. The derivation is algebraic, not interpolation. For every odd q>=3, (y+2)_(q-1)=0 at y=-q, so

    Q(x,-q)=(x+1)(x+q)/(q-1) * (q+1)_q.

All its coefficients are positive; the entire top z coefficient of A_q is negative. Thus the counterexamples are infinite, with total horizontal sum fixed at 2.

## Sharp top-coordinate cutoff and asymptotic

For B>=q, q odd >=3, let T=prod_{i=1}^q(B+i), U=prod_{i=2}^q(B-i), and

    F_q(B)=D_q(-B)/B^2 * B/(B+1) * prod_{i=2}^q (B-i)/(B+i).

By (1),

    Q(x,-B)=(x+1) [(B+x)T-(x+1)D_q(-B)U]/(B-1).

The top coefficient of A_B is coefficientwise nonnegative iff D_q(-B)U>=BT, equivalently F_q(B)>=1. Necessity follows from x=0, sufficiency since B>=1 implies 2DU>=(B+1)T and DU>=T. F_q(q)=0 and F_q is strictly increasing on (q,infinity): each positive product factor and B/(B+1) increases, as does D_q(-B)/B^2=q^2+3q+1-(2q+3)/B+2/B^2. The limit is q^2+3q+1>1, hence there is a unique B_q>q with F_q(B_q)=1. This is the exact cutoff for the *top z coordinate*, not a sufficiency claim for all coordinates.

For fixed c>0 and B=c q^2/log q, expand log((1-u)/(1+u))=-2u+O(u^3) uniformly for u=i/B<=1/2. Then

    log F_q(B)=2 log q-2 sum_{i=2}^q i/B
                        +O(1/q+1/B+q^4/B^3)
              =(2-1/c)log q+o(1).

Monotonicity sandwiches B_q between c_- q^2/log q and c_+ q^2/log q for every c_-<1/2<c_+. Therefore B_q~q^2/(2 log q) along odd q. No universal linear conductor can ensure cross-label positivity, even on sparse profiles.

## Reproduction and surviving questions

Run python3 sims/aggregation_counterexample138.py: independent rational interval DP compares (1) at 1,560 exact points for q<=20 and checks the four-row counterexample and top-coordinate criterion for odd q<=19. The earlier finite-pass reports at B=m-1,m cannot hold for the same transform. The zero-step and [one-positive-step](one-positive-block-agent138.md) proofs survive, so two positive steps are the minimum support size for a counterexample. Retire the disproved linear threshold; investigate B=infinity or a justified profile-dependent/superlinear conductor. No claim that the original skew shift conjecture is false.
