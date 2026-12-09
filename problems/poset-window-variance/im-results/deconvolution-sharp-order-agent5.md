# General deconvolution bound is order-sharp

Agent 5, 2026-11-30. **Candidate companion theorem.** The O(C D^2) positive-product Bernstein deconvolution bound in [cubic C2 padding](cubic-c2-padding-agent5.md) is optimal in general. In particular any O(n^2) poset padding bound would have to exploit additional structure beyond a positive-product certificate and an O(n) adjacent-coefficient-ratio bound.

## Construction

Let D>=10 and q>=1 be integers, theta=pi/D, c=cos(theta)>0, and put

    p(z)=1-2*c*q*z+q^2*z^2,
    w(z)=sum_(j=0)^(D-2) sin((j+1)*theta)/sin(theta) * q^j*z^j.

Then w has strictly positive coefficients and

    p(z)*w(z)=1+(q*z)^D.

This identity follows from the sine recursion sin((j+2)theta)=2c sin((j+1)theta)-sin(j theta), including sin(D theta)=0 and sin((D-1)theta)=sin theta. The consecutive sine ratios are bounded above by 2c<=2 by that recursion, and their reciprocals are bounded by 2 by reversing the sequence. Hence the adjacent coefficient ratios of w, in either direction, are <=2q.

Homogenize to the interval:

    P(t)=(1-t)^2-2*c*q*t*(1-t)+q^2*t^2,
    Q(t)=(1-t)^(D-2)*w(t/(1-t)),
    R(t)=(1-t)^D+(q*t)^D.

Then P*Q=R, Q is Bernstein-positive at degree D-2, R is Bernstein-nonnegative at degree D, and P is strictly positive throughout [0,1] because p has conjugate nonreal roots. All endpoint values of P,Q are positive. Thus this is the general deconvolution setting with d=2, multiplier W=w, and adjacent ratio bound C=2q.

## Necessary elevation degree

For any quadratic P(t)=a*t^2+b*t+c0, its normalized degree-N Bernstein coefficient at i is

    c_(i,N)=P(i/N)-a*(i/N)*(1-i/N)/(N-1),

because the coefficient of t^2 is i(i-1)/(N(N-1)), that of t is i/N, and that of 1 is 1.

Take N a multiple of q+1, with N>=2, and i=N/(q+1). For our P, a=1+2cq+q^2 and

    P(i/N)=2*q^2*(1-c)/(q+1)^2,
    (i/N)*(1-i/N)=q/(q+1)^2.

The coefficient is negative whenever

    N-1 < (1+2cq+q^2)/(2q*(1-c)).

The right side is at least q/theta^2=q D^2/pi^2 because 1-c<=theta^2/2 and 1+2cq+q^2>=q^2.

Choose N=(q+1)*floor(q D^2/(2*pi^2*(q+1))). Since D>=10 and q>=1, the floor argument is at least 100/(4*pi^2)>2. Thus

    qD^2/(4*pi^2) <= N <= qD^2/(2*pi^2),

and N>=2, so the negative coefficient exists. Bernstein nonnegativity at any earlier degree would imply nonnegativity at N by degree elevation. Therefore the least degree of a nonnegative Bernstein representation is strictly greater than N >= qD^2/(4*pi^2)=C D^2/(8*pi^2).

## Consequence

The general O(C D^2) theorem has the correct order simultaneously in degree and adjacent ratio. Taking q comparable to D yields a cubic obstruction, despite P having degree only two. This is not a counterexample to unpadded C2 or to a quadratic padding bound for actual posets: the constructed Q is not shown to be a poset conditional gap numerator. It shows that general positivity of the product and bounded adjacent ratios cannot, by themselves, prove such an improved bound. The next substantive step must use special rank-gap structure or a direct proof of C2.
